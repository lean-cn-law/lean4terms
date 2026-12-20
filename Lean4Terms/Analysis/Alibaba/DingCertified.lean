import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingCertified
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem invited :
    let s0 := observe [.«加入钉钉认证组织», .«管理员邀请», .«受邀加入组织»] [.«管理员同意»]
    let s1 := observe [.«开通使用专属域账号», .«已获组织授权», .«发现或接报内容违规»] [.«已经核实»]
    paragraph_1344.scope .user .effect .«属认证组织最终用户» s0 .inviteDefined = .yes ∧
    paragraph_1344.scope .user .effect .«属认证组织最终用户» s0 .verifiedMember = .no ∧
    paragraph_1344.scope .user .permission .«自选是否加入» s0 = .yes ∧
    paragraph_8838.scope .administrator .power .«认定后停用封禁注销企业账号» s1 = .yes ∧
    paragraph_9141.scope .administrator .power .«无需通知删除屏蔽违规内容» s1 = .no := by
  decide +kernel

theorem recovered :
    let s0 := observe [.«违规转让或供他人使用», .«账号已注册»] [.«平台认定违规转让或供他人使用»]
    let s1 := observe [.«钉钉注册账号», .«连续超过十二个月未登录钉钉», .«不再使用企业账号»] []
    paragraph_9947.scope .provider .effect .«收回账号» s0 .automaticRecovery = .yes ∧
    paragraph_9947.scope .provider .power .«收回账号» s0 .selectedRecovery = .no ∧
    paragraph_7061.scope .provider .power .«无需通知收回账号» s0 = .no ∧
    paragraph_7227.scope .provider .power .«回收钉钉账号» s1 = .yes ∧
    paragraph_10098.scope .provider .power .«回收钉钉账号» s1 = .yes ∧
    paragraph_7834.scope .user .permission .«自行或联系管理员取消实名» s1 = .yes := by
  decide +kernel

theorem subdelegation :
    let s0 := observe [.«管理员同意», .«组织控制数据», .«实现服务所需»] []
    paragraph_5842.scope .provider .ban .«转委托处理组织控制数据» s0 = .no ∧
    paragraph_11897.scope .provider .ban .«转委托处理组织控制数据» s0 .standAloneDelegation = .yes ∧
    paragraph_11897.scope .provider .ban .«转委托处理组织控制数据» s0 .consentAppliesToDelegation = .no ∧
    paragraph_11897.scope .provider .permission .«转委托处理组织控制数据» s0 .consentAppliesToDelegation = .unknown := by
  decide +kernel

theorem dissolution :
    let s0 := observe [.«管理员解散组织», .«个人信息安全事件», .«最终用户依法行权»] [.«组织存续»]
    paragraph_5842.scope .provider .ban .«收存处理传输共享组织控制数据» s0 = .yes ∧
    paragraph_10161.scope .provider .duty .«提示组织数据不可逆删除匿名化后果» s0 = .yes ∧
    paragraph_12132.scope .provider .duty .«应急补救及时告知组织及最终用户并报告主管部门» s0 = .yes ∧
    paragraph_12303.scope .provider .duty .«依法删除或匿名化组织控制数据» s0 = .yes ∧
    paragraph_12303.scope .provider .duty .«依规留相关网络日志至少六个月» s0 = .yes ∧
    paragraph_15629.scope .organization .duty .«依法响应行权请求» s0 = .yes := by
  decide +kernel

theorem payment :
    let s0 := observe [.«使用相关付费应用», .«与钉钉服务协议冲突»] [.«违反法规侵权或违约»]
    paragraph_16093.scope .provider .effect .«付费限期整改限制直至终止» s0 = .no ∧
    paragraph_16379.scope .provider .power .«限期要求整改限制直至终止» s0 .paidUseAlone = .yes ∧
    paragraph_16379.scope .provider .power .«限期要求整改限制直至终止» s0 .paidBreachOnly = .no ∧
    paragraph_16670.scope .parties .priority .«认证协议优先» s0 = .yes := by
  decide +kernel

theorem storage :
    let s0 := observe [] []
    paragraph_13430.scope .user .ban .«侮辱诽谤侵权信息» s0 .common .store = .yes ∧
    paragraph_13700.scope .organization .ban .«侵害名誉肖像知识产权商业秘密等内容» s0 .common .store = .yes ∧
    paragraph_13769.scope .administrator .ban .«骚扰广告过度营销垃圾及性或性暗示内容» s0 .common .transmit = .yes ∧
    paragraph_13769.scope .administrator .ban .«骚扰广告过度营销垃圾及性或性暗示内容» s0 .common .store = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingCertified
