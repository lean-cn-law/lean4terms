# 退订之后，客服凭什么答复

[English](#english) · [研究原稿](../research/articles/baidu-netdisk/report.md) · [Lean 模型](../research/articles/baidu-netdisk/Settlement.lean) · [跨仓验证讨论](https://github.com/lean-cn-law/lean4terms/issues/23)

这是一项客服 Agent 的离线试验。脚本扮演客服，拟回复“这笔扣款指令不再保留”。核对者先看回执，必要时查合成的逐笔委托记录，再决定能否支持这句话。整个过程不调用大模型或平台，不会办理退订、扣款或退款。

## 五分钟跑一遍

在仓库根目录用 Python 3.12 和 uv。首次安装锁定依赖可能联网。安装后这些命令均可离线运行，无需 Lean 或私有原文。

```sh
uv sync --frozen
uv run --frozen --offline python scripts/renewal_demo.py
uv run --frozen --offline python -m scripts.renewal_page
uv run --frozen --offline python scripts/renewal_demo.py --request examples/renewal.json
uv run --frozen --offline python scripts/renewal_demo.py --json | uv run --frozen --offline python scripts/renewal_demo.py --replay -
```

打开 `artifacts/runs/renewal-demo/zh-CN.html`。这个单文件包含 Python 算出的 24 组结果、示例输入、格式文件和证明节选。网页切换的是预先算好的记录，不调用网络或 Lean。正式研究站另在构建时逐项比对 Lean 输出。下面的操作可以在网页切换，也可以直接改 JSON。

1. [合成回执](../examples/renewal.json)显示第 12 小时退订，计划第 24 小时划扣。第 14 小时是页面更新时刻。只看这些记录，结果为 `needs_evidence`。
2. 复制示例为本地临时文件，将 `evidence` 的空数组替换为下方数组。用 `--request` 指向副本。取消前已委托，原答复被推翻。把 `true` 改为 `false`，原答复得到支持。两次只改这项事实。
3. 恢复 `true`，将 `policy.revision` 从 `original` 依次改为 `one_edit`、`both_edits`。假设两条均能独立保留指令，只有两处都收紧到取消前已执行完毕，才会改变这一例。两处均为研究拟文。
4. 把证据里的服务期改为 `demo-02`，或在 JSON 中再给一条相反记录。检查器应保留未决、转人工核对。不要填入真实账号、订单或日志。

```json
[
  {
    "source": "synthetic_cycle_log",
    "cycle_id": "demo-01",
    "cancelled": 12,
    "issued_before_cancel": true
  }
]
```

## 输入与输出

[JSON Schema](../schemas/renewal.schema.json) 区分请求和重放记录。[检查器](../scripts/renewal_demo.py)只处理 `renewal.v1` 的模拟答复。时间为同一起点的非负整数小时。必须能区分同时与严格早于，且已知此前没有遗漏记录。若做不到，请保留缺证。

| 字段 | 约定 |
| --- | --- |
| `policy` | 版次取[专题证据](../research/articles/baidu-netdisk/evidence.json)中 BR 的版本。只采用 `per_cycle` 逐笔解释。用 `standing_mandate` 模拟持续授权的另一读法，交人工审查 |
| `facts` | 一个服务期、到期、计划划扣、退订生效、显示更新。约定到期前整 24 小时划扣，退订生效不晚于划扣，同刻算按时 |
| `proposed_action` | `report_retention` 只拟答复该期是否保留指令。反转 `retained` 可检查相反答复 |
| `evidence` | 同一期、同一退订生效时刻的模拟记录。缺记录用空数组。只有核实取消前没有该期指令，才能填写 `false` |
| `steps` / `result` | 实际核对步骤、候选答复状态、模型答案和理由。仅 `supported` 支持原答复，`contradicted` 表示相反答案。缺证返回 `needs_evidence`，错配、冲突、超出适用范围等返回 `review`。后两者的 `retained` 为 `null` |
| `basis` / `sha256` | 已建模的版次、论点、证明、选段位置、研究与检查器指纹，以及整份记录除摘要自身外的摘要。核对范围受限时仍列出目标模型，不能把它当作已适用的结论 |

`--request FILE` 输入请求，`--json` 单独使用等同输入仓库示例。保存输出或从研究站体验页下载记录后，运行 `uv run --frozen --offline python scripts/renewal_demo.py --replay FILE`。两种输入都支持 `-` 从标准输入读取。重放从当前仓库独立重算，比较整个规范化记录。成功时输出相同记录，退出码为 0，含义是核对完成。格式错误或重放不一致时退出码为 3，诊断写入标准错误。参数用法错误为 2。

### 接入时如何拒绝过期答复

单独重放只能说明旧请求仍能得到旧结果。接收方还应传入自己持有的当前请求。下面的命令用原始回执作对照。若下载的是补证后的记录，就会以退出码 3 拒绝复用。即使改写后答案恰巧没变，旧记录也不能替代新记录。

```sh
uv run --frozen --offline python scripts/renewal_demo.py --replay renewal.json --against examples/renewal.json
```

业务程序只在检查成功、当前请求一致且 `result.status` 为 `supported` 时保留候选答复供复核。`contradicted` 应撤下答复，`needs_evidence` 应补查，`review` 应转人工。解析失败、程序异常和版本不符时均停用该答复。接入试验可分别记录需要补查的次数、被推翻的答复、误拦的正确答复和人工复核耗时。用有独立标签的样本评估，不能用页面的合成计数估算线上收益。

研究指纹沿用[论点追踪](../research/reports/README.md)中两个论点的合并输入。检查器指纹绑定检查代码和格式文件。摘要只核对一致性，不能认证日志来源。更换规则或补证应创建新请求，不能直接继承旧记录或复核意见。

## 证据和验收边界

中国大陆成年个人用户，百度网盘续费协议 2026 年 12 月 15 日观察版，签约版本未知。模型假设选择退订时立即生效，按计划时刻执行。条款解释、渠道行为、付款成功、服务归属、争议处理和发布决定分别核实。原文和解释的独立复核仍待完成。

下列命令需要项目工具链。先看计划，去掉 `--plan` 执行。专项会核对证据、Lean 证明、实际公理依赖和[逐行重放](../research/articles/baidu/replay.py)。CLI 重放本身只做本地计算。

```sh
python scripts/trace_reports.py --impact baidu-netdisk/instruction
python scripts/trace_reports.py --impact baidu-netdisk/survival
python scripts/clean_gate.py --research baidu-netdisk --plan
python scripts/clean_gate.py --research baidu-netdisk
```

`answerSound` 要求同一期指令记录真实且退订按时。`evidenceNeeded` 对每个模型内缺证的回执构造相反结果。二者不证明 JSON 数据真实、Python 实现普遍正确或平台执行无误。原稿中的强答错误数是有限等权枚举。网页只切换构建时生成的合成结果。

<a id="english"></a>

## Check a proposed reply

Use the [sample request](../examples/renewal.json) and the [JSON contract](../schemas/renewal.schema.json) in a checkout with Python 3.12. Run `uv sync --frozen` once, then `uv run --frozen --offline python scripts/renewal_demo.py --lang en`. No account, model API or Lean build is needed. The example covers a mainland Chinese adult and the Baidu Netdisk renewal terms observed on 15 December 2026. The subscription version and real payment outcome are unknown.

For the interactive version, run `uv run --frozen --offline python -m scripts.renewal_page` and open `artifacts/runs/renewal-demo/en.html`. The standalone page contains 24 precomputed Python results. The full site build separately checks the model against Lean.

Run `uv run --frozen --offline python scripts/renewal_demo.py --request examples/renewal.json`. The receipt alone gives `needs_evidence`. In a copy, replace the empty evidence array with the sample above. The proposed negative reply is now `contradicted`. Set `issued_before_cancel` to `false` to get `supported`. An unrelated cycle gives `review`. Use synthetic data only. Edits are hypothetical under a per-cycle reading, with both clauses independently sufficient and execution on schedule.

Save the record, then run `uv run --frozen --offline python scripts/renewal_demo.py --replay FILE` in the same checkout. Add `--against CURRENT_REQUEST.json` to reject an obsolete record after an edit or evidence withdrawal. Exit 0 means the check ran, even when the reply is unsupported. Only `supported` keeps the proposed reply for review. Exit 3 indicates invalid data or a replay mismatch. Digests do not authenticate sources. The scoped Lean command above separately audits the model. No result determines a charge, refund or legal right.
