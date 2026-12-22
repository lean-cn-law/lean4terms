"""The offline fixture neither runs upstream code nor grants a legal mapping."""
from copy import deepcopy
from unittest import TestCase
from unittest.mock import patch

from research.law_links import check, compat, kernel
from scripts import trace_reports as trace


class KernelProjection(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.db = check.load()
        cls.pin = check.load("kernel.json")
        books = trace.catalog(trace.load(check.ROOT / "web/journal.json"))
        cls.graph = trace.resolve(books)
        check.validate(cls.db, cls.graph, books)
        kernel.validate(cls.db, cls.pin)
        cls.rows = {r["id"]: kernel.lookup(cls.db, cls.pin, r, cls.graph) for r in cls.db["links"]}

    def test_scope_legal_status_and_structural_gaps(self):
        self.assertEqual(self.pin["coverage"].keys(), self.db["provisions"].keys())
        for r in self.rows.values():
            self.assertTrue(r["proofs"] and r["fingerprint"])
            self.assertEqual((r["mapping"], r["review"]), ("unproved", "pending"))
            self.assertIn(self.db["commit"], r["upstream"])
            self.assertIn(self.pin["commit"], r["kernel"])
        self.assertEqual(self.rows["ticket-reading"]["outgoing"], [])
        feishu = self.rows["feishu-instruction"]
        self.assertIsNone(feishu["corpus_sha256"])
        self.assertIsNone(feishu["outgoing"])
        self.assertIsNone(feishu["incoming"])
        self.assertEqual(feishu["path"], [2])

    def test_whole_article_and_sibling_paragraphs(self):
        self.assertEqual(self.rows["ticket-fairness"]["path"], [])
        self.assertEqual(self.rows["ticket-fairness"]["basis"], "candidate")
        self.assertIn("civil_code_contracts#art506",
                      [e["target"] for e in self.rows["ticket-fairness"]["outgoing"]])
        first = self.rows["ticket-standard"]
        second = self.rows["ticket-warning"]
        self.assertTrue(first["incoming"] and second["incoming"])
        for r in (first, second):
            self.assertTrue(all(e["target"] == r["provision"] + ":" + str(r["paragraph"])
                                for e in r["incoming"]))
        self.assertFalse(self.rows["hema-refund-route"]["outgoing"])
        self.assertTrue(kernel.select(self.pin, "consumer_protection_impl#art22", 0, True))
        self.assertEqual(self.rows["netdisk-prior"]["outgoing"], [])
        self.assertTrue(self.rows["netdisk-prior"]["incoming"])

    def test_missing_index_entry_historical_and_unresolved_remain_distinct(self):
        key = "sample#art1"
        edge = dict(source=key + ":1", target="other#art2", status="external",
                    source_historical=True, target_historical=None)
        db = dict(coverage={key: "indexed"}, edges=[edge, edge])
        self.assertEqual(kernel.select(db, key, 1, True), [edge, edge])
        self.assertEqual(kernel.select(db, key, 2, True), [])
        db["coverage"][key] = "no_article"
        self.assertIsNone(kernel.select(db, key, 1, True))

    def test_reject_new_index_or_changed_commit_before_execution(self):
        for part in ("commit", "files", "coverage", "edges"):
            pin = deepcopy(self.pin)
            if part == "commit":
                pin[part] = "0" * 40
            elif part == "files":
                pin[part][compat.QUERY] = "0" * 64
            elif part == "coverage":
                pin[part].popitem()
            else:
                pin[part].pop()
            with self.assertRaises(ValueError):
                kernel.validate(self.db, pin)
        for field in ("edition", "effective_on", "text_sha256"):
            db = deepcopy(self.db)
            db["laws"]["civil_code_contracts"][field] += "1"
            with self.assertRaisesRegex(ValueError, "edition"):
                kernel.validate(db, self.pin)

    def test_mismatch_in_actual_query_not_counted_as_a_pass(self):
        row = next(r for r in self.db["links"] if r["id"] == "ticket-fairness")
        stub = dict(links=[row])
        def empty(law, article, _, outgoing):
            direction = "source" if outgoing else "target"
            return {direction: dict(known=True, corpus=law, article=article, paragraph=None),
                    "references": []}
        with self.assertRaisesRegex(ValueError, "disagrees"):
            kernel.compare_queries(stub, self.pin, empty)

    def test_offline_lookup_uses_no_checkout(self):
        with patch("subprocess.run", side_effect=AssertionError):
            kernel.validate(self.db, self.pin)
            self.assertTrue(kernel.lookup(self.db, self.pin, self.db["links"][0], self.graph))
