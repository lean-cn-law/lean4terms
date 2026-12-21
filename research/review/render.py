"""Local Markdown for people reviewing an interpretation, with links back to public evidence."""
from collections import Counter
from html import escape
import re
from urllib.parse import quote, urljoin

from research.mutations import quality
from research.review.records import CHOICES, LABELS

REPO = "https://github.com/lean-cn-law/lean4terms"
AXES = {"technical": "技术验证", "semantic": "语义复核", "legal": "法律评估", "publication": "公开发布"}
KINDS = {"candidate": "研究候选", "court": "裁判明引", "agreement": "协议明引"}


def state_text(state):
    return " · ".join(f"{label}　{LABELS.get(state[k]) or CHOICES[k][state[k]]}" for k, label in AXES.items())


def url(path, commit):
    return f"{REPO}/blob/{commit or 'main'}/{quote(path)}"


def observations(mapping):
    return "、".join(f"`{key}` → `{value}`" for key, value in mapping.items()) or "无"


def scenario(row, replay):
    note = row["audit"]
    key = row["id"]
    lines = ["", f"### {note['question']}", "", note["alternative"], "", note["verify"], "",
             f"`{key}` · `{row['span']}` · 规则索引 {row['index']}（从零起）", "",
             "查询依次为主体、规范、动作、相对方、解释和方式。"
             + " / ".join(f"`{s}`" for s in row["query"]), "",
             "输入依次为" + "、".join(row["inputs"]) + "。", "",
             "- 原定理情景　" + observations(row["seed"]),
             "- 补充对照　" + observations(row["controls"])]
    for kind, label in (("inconsistent", "原对照事件时序矛盾"), ("conditional", "原对照可达性待核")):
        for code, check in note.get(kind, {}).items():
            lines.append(f"- {code} {label}，另核缺失记录的 `{check}`。")
    if not replay:
        lines.append("- 本次没有可引用的变异结果。上列是登记预期。")
        return lines
    tests = replay["mutations"]
    counts = Counter(m["status"] for m in tests)
    lines += ["", f"本次核对 `{replay['profile']}`。原情景检出 {counts['seed']}，补充对照检出 "
              f"{counts['control']}，域内等价 {counts['equivalent_in_domain']}，漏检 {counts['survived']}。"]
    for m in tests:
        if "audit" in m:
            a = m["audit"]
            outcomes = "、".join(s["proof"].split(".")[-1] +
                                (" 被推翻" if s["result"] == "refuted" else " 仍成立")
                                for s in a["statements"]) or "仅改判未决答案"
            lines.append(f"- `{a['key']}` {a['focus']} · `{m['witness']}` · {outcomes}")
    for field, pair in quality.contrasts(row, replay)["suggestions"].items():
        lines.append(f"- 有限表候选 · {field}　" + observations(pair))
    return lines


def sources(packet):
    lines = ["", "## 原文定位", "",
             "字符区间从零起，含起点、不含终点。请从官方链接核对当时版本。"
             "报告和阅读提示是项目释读。片段和全文摘要见同名 JSON。"]
    documents = {}
    for ref, span in packet["sources"].items():
        documents.setdefault(span["alias"], []).append((ref, span))
    for alias, items in documents.items():
        first = items[0][1]
        if first.get("kind"):
            kind = "裁判材料" if first["kind"] == "court" else "对照材料"
            lines += ["", f"### {alias} · [{kind}](<{first['url']}>)", "", first["version"]]
        else:
            lines += ["", f"### {alias} · [官方文本](<{first['official_url']}>)", "",
                      f"`{first['version']}` · {first['country_version']} · {first['language']}", "",
                      " · ".join(f"{label} {first[key] or '未注明'}" for key, label in
                                 (("published_on", "发布"), ("effective_on", "生效"),
                                  ("last_updated_on", "更新"), ("observed_at", "观察")))]
        lines.append("")
        for ref, s in items:
            cue = " · " + s["question"] if s.get("question") else ""
            lines.append(f"- {s['article']} · `{ref}`{cue}")
    return lines


