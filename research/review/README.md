# 独立复核一项报告判断

以[飞书交接](../inventory/feishu-exit.md)为例。组织已经给了处置指示，成员仍有授权身份。服务协议第 2.4 条本身能不能支持资料转移？如果另有企业授权，先说清它授予哪一方、涉及哪类资料，再看它能否改变本条判断。

## 不写代码也能参与

从[现有报告](../reports/README.md)中选一句可以被推翻的判断。核读该版官方文本和相关例外。找一个能支持结论的情形，再只改一个关键事实，说明判断会怎样变化。欢迎指出缺少证据、相反解释或误报。

[查找原帖](https://github.com/lean-cn-law/lean4terms/issues)并回复已有讨论。没有对应问题时可用[复核表单](https://github.com/lean-cn-law/lean4terms/issues/new?template=review.yml)。可用下面的格式。只写公开定位与必要短引，不要张贴账号资料、订单、完整协议或内部记录。

> 我核对的是〔报告、论点标识、提交或材料指纹〕。依据为〔官方链接、版本、条号〕。我赞成或质疑〔具体判断〕，因为〔依据〕。另一种解释是〔解释和依据〕。若只改变〔事实〕，原结论将〔变化〕。仍须核实〔例外、时间或执行记录〕。
>
> 复核日期为〔日期〕。我是否参与原分析、与相关方的关系、使用的工具及允许公开转述的范围分别为〔说明〕。

提交意见不等于同意另行署名。人审者需未参与原分析。维护者还须核实利益关系、依据、工具使用和同意范围。自动检查、作者自查、模型生成的意见和关闭 Issue 均不能取得独立复核资格。

## 在本地准备材料

在仓库根目录使用项目环境。无需获取私有缓存。以下首条命令生成五产品试点，第二条对一个论点运行研究专项，第三条为全部现行报告的各个论点分别生成材料。

```sh
python research/review/check.py
python research/review/check.py --finding feishu-exit/handover --verify
python research/review/check.py --all
```

指定多个论点时重复 `--finding`。用 `python scripts/trace_reports.py --impact feishu-exit` 查标识。需要预览验收范围时运行 `python scripts/clean_gate.py --research feishu-exit/handover --plan`。不加 `--verify` 只整理证据，技术状态为本次未运行。

打开命令打印目录内的 `index.md`。每项有一份 Markdown 和同名 JSON。先看报告原节中的论证和反证，再按来源、条号、字符区间、条款定义、定理和法源定位逐项复核。原节里的短引保留在原有语境中。检索不到某种依据时保留未知。司法材料只限公开节录，报告引用的对照材料单列。

| 首批复核问题 | 入口示例 | 只改变哪件事 |
| --- | --- | --- |
| 飞书的移出、离职和资料交接 | `feishu-exit/handover` | 企业指示不变，授权身份是否失效 |
| 淘宝闪购的终止、解绑和共享 | `alibaba/unlink` | 账号注销不变，此前是否确有绑定 |
| 夸克的注销与撤回 | `quark-closure/interval` | 锁定期已过，申请是否另有暂停事由 |
| 大麦的票款去向 | `damai-show/gift` | 转赠已完成，是否由主办方主动取消 |
| 千问的中断请求 | `qianwen-order/stop` | 第三方已收到请求，发出记录是否可核实 |

默认选择来自[变异登记](../mutations/targets.json)。正例、反例和未决样例均为合成输入。核验后可读[各类变异](../mutations/README.md#试验范围)、原命题复测与有限表候选。其他论点不借用试点结果。真实履行和当时的技术配置另查。

`--verify` 运行与研究专项相同的计划和核验函数。一次选择多个论点时做联合检查，任何环节失败都不得把该轮当作通过。只读取这一轮子进程输出摘要所绑定的变异结果。执行命令、范围、输入、输出摘要与退出码在 `execution.json`。先核对 `status` 为 `generated`，再读 `technical`。技术验证不涵盖完整原始响应、独立语义判断、法律评估或公开批准。工作区有改动时不标核验提交，文中仓库链接回到 main，应按本地材料与指纹复核。生成目录只供本地使用。

## 四种状态怎样产生

| 维度 | 起点 | 变化依据 |
| --- | --- | --- |
| 技术验证 | 本次未运行 | 当前联合专项通过或失败。登记表无权改写 |
| 语义复核 | 待独立复核 | 独立意见可维持、建议修订、保留分歧或要求补证 |
| 法律评估 | 未评估 | 由经核实的专业人员完成评估、保留争议或要求补证。评估完成不表示合法或违法 |
| 公开发布 | 研究草稿 | 由维护者记录明确批准、实际发布或撤回。展示研究稿和部署成功都不会自动提升状态 |

后面三项互相独立。维护者发布重大企业判断前仍按[维护指南](../../docs/maintenance.md#独立复核与维护者操作)核实独立复核、必要的法律评估和人工授权。自动程序没有批准或发布操作。

## 维护者如何记录意见

仅在人工核实后，通过可审查的 PR 向 [events.json](events.json) 末尾追加公开记录。新报告用实际论点标识。早期读本的 Q 编号继续使用[旧记录](../publications/reviews.json)，互不折算。不要登记私下意见、内部身份信息或代拟署名。

1. 在复核人实际查过的提交上生成材料，核对具体条款、正反例和复验范围。把提交填入 `base`，从该论点 JSON 取 `finding`、`inputs`、`versions`。版本须去重排序。`date` 按实际日期记录为 `YYYY-MM-DD`。
2. `permalink` 为本仓原帖的具体公开评论链接。每个论点不重复使用同一评论。按论点与维度分别串联，`previous` 为同一维度上一条的链接，首条填 `null`。不要覆盖、重排或删除历史意见。核实事件的公开理由 `reason`、利益关系 `interests` 和工具使用 `tools`。语义和法律记录还写 `evidence` 与 `alternative`，说明所据例子、对立证据与判断影响。
3. 选择下表的一项 `axis` 和 `decision`。逐项核实后才能把 `attestations` 中的 `human`、`public_consent`、`source_checked`、`interests_checked` 及对应角色条件登记为 `true`。无法确认时保留线索，不填确认。链接和布尔值只能检查记录结构。
4. 修改后对该论点重跑材料和专项，核对指纹及状态。指纹涵盖原节、证据、释读、法源关联、证明与依赖、试点条件和变异实现，不含意见历史和运行时间。任一受审版本或输入不符时显示需重新核对。不得把新指纹补到旧意见上。新记录应说明如何处理前一次异议。

| `axis` | `decision` | 角色核实 |
| --- | --- | --- |
| `semantic` | `retain`、`revise`、`dispute`、`investigate` | `not_author`，确认未参与原分析且利益关系不妨碍独立判断 |
| `legal` | `assessed`、`dispute`、`investigate` | `qualified`，核实对应专业资格与实际评估范围 |
| `publication` | `approved`、`published`、`withdrawn` | `maintainer`，核实权限和决定。实际发布需前一条对相同材料明确批准 |

[质量统计](../mutations/QUALITY.md)只把当前材料上的独立维持或修订意见计作已完成复核。两者分别呈现，建议修订仍须处理。后续分歧、调查或材料变化均会取消完成计数。

## For reviewers

Reply on the existing thread with the exact finding, public edition, clause and one fact that could change the result. Explain the strongest alternative, any interests, your role, tool use and consent to a public summary. No Lean setup is required. The commands above produce local reading packets. Only `--verify` runs the technical checks. A successful replay cannot confer human review, legal assessment or permission to publish.
