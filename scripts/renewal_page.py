"""Render renewal cases for the research site or a standalone Python preview."""
from base64 import b64encode
import json

from scripts import renewal_demo as renewal
from lean4terms.site import LOCALES, REPO_URL, ROOT, h, page, route
from lean4terms.studies import require
from research.articles.baidu import replay


def examples(graph, groups):
    context = renewal.basis(graph)
    template = renewal.read(renewal.EXAMPLE)
    facts = template["facts"]
    require(facts["scheduled"] == 24 and facts["expires"] == 48
            and 0 < facts["cancelled"] < facts["displayed"] < facts["scheduled"], "Renewal grid changed")
    require(template["policy"]["edition"] == context["edition"], "Stale renewal example")
    require(groups == replay.agent_groups(), "Missing or changed renewal observations")
    runs = {}
    for revision in renewal.REVISIONS:
        for option, prior in (("receipt", None), ("early", True), ("later", False), ("other", True)):
            for claim in (False, True):
                req = renewal.scenario(template, revision, prior)
                req["proposed_action"]["retained"] = claim
                if option == "other":
                    req["evidence"][0]["cycle_id"] = "demo-02"
                record = renewal.record(req, context)
                result = record["result"]
                if option == "other":
                    require(result["status"] == "review" and result["retained"] is None,
                            "Foreign cycle accepted")
                else:
                    outcomes = groups[revision, facts["cancelled"], prior]
                    answer = next(iter(outcomes)) if len(outcomes) == 1 else None
                    status = ("needs_evidence" if answer is None else
                              "supported" if answer == claim else "contradicted")
                    require(result["status"] == status and result["retained"] is answer, "Renewal mismatch")
                runs[f"{revision}-{option}-{int(claim)}"] = record
    return template, runs


def options(name, label, choices, selected):
    items = "".join(f'<label><input type="radio" name="{name}" value="{value}"'
                    f'{" checked" if value == selected else ""}><span>{h(text)}</span></label>'
                    for value, text in choices)
    return f'<fieldset><legend>{label}</legend><div>{items}</div></fieldset>'


def response(s, key, record, initial):
    result = record["result"]
    c = record["request"]["facts"]["cancelled"]
    title = {
        "supported": s("这句答复有依据", "The reply is supported"),
        "contradicted": s("这句答复与模型矛盾", "The reply contradicts the model"),
        "needs_evidence": s("先补查一项记录", "Check one more fact"),
        "review": s("转交人工核对", "Refer for review"),
    }[result["status"]]
    reason = {
        "missing_prior": s(f"同一张回执，若指令在第 {c-1} 小时形成，就会保留。若在第 {c} 小时与退订同时生效，就不保留。请查本期指令的先后顺序。",
                           f"Same receipt, opposite answers. An instruction issued at hour {c-1} survives. One issued at hour {c}, exactly at cancellation, does not. Check the order of events for this cycle."),
        "prior_instruction": s("取消前已经委托。至少一条规则仍保留这笔指令。",
                               "The instruction predates cancellation. At least one clause still preserves it."),
        "no_prior_instruction": s("取消前未形成这笔指令，两条规则都不保留它。",
                                  "The instruction did not predate cancellation. Neither clause preserves it."),
        "completed_only": s("两条都要求在取消前执行完毕。按时取消、按计划执行时，指令不保留。",
                            "Both clauses require earlier execution. With timely cancellation and execution on schedule, the instruction does not survive."),
        "unbound_evidence": s("记录属于另一服务期，不能据此答复。请核对周期标识与退订生效时间。",
                              "This log belongs to another cycle. Check the cycle ID and the effective cancellation time."),
    }[result["reason"]]
    labels = {
        "check_receipt": s("核对回执", "Check receipt"),
        "validate_log": s("核验记录", "Validate log"),
        "lookup_issued_before_cancel": s("查逐笔委托", "Look up mandate"),
        "check_reply": s("比对答复", "Check reply"),
        "hold_reply": s("暂缓答复", "Hold reply"),
    }
    steps = " → ".join(labels[step] for step in record["steps"])
    raw = h(json.dumps(record, ensure_ascii=False, indent=2, sort_keys=True))
    return f"""<section data-run="{key}"{"" if initial else " hidden"}>
      <div class="renew-verdict" data-status="{h(result['status'])}"><code>{h(result['status'])}</code><h2>{title}</h2><p>{reason}</p>
      <div class="renew-steps">{steps}</div></div>
      <details><summary>{s("查看可重放记录","Inspect replay record")} · <code>{record['sha256'][:10]}</code></summary>
      <pre>{raw}</pre></details></section>"""


