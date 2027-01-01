"""Joint eligibility for one synthetic sale. See Ticket.jointAnswers and jointHistory."""
from .contract import fail


def assess(request, edition):
    policy, facts = request["policy"], request["facts"]
    log = request["evidence"]
    n, gates = facts["issued"], facts["gates"]
    proposed = request["proposed_action"]["eligible"]
    steps = ["check_ledger"]

    def hold(reason):
        return steps + ["hold_reply"], [], reason, None, {}

    if len(gates) != n - 1 or len(proposed) != n - 1:
        fail("incomplete_ticket_vector")
    if policy["edition"] != edition:
        return hold("wrong_edition")
    if policy["unit"] != "ticket":
        return hold("whole_order")
    if log:
        steps.append("validate_log")
    if any(row["ledger_id"] != facts["ledger_id"] or row["issued"] != n for row in log):
        return hold("unbound_evidence")
    counts = {}
    for row in log:
        count = row["count"]
        if count > n or counts.setdefault(row["at"], count) != count:
            return hold("conflicting_evidence")
    # The first valid filing succeeded. Only purchases could occur in between.
    if counts.get("filing", 1) > counts.get("success", n):
        return hold("conflicting_evidence")
    at = policy["boundary"]
    if at == "filing":
        lo, hi = 1, counts.get("success", n)
    else:
        lo, hi = counts.get("filing", 1), n
    if at in counts:
        lo = hi = counts[at]

    # Ticket.sameAnswers: repeated vectors form a contiguous interval, even
    # when an individual ticket's gate is closed. Never take a Cartesian product.
    steps.append("joint_cutoffs")
    answers, cutoffs = [], []
    for k in range(lo, hi + 1):
        vector = [gate and i < k for i, gate in enumerate(gates, 1)]
        if answers and vector == answers[-1]:
            cutoffs[-1][1] = k
        else:
            answers.append(vector)
            cutoffs.append([k, k])
    need = None
    if proposed not in answers:
        reason = "incompatible_ledger"
    elif len(answers) > 1:
        reason, need = "missing_cutoff", "issued_at_" + at
    else:
        reason = "fixed_" + at if lo == hi else "same_answers"
    return steps + ["check_reply"], answers, reason, need, {"cutoffs": cutoffs}
