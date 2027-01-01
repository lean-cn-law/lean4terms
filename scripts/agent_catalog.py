"""Build the offline agent's public reference index from the report graph."""
import argparse
from hashlib import sha256
import json

from scripts import renewal_demo as renewal, trace_reports as trace

PATH = trace.ROOT / "src/lean4terms_agent/catalog.json"
TICKET = ["ticket-refund/order", "ticket-refund/freeze", "ticket-refund/pending"]


def entry(scope, basis):
    links = {}
    for name in basis["proofs"]:
        proof = scope["proofs"][name]
        links[name] = sorted({item["span"] for item in proof["evidence"]})
    # A theorem can also cite a contrasting product or case. Keep that provenance
    # without treating it as the edition governing the proposed reply.
    cited = sorted({span for ids in links.values() for span in ids})
    primary = [s for s in cited if scope["spans"][s]["version"] == basis["edition"]]
    if not primary or sorted(basis["spans"]) != primary:
        raise ValueError("proofs and primary source spans disagree")
    basis["context_spans"] = [s for s in cited if s not in primary]
    anchors = {}
    for key in cited:
        span = scope["spans"][key]
        anchors[key] = {k: span[k] for k in ("article", "version", "start", "end", "sha256")}
        anchors[key]["path"] = span["folder"]
        if "url" in span:
            anchors[key]["url"] = span["url"]
        else:
            source = trace.load(trace.ROOT / span["folder"] / "source.json")
            anchors[key]["url"] = source["official_url"]
    # Text-mode hashes follow trace_reports, including the Lean import closure.
    inputs = scope["inputs"] | {k: v["sha256"] for k, v in scope["imports"].items()}
    findings = {k: {field: v[field] for field in ("report", "section", "url")}
                for k, v in scope["findings"].items()}
    modules = {}
    for name in basis["proofs"]:
        modules.setdefault(scope["proofs"][name]["module"], []).append(name)
    return dict(basis=basis, inputs=inputs, proof_spans=links, anchors=anchors,
                sections=findings, modules=modules)


def build(graph=None):
    if graph is None:
        graph = trace.resolve(trace.catalog(trace.load(trace.ROOT / "web/journal.json")))
    old = renewal.basis(graph)
    legacy = old.pop("verifier_sha256")
    first = entry(trace.handoff(graph, renewal.FINDINGS), old)
    first["legacy_verifier_sha256"] = legacy
    scope = trace.handoff(graph, TICKET)
    ticket = dict(edition=scope["spans"]["ticket-refund@notice"]["version"],
                  findings=TICKET, proofs=sorted(scope["proofs"]),
                  spans=["ticket-refund@notice", "ticket-refund@result"],
                  research_sha256=scope["fingerprint"])
    return {"renewal.v1": first, "ticket.v1": entry(scope, ticket)}


def render(graph=None):
    return json.dumps(build(graph), sort_keys=True, indent=2, ensure_ascii=False) + "\n"


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the checked-in index")
    args = parser.parse_args()
    output = render()
    if args.write:
        PATH.write_text(output, encoding="utf8", newline="\n")
    elif output != PATH.read_text(encoding="utf8"):
        raise SystemExit("Stale reference index. Inspect changes before running with --write.")
    print("Checked agent catalog", sha256(output.encode()).hexdigest())
