"""Reader-facing views of a fresh full mutation audit and the ticket replay."""
from collections import Counter, defaultdict
from urllib.parse import quote

from lean4terms.site import REPO_URL, h, link, page, route, safe_url
from lean4terms.studies import require
from research.mutations import quality
from research.review import records

PRODUCTS = {"飞书": ("feishu", "Feishu"), "淘宝闪购": ("instant", "Taobao Instant Commerce"),
            "夸克": ("quark", "Quark"), "大麦": ("damai", "Damai"), "千问": ("qianwen", "Qianwen")}
DECISIONS = {"pending": "Awaiting independent review", "stale": "Material changed · review again",
            "retain": "Reviewed · retain", "revise": "Reviewed · revision suggested",
            "dispute": "Disputed", "investigate": "More evidence needed",
             "unassessed": "Not assessed", "assessed": "Assessed", "draft": "Draft",
             "approved": "Approved", "published": "Published", "withdrawn": "Approval withdrawn"}

# Each denominator refers to a specific population. Never combine ratios into a score.
METRICS = {
    "modeled_units": ("Modeled text units", "选中版本中建模的正文单元。分母含说明性单元。",
                      "Modeled units in the sampled editions. The total includes explanatory units."),
    "profiles": ("Effect-specific proofs", "逐项证明适用条件的效果数，分母为这些版本的全部规范效果。",
                 "Selected effects with a scope proof out of all modeled effects in these editions."),
    "mutations": ("Detectable changes", "固定样例检出的改写，分母排除在本次有限域内等价的变体。",
                  "Changes exposed by fixed examples. The denominator excludes equivalents in this finite domain."),
    "exceptions": ("Exception pairs", "只翻转一项例外就改变答案的固定配对，按目标中的排除条件计。",
                   "Sampled exclusions with fixed examples where toggling only that exception reverses the answer."),
    "unknowns": ("Unknown-input pairs", "选定输入中，已用固定对照说明只补一项证据就能从未决变成确定的位置。",
                 "Selected inputs with a fixed pair where resolving one unknown makes the answer definite."),
    "nonempty": ("Satisfiable conditions", "这些版本中有可核见证的带条件规则。见证不代表真实交易发生过。",
                 "Conditional rules in these editions with a witness. A witness need not describe a real transaction."),
    "independent": ("Independent review", "有独立复核意见、结论为维持或建议修订的去重论点。材料变化后须重核。",
                    "Distinct findings independently reviewed with a retain or revise decision on current material."),
    "disputes": ("Court evidence", "直接关联法院材料的去重论点。零条登记不能说明现实中没有争议。",
                 "Distinct findings citing court material directly. Zero entries cannot rule out disputes."),
}


def fraction(metric):
    return f'{metric["numerator"]}/{metric["denominator"]}' if metric["denominator"] else "—"


def anchor(key):
    return "review-" + key.replace("/", "--")


def groups(summary, registered):
    """Reject a partial run, even if every selected proof passed."""
    targets = summary["targets"]
    require(targets and set(targets) == {r["id"] for r in registered} and
            len(targets) == len(registered), "Quality page requires the entire pilot")
    require(set(METRICS) == quality.TITLES.keys() == summary["total"].keys(), "Quality definitions")
    findings, docs = summary["findings"], summary["editions"]
    require(set(findings) == {r["finding"] for r in registered}, "Wrong quality findings")
    by_product = defaultdict(lambda: defaultdict(list))
    for row in registered:
        name = row["id"]
        report = targets[name]
        require(all(report[k] == row[k] for k in ("span", "index", "finding"))
                and list(report["unknowns"]) == row["inputs"], name + " changed")
        product = docs[report["alias"]]["product"]
        by_product[product][row["finding"]].append(name)
    require(by_product.keys() == summary["products"].keys() <= PRODUCTS.keys(), "Unknown quality product")
    require(summary["total"] == quality.summarize(targets.values(), docs, findings), "Wrong pilot totals")
    for product, entries in by_product.items():
        subset = [targets[name] for names in entries.values() for name in names]
        require(quality.summarize(subset, docs, findings) == summary["products"][product],
                product + " totals")
    return by_product


def matrix(ed, summary, products):
    s = ed.t
    title = s("八项指标怎样计算", "How to read the eight measures")
    label = s("按列名跳到产品论点。破折号表示分母为零。", "Select a column to reach the findings. A dash means no eligible items.")
    headings = "".join(f'<th scope="col"><a href="#{PRODUCTS[p][0]}">{h(s(p, PRODUCTS[p][1]))}</a></th>'
                       for p in products)
    lines = []
    for k, (en, cn_note, en_note) in METRICS.items():
        cells = "".join(f'<td>{fraction(summary["products"][p][k])}</td>' for p in products)
        lines.append(f'<tr><th scope="row"><details><summary>{h(s(quality.TITLES[k], en))}</summary>'
                     f'<p>{h(s(cn_note, en_note))}</p></details></th><td>{fraction(summary["total"][k])}</td>{cells}</tr>')
    return (f'<section id="measures" class="measure-grid"><h2>{title}</h2><p>{label}</p>'
            f'<div tabindex="0" role="region" aria-labelledby="measure-title" class="sheet"><table>'
            f'<caption id="measure-title">{s("展开行名查看分母与限制", "Expand a row label for its scope and limits")}</caption>'
            f'<thead><tr><th scope="col">{s("指标", "Measure")}</th><th scope="col">{s("试点合计","Pilot")}</th>'
            f'{headings}</tr></thead><tbody>{"".join(lines)}</tbody></table></div></section>')


def target_detail(s, key, item):
    missing = [name for name, pair in item["unknowns"].items() if not pair]
    gap = s(f"待补 {len(missing)} 项未决对照", f"{len(missing)} unknown-input gaps")
    title = s("输入顺序", "Input order (Chinese)")
    names = " · ".join(h(k) for k in item["unknowns"])
    lines = []
    for name in missing:
        sample = item["suggestions"].get(name)
        if sample:
            values = " / ".join(f"{h(k)} → {h(v)}" for k, v in sample.items())
            detail = f'{s("候选","Candidate")} <code>{values}</code>'
        else:
            detail = s("暂无候选", "No candidate recorded")
        lines.append(f'<li><span lang="zh-CN">{h(name)}</span> · {detail}</li>')
    extra = f'<ul>{"".join(lines)}</ul>' if lines else ""
    return (f'<div class="target-check"><strong>{h(key)}</strong> · {gap}'
            f'<p>{title}　<span lang="zh-CN">{names}</span></p>{extra}'
            f'<code>python research/mutations/check.py --target {h(key)}</code></div>')


def review_status(ed, key, item, history):
    """Count only decisions applying to precisely this evidence and set of editions."""
    refs = ed.graph["findings"][key]["spans"]
    versions = sorted({ed.graph["spans"][ref]["version"] for ref in refs})
    state = records.current(history, item["inputs"], versions)
    require(state["semantic"] == item["semantic"], key + " changed during review")

    def label(axis):
        decision = state[axis]
        return h(ed.t({**records.LABELS, **records.CHOICES[axis]}[decision], DECISIONS[decision]))

    semantic = label("semantic")
    if item["record"]:
        semantic += f' · <a href="{safe_url(item["record"])}">{ed.t("最近意见","Latest review")} ↗</a>'
    limits = (f'{ed.t("法律评估","Legal assessment")} · {label("legal")} / '
              f'{ed.t("论点发布","Finding publication")} · {label("publication")}')
    return semantic, limits


def queue(ed, summary, products):
    s = ed.t
    history = records.ledger(ed.graph)
    groups_html = []
    for product, entries in products.items():
        slug, english = PRODUCTS[product]
        versions = [h(d["version"]) for d in summary["editions"].values() if d["product"] == product]
        rows = []
        for key, names in entries.items():
            finding = summary["findings"][key]
            location = ed.graph["findings"][key]
            report = ed.books[key.split("/")[0]]
            source = link(route(ed.lang, "quality.html"), location["url"].split("#")[0], location["url"].split("#")[1])
            label = f'<a lang="zh-CN" href="{source}">{h(location["section"])} ↗</a>'
            if not ed.zh:
                label = f'<a href="{h(report["path"])}">{h(report["title"])}</a> · {label}'
            status, limits = review_status(ed, key, finding, history.get(key, []))
            notes = "".join(target_detail(s, name, summary["targets"][name]) for name in names)
            lookup = REPO_URL + "/issues?q=" + quote("is:issue " + key, safe="")
            rows.append(f'<article class="check-row" id="{h(anchor(key))}"><div><h4>{label}</h4>'
                        f'<code>{h(key)}</code> · <span>{status}</span></div>'
                        f'<details><summary>{s("查看对照与复核步骤","Inspect tests and review steps")}</summary>'
                        f'<p>{limits}</p>{notes}<p>{s("复核材料指纹","Review fingerprint")} <code>{h(finding["inputs"])}</code></p>'
                        f'<code>python research/review/check.py --finding {h(key)} --verify</code>'
                        f'<p><a href="{safe_url(lookup)}">{s("查找已有讨论","Find a discussion")} ↗</a>'
                        f' · <a href="#participate">{s("提交复核意见的方法","How to share a review")}</a></p>'
                        f'</details></article>')
        groups_html.append(f'<section id="{slug}" class="product-check"><h3>{h(s(product, english))}</h3>'
                           f'<p><code>{" · ".join(versions)}</code></p>{"".join(rows)}</section>')
    return "".join(groups_html)


def participation(s):
    links = [("law-bridge", "核对法源", "Check a legal citation"), ("mutation", "重放语义变异", "Replay a mutation"),
             ("case-study", "研究真实案例", "Investigate a case")]
    skills = "".join(f'<li><a href="{REPO_URL}/blob/main/.agents/skills/lean4terms-{key}/SKILL.md">'
                     f'{s(cn, en)} ↗</a> · <code>$lean4terms-{key}</code></li>' for key, cn, en in links)
    return f"""<section class="quality-action" id="participate"><div>
      <h2>{s("不用写代码也能复核", "Review without writing code")}</h2>
      <p>{s("挑一句判断，找到对应版本和条号。只改一个事实，说明结果为何应该改变。也可以指出摘要、翻译或举例遗漏的例外。", "Choose a claim and locate its edition and clause. Change one fact and explain why it affects the result. Missing exceptions and translation errors are welcome.")}</p>
      <p>{s("先查原帖。没有对应讨论再用表单。只给公开定位，不贴订单、账号或整份协议。", "Check existing discussions first. Use the form for a new question. Share public references only. Omit orders, accounts and full agreements.")}</p>
      <a href="quality.html#findings">{s("按论点选题","Choose a finding")}</a> ·
      <a href="{REPO_URL}/issues">{s("查找原帖", "Find an issue")} ↗</a> ·
      <a href="{REPO_URL}/issues/new?template=review.yml">{s("打开复核表单", "Open review form")} ↗</a> ·
      <a href="{REPO_URL}/blob/main/research/review/README.md">{s("意见示例与署名条件", "Review and attribution guide (Chinese)")} ↗</a>
      </div><div><h2>{s("使用项目技能", "Use a project skill")}</h2><ul>{skills}</ul>
      <a href="{REPO_URL}/blob/main/.agents/skills/README.md">{s("全部技能", "All skills")} ↗</a>
      </div></section>"""


