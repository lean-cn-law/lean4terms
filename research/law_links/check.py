"""Offline agreement–statute links. Optional checks read pinned Git objects and local captures."""
import argparse
from datetime import date, datetime
import json
import os
from pathlib import Path
import re
import subprocess
import sys

from jsonschema import Draft202012Validator

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
if __name__ == "__main__":
    sys.path[:0] = [str(ROOT), str(ROOT / "src")]

from research.articles.case_evidence import Extract, digest
from scripts import trace_reports


def require(ok, message):
    if not ok:
        raise ValueError(message)


def load(name="registry.json"):
    def unique(pairs):
        result = dict(pairs)
        require(len(result) == len(pairs), f"{name}: duplicate JSON key")
        return result
    return json.loads((HERE / name).read_text(encoding="utf8"), object_pairs_hook=unique)


def identity(provision):
    law, number = provision.split("#art")
    return law, int(number)


def heading(n):
    """Ordinary article numbers in the five pinned texts, excluding inserted articles."""
    digits = "零一二三四五六七八九"
    require(1 <= n <= 999, "unsupported article number")
    hundreds, remainder = divmod(n, 100)
    tens, units = divmod(remainder, 10)
    head = digits[hundreds] + "百" if hundreds else ""
    if tens:
        head += ("" if tens == 1 and not hundreds else digits[tens]) + "十"
    elif hundreds and units:
        head += "零"
    return "第" + head + (digits[units] if units else "") + "条"


def permalink(db, row):
    ref = db["provisions"][row["provision"]]
    return f"https://github.com/{db['repository']}/blob/{db['commit']}/{ref['module']}#L{ref['line']}"


