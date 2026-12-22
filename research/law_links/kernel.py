"""Follow a finding into the pinned CnLaw index. External verification is opt-in."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

if __name__ == "__main__":
    sys.path[:0] = [str(Path(__file__).resolve().parents[2] / p) for p in ("", "src")]

from research.law_links import check, compat
from research.law_links.check import require
from scripts import trace_reports as trace


def digest(value):
    return sha256(json.dumps(value, sort_keys=True).encode()).hexdigest()


def addr(corpus, article, paragraph):
    return f"{corpus}#art{article}" + ("" if paragraph is None else f":{paragraph}")


def edge(row, target):
    source = row["source"]
    return dict(source=addr(source["corpus"], source["article"], source["paragraph"]),
                target=target, status=row["status"], source_historical=row["source_historical"],
                target_historical=row["target_historical"])


def projection(db, commit, files):
    """Read the incoming index directly. No code from the candidate is executed."""
    index = json.loads(files[compat.INDEX])
    require(index["schema_version"] == 1, "Citation index schema")
    history = files["CnLaw/Generated/EditionHistory.lean"].decode()
    evidence = {p: sha256(b).hexdigest() for p, b in files.items()}
    coverage = {}
    for ref, item in db["provisions"].items():
        law, number = check.identity(ref)
        entry = index["corpora"].get(law)
        if not entry:
            coverage[ref] = "no_corpus"
            continue
        if str(number) not in entry["articles"]:
            coverage[ref] = "no_article"
            continue
        require(entry["archived"] is False and
                entry["articles"][str(number)] == list(range(1, item["paragraphs"] + 1)),
                ref + ": historical or different paragraph inventory")
        coverage[ref] = "indexed"
    for law, meta in db["laws"].items():
        if meta["corpus_sha256"]:
            edition = (f'def editionVersion_{law} : Version := ⟨"{law}", "{law}", '
                       f'"{meta["corpus_sha256"]}", {meta["effective_on"].replace("-", "")}, none⟩')
            require(edition in history.splitlines(), law + ": snapshot or effective date drift")
    edges = []
    for law, hits in index["incoming"].items():
        for key, rows in hits.items():
            article, _, paragraph = key.partition(":")
            target = addr(law, article, paragraph or None)
            for raw in rows:
                item = edge(raw, target)
                if any(coverage.get(item[k].split(":")[0]) == "indexed" for k in ("source", "target")):
                    edges.append(item)
    return dict(commit=commit, files=evidence, coverage=coverage, edges=edges,
                anchors=digest([db["commit"], db["laws"], db["provisions"], db["modules"]]))


def validate(db, snapshot):
    require(set(snapshot) == {"commit", "files", "anchors", "coverage", "edges"}
            and re.fullmatch("[a-f0-9]{40}", snapshot["commit"])
            and snapshot["anchors"] == digest([db["commit"], db["laws"], db["provisions"], db["modules"]]),
            "Recheck source edition and provision inventory")
    expected = set(compat.MODULES + compat.SCRIPTS + compat.DATA) | set(db["modules"])
    require(snapshot["files"].keys() == expected and db["modules"].items() <= snapshot["files"].items()
            and all(re.fullmatch("[a-f0-9]{64}", s) for s in snapshot["files"].values()),
            "Unexpected upstream inputs")
    require(snapshot["coverage"].keys() == db["provisions"].keys() and
            set(snapshot["coverage"].values()) <= {"indexed", "no_corpus", "no_article"}, "Index coverage")
    # A review of the exact files is required before another snapshot may be run.
    require(digest(snapshot) == REVIEWED, "Unreviewed Kernel or index projection")


def matches(endpoint, provision, paragraph):
    base, _, p = endpoint.partition(":")
    return base == provision and (not paragraph or p == str(paragraph))


def select(snapshot, provision, paragraph, outgoing):
    if snapshot["coverage"][provision] != "indexed":
        return None
    key = "source" if outgoing else "target"
    result = [e for e in snapshot["edges"] if matches(e[key], provision, paragraph)]
    if outgoing:
        result.sort(key=lambda e: int(e["source"].split(":")[1]))
    return result


def compare_queries(db, snapshot, query):
    """Check both directions with the actual CLI, including empty results and multiplicity."""
    for ref, para in sorted({(r["provision"], r["paragraph"]) for r in db["links"]}):
        name, article = check.identity(ref)
        for outgoing in (False, True):
            expected = select(snapshot, ref, para, outgoing)
            if expected is None:
                continue
            raw = query(name, str(article), para, outgoing)
            position = raw["source" if outgoing else "target"]
            require(position["known"] is True and position["corpus"] == name and
                    position["article"] == str(article) and position["paragraph"] == (para or None),
                    ref + ": CLI address")
            actual = []
            for item in raw["references"]:
                if outgoing or not para:
                    target = item["target"]
                    target_ref = addr(target["corpus"], target["article"], target["paragraph"])
                else:
                    target_ref = f"{ref}:{para}"
                actual.append(edge(item, target_ref))
            require(actual == expected, ref + ": query disagrees with pinned index")


def lookup(db, snapshot, row, graph):
    ref, p = row["provision"], row["paragraph"]
    name, _ = check.identity(ref)
    official = db["laws"][name]
    version = official["corpus_sha256"]
    finding = graph["findings"][row["finding"]]
    proofs = [n for n in finding["proofs"] if any(e["span"] == row["span"]
                                                for e in graph["proofs"][n]["evidence"])]
    return dict(row, report=finding["report"], section=finding["section"], proofs=proofs,
                official=official["url"], title=official["title"], edition=official["edition"],
                effective_on=official["effective_on"], upstream=check.permalink(db, row),
                kernel=check.permalink(dict(db, commit=snapshot["commit"]), row),
                path=[p] if p else [], corpus_sha256=version, coverage=snapshot["coverage"][ref],
                incoming=select(snapshot, ref, p, False), outgoing=select(snapshot, ref, p, True))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--upstream", type=Path, help="Git object store containing the pinned main commit")
    parser.add_argument("--candidate", help="Print candidate metadata at this full SHA without executing it")
    choice = parser.add_mutually_exclusive_group()
    choice.add_argument("--finding")
    choice.add_argument("--link")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args()
    db = check.load()
    books = trace.catalog(trace.load(check.ROOT / "web/journal.json"))
    graph = trace.resolve(books)
    check.validate(db, graph, books)
    if args.candidate:
        if not args.upstream or args.finding or args.link:
            parser.error("Candidate requires --upstream and no filter")
        candidate = projection(db, args.candidate, compat.sources(args.upstream, args.candidate, db))
        print(json.dumps(candidate, indent=2, sort_keys=True))
        print("Review digest", digest(candidate), file=sys.stderr)
        return
    snapshot = check.load("kernel.json")
    validate(db, snapshot)
    rows = [lookup(db, snapshot, r, graph) for r in db["links"]
            if (args.finding is None or r["finding"] == args.finding)
            and (args.link is None or r["id"] == args.link)]
    if not rows:
        parser.error("No pinned link for that selection")
    if args.upstream:
        compat.verify(args.upstream, db, snapshot, projection, compare_queries)
    mode = "verified_upstream" if args.upstream else "offline_snapshot"
    if args.json:
        print(json.dumps(dict(mode=mode, commit=snapshot["commit"], links=rows), ensure_ascii=False, indent=2))
    else:
        print(mode, snapshot["commit"], dict(Counter(r["coverage"] for r in rows)))
        for r in rows:
            print(r["id"], r["finding"], r["provision"], r["path"], r["basis"], r["cited"] or "-")
            print(" ", r["title"], r["edition"], r["span"])
            if r["incoming"] is None:
                print("  " + r["coverage"] + " (unknown)")
                continue
            for direction in ("outgoing", "incoming"):
                if not r[direction]:
                    print(" ", direction, "(no recorded hits)")
                for item in r[direction]:
                    print(" ", direction, item["source"], "->", item["target"], item["status"])


REVIEWED = "ce499a686956b510b6d485d8ff2029ce1f0c29b17ef6ba67ca92f378b13ec32f"

if __name__ == "__main__":
    main()
