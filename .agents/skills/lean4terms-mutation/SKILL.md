---
name: lean4terms-mutation
description: 在 Lean4Terms 重放语义变异，检查规范效果、例外和未决值的证明覆盖，解释五产品统计。Audit semantic mutations, fixed contrasts and quality denominators.
---

# 检查条款改写能否被发现

从[项目规范](../../../AGENTS.md)和[试验说明](../../../research/mutations/README.md)确定谁承担后果。先选一个能改变决定的条件，说明删掉、颠倒或改判它会导致什么误拒或漏判。只用合成输入。

## 锁定检查对象

在[目标](../../../research/mutations/targets.json)按标识查 `finding`、版本片段、规则序号和 `query`。从仓库根运行 `python -B -X utf8 scripts/trace_reports.py --impact damai-show/gift --json` 这样的查询，核对条款、例外、主体、相对方、解释和原定理。只读任务到此为止，可给出候选输入并注明未运行。

对照 `inputs` 的顺序读初始样例和固定补充。逐位区分肯定、否定和未决。先找只改一个事实的配对，再检查能否同时发生，避免把缺记录当作事实为假。收费比例要核分母、单位、适用时点和项目特约。

## 重放与归因

允许构建时，用项目锁定环境运行 `python research/mutations/check.py --target damai-gift`，可重复指定目标。跨论点或证明变更按[研究专项](../../../docs/maintenance.md#verification)预览并覆盖所有改动，复用覆盖同一输入的成功结果。全试点才使用无筛选的命令。

- 核对本次输出目录的输入摘要、选择范围、原证明和重放公理记录。有限枚举和 Lean 见证分别陈述。失败、超时、旧日志均不记通过。
- 读 `audit.md` 与[逐项归因](../../../research/mutations/audit.json)。区分旧命题被推翻、所选命题保留和仅改判未决值。补充对照检出差异，不能倒算为旧证明检出。等价只限该域。
- 读 `quality.json`，按整份协议、目标效果、固定配对或去重论点分别报分子和分母。候选 `suggestions` 不计固定覆盖。独立复核只看有效记录，不以自动通过或企业排序替代。

增加变体须核读版本后同步独立求值、内核重放、归因和负向测试。保留原问题和未检出的改写，不缩域。按[复核流程](../../../research/review/README.md)交付可复算的输入、改写前后结果、影响和待核事实，未经授权不发布。
