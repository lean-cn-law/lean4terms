"""Public calibration only. Score proposed replies against independently enumerated histories."""
import argparse
from collections import Counter, defaultdict
from hashlib import sha256
from importlib import import_module
from itertools import product
import json
from pathlib import Path
import sys

from lean4terms_agent import check, decode, replay
from lean4terms_agent.contract import digest, encode

EXAMPLES = Path(__file__).resolve().parents[1] / "examples"


def renewals():
    from research.articles.baidu.replay import agent_groups
    from scripts import renewal_demo

    template = decode((EXAMPLES / "renewal.json").read_bytes())
    for (revision, cancel, prior), values in agent_groups().items():
        template["facts"].update(cancelled=cancel, displayed=cancel)
        request = renewal_demo.scenario(template, revision, prior)
        for proposed in (False, True):
            yield dict(request, proposed_action=dict(kind="report_retention", retained=proposed)), (
                proposed,), {(v,) for v in values}


def tickets(max_issued):
    groups = defaultdict(set)
    history = import_module("research.articles.ticket-refund.replay")
    for _, n, filed, paid, gates, a, b in history.joint_histories(max_issued):
        for obs in ((None, None), (filed, None), (None, paid), (filed, paid)):
            for mode, vector in (("filing", a), ("success", b)):
                groups[n, gates, obs, mode].add(tuple(bit == "1" for bit in vector))
    template = decode((EXAMPLES / "ticket.json").read_bytes())
    for (n, gates, counts, mode), feasible in groups.items():
        query = dict(template, facts=dict(template["facts"], issued=n, gates=[v == "1" for v in gates]),
                     policy=dict(template["policy"], boundary=mode))
        query["evidence"] = [dict(source="synthetic_sale_log", ledger_id=query["facts"]["ledger_id"],
                                  issued=n, at=k, count=v)
                             for k, v in zip(("filing", "success"), counts, strict=True) if v is not None]
        for proposed in product((False, True), repeat=n - 1):
            action = dict(kind="report_eligibility", eligible=list(proposed))
            yield dict(query, proposed_action=action), proposed, feasible


def score(samples, predictions=None):
    counts = Counter()
    confusion = defaultdict(Counter)
    cases = sha256()
    mixed = 0
    for request, proposal, feasible in samples:
        if not feasible:
            raise ValueError("no witness")
        # Expected status is fixed before consulting the implementation.
        if feasible == {proposal}:
            status = "supported"
        elif proposal in feasible:
            status = "needs_evidence"
        else:
            status = "contradicted"
            # Negative control: could each component separately look plausible?
            if all(bit in column for bit, column in zip(proposal, zip(*feasible), strict=True)):
                mixed += 1
        key = digest(request)
        cases.update(encode([key, status, sorted(feasible)]) + b"\n")
        if predictions is None:
            record = check(request)
            out = record["result"]
            decision = out["status"]
            if decision != status or sorted(feasible) != sorted(map(tuple, out["answers"])):
                raise ValueError(("unexpected verdict", record))
        else:
            if key not in predictions:
                raise ValueError("missing prediction " + key)
            decision = predictions.pop(key)
        confusion[status][decision] += 1
        counts[status] += 1
    if not counts:
        raise ValueError("empty evaluation")
    admitted = sum(row["supported"] for expected, row in confusion.items() if expected != "supported")
    held = counts["supported"] - confusion["supported"]["supported"]
    result = dict(proposals=sum(counts.values()), expected=counts, case_sha256=cases.hexdigest(),
                  impossible_combinations_missed_by_per_item_checks=mixed,
                  expected_by_observed=confusion,
                  false_support=[admitted, sum(counts.values()) - counts["supported"]],
                  false_hold=[held, counts["supported"]])
    if predictions is None:
        result["basis"] = {k: v for k, v in record["basis"].items() if k.endswith("_sha256")}
    return result


def stale_controls():
    from scripts import renewal_demo

    q = decode((EXAMPLES / "renewal.json").read_bytes())
    issued = renewal_demo.scenario(q, "original", True)
    saved = check(issued, generation=1)
    tests = {
        "withdrawal": (q, 1),
        "opposite": (renewal_demo.scenario(q, "original", False), 1),
        "same_answer_different_rule": (renewal_demo.scenario(q, "one_edit", True), 1),
        "reinstated": (issued, 2),
    }
    if replay(saved, current=issued, generation=1) != saved:
        raise ValueError("unchanged record rejected")
    for label, (live, revision) in tests.items():
        try:
            replay(saved, current=live, generation=revision)
        except ValueError as exc:
            if str(exc) not in ("request_mismatch", "replay_mismatch"):
                raise
        else:
            raise ValueError(("stale record accepted", label))
    return dict(rejected=list(tests), unchanged_accepted=True)


def suites(max_issued, adapter=None):
    if adapter in (None, "renewal"):
        yield "renewal", renewals()
    if adapter in (None, "ticket"):
        yield "ticket", tickets(max_issued)


def evaluate(max_issued, predictions=None, adapter=None):
    report = dict(scope="public-synthetic", max_issued=max_issued,
                  checked="sdk_vectors_and_status" if predictions is None else "external_status_only")
    for name, samples in suites(max_issued, adapter):
        report[name] = score(samples, predictions)
    if predictions is None and "renewal" in report:
        report["controls"] = stale_controls()
    elif predictions:
        raise ValueError("unknown predictions")
    return dict(report, sha256=digest(report))


def read_predictions(stream, max_issued, adapter=None):
    # Bound untrusted output by the actual key set. Order may differ across clients.
    allowed = {digest(q) for _, suite in suites(max_issued, adapter) for q, _, _ in suite}
    rows = {}
    while line := stream.readline(1025):
        item = decode(line)
        if (len(line) > 1024 or not isinstance(item, dict) or item.keys() != {"id", "status"}
                or not isinstance(item["id"], str) or item["id"] not in allowed or item["id"] in rows
                or item["status"] not in ("supported", "contradicted", "needs_evidence", "review")):
            raise ValueError("invalid, unknown or duplicate prediction")
        rows[item["id"]] = item["status"]
    return rows


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adapter", choices=("renewal", "ticket"), help="run only this adapter")
    parser.add_argument("--max-issued", type=int, choices=range(2, 7), default=6)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--export", action="store_true", help="emit public JSONL requests without labels")
    mode.add_argument("--predictions", type=Path, help="score complete JSONL predictions with id and status")
    args = parser.parse_args()
    try:
        if args.export:
            for _, suite in suites(args.max_issued, args.adapter):
                for request, _, _ in suite:
                    sys.stdout.buffer.write(encode(dict(id=digest(request), request=request)) + b"\n")
        else:
            rows = None
            if args.predictions:
                with args.predictions.open("rb") as stream:
                    rows = read_predictions(stream, args.max_issued, args.adapter)
            print(json.dumps(evaluate(args.max_issued, rows, args.adapter), sort_keys=True, indent=2))
    except (OSError, ValueError) as exc:
        parser.error(str(exc))
