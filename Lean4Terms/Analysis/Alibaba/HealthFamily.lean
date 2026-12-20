import Lean4Terms.Corporations.Alibaba.AliHealth.CN.FamilyCard.Effective20261029H8ef05ce0.Agreement

namespace Lean4Terms.Analysis.Alibaba.HealthFamily
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliHealth.CN.FamilyCard.Effective20261029H8ef05ce0

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem dualRegistration :
    let s0 := observe [.«为开通及完整使用», .«使用全家卡», .«违反平台协议或有效规则», .«因此任一平台账号冻结关闭或停服»] []
    paragraph_2315.scope .user .duty .«注册淘宝及闪购两个平台» s0 = .yes ∧
    paragraph_2315.scope .user .duty .«遵守淘宝及闪购用户协议» s0 = .yes ∧
    paragraph_2315.scope .user .effect .«无法使用相关会员权益» s0 = .yes ∧
    paragraph_2315.scope .user .ban .«据此要求赔偿补偿或退款» s0 = .unknown := by
  decide +kernel

theorem trialAndAcceptance :
    let s0 := observe [.«试用用户», .«实际开始使用全家卡权益»] [.«具体服务另有说明»]
    paragraph_289.scope .user .effect .«视为阅读理解并全盘接受达成合意且成为会员» s0 = .yes ∧
    paragraph_8247.scope .user .power .«随时通过账户选择试期满不转会员» s0 = .yes ∧
    paragraph_8247.scope .parties .effect .«试用临时服务受本协议约束» s0 = .yes := by
  decide +kernel

theorem twoPermissions :
    let s0 := observe [.«主卡已邀请», .«成员已确认», .«明确允许绑定家庭共享», .«主卡账户»] []
    let s1 := observe [.«绑定家庭成员账户», .«指定交易场景»] [.«主卡账户»]
    paragraph_1593.scope .user .effect .«受邀成员确认后绑定为家庭账户» s0 = .yes ∧
    paragraph_5060.scope .user .ban .«非本人使用会员权益» s0 = .no ∧
    paragraph_5512.scope .user .ban .«转让转移或出借会员服务权益» s0 = .yes ∧
    paragraph_1438.scope .user .permission .«抵扣符合条件商品价款» s0 = .unknown ∧
    paragraph_1438.scope .user .permission .«抵扣符合条件商品价款» s1 = .no := by
  decide +kernel

theorem privacyRoute :
    let s0 := observe [.«不希望第三方获得信息», .«已取消本条授权», .«超声明目的收集使用»] []
    let s1 := observe [.«收到第三方停止通知»] []
    paragraph_4611.scope .user .permission .«停止使用第三方服务» s0 = .yes ∧
    paragraph_4611.scope .provider .duty .«停止向第三方传递信息» s0 = .unknown ∧
    paragraph_7659.scope .provider .effect .«终止相关服务» s0 = .yes ∧
    paragraph_7797.scope .provider .duty .«再次告知并征同意» s0 = .yes ∧
    paragraph_4611.scope .provider .duty .«停止向第三方传递信息» s1 = .yes := by
  decide +kernel

theorem threeDifferentCharges :
    let s0 := observe [.«已付会员费», .«业务发展调整等无法继续服务», .«供方自身原因无法续供»] []
    let s1 := observe [.«调价生效后续费», .«拟收增值服务费»] []
    paragraph_2508.scope .provider .effect .«不支持退会员费» s0 = .yes ∧
    paragraph_6859.scope .provider .duty .«至少提前三十天通知终止协议» s0 = .yes ∧
    paragraph_6859.scope .provider .duty .«依已核销权益及剩余期限按比例退款» s0 = .yes ∧
    paragraph_7412.scope .provider .effect .«最高赔偿不超实际收取相关服务费总额» s0 = .unknown ∧
    paragraph_2828.scope .user .duty .«按调整后有效标准支付» s1 = .yes ∧
    paragraph_2828.scope .provider .duty .«收费前适当通知具体标准» s1 = .yes := by
  decide +kernel

theorem distinctGrounds :
    let s0 := observe [.«导致会员服务停止», .«淘宝依约注销账户终止资格»] [.«闪购依约注销账户终止资格», .«全家卡退卡规则另有说明»]
    let s1 := observe [.«导致会员服务停止», .«闪购依约注销账户终止资格», .«全家卡退卡规则另有说明»] []
    let s2 := observe [.«导致会员服务停止», .«闪购依约注销账户终止资格»] []
    paragraph_6590.scope .user .ban .«要求退部分或全部会费» s0 = .yes ∧
    paragraph_6634.scope .user .ban .«要求退部分或全部会费» s0 = .no ∧
    paragraph_6634.scope .user .ban .«要求退部分或全部会费» s1 = .no ∧
    paragraph_6634.scope .user .ban .«要求退部分或全部会费» s2 = .unknown := by
  decide +kernel

theorem suspicionAndConduct :
    let s0 := observe [.«合理怀疑不当使用服务»] [.«实际不当使用»]
    let s1 := observe [.«合理怀疑非个人消费使用»] []
    paragraph_5512.scope .provider .effect .«取消资格并回收已发权益» s0 = .yes ∧
    paragraph_5512.scope .user .liability .«承担不当使用行为和后果» s0 = .no ∧
    paragraph_5512.scope .provider .power .«追偿» s0 = .unknown ∧
    paragraph_5756.scope .provider .possibility .«拒绝开通或停终服务或全部部分取消暂停权益» s1 = .yes ∧
    paragraph_5512.scope .provider .effect .«取消资格并回收已发权益» s1 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HealthFamily
