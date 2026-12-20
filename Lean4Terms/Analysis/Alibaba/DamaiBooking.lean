import Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226.Agreement

namespace Lean4Terms.Analysis.Alibaba.DamaiBooking
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem delivery :
    let s0 := observe [.«票页条件退», .«纸票», .«电话告知客服», .«告知时已进配送», .«平台收到退票»] [.«告知时已送达»]
    paragraph_10701.scope .provider .effect .«以电话告知日为申请日» s0 .beforeDelivery = .yes ∧
    paragraph_10701.scope .provider .effect .«以回寄签收单日期为申请日» s0 .beforeDelivery = .yes ∧
    paragraph_10701.scope .provider .effect .«以电话告知日为申请日» s0 .beforeDispatch = .no ∧
    paragraph_10701.scope .provider .effect .«以回寄签收单日期为申请日» s0 .beforeDispatch = .yes := by
  decide +kernel

theorem rates :
    let s0 := observe [.«票页条件退», .«距开演大于九十天»] [.«异常订购», .«项目另定»]
    let s1 := observe [.«票页条件退», .«距开演超过六十至九十天»] [.«异常订购», .«项目另定»]
    let s2 := observe [.«票页条件退», .«距开演超过三十至六十天»] [.«异常订购», .«项目另定»]
    let s3 := observe [.«票页条件退», .«距开演超过三至三十天», .«异常订购»] [.«项目另定»]
    paragraph_12557.scope .provider .effect .«支持退票» s0 = .yes ∧
    paragraph_12567.scope .provider .effect .«手续费免收» s0 = .yes ∧
    paragraph_12922.scope .provider .effect .«手续费三成» s1 = .yes ∧
    paragraph_13005.scope .provider .effect .«手续费五成» s2 = .yes ∧
    paragraph_13077.scope .provider .effect .«支持退票» s3 = .no ∧
    paragraph_12579.scope .provider .effect .«不支持退票» s3 = .yes := by
  decide +kernel

theorem gift :
    let s0 := observe [.«电子票», .«转赠完成», .«需退票», .«主办方主动取消»] []
    paragraph_15147.scope .user .effect .«仅原始订票人有退票收款权» s0 = .yes ∧
    paragraph_15147.scope .user .duty .«沿原路径转回原始订票人» s0 = .yes ∧
    paragraph_15147.scope .provider .effect .«受赠票自动作废» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DamaiBooking