def offline_links(s):
    def download(path, label):
        data = b64encode(path.read_bytes()).decode("ascii")
        return f'<a href="data:application/json;base64,{data}" download="{h(path.name)}">{label} ↓</a>'

    model = "research/articles/baidu-netdisk/Settlement.lean"
    source = (ROOT / model).read_text(encoding="utf8")
    start = source.index("inductive Revision")
    excerpt = source[start:source.index("/--", start)].strip()
    require(all(f"theorem {name}" in excerpt for name in ("answerSound", "evidenceNeeded")),
            "Incomplete renewal proof excerpt")
    return f"""{download(renewal.EXAMPLE, s("示例请求", "Sample request"))} ·
      {download(renewal.SCHEMA, s("输入输出格式", "JSON schema"))}
      <details class="renew-proofs"><summary>{s("查看两项 Lean 证明的源码节选", "Read the two Lean proof excerpts")}</summary>
      <p>{s("逐笔委托，按时退订。补充记录须真实且属于同一期。完整定义和引理见",
        "Timely cancellation and a truthful per-cycle log when supplied. For the definitions and lemmas see")}
      <code>{model}</code></p><pre>{h(excerpt)}</pre></details>"""


def offline_page(ed, title, body):
    style = "\n".join((ROOT / "web" / f).read_text(encoding="utf8") for f in ("style.css", "journal.css"))
    script = (ROOT / "web/journal.js").read_text(encoding="utf8")
    require("</script" not in script.lower() and "</style" not in style.lower(), "Invalid inline asset")
    label = ed.t("离线演示 · Python 预计算，未运行 Lean", "Offline demo · Python results, no Lean run")
    return f"""<!doctype html>
<html lang="{ed.lang}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; base-uri 'none'; form-action 'none'">
<title>{h(title)} · Lean4Terms</title><style>{style}</style></head>
<body><header class="shell"><div class="renew-brand"><strong>Lean4Terms</strong><small>{label}</small></div></header>
<main class="shell">{body}</main><script>{script}</script></body></html>
"""


def render(ed, samples, groups, *, standalone=False):
    s = ed.t
    template, runs = samples
    title = s("退订成功，扣款指令还在吗？", "Can a payment instruction survive cancellation?")
    facts = template["facts"]
    events = [("cancelled", s("退订生效", "Cancelled")), ("displayed", s("页面更新", "Display updated")),
              ("scheduled", s("计划划扣", "Debit scheduled")), ("expires", s("本期到期", "Period ends"))]
    timeline = "".join(f'<div><dt>{label}</dt><dd>+{facts[k]} h</dd></div>' for k, label in events)
    evidence = options("log", s("1　提供哪份记录？", "1　Available evidence"), [
        ("receipt", s("只有回执", "Receipt only")), ("early", s("取消前已委托", "Issued earlier")),
        ("later", s("取消前未委托", "Not issued earlier")), ("other", s("误传其他周期", "Wrong cycle"))], "receipt")
    revisions = list(zip(renewal.REVISIONS, [s("原规则", "Original"), s("仅改一条", "Edit one"),
                                            s("两条都改", "Edit both")], strict=True))
    policy = options("revision", s("2　几条改为只保留已执行完毕的指令？",
                                    "2　How many clauses require completed execution?"), revisions, "original")
    proposal = options("claim", s("3　客服拟如何答复？", "3　Proposed reply"), [
        ("0", s("指令不再保留", "Not retained")), ("1", s("指令仍然保留", "Retained"))], "0")
    results = "".join(response(s, key, run, key == "original-receipt-0") for key, run in runs.items())
    comparison = {}
    for revision, _ in revisions:
        blind = replay.metrics(groups, revision, False)
        known = replay.metrics(groups, revision, True)
        comparison[revision] = dict(blind, remaining=known["uncertain"])
    columns = "".join(f'<th scope="col">{label}</th>' for _, label in revisions)
    rows = []
    for metric, label in [
        ("retained", s("保留指令", "Retained")),
        ("uncertain", s("仅回执待查", "Unknown with receipt")),
        ("forced_errors", s("强答最少错判", "Minimum forced errors")),
        ("remaining", s("补证后待查", "Unknown with log")),
    ]:
        cells = "".join(f"<td>{comparison[rev][metric]}</td>" for rev, _ in revisions)
        rows.append(f'<tr><th scope="row">{label}</th>{cells}</tr>')
    total = replay.metrics(groups, "original", False)["total"]
    subtitle = s("客服 Agent 准备说“这笔指令不再保留”。先选“取消前已委托”，看看为什么这句话说早了。再试着改一条规则。",
                 "An agent wants to say the instruction no longer applies. Select “Issued earlier” to see the mistake. Then try editing one clause.")
    report = "studies/baidu-netdisk.html" if ed.zh else "zh-CN/studies/baidu-netdisk.html"
    links = offline_links(s) if standalone else f"""
      <a href="{report}#claim-instruction">{s("回执能证明什么","Receipt limits (Chinese)")}</a> ·
      <a href="{report}#claim-survival">{s("修订与对照","Compare edits (Chinese)")}</a> ·
      <a href="{REPO_URL}/blob/main/research/articles/baidu-netdisk/Settlement.lean">{s("Lean 证明","Lean proofs")} ↗</a> ·
      <a href="{REPO_URL}/blob/main/docs/renewal.md">{s("接入与复验","Integration guide")} ↗</a>"""
    body = f"""<article class="renew">
      <header><div class="rubric">{s("五分钟体验　/　客服 Agent · 合成记录","Five-minute demo　/　Support agent · Synthetic data")}</div>
      <h1>{title}</h1><p>{subtitle}</p></header>
      <dl class="renew-clock">{timeline}</dl>
      <div class="renew-work">
        <form hidden>{evidence}{policy}{proposal}</form>
        <noscript>{s("当前示例只有回执。启用 JavaScript 可切换证据和规则。","Receipt only. Enable JavaScript to try other cases.")}</noscript>
        <div class="renew-output"><div aria-live="polite">{results}</div>
        <button type="button" class="button button-outline" hidden>{s("下载当前记录","Download record")} ↓</button>
        <span>{s("仅核对答复，不执行扣款或退款。","Reply check only. No charges or refunds.")}</span></div>
      </div>
      <section class="renew-grid"><h2>{s(f"在 {total} 组按时退订中，哪些需要补证？",f"Which of {total} timely cancellations need more evidence?")}</h2>
      <p>{s("委托和退订生效各取第 0 至 24 小时，显示与生效同步，每组等权。按相同回执分组，如果必须二选一，每组至少错较少一侧的次数。",
            "Issue and cancellation hours each range from 0 to 24. The display updates immediately. With equal weight per history, a forced yes/no answer must miss at least the minority in each group of identical receipts.")}</p>
      <table><thead><tr><th scope="col">{s("组数","Cases")}</th>{columns}</tr></thead>
      <tbody>{"".join(rows)}</tbody></table>
      <p>{s("这里按逐笔委托解释，两条各自生效，假设按计划执行。修订仅为假设。合成计数不能估计实际差错率，也不能断定是否扣款或应当退款。",
            "Each clause can independently preserve a per-cycle instruction. Execution is assumed on schedule. Edits are hypothetical. These counts cannot estimate real error rates or establish payment or refund entitlement.")}</p></section>
      <section class="renew-guide"><h2>{s("在本地核对这次答复","Check the reply locally")}</h2>
      <p>{s("在同一版本的仓库中先运行 uv sync --frozen 安装依赖。将下面的文件名替换为下载记录的路径。",
            "Run uv sync --frozen once in the same checkout. Replace the filename below with the path to the downloaded record.")}</p>
      <pre>uv run --frozen --offline python scripts/renewal_demo.py --replay renewal.json</pre>
      <p>{s("中国大陆成年个人 · 百度网盘 2026 年 12 月 15 日观察版 · 解释待独立复核",
            "Mainland China · adults · Baidu Netdisk observed 15 Dec 2026 · interpretation pending review")}</p>
      {links}</section>
    </article>"""
    if standalone:
        return offline_page(ed, title, body)
    return page(title, body, ed.lang, route(ed.lang, "renewal.html"), description=subtitle)


def main():
    """Build without a previous site, private captures or a Lean toolchain."""
    from scripts import journal, trace_reports

    books = journal.load()
    graph = trace_reports.resolve(books)
    groups = replay.agent_groups()
    samples = examples(graph, groups)
    dest = ROOT / "artifacts/runs/renewal-demo"
    dest.mkdir(parents=True, exist_ok=True)
    for lang in LOCALES:
        ed = journal.Edition(books, lang, graph)
        path = dest / (lang + ".html")
        path.write_text(render(ed, samples, groups, standalone=True), encoding="utf8", newline="\n")
        print(path)


if __name__ == "__main__":
    main()
