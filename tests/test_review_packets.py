"""Local fixtures only. A test event is never an actual reviewer, approval or publication."""
from copy import deepcopy
from hashlib import sha256
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from lean4terms.studies import load
from research.mutations import check as mutations, quality
from research.review import check, material, records, render
from scripts import trace_reports as trace


def event(axis="semantic", action="retain", n=1, prior=None):
    # Reserved here for a synthetic finding that does not exist in the ledger.
    link = "https://github.com/lean-cn-law/lean4terms/issues/99999999#issuecomment-" + str(90000000 + n)
    tests = dict(alternative="opposing reading", evidence="record") if axis != "publication" else {}
    return dict(date="2026-01-01", finding="test/synthetic", axis=axis, decision=action,
                base="a"*40, inputs="b"*64, versions=["fixture"], permalink=link,
                previous=prior and prior["permalink"], reason="fixture", interests="none", tools="none",
                attestations=dict.fromkeys(records.BASICS | records.ROLES[axis], True), **tests)


class History(unittest.TestCase):
    def state(self, *events, inputs="b"*64, versions=("fixture",)):
        key = "test/synthetic"
        history = records.validate(list(events), {key}).get(key, [])
        return records.current(history, inputs, list(versions))

    def test_disagreement_and_changed_material_block_credit(self):
        retained = event()
        self.assertEqual(self.state(), records.DEFAULTS)
        self.assertEqual(self.state(retained)["semantic"], "retain")
        disputed = event(action="dispute", n=2, prior=retained)
        self.assertEqual(self.state(retained, disputed)["semantic"], "dispute")
        self.assertEqual(self.state(retained, inputs="d"*64)["semantic"], "stale")
        self.assertEqual(self.state(retained, versions=["new"])["semantic"], "stale")
        revised = event(action="revise", n=3, prior=disputed)
        self.assertEqual(self.state(retained, disputed, revised)["semantic"], "revise")

    def test_roles_are_separate_and_no_program_can_sign_technical_success(self):
        for axis, action in (("semantic", "retain"), ("legal", "assessed"), ("publication", "approved")):
            row = event(axis, action)
            self.assertEqual(self.state(row), dict(records.DEFAULTS, **{axis: action}))
            for field in row["attestations"]:
                bad = deepcopy(row)
                bad["attestations"][field] = 1
                with self.assertRaisesRegex(ValueError, "confirmation"):
                    self.state(bad)
        with self.assertRaises(ValueError):
            self.state(dict(event(), axis="technical", decision="passed"))

    def test_deployment_or_a_link_alone_cannot_supply_permission(self):
        approval = event("publication", "approved")
        release = event("publication", "published", n=2, prior=approval)
        self.assertEqual(self.state(approval, release)["publication"], "published")
        self.assertEqual(self.state(approval, release)["semantic"], "pending")
        withdrawn = event("publication", "withdrawn", n=3, prior=release)
        self.assertEqual(self.state(approval, release, withdrawn)["publication"], "withdrawn")
        for seq in ((dict(release, previous=None),), (approval, dict(release, inputs="c"*64))):
            with self.assertRaisesRegex(ValueError, "approval"):
                self.state(*seq)

    def test_reject_duplicate_out_of_order_or_incomplete_public_records(self):
        row = event()
        for change in (dict(versions=["v", "v"]), dict(reason=" "), dict(tools=""), dict(interests=""),
                       dict(alternative=""), dict(evidence=""), dict(finding="bad"), dict(base="main"),
                       dict(inputs="bad"), dict(permalink="https://example.org"), dict(author="person"),
                       dict(attestations={}), dict(previous=row["permalink"]), dict(date="2026-02-31")):
            with self.assertRaises(ValueError):
                self.state(dict(row, **change))
        for other in (row, event(n=2), dict(event(n=2, prior=row), date="2025-12-31")):
            with self.assertRaises(ValueError):
                self.state(row, other)


