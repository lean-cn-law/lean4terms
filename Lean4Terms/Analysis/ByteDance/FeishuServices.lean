import Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f.Agreement

namespace Lean4Terms.Analysis.ByteDance.FeishuServices
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem personalScope :
    let s0 := observe [.«个人用户», .«已注册个人账号», .«已登录», .«法律及协议允许», .«企业管理或办公协作目的»] []
    let s1 := observe [.«个人用户», .«已注册个人账号»] [.«企业管理或办公协作目的»]
    paragraph_1057.scope .user .permission .«个人用途使用飞书» s0 = .yes ∧
    paragraph_1057.scope .user .permission .«删除个人内容或个人信息» s0 = .yes ∧
    paragraph_8746.scope .user .ban .«使用飞书» s0 = .no ∧
    paragraph_1057.scope .user .permission .«个人用途使用飞书» s1 = .yes ∧
    paragraph_8746.scope .user .ban .«使用飞书» s1 = .yes := by
  decide +kernel

theorem lossOfRole :
    let s0 := observe [.«失去授权身份»] [.«企业处置指示»]
    let s1 := observe [.«失去授权身份», .«企业处置指示»] []
    paragraph_1414.scope .provider .power .«删除身份下内容» s0 = .no ∧
    paragraph_1414.scope .provider .power .«转移身份下内容» s0 = .no ∧
    paragraph_1414.scope .provider .power .«删除身份下内容» s1 = .yes ∧
    paragraph_1414.scope .provider .power .«转移身份下内容» s1 = .yes ∧
    paragraph_1414.scope .provider .duty .«删除身份下内容» s1 = .unknown ∧
    paragraph_4769.scope .provider .effect .«对应飞书不能登录使用» s1 = .unknown := by
  decide +kernel

theorem evidenceAtFreeze :
    let s0 := observe [.«飞书内使用账号», .«被投诉», .«投诉方已举证»] []
    let s1 := observe [.«飞书内使用账号», .«被投诉», .«投诉方已举证»] [.«按要求提供反证»]
    let s2 := observe [.«飞书内使用账号», .«被投诉», .«投诉方已举证», .«按要求提供反证»] []
    paragraph_4611.scope .provider .possibility .«冻结或限制全部或部分功能» s0 = .unknown ∧
    paragraph_4611.scope .provider .possibility .«冻结或限制全部或部分功能» s1 = .yes ∧
    paragraph_4611.scope .provider .possibility .«冻结或限制全部或部分功能» s2 = .no := by
  decide +kernel

theorem offboarding :
    let s0 := observe [.«统一账号登录飞书», .«统一账号已注销», .«从服务中删除用户内容»] []
    paragraph_4213.scope .provider .effect .«对应飞书全部或部分不可用» s0 = .yes ∧
    paragraph_4769.scope .provider .effect .«对应飞书不能登录使用» s0 = .yes ∧
    paragraph_4769.scope .provider .duty .«依约依法届期删除对应文件数据» s0 = .yes ∧
    paragraph_11680.scope .otherUser .possibility .«继续使用或允许他人使用副本» s0 = .yes ∧
    paragraph_11680.scope .otherUser .permission .«继续使用或允许他人使用副本» s0 = .unknown := by
  decide +kernel

theorem contentAndAccess :
    let s0 := observe [.«条款范围内», .«经本服务», .«飞书内容»] [.«许可已撤销», .«飞书或授权方事先书面同意», .«飞书或权利人书面同意»]
    let s1 := observe [.«条款范围内», .«经本服务», .«飞书内容», .«飞书或权利人书面同意»] [.«许可已撤销»]
    paragraph_6795.scope .user .permission .«访问飞书内容» s0 = .yes ∧
    paragraph_6795.scope .user .ban .«复制改编重制» s0 = .yes ∧
    paragraph_14653.scope .user .ban .«使用飞书内容» s0 .common .allow = .yes ∧
    paragraph_14653.scope .user .ban .«使用飞书内容» s1 = .no ∧
    paragraph_6795.scope .user .permission .«访问飞书内容» s1 = .yes := by
  decide +kernel

