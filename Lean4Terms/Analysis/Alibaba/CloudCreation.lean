import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudCreation
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_56640 paragraph_57046 paragraph_57832 paragraph_59249 paragraph_131695
   paragraph_137087 paragraph_179690 paragraph_183893 paragraph_198567 paragraph_200654
   paragraph_171894 paragraph_172756 paragraph_173931 paragraph_177225 paragraph_176925
   paragraph_184335 paragraph_165381 paragraph_169959 paragraph_168508)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_19468 paragraph_10732 paragraph_16183 paragraph_9181)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Keep title to submitted data separate from a product-specific
    allocation of the workbook and from rights granted to a recipient. -/
theorem workbook (recipient : Truth) :
    let s : Evidence := fun
      | .«QuickBI» | .«启用公开或共享区域功能» => .yes
      | .«获分享» => recipient
      | _ => .unknown
    paragraph_56640.scope .parties .effect .«上传共享数据为会员内容» s = .yes ∧
    paragraph_19468.scope .user .effect .«保留已有会员内容权利且双方间知产归用户» s = .yes ∧
    paragraph_57046.scope .external .permission .«自由使用保存复制分发展示传输共享数据» s =
      recipient ∧
    paragraph_57832.scope .parties .effect
      .«保留会员内容权属前提下分析模型可视化工作簿等成果知识产权归平台» s = .yes ∧
    paragraph_59249.scope .user .duty .«仅限内部业务经营使用成果» s = .yes ∧
    paragraph_10732.scope .user .ban .«经服务取得的资料» s .common .distribute = .yes := by
  cases recipient <;> decide +kernel

/-- Test the existence of provider rights rather than infer it from
    the act of producing a response. -/
theorem assignment (ownedByProvider requested : Truth) :
    let s : Evidence := fun
      | .«ModelStudio» | .«Aidge» | .«万小智» | .«提供用户内容» |
        .«符合条款» | .«输出含平台基础知产» => .yes
      | .«平台有相应输出权益» => ownedByProvider
      | .«应本人请求针对其输入生成并交付» => requested
      | _ => .unknown
    paragraph_19468.scope .provider .effect .«服务知产归平台» s = .yes ∧
    paragraph_131695.scope .provider .effect .«不主张输出知识产权所有权» s = .yes ∧
    paragraph_131695.scope .parties .effect .«所含基础知产仍归平台或关联方» s = .yes ∧
    paragraph_137087.scope .parties .effect .«他人请求所得不属本用户输出且前述让与不及他人输出» s =
      .yes ∧
    paragraph_179690.scope .provider .effect .«让与所持输出全部权益» s =
      both requested ownedByProvider ∧
    paragraph_183893.scope .provider .possibility .«不同用户输出相似或相同» s = .yes ∧
    paragraph_198567.scope .provider .effect .«受本节所授许可约束让与所持输出权益» s =
      ownedByProvider ∧
    paragraph_200654.scope .provider .disclaimer .«输出受知产保护保证» s = .yes := by
  cases ownedByProvider <;> cases requested <;> decide +kernel

theorem integrate (written : Truth) :
    let s : Evidence := fun
      | .«Aidge» | .«符合产品条款» | .«所示预期用途» | .«符合适用法律» |
        .«符合协议» | .«符合平台规则» | .«经接口开发自有应用» | .«存在下游用户» => .yes
      | .«平台明示书面许可» => written
      | _ => .unknown
    paragraph_171894.scope .user .permission .«集成下游系统应用功能向内外终端用户供给» s = .yes ∧
    paragraph_172756.scope .user .ban .«向第三方让与转租转授权或提供该使用权» s = invert written ∧
    paragraph_173931.scope .user .duty .«取得维持全部必要终端用户同意» s = .yes ∧
    paragraph_16183.scope .user .duty .«确保下游用户遵约» s = .yes ∧
    paragraph_177225.scope .user .permission .«使用输入输出» s = .yes ∧
    paragraph_176925.scope .user .ban .«转售服务或模型» s = .unknown ∧
    paragraph_184335.scope .user .ban .«用作专业医疗法律商业财务决策依据» s = .yes := by
  cases written <;> decide +kernel

/-- Confirm the exact product label before applying a Qoder provision
    to a Lingma subscriber. No equivalence is assumed. -/
theorem productName (qoder : Truth) :
    let base : Evidence := fun
      | .«购买或使用灵码» | .«拒绝提供反馈信息» | .«服务涉及第三方软件» => .yes
      | .«购买或使用Qoder中国版» => qoder
      | _ => .unknown
    let byName : Evidence := fun
      | .«第四点五十六节适用» =>
        paragraph_165381.scope .user .effect .«接受本节条件» base .namedQoder
      | f => base f
    let byTitle : Evidence := fun
      | .«第四点五十六节适用» =>
        paragraph_165381.scope .user .effect .«接受本节条件» base .titleLingma
      | f => base f
    paragraph_169959.scope .user .effect .«仍可用核心功能» byName = qoder ∧
    paragraph_169959.scope .user .effect .«仍可用核心功能» byTitle = .yes ∧
    paragraph_169959.scope .provider .permission
      .«为改进体验收集用户或终端用户评价反馈» byTitle = .unknown ∧
    paragraph_168508.scope .provider .possibility .«含第三方组件插件软件模型并可能共享内容» byName =
      qoder ∧
    paragraph_9181.scope .user .liability .«第三方软件使用风险» base = .yes := by
  cases qoder <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudCreation
