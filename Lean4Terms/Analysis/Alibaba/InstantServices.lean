import Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd.Agreement

namespace Lean4Terms.Analysis.Alibaba.InstantServices
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.UserServices.Effective20261015H64004acd

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem paidButUndeliverable :
    let s0 := observe [.«已支付», .«运力不足或不可抗力等致履约不能»] [.«平台已按本条关闭订单»]
    let s1 := observe [.«平台已按本条关闭订单», .«已支付»] [.«规则另有明确约定»]
    paragraph_2900.scope .parties .effect .«外卖合同解除» s0 = .yes ∧
    paragraph_2900.scope .user .claim .«要求商家退款» s0 = .yes ∧
    paragraph_4077.scope .provider .effect .«款项原路退回» s0 = .no ∧
    paragraph_4077.scope .provider .effect .«款项原路退回» s1 = .yes ∧
    paragraph_2900.scope .user .claim .«要求商家退款» s1 = .unknown := by
  decide +kernel

theorem deliveryExpectation :
    let s0 := observe [.«实际送达晚于预计»] [.«已购买延误服务»]
    let s1 := observe [.«实际送达晚于预计», .«已购买延误服务»] []
    paragraph_2534.scope .provider .effect .«预计时间仅为参考不构成配送承诺» s0 = .yes ∧
    paragraph_2534.scope .user .effect .«可得相应延误补偿» s0 = .no ∧
    paragraph_2534.scope .user .effect .«可得相应延误补偿» s1 = .yes ∧
    paragraph_2900.scope .user .claim .«要求商家退款» s1 = .unknown := by
  decide +kernel

theorem lossAllocation :
    let s0 := observe [.«用户通讯不畅等致无法当面交付»] []
    let s1 := observe [.«用户通讯不畅等致无法当面交付», .«交易相对方已按约履行»] []
    let s2 := observe [.«配送中货物损坏灭失», .«商户或第三方配送原因»] [.«交易相对方已按约履行»]
    paragraph_3613.scope .user .liability .«自担迟收损坏丢失变质延用等风险» s0 = .unknown ∧
    paragraph_3613.scope .user .liability .«自担迟收损坏丢失变质延用等风险» s1 = .yes ∧
    paragraph_3613.scope .user .liability .«自担迟收损坏丢失变质延用等风险» s2 = .no ∧
    paragraph_3186.scope .external .liability .«由对应责任方赔偿» s2 = .yes ∧
    paragraph_3186.scope .provider .duty .«依规则积极配合追偿» s2 = .yes := by
  decide +kernel

theorem requestForFiles :
    let s0 := observe [.«因平台交易与其他用户诉讼», .«依法定程序要求», .«经行政部门»] [.«经司法部门»]
    let s1 := observe [.«因平台交易与其他用户诉讼»] [.«依法定程序要求»]
    paragraph_6165.scope .provider .duty .«积极配合提供有关资料» s0 = .yes ∧
    paragraph_3186.scope .user .claim .«经司法部门要求平台提供资料» s1 = .yes ∧
    paragraph_6165.scope .provider .duty .«积极配合提供有关资料» s1 = .no := by
  decide +kernel

theorem explanation :
    let s0 := observe [.«用户数据异常», .«合理解释»] [.«充分举证»]
    let s1 := observe [.«用户数据异常», .«合理解释», .«充分举证»] []
    paragraph_6547.scope .user .permission .«充分举证» s0 = .yes ∧
    paragraph_6547.scope .user .duty .«充分举证» s0 = .unknown ∧
    paragraph_6547.scope .user .effect .«被认定违约» s0 .eitherResponseMissing = .yes ∧
    paragraph_6547.scope .user .effect .«被认定违约» s1 .eitherResponseMissing = .no := by
  decide +kernel

theorem limitedExit :
    let s0 := observe [.«不同意变更», .«停用所涉服务»] [.«明示拒绝变更»]
    let s1 := observe [.«变更生效前», .«停止使用», .«明示拒绝变更»] []
    paragraph_1287.scope .user .effect .«变更对本人不生效» s0 = .yes ∧
    paragraph_7231.scope .user .power .«终止协议» s0 = .no ∧
    paragraph_7231.scope .user .power .«终止协议» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InstantServices
