"""Regression checks of the portable, deterministic receiver boundary."""
from copy import deepcopy
from io import BytesIO
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch

from jsonschema import Draft202012Validator

from lean4terms_agent import check, compare, decode, describe, external_records, receipt_schema, replay
from lean4terms_agent.contract import MAX_BYTES, digest, encode
from scripts import agent_catalog, agent_eval, agent_lawbench, renewal_demo, trace_reports

ROOT = Path(__file__).resolve().parents[1]
DAY = agent_lawbench.DAY
renewal, ticket = agent_lawbench.renewal, agent_lawbench.ticket


def sample(name):
    return decode((ROOT / "examples" / (name + ".json")).read_bytes())


def cli(*args, data=b""):
    return subprocess.run([sys.executable, "-I", "-B", "-m", "lean4terms_agent", *args],
                          input=data, cwd=ROOT, capture_output=True, timeout=45)


class Contracts(unittest.TestCase):
    def test_generated_provenance_and_first_demo(self):
        graph = trace_reports.resolve(trace_reports.catalog(trace_reports.load(ROOT / "web/journal.json")))
        self.assertEqual(agent_catalog.render(graph), agent_catalog.PATH.read_text(encoding="utf8"))
        old = renewal_demo.basis(graph)
        for revision, prior in product(renewal_demo.REVISIONS, (None, False, True)):
            req = renewal(prior, revision)
            receipt = renewal_demo.record(req, old)
            self.assertEqual(replay(receipt, current=req), check(req))
            with self.assertRaisesRegex(ValueError, "replay_mismatch"):
                replay(receipt, current=req, generation=1)
        for version in ("renewal.v1", "ticket.v1"):
            desc = describe(version)
            basis = desc["basis"]
            self.assertEqual(set(desc["sections"]), set(basis["findings"]))
            self.assertEqual({p for names in desc["modules"].values() for p in names}, set(basis["proofs"]))
            self.assertEqual(set(desc["proof_spans"]), set(basis["proofs"]))
            self.assertEqual(set(desc["anchors"]), set(basis["spans"] + basis["context_spans"]))
            for key, ref in desc["anchors"].items():
                self.assertTrue(ref["url"].startswith("https://"))
                self.assertEqual(key in basis["spans"], ref["version"] == basis["edition"])
                self.assertEqual(ref["sha256"], graph["spans"][key]["sha256"])

    def test_bundled_schemas_and_output_ownership(self):
        schema = receipt_schema()
        Draft202012Validator.check_schema(schema)
        validator = Draft202012Validator(schema)
        for req in (renewal(None), renewal(True), renewal(False), sample("ticket"), ticket("filing"),
                    ticket("success"), ticket("success", False)):
            record = check(req)
            validator.validate(record)
            self.assertEqual(replay(record, current=req), record)
            prior = deepcopy(req)
            req.clear()
            self.assertEqual(record["request"], prior)
            record["basis"]["proofs"].clear()
            self.assertTrue(check(prior)["basis"]["proofs"])
            with self.assertRaisesRegex(ValueError, "replay_mismatch"):
                replay(record, current=prior)

    def test_malformed_json_and_python_values(self):
        for raw in (b'{"a":1,"a":1}', b'{"x":NaN}', b"1.1", b"\xff", b"["*1500, b" "*(MAX_BYTES+1)):
            with self.assertRaises(ValueError):
                decode(raw)
        req = sample("renewal")
        for key, value in [("cancelled", 12.0), ("cancelled", True), ("cycle_id", "demo-01\n"),
                           ("cycle_id", "customer"), ("customer", "private"), ("displayed", 2**53)]:
            with self.assertRaises(ValueError):
                check(dict(req, facts=dict(req["facts"], **{key: value})))
        for bad in (None, [], 0, {"schema_version": []}, dict(req, evidence=()),
                    dict(req, evidence=renewal(True)["evidence"] * 9),
                    dict(req, proposed_action={"kind": "refund", "retained": True})):
            with self.assertRaises(ValueError):
                check(bad)
        for gen in (True, -1, 1.0, 2**53):
            with self.assertRaisesRegex(ValueError, "invalid_generation"):
                check(req, generation=gen)

    def test_rehash_cannot_replace_recomputation(self):
        req = renewal(True)
        for key in ("request", "basis", "steps", "result"):
            record = check(req)
            record[key].clear()
            record.pop("sha256")
            record["sha256"] = digest(record)
            with self.assertRaises(ValueError):
                replay(record, current=req)
        with self.assertRaisesRegex(ValueError, "request_mismatch"):
            replay(check(req), current=renewal(None))
        with self.assertRaisesRegex(ValueError, "replay_mismatch"):
            replay(check(req, generation=1), current=req, generation=2)

    def test_cli_stdin_exit_and_private_fields(self):
        req = sample("ticket")
        proc = cli("check", "-", data=encode(req))
        self.assertEqual((proc.returncode, decode(proc.stdout)), (0, check(req)))
        fresh = cli("replay", "-", "--against", "examples/ticket.json", data=proc.stdout)
        self.assertEqual((fresh.returncode, fresh.stdout), (0, proc.stdout))
        stale = cli("replay", "-", "--against", "examples/renewal.json", data=proc.stdout)
        self.assertEqual((stale.returncode, stale.stdout), (3, b""))
        self.assertEqual(cli("replay", "-").returncode, 2)
        invalid = cli("check", "-", data=encode(dict(req, customer="never-echo-this")))
        self.assertEqual((invalid.returncode, invalid.stdout), (3, b""))
        self.assertNotIn(b"never-echo-this", invalid.stderr)


class JointReplies(unittest.TestCase):
    def test_only_complete_vectors_may_be_used(self):
        q = sample("ticket")
        result = check(q)["result"]
        self.assertEqual(result["status"], "contradicted")
        self.assertEqual(result["answers"], [[False, False], [True, False], [True, True]])
        self.assertEqual(result["cutoffs"], [[1, 1], [2, 2], [3, 3]])
        q["facts"]["gates"][0] = False
        result = check(q)["result"]
        self.assertEqual((result["answers"], result["cutoffs"]), ([[False, False], [False, True]],
                                                                  [[1, 2], [3, 3]]))
        self.assertEqual((result["status"], result["need"]), ("needs_evidence", "issued_at_success"))
        q["evidence"] = [dict(ticket("success")["evidence"][1], count=3)]
        self.assertEqual(check(q)["result"]["status"], "supported")
        q["policy"]["unit"] = "whole_order"
        self.assertEqual(check(q)["result"]["status"], "review")

    def test_partial_observations_and_gate_exceptions(self):
        filing, success = ticket("filing"), ticket("success")
        self.assertEqual(check(filing)["result"]["answers"], [[False, False]])
        self.assertEqual(check(success)["result"]["answers"], [[True, False]])
        success["evidence"] = [dict(success["evidence"][0], count=2)]
        self.assertEqual(check(success)["result"]["cutoffs"], [[2, 2], [3, 3]])
        success["facts"]["gates"] = [True, False]
        result = check(success)["result"]
        self.assertEqual((result["reason"], result["need"]), ("same_answers", None))
        self.assertEqual(result["cutoffs"], [[2, 3]])
        success["policy"]["boundary"] = "filing"
        self.assertEqual(check(success)["result"]["reason"], "fixed_filing")

    def test_reject_unbound_or_unreachable_ledgers_even_if_masked(self):
        q = ticket("success", False)
        a, b = q["evidence"]
        for evidence, reason in [
            ([dict(a, ledger_id="demo-99")], "unbound_evidence"),
            ([dict(b, issued=2)], "unbound_evidence"),
            ([dict(a, count=3), b], "conflicting_evidence"),
            ([a, dict(a, count=2)], "conflicting_evidence"),
            ([dict(b, count=4)], "conflicting_evidence"),
        ]:
            result = check(dict(q, evidence=evidence))["result"]
            self.assertEqual((result["status"], result["reason"], result["answers"]),
                             ("review", reason, []))
        self.assertEqual(check(dict(q, policy=dict(q["policy"], edition="unknown")))["result"]["reason"],
                         "wrong_edition")
        for change in ({"issued": 2}, {"gates": [True]}, {"refunded": 1},
                       {"refunded": False}, {"gates": [1, 0]}):
            with self.assertRaises(ValueError):
                check(dict(q, facts=dict(q["facts"], **change)))

    def test_all_cutoffs_separated_or_collapsed(self):
        q = sample("ticket")
        for n in range(2, 33):
            q["proposed_action"]["eligible"] = [False] * (n - 1)
            for opened in (True, False):
                q["facts"].update(issued=n, gates=[opened] * (n - 1))
                result = check(q)["result"]
                self.assertEqual(len(result["answers"]), n if opened else 1)
                self.assertEqual(result["status"], "needs_evidence" if opened else "supported")


class Impact(unittest.TestCase):
    def test_distinct_axes_and_complete_comparison(self):
        a, b = renewal(True), renewal(False)
        cases = [
            (a, renewal(True, "one_edit"), 0, ("policy",)),
            (b, renewal(False, "both_edits"), 0, ("policy", "reason")),
            (a, renewal(None), 0, ("answers", "status", "reason", "evidence", "need")),
            (a, a, 2, ("generation",)),
            (b, b, 0, ()),
            (b, dict(b, proposed_action=dict(kind="report_retention", retained=True)), 0, ("status", "proposal")),
            (a, dict(a, policy=dict(a["policy"], edition="unknown")), 0,
             ("edition", "answers", "status", "reason")),
        ]
        previous = {f"demo-{i:02}": check(old) for i, (old, *_rest) in enumerate(cases)}
        current = {f"demo-{i:02}": dict(request=q, generation=g) for i, (_, q, g, _) in enumerate(cases)}
        report = compare(previous, current)
        self.assertTrue(report["matches_full"])
        self.assertEqual(report["omitted"], ["demo-04"])
        self.assertEqual(report["changed"], ["demo-02", "demo-06"])
        self.assertEqual(report["fallback"], ["demo-06"])
        for i, (*_, axes) in enumerate(cases):
            row = report["rows"][f"demo-{i:02}"]
            self.assertEqual({k for k, value in row["changes"].items() if value}, set(axes))
            self.assertEqual(row["review_binding"], "stale" if axes else "same_inputs")
        with patch("lean4terms_agent.compare._reasons", return_value=[]):
            with self.assertRaisesRegex(ValueError, "selection_mismatch"):
                compare(previous, current)

    def test_added_removed_and_untrusted_baseline(self):
        old = check(renewal(True))
        old["result"]["status"] = "supported"
        previous = {"demo-10": old, "demo-99": old}
        current = {k: dict(request=renewal(True), generation=0) for k in ("demo-10", "demo-11")}
        result = compare(previous, current)
        self.assertEqual(result["removed"], ["demo-99"])
        self.assertEqual(result["fallback"], ["demo-10"])
        self.assertEqual(result["selection_reasons"], {"demo-10": ["unverified"], "demo-11": ["new"]})
        self.assertIsNone(result["rows"]["demo-10"]["changes"])
        self.assertNotIn("cycle_id", json.dumps(result))
        for malformed in ({"demo-10": {}}, {"invalid": current["demo-10"]}, {"demo-10": None}):
            with self.assertRaises(ValueError):
                compare(previous, malformed)

    def test_bridge_does_not_guess_boolean_values(self):
        for q in (renewal(None), sample("ticket"), dict(ticket("success"), evidence=[])):
            self.assertEqual(external_records(check(q), current=q, as_of=DAY), [])
        for old, live in agent_lawbench.fixtures().values():
            for case in (old, live):
                q, expected, date, generation = case
                rows = external_records(check(q, generation=generation), current=q,
                                        generation=generation, as_of=date)
                self.assertEqual([e["value"] for e in rows], expected or [])
                for i, row in enumerate(rows):
                    self.assertEqual(row, agent_lawbench.expected_row(case, i, row["field"]))
        with self.assertRaises(ValueError):
            external_records(check(renewal(True)), current=renewal(None), as_of=DAY)
        with self.assertRaises(ValueError):
            external_records(check(renewal(True)), current=renewal(True), as_of="2026-02-30")

    def test_independent_public_calibration_includes_counterexamples(self):
        report = agent_eval.evaluate(4)
        self.assertEqual(report["renewal"]["proposals"], 444)
        self.assertEqual(report["ticket"]["impossible_combinations_missed_by_per_item_checks"], 36)
        for name in ("renewal", "ticket"):
            self.assertEqual(report[name]["false_hold"][0], 0)
            self.assertEqual(report[name]["false_support"][0], 0)
            self.assertTrue(report[name]["false_hold"][1] and report[name]["false_support"][1])

    def test_external_predictions_require_exact_coverage(self):
        samples = list(agent_eval.tickets(2))
        lines = [encode(dict(id=digest(q), status="supported")) + b"\n" for q, *_ in samples]
        rows = agent_eval.read_predictions(BytesIO(b"".join(reversed(lines))), 2, "ticket")
        result = agent_eval.evaluate(2, rows.copy(), "ticket")["ticket"]
        wrong, total = result["false_support"]
        self.assertEqual(wrong, total)
        self.assertGreater(wrong, 0)
        self.assertEqual(result["false_hold"][0], 0)
        with self.assertRaises(ValueError):
            agent_eval.read_predictions(BytesIO(lines[0] * 2), 2, "ticket")
        with self.assertRaisesRegex(ValueError, "unknown"):
            agent_eval.evaluate(2, dict(rows, unexpected="review"), "ticket")
        with self.assertRaisesRegex(ValueError, "missing"):
            agent_eval.evaluate(2, {}, "ticket")
