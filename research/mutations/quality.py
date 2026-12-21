"""Measure the verified selection. No network, previous run files or implicit review credit."""
from collections import Counter
from hashlib import sha256
import json
import re
import subprocess

from lean4terms import agreements, inventory, studies
from lean4terms.studies import require, unique
from scripts import trace_reports as trace

# The linked Doubao login document is part of the Feishu exit question.
PRODUCTS = {"FS": "飞书", "DB": "飞书", "ASG": "淘宝闪购", "ASB": "淘宝闪购",
            "AKZ": "夸克", "AKX": "夸克", "ADE": "大麦", "AQP": "千问"}
TITLES = {"modeled_units": "正文建模", "profiles": "规范效果专项证明", "mutations": "可区分变异",
          "exceptions": "例外对照", "unknowns": "单项未决对照", "nonempty": "非空前提",
          "independent": "独立语义复核", "disputes": "直接裁判依据"}


def revision():
    """An uncommitted or unidentifiable checkout has no verified revision."""
    def git(*args):
        return subprocess.check_output(["git", "--no-optional-locks", *args], cwd=trace.ROOT,
                                       stderr=subprocess.DEVNULL, timeout=15).strip()
    try:
        if git("status", "--porcelain", "--untracked-files=normal"):
            return None
        head = git("rev-parse", "--verify", "HEAD")
        return head.decode() if re.fullmatch(rb"[a-f0-9]{40}", head) else None
    except (OSError, subprocess.SubprocessError):
        return None


def digest(data):
    return sha256(json.dumps(data, ensure_ascii=False, sort_keys=True,
                             separators=(",", ":")).encode()).hexdigest()


def checks(ns, module):
    """Confirm the exact statements before crediting whole-edition gate proofs."""
    return f"""
example (r : Rule) (h : r ∈ {ns}.agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := {module}.everyRuleHasWitness r h
example (r : Rule) (h : r ∈ {ns}.agreement.rules)
    (i : Fact × Bool) (hi : i ∈ r.gate.inputs) (v : Lean4Terms.Truth) :
    r.gate.response i v := {module}.everyInputMatters r h i hi v
#print axioms {module}.everyRuleHasWitness
#print axioms {module}.everyInputMatters
#eval IO.println (Json.mkObj [
    ("document", exportAgreement {ns}.agreement),
    ("witnesses", toJson ({ns}.agreement.rules.map
      (fun r => r.gate.eval r.gate.exampleState == .yes)))]).compress
"""


def editions(aliases, documents, clauses, spans):
    """Check the denominator and match each separately compiled target to its actual list entry."""
    inventory_rows = inventory.load_all()
    result = {}
    for key, export in zip(aliases, documents, strict=True):
        require(key in PRODUCTS, key + ": specify the product for this edition")
        doc = export["document"]
        fingerprint = digest(doc)
        for ref, (version, target) in clauses.items():
            if spans[ref]["alias"] == key:
                require(version == doc["version"] and target in doc["clauses"],
                        ref + ": target missing from compiled agreement")
        totals = agreements.reconcile(key, doc, inventory_rows[key])
        rules = [r for c in doc["clauses"] for r in c["rules"]]
        gated = [bool(r["required"] or r["excluded"] or r["any_of"]) for r in rules]
        observed = sum(active and ok is True for active, ok in zip(gated, export["witnesses"], strict=True))
        require(observed == sum(gated), key + ": missing example state")
        module = agreements.REGISTRY[key]["module"]
        result[key] = dict(product=PRODUCTS[key], version=doc["version"], compiled_sha256=fingerprint,
                           units=totals["units"], explanatory=totals["explanatory"], effects=len(rules),
                           proof_sha256=digest(studies.module_path(module).read_text(encoding="utf8")),
                           conditional=sum(gated), nonempty=observed,
                           excluded=sum(len(r["excluded"]) for r in rules),
                           inputs=sum(len(r[k]) for r in rules for k in ("required", "excluded", "any_of")),
                           witness=module + ".everyRuleHasWitness", sensitivity=module + ".everyInputMatters")
    return result


def matched(cases, i, left, right):
    for key, answer in cases.items():
        if key[i] != left or "?" in key[:i] + key[i+1:]:
            continue
        other = key[:i] + right + key[i+1:]
        if other in cases:
            yield (key, other), (answer, cases[other])


