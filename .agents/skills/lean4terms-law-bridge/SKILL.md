---
name: lean4terms-law-bridge
description: 在 Lean4Terms 核对企业条款、司法节录与法条的关系，检查主仓 Kernel 定位和双向引用。Trace a claim to a statutory edition or test compatibility with the community index.
---

# 核对一条法源关联

按[项目规范](../../../AGENTS.md)确认问题和基线。先指出该引用会影响谁的哪项请求，以及哪一事实能推翻当前解释。法律文本只作研究依据，不认定违法。

## 从论点查到两端

从仓库根用项目环境。以下查询不写研究产物，替换为实际论点或关联标识。

```sh
python -B -X utf8 scripts/trace_reports.py --impact ticket-refund/order --json
python -B -X utf8 research/law_links/check.py --finding ticket-refund/order
python -B -X utf8 research/law_links/kernel.py --link ticket-fairness --json
```

- 回到报告原节、条款或案时节录及直接使用它的证明。区分裁判明引、协议明引、仅提法名和研究者提出的候选。核对[登记](../../../research/law_links/README.md)中的法域、官方文本、版次、生效日和例外。证据不足就标待核。
- 主仓有两处定位。先查原登记提交，再查试验提交。按条、款和版次对照 `upstream` 与 `kernel`。整条路径为空，第一款为 `[1]`。按款查询不能挪用同条其他款的结果。
- 分别查 `incoming` 和 `outgoing`。保留重复、未解析与历史标记。空列表限于本次索引，空值表示缺少可查范围。法条引向另一条不增加裁判明引，也不自动成立适用关系。

## 何时复算

只读审查到此即可，说明未运行的检查。允许构建、已审上游对象且有固定版本的本地仓库时，按[隔离试验](../../../research/law_links/kernel.md)追加 `--upstream` 和实际路径，核对日志里的提交、输入摘要、双向查询、公理依赖和无法定位项。默认构建保持独立。

换版先静态读取完整提交号对应的 `--candidate`，不要运行未审代码。核对版本、模块和脚本差异、官方来源与错误定位反例，按[换版流程](../../../research/law_links/README.md#新增或换版)更新受影响的关联和论点，不能只换摘要来通过检查。若需要主仓改动，另列建议，不代改上游。

交付可查的证据链、反解、实际检查和待人复核点。公开操作遵守本次授权，不上传语料或内部记录。
