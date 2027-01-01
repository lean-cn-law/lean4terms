"""Project only single-valued answers into LeanLawBench's external Boolean format."""
from datetime import date

from .checks import replay
from .contract import digest, fail


def external_records(saved, *, current, as_of, generation=0):
    """Never turn a missing, ambiguous or out-of-scope answer into False.

    The receiving side must supply its own tasks and local replays. Empty rows
    force fallback for a consumer expecting one or more Boolean fields.
    """
    if not isinstance(as_of, str):
        fail("invalid_date")
    try:
        if date.fromisoformat(as_of).isoformat() != as_of:
            fail("invalid_date")
    except ValueError:
        fail("invalid_date")
    record = replay(saved, current=current, generation=generation)
    answers = record["result"]["answers"]
    if len(answers) != 1:
        return []
    request, basis = record["request"], record["basis"]
    renewal = request["schema_version"] == "renewal.v1"
    facts = request["facts"]
    field_names = ["retained"] if renewal else [f"eligible_{i}" for i in range(1, facts["issued"])]
    key = digest([request["schema_version"], facts["cycle_id" if renewal else "ledger_id"]])
    # "law" is a field in the transport. These are synthetic models of terms,
    # never a claim about the legal status of a text or its application.
    source = dict(law="synthetic-terms", article=",".join(basis["findings"]), edition=basis["edition"])
    calc = dict(producer="lean4terms-agent", revision=digest([basis, request["policy"]]),
                facts=digest([facts, request["evidence"], generation]), as_of=as_of)
    return [dict(key=key, field=name, source=source.copy(), calculation=calc.copy(), value=value)
            for name, value in zip(field_names, answers[0], strict=True)]
