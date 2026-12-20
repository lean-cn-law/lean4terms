import Lean4Terms.Corporations.Alibaba.DingTalk.CN.NotesServices.Effective20240703H3442823b.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingNotesTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.NotesServices.Effective20240703H3442823b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem twoConsents :
    let s0 := observe [.«交叉域最终用户所生数据», .«管理员同意»] [.«最终用户授权同意»]
    let s1 := observe [.«交叉域最终用户所生数据», .«最终用户授权同意», .«组织控制数据»] [.«管理员同意»]
    let s2 := observe [.«交叉域最终用户所生数据», .«最终用户授权同意», .«组织控制数据», .«管理员同意»] []
    paragraph_4867.scope .organization .duty .«认定组织控制前取得最终用户授权同意» s0 = .yes ∧
    paragraph_4867.scope .provider .ban .«向组织或管理员共享上述数据» s0 = .yes ∧
    paragraph_5921.scope .provider .ban .«共享组织控制数据» s0 = .no ∧
    paragraph_4867.scope .provider .ban .«向组织或管理员共享上述数据» s1 = .no ∧
    paragraph_5921.scope .provider .ban .«共享组织控制数据» s1 = .yes ∧
    paragraph_5921.scope .provider .ban .«共享组织控制数据» s2 = .no ∧
    paragraph_5921.scope .provider .permission .«共享组织控制数据» s2 = .unknown := by
  decide +kernel

theorem accounts :
    let s0 := observe
      [.«组织配置企业账号», .«开通使用专属域账号», .«使用企业账号», .«停止使用钉钉服务»]
      [.«已完成企业账号实人认证», .«无组织身份个人»]
    let s1 := observe [.«管理员解散组织»] []
    paragraph_7675.scope .administrator .power .«停用封禁注销企业账号» s0 = .yes ∧
    paragraph_7886.scope .user .effect .«不能以企业账号对外沟通或公网发布» s0 = .yes ∧
    paragraph_9375.scope .administrator .power .«单方停用封禁注销企业账号» s0 = .yes ∧
    paragraph_9929.scope .provider .power .«删除账号相关内容信息» s0 = .no ∧
    paragraph_10009.scope .provider .duty .«按端内流程提示组织数据删除后果» s1 = .yes ∧
    paragraph_9929.scope .provider .power .«删除账号相关内容信息» s1 = .unknown := by
  decide +kernel

theorem personalExit :
    let s0 := observe [.«手机注册钉钉账号», .«连续超过十二个月未登录钉钉», .«无组织身份个人»] []
    let s1 := observe [.«无组织身份个人», .«停止使用钉钉服务»] [.«连续超过十二个月未登录钉钉»]
    let s2 := observe [.«转让或交他人使用个人账号»] []
    paragraph_7376.scope .provider .power .«回收钉钉账号» s0 = .yes ∧
    paragraph_9929.scope .provider .power .«删除账号相关内容信息» s0 = .unknown ∧
    paragraph_9929.scope .provider .power .«删除账号相关内容信息» s1 = .yes ∧
    paragraph_7376.scope .provider .power .«回收钉钉账号» s1 = .no ∧
    paragraph_8468.scope .provider .power .«不经通知立即收回账号» s2 = .yes ∧
    paragraph_8468.scope .user .liability .«自担清空数据等损失» s2 = .unknown := by
  decide +kernel

theorem thirdParty :
    let s0 := observe [.«第三方应用», .«使用钉钉内第三方应用服务», .«第三方服务»] [.«法律另有明确规定»]
    let s1 := observe [.«法律另有明确规定», .«第三方服务», .«企业自建助理»] []
    paragraph_2561.scope .provider .effect .«本协议不适用第三方服务» s0 = .yes ∧
    paragraph_12835.scope .user .duty .«遵守本协议» s0 = .yes ∧
    paragraph_12835.scope .user .duty .«遵守第三方协议» s0 = .yes ∧
    paragraph_12687.scope .provider .disclaimer .«第三方服务责任» s0 = .yes ∧
    paragraph_4650.scope .provider .effect .«本协议不适用特定助理» s1 = .yes ∧
    paragraph_12687.scope .provider .disclaimer .«第三方服务责任» s1 = .no := by
  decide +kernel

theorem copyAndPromotion :
    let s0 := observe [.«仅作备份», .«制作备份», .«钉钉书面许可»] []
    let s1 := observe [.«属前款平台权利»] [.«钉钉书面许可»]
    paragraph_6581.scope .user .permission .«制作一个软件副本» s0 = .yes ∧
    paragraph_6581.scope .user .duty .«在备份中保留全部著作权信息» s0 = .yes ∧
    paragraph_11359.scope .user .ban .«用钉钉账号及功能推广或互推» s0 = .no ∧
    paragraph_11180.scope .user .ban .«干扰软件组件模块数据» s0 .common .authorize = .yes ∧
    paragraph_13782.scope .user .ban .«出租出借出售复制修改转载汇编发表出版» s1 .common .allow = .yes ∧
    paragraph_13782.scope .user .ban .«出租出借出售复制修改转载汇编发表出版» s1 .common .assist = .unknown := by
  decide +kernel

theorem corrected :
    let s0 := observe [.«使用钉钉付费服务», .«有违规», .«已纠正», .«违反第八条使用规范»] []
    let s1 := observe [.«维护致收费服务在合理时间内中止»] [.«已提前通知»]
    let s2 := observe [.«维护致收费服务在合理时间内中止», .«已提前通知»] []
    paragraph_12087.scope .provider .power .«中止或终止相应服务» s0 = .no ∧
    paragraph_13282.scope .provider .power .«立即中止或终止服务» s0 = .yes ∧
    paragraph_13099.scope .provider .disclaimer .«维护中止责任» s1 = .no ∧
    paragraph_13099.scope .provider .disclaimer .«维护中止责任» s2 = .yes := by
  decide +kernel

theorem notices :
    let s0 := observe [.«平台已发出通知», .«调整收费标准或方式», .«协议或规则变更»] []
    paragraph_14833.scope .provider .effect .«发送日起七天内视为送达或生效» s0 = .yes ∧
    paragraph_2222.scope .provider .duty .«端内通知或官网提前七天公示» s0 = .yes ∧
    paragraph_12381.scope .provider .duty .«公告通知» s0 = .yes ∧
    paragraph_12381.scope .provider .noDuty .«事先取得用户同意» s0 = .yes ∧
    paragraph_12263.scope .user .duty .«按公布标准缴费» s0 = .unknown := by
  decide +kernel

theorem updates :
    let s0 := observe [.«为保证软件服务安全及功能一致», .«服务调整»] [.«协议或规则变更»]
    paragraph_6935.scope .provider .power .«无需特别通知更新软件或改变限制部分功能效果» s0 = .yes ∧
    paragraph_7014.scope .provider .noDuty .«特别通知软件更新» s0 = .yes ∧
    paragraph_7014.scope .provider .duty .«官网客户端后台等公告或经管理员告知» s0 = .unknown ∧
    paragraph_2222.scope .provider .duty .«端内通知或官网提前七天公示» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingNotesTerms
