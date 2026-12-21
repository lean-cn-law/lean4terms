"""Resolve public review material for one report finding, never the local response cache."""
from collections import defaultdict
import re

from lean4terms import inventory, studies
from lean4terms.studies import load, require
from research.law_links import check as law
from research.mutations import audit, quality
from research.review import records
from scripts import trace_reports as trace

ROOT = trace.ROOT
META = ("official_url", "language", "country_version", "published_on",
        "effective_on", "last_updated_on", "observed_at")
MODEL = ("Profiles.lean", "Retest.lean", "Replay.lean", "audit.py", "experiment.py", "check.py", "quality.py")


def selection(keys, all_findings, graph, targets):
    wanted = (list(graph["findings"]) if all_findings else
              keys or sorted({row["finding"] for row in targets}))
    require(wanted and len(set(wanted)) == len(wanted) and set(wanted) <= graph["findings"].keys()
            and all(re.fullmatch(trace.KEY + "/" + trace.KEY, k) for k in wanted),
            "Unknown, duplicate or empty finding selection")
    return sorted(wanted)


class Catalog:
    def __init__(self, books, graph, targets, notes):
        self.books, self.graph = books, graph
        self.editions = inventory.editions()
        self.history = records.ledger(graph)
        self.laws = law.load()
        self.links = law.validate(self.laws, graph, books)
        self.targets = defaultdict(list)
        audit.review_notes(notes, targets)
        for row in targets:
            self.targets[row["finding"]].append(dict(row, audit=notes[row["id"]]))
        self.toolchain = trace.text("lean-toolchain").strip()
        self.experiment = {f: quality.digest(trace.text("research/mutations/" + f)) for f in MODEL}
        self.files = {}

    def read(self, path):
        if path not in self.files:
            self.files[path] = load(ROOT / path)
        return self.files[path]

    def source(self, ref):
        span = self.graph["spans"][ref]
        if span.get("kind"):
            return span
        folder, edition = self.editions[span["alias"]]
        require(span["folder"] == "corpus/" + folder and edition["id"] == span["version"] and
                edition["raw_sha256"] == span["raw_sha256"] and
                edition["normalized_sha256"] == span["text_sha256"], ref + ": source mismatch")
        public = {k: edition[k] for k in META}
        path = span["folder"] + "/reading.json"
        if (ROOT / path).is_file():
            entry = self.read(path).get(str(span["start"]))
            if entry and entry[0] == span["sha256"][:16]:
                public.update(topic=entry[3], question=entry[4], dependencies=entry[5])
        return dict(span, **public)

    def provision(self, row):
        name, number = law.identity(row["provision"])
        info = self.laws["laws"][name]
        return dict(row, title=info["title"], edition=info["edition"], url=info["url"],
                    article=law.heading(number), upstream=law.permalink(self.laws, row))

    def material(self, key):
        point = self.graph["findings"][key]
        book = self.books[key.split("/")[0]]
        report = book["text"]
        _, marker, rest = report.partition("\n## " + point["section"] + "\n")
        require(marker, key + ": missing report section")
        body = rest.split("\n## ", 1)[0].strip()
        require(body, key + ": empty report section")
        spans = {s: self.source(s) for s in point["spans"]}
        proofs = {name: self.graph["proofs"][name] for name in point["proofs"]}
        translations, readings = {}, {}
        for proof in proofs.values():
            for link in proof["evidence"]:
                for name in link.get("interpretations", []):
                    readings[name] = studies.INTERPRETATIONS[name]
                if link["basis"] == "norm":
                    path, unit = link["translation"], link["unit"]
                    item, = [r for r in self.read(path) if r["id"] == unit]
                    translations.setdefault(path, {})[unit] = item
        targets = self.targets.get(key, [])
        evidence = dict(finding=key, title=book["name"], report=point["report"],
                        section=point["section"], body=body, sources=spans, proofs=proofs,
                        translations=translations, interpretations=readings, toolchain=self.toolchain,
                        modules={p: self.graph["imports"][p]["sha256"] for p in point["imports"]},
                        laws=[self.provision(row) for row in self.links.get(key, [])],
                        targets=targets, experiment=self.experiment if targets else {})
        if any(s.get("kind") for s in spans.values()):
            case = self.read(point["report"].rsplit("/", 1)[0] + "/evidence.json")["case"]
            evidence["case"] = {k: v for k, v in case.items() if k != "records"}
        return evidence

    def packet(self, key):
        contents = self.material(key)
        versions = sorted({s["version"] for s in contents["sources"].values()})
        inputs = quality.digest(contents)
        history = self.history.get(key, [])
        return dict(contents, inputs=inputs, versions=versions, history=history,
                    state=records.current(history, inputs, versions))

    def opinion(self, key):
        packet = self.packet(key)
        history = [e for e in packet["history"] if e["axis"] == "semantic"]
        return dict(semantic=packet["state"]["semantic"], inputs=packet["inputs"],
                    record=history[-1]["permalink"] if history else None)