def single_unknown(cases, index):
    return next((pair for value in "+-" for pair, result in matched(cases, index, "?", value)
                 if result[0] == "?" and result[1] in "+-"), None)


def candidates(row, table):
    """Point readers to existing Lean table entries. Do not expand fixed coverage."""
    answers = {key: original.scope for key, (original, _) in table.items()}
    result = {}
    for i, field in enumerate(row["inputs"]):
        pair = single_unknown(answers, i)
        if pair:
            result[field] = {key: answers[key] for key in pair}
    return result


def contrasts(row, report):
    """Use only registered concrete cases, never exploratory differences from the finite sweep."""
    cases = {**row["seed"], **row["controls"]}
    # Both M10 certificates cover all fixed cases with the unchanged original answer.
    checks = [m for m in report["mutations"] if m["code"] == "M10"]
    require({m["arg"] for m in checks} == {"+", "-"} and len(checks) == 2, row["id"] + ": M10")
    for m in checks:
        answers = unique((e["input"], e["original"]["scope"]) for e in m["examples"])
        require(cases and cases.items() <= answers.items(), row["id"] + ": missing fixed case")
    exceptions, unknowns = {}, {}
    for i, field in enumerate(row["inputs"]):
        if field in report["rule"]["excluded"]:
            exceptions[field] = next((pair for pair, result in matched(cases, i, "-", "+")
                                      if result == ("+", "-")), None)
        unknowns[field] = single_unknown(cases, i)
    suggestions = {k: v for k, v in report["candidates"].items() if not unknowns[k]}
    return dict(exceptions=exceptions, unknowns=unknowns, suggestions=suggestions,
                positive=next((s for s, result in cases.items() if result == "+"), None))


def ratio(n, d):
    require(0 <= n <= d, "Inconsistent quality denominator")
    return dict(numerator=n, denominator=d)


def summarize(targets, docs, findings):
    editions_used = {t["alias"] for t in targets}
    points = {t["finding"] for t in targets}

    def total(field):
        return sum(docs[k][field] for k in editions_used)

    def paired(field):
        pairs = [v for t in targets for v in t[field].values()]
        return ratio(sum(bool(v) for v in pairs), len(pairs))

    counts = sum((Counter(t["counts"]) for t in targets), Counter())
    return dict(
        modeled_units=dict(ratio(total("units") - total("explanatory"), total("units")),
                           explanatory=total("explanatory")),
        profiles=ratio(len(targets), total("effects")),
        mutations=dict(ratio(counts["seed"] + counts["control"],
                             sum(counts.values()) - counts["equivalent_in_domain"]),
                       counts=dict(counts), ineligible_pairs=sum(t["ineligible_pairs"] for t in targets),
                       comparisons=sum(t["comparisons"] for t in targets)),
        exceptions=dict(paired("exceptions"), edition_exclusions=total("excluded")),
        unknowns=dict(paired("unknowns"), edition_inputs=total("inputs")),
        nonempty=dict(ratio(total("nonempty"), total("conditional")),
                      positive_examples=sum(t["positive"] is not None for t in targets)),
        independent=ratio(sum(findings[k]["semantic"] == "independent" for k in points), len(points)),
        disputes=ratio(sum(bool(findings[k]["court"]) for k in points), len(points)))


def evidence(graph, key):
    refs = graph["findings"][key]["spans"]
    # These findings do not carry a legacy Q-number review. Never infer one from a proof.
    return dict(semantic="unrecorded", court=[r for r in refs if graph["spans"][r].get("kind") == "court"])


