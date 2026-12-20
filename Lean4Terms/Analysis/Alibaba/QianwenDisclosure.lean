import Lean4Terms.Corporations.Alibaba.Qwen.CN.Model.Observed20261220H1c72df91.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenDisclosure
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Model.Observed20261220H1c72df91

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem safety :
    let s0 := observe [.«输入安全筛选通过», .«输出安全筛选通过», .«涉及个人的输出»] [.«人工审核»]
    paragraph_511.scope .provider .effect .«按指令生成对应模态输出» s0 = .yes ∧
    paragraph_576.scope .provider .effect .«返回结果» s0 = .yes ∧
    paragraph_1615.scope .provider .possibility .«输出含虚假偏见等瑕疵» s0 = .yes ∧
    paragraph_1529.scope .user .ban .«用于对该人有潜在法律或实质影响的决策» s0 = .yes := by
  decide +kernel

theorem inputs :
    let s0 := observe [.«不希望用于训练», .«严格去标识», .«安全加密处理»] [.«用户同意»]
    let s1 := observe [.«不希望用于训练», .«严格去标识», .«安全加密处理», .«无法重新识别特定个人»] []
    paragraph_1852.scope .provider .ban .«向任何人披露个人信息» s0 = .yes ∧
    paragraph_1852.scope .provider .possibility .«用主动输入及对应回复训练» s0 = .unknown ∧
    paragraph_1852.scope .user .permission .«联系平台» s0 = .yes ∧
    paragraph_1852.scope .provider .possibility .«用主动输入及对应回复训练» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenDisclosure
