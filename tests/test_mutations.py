"""Negative controls for the public semantic mutation runner. No Lean build in unit tests."""
from copy import deepcopy
import unittest

from research.mutations import audit, check as runner
from research.mutations.experiment import Answer, Change, compare, evaluate, plan
from scripts import research_gate


def sample(force="power", required=("role", "direction"), excluded=(), any_of=(), action="transfer"):
    rule = dict(actor="provider", force=force, action=action, counterpart="user", reading="common",
                way="direct", required=list(required), excluded=list(excluded), any_of=list(any_of),
                overrides=["special"] if force == "priority" else [])
    row = dict(id="test", index=0, inputs=list(required + excluded + any_of),
               seed={"++": "+", "+-": "-", "+?": "?"}, controls={"-+": "-"})
    if force == "priority":
        row["inputs"].append("verifiedScope")
    return row, dict(rules=[rule], needs=["special"])


class Experiments(unittest.TestCase):
    def test_transfer_scope_and_mirror(self):
        row, clause = sample()
        snapshot = deepcopy(clause)
        for code in ("M01", "M03"):
            self.assertEqual(compare(row, clause, Change(code), "++"), (Answer("+"), Answer("?", "+")))
        self.assertEqual(compare(row, clause, Change("M05", 1), "+-"), (Answer("-"), Answer("+")))
        self.assertEqual(compare(row, clause, Change("M06"), "-+"), (Answer("-"), Answer("+")))
        self.assertEqual(snapshot, clause)

    def test_negation_and_omitted_exception(self):
        row, clause = sample("ban", ("account",), ("legal",))
        self.assertEqual(compare(row, clause, Change("M02"), "+-"), (Answer("+"), Answer("?", "+")))
        self.assertEqual(compare(row, clause, Change("M04", 0), "++"), (Answer("-"), Answer("+")))
        self.assertEqual(compare(row, clause, Change("M04", 0), "+?"), (Answer("?"), Answer("+")))
        self.assertNotIn(Change("M03"), list(plan(clause["rules"][0])))

    def test_other_ground_survives_and_different_readings_do_not_merge(self):
        row, clause = sample()
        rule = clause["rules"][0]
        clause["rules"].append(dict(rule, required=["direction"], reading="another"))
        self.assertEqual(compare(row, clause, Change("M01"), "++")[1], Answer("?", "+"))
        clause["rules"].append(dict(rule, required=["direction"]))
        self.assertEqual(compare(row, clause, Change("M01"), "++")[1], Answer("+", "+"))

    def test_alternative_does_not_discard_required_input(self):
        row, clause = sample("effect", ("task",), (), ("time", "trigger"))
        for facts, pair in (("++-", "+-"), ("++?", "+?"), ("-++", "--"), ("+++", "++")):
            self.assertEqual(compare(row, clause, Change("M06"), facts), tuple(map(Answer, pair)))

    def test_independent_cutoffs(self):
        for action, day, before in (("永久注销", 7, "-"), ("视为撤回注销申请", 14, "+")):
            row, clause = sample("effect", action=action)
            item, _ = evaluate(row, clause, Change("M07"))
            self.assertEqual((item["witness"], item["differences"]), (day, 1))
            self.assertEqual(compare(row, clause, Change("M07"), day)[0], Answer(before))

    def test_fee_is_not_the_returned_percentage(self):
        row, clause = sample("effect", action="手续费八成")
        self.assertEqual(compare(row, clause, Change("M08"), "++"),
                         (Answer("+", "?", 80), Answer("+", "?", 20)))
        self.assertEqual(compare(row, clause, Change("M08"), "+?"), (Answer("?"), Answer("?")))
        row, clause = sample("effect", action="手续费五成")
        item, replay = evaluate(row, clause, Change("M08"))
        self.assertEqual((item["status"], len(replay)), ("equivalent_in_domain", 3**len(row["inputs"])))
        self.assertIsNone(item["witness"])

    def test_priority_requires_an_identified_binding(self):
        row, clause = sample("priority")
        op = Change("M09")
        self.assertEqual(compare(row, clause, op, "+++"),
                         (Answer("+", "?", "special"), Answer("+", "?", "general")))
        for facts, result in (("++?", "?"), ("++-", "?"), ("-+?", "-")):
            self.assertEqual(compare(row, clause, op, facts), (Answer(result),) * 2)
        self.assertEqual(compare(row, dict(clause, needs=[]), op, "+++"), (Answer("?"),) * 2)

    def test_missing_evidence_changes_neither_known_outcome(self):
        row, clause = sample("permission")
        for value in "+-":
            op = Change("M10", value)
            self.assertEqual(compare(row, clause, op, "+?"), (Answer("?"), Answer(value)))
            for known in "+-":
                self.assertEqual(compare(row, clause, op, "+" + known), (Answer(known),) * 2)

    def test_a_survivor_is_a_failure_even_when_search_finds_a_witness(self):
        row, clause = sample()
        op = Change("M05", 0)
        self.assertEqual(evaluate(row, clause, op)[0]["status"], "control")
        item, replay = evaluate(dict(row, controls={}), clause, op)
        self.assertEqual(item["status"], "survived")
        a, b = replay[item["witness"]]
        self.assertNotEqual(a, b)
        report = dict(mutations=[dict(item, theorem="test")])
        self.assertEqual(runner.verdict([report], False)["status"], "failed")
        report["mutations"][0]["status"] = "equivalent_in_domain"
        self.assertEqual(runner.verdict([report], False)["status"], "failed")
        with self.assertRaisesRegex(ValueError, "Missing mutation family"):
            runner.verdict([report], True)

    def test_baseline_is_asserted_independently_of_a_mutant(self):
        row, clause = sample()
        row["seed"]["++"] = "-"
        with self.assertRaisesRegex(ValueError, "original"):
            evaluate(row, clause, Change("M01"))