def fingerprint(db, row, graph, books):
    """Bind a single finding, its cited evidence and direct proof uses to a pinned law."""
    key, span = row["finding"], row["span"]
    finding = graph["findings"][key]
    text = books[key.split("/")[0]]["text"]
    _, marker, tail = text.partition("\n## " + finding["section"] + "\n")
    require(marker, key + ": report heading")
    section = tail.split("\n## ", 1)[0]
    uses = {name: [item for item in graph["proofs"][name]["evidence"] if item["span"] == span]
            for name in finding["proofs"]}
    direct = {name: refs for name, refs in uses.items() if refs}
    require(span in finding["spans"] and direct, f"{key}: no direct evidence {span}")
    law, _ = identity(row["provision"])
    provision = db["provisions"][row["provision"]]
    data = [db["repository"], db["commit"], db["jurisdiction"], db["laws"][law],
            provision, db["modules"][provision["module"]],
            {k: v for k, v in row.items() if k != "fingerprint"},
            finding["report"], finding["section"], section, graph["spans"][span], direct]
    return digest(json.dumps(data, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode())


def validate(db, graph, books):
    """Check public metadata. No network access or private files."""
    error = next(Draft202012Validator(load("schema.json")).iter_errors(db), None)
    if error:
        raise ValueError(f"{error.json_path}: {error.validator} failed")
    for key, law in db["laws"].items():
        observed = datetime.fromisoformat(law["observed_at"])
        require(observed.utcoffset() is not None and date.fromisoformat(law["effective_on"]) <= observed.date(),
                key + ": edition date or observation time")
    require({r["module"] for r in db["provisions"].values()} == db["modules"].keys(), "module coverage")
    require({k.split("#")[0] for k in db["provisions"]} == db["laws"].keys(), "law coverage")
    require({r["provision"] for r in db["links"]} == db["provisions"].keys(), "provision coverage")
    for key, ref in db["provisions"].items():
        require(ref["start"] < ref["end"] and all(type(ref[x]) is int for x in
                ("start", "end", "paragraphs", "line")), key + ": coordinates")
    seen, links = set(), set()
    by_finding = {}
    for row in db["links"]:
        rid, key, sid = row["id"], row["finding"], row["span"]
        pos = key, sid, row["provision"], row["paragraph"]
        require(rid not in seen and pos not in links, rid + ": duplicate link")
        seen.add(rid)
        links.add(pos)
        require(key in graph["findings"] and sid in graph["spans"], rid + ": missing local anchor")
        span = graph["spans"][sid]
        court = span.get("kind") == "court"
        require(court or ("/CN/" in span["folder"] and not span.get("kind")), rid + ": scope")
        require(type(row["paragraph"]) is int and row["paragraph"] <= db["provisions"][row["provision"]]["paragraphs"],
                rid + ": paragraph")
        require((row["basis"] == "candidate" and row["cited"] is None) or
                (row["basis"] == ("court" if court else "agreement") and row["cited"] is not None),
                rid + ": citation basis")
        # No bridge theorems or independent opinions have been admitted in the pilot.
        # Ordinary report proofs concern contract models, not legal correspondence.
        require(row["mapping"] == "unproved" and row["review"] == "pending", rid + ": unregistered attestation")
        expected = fingerprint(db, row, graph, books)
        require(row["fingerprint"] == expected, f"{rid}: stale binding, review both ends ({expected})")
        by_finding.setdefault(key, []).append(row)
    return by_finding


def check_revision(db, checkout, commit):
    """Match the real Sec declaration, including law, article, live paragraphs and edition."""
    require(re.fullmatch("[0-9a-f]{40}", commit), "expected a full upstream commit")
    cache = {}

    def read(path):
        if path not in cache:
            result = subprocess.run(["git", "-C", str(checkout), "cat-file", "blob", f"{commit}:{path}"],
                                    env=dict(os.environ, GIT_NO_LAZY_FETCH="1", GIT_NO_REPLACE_OBJECTS="1"),
                                    capture_output=True, timeout=30)
            require(result.returncode == 0, f"missing {commit}:{path}")
            cache[path] = result.stdout
        return cache[path]

    for path, sha in db["modules"].items():
        require(digest(read(path)) == sha, f"changed upstream module {commit}:{path}")
    for key, ref in db["provisions"].items():
        law, n = identity(key)
        meta = db["laws"][law]
        source = read(ref["module"]).decode("utf8")
        lines = source.splitlines()
        index = ref["line"] - 1
        require(index < len(lines) and source.count(f'"{key}"') == 1, key + ": missing or ambiguous id")
        if ref["module"].startswith("CnLawNational/"):
            prefix = f'def s_{n} : Sec := ⟨"{key}", "{law}", {n}, .inForce, '
            require(meta["corpus_sha256"] is None and meta["title"] in source
                    and "施行日期：" + meta["effective_on"] in source,
                    key + ": national edition")
            declaration = lines[index]
            require(declaration.startswith(prefix), key + ": national declaration")
            pattern = r'\("(\d+)", \.inForce\)'
        else:
            require(index > 0 and lines[index-1] == f"def sec_{n} : Sec :=" and
                    lines[index].strip() == f'{{ id := "{key}"', key + ": declaration")
            declaration = "\n".join(lines[index:]).split("}", 1)[0]
            require(f'lawId := "{law}"' in declaration and f"articleNo := {n}\n" in declaration
                    and "status := Status.inForce" in declaration, key + ": article")
            book, = [r for r in json.loads(read("corpus/manifest.json"))["corpora"] if r["id"] == law]
            require(book["effective_date"] == meta["effective_on"] and book["title_zh"].startswith(meta["title"])
                    and meta["edition"].startswith(book["amended_date"])
                    and digest(read(book["local_file"])) == book["sha256"] == meta["corpus_sha256"]
                    and f'sourceFile := "{book["local_file"]}"' in declaration, key + ": edition or corpus")
            pattern = r'\("(\d+)", Status\.inForce\)'
        require(list(map(int, re.findall(pattern, declaration))) == list(range(1, ref["paragraphs"]+1)),
                key + ": provision paragraphs")


def check_captures(db, directory):
    texts = {}
    for law, meta in db["laws"].items():
        folder = directory / law
        raw = (folder / "official.html").read_bytes()
        text = (folder / "official.txt").read_bytes()
        require(digest(raw) == meta["raw_sha256"] and digest(text) == meta["text_sha256"]
                and Extract.text(raw).encode() == text, law + ": official capture")
        texts[law] = text.decode("utf8")
    for key, ref in db["provisions"].items():
        law, n = identity(key)
        text = texts[law]
        match = re.search(r"^" + heading(n) + r"(?=\s)", text, re.M)
        require(match and match.start() == ref["start"], key + ": official heading")
        article = re.split(r"\n第[一二三四五六七八九十百千零]+[条章节编]", text[ref["start"]:], maxsplit=1)[0].rstrip()
        require(ref["start"] + len(article) == ref["end"] and digest(article.encode()) == ref["sha256"],
                key + ": official article span")


def check_evidence(db, graph, directory):
    for row in db["links"]:
        span = graph["spans"][row["span"]]
        if span.get("kind") == "court":
            raw = (directory / "disputes" / (span["alias"] + ".html")).read_bytes()
            require(digest(raw) == span["raw_sha256"], row["id"] + ": court capture")
            text = Extract.text(raw)
        else:
            text = (directory / "sources" / (span["version"] + ".txt")).read_bytes().decode("utf8")
        excerpt = text[span["start"]:span["end"]]
        require(digest(text.encode()) == span["text_sha256"] and digest(excerpt.encode()) == span["sha256"],
                row["id"] + ": evidence span")
        if row["cited"]:
            law, number = identity(row["provision"])
            citation = "《" + db["laws"][law]["title"] + "》"
            if row["cited"] == "provision":
                citation += heading(number)
            require(citation in excerpt, row["id"] + ": citation missing")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--upstream", type=Path, help="Local lean-cn-law Git checkout")
    parser.add_argument("--compare", help="Also check this other full SHA in that checkout for drift")
    parser.add_argument("--law-cache", type=Path, help="Local official responses and text")
    parser.add_argument("--evidence-cache", type=Path, help="Local agreement text and court captures")
    parser.add_argument("--finding", help="Show the links for one report finding")
    args = parser.parse_args()
    if args.compare and not args.upstream:
        parser.error("--compare needs --upstream")
    db = load()
    books = trace_reports.catalog(trace_reports.load(ROOT / "web/journal.json"))
    graph = trace_reports.resolve(books)
    index = validate(db, graph, books)
    print(f"Public bindings: {len(db['links'])} links, {len(index)} findings, {len(db['provisions'])} provisions")
    if args.upstream:
        for commit in [db["commit"]] + ([args.compare] if args.compare else []):
            check_revision(db, args.upstream, commit)
            print("Matched upstream", commit)
    if args.law_cache:
        check_captures(db, args.law_cache)
        print("Matched official captures and article spans")
    if args.evidence_cache:
        check_evidence(db, graph, args.evidence_cache)
        print("Matched agreement text and judicial evidence")
    if args.finding:
        if args.finding not in index:
            parser.error("no links for that finding")
        for row in index[args.finding]:
            print(json.dumps(dict(row, url=permalink(db, row), law=db["laws"][identity(row["provision"])[0]]),
                             ensure_ascii=False))


if __name__ == "__main__":
    main()
