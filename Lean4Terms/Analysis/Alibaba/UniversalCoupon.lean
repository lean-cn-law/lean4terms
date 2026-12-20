import Lean4Terms.Corporations.Alibaba.Tmall.CN.UniversalCoupons.Observed20261220H484620df.Agreement

namespace Lean4Terms.Analysis.Alibaba.UniversalCoupon
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Tmall.CN.UniversalCoupons.Observed20261220H484620df

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem stack :
    let s0 := observe [.«叠加使用», .«各项要求满足», .«与活动特殊规则不一致»] [.«拥堵临时调限»]
    let s1 := observe [.«适用展期», .«展期内退回», .«红包退回», .«消费者账号被查封»] []
    paragraph_359.scope .user .permission .«拆分红包多次使用» s0 = .yes ∧
    paragraph_359.scope .provider .effect .«叠加上限十个» s0 = .yes ∧
    paragraph_411.scope .provider .priority .«优惠券优于购物券优于红包» s0 = .yes ∧
    paragraph_952.scope .provider .priority .«活动特殊规则优先» s0 = .yes ∧
    paragraph_530.scope .provider .effect .«原期及使用条件原则不变» s1 = .no ∧
    paragraph_530.scope .user .permission .«在展期内使用» s1 = .yes ∧
    paragraph_1203.scope .provider .effect .«账号内红包不可再用» s1 = .yes := by
  decide +kernel

theorem types :
    let s0 := observe [.«影视会员或车秒贷», .«申请领取赔付红包时违规»] [.«有必要»]
    paragraph_781.scope .provider .effect .«红包不可用» s0 = .yes ∧
    paragraph_1115.scope .provider .power .«收回红包» s0 = .yes ∧
    paragraph_1115.scope .provider .power .«追究法律责任» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UniversalCoupon
