import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoPlatform
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem transferNeedsProcedure :
    let s0 := observe [.«司法裁定»] [.«符合转让流程»]
    let s1 := observe [.«司法裁定», .«符合转让流程»] []
    let s2 := observe [.«符合转让流程»] [.«司法裁定», .«法律明文允许»]
    paragraph_2442.scope .user .permission .«转让账户» s0 = .no ∧
    paragraph_2442.scope .user .ban .«转让账户» s0 = .yes ∧
    paragraph_2442.scope .user .permission .«转让账户» s1 = .yes ∧
    paragraph_2442.scope .user .ban .«转让账户» s1 = .no ∧
    paragraph_2442.scope .user .permission .«转让账户» s2 = .unknown ∧
    paragraph_2442.scope .user .ban .«转让账户» s2 = .unknown := by
  decide +kernel

theorem idleIsNotRecovery :
    let s0 := observe [.«未绑定实名支付宝», .«连续六个月未登录任一阿里平台», .«无未到期有效业务»] []
    let s1 := observe [.«未绑定实名支付宝», .«无未到期有效业务», .«会员名被回收»] [.«连续六个月未登录任一阿里平台», .«实际回收账户»]
    let s2 := observe [.«实际回收账户», .«依协议实际回收账户»] []
    paragraph_2671.scope .provider .power .«回收账户» s0 = .yes ∧
    paragraph_2671.scope .provider .effect .«不能再登录任一阿里平台» s0 = .unknown ∧
    paragraph_11866.scope .provider .power .«通知终止协议» s0 = .unknown ∧
    paragraph_2671.scope .provider .power .«回收账户» s1 = .no ∧
    paragraph_2671.scope .provider .effect .«不能再登录任一阿里平台» s1 = .no ∧
    paragraph_2921.scope .provider .effect .«保留邮箱手机号登录与服务使用» s1 = .yes ∧
    paragraph_2671.scope .provider .effect .«不能再登录任一阿里平台» s2 = .yes ∧
    paragraph_11866.scope .provider .power .«通知终止协议» s2 = .yes ∧
    paragraph_11866.scope .provider .duty .«通知终止协议» s2 = .unknown := by
  decide +kernel

theorem closeAndRefund :
    let s0 := observe [.«发现交易行为或订单违规», .«出现交易行为或订单违规», .«已支付»] []
    let s1 := observe [.«平台已关闭订单», .«出现交易行为或订单违规», .«平台已按本条关闭订单», .«已支付», .«规则另有明确约定»] []
    let s2 := observe [.«平台已按本条关闭订单», .«已支付»] [.«规则另有明确约定»]
    paragraph_4290.scope .provider .power .«依规则关闭订单» s0 = .yes ∧
    paragraph_4290.scope .parties .effect .«订单自动解除与权义终止» s0 = .unknown ∧
    paragraph_4290.scope .provider .effect .«款项原路退回» s0 = .unknown ∧
    paragraph_4290.scope .parties .effect .«订单自动解除与权义终止» s1 = .yes ∧
    paragraph_4290.scope .provider .effect .«款项原路退回» s1 = .no ∧
    paragraph_4290.scope .provider .effect .«款项原路退回» s2 = .yes := by
  decide +kernel

theorem competingProcesses :
    let s0 := observe [.«调处决定前», .«选择行政投诉»] []
    let s1 := observe [.«已作调处决定», .«对调处决定不满», .«选择行政投诉»] [.«调处决定前», .«外部途径已获终局决定»]
    let s2 := observe [.«已作调处决定», .«对调处决定不满», .«外部途径已获终局决定»] []
    paragraph_5724.scope .user .permission .«中止平台调处» s0 = .yes ∧
    paragraph_5724.scope .user .permission .«中止平台调处» s1 = .no ∧
    paragraph_5935.scope .user .permission .«另选所列外部途径» s1 = .yes ∧
    paragraph_5935.scope .user .duty .«先履行调处决定» s1 = .yes ∧
    paragraph_5935.scope .user .duty .«先履行调处决定» s2 = .no := by
  decide +kernel

theorem useWithoutTransfer :
    let s0 := observe [.«非个人信息», .«提供发布或服务中形成», .«法律允许»] [.«另有说明»]
    let s1 := observe [.«提供发布或服务中形成», .«法律允许»] [.«非个人信息», .«另有说明»]
    paragraph_8391.scope .user .effect .«信息权利不因上传发布转移» s0 = .yes ∧
    paragraph_8391.scope .provider .permission .«再许可第三方» s0 = .yes ∧
    paragraph_8391.scope .provider .permission .«以自身名义取证诉讼» s0 = .yes ∧
    paragraph_8391.scope .provider .permission .«再许可第三方» s1 = .no := by
  decide +kernel