def render(packet, commit, replays):
    key = packet["finding"]
    base = url(packet["report"], commit)
    # The report is published Markdown. Resolve its relative links at the reviewed revision.
    body = re.sub(r"\]\(([^)\n]+)\)", lambda m: "](" + urljoin(base, m[1]) + ")", packet["body"])
    lines = [f"# {packet['section']}", "", f"[{packet['title']}]({base}) · `{key}`", "",
             state_text(packet["state"]), "", "本次核对的提交　" + (f"`{commit}`" if commit else "未绑定，文件链接指向 main"),
             "", f"材料指纹　`{packet['inputs']}`", "",
             "## 复核问题", "",
             "哪些条件直接来自这版条文？试着只改变一个事实，找出能够推翻原判断的解释、例外或时间顺序。"
             "请区分模型中的条件成立、当事人能否行使权利和实际履行。"]
    if packet["targets"]:
        lines += ["", "以下使用合成输入。`+` 表示有肯定证据，`-` 表示有否定证据，`?` 表示未决。"
                  "箭头右侧回答所问规则是否适用。条件不满足也不能直接推出相反规范。"]
        for row in packet["targets"]:
            lines.extend(scenario(row, replays.get(row["id"])))
    else:
        lines += ["", "本论点没有登记五产品变异目标。按下列原节和证明核对现有例子、反证与界限，"
                  "未列出的情景请作为建议对照提出。"]
    if "case" in packet:
        lines += ["", "## 司法材料的范围", "", "限公开案例节录，实际执行另核。", ""]
        for field, label in (("claim", "主张"), ("facts", "事实"), ("holding", "裁判"),
                             ("assumption", "假设"), ("rebuttal", "反证"), ("unknown", "未知")):
            lines.append(f"- {label}　{packet['case'][field]}")
    lines += ["", "## 报告原节", "", body]
    lines.extend(sources(packet))
    lines += ["", "## 法源关联", ""]
    for item in packet["laws"]:
        where = item["article"] + (f"第 {item['paragraph']} 款" if item["paragraph"] else "")
        kind = KINDS[item["basis"]]
        if item["cited"] == "instrument":
            kind += "法名，条号为研究定位"
        elif item["cited"] == "provision":
            kind += "条号"
        lines += [f"- {kind} · [{item['title']}{where}]({item['url']}) · {item['edition']}"
                  f" · [主仓定位]({item['upstream']}) · `{item['span']}`",
                  "  " + item["question"] + " " + item["limits"]]
    lines.append("关联只说明核查位置，法律适用另行评估。" if packet["laws"] else "尚无直接登记。")
    lines += ["", "## 从证明查回条款", ""]
    for name, proof in packet["proofs"].items():
        lines.append(f"- [`{name}`]({url(proof['module'], commit)})")
        for item in proof["evidence"]:
            lines.append(f"  - [`{item['unit']}`]({url(item['translation'], commit)}) · `{item['span']}`")
    for reading in packet["interpretations"].values():
        lines += ["", reading["reading"]]
    lines += ["", "## 复核记录与反馈", ""]
    for event in packet["history"]:
        label = CHOICES[event["axis"]][event["decision"]]
        reason = escape(" ".join(event["reason"].split())).replace("[", r"\[")
        lines.append(f"- {event['date']} [{label}]({event['permalink']}) · {reason}")
    if not packet["history"]:
        lines.append("尚无本论点的人审登记。")
    lines += ["", f"先[搜索原帖]({REPO}/issues?q={quote(key)})。已有相关讨论请直接回复。"
              f"也可用[复核表单]({REPO}/issues/new?template=review.yml)。", "",
              f"> 我核对了 `{key}`，版本与位置是……。原判断依据是……。另一种解释是……。"
              "只改变……，结果将……。尚待核实……。复核日期、参与情况、利益关系、工具辅助和允许公开转述的范围为……。",
              "", "只提供公开定位和必要短引。不要提交完整原文、账号、订单或非公开材料。"
              "工具检查不代表独立意见、法律结论或发布许可。"]
    return "\n".join(lines) + "\n"