class Packets(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        books = trace.catalog(load(trace.ROOT / "web/journal.json"))
        cls.graph = trace.resolve(books)
        cls.rows = load(mutations.HERE / "targets.json")
        cls.db = material.Catalog(books, cls.graph, cls.rows, load(mutations.HERE / "audit.json"))

    def test_every_report_finding_has_sources_and_proofs(self):
        keys = material.selection(None, True, self.graph, self.rows)
        self.assertEqual(set(keys), self.graph["findings"].keys())
        for key in keys:
            packet = self.db.packet(key)
            packet["state"]["technical"] = "not_run"
            self.assertTrue(packet["sources"] and packet["proofs"] and packet["title"].strip(), key)
            self.assertEqual(set(packet["sources"]), set(self.graph["findings"][key]["spans"]))
            md = render.render(packet, None, {})
            self.assertIn(packet["inputs"], md)
            self.assertIn("本次未运行", md)

    def test_selection_rejects_unregistered_paths_and_duplicates(self):
        actual = material.selection(None, False, self.graph, self.rows)
        self.assertEqual(set(actual), {r["finding"] for r in self.rows})
        for keys in (["not/a-claim"], [actual[0], actual[0]], ["../outside"]):
            with self.assertRaises(ValueError):
                material.selection(keys, False, self.graph, self.rows)

    def test_public_material_and_interpretation_are_bound_but_records_are_not(self):
        key = "feishu-exit/handover"
        p = self.db.packet(key)
        self.assertTrue(p["laws"] and p["targets"])
        self.assertTrue(all(s["official_url"].startswith("https://") for s in p["sources"].values()))
        self.assertNotIn(".cache/", json.dumps(p))
        revised = deepcopy(self.db.targets[key])
        revised[0]["audit"]["alternative"] += "?"
        with patch.dict(self.db.targets, {key: revised}):
            self.assertNotEqual(self.db.packet(key)["inputs"], p["inputs"])
        name = next(iter(p["modules"]))
        with patch.dict(self.graph["imports"], {name: {"sha256": "0"*64}}):
            self.assertNotEqual(self.db.packet(key)["inputs"], p["inputs"])
        with patch.dict(self.db.history, {key: [event()]}):
            self.assertEqual(self.db.packet(key)["inputs"], p["inputs"])
            self.assertEqual(self.db.packet(key)["state"]["semantic"], "stale")

    def test_court_excerpt_and_a_law_candidate_remain_distinct(self):
        p = self.db.packet("ticket-refund/order")
        self.assertIn("rebuttal", p["case"])
        self.assertEqual({row["basis"] for row in p["laws"]}, {"court", "candidate"})
        self.assertFalse(p["targets"])
        p["state"]["technical"] = "not_run"
        md = render.render(p, "a"*40, {})
        self.assertIn("裁判明引", md)
        self.assertIn("研究候选", md)
        self.assertIn("没有登记", md)
        self.assertIn("/blob/" + "a"*40 + "/", md)

    def test_instrument_name_is_not_an_article_citation(self):
        p = self.db.packet("hema-refund/closure")
        p["state"]["technical"] = "not_run"
        self.assertIn("协议明引法名，条号为研究定位", render.render(p, None, {}))

    def test_another_possible_pair_is_not_a_missing_fixed_contrast(self):
        row, = (r for r in self.rows if r["id"] == "qianwen-execute")
        row = dict(row, audit=load(mutations.HERE / "audit.json")[row["id"]])
        samples = {**row["seed"], **row["controls"]}
        replay = dict(profile="test", rule={"excluded": []},
                      candidates={"触发条件满足": {"+-?": "?", "+-+": "+"}},
                      mutations=[dict(code="M10", arg=arg, status="seed",
                                      examples=[dict(input=k, original={"scope": v}) for k, v in samples.items()])
                                 for arg in "+-"])
        # The fixed pair is +-? / +--. A second way to isolate the trigger is not a gap.
        self.assertNotIn("有限表候选", "\n".join(render.scenario(row, replay)))

    def test_no_claim_of_replay_after_failure(self):
        p = self.db.packet("feishu-exit/handover")
        with TemporaryDirectory() as td:
            folder = Path(td)
            files = check.emit(folder, [p], None, "failed", {})
            path = folder / (p["finding"] + ".md")
            self.assertIn("专项失败", path.read_text(encoding="utf8"))
            self.assertIn("没有可引用", path.read_text(encoding="utf8"))
            self.assertEqual(sha256(path.read_bytes()).hexdigest(), files[p["finding"] + ".md"])


class Replay(unittest.TestCase):
    def test_log_contents_and_scope_must_match(self):
        with TemporaryDirectory() as td, patch.object(check, "ROOT", Path(td).resolve()):
            folder = check.ROOT
            run = "artifacts/runs/mutations-20260101T000000000000Z"
            path = folder / run / "execution.json"
            rows = [{"id": "fixture"}]
            blob = (run + "\nVerified targets " + quality.digest(rows) + "\n").encode()
            (folder / "mutations.log").write_bytes(blob)
            log = dict(runs=dict(mutations=dict(output_sha256=sha256(blob).hexdigest(), exit_code=0)))
            check.save(path, dict(status="passed", targets=rows))
            self.assertEqual(check.replay(folder, log, ["fixture"]), {"fixture": rows[0]})
            with self.assertRaisesRegex(ValueError, "scope"):
                check.replay(folder, log, ["different"])
            for status, data in (("failed", rows), ("passed", [{"id": "changed"}])):
                check.save(path, dict(status=status, targets=data))
                with self.assertRaisesRegex(ValueError, "replay"):
                    check.replay(folder, log, ["fixture"])
            (folder / "mutations.log").write_bytes(b"../outside")
            with self.assertRaisesRegex(ValueError, "log"):
                check.replay(folder, log, ["fixture"])


if __name__ == "__main__":
    unittest.main()
