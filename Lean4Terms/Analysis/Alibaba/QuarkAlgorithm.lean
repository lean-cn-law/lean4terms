import Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkAlgorithm
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem withdraw :
    let s0 := observe [.«已收集交互资料», .«安全加密», .«严格去标识化», .«不愿数据用于训练优化», .«撤销个人信息供模型优化», .«经隐私邮箱联系»] []
    let s1 := observe [.«收到个人信息权利请求», .«无法重新识别特定个人», .«严格去标识化», .«安全加密», .«已收集交互资料»] []
    paragraph_254.scope .provider .possibility .«利用所收数据及对应模型回复训练优化模型» s0 = .unknown ∧
    paragraph_254.scope .user .permission .«依隐私政策第八条联系要求撤回» s0 = .yes ∧
    paragraph_1599.scope .user .permission .«经公示隐私邮箱联系» s0 = .yes ∧
    paragraph_1599.scope .user .duty .«注明与夸克有关并说明具体事实» s0 = .yes ∧
    paragraph_1599.scope .provider .duty .«及时响应并十五天内回复» s0 = .unknown ∧
    paragraph_1599.scope .provider .duty .«及时响应并十五天内回复» s1 = .yes ∧
    paragraph_254.scope .provider .possibility .«利用所收数据及对应模型回复训练优化模型» s1 = .yes := by
  decide +kernel

theorem filter :
    let s0 := observe [.«提交CueMe问题», .«通过输入安全筛选»] [.«结果符合安全标准», .«提交健康问题»]
    let s1 := observe [.«提交CueMe问题», .«提交健康问题»] [.«通过输入安全筛选»]
    paragraph_1138.scope .provider .effect .«正常输出模型问答» s0 = .no ∧
    paragraph_1138.scope .provider .effect .«返回兜底安全结果» s0 = .no ∧
    paragraph_748.scope .provider .effect .«返回模型问答结果» s0 = .no ∧
    paragraph_1138.scope .provider .effect .«返回兜底安全结果» s1 = .yes ∧
    paragraph_748.scope .provider .effect .«返回兜底安全结果» s1 = .yes := by
  decide +kernel

theorem limits :
    let s0 := observe [.«使用夸克智能», .«夸克事先书面许可», .«法律允许», .«存在知识产权», .«法规明确另定»] []
    paragraph_1790.scope .user .effect .«输入及生成内容知识产权归用户或依法享权人» s0 = .yes ∧
    paragraph_2593.scope .user .ban .«开发服务与公司或关联方可能竞争的应用产品服务模型» s0 = .no ∧
    paragraph_3049.scope .user .ban .«用夸克AI生成内容训练优化模型» s0 = .no ∧
    paragraph_3082.scope .provider .effect .«全部责任不超过使用期间实付费用如有» s0 .zeroCap = .no ∧
    paragraph_3082.scope .provider .effect .«全部责任不超过使用期间实付费用如有» s0 .payingOnly = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkAlgorithm
