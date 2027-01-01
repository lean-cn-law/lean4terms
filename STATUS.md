# Lean4Terms 研究状态

2027-01-01 · [研究报告与证据](research/reports/README.md) · [资料索引](docs/sources.md) · [提交核验](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml) · [网站部署](https://github.com/lean-cn-law/lean4terms/actions/workflows/pages.yml)

[中文项目首页](README.md) · [English](README_EN.md) · [完整复现指南](docs/README.md) · [公开研究方向](docs/ROADMAP.md) · [参与共建](CONTRIBUTING.md) · [项目技能](.agents/skills/README.md)

## 退票与续费的答复核对

[演唱会退票专题](research/articles/ticket-refund/report.md)补充了多张票按同一账本查询时的联合资格。按拟议规则，能否同时给出一组答案取决于首次退款的划界时点和每张票的自身条件。[离线接口](docs/agent.md)用两类合成请求检验答复、补证和旧回执重放。公开样例用于回归，独立语义复核、真实平台执行与接入成本仍待核实。

[离线示例](docs/renewal.md)从退订回执检查一句客服答复，按需核对同一期指令，并比较两处条款的修订。输入与结果可导出重放。[网盘研究第六节](research/articles/baidu-netdisk/report.md)说明明确答复的前提和需要补证的反例。合成试验仅限按时取消、逐笔委托和指定执行时刻，不预测实际扣款，不决定退款或法律责任。解释待独立复核。

## 成文法与企业协议

[跨仓协作说明](docs/agent-research.md#cross-repository)和[法条引用规范](docs/sources.md#statute-links)以退票案说明如何从论点核对裁判和法条版本。两个项目独立构建，法条定位与个案判断分开复核。

[法源关联试点](research/law_links/README.md)覆盖演唱会退票、淘宝账号终止、飞书组织退出、百度网盘续费和盒马预付卡。报告末尾按论点列出官方文本、主仓固定版本和待核事实。裁判明引、协议只提法名与研究者提出的候选分别标注，尚无跨仓法律对应证明或独立复核。

[跨仓定位试验](research/law_links/kernel.md)沿论点核对主仓的条款路径和双向引用，另以合成输入检查时限和舍入。全国库中仅有结构的条文保留索引缺口。两仓继续独立构建。

[语义变异试验](research/mutations/README.md)选取飞书、淘宝闪购、夸克、大麦和千问的部分条款，检验十类建模错误。可分别查看原定理情景、补充对照和有限域内的等价结果。试验检验哪些输入能区分原模型与变体，不能据此推断平台实际行为。条文解释仍待独立复核。

对其中 88 个需要补充对照的变体，已分开检验条款改写和未决答案改判。50 个条款改写中有 6 个能推翻至少一条所选旧命题，44 个仍满足所选命题。另 38 个只改判未决答案。新增手写条件覆盖各目标的证据取值，逐例说明见[审计方法](research/mutations/README.md#补充对照能说明原证明遗漏了什么)。

[八项质量指标](research/mutations/QUALITY.md)分别核算整份取样版本、具体效果、变异、例外、未决输入、前提见证、独立复核与裁判资料。可从待补清单找到单项未决的候选对照。候选对照不计入固定样例，技术通过不计入独立复核。

[独立复核入口](research/review/README.md)可按现行报告论点生成材料。默认从五产品试点开始，按需复算，分别列出技术验证、独立语义复核、法律评估和发布决定。生成材料本身不产生人审意见。

[项目技能目录](.agents/skills/README.md)提供司法案例、法源关联和语义变异三个入口。网站构建时重新核验完整试点与退票示例。双语质量页按指标列出分母，链接论点、候选对照与复核方法。报告中的法条引用数量来自固定索引，保留无法查询的项目。

## 现实争议研究稿

[演唱会退票](research/articles/ticket-refund/report.md)对照匿名平台案例、猫眼展示的万州场次、大麦和淘票票，检验原购、审核中加购、整单、转赠与补退差额。跨平台重复购票的新闻报道不作终局认定。[上海中原居间协议](research/articles/broker-source/report.md)考察违约金所需的利用证据，[熊猫直播独家合作](research/articles/stream-exit/report.md)考察欠付、解除与竞品直播的时序。案件结论限于司法材料所载事实，独立场次另核。合成对照和修订属于模型研究。未取得完整合同与卷宗，待语义及法律复核。可从[退票示例](README.md#退过哪张票为什么还不够)复算两条交易记录，或在[报告检索](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html)输入“司法案例”。

[案例调查](research/disputes/README.md)列出相反结果和证据缺口。[既有研究复评](research/disputes/reassessment.md)保留既有结论和历史试验，区分有现实个案的后果与仍待核实的产品机制。

## 本期报告

[报告目录](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html)收录字节跳动、阿里巴巴与百度的企业综合报告、企业专项报告，以及平台通知与回应机会的跨企业专题。已发布版本为研究稿，仍待独立语义复核。仓库中的后续修订与已发布版本分别核对。[研究概览](README.md#研究概览与代表作)从登记资料和报告依赖生成版本、独立模型、规则、引用定理、报告和论点的统计。早期读本、协议索引和冻结试验单独保留。

复核现行报告请注明章节与版本。查找[早期公开复核问题](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20label%3A%22help%20wanted%22)时请沿用原问题编号，并核实后续研究是否改变了原来的前提。开放的 Issue 仅表示仍可讨论。

## 研究范围

目前研究中国大陆中文及美国英文协议中与成年个人用户有关的规则。每项结论受产品、版本、主体、地域和模型解释限制。企业综合报告讨论多款产品的协议关系，企业专项报告检验具体产品或制度问题，跨企业专题报告在相同条件下比较不同企业。

- [版本目录](research/studies/catalog.json)登记研究对象。[全文盘点](research/inventory/README.md)另计用于对照的历史版本。结构定位、独立协议模型和专项定理各有分母。
- [协议模型](research/inventory/agreements.json)记录条款语义及证明。[组合研究](research/inventory/combinations.json)追踪多条规则共同作用时的结论。进入模型的条文仍可能缺少专项证明。
- [首轮](research/holdout/reproduce.md)和[第二轮](research/transfer/reproduce.md)跨企业留出检验保留冻结输入和首次输出。后续推导与[修订试验](research/repair/README.md)单独登记。
- [原始案例登记](reports/implementation.md)和[早期专题](research/publications/index.json)保留当时的样本与解释。当前报告的章节归属以报告清单为准。

[跨协议规则复算](research/inventory/README.md#跨协议规则的独立复算)对照参与方式、许可范围与责任限制。输入文件摘要、检查规模和修订前后的变化随每次研究验证生成。

### 阿里巴巴与协作产品研究

[阿里巴巴综合报告](research/inventory/alibaba.md)沿交易授权、任务中断、账号解绑与退款去向核对责任。[版本矩阵](research/inventory/alibaba-coverage.md)分列主协议、软件许可及相关文本，保留专业用户限制和未核实的地区入口。[企业专项报告](research/inventory/README.md#阿里巴巴企业研究)可按交易、协作或文娱问题进入。

字节跳动研究增补[飞书组织交接](research/inventory/feishu-exit.md)、[飞书数据处理](research/inventory/feishu-data.md)和[美国 Lark 客户身份](research/inventory/lark-roles.md)。另有[飞书与千问办公对照](research/inventory/office-channels.md)。这些研究稿使用合成情形，待独立语义复核，未判断实际平台执行或法律责任。

### 字节跳动与跨企业通知研究

[字节跳动综合报告](research/inventory/combined-remedies.md)区分作品同步、服务交付、行为许可与处置权。[企业专项报告](research/inventory/README.md#字节跳动企业研究)还检验内容治理、维权委托、付费素材、后付费结算与责任限制。[跨企业通知研究](research/articles/notice-opportunity/report.md)比较送达、收悉及实际回应机会。

### 百度账号与产品协议

[企业综合报告](research/articles/baidu/report.md)对照十七份文本，区分统一登录、跨产品处分、权益归属和救济条件。百度搭子 DuMate 部分另核对文件访问与上传授权、个人订阅退款和网盘有资料时的注销条件。[网盘专项报告](research/articles/baidu-netdisk/report.md)检验退款规则的适用顺位、退订后指令的效力及受限账号的解除途径。[协议与复算入口](research/inventory/README.md#百度企业研究)区分独立协议、专题选段及冻结样本。[版本清单](research/inventory/baidu-coverage.md)另列官网目录缺口。[百度搭子专项报告](research/articles/baidu-dumate/report.md)比较训练开关与优化许可的两种解释，检验使用时核对选择和保留技术条件的效果。

[通知专项报告](research/articles/baidu-notice/report.md)对照十七份文本中的告知、接受和订阅选择。[智能云专项报告](research/articles/baidu-cloud/report.md)检验改正期限、直接停服和维护免责。可按[候选清单](research/articles/baidu-notice/search.md)和[逐项复核](research/articles/baidu-notice/review.md)复查每份文本的反例与误报。以上均为研究稿，未认定实际训练、扣款、数据损失或违法行为。

## 研究范围与证据查询

[按企业盘点](docs/agent-research.md#按企业核对研究范围)分列主目录版本、独立模型与封存样本。企业研究页的协议与证明索引按企业汇集版本、模型及报告依据。新增企业依次参阅[研究范围](docs/new-company.md)、[来源与独立建模](docs/formalization.md)、[报告写作与验收](docs/report-writing.md)。索引收录不表示整份协议已完成建模或独立复核。

可按[研究方法](docs/research-method.md)核对命题和反例，按[协作指南](docs/agent-research.md)复现论点与证据的依赖关系。[项目治理](GOVERNANCE.md)说明谁负责解释、技术验收和发布决定。

## 如何判断一项结论

Lean 内核检查模型内的推导。有限搜索只描述指定的输入范围。自动核验无法确认条文解释、企业实际行为或法律后果。研究报告目前按草稿提供，独立语义复核仍待完成。[审查记录](research/publications/reviews.json)按实际审查的版本、对象和日期解释。拟议修订不表示企业已采纳。

[公开验收](docs/README.md#reproduce-the-public-check)检查公开证据之间的对应关系、模型与网站。完整来源核对需要有权使用的留存件。公开发布另需人工批准。历史核验结果仅适用于当时的提交，旧版记录可从 Git 历史查阅。
