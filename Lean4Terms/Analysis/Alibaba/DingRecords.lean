import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingRecords
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_12141 paragraph_12641 paragraph_12491 paragraph_12767 paragraph_13195
   paragraph_14791 paragraph_14700 paragraph_14397 paragraph_14543 paragraph_11098
   paragraph_12912 paragraph_13035)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344
  (paragraph_5921 paragraph_5306 paragraph_7064 paragraph_4672 paragraph_7867
   paragraph_2996 paragraph_4828 paragraph_8540)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_10168 paragraph_4931 paragraph_10248 paragraph_5985)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da
  (paragraph_2489)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747
  (paragraph_1328)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The agreement's cross-domain gate tests member authorization.
    A claim that these are corporate account records needs its own premise. -/
theorem departed (paid member : Truth) :
    let work : Evidence := fun
      | .«组织付费开启相关专属安全服务» => paid
      | .«与同组织成员在职期间单聊» | .«已经离职» | .«组织分配办公企业账号» => .yes
      | .«无组织身份个人» | .«注销钉钉企业组织架构» => .no
      | _ => .unknown
    let mixed : Evidence := fun
      | .«最终用户授权同意» | .«最终用户明示授权同意» => member
      | .«交叉域最终用户所生数据» => .yes
      | .«组织分配办公企业账号» => .no
      | _ => .unknown
    paragraph_12141.scope .user .effect .«离职后在职同事单聊相关通信信息不可见» work = paid ∧
    paragraph_12641.scope .organization .effect .«企业账号登录使用所生全部数据归组织控制» work = .yes ∧
    paragraph_5921.scope .provider .duty .«删除或匿名化组织控制数据及相关个人信息含备份» work = .no ∧
    paragraph_10168.scope .provider .power .«删除账号相关内容信息» work = .no ∧
    paragraph_4931.scope .provider .ban .«向组织或管理员共享上述数据» mixed = invert member ∧
    paragraph_12491.scope .provider .ban .«向组织或管理员共享上述数据» mixed = invert member ∧
    paragraph_12491.scope .provider .possibility .«组织控制含普通群非在职同事单聊等交叉数据» mixed =
      member := by
  cases paid <;> cases member <;> decide +kernel

theorem handoff (received instruction : Truth) :
    let s : Evidence := fun
      | .«收到最终用户权利请求» => received
      | .«已有组织指示» => instruction
      | .«组织控制数据» | .«主张个人信息权益» | .«组织控制数据所涉个人信息权利请求» |
        .«收到上述权利请求» | .«经指定渠道提出上述请求» | .«为依法监督审计钉钉及成员处理行为» => .yes
      | _ => .unknown
    paragraph_12767.scope .user .duty .«联系组织或管理员处理» s = .yes ∧
    paragraph_13195.scope .user .permission .«通过安全中心提交数据权利请求» s = .yes ∧
    paragraph_14791.scope .provider .duty .«先验证身份再处理» s = .yes ∧
    paragraph_14700.scope .provider .duty .«十五天内答复» s = .yes ∧
    paragraph_5306.scope .provider .duty .«完整记录并书面转告组织权利请求及必要信息» s = .yes ∧
    paragraph_7064.scope .organization .duty .«即时响应成员个人信息权利请求» s = received ∧
    paragraph_5306.scope .provider .duty .«依组织指示及服务实现协助处理» s = instruction ∧
    paragraph_4672.scope .organization .permission .«通过既有接口报表和产品功能访问控制导出审计组织控制数据» s =
      .yes ∧
    paragraph_4672.scope .user .permission .«通过既有接口报表和产品功能访问控制导出审计组织控制数据» s =
      .unknown := by
  cases received <;> cases instruction <;> decide +kernel

theorem windup (cancelled : Truth) :
    let s : Evidence := fun
      | .«注销钉钉企业组织架构» => cancelled
      | .«组织终止使用钉钉» | .«管理员解散组织» => .yes
      | .«个人用户» | .«停止运营产品或服务» | .«钉钉破产» => .no
      | _ => .unknown
    paragraph_14397.scope .organization .permission .«手机工作台或网页后台依提示解散企业» s = .yes ∧
    paragraph_14543.scope .provider .effect .«仅支持手机发起注销» s .mobilePersonal = .no ∧
    paragraph_14543.scope .provider .effect .«仅支持手机发起注销» s .mobileAll = .yes ∧
    paragraph_10248.scope .provider .duty .«按端内流程提示组织数据删除后果» s = .yes ∧
    paragraph_5921.scope .provider .duty .«删除或匿名化组织控制数据及相关个人信息含备份» s = cancelled ∧
    paragraph_7867.scope .provider .duty .«返还或删除或销毁组织数据及成员个人信息» s = .no ∧
    paragraph_11098.scope .provider .duty .«删除或匿名化所持关停服务相关个人信息» s = .no := by
  cases cancelled <;> decide +kernel

theorem limited (approved clash : Truth) :
    let work : Evidence := fun
      | .«管理员同意» | .«管理员交互授权» => approved
      | .«与钉钉服务协议冲突» => clash
      | .«组织控制数据» | .«实现服务合理必要共享» | .«已在共享清单展示» |
        .«组织上传通讯信息等或要求最终用户提交人事等信息前» |
        .«在管理员开通办公沟通协同目的内» | .«订立履行合同所必需» | .«受托处理AI组织控制数据» => .yes
      | .«组织书面同意» => .no
      | _ => .unknown
    paragraph_5985.scope .provider .ban .«共享组织控制数据» work = invert approved ∧
    paragraph_2996.scope .provider .ban .«转委托处理组织数据及成员信息» work = invert approved ∧
    paragraph_4828.scope .provider .noDuty .«另获组织同意» work = .yes ∧
    paragraph_8540.scope .parties .priority .«委托协议相关约定优先» work = clash ∧
    paragraph_12912.scope .organization .duty .«充分告知目的范围方式并获得授权同意» work = .yes ∧
    paragraph_13035.scope .organization .permission .«作为处理者处理并委托钉钉合理必要处理» work = .yes ∧
    paragraph_2489.scope .provider .duty .«仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出» work =
      .yes ∧
    paragraph_1328.scope .provider .duty .«仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出» work =
      .yes := by
  cases approved <;> cases clash <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.DingRecords