class ControlAudit(unittest.TestCase):
    def setUp(self):
        self.rows = runner.load(runner.HERE / "targets.json")
        self.notes = runner.load(runner.HERE / "audit.json")

    def test_one_question_per_target_and_explicit_limits(self):
        audit.review_notes(self.notes, self.rows)
        for invalid in ({"controls": ["M05:1", "M05:1"]}, {"verify": " "},
                        {"conditional": {"M05:1": "+?++"}}, {"inconsistent": {"M07": "?"}},
                        {"controls": ["M05"]}, {"independent_review": "approved"}):
            notes = deepcopy(self.notes)
            notes["qianwen-stop"].update(invalid)
            with self.assertRaises(ValueError):
                audit.review_notes(notes, self.rows)
        with self.assertRaises(ValueError):
            audit.review_notes(self.notes, self.rows[1:])

    def test_omission_links_a_second_statement_without_relabelling_seed(self):
        row, clause = sample()
        row.update(id="feishu-transfer", proof="Lean4Terms.Test.removalProfile")
        op = Change("M05", 0)
        record, table = evaluate(row, clause, op)
        checks = [audit.retest(row, "exampleClause", name, op, runner.operation(op), "test")[0]
                  for name in audit.statements(row)]
        self.assertEqual([c["result"] for c in checks], ["preserved", "refuted"])
        args = (row, clause["rules"][0], self.notes[row["id"]], op, table, record["witness"])
        self.assertEqual(audit.diagnose(*args, checks)["classification"], "refuted")
        self.assertEqual(record["status"], "control")
        for broken in (checks[:1], checks[::-1], [checks[0], dict(checks[1], result="timeout")]):
            with self.assertRaisesRegex(ValueError, "statement coverage"):
                audit.diagnose(*args, broken)
        with self.assertRaisesRegex(ValueError, "Unaudited"):
            runner.verdict([dict(mutations=[record])], False)

    def test_decision_layer_is_separate_and_cannot_take_a_clause_check(self):
        row, clause = sample(required=("unbound",))
        row.update(id="instant-sharing", seed={"+": "+"}, controls={"-": "-", "?": "?"})
        op = Change("M10", "-")
        record, table = evaluate(row, clause, op)
        args = (row, clause["rules"][0], self.notes[row["id"]], op, table, record["witness"])
        self.assertEqual(audit.diagnose(*args, [])["classification"], "decision")
        with self.assertRaises(ValueError):
            audit.diagnose(*args, [dict(proof="irrelevant", result="refuted")])

    def test_missing_record_is_not_an_impossible_sequence(self):
        row, clause = sample(required=("stop", "sent", "received", "continue"))
        row.update(id="qianwen-stop", proof="Lean4Terms.Test.interrupted",
                   seed={"++++": "+"}, controls={"+-++": "-"})
        rule = clause["rules"][0]
        op = Change("M05", 1)
        record, table = evaluate(row, clause, op)
        checks = [dict(proof=row["proof"], result="preserved")]
        note = self.notes[row["id"]]
        result = audit.diagnose(row, rule, note, op, table, record["witness"], checks)
        self.assertEqual(result["scenario"], "inconsistent")
        self.assertEqual(result["missing_record"], dict(input="+?++", original="?", mutant="+"))
        note["inconsistent"]["M05:1"] = "-?++"
        with self.assertRaisesRegex(ValueError, "one unknown"):
            audit.diagnose(row, rule, note, op, table, record["witness"], checks)

    def test_generated_goals_reject_non_identifiers(self):
        with self.assertRaisesRegex(ValueError, "Unsafe fact"):
            audit.folded(["foo»\n#eval 0"])
        with self.assertRaisesRegex(ValueError, "Unsafe Lean"):
            runner.replay_source("import Lean\n", {"Other.x": ": True := by trivial"})


