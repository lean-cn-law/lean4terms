"""Local contracts only. No request can supply paths, schemas or executables."""
import importlib.util
import json
from copy import deepcopy
from functools import cache
from hashlib import sha256
from pathlib import Path

from jsonschema import Draft202012Validator

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
RESOURCES = HERE / "resources"
PACKAGED = RESOURCES.is_dir()
VERSIONS = {"renewal.v1": "renewal", "ticket.v1": "ticket"}
MAX_REQUEST = 16384
MAX_BYTES = 1048576


class Rejected(ValueError):
    """A fixed public reason code, never the input or a local file name."""


def fail(code):
    raise Rejected(code)


def _unique(pairs):
    obj = dict(pairs)
    if len(obj) != len(pairs):
        fail("duplicate_key")
    return obj


def decode(data):
    """Decode a bounded UTF-8 message. Do not include untrusted input in errors."""
    def reject(_):
        fail("invalid_number")

    try:
        if type(data) is str:
            data = data.encode("utf8")
        if type(data) is not bytes or len(data) > MAX_BYTES:
            fail("invalid_size")
        return json.loads(data.decode("utf-8-sig"), object_pairs_hook=_unique,
                          parse_float=reject, parse_constant=reject)
    except Rejected:
        raise
    except (RecursionError, ValueError):
        fail("invalid_json")


def encode(value):
    return json.dumps(value, allow_nan=False, separators=(",", ":"), sort_keys=True).encode()


def digest(value):
    return sha256(encode(value)).hexdigest()


def snapshot(value, limit=MAX_BYTES):
    """Take ownership of JSON data and exclude Python-only values and conversions."""
    budget = limit

    def valid(v, depth):
        nonlocal budget
        budget -= len(v) if type(v) is str else 1
        if budget < 0:
            fail("invalid_size")
        if depth > 16:
            return False
        if type(v) is dict:
            return all(type(k) is str and valid(k, depth) and valid(item, depth + 1)
                       for k, item in v.items())
        if type(v) is list:
            return all(valid(item, depth + 1) for item in v)
        if type(v) is str:
            return v.isprintable()
        return v is None or type(v) is bool or (type(v) is int and abs(v) <= 9007199254740991)

    if not valid(value, 0):
        fail("invalid_json")
    try:
        raw = encode(value)
    except (TypeError, ValueError, RecursionError):
        fail("invalid_json")
    if len(raw) > limit:
        fail("invalid_size")
    return json.loads(raw)


def _text(path):
    return path.read_text(encoding="utf8")


def _file(path):
    return RESOURCES / Path(path).name if PACKAGED else ROOT / path


@cache
def _schema(name):
    return json.loads(_text(_file(f"schemas/{name}.schema.json")))


def request_schema(version):
    if type(version) is not str or version not in VERSIONS:
        fail("unknown_adapter")
    obj = deepcopy(_schema(VERSIONS[version]))
    if version == "renewal.v1":
        # The original format also accepts historical receipts. Only take requests.
        defs = {k: v for k, v in obj["$defs"].items()
                if k in ("hour", "cycle", "facts", "policy", "evidence")}
        obj = {"$schema": obj["$schema"], "$defs": defs, **obj["$defs"]["request"]}
        obj["properties"]["evidence"]["maxItems"] = 8
    return obj


def receipt_schema():
    """Resolve the two repository-relative references without network resolution."""
    def nest(node, name):
        if isinstance(node, dict):
            if "$ref" in node:
                node["$ref"] = node["$ref"].replace("#/$defs/", f"#/$defs/{name}/$defs/", 1)
            for value in node.values():
                nest(value, name)
        elif isinstance(node, list):
            for item in node:
                nest(item, name)

    schema = deepcopy(_schema("agent"))
    for version, name in VERSIONS.items():
        # Each request has its own local definitions (e.g. #/$defs/ledger).
        request = request_schema(version)
        request.pop("$schema")
        nest(request, name)
        schema["$defs"][name] = request
    schema["properties"]["request"] = {"oneOf": [{"$ref": f"#/$defs/{n}"} for n in VERSIONS.values()]}
    return schema


@cache
def _validator(version):
    return Draft202012Validator(request_schema(version))


def validate(request):
    version = request.get("schema_version") if isinstance(request, dict) else None
    if type(version) is not str or version not in VERSIONS:
        fail("unknown_adapter")
    if not _validator(version).is_valid(request):
        fail("invalid_request")
    return version


@cache
def renewal_module():
    # Import exactly the first demo shipped in this wheel or the adjacent checkout.
    path = _file("scripts/renewal_demo.py")
    spec = importlib.util.spec_from_file_location("_lean4terms_renewal", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


@cache
def _entry(version):
    data = json.loads(_text(HERE / "catalog.json"))[version]
    inputs = data.pop("inputs")
    if not PACKAGED:
        for path, expected in inputs.items():
            if sha256(_text(ROOT / path).encode()).hexdigest() != expected:
                fail("stale_catalog")
    name = VERSIONS[version]
    # Use text hashes so the checkout and the wheel agree across line endings.
    files = [HERE / "contract.py", HERE / "checks.py", _file("schemas/agent.schema.json"),
             _file(f"schemas/{name}.schema.json")]
    if version == "renewal.v1":
        files.append(_file("scripts/renewal_demo.py"))
        if digest([_text(files[-1]), _text(files[-2])]) != data["legacy_verifier_sha256"]:
            fail("stale_catalog")
    else:
        files.append(HERE / "ticket.py")
    data["basis"]["verifier_sha256"] = digest(list(map(_text, files)))
    return data


def entry(version):
    if type(version) is not str or version not in VERSIONS:
        fail("unknown_adapter")
    return deepcopy(_entry(version))


def basis(version):
    return deepcopy(_entry(version)["basis"])


def describe(version):
    """Return the adapter's input schema, source anchors and proof-to-source links."""
    data = entry(version)
    data.pop("legacy_verifier_sha256", None)
    return dict(schema_version=version, request_schema=request_schema(version), **data)
