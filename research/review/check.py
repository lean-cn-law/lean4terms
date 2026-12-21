"""Generate a local review packet per finding. Optional technical checks are run from source."""
import argparse
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
import traceback

ROOT = Path(__file__).resolve().parents[2]
if __name__ == "__main__":
    sys.path[:0] = [str(ROOT), str(ROOT / "src")]

from lean4terms.studies import load, require, unique
from research.mutations import check as mutations, quality
from research.review import material, render
from scripts import research_gate, trace_reports as trace


def save(path, content):
    if not isinstance(content, str):
        content = json.dumps(content, ensure_ascii=False, indent=2) + "\n"
    raw = content.encode()
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(raw)
    return sha256(raw).hexdigest()


def replay(folder, log, expected):
    """Accept only the target set and digest printed by the just-completed subprocess."""
    if not expected:
        return {}
    data = (folder / "mutations.log").read_bytes()
    process = log["runs"]["mutations"]
    require(process["exit_code"] == 0 and process["output_sha256"] == sha256(data).hexdigest(),
            "Missing or changed mutation log")
    lines = data.decode().splitlines()
    run = lines[0].replace("\\", "/")
    require(re.fullmatch(r"artifacts/runs/mutations-\d{8}T\d{12}Z", run), "Unexpected mutation path")
    path = ROOT / run / "execution.json"
    require(path.resolve() == path, "Unexpected mutation location")
    evidence = load(path)
    rows = evidence["targets"]
    require(evidence["status"] == "passed" and "Verified targets " + quality.digest(rows) in lines,
            "Changed or incomplete mutation replay")
    reports = unique((r["id"], r) for r in rows)
    require(set(reports) == set(expected), "Mutation scope changed")
    return reports


def verify(keys, packets, folder, log):
    scope = research_gate.plan(keys)
    needed = {name for p in packets for name in p["proofs"]}
    require(set(keys) <= set(scope["findings"]) and needed <= set(scope["proofs"]),
            "Verification omits a selected proof")
    log["scope"] = scope
    research_gate.verify(scope, folder, log)
    reports = replay(folder, log, scope["mutation_targets"])
    for p in packets:
        for target in p["targets"]:
            report = reports[target["id"]]
            require(report["pin"] == target["pin"] and report["finding"] == p["finding"],
                    "Mismatched target version")
    return reports


def emit(folder, packets, commit, technical, reports):
    index = ["# 按论点复核", "", "核验提交　" + (commit or "本地材料未绑定提交"),
             "", "技术状态限这次联合专项。任一环节失败均不引用该轮结果。另三项按各论点已登记的意见判断。", ""]
    files = {}
    for packet in packets:
        key = packet["finding"]
        packet["state"]["technical"] = technical
        packet["commit"] = commit
        packet["replays"] = {r["id"]: reports[r["id"]] for r in packet["targets"] if r["id"] in reports}
        doc = render.render(packet, commit, packet["replays"])
        files[key + ".json"] = save(folder / (key + ".json"), packet)
        files[key + ".md"] = save(folder / (key + ".md"), doc)
        index.append(f"- [{key}]({key}.md)　{packet['section']} · " + render.state_text(packet["state"]))
    files["index.md"] = save(folder / "index.md", "\n".join(index) + "\n")
    return files


def now():
    return datetime.now(timezone.utc)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--finding", action="append", help="Exact report/claim. Repeat for a union.")
    group.add_argument("--all", action="store_true", help="All report findings. Default: mutation pilot.")
    parser.add_argument("--verify", action="store_true", help="Run the scoped gate before attaching results.")
    args = parser.parse_args()
    targets = load(mutations.HERE / "targets.json")
    books = trace.catalog(load(ROOT / "web/journal.json"))
    graph = trace.resolve(books)
    keys = material.selection(args.finding, args.all, graph, targets)
    folder = ROOT / "artifacts/runs" / now().strftime("review-packets-%Y%m%dT%H%M%S%fZ")
    folder.mkdir(parents=True)
    print(folder.relative_to(ROOT), flush=True)
    commit = quality.revision()
    log = dict(started_at=now().isoformat(), cwd=".", argv=sys.argv, python=sys.version,
               lean_toolchain=trace.text("lean-toolchain").strip(), commit=commit, findings=keys,
               status="failed", technical="not_run", exit_code=1, full_source=False)
    try:
        mutations.sources(targets, graph)
        catalog = material.Catalog(books, graph, targets, load(mutations.HERE / "audit.json"))
        packets = [catalog.packet(k) for k in keys]
        log["inputs"] = {p["finding"]: p["inputs"] for p in packets}
        reports = {}
        if args.verify:
            log["technical"] = "failed"
            try:
                reports = verify(keys, packets, folder, log)
            except Exception:
                log["files"] = emit(folder, packets, commit, "failed", {})
                raise
            log["technical"] = "passed"
        require(quality.revision() == commit, "Checkout changed while preparing packets")
        log["files"] = emit(folder, packets, commit, log["technical"], reports)
        log.update(status="generated", exit_code=0)
        print(len(packets), "packets, technical:", log["technical"])
    except Exception:
        log["error"] = traceback.format_exc()
        raise
    finally:
        log["finished_at"] = now().isoformat()
        save(folder / "execution.json", log)


if __name__ == "__main__":
    main()