def quality_page(ed, report, products):
    s = ed.t
    total = report["total"]
    changes = total["mutations"]
    counts = Counter(changes["counts"])
    title = s("哪些改写能被发现？", "Which changes would our tests catch?")
    intro = s("挑出五款产品的部分条款，故意改变条件、例外或后果，观察原有样例和补充对照能否发现差别。各产品的取样范围不同，不能据此排名。",
              "We change conditions, exceptions or consequences in a sample of terms from five products and check which examples expose the difference. Samples differ, so these results cannot rank products.")
    stats = "".join(f'<div><dt>{s(cn, en)}</dt><dd>{fraction(total[k])}</dd></div>' for k, cn, en in (
        ("mutations", "固定样例检出", "Changes caught"),
        ("unknowns", "单项未决对照", "Unknown-input pairs"),
        ("independent", "已独立复核的论点", "Findings reviewed")))
    detail = s(f'初始样例检出 {counts["seed"]} 个变体，补充对照另检出 {counts["control"]} 个，'
               f'漏检 {counts["survived"]} 个，域内等价 {counts["equivalent_in_domain"]} 个。'
               f'共比较 {changes["comparisons"]} 次。只在所选规则和有限输入内成立。',
               f'Initial examples detected {counts["seed"]} variants, additional controls detected {counts["control"]} more, '
               f'{counts["survived"]} escaped and {counts["equivalent_in_domain"]} were equivalent in this domain. '
               f'The {changes["comparisons"]} comparisons cover only the selected rules and finite inputs.')
    return page(title, f"""<div class="quality">
      <header class="quality-head"><div><div class="rubric">{s("语义质量 · 五产品试点","Semantic checks · Five-product pilot")}</div>
      <h1>{title}</h1><p>{intro}</p>
      <nav class="product-jumps"><a href="#measures">{s("计算口径","Measures")}</a>
      <a href="#findings">{s("按论点复核","Findings")}</a><a href="#participate">{s("如何参与","Get involved")}</a></nav></div>
      <dl>{stats}</dl></header>
      <p>{detail}</p>
      <p>{s("技术核验只覆盖本次试点。原文解释、法律评估与论点发布分别由人判断。",
            "The replay covers this pilot only. Humans review interpretations, legal questions and publication separately.")}</p>
      {matrix(ed, report, products)}
      <details class="recheck"><summary>{s("复算全部指标与输入摘要","Reproduce all measures and the input fingerprint")}</summary>
      <p>{s("使用仓库锁定环境。运行后在本次输出目录查看 quality.json 和 audit.md。页面只用本站构建时的完整试点重放。",
            "Use the pinned environment. See quality.json and audit.md in the new run directory. These figures come from the full pilot replayed during the site build.")}</p>
      <code>python research/mutations/check.py</code><p><code>{h(report["inputs_sha256"])}</code></p>
      <a href="{REPO_URL}/blob/main/research/mutations/README.md">{s("试验方法与限制","Method and limits (Chinese)")} ↗</a></details>
      <section id="findings"><h2>{s("选择一个论点复核", "Choose a finding to review")}</h2>
      <p>{s("例如，大麦转赠的通常流程要求转回原订票人。主办方主动取消时，受赠票自动作废，还要不要逐级转回？",
            "For example, a transferred Damai ticket normally travels back to the buyer. If the organizer cancels the event and the ticket becomes void, is that step still needed?")}
      <a href="studies/ticket-refund.html">{s("阅读退票专题", "Read the concert study")} →</a></p>
      <p>{s("展开论点，按列出的输入顺序读配对。+ 表示肯定，- 表示否定，? 表示未决。箭头后是规则是否适用。候选来自枚举，尚未计入固定覆盖。",
            "Open a finding and read the inputs in the listed order. + means yes, - means no, and ? means unknown. The arrow gives applicability. Candidate pairs from enumeration do not count as fixed tests.")}</p>
      {queue(ed, report, products)}</section>
      {citations(ed)}{participation(s)}</div>""", ed.lang, route(ed.lang, "quality.html"), description=intro)


def reference_links(citation):
    """A missing index is different from a successful lookup with no hits."""
    if citation["coverage"] != "indexed":
        details = "本版无对应引用索引，关系待核"
    else:
        hits = []
        for direction, label in (("incoming", "被引"), ("outgoing", "引出")):
            for row in citation[direction]:
                history = " · 涉及历史文本" if row["source_historical"] or row["target_historical"] else ""
                hits.append(f'<li>{label}　<code>{h(row["source"])} → {h(row["target"])}</code>'
                            f' · {h(row["status"])}{history}</li>')
        details = (f'<ul>{"".join(hits)}</ul>' if hits else "本版索引没有命中，仍需核读正文")
    return (f'<p><a href="{safe_url(citation["kernel"])}">试验版本定位</a> · '
            f'<a href="../quality.html#citations">核对引用</a> '
            f'<code>--link {h(citation["id"])}</code></p>{details}')


