import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Algorithms.Updated20260420H39efa183.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearAlgorithms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Algorithms.Updated20260420H39efa183

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem filter :
    let s0 := observe [.«使用CueMe», .«输入安全筛选通过», .«通义千问模型»] [.«输出符合安全标准»]
    paragraph_1132.scope .provider .effect .«将请求送模型» s0 = .yes ∧
    paragraph_1132.scope .provider .effect .«正常输出» s0 = .no ∧
    paragraph_1519.scope .provider .effect .«列意图分类问答翻译纪要转写» s0 = .yes ∧
    paragraph_690.scope .provider .effect .«改用数字人生成合成算法» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearAlgorithms
