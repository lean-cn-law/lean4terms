"""Versioned, deterministic receipts. Checking never dispatches the proposed action."""
from . import ticket
from .contract import MAX_REQUEST, basis, digest, encode, entry, fail, renewal_module, snapshot, validate

NEXT = {"supported": "keep_for_review", "contradicted": "revise_reply",
        "needs_evidence": "ask_for_evidence", "review": "human_review"}


def _renewal(request, edition):
    steps, old = renewal_module().check_reply(request, edition)
    if old["status"] == "review":
        return steps, [], old["reason"], None, {}
    if old["status"] == "needs_evidence":
        return steps, [[False], [True]], old["reason"], "issued_before_cancel", {}
    return steps, [[old["retained"]]], old["reason"], None, {}


ADAPTERS = {"renewal.v1": ("retained", _renewal), "ticket.v1": ("eligible", ticket.assess)}


def check(request, *, generation=0):
    """Check one complete proposed reply against all compatible answers."""
    if type(generation) is not int or not 0 <= generation <= 9007199254740991:
        fail("invalid_generation")
    request = snapshot(request, MAX_REQUEST)
    version = validate(request)
    context = basis(version)
    field, assess = ADAPTERS[version]
    proposed = request["proposed_action"][field]
    if type(proposed) is bool:
        proposed = [proposed]
    steps, answers, reason, need, extra = assess(request, context["edition"])
    if not answers:
        status = "review"
    elif proposed not in answers:
        status = "contradicted"
    elif len(answers) > 1:
        status = "needs_evidence"
    else:
        status = "supported"
    result = dict(status=status, reason=reason, next=NEXT[status], answers=answers,
                  need=need, **extra)
    body = dict(schema_version="agent-receipt.v1", generation=generation, request=request, basis=context,
                steps=steps, result=result)
    return dict(body, sha256=digest(body))


def _legacy(request):
    """Recompute the original renewal receipt without running the report graph."""
    info = entry("renewal.v1")
    basis = info["basis"]
    basis.pop("context_spans")
    basis["verifier_sha256"] = info["legacy_verifier_sha256"]
    steps, result = renewal_module().check_reply(request, basis["edition"])
    body = dict(request=request, basis=basis, steps=steps, result=result)
    return dict(body, sha256=digest(body))


def replay(saved, *, current, generation=0):
    """Require an independently supplied current request. Return a fresh v1 receipt."""
    saved = snapshot(saved)
    actual = check(current, generation=generation)
    request = actual["request"]
    if not isinstance(saved, dict) or encode(saved.get("request")) != encode(request):
        fail("request_mismatch")
    expected = actual
    if not generation and "schema_version" not in saved and request["schema_version"] == "renewal.v1":
        expected = _legacy(request)
    if encode(expected) != encode(saved):
        fail("replay_mismatch")
    return actual
