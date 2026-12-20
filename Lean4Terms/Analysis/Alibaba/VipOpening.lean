import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipOpening.Observed20261220H9951875d.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipOpening
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipOpening.Observed20261220H9951875d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem annual :
    let s0 := observe [.«开通年卡», .«通过支付宝支付»] [.«开通月卡»]
    let s1 := observe [.«开通月卡»] [.«开通年卡», .«通过支付宝支付»]
    paragraph_48.scope .user .duty .«开卡前阅读同意相应服务协议及规则» s0 = .yes ∧
    paragraph_118.scope .user .duty .«阅读同意年卡会员服务协议» s0 = .yes ∧
    paragraph_134.scope .user .duty .«阅读同意付款授权服务协议» s0 = .yes ∧
    paragraph_166.scope .user .duty .«阅读同意会员权益规则» s0 = .yes ∧
    paragraph_222.scope .user .duty .«阅读同意付款授权服务协议» s0 = .no ∧
    paragraph_166.scope .user .duty .«阅读同意会员权益规则» s1 = .no ∧
    paragraph_204.scope .user .duty .«阅读同意月卡会员服务协议» s1 = .yes ∧
    paragraph_222.scope .user .duty .«阅读同意付款授权服务协议» s1 = .no ∧
    paragraph_254.scope .user .duty .«阅读同意购物月卡开通及权益规则» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipOpening
