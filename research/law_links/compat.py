"""Explicit, offline cross-check of pre-reviewed upstream objects. Never use its build hooks."""
from datetime import datetime, timezone
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

from lean4terms import analyzers
from research.law_links import check
from research.law_links.check import require

KERNEL = ["Basic", "TemporalValidity", "TextPosition", "Edition", "LawSource",
          "TimePeriod", "Allocation", "Index"]
MODULES = [f"CnLaw/Kernel/{name}.lean" for name in KERNEL] + ["CnLawNational/S/Helpers.lean"]
QUERY = "scripts/citation_index.py"
INDEX = "reports/citation_index.json"
SCRIPTS = [QUERY, "scripts/parsers.py", "scripts/civil_sources.py", "scripts/court_sources.py",
           "scripts/civil_source_specs.json"]
DATA = ["lean-toolchain", INDEX, "corpus/manifest.json", "CnLaw/Generated/EditionHistory.lean"]
HERE = check.HERE


def read(checkout, revision, path):
    require(re.fullmatch("[0-9a-f]{40}", revision), "Full upstream commit required")
    run = subprocess.run(["git", "-C", str(checkout), "cat-file", "blob", revision + ":" + path],
                         env=dict(os.environ, GIT_NO_LAZY_FETCH="1", GIT_NO_REPLACE_OBJECTS="1"),
                         capture_output=True, timeout=30)
    require(not run.returncode, f"Missing upstream file {revision}:{path}")
    return run.stdout


def sources(checkout, revision, db):
    check.check_revision(db, checkout, revision)
    return {p: read(checkout, revision, p) for p in [*MODULES, *SCRIPTS, *DATA, *db["modules"]]}


def section(files, module, law, number):
    source = files[module].decode()
    namespace, = re.findall(r"^namespace ([\w.]+)$", source, re.M)
    name = ("s_" if module.startswith("CnLawNational/") else "sec_") + str(number)
    declaration = source.split(f"def {name} : Sec :=", 1)
    require(len(declaration) == 2 and f'"{law}#art{number}"' in declaration[1].split("\ndef ", 1)[0],
            f"{law} {number}: no matching declaration")
    return namespace + "." + name


def linked_pairs(checkout, db, snapshot, files):
    """Only exact outgoing citations between two available, current corpus snapshots."""
    index = json.loads(files[INDEX])
    manifest = {b["id"]: b for b in json.loads(files["corpus/manifest.json"])["corpora"]}
    for target, hits in index["incoming"].items():
        for address, entries in hits.items():
            number, _, child = address.partition(":")
            for item in entries:
                src = item["source"]
                law = src["corpus"]
                ref = law + "#art" + src["article"]
                if not any(r["provision"] == ref and r["paragraph"] in (0, src["paragraph"])
                           for r in db["links"]):
                    continue
                if (item["status"] != "resolved" or item["source_historical"] is not False
                        or item["target_historical"] is not False or target not in db["laws"]):
                    continue
                h, k = (db["laws"][n]["corpus_sha256"] for n in (law, target))
                if not h or not k:
                    continue
                require(src["file"] == manifest[law]["local_file"] and number.isdecimal()
                        and (not child or child.isdecimal()), "Source or address drift")
                raw = read(checkout, snapshot["commit"], src["file"])
                require(sha256(raw).hexdigest() == h, "Changed citation source")
                lines = raw.decode().splitlines()
                start = src["line"] - 1
                require(lines[start].startswith(check.heading(int(src["article"])) + " "), "Source article")
                end = next((i for i in range(start + 1, len(lines))
                            if re.match("^第[一二三四五六七八九十百千零]+条", lines[i])), len(lines))
                word = item["words"]
                match, = [i for i in range(start, end) if word in lines[i]]
                require(re.fullmatch("[一-鿿]+", word), "Unsupported citation")
                site = section(files, db["provisions"][ref]["module"], law, src["article"])
                module, = [p for p in db["modules"] if f'"{target}#art{number}"'.encode() in files[p]]
                dest = section(files, module, target, number)
                args = f'{site} {dest} {src["paragraph"]} {child or 0} "{h}" "{k}" "{word}"'
                yield args, dict(source=ref, paragraph=src["paragraph"], article_line=start+1,
                                 reference_line=match+1, target=target+"#art"+address)


def compile_input(db, files, pairs):
    """Use upstream declarations directly. Only metadata and ordinary article numbers are encoded."""
    imports = ["import " + p[:-5].replace("/", ".") for p in db["modules"]]
    base = (HERE / "Kernel.lean").read_text(encoding="utf8")
    lines = imports + [base, "namespace Lean4Terms.KernelPilot"]
    for row in db["links"]:
        provision = row["provision"]
        law, number = check.identity(provision)
        module = db["provisions"][provision]["module"]
        sec = section(files, module, law, number)
        label = row["id"].replace("-", "_")
        require(re.fullmatch("[a-z0-9_]+", label), "Bad identifier")
        meta = db["laws"][law]
        h = meta["corpus_sha256"]
        digest = f'(some "{h}")' if h else "none"
        key = meta["edition"].split()[0]
        require(re.fullmatch("[a-z0-9_]+", law) and re.fullmatch(r"\d{4}-\d{2}-\d{2}", key), "Bad key")
        title = json.dumps(meta["title"], ensure_ascii=False)
        args = f'{sec} "{law}" {title} "{key}" {number} {row["paragraph"]} {digest}'
        lines.append(f"theorem link_{label} : agrees {args} = true := by decide")
    for i, (params, _) in enumerate(pairs):
        lines.append(f"theorem reference_{i} : pairExists {params} = true := by decide")
    lines.append("end Lean4Terms.KernelPilot")
    names = re.findall(r"^theorem (\w+)", "\n".join(lines), re.M)
    require(len(names) == len(set(names)) and len(names) > len(db["links"]), "Missing checks")
    names = {"Lean4Terms.KernelPilot." + name for name in names}
    lines.extend("#print axioms " + name for name in sorted(names))
    text = "\n".join(lines) + "\n"
    require(not re.search(r"\b(sorry|admit|native_decide|axiom)\b", text), "Unsupported proof")
    return text, names


def environment(root):
    keys = ("SystemRoot", "WINDIR", "PATH", "TMPDIR", "TMP", "TEMP", "LANG", "LC_ALL")
    return dict({k: os.environ[k] for k in keys if k in os.environ}, LEAN_PATH=str(root))


def run(root, args, log):
    proc = subprocess.run(args, cwd=root, env=environment(root), capture_output=True, timeout=240)
    raw = proc.stdout + proc.stderr
    log.append(dict(command=args, exit_code=proc.returncode, output_sha256=sha256(raw).hexdigest()))
    require(proc.returncode == 0, args[-1] + " failed: " + raw.decode(errors="replace")[:1800])
    return proc.stdout.decode("utf8")


def lean(root, files, db, pairs, log):
    prefix = subprocess.check_output(["lean", "--print-prefix"], cwd=check.ROOT, text=True).strip()
    binary = str(Path(prefix) / "bin" / ("lean.exe" if os.name == "nt" else "lean"))
    version = run(root, [binary, "--version"], log["runs"])
    toolchain = (check.ROOT / "lean-toolchain").read_bytes().strip()
    require(files["lean-toolchain"].strip() == toolchain and
            "version " + toolchain.decode().split(":v")[1] + "," in version, "Toolchain drift")
    log["lean"] = version.strip()
    text, names = compile_input(db, files, pairs)
    for src in [*MODULES, *db["modules"]]:
        run(root, [binary, "-o", src[:-5] + ".olean", src], log["runs"])
    (root / "Pilot.lean").write_bytes(text.encode())
    log["pilot_sha256"] = sha256(text.encode()).hexdigest()
    output = run(root, [binary, "Pilot.lean"], log["runs"])
    log["axioms"] = analyzers.audit(output, names)


def invoke_query(root, corpus, article, paragraph, outgoing, calls):
    # -I disables the user site and PYTHONPATH. Only reviewed scripts have been materialised.
    main = ("import runpy,sys; sys.path.insert(0,'scripts'); "
            "runpy.run_path('scripts/citation_index.py',run_name='__main__')")
    args = [sys.executable, "-I", "-S", "-B", "-X", "utf8", "-c", main, corpus, article]
    if outgoing:
        args.append("--outgoing")
    if paragraph:
        args.extend(["--paragraph", str(paragraph)])
    elif not outgoing:
        args.append("--include-paragraphs")
    return json.loads(run(root, args, calls))


def verify(checkout, db, snapshot, projection, compare):
    """Only execute a byte-identical reviewed set, never a candidate revision."""
    def now():
        return datetime.now(timezone.utc)
    folder = check.ROOT / "artifacts/runs" / now().strftime("kernel-%Y%m%dT%H%M%S%fZ")
    folder.mkdir(parents=True)
    log = dict(started_at=now().isoformat(), revision=snapshot["commit"], python=sys.version,
               input_sha256={p: sha256((HERE / p).read_bytes()).hexdigest() for p in
                             ("Kernel.lean", "compat.py", "kernel.py", "kernel.json", "check.py", "schema.json",
                              "registry.json", "../../lean-toolchain")},
               argv=sys.argv, runs=[], status="failed")
    print(folder.relative_to(check.ROOT).as_posix(), file=sys.stderr, flush=True)
    try:
        files = sources(checkout, snapshot["commit"], db)
        require(projection(db, snapshot["commit"], files) == snapshot, "Snapshot differs from Git objects")
        with TemporaryDirectory(prefix="terms-kernel-") as tmp:
            root = Path(tmp).resolve()
            for path in [*MODULES, *db["modules"], *SCRIPTS, INDEX]:
                dest = root / path
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(files[path])
            compare(db, snapshot, lambda *args: invoke_query(root, *args, log["runs"]))
            pairs = list(linked_pairs(checkout, db, snapshot, files))
            log["pinned_references"] = [record for _, record in pairs]
            require(pairs, "No resolved citation pairs")
            lean(root, files, db, pairs, log)
        require(all(sha256((HERE / p).read_bytes()).hexdigest() == h for p, h in log["input_sha256"].items()),
                "Changed local inputs")
        log["status"] = "passed"
    finally:
        log["finished_at"] = now().isoformat()
        (folder / "execution.json").write_text(json.dumps(log, indent=2) + "\n", encoding="utf8")
