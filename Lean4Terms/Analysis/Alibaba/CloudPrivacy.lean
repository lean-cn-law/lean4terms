import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudPrivacy
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_30440 paragraph_24506 paragraph_31400 paragraph_42849 paragraph_31292
   paragraph_29051 paragraph_10917 paragraph_1754)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_7255 paragraph_13135 paragraph_6068 paragraph_6318 paragraph_9094)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639
  (paragraph_10588 paragraph_14397 paragraph_14759 paragraph_15585 paragraph_16371)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_14658 paragraph_16183)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- In the California example, assume the only pending scope issue is
    processing on behalf of the customer. Compare two records of one person. -/
def ca (clientData : Truth) : Evidence := fun
  | .«平台代客处理» => clientData
  | .«按加州法作为企业处理» | .«加州附录适用» => invert clientData
  | .«收到行权请求» | .«选择加州注册代理行权» | .«收到访问请求» => .yes
  | .«韩国数据主体» => .no
  | _ => .unknown

theorem clients (clientData : Truth) :
    let s := ca clientData
    let request := observe [.«第三方直接请求查询投诉数据»] []
    paragraph_30440.scope .parties .effect .«加州附录不适用» s = clientData ∧
    paragraph_24506.scope .user .advice .«向作为控制者的云客户提出访问更正删除请求» s = clientData ∧
    paragraph_31400.scope .provider .possibility .«要求委托书或有效书面授权证明» s = invert clientData ∧
    paragraph_42849.scope .provider .duty .«十日内答复» s = .no ∧
    paragraph_7255.scope .provider .duty .«及时告知会员或指引来人找会员» request = .yes ∧
    paragraph_13135.scope .user .duty .«确保数据正确最新并处理数据主体请求投诉» request = .yes := by
  cases clientData <;> decide +kernel

theorem implicit (personal : Truth) :
    let s : Evidence := fun
      | .«与平台使用有关» | .«与平台使用或经平台购买使用服务有关» | .«默示同意» |
        .«加州附录适用» | .«实质不同目的使用» | .«受聘服务商» => .yes
      | .«个人数据» => personal
      | .«差异与信息相关» | .«法律另许» => .no
      | _ => .unknown
    paragraph_10588.scope .provider .permission .«对外披露非个人数据» s = invert personal ∧
    paragraph_14658.scope .provider .permission .«对外披露非个人数据» s = invert personal ∧
    paragraph_31292.scope .provider .effect .«声明不出售但按政策共享» s = .yes ∧
    paragraph_31400.scope .provider .ban .«差别价格或服务质量» s = .yes ∧
    paragraph_29051.scope .provider .duty .«美国两实体提供选择退出机会» s = .yes ∧
    paragraph_10917.scope .external .ban .«超出B节目的或为自身使用个人数据» s = .yes := by
  cases personal <;> decide +kernel

theorem workAddress (linked changed : Truth) :
    let s : Evidence := fun
      | .«用组织电邮注册并购买或使用云服务» | .«组织内部规则隐私问题» |
        .«实现统一登录» | .«身份验证» => .yes
      | .«启用了账号同步» => linked
      | .«在一处更改账号» => changed
      | .«已作合理通知» | .«存在下游用户» => .no
      | _ => .unknown
    paragraph_1754.scope .organization .possibility
      .«监控或控制账号及访问处理控制个人数据通信文件» s = .yes ∧
    paragraph_1754.scope .user .duty .«向组织管理员咨询» s (toward := some .administrator) = .yes ∧
    paragraph_14397.scope .provider .permission .«与关联方在关联平台间共享处理账号标识信息» s = .yes ∧
    paragraph_14759.scope .provider .effect .«变更同时影响其他全部关联平台» s = both linked changed ∧
    paragraph_15585.scope .provider .power .«全部或部分停用统一账号系统» s = .no ∧
    paragraph_16183.scope .user .duty .«确保下游用户遵约» s = .no := by
  cases linked <;> cases changed <;> decide +kernel

/-- A power to restrict the account can coexist with the obligation to update
    the list. Exercise of the power and loss of login remain separate facts. -/
theorem noticeAndAccess (before possible : Truth) :
    let s : Evidence := fun
      | .«已通知用户» | .«自行认定违反附加协议» | .«聘用分包方» | .«分包方将变更» | .«书面要求» |
        .«数据保护法特别赋权» | .«已签相关保密约定» | .«有合理数据保护理由» => .yes
      | .«聘任或更换前» | .«提出合格异议» => before
      | .«可放弃相应安排» => possible
      | _ => .unknown
    paragraph_6068.scope .provider .duty .«至少提前十个工作日更新变更详情» s = .yes ∧
    paragraph_16371.scope .provider .power .«即时暂停终止或限制账号» s = .yes ∧
    paragraph_6318.scope .user .permission .«对聘任或更换提出异议» s = before ∧
    paragraph_6318.scope .user .power .«终止有关服务及相应附录部分» s =
      both before (invert possible) ∧
    paragraph_9094.scope .provider .duty .«提供报告与认证摘要副本» s = .unknown := by
  cases before <;> cases possible <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudPrivacy
