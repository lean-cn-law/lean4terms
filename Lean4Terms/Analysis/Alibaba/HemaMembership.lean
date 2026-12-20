import Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaMembership
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem quickLogin :
    let s0 := observe [.«通过盒马认可快捷方式登录», .«同意盒马协议», .«首次经支持方式登录»] []
    paragraph_256.scope .provider .effect .«使用所填或授权要素对应淘宝账户最终登录使用» s0 = .yes ∧
    paragraph_256.scope .user .effect .«视为接受四份关联协议» s0 = .yes ∧
    paragraph_2105.scope .user .effect .«获得标识盒马用户的账户» s0 = .yes ∧
    paragraph_1715.scope .user .effect .«成为盒马会员» s0 = .unknown := by
  decide +kernel

theorem paidMembership :
    let s0 := observe [.«拟开通盒马X会员»] []
    let s1 := observe [.«拟对会员服务额外收费»] []
    paragraph_1892.scope .user .duty .«先成为会员并支付开通费与关联方签约» s0 = .yes ∧
    paragraph_1892.scope .provider .duty .«收费实施前提前公示并取得用户同意» s0 = .unknown ∧
    paragraph_1892.scope .provider .duty .«收费实施前提前公示并取得用户同意» s1 = .yes := by
  decide +kernel

theorem doubleAccount :
    let s0 := observe [.«登录多个账户», .«能合理解释相关操作»] []
    let s1 := observe [.«登录多个账户»] [.«能合理解释相关操作»]
    let s2 := observe [.«原号停用致无法登录», .«本人号码下绑定他人账户»] []
    paragraph_2248.scope .provider .power .«质疑身份真实性及开户动机» s0 = .yes ∧
    paragraph_2248.scope .provider .effect .«终止对相关账户服务» s0 = .no ∧
    paragraph_3449.scope .provider .effect .«判为异常账户» s0 = .unknown ∧
    paragraph_2248.scope .provider .effect .«终止对相关账户服务» s1 = .yes ∧
    paragraph_3738.scope .user .permission .«经淘宝登录问题入口请求改号» s2 = .yes ∧
    paragraph_3815.scope .user .permission .«经淘宝登录问题入口申请解绑» s2 = .yes ∧
    paragraph_2429.scope .user .effect .«所有盒马渠道均不能登录及接受服务» s2 = .unknown := by
  decide +kernel

theorem differentCauses :
    let s0 := observe [.«已判定异常账户», .«任一盒马渠道已判定异常», .«发生缺货», .«已下单»] []
    paragraph_3449.scope .provider .power .«注销异常账户» s0 = .yes ∧
    paragraph_2429.scope .user .effect .«所有盒马渠道均不能登录及接受服务» s0 = .yes ∧
    paragraph_4724.scope .group .duty .«配送前通知再取消相应部分订单» s0 = .yes ∧
    paragraph_4724.scope .user .power .«自行取消订单» s0 = .yes ∧
    paragraph_3948.scope .provider .effect .«清零未消费礼品卡余额或优惠券等» s0 .directClearance = .unknown := by
  decide +kernel

theorem preExit :
    let s0 := observe [.«拟提交注销申请», .«提交盒马注销申请», .«仍有未消费资产等权益», .«已按要求确认清结»] [.«盒马服务注销完成»]
    let s1 := observe [.«已注销后再次注册或登录», .«相同手机号»] []
    paragraph_3948.scope .user .duty .«确认无未完结订单及未消费资产等权益» s0 = .yes ∧
    paragraph_3948.scope .provider .possibility .«视为放弃有关权益» s0 .uncheckedExit = .no ∧
    paragraph_3948.scope .provider .possibility .«视为放弃有关权益» s0 .remainingInterests = .yes ∧
    paragraph_3948.scope .provider .effect .«清零未消费礼品卡余额或优惠券等» s0 .directClearance = .no ∧
    paragraph_4064.scope .user .effect .«不再判为新用户且不享受新用户权益» s1 = .yes := by
  decide +kernel

theorem contentRights :
    let s0 := observe [.«盒马或其关联公司», .«提供发布或服务中形成», .«非个人信息», .«法定保护期内», .«上传提交存储或发布内容»] []
    let s1 := observe [.«盒马或其关联公司», .«提供发布或服务中形成», .«法定保护期内»] [.«非个人信息»]
    paragraph_5810.scope .user .effect .«用户或原著作权人保有知识产权» s0 = .yes ∧
    paragraph_5964.scope .group .permission .«再许可第三方» s0 = .yes ∧
    paragraph_5964.scope .group .permission .«以自身名义对侵权取证诉讼» s0 = .yes ∧
    paragraph_5964.scope .group .permission .«再许可第三方» s1 = .no := by
  decide +kernel

theorem automatedAccess :
    let s0 := observe [.«第三方智能体或自动化程序», .«盒马事先明确书面许可»] [.«完成必要安全合规评估»]
    let s1 := observe [.«第三方智能体或自动化程序», .«盒马事先明确书面许可», .«完成必要安全合规评估», .«触发校验»] []
    paragraph_6664.scope .external .ban .«访问调用或操作产品服务含登录交易售后经营» s0 = .yes ∧
    paragraph_6664.scope .external .ban .«访问调用或操作产品服务含登录交易售后经营» s1 = .no ∧
    paragraph_6664.scope .external .permission .«访问调用或操作产品服务含登录交易售后经营» s1 = .unknown ∧
    paragraph_6664.scope .external .ban .«隐匿或伪装身份授权» s1 = .yes ∧
    paragraph_6664.scope .external .duty .«如实配合安全校验» s1 = .yes := by
  decide +kernel

theorem actualSupport :
    let s0 := observe [.«因使用发生争议», .«新增第三方服务»] [.«用户事先授权»]
    paragraph_8087.scope .provider .duty .«提供第三方服务的使用授权保证及支持» s0 = .yes ∧
    paragraph_8087.scope .provider .duty .«提供必要协助» s0 = .yes ∧
    paragraph_8266.scope .parties .effect .«新增服务同样适用本条» s0 = .no := by
  decide +kernel

theorem differentCompanies :
    let s0 := observe [.«具体订单买卖合同争议», .«主体变更或增加», .«变更不常见»] [.«不影响用户协议权益»]
    let s1 := observe [.«主体变更或增加», .«变更不常见», .«不影响用户协议权益»] []
    paragraph_9166.scope .group .effect .«具体销售子分公司关联方被许可人或商家作为当事人沟通解决» s0 = .yes ∧
    paragraph_9791.scope .provider .effect .«不另行通知» s0 = .no ∧
    paragraph_9791.scope .provider .effect .«不另行通知» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HemaMembership
