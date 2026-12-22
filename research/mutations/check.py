"""Run the public, offline mutation pilot against compiled clauses and replay in Lean."""
import argparse
from collections import Counter
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
if __name__ == "__main__":
    sys.path[:0] = [str(ROOT), str(ROOT / "src")]

from lean4terms import agreements, analyzers
from lean4terms.studies import load, require, unique
from research.mutations import audit, quality
from research.review import material
from research.mutations.experiment import CODES, FEES, LIMITS, TRUTH, evaluate, plan
from scripts import trace_reports as trace

CMD = ["lake", "env", "lean", "-j2", "--stdin"]
LABELS = {"M01": "swap", "M02": "negate", "M03": "modality", "M04": "exceptionAt",
          "M05": "conditionAt", "M06": "connect", "M07": "cutoff", "M08": "complement",
          "M09": "reverseOrder"}
VALUES = {"+": ".yes", "-": ".no", "?": ".unknown"}
FIELDS = {"id", "finding", "proof", "span", "index", "query", "inputs", "seed", "controls", "pin"}
QUARK = "Lean4Terms.Analysis.Alibaba.QuarkLocks"
INPUTS = ("targets.json", "check.py", "experiment.py", "Replay.lean",
          "audit.json", "audit.py", "quality.py", "Profiles.lean", "Retest.lean")
HELPERS = {"Lean4Terms.Mutations.Profiles." + x for x in ("yesBoth", "bothYes", "noEither")}


def identifier(name):
    require(re.fullmatch(r"Lean4Terms(\.[A-Za-z_]\w*)+", name), "Unsafe Lean reference")
    return name


def sources(rows, graph):
    """Only splice checked, registered identifiers into the kernel input."""
    require(isinstance(rows, list) and rows, "No mutation targets")
    require(len({r["id"] for r in rows}) == len(rows) ==
            len({(r["span"], r["index"]) for r in rows}), "Duplicate mutation target")
    symbols, proofs = {}, set()
    for row in rows:
        key, name, ref = row["id"], identifier(row["proof"]), row["span"]
        require(set(row) == FIELDS and re.fullmatch("[a-z]+(-[a-z]+)*", key), "Target fields")
        require(type(row["index"]) is int and row["index"] >= 0, key + ": rule index")
        finding = graph["findings"][row["finding"]]
        span = graph["spans"][ref]
        require(name in finding["proofs"] and ref in finding["spans"] and "/CN/" in span["folder"],
                key + ": finding")
        unit = "paragraph_" + str(span["start"])
        for lemma in audit.statements(row):
            proof = graph["proofs"][identifier(lemma)]
            require(any(r["span"] == ref and r["unit"] == unit and r["basis"] == "clause"
                        for r in proof["evidence"]), key + ": direct evidence")
            require(proof["module"] == name.rsplit(".", 1)[0].replace(".", "/") + ".lean",
                    key + ": proof module")
            proofs.add(lemma)
        symbols[ref] = identifier(agreements.namespace(span["alias"]) + "." + unit)
    return symbols, sorted(proofs)


def export(rows, graph, run):
    symbols, proofs = sources(rows, graph)
    aliases = sorted({graph["spans"][ref]["alias"] for ref in symbols})
    owners = {k: identifier(agreements.REGISTRY[k]["module"]) for k in aliases}
    modules = sorted({name.rsplit(".", 1)[0] for name in proofs} | set(owners.values()))
    run("build", ["lake", "build", *modules])
    imports = "import Lean\n" + "".join(f"import {m}\n" for m in modules)
    code = imports + agreements.EXPORT + agreements.REACH
    for sym in symbols.values():
        ns = sym.rsplit(".", 1)[0]
        code += f"#eval IO.println (toJson ({ns}.agreement.version, exportClause {sym})).compress\n"
    for name in proofs:
        code += f"#print axioms {name}\nrun_cmd logInfo (traceClaim (← getEnv) `{name}).compress\n"
    for key in aliases:
        code += quality.checks(identifier(agreements.namespace(key)), owners[key])
    raw = run("export", CMD, code)
    gate_proofs = {module + "." + name for module in owners.values()
                   for name in ("everyRuleHasWitness", "everyInputMatters")}
    dependencies = analyzers.audit(raw, set(proofs) | gate_proofs)
    data = [json.loads(s, object_pairs_hook=unique) for s in raw.splitlines() if s.startswith("[")]
    clauses = dict(zip(symbols, data[:len(symbols)], strict=True))
    reach = unique(data[len(symbols):])
    require(set(reach) == set(proofs), "Incomplete proof reachability")
    for row in rows:
        require(all(symbols[row["span"]] in reach[name] for name in audit.statements(row)),
                row["id"] + ": missing Lean dependency")
    documents = [json.loads(s, object_pairs_hook=unique) for s in raw.splitlines() if s.startswith("{")]
    editions = quality.editions(aliases, documents, clauses, graph["spans"])
    return imports, symbols, clauses, dependencies, editions


