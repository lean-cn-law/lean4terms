import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudMoney
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_24882 paragraph_25711 paragraph_27326 paragraph_27595 paragraph_32698
   paragraph_33380 paragraph_33487 paragraph_33501 paragraph_74133 paragraph_33869
   paragraph_46489 paragraph_50511 paragraph_52604 paragraph_52912 paragraph_58012
   paragraph_67706 paragraph_10371)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
  (paragraph_16371 paragraph_2723 paragraph_25136)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_18840)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_12125)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Hold fixed a suspension of one service under the membership agreement.
    The other service may still be usable or licensed. -/
theorem accessOrRight (accessible licensed : Truth) :
    let s : Evidence := fun
      | .«发生服务使用权暂停» | .«服务暂停期间» | .«额度余额不足» => .yes
      | .«已通知用户» | .«未依约及时付款» => .no
      | .«仍可访问该服务» => accessible
      | .«仍有权使用该服务» => licensed
      | _ => .unknown
    paragraph_24882.scope .provider .power .«暂停订阅或使用至余额恢复» s = .yes ∧
    paragraph_25711.scope .provider .power .«暂停或终止所购服务订阅使用» s = .no ∧
    paragraph_16371.scope .provider .power .«即时暂停终止或限制账号» s = .no ∧
    paragraph_27326.scope .provider .power .«即时暂停终止限制使用服务» s = .no ∧
    paragraph_27595.scope .user .duty .«承担至暂停日的既发费用» s = .yes ∧
    paragraph_27595.scope .user .effect .«暂停期无SLA抵扣资格» s = .yes ∧
    paragraph_27595.scope .user .duty .«承担仍可访问或有权使用服务的费用» s =
      either accessible licensed := by
  cases accessible <;> cases licensed <;> decide +kernel

/-- Known amounts in the same currency for an otherwise eligible claim.
    The example assumes no other bar; the cap says nothing about actual damages. -/
def ceiling (annual sla : Nat) : Nat := max annual (max 100 sla)

theorem highest (annual sla award : Nat) :
    let s := observe [.«服务或使用不能用相关索赔», .«适用一般合计限额»,
      .«有相关SLA金额», .«对第十一点五条事项主张», .«协议附录标准条款相关主张»,
      .«ECS或镜像功能使用等相关索赔»] [.«已另行排除或限制»]
    paragraph_32698.scope .provider .effect .«平台及代表方合计责任上限取三者最高» s = .yes ∧
    paragraph_33380.scope .provider .effect .«比较相应日历年付给平台或关联方的服务费» s = .yes ∧
    paragraph_33487.scope .provider .effect .«比较一百美元» s = .yes ∧
    paragraph_33501.scope .provider .effect .«比较具体服务SLA约定额» s = .yes ∧
    paragraph_33501.scope .user .duty .«证明实际损失» s = .yes ∧
    paragraph_74133.scope .provider .effect .«平台及代表方合计上限一百美元» s = .yes ∧
    paragraph_18840.scope .provider .effect .«各相关主体合计责任按会员协议第十一点五条上限» s
      .membershipCap = .yes ∧
    ((award ≤ ceiling annual sla ∧ 100 < award) ↔
      (award ≤ annual ∨ award ≤ sla) ∧ 100 < award) ∧
    ceiling 40 80 = 100 ∧ ceiling 160 80 = 160 ∧ ceiling 40 225 = 225 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, rfl, rfl, rfl⟩
  unfold ceiling
  omega

theorem unresolvedReference (claimed : Nat) :
    let s := observe [.«协议附录标准条款相关主张», .«向账号发通知邮件»,
      .«对第十一点五条事项主张»] [.«澳洲附录适用»]
    paragraph_18840.scope .provider .effect .«各相关主体合计责任按第十一点五条后段所限» s
      .postCapLiteral = .yes ∧
    paragraph_33869.scope .provider .effect .«邮件发出时视为生效» s = .yes ∧
    paragraph_33869.scope .provider .effect .«比较一百美元» s = .unknown ∧
    paragraph_33501.scope .user .duty .«自诉因发生起一年内提出» s = .yes ∧
    paragraph_46489.scope .user .duty .«自请求日起一年内提出» s = .no ∧
    withinCap .unknown none (some claimed) = .unknown := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem market (eula : Truth) :
    let s : Evidence := fun
      | .«第三方供应商市场产品» | .«购买或订阅该厂商市场产品» |
        .«与第三方厂商就市场产品争议» | .«友好协商未解» |
        .«曾使用或部署该镜像» | .«ECS功能允许» | .«镜像条款允许» => .yes
      | .«申请镜像发布» => .no
      | .«终端许可允许» => eula
      | _ => .unknown
    paragraph_50511.scope .parties .effect .«市场软件可由独立厂商或平台出售且不属会员定义服务或平台方案» s =
        .yes ∧
    paragraph_12125.scope .provider .possibility .«为处理购买订阅向第三方厂商提供个资» s = .yes ∧
    paragraph_52604.scope .user .duty .«核查使用中数据保护合规» s = .yes ∧
    paragraph_52912.scope .user .duty .«提交平台决定» s = .yes ∧
    paragraph_58012.scope .user .duty .«为当地合法有效注册经营实体» s = .no ∧
    paragraph_67706.scope .user .permission .«经ECS非独占访问使用部署镜像» s
        (toward := some .organization) = eula ∧
    paragraph_2723.scope .parties .priority .«附加协议优先» s = .unknown := by
  cases eula <;> decide +kernel

/-- The base remedy clause expressly preserves nonexclusive remedies.
    Do not treat that as an affirmative answer for a matter under a credited SLA. -/
theorem creditRoute (timely credited : Truth) (claimed : Nat) :
    let s : Evidence := fun
      | .«及时完全遵守条款» => timely
      | .«平台酌情已给SLA抵扣» => credited
      | .«服务暂停期间» => .no
      | .«适用一般合计限额» => .yes
      | _ => .unknown
    paragraph_10371.scope .user .effect .«不具SLA抵扣资格» s = invert timely ∧
    paragraph_27595.scope .user .effect .«暂停期无SLA抵扣资格» s = .no ∧
    paragraph_10371.scope .user .effect .«不再对该SLA事项另提请求» s = credited ∧
    paragraph_25136.scope .parties .effect .«行使无损其他普通法或衡平法权利救济» s = .unknown ∧
    paragraph_33501.scope .provider .effect .«比较具体服务SLA约定额» s = .unknown ∧
    withinCap .yes none (some claimed) = .unknown := by
  cases timely <;> cases credited <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end Lean4Terms.Analysis.Alibaba.CloudMoney
