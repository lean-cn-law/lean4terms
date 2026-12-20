import Lean4Terms.Corporations.Alibaba.Qwen.CN.Memory.Updated20260731H6cf7ece7.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenMemory
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Memory.Updated20260731H6cf7ece7

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem off :
    let s0 := observe [.«记忆已关», .«该记忆未删除», .«参考历史开启»] [.«记忆开启», .«重新开启记忆», .«相应模式历史参考已关»]
    let s1 := observe [.«重新开启记忆», .«该记忆未删除», .«相应模式历史参考已关»] []
    paragraph_545.scope .provider .ban .«基于已有记忆回复» s0 = .yes ∧
    paragraph_657.scope .provider .effect .«不自动删除已存记忆» s0 = .yes ∧
    paragraph_657.scope .user .permission .«逐条删除或对话要求忘记» s0 = .no ∧
    paragraph_1053.scope .provider .ban .«该模式参考历史生成回复» s0 = .no ∧
    paragraph_545.scope .provider .effect .«重新参考» s1 = .yes ∧
    paragraph_1053.scope .provider .ban .«该模式参考历史生成回复» s1 = .yes := by
  decide +kernel

theorem delay :
    let s0 := observe [.«记忆被删除», .«删除该段历史对话», .«超出记忆条数上限»] []
    paragraph_657.scope .provider .possibility .«停止参考可能延迟» s0 = .yes ∧
    paragraph_806.scope .provider .effect .«停止参考存在延迟» s0 = .yes ∧
    paragraph_366.scope .provider .effect .«最近记忆自动覆盖最早» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenMemory
