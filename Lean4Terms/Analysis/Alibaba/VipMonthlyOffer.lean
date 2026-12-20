import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipMonthlyOffer
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem invite :
    let s0 := observe
      [.«被邀请», .«淘宝注册个人», .«淘气值至少一千», .«满足其他开通条件», .«淘宝绑定支付宝», .«支付宝实名», .«支付宝绑定有效手机号»]
      [.«余额支付已开启», .«满足全部月卡条件»]
    let s1 := observe [.«被邀请», .«满足全部月卡条件», .«符合开通条件», .«首次开通»] [.«自动续费成功»]
    paragraph_112.scope .user .permission .«试点申请开卡» s0 = .no ∧
    paragraph_161.scope .user .effect .«符合个人及分值要求» s0 = .yes ∧
    paragraph_204.scope .user .effect .«具备付款账户条件» s0 = .no ∧
    paragraph_112.scope .user .permission .«试点申请开卡» s1 = .yes ∧
    paragraph_363.scope .user .permission .«从淘宝我的淘宝会员中心进入» s1 = .yes ∧
    paragraph_497.scope .provider .effect .«首开次日起算三十一天» s1 = .yes ∧
    paragraph_497.scope .provider .effect .«自动续费扣费次日起算三十一天» s1 = .no := by
  decide +kernel

theorem separate :
    let s0 := observe [.«任一身份相关字段相似», .«自动续费成功», .«购物月卡有效期内»] [.«获取使用权益违规»]
    let s1 := observe [.«不可抗力», .«失去会员身份»] [.«天猫已提前公示»]
    paragraph_726.scope .provider .effect .«认定同一用户» s0 = .yes ∧
    paragraph_846.scope .provider .power .«终止权益资格» s0 = .no ∧
    paragraph_497.scope .provider .effect .«自动续费扣费次日起算三十一天» s0 = .yes ∧
    paragraph_583.scope .user .permission .«天天红包» s0 = .yes ∧
    paragraph_959.scope .provider .effect .«权益临时中止或终止» s1 = .no ∧
    paragraph_1382.scope .provider .effect .«同步失去会员权益» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipMonthlyOffer
