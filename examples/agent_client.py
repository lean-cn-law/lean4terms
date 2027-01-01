"""A receiver using only the installed SDK and the two synthetic request files."""
import argparse
from copy import deepcopy
import json
from pathlib import Path
import sys

from lean4terms_agent import check, compare, decode, replay

HERE = Path(__file__).resolve().parent


def make_batch():
    renewal = decode((HERE / "renewal.json").read_bytes())
    ticket = decode((HERE / "ticket.json").read_bytes())
    issued = deepcopy(renewal)
    facts = issued["facts"]
    issued["evidence"] = [dict(source="synthetic_cycle_log", cycle_id=facts["cycle_id"],
                               cancelled=facts["cancelled"], issued_before_cancel=True)]
    changed = deepcopy(issued)
    changed["policy"]["revision"] = "one_edit"
    exact = deepcopy(ticket)
    exact["facts"]["gates"][0] = False
    exact["evidence"] = [dict(source="synthetic_sale_log", ledger_id="demo-01",
                              issued=3, at="success", count=3)]
    waiting = deepcopy(exact)
    waiting["policy"]["boundary"] = "filing"

    previous, current = {}, {}
    for job, old, new, generation in [
        ("demo-01", renewal, issued, 1),        # gain a record
        ("demo-02", issued, renewal, 2),        # withdraw it
        ("demo-03", issued, changed, 0),        # one clause changes, same answer
        ("demo-04", ticket, ticket, 0),         # unchanged joint contradiction
        ("demo-05", ticket, exact, 1),          # gate exception plus a cutoff
        ("demo-06", exact, waiting, 0),         # successful payment no longer dates filing
        ("demo-07", issued, issued, 2),         # identical rows, different generation
    ]:
        previous[job] = check(old)
        current[job] = dict(request=new, generation=generation)
    return dict(previous=previous, current=current)


def run(batch):
    report = compare(**batch)
    for job, row in report["rows"].items():
        live = batch["current"][job]
        try:
            replay(batch["previous"][job], current=live["request"], generation=live["generation"])
        except ValueError:
            verified = False
        else:
            verified = True
        if verified != (row["review_binding"] == "same_inputs"):
            raise RuntimeError("replay and comparison disagree")
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--emit-batch", action="store_true", help="emit input for lean4terms-agent compare")
    mode.add_argument("--predict", action="store_true", help="score public evaluation requests on stdin")
    args = parser.parse_args()
    if args.predict:
        for line in sys.stdin.buffer:
            row = decode(line)
            result = check(row["request"])["result"]
            print(json.dumps(dict(id=row["id"], status=result["status"])))
    else:
        batch = make_batch()
        print(json.dumps(batch if args.emit_batch else run(batch), indent=2, sort_keys=True))
