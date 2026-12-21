"""Connect the finite mutation run to independent, symbolic clause expectations."""
import re

from lean4terms.studies import require


def folded(fields, op="both", negative=False):
    value = ".yes" if op == "both" else ".no"
    for field in fields:
        require(re.fullmatch(r"\w+", field), "Unsafe fact name")
        fact = f"(s .«{field}»)"
        if negative:
            fact = f"(invert {fact})"
        value = f"({op} {value} {fact})"
    return value


def profile(row, symbol, rule):
    """Expose only the definitional reductions. Lean checks 'change' and the
    independent, hand-written right side for arbitrary evidence, not just samples.
    A new second ground for the same query requires a new proof.
    """
    required = folded(rule["required"])
    excluded = folded(rule["excluded"], negative=True)
    alternative = folded(rule["any_of"], "either") if rule["any_of"] else ".yes"
    raw = f"(either .no (both (both {required} {excluded}) {alternative}))"
    if rule["force"] == "priority":
        raw = f"(identified {raw} v)"
    name = row["id"].replace("-", "_")
    return (f"(s : Evidence) (v : Truth) :\n"
            f"    ({symbol}.rules[{row['index']}]?).map (fun r => query {symbol} r s v) =\n"
            f"      some (Profiles.{name} s v) := by\n"
            f"  change some {raw} = _\n"
            f"  simp only [Profiles.{name}, yesBoth, bothYes, noEither]")


# Additional statements use the same paragraph and proof module as the target.
RELATED = {
    "feishu-transfer": "sharedPhoneDoesNotMergeRoles",
    "feishu-access": "sharedPhoneDoesNotMergeRoles",
    "instant-sharing": "rejectionIsNotUnbinding",
    "quark-close": "results",
    "quark-login": "results",
}


def statements(row):
    names = [row["proof"]]
    if row["id"] in RELATED:
        names.append(row["proof"].rsplit(".", 1)[0] + "." + RELATED[row["id"]])
    return names


def retest(row, symbol, statement, change, operation, prefix):
    """State the expected result before asking Lean to prove it."""
    lemma = statement.rsplit(".", 1)[1]
    key = row["id"]
    refuted = (
        (lemma in {"sharedPhoneDoesNotMergeRoles", "rejectionIsNotUnbinding"}
         and change.code == "M05" and change.arg == 0)
        or (key == "instant-return" and change.code in {"M04", "M05"})
        or (key == "quark-close" and lemma == "results"
            and change.code == "M04" and change.arg == 1)
    )
    clause = f"changeClause {symbol} {row['index']} ({operation})"
    prop = f"(retest% {statement} at {symbol} with ({clause}))"
    proof = "by decide +kernel"
    if lemma == "refundGrounds":
        if refuted:
            # The unchanged Taobao rule and the altered Instant rule must
            # disagree on the same paid/exception facts as the witness.
            facts = ("[.yes, .yes, .yes]" if change.code == "M04"
                     else "[.yes, .no, .no]")
            proof = (f"by\n  intro h\n  have eq := h.2.1 (evidenceFor "
                     f"({symbol}.rules.get ⟨{row['index']}, by decide +kernel⟩) {facts})\n"
                     "  change Truth.no = Truth.yes at eq\n  cases eq")
        else:
            proof = "⟨by decide +kernel, fun _ => rfl, by decide +kernel⟩"
    elif lemma in {"removalProfile", "approvals", "interrupted"}:
        proof = "by intro x y; cases x <;> cases y <;> decide +kernel"
    elif lemma == "edges":
        proof = "by\n  repeat' apply And.intro\n  all_goals decide +kernel"
    elif lemma == "interval":
        proof = """by
  intro d
  split <;> split
  · exact iff_of_false (by decide +kernel) (by omega)
  · omega
  · exact iff_of_true (by decide +kernel) (by omega)
  · exact iff_of_false (by decide +kernel) (by omega)"""
    name = prefix + "_vs_" + lemma
    proposition = ("¬ " if refuted else "") + prop
    return (dict(proof=statement, result="refuted" if refuted else "preserved", theorem=name),
            f": {proposition} := {proof}")


def change_key(op):
    return op.code if op.arg is None else f"{op.code}:{op.arg}"


def review_notes(notes, rows):
    require(isinstance(notes, dict) and set(notes) == {r["id"] for r in rows},
            "Audit targets differ from the registered targets")
    for name, item in notes.items():
        fields = {"question", "alternative", "verify"}
        require(isinstance(item, dict)
                and fields | {"controls"} <= item.keys() <= fields | {"controls", "conditional", "inconsistent"}
                and all(isinstance(item[k], str) and item[k].strip() for k in fields), name + ": audit notes")
        controls = item["controls"]
        require(isinstance(controls, list)
                and all(isinstance(key, str) and re.fullmatch(r"M0[45]:\d+|M06|M10:[+-]", key)
                        for key in controls)
                and len(set(controls)) == len(controls), name + ": controls")
        conditional, impossible = item.get("conditional", {}), item.get("inconsistent", {})
        require(isinstance(conditional, dict) and isinstance(impossible, dict)
                and not conditional.keys() & impossible.keys()
                and (conditional.keys() | impossible.keys()) <= set(controls), name + ": witness limits")


def diagnose(row, rule, note, change, table, witness, checks):
    """Give each additional control a decision boundary and a replayable observation.
    No claim of real-world reachability or exhaustiveness of the old statements.
    """
    key = change_key(change)
    require(witness in row["controls"] and key in note["controls"], row["id"] + ": unexpected control " + key)
    before, after = table[witness]
    require(before.scope != after.scope, key + ": no scope difference")
    if change.code in {"M04", "M05"}:
        focus = rule["excluded" if change.code == "M04" else "required"][change.arg]
    elif change.code == "M06":
        focus = "条件合取与析取"
    else:
        require(change.code == "M10" and before.scope == "?" and after.scope == change.arg,
                key + ": unsupported control")
        focus = "未决证据"
    expected = [] if change.code == "M10" else statements(row)
    require([c["proof"] for c in checks] == expected and
            all(c["result"] in {"refuted", "preserved"} for c in checks),
            key + ": wrong statement coverage")
    outcome = ("decision" if not checks else
               "refuted" if any(c["result"] == "refuted" for c in checks) else "preserved")
    result = dict(key=key, focus=focus, classification=outcome, statements=checks, scenario="synthetic")
    for limit in ("conditional", "inconsistent"):
        if key in note.get(limit, {}):
            missing = note[limit][key]
            require(change.code == "M05" and missing == witness[:change.arg] + "?" + witness[change.arg+1:]
                    and missing in table, key + ": expected one unknown fact")
            original, mutant = table[missing]
            require(original.scope == "?" and mutant.scope != "?", key + ": no missing-record witness")
            result.update(scenario=limit, missing_record=dict(input=missing, original=original.scope,
                                                             mutant=mutant.scope))
    return result


def render(reports, notes):
    """A reader's view of just the additional controls. Only emit after kernel checks."""
    lines = ["# 补充对照逐项核对", "",
             "每行只改变一处。加号表示成立，减号表示不成立，问号表示证据未决。"
             "列顺序见各项的输入。所列命题只代表这次复测范围，未判定平台实际行为。", "",
             "改写条款后，原命题可能被推翻，也可能仍成立。未决值改判发生在读取答案时，"
             "此时条款和原命题均未改写。公理依赖和完整名称见同目录 execution.json。"]
    for target in reports:
        key = target["id"]
        note = notes[key]
        lines.extend(["", f"## {key}　{note['question']}", "",
                      f"`{target['finding']}` · `{target['span']}` · `{target['profile']}`", "",
                      note["alternative"], "", note["verify"], "",
                      "输入依次为" + "、".join(target["inputs"]) + "。", ""])
        controls = [m for m in target["mutations"] if "audit" in m]
        if not controls:
            lines.append("此目标没有仅由补充对照区分的变体。")
            continue
        lines.extend(["| 变体 | 核对项 | 输入 | 原结果 → 变体 | 原命题复测 |",
                      "| --- | --- | --- | --- | --- |"])
        for item in controls:
            a = item["audit"]
            example, = (v for v in item["examples"] if v["input"] == item["witness"])
            outcomes = "、".join(
                c["proof"].split(".")[-1] + (" 被推翻" if c["result"] == "refuted" else " 仍成立")
                for c in a["statements"]) or "仅改判未决答案"
            if "missing_record" in a:
                extra = a["missing_record"]
                label = "事件顺序矛盾" if a["scenario"] == "inconsistent" else "须另核能否发生"
                outcomes += f"。原输入{label}。缺记录对照 `{extra['input']}` 转为 `{extra['mutant']}`，原应未决"
            lines.append(f"| `{a['key']}` | {a['focus']} | `{item['witness']}` | "
                         f"`{example['original']['scope']}` → `{example['mutant']['scope']}` | {outcomes} |")
    return "\n".join(lines) + "\n"
