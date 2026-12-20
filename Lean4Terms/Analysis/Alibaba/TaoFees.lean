import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaFees.Observed20261220Hc2799598.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaoFees
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaFees.Observed20261220Hc2799598

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem bundle :
    let s0 := observe [.«在线选座购票», .«设备系统影院设置差异»] [.«第三方支付»]
    let s1 := observe [.«在线选座购票», .«第三方支付»] []
    paragraph_1094.scope .provider .duty .«结算页打包展示服务费总额» s0 = .yes ∧
    paragraph_1234.scope .provider .possibility .«票面不显示或差异展示» s0 = .yes ∧
    paragraph_864.scope .provider .possibility .«合作方支付手续费» s0 = .no ∧
    paragraph_864.scope .provider .possibility .«合作方支付手续费» s1 = .yes := by
  decide +kernel

theorem fallback :
    let s0 := observe [.«说明与主协议冲突»] [.«本说明没有约定»]
    let s1 := observe [.«本说明没有约定»] []
    paragraph_1672.scope .provider .priority .«收费说明» s0 = .yes ∧
    paragraph_1672.scope .provider .priority .«收费说明» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaoFees
