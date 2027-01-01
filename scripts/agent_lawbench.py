"""Optional cross-repository test. Supply the scripts of a trusted LeanLawBench checkout."""
import argparse
from copy import deepcopy
from functools import partial
import json
from pathlib import Path
import sys

from lean4terms_agent import check, decode, describe, external_records
from lean4terms_agent.contract import digest

HERE = Path(__file__).resolve().parents[1]
DAY = "2026-12-30"
PROFILE = "terms-replies/1"


def renewal(prior, revision="original"):
    q = decode((HERE / "examples/renewal.json").read_bytes())
    q["policy"]["revision"] = revision
    if prior is not None:
        q["evidence"] = [dict(source="synthetic_cycle_log", cycle_id="demo-01",
                              cancelled=12, issued_before_cancel=prior)]
    return q


def ticket(mode, first=True):
    q = decode((HERE / "examples/ticket.json").read_bytes())
    q["policy"]["boundary"] = mode
    q["facts"]["gates"][0] = first
    q["proposed_action"]["eligible"] = [True, False]
    q["evidence"] = [dict(source="synthetic_sale_log", ledger_id="demo-01",
                          issued=3, at=event, count=n) for event, n in [("filing", 1), ("success", 2)]]
    return q


def fixtures():
    # Each tuple is (request, receiver's expected vector, date, generation).
    # Fix these expectations without asking the SDK for a verdict.
    early = renewal(True), [True], DAY, 0
    late = renewal(False), [False], DAY, 0
    other = renewal(True)
    other["proposed_action"]["retained"] = True
    ambiguous = ticket("success")
    ambiguous["evidence"] = []
    return {
        "one-edit": (early, (renewal(True, "one_edit"), [True], DAY, 0)),
        "two-edits": (early, (renewal(True, "both_edits"), [False], DAY, 0)),
        "reason-only": (late, (renewal(False, "both_edits"), [False], DAY, 0)),
        "during": ((ticket("filing"), [False, False], DAY, 0),
                   (ticket("success"), [True, False], DAY, 0)),
        "gate-closed": ((ticket("filing", False), [False, False], DAY, 0),
                        (ticket("success", False), [False, False], DAY, 0)),
        "generation": (late, (renewal(False), [False], DAY, 2)),
        "withdrawn": (early, (renewal(None), None, DAY, 1)),
        "ambiguous": ((ticket("success"), [True, False], DAY, 0), (ambiguous, None, DAY, 1)),
        "day": (early, (renewal(True), [True], "2026-12-31", 0)),
        "proposal": (early, (other, [True], DAY, 0)),
        "unchanged": (late, late),
    }


def expected_row(fixture, index, field):
    q, values, date, generation = fixture
    if values is None:
        raise ValueError("missing evidence")
    version = q["schema_version"]
    basis = describe(version)["basis"]
    facts = q["facts"]
    return dict(key=digest([version, "demo-01"]), field=field, value=values[index],
                source=dict(law="synthetic-terms", article=",".join(basis["findings"]), edition=basis["edition"]),
                calculation=dict(producer="lean4terms-agent", revision=digest([basis, q["policy"]]),
                                 facts=digest([facts, q["evidence"], generation]), as_of=date))


def endpoint(cases, side, bench, spec):
    jobs, bindings, rows = [], {}, {}
    for name, pair in cases.items():
        q, _, date, generation = fixture = pair[side]
        jobs.append(spec.spec(name, "compare_flags", "synthetic", q["proposed_action"]))
        fields = ["retained"] if q["schema_version"] == "renewal.v1" else ["eligible_1", "eligible_2"]
        bindings[name] = {key: partial(expected_row, fixture, i, key) for i, key in enumerate(fields)}
        record = check(q, generation=generation)
        rows[name] = external_records(record, current=q, generation=generation, as_of=date)
    tasks = spec.index(jobs)
    scope = bench.ExternalScope(PROFILE, tasks, digest("joint-claim-equality/1"), bindings)
    return scope, dict(receipt=spec.receipt(PROFILE, tasks), records=rows)


def downstream(fixture):
    request, values, _, generation = fixture
    action = request["proposed_action"]
    claim = [action["retained"]] if "retained" in action else action["eligible"]
    answers = check(request, generation=generation)["result"]["answers"]
    if answers != [values] and not (values is None and len(answers) != 1):
        raise ValueError("incorrect external result")
    # This consumer can use only a unique Boolean vector, never the review decision.
    return None if len(answers) != 1 else claim == answers[0]


def run(bench, spec, rt):
    cases = fixtures()
    old, before = endpoint(cases, 0, bench, spec)
    new, after = endpoint(cases, 1, bench, spec)

    def plan(packet):
        return bench.external_plan(old, new, rt.encode(before).encode(), rt.encode(packet).encode())

    picked = plan(after)
    expected = {"two-edits": ["value"], "during": ["value"], "day": ["as_of"],
                "generation": ["facts"], "proposal": ["task"],
                "withdrawn": ["unverified"], "ambiguous": ["unverified"]}
    if (picked["selection_reasons"] != expected or picked["watch"] != sorted(set(cases) - {"unchanged"})
            or picked["changed"] != ["during", "two-edits"]):
        raise ValueError("unexpected plan")
    local = {k: downstream(pair[int(k in picked["selected"])]) for k, pair in cases.items()}
    full = {k: downstream(pair[1]) for k, pair in cases.items()}
    if local != full:
        raise ValueError("missed downstream change")

    forged = deepcopy(after)
    forged["records"]["during"][0]["value"] = False
    corrupt = plan(forged)
    if "during" not in corrupt["fallback"]:
        raise ValueError("forged field was accepted")
    del forged["records"]["during"]
    unbound = plan(forged)
    if unbound["mode"] != "full" or unbound["selected"] != sorted(cases):
        raise ValueError("missing task did not force full evaluation")
    return dict(profile=PROFILE, matches_full=True, tasks=len(cases), **{
        k: picked[k] for k in ("watch", "changed", "selected", "omitted", "fallback", "selection_reasons")
    }, forged_fallback=corrupt["fallback"], missing_task=unbound["mode"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--checkout", type=Path, required=True, help="trusted local lean-cn-law checkout")
    args = parser.parse_args()
    scripts = args.checkout.absolute() / "scripts"
    if not (scripts / "bench_execution_index.py").is_file():
        parser.error("missing bench_execution_index.py in trusted checkout")
    sys.path.insert(0, str(scripts))
    import bench_execution_index
    import leanlawbench_tasks
    import semantic_agent_runtime

    print(json.dumps(run(bench_execution_index, leanlawbench_tasks, semantic_agent_runtime),
                     indent=2, sort_keys=True))