theorem informationAnomaly :
    let s0 := observe [.«用户数据异常», .«充分举证»] []
    let s1 := observe [.«用户数据异常», .«充分举证»] [.«合理解释»]
    let s2 := observe [.«用户数据异常», .«充分举证», .«合理解释»] []
    paragraph_8993.scope .user .effect .«被认定违约» s0 .eitherResponseMissing = .unknown ∧
    paragraph_8993.scope .user .effect .«被认定违约» s1 .eitherResponseMissing = .yes ∧
    paragraph_8993.scope .user .effect .«被认定违约» s2 .eitherResponseMissing = .no := by
  decide +kernel

theorem deductionReadings :
    let s0 := observe [.«怠于履行调处决定»] [.«为保护社会公共利益»]
    let s1 := observe [.«怠于履行调处决定», .«为保护社会公共利益»] []
    paragraph_9668.scope .provider .power .«指示支付宝划扣相应款项» s0 .independentGrounds = .yes ∧
    paragraph_9668.scope .provider .power .«指示支付宝划扣相应款项» s0 .publicInterestRequired = .no ∧
    paragraph_9668.scope .provider .power .«指示支付宝划扣相应款项» s0 = .unknown ∧
    paragraph_9668.scope .provider .power .«指示支付宝划扣相应款项» s1 .independentGrounds = .yes ∧
    paragraph_9668.scope .provider .power .«指示支付宝划扣相应款项» s1 .publicInterestRequired = .yes := by
  decide +kernel

theorem outwardAndInward :
    let s0 := observe [.«因严重违约淘宝已终止本协议», .«保护平台秩序和消费者权益»] []
    let s1 := observe [.«相关协议明确关联约定», .«维护平台秩序»] [.«收到指令»]
    paragraph_10079.scope .provider .power .«中止或终止其他协议合作» s0 = .yes ∧
    paragraph_10179.scope .provider .power .«中止或终止本协议» s0 = .unknown ∧
    paragraph_10179.scope .provider .power .«中止或终止本协议» s1 = .no := by
  decide +kernel

theorem opportunity :
    let s0 := observe [.«依约电子书面通知», .«发送成功», .«变更已生效», .«仍不同意变更», .«继续使用»] [.«变更生效前»]
    let s1 := observe [.«明示拒绝变更», .«变更生效前», .«停止使用»] []
    paragraph_10888.scope .provider .effect .«视为平台通知送达» s0 = .yes ∧
    paragraph_10388.scope .user .permission .«向淘宝反馈意见» s0 = .no ∧
    paragraph_10445.scope .user .effect .«视为同意变更» s0 = .yes ∧
    paragraph_10445.scope .user .effect .«变更对本人不生效» s0 = .yes ∧
    paragraph_11609.scope .user .power .«终止协议» s0 = .no ∧
    paragraph_11609.scope .user .power .«终止协议» s1 = .yes := by
  decide +kernel

theorem survivingOrder :
    let s0 := observe [.«协议终止», .«存续期间订单», .«相对方要求继续履行», .«信息留存平台»] [.«法律另有明确规定»]
    let s1 := observe [.«协议终止», .«存续期间订单»] [.«相对方要求继续履行»]
    paragraph_11969.scope .provider .noDuty .«向用户或其指定方披露账户信息» s0 = .yes ∧
    paragraph_12046.scope .provider .permission .«继续保存第五条信息» s0 = .yes ∧
    paragraph_12110.scope .user .duty .«继续履行协议及订单» s0 = .yes ∧
    paragraph_12110.scope .user .liability .«承担由此损失或额外费用» s0 = .yes ∧
    paragraph_12110.scope .user .duty .«继续履行协议及订单» s1 = .no := by
  decide +kernel

theorem territoryException :
    let s0 := observe [.«境外手机号注册», .«实名境内»] []
    let s1 := observe [.«境外手机号注册»] [.«实名境内», .«绑定境内手机号且未认证境外身份»]
    let s2 := observe [.«已认定境外用户»] []
    paragraph_12460.scope .provider .power .«按所列线索识别为境外用户» s0 = .no ∧
    paragraph_12460.scope .provider .priority .«境外版取代大陆版» s0 = .unknown ∧
    paragraph_12460.scope .provider .power .«按所列线索识别为境外用户» s1 = .yes ∧
    paragraph_12460.scope .provider .priority .«境外版取代大陆版» s1 = .unknown ∧
    paragraph_12460.scope .provider .priority .«境外版取代大陆版» s2 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoPlatform
