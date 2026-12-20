import Lean4Terms.Corporations.ByteDance.Lark.US.UserServices.Effective20260122H31116d90.Agreement
import Lean4Terms.Corporations.ByteDance.Lark.US.CustomerServices.Effective20260122Hf903186f.Agreement

namespace Lean4Terms.Analysis.ByteDance.LarkRoles
open Lean4Terms.Agreements
open Lean4Terms.Corporations.ByteDance.Lark.US.UserServices.Effective20260122H31116d90
  (paragraph_6635 paragraph_27877 paragraph_27996 paragraph_28888 paragraph_30525
   paragraph_25751)
open Lean4Terms.Corporations.ByteDance.Lark.US.CustomerServices.Effective20260122Hf903186f
  (paragraph_3527 paragraph_2649 paragraph_42202 paragraph_41388 paragraph_42734
   paragraph_44371 paragraph_34731)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The same person, workplace and organization are considered in both
    texts. A personal email sign-up is an example, not an extra premise. -/
theorem matchingRoles (s : Evidence) :
    paragraph_6635.scope .user .effect .«成为客户» s =
      paragraph_3527.scope .user .effect .«成为客户» s ∧
    paragraph_3527.scope .user .effect .«成为客户» s =
      paragraph_6635.scope .user .effect .«不再为个人或授权用户» s := ⟨rfl, rfl⟩

theorem possibleOverlap :
    let own := observe [.«创建工作区», .«建立组织»] [.«代表组织订阅», .«组织域名邮箱注册»]
    let delegated := observe [.«创建工作区», .«建立组织», .«代表组织订阅»] []
    let incomplete := observe [.«创建工作区»] [.«建立组织»]
    paragraph_6635.scope .user .effect .«成为客户» own = .yes ∧
    paragraph_2649.scope .organization .effect .«组织为客户» own = .no ∧
    paragraph_6635.scope .user .effect .«成为客户» delegated = .yes ∧
    paragraph_2649.scope .organization .effect .«组织为客户» delegated = .yes ∧
    paragraph_3527.scope .user .effect .«成为客户» incomplete = .no := by decide +kernel

/-- Proposed clarification. Apply the organizational rule first.
    A corporate email alone can now displace the individual designation. -/
def individualCustomer (s : Evidence) :=
  both (paragraph_6635.scope .user .effect .«成为客户» s)
    (invert (paragraph_2649.scope .organization .effect .«组织为客户» s))

def setup (rep domain : Truth) : Evidence
  | .«创建工作区» | .«建立组织» => .yes
  | .«代表组织订阅» => rep
  | .«组织域名邮箱注册» => domain
  | _ => .unknown

theorem narrowingCost (rep domain : Truth) :
    individualCustomer (setup rep domain) = invert (either rep domain) := by
  cases rep <;> cases domain <;> decide +kernel

/-- In the user terms the customer is the other party served with notice.
    In the customer terms that same recipient is the subscribing user. -/
theorem noticeRecipient (s : Evidence) :
    paragraph_27877.scope .provider .duty .«通知客户用户条款重大变更» s =
    paragraph_42202.scope .provider .duty .«通知客户用户条款重大变更» s := rfl

theorem noticeLayers :
    let individual := observe [.«用户条款重大变更», .«用户条款相关变更»,
      .«客户条款重大变更», .«新版生效后继续使用», .«个人用户»] [.«有授权用户», .«收到更新通知»]
    let member := observe [.«有授权用户», .«用户条款相关变更», .«用户条款重大变更»] []
    paragraph_27877.scope .provider .duty .«通知客户用户条款重大变更» individual = .yes ∧
    paragraph_42202.scope .user .duty .«通知授权用户相关变化» individual = .no ∧
    paragraph_42202.scope .user .duty .«通知授权用户相关变化» member = .yes ∧
    paragraph_41388.scope .provider .effort .«商业合理努力向客户合理通知» individual = .yes ∧
    paragraph_27996.scope .user .effect .«受新版约束» individual = .yes ∧
    paragraph_27996.scope .user .duty .«再次查看条款» individual = .no := by decide +kernel

/-- Consultation and the contract deadline are separate queries. The model
    does not equate a calendar year with 365 days or decide enforceability. -/
theorem sameProcess (s : Evidence) :
    paragraph_28888.scope .parties .permission .«提起诉讼» s =
      paragraph_42734.scope .parties .permission .«提起诉讼» s ∧
    paragraph_30525.scope .parties .duty .«事件或事实发生起一年内启动程序» s =
      paragraph_44371.scope .parties .duty .«事件或事实发生起一年内启动程序» s := ⟨rfl, rfl⟩

theorem earlierTrigger :
    let timely := observe [.«非正式程序已进行», .«争议未解决», .«答复后三十日期满»]
      [.«六十日答复期满»]
    let late := observe [.«非正式程序已进行», .«争议未解决», .«六十日答复期满»,
      .«事实发生已逾十二个月»] [.«答复后三十日期满», .«法律禁止限制»]
    paragraph_28888.scope .parties .permission .«提起诉讼» timely = .yes ∧
    paragraph_42734.scope .parties .permission .«提起诉讼» late = .yes ∧
    paragraph_34731.scope .user .ban .«提出相关请求» late = .yes := by decide +kernel

theorem distinctCeilings :
    let s := observe [.«法律允许», .«条款或服务所涉责任», .«条款所涉责任»] [.«法律禁止限制»]
    paragraph_25751.scope .group .effect .«累计上限取一百美元与过去十二个月实付较高额» s = .yes ∧
    paragraph_34731.scope .group .effect .«总责任限当期实付内的直接损失» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.ByteDance.LarkRoles
