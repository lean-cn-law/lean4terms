"""Quality accounting must not assign proof or review credit outside its denominator."""
from copy import deepcopy
import subprocess
import unittest
from unittest.mock import Mock, patch

from research.mutations import quality as q


def example(row):
    records = []
    for value in "+-":
        cases = {**row["seed"], **row["controls"]}
        examples = [dict(input=s, original=dict(scope=a)) for s, a in cases.items()]
        records.append(dict(code="M10", arg=value, examples=examples, status="control", domain=9,
                            theorem=row["id"] + value))
    return dict(rule={"excluded": ["exemption"]}, mutations=records, not_applicable=["M08"],
                id=row["id"], pin=row["pin"], span=row["span"], candidates={}, profile=row["id"] + "_scope")


class Samples(unittest.TestCase):
    def setUp(self):
        self.row = dict(id="a", pin="pin", span="s", inputs=["due", "exemption"],
                        seed={"+-": "+", "++": "-"}, controls={"+?": "?", "??": "?"})

    def test_one_fact_at_a_time_and_no_automatic_credit_for_a_question_mark(self):
        result = q.contrasts(self.row, example(self.row))
        self.assertEqual(result["exceptions"], {"exemption": ("+-", "++")})
        self.assertEqual(result["unknowns"], {"due": None, "exemption": ("+?", "++")})
        row = dict(self.row, seed={"+-": "+", "-+": "-"}, controls={"-?": "-", "??": "?"})
        result = q.contrasts(row, example(row))
        self.assertIsNone(result["exceptions"]["exemption"])
        self.assertIsNone(result["unknowns"]["exemption"])

    def test_table_suggestions_are_separate_from_the_fixed_measure(self):
        from research.mutations.experiment import Answer
        table = {k: (Answer(v), Answer("+")) for k, v in {"?-": "?", "+-": "+", "-+": "-"}.items()}
        report = example(self.row)
        report["candidates"] = q.candidates(self.row, table)
        result = q.contrasts(self.row, report)
        self.assertEqual(result["suggestions"], {"due": {"?-": "?", "+-": "+"}})
        self.assertIsNone(result["unknowns"]["due"])

    def test_needs_fixed_replayed_inputs_in_both_readouts(self):
        report = example(self.row)
        report["mutations"][0]["examples"].pop()
        with self.assertRaisesRegex(ValueError, "fixed case"):
            q.contrasts(self.row, report)
        report["mutations"].pop()
        with self.assertRaisesRegex(ValueError, "M10"):
            q.contrasts(self.row, report)

    def test_equivalence_and_ineligible_pairs_are_not_mutation_hits(self):
        row = dict(alias="A", finding="f", positive="+", exceptions={}, unknowns={"x": None},
                   counts=dict(seed=1, control=2, equivalent_in_domain=1, survived=1),
                   comparisons=50, ineligible_pairs=4)
        docs = {"A": dict(units=2, explanatory=1, effects=4, conditional=2, nonempty=2, excluded=0, inputs=3)}
        result = q.summarize([row, row], docs, {"f": dict(semantic="disputed", court=["court"])})
        self.assertEqual(result["profiles"], q.ratio(2, 4))
        self.assertEqual(result["mutations"]["numerator"], 6)
        self.assertEqual(result["mutations"]["denominator"], 8)
        self.assertEqual(result["mutations"]["ineligible_pairs"], 8)
        self.assertEqual(result["exceptions"]["denominator"], 0)
        self.assertEqual(result["independent"], q.ratio(0, 1))
        self.assertEqual(result["disputes"], q.ratio(1, 1))
        with self.assertRaisesRegex(ValueError, "denominator"):
            q.ratio(3, 2)

    def test_only_direct_court_evidence_counts(self):
        graph = dict(findings={"f": dict(spans=["a", "b"], seeAlso=["g"]), "g": dict(spans=["c"])},
                     spans={"a": {}, "b": dict(kind="comparison"), "c": dict(kind="court")})
        catalog = Mock()
        catalog.opinion.return_value = dict(semantic="pending")
        self.assertEqual(q.evidence(graph, "f", catalog)["court"], [])
        self.assertEqual(q.evidence(graph, "g", catalog)["court"], ["c"])