def measure(result, rows, graph, docs, commit):
    """Build only after successful checks in this invocation."""
    require(result["status"] == "passed" and rows, "No completed mutation audit")
    reports = unique((r["id"], r) for r in result["targets"])
    require(set(reports) == {r["id"] for r in rows} and len(reports) == len(rows), "Quality selection")
    require({graph["spans"][r["span"]]["alias"] for r in rows} == set(docs), "Wrong editions")
    for doc in docs.values():
        require({doc["witness"], doc["sensitivity"]} <= result["original_axioms"].keys(),
                "Missing edition proof")
    targets, seen = {}, set()
    for row in rows:
        key, ref = row["id"], row["span"]
        span, report = graph["spans"][ref], reports[key]
        pos = (span["version"], span["start"], row["index"])
        require(pos not in seen and report["pin"] == row["pin"] and report["span"] == ref
                and span["version"] == docs[span["alias"]]["version"], key + ": wrong effect")
        seen.add(pos)
        proofs = [report["profile"]] + [m["theorem"] for m in report["mutations"]]
        require(set(proofs) <= result["replay_axioms"].keys(), key + ": missing certificate")
        tests = report["mutations"]
        targets[key] = dict(alias=span["alias"], span=ref, index=row["index"], finding=row["finding"],
                            profile=report["profile"], counts=dict(Counter(m["status"] for m in tests)),
                            comparisons=sum(m["domain"] for m in tests), ineligible_pairs=len(report["not_applicable"]),
                            **contrasts(row, report))
    findings = {k: evidence(graph, k) for k in sorted({r["finding"] for r in rows})}
    groups = sorted({d["product"] for d in docs.values()})
    products = {p: summarize([t for t in targets.values() if docs[t["alias"]]["product"] == p],
                             docs, findings) for p in groups}
    inputs = dict(analysis=trace.handoff(graph, findings)["fingerprint"], code=result["inputs"],
                  toolchain=result["lean_toolchain"], editions=docs, selection=list(targets))
    return dict(verified_commit=commit, inputs_sha256=digest(inputs), editions=docs,
                total=summarize(targets.values(), docs, findings), products=products,
                targets=targets, findings=findings)


def render(summary):
    groups = [(p, row) for p, row in summary["products"].items()] + [("本次合计", summary["total"])]
    head = summary["verified_commit"] or "未绑定提交，按输入摘要核对"
    lines = ["# 五产品语义质量核对", "", f"本次核验版本　`{head}`", "",
             f"输入摘要　`{summary['inputs_sha256']}`", "",
             "只含本次选择的目标及其直接取样版本。前两项和非空前提按整份版本计算。"
             "例外和未决对照按固定样例计算，最后两项按去重论点计算。无适用项以长横线表示。", "",
             "| 指标 | " + " | ".join(name for name, _ in groups) + " |",
             "| --- |" + " ---: |" * len(groups)]
    for key, label in TITLES.items():
        cells = [f"{r[key]['numerator']}/{r[key]['denominator']}" if r[key]["denominator"] else "—"
                 for _, r in groups]
        lines.append(f"| {label} | " + " | ".join(cells) + " |")
    totals = summary["total"]
    changes = totals["mutations"]
    counts = Counter(changes["counts"])
    lines += ["", f"正文中另有 {totals['modeled_units']['explanatory']} 个说明单元。专项证明只计本次逐效果的 "
              "`_scope` 命题。整份版本的一般条件证明另查 `everyRuleHasWitness` 和 `everyInputMatters`。", "",
              f"原情景检出 {counts['seed']}，补充对照检出 {counts['control']}，"
              f"漏检 {counts['survived']}，域内等价 {counts['equivalent_in_domain']}。"
              f"共比较 {changes['comparisons']} 次。不适用的目标与操作类别组合共 {changes['ineligible_pairs']} 对。", "",
              f"整份版本涉及 {totals['exceptions']['edition_exclusions']} 个排除条件和 "
              f"{totals['unknowns']['edition_inputs']} 个条件输入位置。后者含排除条件，不含额外的优先范围核验位。"
              "固定对照只问选中规则。对照缺项不表示证明错误或没有做过有限穷举。", "",
              "独立复核、直接裁判依据只统计本论点有据可查的记录。零条登记不能说明现实中没有争议。", "",
              "## 核验范围", ""]
    for alias, doc in summary["editions"].items():
        lines.append(f"- {doc['product']} · `{alias}` · `{doc['version']}`")
    lines += ["", "## 待补固定对照", ""]
    gaps = []
    for key, target in summary["targets"].items():
        for group in ("exceptions", "unknowns"):
            missing = [k for k, pair in target[group].items() if not pair]
            if missing:
                gaps.append(f"- `{key}` {TITLES[group]} · " + "、".join(missing))
    lines += gaps or ["在本次选择中未发现缺项。"]
    if gaps:
        lines += ["", "同名 JSON 的 `suggestions` 给出有限表里的候选对照。采纳前请先核实事件能否同时发生。"]
    lines += ["", "逐项输入、位置和证明名见 `quality.json`，结果与公理依赖见 `execution.json`。"
              "须核实运行状态为 `passed`。计算口径见 `research/mutations/QUALITY.md`。"]
    return "\n".join(lines) + "\n"