def fingerprint(row, span, clause):
    module = identifier(row["proof"]).rsplit(".", 1)[0].replace(".", "/") + ".lean"
    proof_digest = sha256(trace.text(module).encode()).hexdigest()
    payload = [span, clause, proof_digest, {k: v for k, v in row.items() if k != "pin"}]
    return sha256(json.dumps(payload, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()


def validate(row, span, version, clause):
    key = row["id"]
    require(version == span["version"] and clause["start"] == span["start"]
            and clause["hash"] == span["sha256"][:16], key + ": version or paragraph")
    require(row["index"] < len(clause["rules"]), key + ": missing rule")
    rule = clause["rules"][row["index"]]
    expected = [rule[k] for k in ("actor", "force", "action", "counterpart", "reading", "way")]
    require(row["query"] == expected and rule["way"] == "direct", key + ": changed query")
    inputs = rule["required"] + rule["excluded"] + rule["any_of"]
    if rule["force"] == "priority":
        require(len(rule["overrides"]) == 1 and rule["overrides"][0] in clause["needs"],
                key + ": priority binding")
        inputs.append("verifiedScope")
    if rule["action"] in LIMITS:
        expected = ("AKZ", 2355, 5) if LIMITS[rule["action"]] == 7 else ("AKX", 2384, 6)
        require((span["alias"], span["start"], row["index"]) == expected and
                row["proof"] == QUARK + ".interval", key + ": day model")
    require(inputs == row["inputs"] and len(set(inputs)) == len(inputs), key + ": input order")
    seed, extra = row["seed"], row["controls"]
    require(isinstance(seed, dict) and seed and isinstance(extra, dict)
            and not seed.keys() & extra.keys(), key + ": repeated or missing seed")
    samples = {**seed, **extra}
    require(set(samples.values()) == set(TRUTH) and
            all(len(s) == len(inputs) and set(s) <= set(TRUTH) for s in samples),
            key + ": need true, false and unknown cases")
    pin = fingerprint(row, span, clause)
    require(row["pin"] == pin, key + ": review changed inputs " + pin)
    return rule


def lean_list(items):
    return "[" + ", ".join(items) + "]"


def operation(change):
    if change.code == "M10":
        return {"+": ".assumeYes", "-": ".assumeNo"}[change.arg]
    return "." + LABELS[change.code] + ("" if change.arg is None else f" {change.arg}")


def answer(result):
    detail = result.consequence
    if isinstance(detail, int):
        outcome = f".fee {detail}"
    else:
        outcome = {None: ".none", "special": ".special", "general": ".general"}[detail]
    return f"⟨{VALUES[result.scope]}, {VALUES[result.mirror]}, {outcome}⟩"


def assertion(symbol, index, change, replay):
    if change.code == "M07":
        fn = f"boundary {QUARK}.onDay {QUARK}.mismatch {symbol} {index}"
        inputs = lean_list(map(str, replay))
        results = lean_list(f"some ({VALUES[a.scope]}, {VALUES[b.scope]})" for a, b in replay.values())
    else:
        fn = f"experiment {symbol} {index} ({operation(change)})"
        inputs = lean_list(lean_list(VALUES[v] for v in key) for key in replay)
        results = lean_list(f"some ({answer(a)}, {answer(b)})" for a, b in replay.values())
    return f"List.map ({fn}) {inputs} = {results}"


def certificates(rows, spans, symbols, clauses, notes):
    goals, reports = {}, []
    for row in rows:
        key, ref, index = row["id"], row["span"], row["index"]
        version, clause = clauses[ref]
        rule = validate(row, spans[ref], version, clause)
        ops = list(plan(rule))
        prefix = "Lean4Terms.Mutations." + key.replace("-", "_")
        symbol = symbols[ref]
        goals[prefix + "_plan"] = (f": ({symbol}.rules[{index}]?).map changes = some "
                                    + lean_list(map(operation, ops)) + " := by decide +kernel")
        goals[prefix + "_scope"] = audit.profile(row, symbol, rule)
        codes = {ch.code for ch in ops}
        records = []
        candidates = {}
        for n, op in enumerate(ops):
            record, table = evaluate(row, clause, op)
            if op.code == "M10" and op.arg == "+":
                candidates = quality.candidates(row, table)
            name = f"{prefix}_{op.code}_{n}"
            goals[name] = ": " + assertion(symbol, index, op, table) + " := by decide +kernel"
            if record["status"] == "control":
                checks = []
                if op.code != "M10":
                    for statement in audit.statements(row):
                        check, goal = audit.retest(row, symbol, statement, op, operation(op), name)
                        goals[check["theorem"]] = goal
                        checks.append(check)
                record["audit"] = audit.diagnose(row, rule, notes[key], op, table, record["witness"], checks)
            records.append(dict(record, theorem=name))
        require({m["audit"]["key"] for m in records if "audit" in m} == set(notes[key]["controls"]),
                key + ": review changed control coverage")
        reports.append(dict(id=key, pin=row["pin"], finding=row["finding"], span=ref,
                            profile=prefix + "_scope", candidates=candidates,
                            proof=row["proof"], query=row["query"], inputs=row["inputs"], rule=rule,
                            not_applicable=[c for c in CODES if c not in codes], mutations=records))
    return goals, reports


def replay_source(imports, goals):
    source = imports
    for path in ("Replay.lean", "Retest.lean", "Profiles.lean"):
        source += re.sub(r"(?m)^import [\w.]+$", "", trace.text("research/mutations/" + path)) + "\n"
    require(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|extern)\b", source),
            "Unsupported Lean replay source")
    source += "\nopen Lean4Terms Lean4Terms.Agreements Lean4Terms.Mutations Lean4Terms.Mutations.Profiles\n"
    source += "set_option maxHeartbeats 14000000\n"
    source += "set_option maxRecDepth 16000\n"
    for name in sorted(HELPERS):
        source += f"#print axioms {name}\n"
    for name, goal in goals.items():
        source += f"theorem {identifier(name)} {goal}\n#print axioms {name}\n"
    return source


def now():
    return datetime.now(timezone.utc)


def select(rows, targets):
    if not targets:
        return rows
    result = [row for row in rows if row["id"] in targets]
    require(len(result) == len(set(targets)) == len(targets) and
            {r["id"] for r in result} == set(targets), "Unknown or duplicate target")
    return result


def verdict(reports, full):
    records = [m for r in reports for m in r["mutations"]]
    codes = Counter(m["code"] for m in records)
    require(records and (not full or set(codes) == set(CODES)), "Missing mutation family")
    counts = Counter(m["status"] for m in records)
    attributions = Counter(m["audit"]["classification"] for m in records if "audit" in m)
    require(sum(attributions.values()) == counts["control"], "Unaudited control")
    # A new equivalence needs inspection, even when both evaluators agree.
    unresolved = []
    for row in reports:
        for m in row["mutations"]:
            equal_fee = m["code"] == "M08" and FEES[row["query"][2]] == 50
            expected = {"equivalent_in_domain"} if equal_fee else {"seed", "control"}
            if m["status"] not in expected:
                unresolved.append(m["theorem"])
    return dict(status="failed" if unresolved else "passed", unresolved=unresolved,
                comparisons=sum(m["domain"] for m in records),
                counts=counts, by_code=codes, control_audit=attributions)


def verified_summary(selection=None):
    """Return this run’s measured data. No prior logs or partial failures supply results."""
    summary = None
    folder = ROOT / "artifacts/runs" / now().strftime("mutations-%Y%m%dT%H%M%S%fZ")
    folder.mkdir(parents=True)
    print(folder.relative_to(ROOT), flush=True)
    result = dict(status="incomplete", steps=[], started_at=now().isoformat(), argv=sys.argv,
                  python=sys.version, lean_toolchain=trace.text("lean-toolchain").strip(),
                  selection=selection,
                  inputs={p: sha256((HERE / p).read_bytes()).hexdigest() for p in INPUTS})

    def save():
        (folder / "execution.json").write_text(
            json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")

    def run(label, cmd, code=""):
        step = dict(name=label, cwd=".", argv=cmd, started_at=now().isoformat(),
                    input_sha256=sha256(code.encode()).hexdigest())
        result["steps"].append(step)
        save()
        if code:
            (folder / (label + ".lean")).write_bytes(code.encode())
        try:
            proc = subprocess.run(cmd, input=code.encode(), capture_output=True, cwd=ROOT, timeout=600)
        except subprocess.TimeoutExpired as exc:
            raw = (exc.stdout or b"") + (exc.stderr or b"")
            (folder / (label + ".log")).write_bytes(raw)
            step.update(finished_at=now().isoformat(), exit_code=None, timeout=exc.timeout,
                        output_sha256=sha256(raw).hexdigest())
            raise
        raw = proc.stdout + proc.stderr
        (folder / (label + ".log")).write_bytes(raw)
        step.update(finished_at=now().isoformat(), exit_code=proc.returncode,
                    output_sha256=sha256(raw).hexdigest())
        require(not proc.returncode, label + " failed: " + raw.decode(errors="replace")[-1200:])
        return proc.stdout.decode()

    save()
    try:
        commit = quality.revision()
        registered = load(HERE / "targets.json")
        notes = load(HERE / "audit.json")
        rows = select(registered, selection)
        books = trace.catalog(load(ROOT / "web/journal.json"))
        graph = trace.resolve(books)
        catalog = material.Catalog(books, graph, registered, notes)
        imports, symbols, clauses, result["original_axioms"], editions = export(rows, graph, run)
        goals, reports = certificates(rows, graph["spans"], symbols, clauses, notes)
        result["targets"] = reports
        raw = run("replay", CMD, replay_source(imports, goals))
        result["replay_axioms"] = analyzers.audit(raw, set(goals) | HELPERS)
        result.update(verdict(reports, not selection))
        if result["status"] == "passed":
            report = audit.render(reports, notes).encode()
            (folder / "audit.md").write_bytes(report)
            result["audit_sha256"] = sha256(report).hexdigest()
            require(quality.revision() == commit, "Checkout changed during verification")
            summary = quality.measure(result, rows, graph, editions, commit, catalog)
            for name, body in (("quality.json", json.dumps(summary, ensure_ascii=False, sort_keys=True,
                                                           indent=2) + "\n"),
                               ("quality.md", quality.render(summary))):
                (folder / name).write_bytes(body.encode())
                result[name + "_sha256"] = sha256(body.encode()).hexdigest()
            print("Verified targets", quality.digest(reports))
        print(len(reports), "targets,", sum(result["counts"].values()), "mutations,",
              result["comparisons"], "comparisons,", len(goals), "kernel checks")
        print(dict(result["counts"]), "unresolved", result["unresolved"])
        print("Additional controls:", dict(result["control_audit"]))
        return summary
    except Exception as exc:
        result.update(status="timeout" if isinstance(exc, subprocess.TimeoutExpired) else "error",
                      error=str(exc))
        raise
    finally:
        result["finished_at"] = now().isoformat()
        save()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", action="append", help="Registered target ID. Repeat for a union.")
    args = parser.parse_args()
    return int(verified_summary(args.target) is None)


if __name__ == "__main__":
    sys.exit(main())
