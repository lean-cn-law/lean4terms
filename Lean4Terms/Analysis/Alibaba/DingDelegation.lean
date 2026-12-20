import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingDelegation
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_5985)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741
  (paragraph_5842 paragraph_11897 paragraph_16670 paragraph_6382)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344
  (paragraph_2996 paragraph_4828 paragraph_8540)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48
  (paragraph_690 paragraph_91 paragraph_433 paragraph_504 paragraph_833)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The administrator's own approval, the organization's writing, and
    consent to a particular product dialog are distinct evidence. -/
theorem consent (admin written : Truth) :
    let s : Evidence := fun
      | .«组织控制数据» | .«转委托处理» | .«组织管理人事或办公数据» |
        .«已在共享清单展示» | .«实现服务合理必要共享» | .«实现服务所需» => .yes
      | .«管理员同意» | .«管理员交互授权» => admin
      | .«组织书面同意» => written
      | _ => .unknown
    paragraph_5985.scope .provider .ban .«共享组织控制数据» s = invert admin ∧
    paragraph_5842.scope .provider .ban .«转委托处理组织控制数据» s = invert admin ∧
    paragraph_11897.scope .provider .ban .«转委托处理组织控制数据» s .standAloneDelegation =
      .yes ∧
    paragraph_11897.scope .provider .ban .«转委托处理组织控制数据» s .consentAppliesToDelegation =
      .no ∧
    paragraph_2996.scope .provider .ban .«转委托处理组织数据及成员信息» s =
      both (invert written) (invert admin) ∧
    paragraph_4828.scope .provider .duty .«评估转委托者并施加相同保护义务» s = .yes ∧
    paragraph_4828.scope .provider .noDuty .«另获组织同意» s = .yes ∧
    paragraph_690.scope .provider .effect .«通过提供在线服务处理» s = .yes := by
  cases admin <;> cases written <;> decide +kernel

theorem priority :
    let s := observe [.«与钉钉服务协议冲突», .«管理员同意», .«组织书面同意»,
      .«书面约定», .«转委托处理», .«组织控制数据»] [.«符合适用保护法律»]
    paragraph_8540.scope .parties .priority .«委托协议相关约定优先» s = .yes ∧
    paragraph_16670.scope .parties .priority .«认证协议优先» s = .yes ∧
    paragraph_16670.scope .parties .priority .«委托协议相关约定优先» s = .unknown ∧
    paragraph_2996.scope .provider .ban .«转委托处理组织数据及成员信息» s = .no ∧
    paragraph_11897.scope .provider .ban .«转委托处理组织控制数据» s .standAloneDelegation = .yes ∧
    paragraph_11897.scope .provider .ban .«转委托处理组织控制数据» s .consentAppliesToDelegation = .no ∧
    paragraph_4828.scope .provider .ban .«向第三方提供或公开受托数据» s .complianceAlways = .yes ∧
    paragraph_4828.scope .provider .ban .«向第三方提供或公开受托数据» s .agreementOrNecessaryCompliant =
      .no ∧
    paragraph_4828.scope .provider .ban .«导致数据提供方违反保护法律义务的处理» s = .yes := by
  decide +kernel

theorem recipients (granted : Truth) :
    let s : Evidence := fun
      | .«合作方获单独同意» => granted
      | .«已开通并使用第三方服务» | .«页面提示授权» | .«企业自建或第三方应用» |
        .«扩大转委托范围» => .yes
      | .«清单内合理必要共享» | .«法律有明确规定» | .«广告或分析合作方» => .no
      | _ => .unknown
    paragraph_91.scope .provider .duty .«严格安全检测合作接口组件» s .consentLimitsAll =
      invert granted ∧
    paragraph_91.scope .provider .duty .«严格安全检测合作接口组件» s .consentLimitsHandling = .yes ∧
    paragraph_433.scope .parties .priority .«种类以页面提示授权内容为准» s = .yes ∧
    paragraph_504.scope .provider .effect .«接口传输授权内容» s = .yes ∧
    paragraph_833.scope .provider .effect .«接口传输去身份化数据» s = .no ∧
    paragraph_4828.scope .parties .duty .«补充协议或产品交互获管理员授权» s = .yes ∧
    paragraph_6382.scope .provider .disclaimer .«第三方处理成员信息连带保证责任» s = .yes := by
  cases granted <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.DingDelegation
