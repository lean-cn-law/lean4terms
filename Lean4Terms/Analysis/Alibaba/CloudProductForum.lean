import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudProductForum
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_500 paragraph_2838 paragraph_34561 paragraph_36771 paragraph_49783
   paragraph_52912)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_227943 paragraph_3469 paragraph_234028 paragraph_236745 paragraph_229136
   paragraph_230015 paragraph_225446 paragraph_227684 paragraph_1268 paragraph_142301
   paragraph_142711)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
  (paragraph_25692 paragraph_2723)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Resident and registration billing address both in the US. Derive the
    contracting entity first, then the addendum that would be needed for
    advance notice and deferral of a disputed amount. -/
theorem geographicalLimit :
    let home := observe [.«居于美国», .«注册账单地址在美国»]
      [.«居于其他运营地区», .«注册账单地址在其他运营地区»]
    let area : Evidence := fun
      | .«美国公司签约» => paragraph_500.scope .parties .effect .«美国公司签约» home
      | .«新加坡公司签约» => paragraph_500.scope .parties .effect .«新加坡公司签约» home
      | .«购用四项指定产品» => .yes
      | _ => .unknown
    let s : Evidence := fun
      | .«新加坡附录适用» => paragraph_227943.scope .parties .effect .«新加坡附录适用» area
      | .«所引条款暂停或终止指定产品功能» | .«到期日前告知争议费用» | .«合理争议未解决» => .yes
      | .«授权经销分销客户或终端用户» => .no
      | _ => .unknown
    paragraph_3469.scope .parties .effect .«按国际站会员协议确定签约主体» area = .yes ∧
    area .«美国公司签约» = .yes ∧
    s .«新加坡附录适用» = .no ∧
    paragraph_234028.scope .parties .effect .«欧洲附录满足主体条件» area = .no ∧
    paragraph_236745.scope .parties .effect .«澳洲附录满足区域主体条件» area = .no ∧
    paragraph_229136.scope .provider .duty .«事先合理通知» s = .no ∧
    paragraph_230015.scope .user .noDuty .«争议解决前支付合理异议金额» s = .no := by
  decide +kernel

/-- A single merits dispute in the assumed intersection. An identified
    membership agreement may or may not count as an Additional Agreement
    on this particular portion. No rule here chooses a court in practice. -/
theorem sameMerits (additional withinPortion : Truth) :
    let s : Evidence := fun
      | .«条款相关争议含存效终止» | .«附加协议与产品条款冲突» => .yes
      | .«另有附加协议» => additional
      | .«争议部分受该附加协议调整» => withinPortion
      | _ => .unknown
    let b : Binding := ⟨1268, "产品条款", "alibaba-alibabacloud-productterms-us-de6bfc30a5efba85", .yes⟩
    paragraph_2838.scope .parties .effect .«纳入云产品服务条款» s = .yes ∧
    paragraph_34561.scope .parties .effect .«协议及条款构成服务使用完整约定» s = .yes ∧
    paragraph_225446.scope .parties .effect .«产品条款与会员协议定义条款构成完整协议» s = .yes ∧
    paragraph_36771.scope .parties .duty .«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁» s = .yes ∧
    paragraph_227684.scope .parties .effect .«新加坡法院专属管辖» s = .yes ∧
    paragraph_1268.preference .«附加协议仅在所管产品部分优先» s b (actor := .parties) =
      both additional withinPortion ∧
    paragraph_1268.preference .«附加协议仅在所管产品部分优先» s { b with version := "" }
      (actor := .parties) = both (both additional withinPortion) .unknown := by
  cases additional <;> cases withinPortion <;> decide +kernel

/-- Local priority of the product terms over the website is a different
    edge, even if the two arbitration clauses have identical text. -/
theorem noTransitiveShortcut (covered : Truth) :
    let s : Evidence := fun
      | .«与附加协议冲突» | .«限所辖服务部分» | .«网站条款相关争议含存效终止» => .yes
      | .«另有附加协议» => covered
      | _ => .unknown
    let b : Binding := ⟨2723, "网站条款", "alibaba-alibabacloud-websiteterms-us-9d9f7639c17d3db5", .yes⟩
    paragraph_25692.scope .parties .duty .«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁» s = .yes ∧
    paragraph_227684.scope .parties .effect .«新加坡法院专属管辖» s = .yes ∧
    paragraph_2723.preference .«附加协议优先» s b (actor := .parties) = .yes ∧
    paragraph_1268.preference .«附加协议仅在所管产品部分优先» s b (actor := .parties) =
      both covered .unknown := by
  cases covered <;> decide +kernel

/-- Marketplace term first applies to an identified third-party item.
    A dispute with the cloud provider alone is outside the vendor clause. -/
theorem vendor (sameVendor unresolved : Truth) :
    let s : Evidence := fun
      | .«ModelStudio» | .«购买市场第三方推理» | .«购买使用国际市场产品» |
        .«相反条款» | .«与会员协议冲突» => .yes
      | .«与第三方厂商就市场产品争议» => sameVendor
      | .«友好协商未解» => unresolved
      | _ => .unknown
    paragraph_142301.scope .parties .effect .«平台订约主体为开票方» s = .yes ∧
    paragraph_142711.scope .external .duty .«提供其服务技术支持» s = .yes ∧
    paragraph_142301.scope .parties .priority .«会员市场增补优先» s = .yes ∧
    paragraph_49783.scope .parties .priority .«市场增补仅冲突范围优先» s = .yes ∧
    paragraph_52912.scope .user .duty .«提交平台决定» s = both sameVendor unresolved ∧
    paragraph_52912.scope .provider .effect .«决定证据可采相关重要及权重» s = .unknown ∧
    paragraph_36771.scope .parties .duty .«新加坡为仲裁地由SIAC按届时规则三人英文终局仲裁» s =
      .unknown := by
  cases sameVendor <;> cases unresolved <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudProductForum
