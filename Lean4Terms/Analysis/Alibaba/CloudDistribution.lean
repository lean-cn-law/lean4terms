import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudDistribution
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_1032 paragraph_2410 paragraph_7365 paragraph_8908 paragraph_9719
   paragraph_9933 paragraph_2912 paragraph_226188 paragraph_2077 paragraph_4803
   paragraph_8524 paragraph_153941)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_9620 paragraph_10371 paragraph_27595 paragraph_33869 paragraph_3040
   paragraph_8055 paragraph_8772)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
  (paragraph_1891)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- If article 1.5 disapplies the printed numbers, the independent
    membership clause still has to be checked for this member. -/
theorem numbered (resold : Truth) :
    let s : Evidence := fun
      | .«购买云产品» | .«使用云产品» | .«处理客户雇员个资» | .«条款更替» => .yes
      | .«授权经销分销客户或终端用户» => resold
      | .«属于定价计费等或服务维护» => .no
      | _ => .unknown
    paragraph_1032.scope .parties .effect .«适用平台产品购买或使用» s = .yes ∧
    paragraph_2410.scope .parties .effect .«不适用三点七和三点十» s .channelListed = resold ∧
    paragraph_2410.scope .parties .effect .«不适用三点七和三点十» s .channelTopic = .no ∧
    paragraph_7365.scope .user .duty .«遵守适用同意和跨境等保护规则» s .channelListed =
      invert resold ∧
    paragraph_7365.scope .user .duty .«遵守适用同意和跨境等保护规则» s .channelTopic = .yes ∧
    paragraph_8908.scope .provider .effect .«免除义务及更替前索赔请求等» s .channelListed =
      invert resold ∧
    paragraph_8908.scope .provider .effect .«免除义务及更替前索赔请求等» s .channelTopic = .yes ∧
    paragraph_9719.scope .user .advice .«查阅支付与税费条款» s = invert resold ∧
    paragraph_9620.scope .provider .effect .«免除义务及更替前索赔请求等» s = .yes := by
  cases resold <;> decide +kernel

/-- Compare a paid customer with a distributor seeking a guarantee
    on behalf of a paying end customer. The payees differ. -/
theorem guarantees (soleCause compliant : Truth) :
    let s : Evidence := fun
      | .«购买使用付费产品» | .«行使权利或救济» | .«服务暂停期间» => .yes
      | .«免费产品» | .«试用产品» | .«授权经销分销客户或终端用户» | .«迪拜中心初始期» => .no
      | .«及时完全遵守条款» => compliant
      | _ => .unknown
    let buyer : Evidence := fun
      | .«明示排他» => paragraph_9933.scope .user .effect .«服务保证为唯一排他救济» s
      | f => s f
    let seller : Evidence := fun
      | .«授权经销分销商» | .«终客付费产品使用问题» => .yes
      | .«最终确定完全归因于平台» => soleCause
      | _ => .unknown
    paragraph_2912.scope .provider .duty .«向经销分销商提供SLA服务保证» seller
      (toward := some .external) = soleCause ∧
    paragraph_2912.scope .provider .duty .«向经销分销商提供SLA服务保证» seller
      (toward := some .user) = .unknown ∧
    paragraph_9933.scope .parties .effect .«服务保证适用» s = .yes ∧
    paragraph_226188.scope .parties .effect .«行使不影响其他法律衡平救济» buyer = .no ∧
    paragraph_10371.scope .user .effect .«不具SLA抵扣资格» s = invert compliant ∧
    paragraph_10371.scope .user .effect .«不再对该SLA事项另提请求» s = .unknown ∧
    paragraph_27595.scope .user .effect .«暂停期无SLA抵扣资格» s = .yes := by
  cases soleCause <;> cases compliant <;> decide +kernel

/-- Posting, effectiveness and receipt refer to separate events. Test a
    continuing subscriber in the ordinary material-change branch. -/
theorem revised (afterWritten afterEffective : Truth) :
    let s : Evidence := fun
      | .«发布后继续用产品» | .«重大修订» | .«向账号发通知邮件» => .yes
      | .«另有说明» | .«适用新服务» | .«适用新功能» | .«遵法需要» => .no
      | .«收到书面变更通知后继续使用相关产品服务» => afterWritten
      | .«生效后继续使用» => afterEffective
      | _ => .unknown
    paragraph_33869.scope .provider .effect .«邮件发出时视为生效» s = .yes ∧
    paragraph_3040.scope .provider .effect .«发布十五天后生效» s = .yes ∧
    paragraph_3040.scope .user .effect .«接受修订重述» s = afterWritten ∧
    paragraph_1891.scope .user .effect .«接受修订重述» s = afterEffective ∧
    paragraph_2077.scope .user .effect .«接受修订重述» s = .yes := by
  cases afterWritten <;> cases afterEffective <;> decide +kernel

/-- A notification without a stated lead time is not a prior-notice
    promise. Compare a product, a data centre, a product update and an SLA. -/
theorem operational (prior material : Truth) :
    let s : Evidence := fun
      | .«云产品服务» | .«计划维护» | .«云工作区» | .«更新工作区» | .«不利SLA修订» => .yes
      | .«停止提供» | .«授权经销分销客户或终端用户» => .no
      | .«重大变动» => material
      | .«已合理提前通知» => prior
      | _ => .unknown
    paragraph_4803.scope .provider .power
      .«无需预告推出修改升级设限暂停停供产品功能登录及访问方式» s = .yes ∧
    paragraph_4803.scope .provider .power .«迁移暂停终止数据中心运营» s = prior ∧
    paragraph_8524.scope .provider .effort .«商业合理提前通知» s = .yes ∧
    paragraph_153941.scope .provider .duty .«邮件等通知用户或终端用户内容预计时间及必要操作» s = .yes ∧
    paragraph_8055.scope .provider .duty .«通知用户» s = material ∧
    paragraph_8772.scope .provider .duty .«至少提前十五日书面通知» s = .yes := by
  cases prior <;> cases material <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudDistribution
