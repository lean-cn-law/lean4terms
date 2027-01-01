"""Shadow evaluation of an impact plan. No caller-supplied verdict is trusted."""
import re

from .checks import check, replay
from .contract import encode, fail, snapshot


def _baseline(saved):
    # A historical self-check does not establish freshness or human approval.
    if not isinstance(saved, dict) or saved.get("schema_version") != "agent-receipt.v1":
        return None
    try:
        return replay(saved, current=saved["request"], generation=saved["generation"])
    except (KeyError, ValueError):
        return None


def _reasons(old, current):
    if old is None:
        return ["unverified"]
    before, after = old["request"], current["request"]
    if not isinstance(after, dict) or before["schema_version"] != after.get("schema_version"):
        return ["adapter"]
    reasons = [k for k in ("policy", "facts", "evidence", "proposed_action")
               if encode(before[k]) != encode(after.get(k))]
    if encode(old["generation"]) != encode(current["generation"]):
        reasons.append("generation")
    if old["result"]["status"] == "review":
        reasons.append("unverified_evidence")
    return reasons


def _run(row):
    return check(row["request"], generation=row["generation"])


def compare(previous, current):
    """Verify the baseline, freeze selection, then check it against a full rerun.

    previous maps synthetic task IDs to v1 receipts. The receiver supplies each
    current request and generation separately, including the complete live key set.
    """
    batch = snapshot({"previous": previous, "current": current})
    previous, current = batch["previous"], batch["current"]
    if not isinstance(previous, dict) or not isinstance(current, dict):
        fail("invalid_batch")
    keys = previous.keys() | current.keys()
    if not 1 <= len(keys) <= 64 or not all(re.fullmatch(r"demo-[0-9]{2,8}", k) for k in keys):
        fail("invalid_batch")
    for row in current.values():
        if not isinstance(row, dict) or row.keys() != {"request", "generation"}:
            fail("invalid_batch")
    jobs = sorted(current)
    baseline = {k: _baseline(previous[k]) for k in jobs if k in previous}
    reasons = {}
    for key in jobs:
        why = _reasons(baseline[key], current[key]) if key in baseline else ["new"]
        if why:
            reasons[key] = why

    # Selection must not depend on the after-results. A missing dependency is an
    # error even if it changes only provenance and not the proposed verdict.
    local = {k: _run(current[k]) if k in reasons else baseline[k] for k in jobs}
    full = {k: _run(current[k]) for k in jobs}
    if encode(local) != encode(full):
        fail("selection_mismatch")

    rows, fallback = {}, []
    for key in jobs:
        old, new = baseline.get(key), full[key]
        after = new["result"]
        row = dict(status=after["status"], reason=after["reason"], sha256=new["sha256"],
                   review_binding="new" if key not in baseline else "unverified", changes=None)
        if ((key in baseline and old is None) or after["status"] == "review"
                or "unverified_evidence" in reasons.get(key, [])):
            fallback.append(key)
        if old is not None:
            earlier = old["result"]
            before, live = old["request"], new["request"]
            row["review_binding"] = "same_inputs" if encode(old) == encode(new) else "stale"
            row["changes"] = dict(
                answers=earlier["answers"] != after["answers"],
                status=earlier["status"] != after["status"],
                reason=earlier["reason"] != after["reason"],
                need=earlier["need"] != after["need"],
                research=old["basis"]["research_sha256"] != new["basis"]["research_sha256"],
                edition=before["policy"]["edition"] != live["policy"]["edition"],
                policy=any(before["policy"].get(k) != live["policy"].get(k)
                           for k in before["policy"].keys() | live["policy"].keys() if k != "edition"),
                facts=before["facts"] != live["facts"],
                proposal=before["proposed_action"] != live["proposed_action"],
                evidence=before["evidence"] != live["evidence"],
                generation=old["generation"] != new["generation"])
        rows[key] = row
    removed = sorted(previous.keys() - current.keys())
    return dict(schema_version="agent-comparison.v1", mode="shadow",
                selected=list(reasons), selection_reasons=reasons,
                omitted=[k for k in jobs if k not in reasons], removed=removed,
                watch=sorted(set(reasons) | set(removed)),
                changed=[k for k in jobs if rows[k]["changes"] and rows[k]["changes"]["answers"]],
                fallback=fallback, rows=rows, matches_full=True)
