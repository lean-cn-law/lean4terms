import Lean4Terms.Corporations.Alibaba.Hema.CN.Redemption.Updated20260226Ha0c05bf4.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaRedemption
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Hema.CN.Redemption.Updated20260226Ha0c05bf4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem store :
    let s0 := observe [.«盒马主体自营», .«在列明购物渠道», .«洗衣洗鞋卡适用服务»] [.«活动规则排除商品», .«受政策法规限制»]
    paragraph_91.scope .user .permission .«以礼品卡支付自营洗衣洗鞋» s0 = .yes ∧
    paragraph_272.scope .user .permission .«以洗衣洗鞋卡抵扣» s0 = .yes ∧
    paragraph_320.scope .user .permission .«以提货券抵扣» s0 = .no := by
  decide +kernel

theorem crossBorder :
    let s0 := observe [.«盒马主体自营», .«在列明购物渠道», .«跨境购», .«余额不足抵商品价款»] []
    paragraph_91.scope .user .permission .«以礼品卡抵扣» s0 = .no ∧
    paragraph_320.scope .user .permission .«以提货券抵扣» s0 = .no ∧
    paragraph_507.scope .user .duty .«以认可方式补差» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HemaRedemption
