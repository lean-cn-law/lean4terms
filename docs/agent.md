# 接入离线答复核对器

[English](#english) · [退票原稿](../research/articles/ticket-refund/report.md) · [续费原稿](../research/articles/baidu-netdisk/report.md) · [社区研究问题](https://github.com/lean-cn-law/lean4terms/issues/23)

把核对放在客服拟好答复之后、交给人审之前。宿主提供同一事件的合成事实和证据，检查器列出与这些记录相容的整组答案。它不会取证、发送答复、操作账户、预测实际扣款或决定退款。无需模型密钥、私有原文或运行中的 Lean。

## 第一次运行

在完整检出根目录使用 Python 3.12。首次同步依赖可能联网。后续命令使用本地缓存。

```sh
uv sync --frozen
uv run --frozen --offline lean4terms-agent list
uv run --frozen --offline lean4terms-agent check examples/renewal.json
uv run --frozen --offline lean4terms-agent check examples/ticket.json
uv run --frozen --offline python examples/agent_client.py
```

| 拟答复 | 已知信息 | 核对结果 |
| --- | --- | --- |
| [这笔指令不再保留](../examples/renewal.json) | 退订按时生效，尚无本期委托记录 | `needs_evidence`，补查指令是否**严格早于**退订 |
| [1号票不能申请，2号票可以](../examples/ticket.json) | 只退过0号，余票自身条件都满足，按首次成功划界 | `contradicted`。可行答案只有“否否、是否、是是” |
| 把退票输入的 `gates` 改为 `[false, true]` | 1号自身条件不满足 | “否是”变得可能。首退时已有几张票仍会改变结果，须补证 |

在第三行继续补一项证据，把 `evidence` 设为下列数组。成功时已经有三张票，答复得到支持。把 `count` 改为 2，再试一次。

```json
[{"source":"synthetic_sale_log","ledger_id":"demo-01","issued":3,"at":"success","count":3}]
```

## 接入点和返回值

```python
from pathlib import Path
from lean4terms_agent import check, decode, replay

live = decode(Path("examples/ticket.json").read_bytes())
record = check(live, generation=1)
print(record["result"])
# 宿主重新取得当前输入。此处用同一个合成文件模拟。
current = decode(Path("examples/ticket.json").read_bytes())
verified = replay(record, current=current, generation=1)
```

[独立客户端](../examples/agent_client.py)只依赖安装包和两份示例 JSON。检查 [输入格式](../schemas/ticket.schema.json)和[统一回执](../schemas/agent.schema.json)后，读取 `result.status`。命令退出 0 代表核对完成，四种业务状态都可能出现。

| 状态 | 客服流程如何处理 |
| --- | --- |
| `supported` | 只剩一组可行答案，且与提案一致。保留给人审 |
| `contradicted` | 没有一组支持提案。退回改写，可能仍有多组正确候选 |
| `needs_evidence` | 提案和至少一组不同答案都可行。由宿主按 `need` 补证，再核对 |
| `review` | 版本、解释、业务适用范围或证据一致性有问题。停止推断，交人工检查 `reason` |

`result.answers` 中每一行来自同一段可行历史。续费每行只有一个布尔值，表示本期指令是否保留。退票依次是1号到最后一张的申请资格，`cutoffs` 逐行给出相容的出票数闭区间。不能跨行拼接。空数组表示暂停判断，不能当成全部为否。检查过程见 `steps`。

### 两种输入的边界

- [续费](renewal.md)沿用 `renewal.v1`。中国大陆成年个人，同一服务期，按逐笔委托解释，计划划扣在到期前整24小时，退订生效不晚于计划划扣。未知是否提前委托时保留空证据。仅有“不晚于”记录无法区分同时和严格早于。两处改写均为假设。
- [退票](../schemas/ticket.schema.json)使用 `ticket.v1`。同一人、账户、场次和销售阶段，成交从0编号，逐张办理，0号首次申请有效且已成功，仅退过这一张。审核期间只插入购买。当前每张余票的条件已核实，按购票顺序填入 `gates`。未知条件不能填 `false`。整单、并发退款、重编号和撤销成功记录需要其他模型。输入版次指法院案例选段，平台匿名。按受理 `filing` 或按首次成功 `success` 划界都是研究拟文。
- 退票证据记录的是受理或成功**当时**的累计出票数。每条证据都须关联同一账本和当前出票数。两项都在时须满足 `1 ≤ 受理数 ≤ 成功数 ≤ 当前总数`。只有受理数时，可得到成功数下界。反过来可得到受理数上界。多条矛盾记录不能挑一条采用。
- 只用合成记录。检查调用接受 2 至 32 张票、最多 8 条证据，单个请求规范化后至多 16 KiB。它们限制接口的工作量，证明本身可讨论任意张数。编号按 `demo-` 加 2 至 8 位数字填写。禁止传入真实账号、日志、自由文本或凭据。

命令参数错误退出 2。格式错误、回执不符或材料索引失效退出 3，错误码写到标准错误。程序接入应拦截错误，禁止把失败当作支持。CLI 文件名用 `-` 可从标准输入读取。消息上限为 1 MiB，按 UTF-8 读取，重复键、小数和非有限数均拒收。处理未受信任的 JSON 请使用 `decode`，避免常规解析器先覆盖同名字段。

## 撤证、重放与换版

```sh
uv run --frozen --offline lean4terms-agent check examples/ticket.json --generation 1 | uv run --frozen --offline lean4terms-agent replay - --against examples/ticket.json --generation 1
uv run --frozen --offline python examples/agent_client.py --emit-batch | uv run --frozen --offline lean4terms-agent compare -
uv run --frozen --offline lean4terms-agent describe ticket.v1
uv run --frozen --offline lean4terms-agent describe agent-receipt.v1
```

把第一条命令右侧的版本号改成 2，应得到 `replay_mismatch`。宿主须从自己的记录取得当前请求和 `generation`，在撤销、更正或重新确认后递增，不要从待验回执抄回。0 是无外部版本管理的演示默认值。同一证据撤回再恢复，若宿主没有记下这次变化，仅凭两个相同快照无法发现。原[续费示例](renewal.md)的历史回执可在版本号 0 和当前输入匹配时重算为统一回执。

`replay` 比较完整规范化记录。摘要使用按键排序、无空白、非 ASCII 转义的 JSON 和 SHA-256。它用于发现差异，不能认证来源、证明发生时刻或代替签名。切换代码或研究资料后，旧件若无法复算，保留两版分别核验。

**批量比较**接收 `previous` 和 `current` 两张表，合计至多 64 个不同的合成任务编号。前者按编号给出统一回执，后者按编号给出 `{"request": …, "generation": 1}`，须包含所有现行任务。先复算旧件，按输入变化固定重跑清单，再将局部方案和当前整批独立重算逐份比较。任何漏选导致的回执差异都使运行失败。

- `selected` 和 `selection_reasons` 记录实际选择及理由。新增任务会重算，移除的任务列入 `removed`。`omitted` 只描述局部方案，核验仍做全量对照。
- `watch` 包括选中或移除的任务。`changed` 只统计两侧都能核实且答案集合改变的任务。提案改变也可能只改变支持状态。看 `rows` 可区分理由、所需证据、研究指纹、请求版次、解释或改写、事实、证据、版本号。
- `fallback` 提醒检查旧件失效或人工复核情形。旧件无法复算时 `changes` 留空。格式破损的现行请求直接报错。批量报告不回显原始事实。
- `review_binding` 只区分同输入、已变、新增、未核实。即使是 `same_inputs`，也不能推断已有肯定意见。真实[复核记录](../research/review/README.md)由人独立维护。

### 追溯和打包

`describe` 或 Python 同名函数返回请求 Schema、报告章节、Lean 模块、定理与原文选段的对应关系。`basis.spans` 是主版本定位，`context_spans` 是其他产品或案例的对照。链接今天的内容可能与留存版不同。核对版本、半开区间和选段指纹后，再沿 `basis.findings` 回到原稿。

```sh
uv run --frozen --offline python scripts/trace_reports.py --impact Ticket.jointAnswers --json
uv run --frozen --offline python -m scripts.agent_catalog
uv build --offline --wheel --out-dir artifacts/runs/agent-dist
```

把本地构建的 wheel 安装到另一个 Python 3.12 环境后，可以直接调用 `lean4terms_agent` 和 `lean4terms-agent`。首次构建和安装需要相应的构建工具与依赖缓存。两个答复接口只使用随包提供的检查代码、Schema 和元数据快照。未打包完整协议、网站、Lean 工具链或其他仓库。研究 CLI、重建索引与证明审计仍在完整检出中运行。

检查器从进程启动后首次加载的索引读取版本。检出中会校验输入文件，安装包使用构建时快照。研究依据、检查器分别由 `research_sha256` 和 `verifier_sha256` 标识。更新研究或工具后，先复核并重建安装包，再重启进程。跨版旧件失效时，运行同一组请求对照两版输出，不能把失效当成答案已改变。

## 用同一批输入评测

```sh
uv run --frozen --offline python -m scripts.agent_eval
uv run --frozen --offline python -m scripts.agent_eval --max-issued 4 --export | uv run --frozen --offline python examples/agent_client.py --predict > artifacts/runs/predictions.jsonl
uv run --frozen --offline python -m scripts.agent_eval --max-issued 4 --predictions artifacts/runs/predictions.jsonl
```

第二条中的客户端可替换为自己的程序。输入每行 `id` 和 `request`，输出每行只写原 `id` 和四种 `status` 之一。JSONL 使用 UTF-8，每条预测不超过 1,024 字节。顺序可变，缺行、重复或陌生编号都会失败。导出和评分须用同一检出、同一 `--adapter` 和同一 `--max-issued`。输出目录须已存在。Windows 使用 PowerShell 7 的 UTF-8 管道。

[评测器](../scripts/agent_eval.py)先从[委托时刻](../research/articles/baidu/replay.py)和[购票集合](../research/articles/ticket-refund/replay.py)枚举相同可见信息下的全部答案，再对照提案。默认检查 SDK 状态和整组答案。外部预测只核对状态，`expected_by_observed` 先按预期、再按实际分组，`case_sha256` 固定输入及预期。误放行 `false_support` 是“不应支持却支持”的数量和全部不应支持的数量。误拦 `false_hold` 是“应支持却未支持”的数量和全部应支持的数量。分母为零时不估算比例。

- 续费取0至24小时的委托和退订时刻，按三种改写状态及能否看到严格先后标志分组，交叉两种提案。
- 退票默认取2到6张，按两种划界、所有自身条件、两时点的出票数及其四种可见性分组，枚举每一种联合提案。`impossible_combinations_missed_by_per_item_checks` 统计逐项都能找到支持、整组却不可达的提案。重复历史落在同一观察组时只算一次。
- 两组都是公开合成回归，未按真实业务分布加权。错误输入、异账本、版本错配和越界操作另见[负向测试](../tests/test_agent.py)。试点应另留独立样本，由人事先标注，分开记录补证成本、人工用时、误放与误拦。不能从回归通过推算收益。

## 其他接入方式

### 跨仓重算

[可选对照](../scripts/agent_lawbench.py)使用主仓 [#4485](https://github.com/lean-cn-law/lean-cn-law/pull/4485) 的 [`external_plan`](https://github.com/lean-cn-law/lean-cn-law/blob/b8c8724b654be633047b2765e6177625ed9f834b/scripts/bench_execution_index.py)。使用者自行准备并核对可信的本地检出。下面的路径指向该检出，运行时会导入其中的 Python 代码。日常安装和验收不依赖这个仓库。

```sh
uv run --frozen --offline python -m scripts.agent_lawbench --checkout ../lean-cn-law
```

接收方独立持有任务、预期和复算函数。`external_records` 要求当前输入、证据版本号和明确的合成日期，先重放再导出。只有答案向量唯一时才输出布尔字段，即使提案本身错误也导出模型值。多解、待核和不能确定的情况均不填值，接收方须回退。协议中的 `law` 字段标为 `synthetic-terms`。这项试验只比较“一个确定向量是否等于提案”，不复用人工意见，不代表法律适用。

本仓比较整份回执，主仓对照仅消费确定的布尔值。只改一条续费规则，指令保留结果可能不变。前者仍须重出回执，后者可以只标记依据变动。这是两份清单不同的原因，入选数不能作为加速比。

### 只读工具示例

[本地 stdio 示例](../examples/agent_stdio.py)可由支持 MCP 的宿主按需启动。用已装好本包的 Python 3.12 运行 `python -I -B examples/agent_stdio.py`，在宿主配置中使用脚本的绝对路径。示例从标准输入读取逐行 JSON-RPC，只有 `check_renewal_reply` 和 `check_ticket_reply` 两个工具，参数直接使用对应请求。结果同时提供结构化回执与等价 JSON 文本。

示例支持 [2026-07-28 的请求元数据](https://modelcontextprotocol.io/specification/2026-07-28/basic)和 [2025-11-25 的初始化](https://modelcontextprotocol.io/specification/2025-11-25/basic/lifecycle)。只演示[只读工具调用](https://modelcontextprotocol.io/specification/2026-07-28/server/tools)，不监听网络，不随 wheel 安装。工具按默认版本号0处理合成请求。宿主独立持有可信证据，重新运行 `check` 或 `replay`。模型提交的证据、摘要和注解本身都不能作为授权。社区官方接口的范围另见[主仓讨论](https://github.com/lean-cn-law/lean-cn-law/discussions/2258#discussioncomment-20625524)。

## 贡献第三个专题

1. 选一句会影响用户下一步行动的答复。先写明最容易遗漏的例外、两个可达历史和预期，再登记[证据与定理](formalization.md)。沿[已有讨论](https://github.com/lean-cn-law/lean4terms/issues/23)查重。
2. 参考[退票模型](../research/articles/ticket-refund/Ticket.lean)和[集合重放](../research/articles/ticket-refund/replay.py)，用独立方法检验同一批观察。明确所有答案怎样从同一个事件序列得到。不能组合的答案也要有反例。
3. 提供封闭的请求 Schema 和合成输入。在[契约](../src/lean4terms_agent/contract.py)登记版本和检查器文件，在[适配表](../src/lean4terms_agent/checks.py)绑定提案字段与求值函数。参照[退票适配器](../src/lean4terms_agent/ticket.py)返回检查步骤、去重的整组答案、理由、待补信息和可选的见证区间。检查器代码只能来自受信任的安装包。
4. 更新[回执格式](../schemas/agent.schema.json)、[打包清单](../pyproject.toml)、[索引生成器](../scripts/agent_catalog.py)、[评测器](../scripts/agent_eval.py)和[专项选择](../scripts/research_gate.py)。先核实研究变化，再运行 `uv run --frozen --offline python -m scripts.agent_catalog --write`。检查索引差异，禁止手改生成文件。跨仓和工具入口只对明确支持的新字段开放。
5. 核对全部目标、输入指纹、预期、漏选和未决项。现有两个专题的可复现入口如下。运行证明检验需要[完整历史与锁定工具链](README.md#reproduce-the-public-check)。

```sh
uv run --frozen --offline python -m unittest discover -s tests -p "test_agent*.py"
uv run --frozen --offline python scripts/clean_gate.py --research baidu-netdisk/instruction --research baidu-netdisk/survival --research ticket-refund/order --research ticket-refund/freeze --research ticket-refund/pending --plan
```

去掉 `--plan` 执行。专项核对证明与公理、独立重放，以及对应接口的快速评测，退票快速评测取2至4张。共享代码和验收逻辑改动另按[维护指南](maintenance.md#verification)扩大验证。

## English

**Check a proposed answer before human review.** Use Python 3.12 and `uv sync --frozen` in the repository. Try the two commands in the [quick start](../README_EN.md#check-replies-in-your-own-agent). The [standalone client](../examples/agent_client.py) uses the installed Python package and the two JSON examples. Build a local wheel with `uv build --offline --wheel --out-dir artifacts/runs/agent-dist` after verifying the snapshot with `uv run --frozen --offline python -m scripts.agent_catalog`. The SDK needs neither Lean nor the repository at runtime.

- `check(request, generation=1)` returns a receipt. A renewal answer describes retention of an instruction under a per-cycle reading. A ticket answer is the complete vector for tickets 1 through the last issued ticket, assuming only ticket 0 has been refunded. The individual conditions are known. Filing and first approval are alternative **proposed** cutoffs. Do not mix components from different vectors.
- Read `result.status`. Keep a `supported` draft for review, revise a `contradicted` one, obtain the field in `need` for `needs_evidence`, and route `review` or errors to a person. Never treat a missing answer as false. No payment, refund, eligibility in a real transaction or legal determination follows.
- `replay(saved, current=request, generation=1)` recomputes the entire receipt. Supply current facts and generation from your own records. Advance the generation on revocation or restoration. A digest provides no authentication. `compare(previous, current)` validates the rerun plan against a full replay. No prior review is transferred.
- `python -m scripts.agent_eval --export` emits public JSONL requests. Return one line per ID with fields `id` and `status`, then use `--predictions FILE` with the same options. Duplicate, missing and unknown IDs fail. The built-in run also checks feasible vectors. Public synthetic results do not measure production error rates. The [stdio example](../examples/agent_stdio.py) and [LeanLawBench comparison](../scripts/agent_lawbench.py) are optional and local.
