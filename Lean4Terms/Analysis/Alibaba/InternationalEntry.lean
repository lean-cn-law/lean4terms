import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Terms.Effective20260317H35fa2155.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalEntry
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f
  (paragraph_9115 paragraph_4776 paragraph_17154)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Terms.Effective20260317H35fa2155
  (paragraph_25496 paragraph_24278 paragraph_3275 paragraph_17283 paragraph_8787
   paragraph_3917 paragraph_11395)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014
  (paragraph_37967 paragraph_38146 paragraph_10206 paragraph_34222 paragraph_16437
   paragraph_15827)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2
  (paragraph_7517 paragraph_9727 paragraph_10599)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656
  (paragraph_3810 paragraph_14170)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One professional identity, separate purpose, no inference from the UI. -/
theorem ownUse :
    let s := observe [.«注册会员», .«公司目的», .«公司或公司代表», .«商业用途», .«最终用户»,
      .«自然人会员», .«完成注册», .«点击同意», .«拟完成购买», .«违反转售资格取得商品»] [.«已激活账户»]
    paragraph_9115.scope .user .ban .«使用网站服务» s = .no ∧
    paragraph_25496.scope .user .ban .«使用网站服务» s = .yes ∧
    paragraph_24278.scope .user .effect .«构成重大违约» s = .yes ∧
    paragraph_37967.scope .user .duty .«确认非工业职业个人自用最终用户» s = .yes ∧
    paragraph_38146.scope .provider .noDuty .«独立认定监控核实身份用途» s = .yes ∧
    paragraph_7517.scope .user .ban .«访问使用网站服务» s = .no ∧
    paragraph_9727.scope .user .effect .«同意会员使用上架隐私各条款» s = .yes ∧
    paragraph_9727.scope .parties .effect .«免费会员协议尚不生效» s = .yes := by decide +kernel

def ban (w r : Bool) (v : Reading) : Truth :=
  let s : Evidence := fun
    | .«以批发商身份使用» => if w then .yes else .no
    | .«以转售商身份使用» => if r then .yes else .no
    | _ => .unknown
  paragraph_3275.scope .user .ban .«访问使用网站服务» s v

theorem credentials (w r : Bool) :
    (ban w r .wholesaleAndResale ≠ ban w r .wholesaleOrResale ↔ w ≠ r) ∧
    (let s := observe [.«自然人会员», .«注册会员», .«消费者», .«最终用户»]
        [.«商业用途», .«以批发商身份使用», .«以转售商身份使用»]
     paragraph_10206.scope .user .ban .«接受条款» s .wholesaleOrResale = .yes ∧
     paragraph_17283.scope .user .duty .«保证为批发或转售商且非最终自用者» s = .yes ∧
     paragraph_34222.scope .user .ban .«使用网站服务» s = .yes ∧
     paragraph_7517.scope .user .ban .«访问使用网站服务» s = .yes ∧
     paragraph_9115.scope .user .ban .«个人消费或个人用途使用» s = .yes) := by
  cases w <;> cases r <;> decide +kernel

def automatic (written checked : Bool) (r : Reading) : Truth :=
  let s : Evidence := fun
    | .«第三方智能体或自动化程序» => .yes
    | .«事先明确书面许可» => if written then .yes else .no
    | .«完成必要安全合规评估» => if checked then .yes else .no
    | _ => .unknown
  paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s r

theorem channel (written checked : Bool) :
    (automatic written checked .bothChecks ≠ automatic written checked .eachMissingOnly ↔
      written ≠ checked) ∧
    (let s := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«触发安全校验»]
        [.«完成必要安全合规评估», .«书面许可检索»]
     paragraph_16437.scope .external .duty .«如实响应配合» s = .yes ∧
     paragraph_4776.scope .external .ban .«访问调用或操作平台产品服务» s = .yes ∧
     paragraph_8787.scope .user .ban .«系统检索建库» s = .yes ∧
     paragraph_15827.scope .user .ban .«系统检索建库» s = .yes) := by
  cases written <;> cases checked <;> decide +kernel

theorem versions :
    let s := observe [.«已公告修订», .«达到公示指定日期», .«继续使用», .«重大变更», .«译文歧义»]
      [.«公示已满七天»]
    paragraph_3810.scope .user .effect .«视为接受修订» s = .yes ∧
    paragraph_3810.scope .parties .effect .«修订生效» s = .no ∧
    paragraph_10599.scope .parties .effect .«公布即生效» s = .yes ∧
    paragraph_10599.scope .provider .noDuty .«公告外主动通知» s = .yes ∧
    paragraph_14170.scope .parties .priority .«英文规则优先» s = .unknown ∧
    paragraph_17154.scope .parties .priority .«英文规则优先» s = .yes ∧
    paragraph_3917.scope .provider .duty .«在站公布通知» s = .yes ∧
    paragraph_11395.scope .parties .priority .«原语言内容优先» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.InternationalEntry