class SourceChecks(unittest.TestCase):
    def setUp(self):
        self.rows = runner.load(runner.HERE / "targets.json")
        self.row, = runner.select(self.rows, ["feishu-transfer"])

    def test_real_targets_and_exact_proof_links(self):
        graph = runner.trace.resolve(runner.trace.catalog(runner.load(runner.ROOT / "web/journal.json")))
        symbols, proofs = runner.sources(self.rows, graph)
        self.assertIn(self.row["proof"], proofs)
        self.assertTrue(symbols[self.row["span"]].endswith(".paragraph_1414"))
        graph["proofs"][self.row["proof"]]["evidence"] = []
        with self.assertRaisesRegex(ValueError, "direct evidence"):
            runner.sources(self.rows, graph)

    def test_reject_empty_forged_and_duplicate_references(self):
        for rows in ([], [self.row, self.row], [dict(self.row, proof="Lean4Terms.A\n#eval 1")],
                     [dict(self.row, index=True)]):
            with self.assertRaises(ValueError):
                runner.sources(rows, {})
        for requested in (["missing"], [self.row["id"]] * 2):
            with self.assertRaises(ValueError):
                runner.select(self.rows, requested)

    def test_inputs_include_version_query_order_controls_and_entire_clause(self):
        span = dict(version="v", start=1414, sha256="a"*64)
        r = self.row
        _, c = sample(required=tuple(r["inputs"]), action=r["query"][2])
        c.update(start=1414, hash="a"*16)
        r["index"] = 0
        r["pin"] = runner.fingerprint(r, span, c)
        runner.validate(r, span, "v", c)
        for row, version, clause in ((r, "v2", c), (dict(r, query=[]), "v", c),
                                     (dict(r, inputs=r["inputs"][::-1]), "v", c),
                                     (dict(r, controls=r["seed"]), "v", c),
                                     (dict(r, controls={}), "v", c),
                                     (r, "v", dict(c, needs=["other"]))):
            with self.assertRaises(ValueError):
                runner.validate(row, span, version, clause)

    def test_scoped_gate_selects_only_affected_targets(self):
        scope = research_gate.plan([self.row["proof"]])
        self.assertIn(self.row["id"], scope["mutation_targets"])
        self.assertNotIn("quark-login", scope["mutation_targets"])
        for name in runner.INPUTS:
            self.assertIn("research/mutations/" + name, scope["input_sha256"])
        self.assertFalse(research_gate.plan(["baidu-cloud/clock"])["mutation_targets"])


if __name__ == "__main__":
    unittest.main()
