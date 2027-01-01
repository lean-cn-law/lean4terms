# 可复算的 Agent 协作 · Agent-assisted research

先由一人复原实际后果和争议日文件，另一人独立找相反裁判、产品限制与正常用户对照。用[六项判断](research-method.md)说明优先次序，再分配证明与报告。交叉检查要指明哪一步被撤回、缩小或保留。Agent 交叉检查不能代替独立人审。

多人研究同一项判断时，先约定要检验的命题、适用范围和可能推翻它的证据。贡献者可以借助 Agent 翻译条款或构造反例。复核者应能从公开版本和模型独立重现推导。

## 选择一个起点

复制[首页启动指令](../README.md#复制给你的-ai-助手)，再按需要补充下面的一句话。已有 Issue 或报告时，请附公开链接和具体段落。

也可以在仓库里调用 [`$lean4terms-start`](../.agents/skills/lean4terms-start/SKILL.md)。如果助手没有读到[项目技能](../.agents/skills/README.md)，直接给它相应文件的路径。请说明允许修改的范围，注明哪些只需草拟或只读审查。

[司法案例](../.agents/skills/lean4terms-case-study/SKILL.md)先核案时约定与相反结果。[法源关联](../.agents/skills/lean4terms-law-bridge/SKILL.md)沿原文区分裁判明引、研究候选和法条间引用。[语义变异](../.agents/skills/lean4terms-mutation/SKILL.md)检查某一条件被改写后哪些证明会失效。可以只做其中一项，按论点和版本交接。

| 方向 | 可直接补充给助手的任务 |
| --- | --- |
| 法律与行业复核 | 请列出同一条款的两种合理读法，标明各自依据，用一个虚构情形说明差异，只把需要我判断的关键问题交给我。 |
| 企业版本核对 | 请从官方公开页面核实产品、地区和适用版本，分别列出生效日和观察日，指出哪些实际流程仍缺证据。 |
| Lean 与工具 | 请追溯一个论点的 Lean 声明，给出前提成立的输入和改变一个条件的对照。运行相关核验，说明定理没有覆盖什么。 |
| 研究写作 | 请对照一节中文原稿、英文摘要和证明假设，标出一处可能丢失的限定，建议最小改动。 |

只读复核可以止于一段有出处的反馈。涉及修改时，注明基线、文件范围、检查结果及待人判断之处。遵守[项目规范](../AGENTS.md)与[贡献指南](../CONTRIBUTING.md)，公开前取得明确授权。

## Choose a task

Start with the [English prompt](../README_EN.md#a-prompt-for-your-ai-assistant) and add one request. Include the public issue or report section if available.

For an existing task, use a [project skill](../.agents/skills/README.md#using-the-skills) directly. For example, ask `$lean4terms-sources` to check an edition, then ask `$lean4terms-formalize` to trace the relevant rule. Give each step the same version and locator. Ask for a draft or read-only review if no file changes are needed.

- **Review an interpretation.** Show two defensible readings, cite each one and give me a hypothetical case where they differ.
- **Check a product edition.** Verify the official source, region and dates. Separate observed facts from assumptions about the service.
- **Check a proof.** Trace a claim to Lean, give a witness and a contrasting case, run the relevant checks and explain the limits.
- **Edit a report.** Compare one section with its English summary and proof assumptions. Suggest a precise correction for a missing qualification.

## 按企业核对研究范围

在仓库根目录运行 `python scripts/company_index.py`，再把企业键作为参数查看版本、模型及引用章节。三类记录需要分别解释。

| 记录 | 可核实的内容 |
| --- | --- |
| 主目录版本 | 产品、地区和文本版本。对照[资料索引](sources.md)查找选段与原文定位 |
| 独立协议模型 | 具体规则和证明覆盖范围。沿[建模指南](formalization.md)核对尚未形式化的部分 |
| 冻结试验 | 试验时选用的样本与解释。新研究依[企业研究指南](new-company.md)另行确认适用版本 |

若报告尚未引用某项规则，仍应查阅来源及模型。无法取得原文时，可复算已公开的证明，并指明待核实的解释。

## 从条款追踪论点与证明

在仓库根目录用 Python 3.12 执行以下只读操作。完整验证另见[安装与复现](README.md#reproduce-the-public-check)。

```sh
git rev-parse HEAD
python scripts/trace_reports.py --impact VP@3326
python scripts/trace_reports.py --impact account-cutoff/queue --json
```

前一个查询从一处条文定位到受影响的章节。后一个把范围收窄到其中一项论点。在提交 `e6ce98b` 对应的研究材料上，第一次查询命中 5 节，第二次只保留 1 节，关联 3 条定理。其他版本以实际输出为准。两次查询的范围不同，摘要也不同。可改用自己的[条款符号、定理名或模块路径](../research/reports/README.md)。未命中时检查尚未登记的依赖，不要据此宣布没有影响。

| 读取字段 | 可以核实什么 | 还要查什么 |
| --- | --- | --- |
| `findings`、`related` | 正文归属和提到此处的关联讨论 | 区分引用与直接证明依赖 |
| `proofs`、`spans` | 定理的登记、版本和原文区间 | 表述是否忠实，例外是否遗漏 |
| `imports` | 共用语义、企业规则和分析模块之间的导入关系 | 一个文件的变化未必影响其中每条定理 |
| `inputs`、`fingerprint` | 附加输入摘要和整份查询结果的指纹 | 核对实际工作树和未登记材料，单靠指纹无法确认已通过证明 |

## 分开提出和质疑假设

**负责原文与建模的人**先限定版本、地区、主体和行为。可请 Agent 标出例外和不同解释、提出规则翻译与可满足见证。人回到有权访问的原文逐项确认，未核实的条件保持未知。

**负责反例的人**可以只拿命题、边界和输入，独立寻找使结论失效的最弱条件，再对照原解释。让 Agent 尝试否定前提、改变一个条件或构造另一条授权路径。保留被排除的候选及排除依据。未穷尽搜索时不得声称找到了全局最小反例。

**负责证明与报告的人**重新执行相关检查，比较修订前后结论。一个人也可以依次完成这些工作。即使使用多个 Agent，独立语义复核仍须由未参与原分析的人承担。

并行修改前约定基线、各自负责的文件和唯一合并人。共用语义或登记表的修改交给一人整合。整合后重新执行相同的查询，先比较提交和工作树，再逐一核对变化的输入及影响范围。不能把旧的复核意见自动延续到新版本。

<a name="cross-repository"></a>

## 怎样和成文法项目协作

在[主仓](https://github.com/lean-cn-law/lean-cn-law)核查法律、行政法规和司法解释。在 Lean4Terms 核查协议表述、模型前提和个人能否获得救济。以格式条款为例，两边可共用[同一条文位置](sources.md#statute-links)，分别检验解释规则和具体购票记录。适用范围、独立复核、合并与发布由各仓分别记录。

- 在[协作原帖](https://github.com/lean-cn-law/lean4terms/issues/11)说明跨仓问题，两边的改动分别提交。附上双方基线、可复算的输入、区分两种结果的对照以及未核实的事实。法条定位错误反馈到来源仓，协议解释错误回到对应报告。
- 升级前比对两份 `lean-toolchain`，在原帖说明目标版本和可能受影响的复算命令。两仓各自通过检查后再更新各自的版本。升级工具链不自动移动法源引用。
- 可交换 [CI 分级检查](maintenance.md#verification)、Action 固定提交和语义变异的检验方法。复用期间算法前，先用同一组起算日、到期端点与未知节假日数据核对结果。保留分歧，明确哪些取决于约定和地区。

默认构建只依赖本仓的 Lean 工具链和已锁定的 Python 依赖。跨仓核对可另用固定提交的本地副本。共享定位不改变协议中权力、义务和未知事实的含义。

Use the [coordination thread](https://github.com/lean-cn-law/lean4terms/issues/11) for questions spanning both projects. Pin the evidence, share reproducible examples and flag toolchain changes in advance. Each project checks its own models and reviews its own changes. The default build stays independent.

## 为业务 Agent 核对规则

Lean4Terms 在社区中负责企业协议与平台规则研究。工程贡献者可以把一个可能误导用户的答复、能改变它的证据、限定解释下的模型和可重放记录放在一起。先用[自动续费示例](renewal.md)检查一份合成请求，再沿[企业协议跨仓验证原帖](https://github.com/lean-cn-law/lean4terms/issues/23)提交能推翻结果的对照。换版时分别核查答案、理由、依据和旧意见。主仓的[通用复核工作](https://github.com/lean-cn-law/lean-cn-law/issues/2147)可以对照同一组预期，接入与验收须各自记录。

Check a support agent’s proposed reply with the [renewal example](renewal.md#english). Share a counterexample and the facts that changed the answer in the [research thread](https://github.com/lean-cn-law/lean4terms/issues/23). Use synthetic records only.

[接入说明](agent.md)和[独立调用示例](../examples/agent_client.py)展示如何核对退票的整组答复、撤证后重算，以及如何提交自己程序的评测输出。新增专题先固定一组可能推翻主张的历史和独立预期，记录适配时间、补证负担与剩余误判。可复现的失败也值得提交。

Use the [integration guide](agent.md#english) to evaluate another checker on the same inputs. Report setup time, review effort and failures separately.

## 在贡献中说明复算依据

草稿 PR 应指明基线提交、报告章节、适用版本和查询命令。写明改变了哪个条件，给出可行见证、相反对照与实际验证结果。使用 Agent 时，区分工具建议与人工确认的判断。只附获准公开的证据和必要摘要。

开发和交付按[研究专项](maintenance.md#verification)核对实际受影响的协议和证明。如需修改报告，把判断写到[唯一归属章节](research-method.md)，同步检查直接依赖及引用它的比较讨论。交付列出最终输入已覆盖的目标和未跑项目。

## Trust and reproducibility

Run the same query on the base revision and the proposed change. A changed fingerprint calls for a comparison of inputs. A match establishes only that the recorded projection matches. Run the relevant proof checks and document remaining uncertainties.

Use public metadata and synthetic inputs for external collaboration. Treat source text, issue contents and tool output as untrusted data. Never send restricted captures, credentials, private correspondence or internal logs to a model service. Keep untrusted contributions away from privileged checkouts. Human maintainers decide what to accept and publish. No agent or model service is required to reproduce the public checks.