def citations(ed):
    s = ed.t
    counts = Counter(ed.snapshot["coverage"][r["provision"]] for r in ed.laws["links"])
    total = sum(counts.values())
    indexed = counts["indexed"]
    summary = s(f"另有 {total} 项法源关联，覆盖 {len(ed.laws['laws'])} 部法规。其中 {indexed} 项对应本版主仓引用索引，"
                f"{total-indexed} 项缺可查范围。这个样本与上面的五产品试点分开计算。",
                f"A separate set of {total} links covers {len(ed.laws['laws'])} statutes and regulations. "
                f"The pinned community index covers {indexed} links. The remaining {total-indexed} lack a lookup. "
                "This set is distinct from the product sample.")
    example = s("退票主案中，法院明引民法典第498条。研究者另查第497条，才会沿第一项读到第506条。后两条不能由此计入裁判明引。",
                "The ticket case cites Civil Code Article 498. A separate research question points to Article 497, "
                "which refers to Article 506. That link cannot make either article a citation by the court.")
    return f"""<section class="citation-check" id="citations"><h2>{s("从一个论点查到法条", "From a finding to a statute")}</h2>
      <p>{summary}</p><p>{example}</p>
      <p>{s("在报告末尾展开证据，找到关联标识。将下方标识替换为所查项目。空列表只表示索引没有命中，空值表示无法查询。", "Open the evidence at the end of a Chinese report and substitute its link ID below. An empty list means no index hit. A null value means unavailable.")}</p>
      <code>python research/law_links/kernel.py --link ticket-fairness --json</code>
      <p><a href="{link(route(ed.lang,'quality.html'),route('zh-CN','studies/ticket-refund.html'),'evidence')}">{s("退票依据","Ticket evidence (Chinese)")}</a> ·
      <a href="{REPO_URL}/blob/main/research/law_links/kernel.md">{s("复算与限制","Reproduction guide (Chinese)")} ↗</a> ·
      <a href="https://github.com/{h(ed.laws['repository'])}/tree/{h(ed.snapshot['commit'])}">Kernel · {h(ed.snapshot['commit'][:8])} ↗</a></p></section>"""


def ticket_example(s, samples):
    """Display only rows that agreed with Lean in this build."""
    # Two original units, queued request for unit 0, one added, both gates open.
    rows = {(j, ok): (once, filing, success)
            for kind, old, i, n, gate, ok, j, live, _, filing, success, once
            in (row for row in samples if row[0] == "queue")
            if (old, i, n, gate, live) == (2, 0, 1, True, True)}
    options = [
        ((1, True), s("同购的另一张", "Other original ticket")),
        ((2, True), s("审核期间新买的票", "Bought during review")),
        ((0, True), s("重复提交已退的票", "Already refunded")),
        ((0, False), s("首次未获准后重试", "Retry after denial")),
    ]
    require(all(key in rows for key, _ in options), "Incomplete ticket examples")
    headings = [s("一次用完", "One use"), s("按受理清单", "At filing"), s("按首次成功", "At approval")]
    controls, results = [], []
    for number, (key, title) in enumerate(options):
        selected = " checked" if number == 1 else ""
        ident = f"purchase-{number}"
        controls.append(f'<input type="radio" id="{ident}" name="ticket-example"{selected}>'
                        f'<label for="{ident}">{title}</label>')
        cells = "".join(f'<div><dt>{heading}</dt><dd>{s("可申请","Eligible") if answer else s("不通过","Blocked")}</dd></div>'
                        for heading, answer in zip(headings, rows[key], strict=True))
        results.append(f'<dl class="{ident}" aria-label="{title}">{cells}</dl>')
    return f"""<fieldset class="ticket-example"><legend>{s("换一张票，结果怎么变？","Which ticket are you returning?")}</legend>
      <p>{s("合成对照。同账户同场先买两张，退第一张时又买一张。假设逐张办理，其他条件都满足。除最后一项外，首次申请均成功。",
            "Synthetic example. One account buys two tickets for the same show and a third while the first refund is pending. Tickets can be returned separately. All other conditions hold. The first request succeeds except in the retry example.")}</p>
      {"".join(controls)}<div class="ticket-answers" aria-live="polite">{"".join(results)}</div>
      <p>{s("这里只问能否走普通免费通道。实付金额、到账和其他救济另核。", "Only the ordinary free channel is tested. Amounts, payment and other remedies need separate evidence.")}
      <a href="{REPO_URL}/blob/main/research/articles/ticket-refund/replay.py">{s("查看重放","See replay")} ↗</a></p></fieldset>"""
