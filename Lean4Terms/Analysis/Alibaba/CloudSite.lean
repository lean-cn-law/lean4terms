import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudSite
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_188944 paragraph_189189 paragraph_196407 paragraph_197726 paragraph_197362
   paragraph_197593 paragraph_199941 paragraph_204052 paragraph_205629 paragraph_202646
   paragraph_204963)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_16183 paragraph_29594 paragraph_28454)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_24506)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_4210 paragraph_5797 paragraph_8544)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The personal subscription is paid, compliant and current. A
    permission to use the service differs from granting others that service. -/
theorem publish (subdomain byOrder : Truth) :
    let s : Evidence := fun
      | .«万小智» | .«本人合法个人目的» | .«订阅期内» | .«遵守协议» | .«已付全部适用费用» |
        .«应用所有者» | .«存在下游用户» => .yes
      | .«自有合法经营目的» | .«附加协议明许» => .no
      | .«使用平台子域名» => subdomain
      | .«适用订单明许» => byOrder
      | _ => .unknown
    paragraph_188944.scope .user .permission
      .«依服务说明用自然语言等生成编辑预览发布托管运营公开网站应用» s = .yes ∧
    paragraph_189189.scope .user .permission .«经平台界面有限非独占不可转让再许可访问使用» s = .yes ∧
    paragraph_189189.scope .parties .effect
      .«未授转售出租转许可白标或供第三方使用服务本身的权利» s = invert byOrder ∧
    paragraph_196407.scope .user .duty .«发布前审查每个应用» s = .yes ∧
    paragraph_197726.scope .user .duty
      .«公开前迁至合法享有或控制的自有域名并核验迁移配置安全» s = subdomain ∧
    paragraph_197726.scope .user .duty .«为平台关联方抗辩赔偿含合理法律费用» s = .unknown ∧
    paragraph_16183.scope .user .duty .«确保下游用户遵约» s = .yes := by
  cases subdomain <;> cases byOrder <;> decide +kernel

/-- Proposed readiness check. Unknown verification is not proof of
    missing domain rights, and no migration is asked of an existing owner. -/
def ready (review usesSub migrated : Truth) :=
  both review (either (invert usesSub) migrated)

theorem migration (review usesSub migrated : Truth) :
    let s := observe [.«万小智», .«应用所有者», .«使用自有域名»] [.«使用平台子域名»]
    paragraph_29594.scope .user .duty .«保证有权操作账号» s = .yes ∧
    paragraph_196407.scope .user .duty .«发布前审查每个应用» s = .yes ∧
    paragraph_197726.scope .user .duty
      .«负责域名注册续费信息解析转移安全争议与遵守登记规则» s = .yes ∧
    paragraph_197726.scope .user .duty
      .«公开前迁至合法享有或控制的自有域名并核验迁移配置安全» s = .no ∧
    (ready review usesSub migrated = .yes ↔
      review = .yes ∧ (usesSub = .no ∨ migrated = .yes)) ∧
    ready .yes .yes .unknown = .unknown ∧ ready .yes .no .unknown = .yes ∧
    ready .no .no .yes = .no ∧ ready .yes .yes .yes = .yes := by
  cases review <;> cases usesSub <;> cases migrated <;> decide +kernel

/-- In this example the end user's data is processed on behalf of the
    application owner under a separately applicable processing addendum. -/
theorem clients (conditions : Truth) :
    let s : Evidence := fun
      | .«万小智» | .«应用所有者» | .«提供用户内容» | .«使用第三方服务» | .«平台代客处理» |
        .«平台占有或控制数据» | .«限许可目的» => .yes
      | .«满足分包全部条件» => conditions
      | _ => .unknown
    paragraph_197362.scope .user .duty .«向终端用户提供自有隐私Cookie使用及必要退款政策» s
      (toward := some .otherUser) = .yes ∧
    paragraph_197593.scope .user .duty .«处理终端用户咨询投诉争议和支持请求» s = .yes ∧
    paragraph_24506.scope .user .advice .«向作为控制者的云客户提出访问更正删除请求» s = .yes ∧
    paragraph_199941.scope .provider .noDuty .«对用户内容保密» s = .unknown ∧
    paragraph_4210.scope .provider .duty .«确保所有获准人员受适当保密约束» s = .yes ∧
    paragraph_204052.scope .provider .possibility .«为使用向第三方共享用户内容» s = .yes ∧
    paragraph_5797.scope .provider .permission .«依一般授权聘第三方分包处理» s = conditions := by
  cases conditions <;> decide +kernel

theorem preserved (promise membershipEnded : Truth) :
    let s : Evidence := fun
      | .«万小智» | .«提供用户内容» | .«终止服务» | .«平台占有或控制数据» => .yes
      | .«会员协议终止» | .«协议终止» => membershipEnded
      | .«法规另有要求» | .«法律要求留存» | .«法律允许留存» | .«备份归档» |
        .«适用法要求保留» | .«授权经销分销客户或终端用户» => .no
      | .«平台书面明约» => promise
      | _ => .unknown
    paragraph_205629.scope .user .permission .«依订单和账号内程序取消或不续» s = .yes ∧
    paragraph_202646.scope .provider .noDuty .«继续保存用户内容» s = invert promise ∧
    paragraph_202646.scope .provider .power .«删除用户内容» s = invert promise ∧
    paragraph_204963.scope .provider .power .«可删除所存用户内容» s = .yes ∧
    paragraph_28454.scope .user .effect .«失去会员内容访问权» s = membershipEnded ∧
    paragraph_8544.scope .provider .duty .«依用户选择删除或返还全部数据» s = membershipEnded := by
  cases promise <;> cases membershipEnded <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudSite
