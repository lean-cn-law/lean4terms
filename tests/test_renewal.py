"""Public synthetic evidence, scripted replies, and independent decision checks."""
from contextlib import redirect_stderr, redirect_stdout
from copy import deepcopy
from io import StringIO
from itertools import product
import json
import subprocess
import sys
import unittest
from unittest.mock import patch

from jsonschema import Draft202012Validator

from lean4terms import site
from scripts import renewal_demo as demo
from research.articles.baidu import replay
from scripts import journal, renewal_page, trace_reports


class RenewalTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.books = journal.load()
        cls.graph = trace_reports.resolve(cls.books)
        cls.context = demo.basis(cls.graph)
        cls.sample = demo.read(demo.EXAMPLE)
        cls.groups = replay.agent_groups()

    def check(self, req):
        return demo.record(req, self.context)["result"]

    def test_schema_and_cli_round_trip(self):
        schema = demo.read(demo.SCHEMA)
        Draft202012Validator.check_schema(schema)
        validator = Draft202012Validator(schema)
        validator.validate(self.sample)
        output = StringIO()
        with patch.object(demo, "basis", return_value=self.context), redirect_stdout(output):
            self.assertEqual(demo.main(["--json"]), 0)
            first = output.getvalue()
            saved = json.loads(first)
            validator.validate(saved)
            self.assertEqual(saved["result"]["status"], "needs_evidence")
            self.assertEqual(saved["steps"], ["check_receipt", "lookup_issued_before_cancel", "hold_reply"])
            with patch("sys.stdin", StringIO(first)):
                self.assertEqual(demo.main(["--replay", "-"]), 0)
            self.assertEqual(output.getvalue(), first * 2)
            for malformed in ('{"facts":1,"facts":2}', 'NaN', '0.5', '{}', first):
                with patch("sys.stdin", StringIO(malformed)), redirect_stderr(StringIO()):
                    self.assertEqual(demo.main(["--request", "-"]), 3)

    def test_missing_is_distinct_from_negative_and_edits_have_different_effects(self):
        for rev, prior, claim in product(demo.REVISIONS, (None, False, True), (False, True)):
            req = demo.scenario(self.sample, rev, prior)
            req["proposed_action"]["retained"] = claim
            result = self.check(req)
            answer = False if rev == "both_edits" else prior
            self.assertIs(result["retained"], answer)
            expected = "needs_evidence" if answer is None else "supported" if claim == answer else "contradicted"
            self.assertEqual(result["status"], expected)

    def test_boundary_and_scope(self):
        sample = deepcopy(self.sample)
        sample["facts"].update(cancelled=24, displayed=25)
        self.assertEqual(self.check(sample)["status"], "needs_evidence")
        self.assertTrue(self.check(demo.scenario(sample, "original", True))["retained"])
        sample["facts"]["cancelled"] = 0
        self.assertFalse(self.check(sample)["retained"])
        self.assertEqual(self.check(demo.scenario(sample, "original", True))["status"], "review")
        for section, key, value, reason in [
            ("facts", "displayed", 11, "inconsistent_receipt"),
            ("facts", "scheduled", 23, "inconsistent_receipt"),
            ("policy", "reading", "standing_mandate", "different_reading"),
            ("policy", "edition", "other-edition", "wrong_edition"),
        ]:
            req = deepcopy(self.sample)
            req[section][key] = value
            self.assertEqual(self.check(req), dict(status="review", reason=reason, retained=None))
        late = deepcopy(self.sample)
        late["facts"].update(cancelled=25, displayed=25)
        self.assertEqual(self.check(late)["reason"], "late_cancellation")

    def test_evidence_must_belong_to_the_same_event_and_agree(self):
        for rev in demo.REVISIONS:
            req = demo.scenario(self.sample, rev, True)
            req["evidence"] += demo.scenario(self.sample, rev, False)["evidence"]
            self.assertEqual(self.check(req)["reason"], "conflicting_evidence")
            for field, replacement in [("cancelled", 13), ("cycle_id", "demo-02")]:
                req = demo.scenario(self.sample, rev, False)
                req["evidence"][0][field] = replacement
                self.assertEqual(self.check(req), dict(status="review", retained=None, reason="unbound_evidence"))

    def test_invalid_inputs_never_become_replies(self):
        for field, value in [("cancelled", -1), ("cancelled", True), ("extra", 1), ("cycle_id", "real")]:
            req = deepcopy(self.sample)
            req["facts"][field] = value
            with self.assertRaises(ValueError):
                self.check(req)
        for field, value in [("kind", "refund"), ("retained", 1)]:
            req = deepcopy(self.sample)
            req["proposed_action"][field] = value
            with self.assertRaises(ValueError):
                self.check(req)

    def test_replay_checks_the_derivation_even_if_the_envelope_is_rehashed(self):
        saved = demo.record(self.sample, self.context)
        for key, replacement in [
            ("steps", ["check_reply"]),
            ("result", dict(status="supported", retained=False, reason="no_prior_instruction")),
            ("request", demo.scenario(self.sample, "original", False)),
            ("basis", dict(self.context, research_sha256="0"*64)),
        ]:
            changed = dict(saved, **{key: replacement})
            changed.pop("sha256")
            changed["sha256"] = demo.digest(changed)
            with self.assertRaisesRegex(ValueError, "replay mismatch"):
                demo.replay(changed, self.context)
        with self.assertRaisesRegex(ValueError, "replay mismatch"):
            demo.replay(saved, dict(self.context, verifier_sha256="0"*64))

    def test_current_request_is_checked_at_the_process_boundary(self):
        def invoke(*args, payload="", expected=0):
            proc = subprocess.run([sys.executable, "-B", "-X", "utf8", str(demo.ROOT / "scripts/renewal_demo.py"),
                                   *args], input=payload, capture_output=True, text=True, encoding="utf-8")
            self.assertEqual(proc.returncode, expected, proc.stderr)
            if expected:
                self.assertFalse(proc.stdout)
                return json.loads(proc.stderr)["error"]
            return proc.stdout

        first = invoke("--request", "-",
                       payload=json.dumps(demo.scenario(self.sample, "original", True)))
        saved = json.loads(first)
        self.assertEqual(saved["result"]["status"], "contradicted")
        self.assertIn("validate_log", saved["steps"])
        self.assertEqual(invoke("--replay", "-", payload=first), first)
        # Removing the log restores an open question. Replaying a genuine old
        # decision alone cannot establish that it answers the current request.
        error = invoke("--replay", "-", "--against", str(demo.EXAMPLE), payload=first, expected=3)
        self.assertIn("request mismatch", error)
        receipt = demo.record(self.sample, self.context)
        verified = invoke("--replay", "-", "--against", str(demo.EXAMPLE), payload=json.dumps(receipt))
        self.assertEqual(json.loads(verified), receipt)
        for rev in ("one_edit", "both_edits"):
            with self.assertRaisesRegex(ValueError, "request mismatch"):
                demo.replay(saved, self.context, against=demo.scenario(self.sample, rev, True))

    def test_ambiguity_and_minority_bound(self):
        # With c hours until cancellation, c of the 25 possible issue times are earlier.
        minimum = sum(min(c, 25 - c) for c in range(25))
        for rev, known in product(demo.REVISIONS, (False, True)):
            need = not known and rev != "both_edits"
            self.assertEqual(replay.metrics(self.groups, rev, known),
                             dict(total=625, retained=0 if rev == "both_edits" else 300,
                                  uncertain=600 if need else 0, forced_errors=minimum if need else 0))
        with patch.object(demo, "assess", return_value=(False, "missing_prior")):
            with self.assertRaises(ValueError):
                list(replay.agent_answers(self.groups))

    def test_bilingual_page_uses_matching_records_only(self):
        sample, runs = renewal_page.examples(self.graph, self.groups)
        for lang in site.LOCALES:
            ed = journal.Edition(self.books, lang, self.graph)
            self.assertIn('href="renewal.html"', ed.home())
            self.assertIn('href="../renewal.html"', ed.report(self.books["baidu-netdisk"]))
            html = renewal_page.render(ed, (sample, runs), self.groups)
            portable = renewal_page.render(ed, (sample, runs), self.groups, standalone=True)
            site.Links().feed(html)
            self.assertEqual(html.count("data-run="), len(runs))
            self.assertEqual(portable.count("data-run="), len(runs))
            self.assertNotIn("src=", portable)
            self.assertNotIn('href="http', portable)
            self.assertIn('download="renewal.schema.json"', portable)
            self.assertIn("theorem evidenceNeeded", portable)
            for rec in runs.values():
                self.assertIn(rec["sha256"], html)
                self.assertIn(rec["sha256"], portable)
        bad = dict(self.groups)
        bad.pop(next(iter(bad)))
        with self.assertRaises(ValueError):
            renewal_page.examples(self.graph, bad)
        for rec in runs.values():
            demo.replay(rec, self.context)

    def test_receipt_example_exposes_equality_boundary(self):
        c = self.sample["facts"]["cancelled"]
        # Just before vs simultaneous, with identical visible receipt fields.
        for issue in (c-1, c):
            req = demo.scenario(self.sample, "original", issue < c)
            outcome = self.check(req)
            self.assertIs(outcome["retained"], issue != c)
            self.assertIn(outcome["retained"], self.groups["original", c, None])
