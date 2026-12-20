import Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a.Agreement

namespace Lean4Terms.Analysis.Alibaba.XianyuCommunity
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem operationAndAi :
    let s0 := observe [.«已开放特色服务类别», .«完成必要认证», .«商业化用途»] [.«闲鱼事先书面许可»]
    let s1 := observe [.«已开放特色服务类别», .«完成必要认证», .«商业化用途», .«闲鱼事先书面许可»] []
    let s2 := observe [.«已开放特色服务类别», .«约定场景外用途»] [.«完成必要认证», .«闲鱼事先书面许可»]
    paragraph_3957.scope .user .permission .«开展相关运营» s0 = .yes ∧
    paragraph_7132.scope .user .ban .«商业化使用闲鱼智能输出» s0 = .yes ∧
    paragraph_3957.scope .user .permission .«开展相关运营» s1 = .yes ∧
    paragraph_7132.scope .user .ban .«商业化使用闲鱼智能输出» s1 = .no ∧
    paragraph_7132.scope .user .permission .«商业化使用闲鱼智能输出» s1 = .unknown ∧
    paragraph_3957.scope .user .permission .«开展相关运营» s2 = .no ∧
    paragraph_7132.scope .user .ban .«超场景使用闲鱼智能输出» s2 = .yes := by
  decide +kernel

theorem unsettledFunds :
    let s0 := observe [.«已按约通知支付机构打款», .«本协议有效期内», .«依约收到浙江闲鱼指示»] [.«已实际结算或提现到用户支付账户»]
    let s1 := observe [.«已按约通知支付机构打款», .«已实际结算或提现到用户支付账户», .«依约收到浙江闲鱼指示»] [.«本协议有效期内»]
    paragraph_1260.scope .user .effect .«处于待结算状态» s0 = .yes ∧
    paragraph_13758.scope .external .permission .«止付支付账户余额及待结算款» s0 = .yes ∧
    paragraph_13758.scope .external .duty .«止付支付账户余额及待结算款» s0 = .unknown ∧
    paragraph_1260.scope .user .effect .«处于待结算状态» s1 = .no ∧
    paragraph_13758.scope .external .permission .«止付支付账户余额及待结算款» s1 = .no := by
  decide +kernel

theorem paymentChannel :
    let s0 := observe [.«按指示完成绑定», .«微信小程序»] []
    let s1 := observe [.«按指示完成绑定»] [.«微信小程序»]
    paragraph_5382.scope .user .permission .«使用所绑支付宝账号付款» s0 = .no ∧
    paragraph_5382.scope .user .permission .«使用所绑支付宝账号付款» s1 = .yes := by
  decide +kernel

theorem paymentRisk :
    let s0 := observe [.«危及他人账户安全风险»] []
    let s1 := observe [.«支付宝收到相应风险信息»] []
    paragraph_10740.scope .provider .duty .«依法按风险程度传递相应信息» s0 = .yes ∧
    paragraph_10740.scope .external .power .«自行决定取消收款止付等措施» s0 = .unknown ∧
    paragraph_10740.scope .external .power .«自行决定取消收款止付等措施» s1 = .yes ∧
    paragraph_10740.scope .external .duty .«自行决定取消收款止付等措施» s1 = .unknown ∧
    paragraph_13758.scope .external .permission .«止付支付账户余额及待结算款» s1 = .unknown := by
  decide +kernel

theorem adjudicationAndOutput :
    let s0 := observe [.«依规则使用调处», .«已作调处决定», .«对调处决定不满», .«无人干预自动生成»] [.«外部途径已获终局决定»]
    let s1 := observe [.«无人干预自动生成»] []
    paragraph_6369.scope .provider .possibility .«引入人工智能参与判定» s0 = .yes ∧
    paragraph_6369.scope .user .duty .«先履行调处决定» s0 = .yes ∧
    paragraph_7506.scope .provider .effect .«不代表平台真实意思且不构成有约束力要约承诺» s0 = .yes ∧
    paragraph_6369.scope .user .duty .«先履行调处决定» s1 = .unknown := by
  decide +kernel

theorem nonDisclosure :
    let s0 := observe [.«协议终止», .«信息留存平台», .«存续期间订单», .«相对方要求继续履行»] [.«法律另有明确规定»]
    let s1 := observe [.«协议终止», .«信息留存平台», .«法律允许»] []
    paragraph_12799.scope .provider .noDuty .«向用户或其指定方披露账户信息» s0 = .yes ∧
    paragraph_12886.scope .provider .permission .«继续保存第五条信息» s0 = .unknown ∧
    paragraph_12950.scope .user .duty .«继续履行协议及订单» s0 = .yes ∧
    paragraph_12886.scope .provider .permission .«继续保存第五条信息» s1 = .yes := by
  decide +kernel

theorem differentMarkets :
    let s0 := observe [.«美国», .«已认定境外用户»] [.«地区实际开放»]
    let s1 := observe [.«境外手机号注册», .«绑定境内手机号且未认证境外身份»] []
    paragraph_13308.scope .provider .priority .«境外版取代大陆版» s0 = .yes ∧
    paragraph_13308.scope .provider .effect .«不面向该地提供相关服务» s0 = .yes ∧
    paragraph_13308.scope .provider .effect .«由境外主体独立提供服务» s0 = .no ∧
    paragraph_13308.scope .provider .power .«按所列线索识别为境外用户» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.XianyuCommunity