class Integrity(unittest.TestCase):
    def setUp(self):
        self.catalog = Mock()
        self.catalog.opinion.return_value = dict(semantic="pending")
        self.row = dict(id="a", index=0, pin="pin", span="s", finding="f",
                        inputs=["due", "exemption"], seed={"+-": "+", "++": "-"}, controls={"+?": "?"})
        self.graph = dict(spans={"s": dict(alias="FS", version="v", start=10)}, findings={"f": dict(spans=["s"])})
        self.docs = {"FS": dict(version="v", product="飞书", units=3, explanatory=1, effects=5, inputs=4,
                                conditional=2, nonempty=2, excluded=1, witness="w", sensitivity="i")}
        self.result = dict(status="passed", targets=[example(self.row)], inputs={}, lean_toolchain="x",
                           original_axioms={"w": [], "i": []}, replay_axioms={"a_scope": [], "a+": [], "a-": []})

    @patch.object(q.trace, "handoff", return_value=dict(fingerprint="abc"))
    def test_partial_selection_denominators_and_gaps(self, handoff):
        summary = q.measure(self.result, [self.row], self.graph, self.docs, None, self.catalog)
        totals = summary["total"]
        self.assertEqual(totals["modeled_units"]["numerator"], 2)
        self.assertEqual(totals["profiles"], q.ratio(1, 5))
        self.assertEqual(totals["independent"], q.ratio(0, 1))
        self.assertEqual(set(totals), set(q.TITLES))
        self.assertEqual(totals, summary["products"]["飞书"])
        self.assertIn("due", q.render(summary))
        self.assertIn("未绑定提交", q.render(summary))
        self.assertIsNone(summary["verified_commit"])
        self.assertEqual(summary, q.measure(self.result, [self.row], self.graph, self.docs, None, self.catalog))

    @patch.object(q.trace, "handoff", return_value=dict(fingerprint="abc"))
    def test_current_independent_opinions_count_even_if_revision_is_needed(self, handoff):
        for opinion in ("retain", "revise", "stale", "dispute", "investigate", "pending"):
            self.catalog.opinion.return_value = dict(semantic=opinion)
            data = q.measure(self.result, [self.row], self.graph, self.docs, None, self.catalog)
            self.assertEqual(data["total"]["independent"]["numerator"], int(opinion in {"retain", "revise"}))

    def test_failures_missing_certificates_and_duplicate_effects(self):
        for changes in (dict(status="timeout"), dict(status="failed"), dict(status="incomplete"),
                        dict(replay_axioms={"a+": [], "a-": []}), dict(original_axioms={"w": []}),
                        dict(targets=[]), dict(targets=[example(dict(self.row, pin="stale"))])):
            with self.assertRaises(ValueError):
                q.measure(dict(self.result, **changes), [self.row], self.graph, self.docs, None, self.catalog)
        second = dict(self.row, id="b")
        self.result["targets"].append(example(second))
        with self.assertRaisesRegex(ValueError, "wrong effect"):
            q.measure(self.result, [self.row, second], self.graph, self.docs, None, self.catalog)

    @patch.object(q.inventory, "load_all", return_value={"FS": ()})
    @patch.object(q.agreements, "reconcile", return_value=dict(units=1, explanatory=0))
    def test_target_must_occur_in_edition_and_every_condition_needs_a_witness(self, reconcile, inventory):
        clause = dict(rules=[dict(required=["x"], excluded=[], any_of=[])])
        doc = dict(document=dict(version="v", clauses=[clause]), witnesses=[False])
        for target in (clause, dict(rules=[])):
            with self.assertRaises(ValueError):
                q.editions(["FS"], [deepcopy(doc)], {"s": ("v", target)}, self.graph["spans"])
        doc["witnesses"] = [True]
        editions = q.editions(["FS"], [doc], {"s": ("v", clause)}, self.graph["spans"])
        self.assertEqual(editions["FS"]["nonempty"], 1)

    @patch.object(subprocess, "check_output")
    def test_clean_commit_identity_or_no_credit(self, cmd):
        cmd.side_effect = [b"M changed", OSError(), b"", b"unavailable", b"", b"a"*40]
        for _ in range(3):
            self.assertIsNone(q.revision())
        self.assertEqual(q.revision(), "a"*40)


if __name__ == "__main__":
    unittest.main()
