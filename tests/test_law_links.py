"""Adversarial checks of public links, using no private agreement or external checkout."""
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase
from unittest.mock import patch
import subprocess

from jsonschema import Draft202012Validator
from research.law_links import check
from scripts import journal, trace_reports


class LawLinksTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.books = journal.load()
        cls.graph = trace_reports.resolve(cls.books)
        cls.db = check.load()

    def test_citation_is_distinct_from_research_and_review(self):
        Draft202012Validator.check_schema(check.load("schema.json"))
        index = check.validate(self.db, self.graph, self.books)
        links = {row["id"]: row for rows in index.values() for row in rows}
        self.assertEqual(links["ticket-reading"]["cited"], "provision")
        self.assertEqual(links["hema-records"]["cited"], "instrument")
        self.assertIsNone(links["feishu-instruction"]["cited"])
        self.assertIn("netdisk-reminder", links)
        self.assertIn("taobao-trigger", links)
        self.assertEqual(check.heading(10), "第十条")
        self.assertEqual(check.heading(509), "第五百零九条")
        self.assertEqual(check.heading(498), "第四百九十八条")

    def test_invalid_even_with_a_new_hash(self):
        for edit in [dict(basis="agreement"), dict(cited=None), dict(mapping="formal"),
                     dict(review="independent"), dict(paragraph=2),
                     dict(finding="feishu-exit/handover"), dict(extra=True)]:
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                db = deepcopy(self.db)
                row = next(r for r in db["links"] if r["id"] == "ticket-reading")
                row.update(edit)
                row["fingerprint"] = check.fingerprint(db, row, self.graph, self.books)
                check.validate(db, self.graph, self.books)

    def test_stale_law_or_evidence(self):
        for field in ("commit", "effective_on", "line", "sha256", "section", "span", "url"):
            db = deepcopy(self.db)
            graph, books = self.graph.copy(), self.books.copy()
            row = next(r for r in db["links"] if r["id"] == "ticket-reading")
            key = row["provision"]
            if field == "commit":
                db[field] = "1" * 40
            elif field == "effective_on":
                db["laws"]["civil_code_contracts"][field] = "2020-01-01"
            elif field == "line":
                db["provisions"][key][field] += 1
            elif field == "sha256":
                db["provisions"][key][field] = "0" * 64
            elif field == "section":
                report = books["ticket-refund"].copy()
                heading = self.graph["findings"][row["finding"]]["section"] + "\n"
                report["text"] = report["text"].replace("## " + heading, "## " + heading + "Changed\n")
                books["ticket-refund"] = report
            elif field == "url":
                db["laws"]["civil_code_contracts"][field] = "https://gov.cn.example.org/fake"
            else:
                graph["spans"] = graph["spans"].copy()
                graph["spans"][row["span"]] = dict(graph["spans"][row["span"]], end=10)
            with self.subTest(field=field), self.assertRaises(ValueError):
                check.validate(db, graph, books)

    def test_reject_empty_duplicate_or_orphaned_links(self):
        db = deepcopy(self.db)
        db["links"].append(dict(db["links"][0], id="duplicate"))
        for bad in (db, dict(self.db, links=[]), dict(self.db, links=self.db["links"][1:]),
                    dict(self.db, jurisdiction="US"), dict(self.db, commit="main")):
            with self.assertRaises(ValueError):
                check.validate(bad, self.graph, self.books)

    def test_missing_and_changed_upstream_objects(self):
        for status in (0, 128):
            with patch.object(subprocess, "run", return_value=subprocess.CompletedProcess([], status, b"changed")):
                with self.assertRaisesRegex(ValueError, "missing|changed"):
                    check.check_revision(self.db, ".", self.db["commit"])

    def test_matching_digests_do_not_authorize_a_different_article(self):
        with TemporaryDirectory() as directory:
            folder = Path(directory) / "test"
            folder.mkdir()
            raw = "<p>第十条　合成对照。</p><p>第十一条　另一对照。</p>".encode()
            text = check.Extract.text(raw)
            (folder / "official.html").write_bytes(raw)
            (folder / "official.txt").write_bytes(text.encode())
            first = text.splitlines()[0]
            source = dict(raw_sha256=check.digest(raw), text_sha256=check.digest(text.encode()))
            ref = dict(start=0, end=len(first), sha256=check.digest(first.encode()))
            db = dict(laws={"test": source}, provisions={"test#art10": ref})
            check.check_captures(db, Path(directory))
            db["provisions"] = {"test#art11": ref}
            with self.assertRaisesRegex(ValueError, "heading"):
                check.check_captures(db, Path(directory))

    def test_readers_can_reach_both_ends(self):
        zh = journal.Edition(self.books, "zh-CN", self.graph)
        en = journal.Edition(self.books, "en", self.graph)
        for fid, rows in zh.law_index.items():
            key = fid.split("/")[0]
            page = zh.report(self.books[key])
            self.assertIn("#evidence", en.report(self.books[key]))
            for row in rows:
                self.assertIn(check.permalink(self.db, row), page)
                self.assertIn('id="law-' + row["id"] + '"', page)
        self.assertIn("协议明引法名，条号为研究定位", zh.report(self.books["hema-refund"]))
        self.assertIn("第四百九十八条", en.item("ticket-refund", "discoveries.html", True))
        self.assertNotIn("law-ticket-reading", zh.report(self.books["feishu-exit"]))
        with patch.dict(zh.law_index["ticket-refund/order"][0], question="<b>untrusted</b>"):
            self.assertIn("&lt;b&gt;untrusted&lt;/b&gt;", zh.statute_evidence("ticket-refund/order"))