theorem sharingAndCopies :
    let s0 := observe [.«分享给该用户», .«从服务中删除用户内容», .«向对方明确说明限制»] []
    let s1 := observe [.«分享给该用户», .«从服务中删除用户内容»] [.«向对方明确说明限制»]
    paragraph_11293.scope .otherUser .permission .«免费无限制使用分享内容» s0 = .no ∧
    paragraph_11680.scope .otherUser .possibility .«继续使用或允许他人使用副本» s0 = .yes ∧
    paragraph_11293.scope .otherUser .permission .«免费无限制使用分享内容» s1 = .yes ∧
    paragraph_12124.scope .user .ban .«使用复制转载传播播放展示出售或许可他人内容» s1 = .unknown := by
  decide +kernel

theorem thirdPartyControl :
    let s0 := observe [.«管理员获企业授权», .«拟开通并提供成员个人信息»] [.«管理员同意»]
    let s1 := observe [.«管理员获企业授权», .«拟开通并提供成员个人信息», .«管理员同意»] []
    paragraph_10670.scope .user .duty .«充分说明并取得成员明确同意» s0 = .yes ∧
    paragraph_10670.scope .organization .duty .«充分说明并取得成员明确同意» s0 = .yes ∧
    paragraph_12730.scope .provider .ban .«共享企业控制数据» s0 = .yes ∧
    paragraph_10670.scope .organization .duty .«充分说明并取得成员明确同意» s1 = .yes ∧
    paragraph_12730.scope .provider .ban .«共享企业控制数据» s1 = .no := by
  decide +kernel

theorem disclosureNotice :
    let s0 := observe [.«被强制向第三方披露», .«法律法规依据»] [.«法律禁止通知»]
    let s1 := observe [.«被强制向第三方披露», .«法律法规依据», .«法律禁止通知»] []
    paragraph_14129.scope .provider .ban .«向第三方披露企业数据» s0 = .no ∧
    paragraph_14129.scope .provider .duty .«商业可行方式事先通知» s0 = .yes ∧
    paragraph_14129.scope .provider .duty .«商业可行方式事先通知» s1 = .no := by
  decide +kernel

theorem improvementChannels :
    let s0 := observe [.«基础版企业», .«授权用户使用飞书AI», .«该次上传产生的企业数据», .«分析提升飞书AI目的»] [.«主动提交AI反馈»]
    let s1 := observe
      [.«授权用户使用飞书AI», .«该次上传产生的企业数据», .«分析提升飞书AI目的», .«企业用户数据»]
      [.«基础版企业», .«主动提交AI反馈»]
    let s2 := observe [.«主动提交AI反馈», .«含个人或授权用户个人信息»] [.«基础版企业»]
    paragraph_6427.scope .provider .effect .«收集反馈和相关输入输出改进功能» s0 = .no ∧
    paragraph_13846.scope .provider .permission .«使用企业数据分析提升飞书AI» s0 = .yes ∧
    paragraph_6427.scope .provider .effect .«收集反馈和相关输入输出改进功能» s1 = .no ∧
    paragraph_13846.scope .provider .permission .«使用企业数据分析提升飞书AI» s1 = .no ∧
    paragraph_13846.scope .provider .effect .«本目的不使用非基础版企业数据» s1 = .yes ∧
    paragraph_6427.scope .provider .effect .«收集反馈和相关输入输出改进功能» s2 = .yes ∧
    paragraph_6427.scope .provider .duty .«匿名化反馈涉及的个人信息» s2 = .yes ∧
    paragraph_13846.scope .provider .permission .«使用企业数据分析提升飞书AI» s2 = .no := by
  decide +kernel

theorem noOwnershipInference :
    let s0 := observe [] []
    paragraph_5883.scope .provider .effect .«不主张输出权利» s0 = .yes ∧
    paragraph_6230.scope .user .ban .«商用输出» s0 = .yes ∧
    paragraph_6230.scope .user .permission .«商用输出» s0 = .unknown := by
  decide +kernel

theorem exceptionToCap :
    let s0 := observe [.«法律允许», .«发生损失赔偿责任», .«所列损失类型», .«法律明确另定»] []
    paragraph_16412.scope .provider .disclaimer .«间接偶然衍生惩罚特殊等损失» s0 = .yes ∧
    paragraph_16412.scope .provider .effect .«上限为损失或违约当月已付服务费» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.FeishuServices
