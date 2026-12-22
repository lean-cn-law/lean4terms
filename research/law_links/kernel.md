# 从报告论点核对法条引用

退票案里，法院明引了民法典第 498 条。研究者若另查格式条款效力，会从第 497 条读到第 506 条。**这条引用属于法条之间的关系。** 它不能把第 506 条变成法院在该案中采用的依据。

从仓库根目录用项目环境运行以下命令。第一条按论点查，第二条查其中一项与其直接证据和证明，第三条展示飞书的索引缺口。

```sh
python research/law_links/kernel.py --finding ticket-refund/order
python research/law_links/kernel.py --link ticket-fairness --json
python research/law_links/kernel.py --link feishu-instruction --json
```

## 如何读结果

先用[法源登记](README.md)区分判例、协议和研究候选。输出中的 `upstream` 回到原登记提交，`kernel` 回到本次复验的提交。查询按[主仓第 3569 号改动](https://github.com/lean-cn-law/lean-cn-law/pull/3569)合入后的[固定版本](https://github.com/lean-cn-law/lean-cn-law/tree/81b2a30e9f93dac876d1855bbda7ab7e44b75e4f)读取。

- `incoming` 列出谁引用所查地址，`outgoing` 列出该地址引向哪里。查整条含其各款，查一款只匹配该款。整条用空路径，第一款用 `[1]`。指向整条的索引记录不能算作指向其中第一款。
- `indexed` 且列表为空，表示这次索引没有返回对应关系。`no_corpus` 或 `no_article` 配合 `null` 表示没有相应查询范围。保留未解析目标、历史标记和重复记录。不能据缺项认定没有其他法律依据。
- 五部法规的 26 条关联落在 22 个条文上。17 条关联有可核对的正文快照。另 9 条的电子商务法、个人信息保护法有全国库结构，可查官方版本和条款路径，缺少同版主仓语料摘要与引用索引。不会拿本仓网页摘要替代主仓语料摘要。

| 要核对的判断 | 在本次版本中能观察到什么 |
| --- | --- |
| 第 497 条涉及哪些依据 | [第 497 条第一项](https://github.com/lean-cn-law/lean-cn-law/blob/81b2a30e9f93dac876d1855bbda7ab7e44b75e4f/corpus/civil_code_contracts.md#L155-L161)指向第 506 条，也提到第一编第六章第三节。数字条号查询只返回第 506 条，仍需核读[法典](https://www.spp.gov.cn/spp/fl/202006/t20200602_463888.shtml) |
| 第 496 条第一款与第二款可否合并统计 | 该版合同编通则司法解释第 9 条第一款与第 10 条前两款分别指向不同的款。把两款合并会丢失具体依据 |
| 消费者权益保护法实施条例跨法引用 | 第 17 条指向消费者权益保护法第 26 条。后者第三款指向第二款，单查第二款时不能把第三款的引用算入其向外引用 |
| 预付退还是否由第 22 条第一款引到第 21 条 | [实施条例](https://app.www.gov.cn/govdata/gov/202403/19/513111/article.html)的这条引用出现在第三款。第一款的查询无此结果 |

## 实际复验

普通命令显示 `offline_snapshot`，只校验[本仓登记](registry.json)与[可公开的定位数据](kernel.json)。要复验主仓，准备包含相应 Git 对象的本地仓库。无需切换分支。下列第一条还会核对原登记提交，第二条使用试验提交运行额外检查。

```sh
python research/law_links/check.py --upstream ../lean-cn-law --compare 81b2a30e9f93dac876d1855bbda7ab7e44b75e4f
python research/law_links/kernel.py --upstream ../lean-cn-law --finding ticket-refund/order
```

筛选只影响显示。第二条先核验全部模块、语料和查询工具的固定摘要，再在临时目录使用已核对的文件。不会调用主仓构建脚本或读取其工作树。用主仓 `citation_index.py` 双向复算有索引的地址，与单独从索引提取的结果对照。仅取所用源码、结构和索引，运行中不需要网络。临时目录用于隔离构建产物，不能保护用户免受未审代码的影响。只在信任本项目及指定的上游源码时运行。根项目不引入新的 Lake 依赖。

[隔离试验](Kernel.lean)直接使用主仓的 `Sec`、`Loc`、`LawSource.Provision` 和 `TextPosition`。版别键取登记的通过、修正或公布日期，施行日另核。按语料 ID 区分合同编与整部民法典。本次固定版本对 14 个不同的已收录地址做了 28 次方向查询。26 个定位命题、两条引用与四项边界检查均可由 Lean 逐项复验。这里只构造定位，不把日期推为主仓已采纳某个语义家族。两条有正文且定位齐备的向外引用还核对出处、引文与目标，使用 `PinnedRef.validIn` 在选定条文上检查两端。仅核实主仓语料中的短引出现在该条，未校对每一项的语义。输出区分条文起始行与引文所在行。地址检查不证明法条适用。

时限和金额用虚构数据测试。在固定的本地时钟下，从 2024 年 2 月 28 日 9 时起算 48 小时。期限当天缺少时刻时保留未知。10,001 分按五分之一扣费，向下取整手续费再相减，比直接向下取整净退款多一分。两种算式都未被当成涉案实际计费口径。

`verified_upstream` 只在本次编译、逐项证明、公理审计和查询均成功后显示。运行目录内的 `execution.json` 记录输入、命令、输出摘要、两端定位和公理。原始材料、编译缓存与日志不提交。

## 更换版本

先运行 `python research/law_links/kernel.py --upstream ../lean-cn-law --candidate 完整提交号` 只读候选对象。若原始法条模块变化，先回到[两端核对流程](README.md#新增或换版)查明原因。复查来源、上游提交、依赖、工具代码、元数据与反例，再通过 PR 更新投影、校验摘要和相关说明。只更换摘要不足以完成复核。新提交没有核定前不执行其中的程序。
