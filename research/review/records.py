"""Finding-level review history. A program can validate a record, never supply human consent."""
from collections import defaultdict
from datetime import date
from pathlib import Path
import re

from lean4terms.studies import load, require

HERE = Path(__file__).resolve().parent
COMMENT = r"https://github\.com/lean-cn-law/lean4terms/issues/[1-9][0-9]*#issuecomment-[1-9][0-9]*"
CHOICES = {
    "semantic": {"retain": "独立复核维持", "revise": "独立复核建议修订",
                 "dispute": "有分歧", "investigate": "待补证据"},
    "legal": {"assessed": "专业评估完成", "dispute": "有争议", "investigate": "待补证据"},
    "publication": {"approved": "获准发布", "published": "已发布", "withdrawn": "批准已撤回"},
}
DEFAULTS = {"semantic": "pending", "legal": "unassessed", "publication": "draft"}
LABELS = {"pending": "待独立复核", "unassessed": "未评估", "draft": "研究草稿",
          "stale": "材料有变，须重新核对", "not_run": "本次未运行", "passed": "专项通过", "failed": "专项失败"}
ROLES = {"semantic": {"not_author"}, "legal": {"qualified"}, "publication": {"maintainer"}}
BASICS = {"human", "public_consent", "source_checked", "interests_checked"}
FIELDS = {"date", "finding", "axis", "decision", "base", "inputs", "versions", "permalink", "previous",
          "attestations", "reason", "interests", "tools"}


def validate(events, findings):
    """Partition histories. Only actual public decisions belong in the ledger."""
    require(isinstance(events, list), "Expected review history")
    history, last, seen = defaultdict(list), {}, set()
    for event in events:
        require(isinstance(event, dict) and event.get("axis") in CHOICES, "Invalid review axis")
        axis = event["axis"]
        details = set() if axis == "publication" else {"alternative", "evidence"}
        require(set(event) == FIELDS | details, "Review record fields")
        fid, action, link = event["finding"], event["decision"], event["permalink"]
        require(fid in findings and action in CHOICES[axis], "Unknown finding or decision")
        require(re.fullmatch(COMMENT, link) and (fid, link) not in seen, fid + ": public decision link")
        seen.add((fid, link))
        require(re.fullmatch("[0-9a-f]{40}", event["base"]) and
                re.fullmatch("[0-9a-f]{64}", event["inputs"]), fid + ": revision or fingerprint")
        versions = event["versions"]
        require(isinstance(versions, list) and versions and sorted(set(versions)) == versions
                and all(isinstance(v, str) and v.strip() for v in versions), fid + ": version list")
        require(all(isinstance(event[k], str) and event[k].strip()
                    for k in details | {"reason", "tools", "interests"}), fid + ": empty review")
        attest = event["attestations"]
        require(isinstance(attest, dict) and set(attest) == BASICS | ROLES[axis] and
                all(value is True for value in attest.values()), fid + ": human confirmation")
        prior = last.get((fid, axis))
        require(event["previous"] == (prior["permalink"] if prior else None) and
                date.fromisoformat(event["date"]).isoformat() == event["date"]
                and (not prior or event["date"] >= prior["date"]), fid + ": review order")
        if action == "published":
            require(prior and prior["decision"] == "approved" and
                    all(prior[k] == event[k] for k in ("inputs", "versions")), fid + ": missing approval")
        last[fid, axis] = event
        history[fid].append(event)
    return dict(history)


def current(history, inputs, versions):
    """No fallback to an older favourable opinion after a disagreement or a change."""
    state = DEFAULTS.copy()
    for event in history:
        match = event["inputs"] == inputs and event["versions"] == versions
        state[event["axis"]] = event["decision"] if match else "stale"
    return state


def ledger(graph):
    return validate(load(HERE / "events.json"), graph["findings"])
