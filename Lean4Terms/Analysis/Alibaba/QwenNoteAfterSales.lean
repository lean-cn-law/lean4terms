import Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteAfterSales
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem headline :
    let s0 := observe [.«境内销售的QwenNoteA2», .«总览七天内»] [.«签收次日起七日内出现故障或质量问题»]
    let s1 := observe
      [.«境内销售的QwenNoteA2», .«签收次日起十五日内出现故障或质量问题», .«一年保修内出现故障或质量问题», .«技术支持确认非人为质量问题»]
      [.«签收次日起七日内出现故障或质量问题»]
    paragraph_189.scope .user .permission .«七天内无理由退货» s0 .independentReturn = .yes ∧
    paragraph_189.scope .user .permission .«七天内无理由退货» s0 .qualityDetailOnly = .unknown ∧
    paragraph_395.scope .provider .duty .«免费退货» s0 = .no ∧
    paragraph_395.scope .provider .duty .«免费退货» s1 = .no ∧
    paragraph_774.scope .provider .duty .«免费换货» s1 = .yes ∧
    paragraph_1145.scope .provider .duty .«免费换良品» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteAfterSales
