"""Quality, case and law projections use measured data and keep gaps visible."""
from copy import deepcopy
from importlib import import_module
import unittest

from lean4terms import site
from research.mutations import quality
from scripts import checks_page as view, journal


class ReadingChecks(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.books = journal.load()
        cls.editor = journal.Edition(cls.books, "zh-CN")

    def test_projection_rejects_partial_runs_reordered_signals_and_stale_totals(self):
        rows = [dict(id="item", span="s", index=0, finding="a/b", inputs=["alpha", "beta"])]
        target = dict(alias="FS", span="s", index=0, finding="a/b", comparisons=2, counts={"seed": 1},
                      ineligible_pairs=0, positive="+", exceptions={}, unknowns={"alpha": None, "beta": None})
        editions = {"FS": dict(product="飞书", version="v", units=2, explanatory=1, effects=3, inputs=2,
                               conditional=1, nonempty=1, excluded=0)}
        findings = {"a/b": dict(semantic="pending", court=[])}
        total = quality.summarize([target], editions, findings)
        data = dict(targets={"item": target}, findings=findings, editions=editions,
                    total=total, products={"飞书": deepcopy(total)})
        self.assertEqual(view.groups(data, rows)["飞书"]["a/b"], ["item"])
        self.assertEqual(view.fraction(total["exceptions"]), "—")
        self.assertEqual(view.fraction(total["independent"]), "0/1")
        with self.assertRaises(ValueError):
            view.groups(data, rows + [dict(rows[0], id="other")])
        with self.assertRaises(ValueError):
            view.groups(data, [dict(rows[0], inputs=["beta", "alpha"])])
        data["products"]["飞书"]["independent"]["numerator"] = 1
        with self.assertRaises(ValueError):
            view.groups(data, rows)

    def test_report_and_review_navigation_both_ways(self):
        key = "damai-show/gift"
        point = self.editor.graph["findings"][key]
        item = dict(semantic="pending", inputs="a"*64, record=None)
        summary = dict(editions={}, findings={key: item}, targets={})
        for lang in site.LOCALES:
            ed = journal.Edition(self.books, lang, self.editor.graph, self.editor.companies, [key])
            body = view.queue(ed, summary, {"大麦": {key: []}})
            parser = site.Links()
            parser.feed(body)
            self.assertIn(view.anchor(key), parser.ids)
            destination, fragment = point["url"].split("#")
            self.assertIn(site.link(site.route(lang, "quality.html"), destination, fragment), parser.urls)
            self.assertIn("quality.html#" + view.anchor(key), ed.report(self.books["damai-show"]))
            self.assertIn("--finding " + key + " --verify", body)

    def test_stale_review_cannot_supply_an_independent_decision(self):
        key = "damai-show/gift"
        history = [dict(axis="semantic", decision="retain", inputs="old", versions=["older"])]
        entry = dict(semantic="retain", inputs="current", record=None)
        with self.assertRaises(ValueError):
            view.review_status(self.editor, key, entry, history)
        status, limits = view.review_status(self.editor, key, dict(entry, semantic="stale"), history)
        self.assertIn("材料有变", status)
        self.assertIn("未评估", limits)
        self.assertIn("草稿", limits)

    def test_ticket_choice_uses_each_replayed_answer(self):
        tickets = import_module("research.articles.ticket-refund.replay")
        sample = list(tickets.histories())
        en = lambda cn, english: english
        body = view.ticket_example(en, sample)
        self.assertIn('id="purchase-1" name="ticket-example" checked', body)
        self.assertIn('At filing</dt><dd>Blocked', body)
        article = journal.Article(self.books, self.books["ticket-refund"])
        _, embedded = article.body({"pending": body})
        self.assertEqual(embedded.count(body), 1)
        self.assertLess(embedded.index('id="claim-pending"'), embedded.index(body))
        self.assertLess(embedded.index(body), embedded.index('id="claim-review"'))
        with self.assertRaises(ValueError):
            article.body({"unknown": body})
        key = ("queue", 2, 0, 1, True, True, 2, True)
        changed = [(*r[:-3], not r[-3], *r[-2:]) if r[:8] == key else r for r in sample]
        self.assertNotEqual(body, view.ticket_example(en, changed))
        with self.assertRaises(ValueError):
            view.ticket_example(en, [r for r in sample if r[:8] != key])

    def test_snapshot_coverage_cannot_be_read_as_an_empty_result(self):
        detail = self.editor.statute_evidence("ticket-refund/order")
        self.assertIn("civil_code_contracts#art497:1 → civil_code_contracts#art506", detail)
        self.assertIn("本版索引没有命中", detail)
        self.assertIn("本版无对应引用索引", self.editor.statute_evidence("feishu-exit/handover"))
        self.assertIn("quality.html#citations", detail)

    def test_example_and_evidence_text_are_escaped(self):
        item = dict(unknowns={"<x>": None}, suggestions={"<x>": {"?": "?", "+": "+"}})
        self.assertIn("&lt;x&gt;", view.target_detail(self.editor.t, "sample", item))
        self.assertNotIn("<x>", view.target_detail(self.editor.t, "sample", item))
        with self.assertRaises(ValueError):
            view.reference_links(dict(coverage="no_corpus", id="test", kernel="javascript:bad"))
