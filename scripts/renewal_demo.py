"""Offline check of one proposed reply. No account access, payment or refund tools."""
import argparse
from copy import deepcopy
from hashlib import sha256
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
SCHEMA = ROOT / "schemas/renewal.schema.json"
EXAMPLE = ROOT / "examples/renewal.json"
FINDINGS = ["baidu-netdisk/instruction", "baidu-netdisk/survival"]
PROOFS = ["BaiduSettlement." + name for name in (
    "receiptInsufficient", "sufficientBit", "oneEditInsufficient", "twoEditsWork",
    "answerSound", "evidenceNeeded")]
REVISIONS = ("original", "one_edit", "both_edits")


def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False).encode()


def digest(value):
    return sha256(canonical(value)).hexdigest()


def read(path):
    def unique(pairs):
        result = dict(pairs)
        if len(result) != len(pairs):
            raise ValueError("duplicate JSON key")
        return result

    def reject_number(_):
        raise ValueError("use integer hours only")

    text = sys.stdin.read() if path == "-" else Path(path).read_text(encoding="utf-8-sig")
    return json.loads(text, object_pairs_hook=unique, parse_float=reject_number, parse_constant=reject_number)


def validator(kind):
    from jsonschema import Draft202012Validator

    schema = read(SCHEMA)
    return Draft202012Validator({"$defs": schema["$defs"], "$ref": "#/$defs/" + kind})


def validate(checker, value):
    error = next(checker.iter_errors(value), None)
    if error:
        raise ValueError(f"invalid {error.json_path} ({error.validator})")


def basis(graph=None):
    """Bind the decision to the same public inputs as the report handoff."""
    if str(ROOT) not in sys.path:
        sys.path.insert(0, str(ROOT))
    from scripts import trace_reports as trace

    if graph is None:
        graph = trace.resolve(trace.catalog(read(ROOT / "web/journal.json")))
    scope = trace.handoff(graph, FINDINGS)
    refs = {e["unit"]: e["span"] for name in PROOFS for e in scope["proofs"][name]["evidence"]}
    spans = [refs[k] for k in ("BR03", "BR09", "BR10")]
    edition, = {scope["spans"][s]["version"] for s in spans}
    verifier = [p.read_text(encoding="utf8") for p in (Path(__file__), SCHEMA)]
    return dict(edition=edition, findings=FINDINGS, proofs=PROOFS, spans=spans,
                research_sha256=scope["fingerprint"], verifier_sha256=digest(verifier))


def assess(revision, cancelled, prior):
    """BaiduSettlement.assess, only after checking the receipt and evidence."""
    if revision == "both_edits":
        return False, "completed_only"
    if cancelled == 0:
        return False, "first_hour"
    if prior is None:
        return None, "missing_prior"
    return prior, "prior_instruction" if prior else "no_prior_instruction"


def check_reply(request, edition):
    """Scripted agent: inspect the receipt, consult the synthetic log if necessary, check the reply."""
    policy, facts = request["policy"], request["facts"]
    steps = ["check_receipt"]
    cancel, scheduled = facts["cancelled"], facts["scheduled"]

    def hold(reason):
        status = "needs_evidence" if reason == "missing_prior" else "review"
        return steps + ["hold_reply"], dict(status=status, retained=None, reason=reason)

    if policy["edition"] != edition:
        return hold("wrong_edition")
    if policy["reading"] != "per_cycle":
        return hold("different_reading")
    if facts["displayed"] < cancel or scheduled + 24 != facts["expires"]:
        return hold("inconsistent_receipt")
    if cancel > scheduled:
        return hold("late_cancellation")
    # Never accept a log entry for another cycle or cancellation instant.
    entries = request["evidence"]
    if entries:
        steps.append("validate_log")
    if any(e["cycle_id"] != facts["cycle_id"] or e["cancelled"] != cancel for e in entries):
        return hold("unbound_evidence")
    values = {e["issued_before_cancel"] for e in entries}
    if len(values) > 1 or (cancel == 0 and True in values):
        return hold("conflicting_evidence")
    revision = policy["revision"]
    answer, reason = assess(revision, cancel, None)
    if answer is None:
        steps.append("lookup_issued_before_cancel")
        answer, reason = assess(revision, cancel, next(iter(values), None))
        if answer is None:
            return hold(reason)
    steps.append("check_reply")
    status = "supported" if answer == request["proposed_action"]["retained"] else "contradicted"
    return steps, dict(status=status, retained=answer, reason=reason)


def record(request, context):
    validate(validator("request"), request)
    steps, result = check_reply(request, context["edition"])
    body = dict(request=request, basis=context, steps=steps, result=result)
    return dict(body, sha256=digest(body))


def replay(saved, context, *, against=None):
    validate(validator("record"), saved)
    if against is not None and canonical(against) != canonical(saved["request"]):
        raise ValueError("request mismatch: recompute with current facts, evidence and policy")
    actual = record(saved["request"], context)
    if canonical(saved) != canonical(actual):
        raise ValueError("replay mismatch: check request, evidence, policy, verifier and result")
    return actual


def scenario(template, revision, prior):
    request = deepcopy(template)
    request["policy"]["revision"] = revision
    f = request["facts"]
    request["evidence"] = [] if prior is None else [
        dict(source="synthetic_cycle_log", cycle_id=f["cycle_id"],
             cancelled=f["cancelled"], issued_before_cancel=prior)]
    return request


def walkthrough(context, en):
    sample = read(EXAMPLE)
    print("Synthetic renewal · proposed reply: No instruction survives cancellation."
          if en else "合成退订记录 · 客服拟回复「这笔指令不再保留」。")
    f = sample["facts"]
    print((("Cancelled at {cancelled} h · display at {displayed} h · scheduled debit at {scheduled} h"
            " · expiry at {expires} h") if en else
           "退订生效 {cancelled} 时 · 页面更新 {displayed} 时 · 计划划扣 {scheduled} 时 · 到期 {expires} 时").format(**f))
    labels = (["Receipt only", "Issued earlier", "Not earlier", "Earlier, edit one clause",
               "Earlier, edit both clauses"] if en else
              ["仅有退订回执", "补证 · 取消前已委托", "反例 · 取消前未委托",
               "已委托 · 仅改一条", "已委托 · 同时改两条"])
    cases = [("original", None), ("original", True), ("original", False),
             ("one_edit", True), ("both_edits", True)]
    for label, (revision, prior) in zip(labels, cases, strict=True):
        result = record(scenario(sample, revision, prior), context)["result"]
        answer = ({None: "check the cycle log", True: "retained", False: "not retained"} if en else
                  {None: "补查本期指令是否早于退订生效", True: "保留指令", False: "不保留指令"})
        print(f"  {label} → {result['status']} · {answer[result['retained']]}")
    print("Independent clauses. No payment or refund is inferred. No Lean build was run."
          if en else "两条分别适用。只核对指令保留，不推断扣款或退款。此命令不运行 Lean。")
    print(" · ".join(context["findings"]), context["research_sha256"])


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    inputs = parser.add_mutually_exclusive_group()
    inputs.add_argument("--request", metavar="FILE", help="check one JSON request (- for stdin)")
    inputs.add_argument("--replay", metavar="FILE", help="recompute and verify a JSON record (- for stdin)")
    parser.add_argument("--json", action="store_true", help="emit one replayable record")
    parser.add_argument("--against", metavar="FILE", help="also bind --replay to the current request")
    parser.add_argument("--lang", choices=("zh-CN", "en"), default="zh-CN", help="walkthrough language")
    args = parser.parse_args(argv)
    if args.against is not None and (not args.replay or args.against == args.replay == "-"):
        parser.error("--against requires --replay and only one input can use stdin")
    try:
        context = basis()
        if args.replay:
            if args.against is None:
                output = replay(read(args.replay), context)
            else:
                current = read(args.against)
                validate(validator("request"), current)
                output = replay(read(args.replay), context, against=current)
        elif args.request or args.json:
            output = record(read(args.request or EXAMPLE), context)
        else:
            walkthrough(context, args.lang == "en")
            return 0
        print(json.dumps(output, sort_keys=True, indent=2))
        return 0
    except (ValueError, KeyError, OSError, RecursionError) as exc:
        print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
        return 3


if __name__ == "__main__":
    sys.exit(main())
