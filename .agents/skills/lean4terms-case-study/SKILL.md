---
name: lean4terms-case-study
description: 在 Lean4Terms 从司法案例倒查案时企业条款，比较相反结果并检验修订。Trace a dispute to historical terms, contrasting decisions and testable remedies.
---

# 研究一项真实争议

先按[项目规范](../../../AGENTS.md)和[案件调查](../../../research/disputes/README.md)查重。说明谁可能失去什么、能否恢复，以及哪一项判断会因形式化而改变。已有报告用 `python -B -X utf8 scripts/trace_reports.py --impact ticket-refund/order --json` 一类只读查询核实影响范围。

## 分清记录与推断

- 优先查裁判全文、法院发布材料、案时协议和提示页，主动查反向裁判、上诉与执行。按法院、案号、日期、当事人和关键事实去重。不同摘要有出入时并列差异，不能拼接金额、时间或平台身份。
- 分列主张、查明事实、裁判理由和判项、生效及实际履行。注明材料等级、审级、适用版本和缺口。当事人自述、报道和另一个场次都是对照。不能把媒体转述登记成法院文书。核对用户范围，年龄不详只作研究假设。
- 法院节录用[专题证据](../../../research/articles/README.md)。区分刊载、协议生效、更新与观察日期。核对原响应、提取文本和半开区间的摘要，缺段就列为待查。独立协议回到主目录。只登记必要公开定位和自建分析。

## 找出会改变决定的事实

先重建已知的事件顺序，再只改一项事实。换主体、交易单位、起算点、费用基数或例外时，先在各自版本下判断。确认前提可满足、路径可达、发起人和收款人正确。已有证明可复用，标明跨企业比较的适用边界。

用同一批合成输入比较原规则及候选修订，记录误拒、漏判、重复履行、正常退出、申诉、成本与新增裁量。不得用真实账号试探异常交易。材料不足时可只交带定位的核对草稿。

允许构建时，按[研究专项](../../../docs/maintenance.md#verification)以报告或定理预览再复算。例如 `python scripts/clean_gate.py --research ticket-refund --plan`，去掉 `--plan` 执行。需要时单跑[票务对照](../../../research/articles/ticket-refund/replay.py)。有获准的本地页面时另用 `python research/articles/case_evidence.py` 核实节录。结构通过不推定原件齐全。

交付[报告原节](../../../docs/report-writing.md)、相反依据、模型假设、检查结果和仍缺的证据。保留独立复核与法律评估状态。只按授权公开，不披露个人订单、私有材料或可滥用路径。
