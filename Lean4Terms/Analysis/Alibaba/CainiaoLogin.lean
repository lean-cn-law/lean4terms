import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoLogin
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1
  (paragraph_4064 paragraph_4194 paragraph_7939 paragraph_7623 paragraph_9558
   paragraph_8209 paragraph_8319 paragraph_6056 paragraph_6362)
open Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c
  (paragraph_13842 paragraph_27218 paragraph_28877 paragraph_26806 paragraph_26684
   paragraph_39650 paragraph_30069 paragraph_29564 paragraph_30679 paragraph_25378
   paragraph_15904)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Align these predicates only for the specific comparison. An unexpired
    service need not always be an ongoing activity. A missing verification
    means non-compliance with an applicable requirement, not absence of a log. -/
def inactivity (failed idle live : Truth) : Evidence
  | .«未按约实名认证或资质认证» | .«未遵第四点五认证要求» => failed
  | .«连续六个月未登录任何菜鸟用户端» | .«连续六个月未登录菜鸟服务» => idle
  | .«有未到期有效业务» | .«账号下有在办业务» => live
  | _ => .unknown

def powers (failed idle live : Truth) :=
  let s := inactivity failed idle live
  (paragraph_4064.scope .provider .power .«回收账号» s,
   paragraph_13842.scope .provider .power .«取消账号» s)

theorem differentConnectives (failed idle live : Truth) :
    let p := powers failed idle live
    (p.1 = .yes ↔ failed = .yes ∧ idle = .yes ∧ live = .no) ∧
    (p.2 = .yes ↔ failed = .yes ∨ (idle = .yes ∧ live = .no)) ∧
    (p.1 = .yes → p.2 = .yes) := by
  cases failed <;> cases idle <;> cases live <;> decide +kernel

theorem controls :
    powers .yes .no .yes = (.no, .yes) ∧
    powers .no .yes .no = (.no, .yes) ∧
    powers .yes .yes .no = (.yes, .yes) ∧
    powers .unknown .yes .yes = (.no, .unknown) ∧
    powers .yes .unknown .no = (.unknown, .yes) ∧
    powers .no .no .no = (.no, .no) := by decide +kernel

/-- A proposed change to the inactive-account cancellation route only. A
    fallback to resolve live business must be independently available. -/
def preserveRoute (failed idle live fallback : Truth) :=
  let p := powers failed idle live
  let ok := either (invert live) fallback
  (both p.1 ok, both p.2 ok)

theorem limitedChange (failed idle live fallback : Truth) :
    let p := preserveRoute failed idle live fallback
    p.1 = (powers failed idle live).1 ∧
    (p.2 = .yes → (powers failed idle live).2 = .yes) ∧
    (live = .yes → p.2 = .yes → fallback = .yes) ∧
    (live = .no → p.2 = (powers failed idle live).2) := by
  cases failed <;> cases idle <;> cases live <;> cases fallback <;> decide +kernel

theorem separateSuspension :
    let s := observe [.«法律允许»] []
    preserveRoute .yes .no .yes .no = (.no, .no) ∧
    preserveRoute .yes .no .yes .unknown = (.no, .unknown) ∧
    preserveRoute .yes .no .yes .yes = (.no, .yes) ∧
    preserveRoute .yes .no .unknown .no = (.no, .unknown) ∧
    paragraph_27218.scope .provider .power .«随时因任何理由暂停或终止或促成暂停终止全部或部分服务» s = .yes := by
  decide +kernel

theorem displacedReference :
    let s := observe [.«依不活跃规则已回收», .«依据第四点四已取消»]
      [.«申请注销», .«依据第五点四被回收»]
    paragraph_4064.scope .user .effect .«无法登录且相关服务同步终止» s = .yes ∧
    paragraph_13842.scope .user .effect .«无法登录且相关服务同步终止» s = .yes ∧
    paragraph_4194.scope .provider .duty .«进行账号核查及身份核验» s = .no ∧
    paragraph_7939.scope .provider .power .«通知终止协议» s .printedReference = .no ∧
    paragraph_7939.scope .provider .power .«通知终止协议» s .currentParagraph = .yes ∧
    paragraph_28877.scope .provider .power .«依第十二条通知立即终止协议并要求赔偿损失» s = .yes := by
  decide +kernel

theorem decline :
    let s := observe [.«变更生效前», .«停止使用», .«停止使用账号», .«明确拒绝变更»,
      .«电子书面通知», .«发送成功»] [.«书面表示», .«电子通知已交付»]
    paragraph_7623.scope .user .power .«终止协议» s = .yes ∧
    paragraph_26806.scope .user .power .«终止协议» s = .no ∧
    paragraph_26684.scope .user .power .«终止协议» s = .unknown ∧
    paragraph_9558.scope .provider .effect .«视为送达» s = .yes ∧
    paragraph_39650.scope .provider .effect .«视为送达» s = .no := by decide +kernel

theorem pendingTransaction :
    let s := observe [.«未遵第四点五认证要求», .«账号下有在办业务», .«依据第四点四已取消»,
      .«终止前交易», .«依第八点四终止», .«协议终止», .«对方愿继续交易»,
      .«存续期内交易», .«对方要求继续履行»] [.«法律明确要求»]
    paragraph_13842.scope .provider .power .«取消账号» s = .yes ∧
    paragraph_13842.scope .user .effect .«无法登录且相关服务同步终止» s = .yes ∧
    paragraph_28877.scope .provider .power .«依第十二条通知立即终止协议并要求赔偿损失» s = .yes ∧
    paragraph_30069.scope .provider .power .«立即冻结账号» s = .yes ∧
    paragraph_29564.scope .user .duty .«继续履行协议和交易» s = .yes ∧
    paragraph_8209.scope .user .duty .«继续履行协议和交易» s = .yes ∧
    paragraph_8319.scope .provider .noDuty .«向用户或指定方披露账号内信息» s = .yes ∧
    paragraph_30679.scope .provider .noDuty .«向用户或指定方披露账号内信息» s = .yes := by decide +kernel

theorem separateGrants :
    let s := observe [.«使用服务», .«注册或使用中提供形成», .«在法律保护期内»,
      .«属于菜鸟阿里淘宝经营者或支付宝», .«为提供菜鸟服务»] [.«属于非个人信息»]
    paragraph_6056.scope .provider .permission .«按适用隐私规则收用共享存储保护个人信息» s = .yes ∧
    paragraph_6362.scope .group .permission .«取得免费全球排他使用许可» s = .no ∧
    paragraph_25378.scope .provider .permission .«取得免费全球可再许可使用权» s = .yes ∧
    paragraph_25378.scope .provider .permission .«取得免费全球排他使用许可» s = .unknown ∧
    paragraph_15904.scope .user .ban .«转让或分许可» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.CainiaoLogin
