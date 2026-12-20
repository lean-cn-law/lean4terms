import Lean4Terms.Corporations.Alibaba.Quark.CN.NovelMembership.Effective20230606H50e67d6a.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkNovelMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.NovelMembership.Effective20230606H50e67d6a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem credit :
    let s0 := observe
      [.«充值取得书豆», .«未耗书豆», .«申请书豆退款», .«对手续费有异议»]
      [.«退款审核通过», .«已耗书豆», .«非官方渠道获得书豆», .«违规获取书豆»]
    let s1 := observe [.«未耗书豆», .«退款审核通过»] [.«已耗书豆»]
    let s2 := observe [.«已耗书豆», .«非官方渠道获得书豆»] [.«未耗书豆»]
    paragraph_1985.scope .user .effect .«书豆不支持提现转赠抵押或商业交易» s0 = .yes ∧
    paragraph_1985.scope .user .permission .«联系客服申请退款» s0 = .yes ∧
    paragraph_1985.scope .provider .duty .«审核退款申请» s0 = .yes ∧
    paragraph_1985.scope .provider .duty .«按未耗现金价值扣渠道费退至原支付账户» s0 = .no ∧
    paragraph_1985.scope .user .duty .«直接联系原渠道» s0 = .yes ∧
    paragraph_1985.scope .provider .disclaimer .«书豆退款责任» s0 = .no ∧
    paragraph_1985.scope .provider .duty .«按未耗现金价值扣渠道费退至原支付账户» s1 = .yes ∧
    paragraph_1985.scope .provider .effect .«不退书豆» s1 = .no ∧
    paragraph_1985.scope .provider .effect .«不退书豆» s2 = .yes ∧
    paragraph_1985.scope .user .permission .«联系客服申请退款» s2 = .no ∧
    paragraph_1985.scope .provider .power .«依法收回或清零书豆» s2 = .yes := by
  decide +kernel

theorem novel :
    let s0 := observe [.«会员变更或终止», .«在途交易», .«确需退款», .«单项付费服务», .«公司原因导致不正常中断或不可用»] []
    paragraph_1898.scope .provider .effect .«不退已付费用» s0 = .yes ∧
    paragraph_1898.scope .user .advice .«联系客服» s0 = .yes ∧
    paragraph_3366.scope .provider .power .«决定是否退费或扣费用为违约金» s0 = .yes ∧
    paragraph_3432.scope .provider .effect .«赔偿最高为对本人实际收取的相关服务费总额» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkNovelMember
