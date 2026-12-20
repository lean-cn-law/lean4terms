import Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21.Agreement

namespace Lean4Terms.Analysis.ByteDance.FeishuAccount
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Doubao.CN.FeishuLogin.Effective20261202He3ff3f21

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem twoIdentities :
    let s0 := observe [.«同手机号», .«双身份», .«企业账号»] []
    paragraph_679.scope .provider .possibility .«同时关联个人和企业账号» s0 = .yes ∧
    paragraph_679.scope .provider .effect .«个人与企业分别适用相应规则» s0 = .yes ∧
    paragraph_679.scope .organization .power .«管理控制账号信息及账号数据» s0 = .yes ∧
    paragraph_54.scope .provider .effect .«飞书或关联方提供企业账号» s0 = .yes := by
  decide +kernel

theorem joinedNotActive :
    let s0 := observe [.«主动申请», .«申请获准»] [.«已登录该组织身份», .«受邀»]
    let s1 := observe [.«主动申请», .«申请获准», .«已登录该组织身份»] [.«受邀»]
    paragraph_1340.scope .provider .effect .«组织身份创建» s0 = .yes ∧
    paragraph_1340.scope .provider .effect .«组织身份激活» s0 = .no ∧
    paragraph_1340.scope .provider .effect .«组织身份激活» s1 = .yes := by
  decide +kernel

theorem webAndData :
    let s0 := observe [.«个人账号», .«同一设备», .«同一浏览器», .«已登录任一体系网页端»] [.«另行同意», .«特定关联功能必需»]
    let s1 := observe [.«个人账号», .«同一设备», .«同一浏览器», .«已登录任一体系网页端», .«特定关联功能必需»] [.«另行同意»]
    paragraph_3670.scope .provider .effect .«同步网页登录态» s0 = .yes ∧
    paragraph_3488.scope .provider .effect .«默认不因账号服务跨产品同步使用信息» s0 = .yes ∧
    paragraph_3670.scope .provider .effect .«同步网页登录态» s1 = .yes ∧
    paragraph_3488.scope .provider .effect .«默认不因账号服务跨产品同步使用信息» s1 = .no := by
  decide +kernel

theorem companyData :
    let s0 := observe [.«企业账号», .«登录所列企业产品», .«统一登录身份或权限管理需要», .«体系内产品使用信息»] []
    paragraph_3784.scope .provider .effect .«按需同步企业账号身份及管理数据» s0 = .yes ∧
    paragraph_5450.scope .provider .effect .«默认不因账号服务跨产品同步使用信息» s0 = .yes := by
  decide +kernel

theorem removalVersusDeparture :
    let s0 := observe [.«企业账号», .«被企业移除»] [.«离职», .«企业账号注销»]
    let s1 := observe [.«企业账号», .«被企业移除», .«离职»] [.«企业账号注销»]
    paragraph_4045.scope .provider .duty .«收回相关产品访问权限» s0 = .yes ∧
    paragraph_7158.scope .provider .duty .«设置必要离职缓冲期» s0 = .yes ∧
    paragraph_8760.scope .provider .effect .«文档日程群组应用等依设置转交主管或按规则删停» s0 = .no ∧
    paragraph_8760.scope .provider .effect .«文档日程群组应用等依设置转交主管或按规则删停» s1 = .yes := by
  decide +kernel

theorem statutoryRetention :
    let s0 := observe [.«个人账号», .«账号已注销», .«法定留存要求»] []
    paragraph_8578.scope .provider .effect .«停止提供服务» s0 = .yes ∧
    paragraph_8578.scope .provider .duty .«删除或匿名化账号信息» s0 = .no ∧
    paragraph_8578.scope .provider .duty .«单独存储法定留存信息» s0 = .yes ∧
    paragraph_8578.scope .provider .ban .«日常业务使用留存信息» s0 = .yes ∧
    paragraph_7053.scope .provider .duty .«删除或匿名化个人信息» s0 = .no := by
  decide +kernel

theorem differentExitPaths :
    let s0 := observe [.«授权用户», .«满足注销协议», .«企业账号», .«企业下授权用户开通使用», .«管理员代表企业»] [.«企业同意»]
    let s1 := observe [.«授权用户», .«满足注销协议», .«企业账号», .«企业同意»] []
    paragraph_8760.scope .user .power .«经设置注销企业账号» s0 = .no ∧
    paragraph_10563.scope .user .power .«注销授权账号» s0 = .yes ∧
    paragraph_8760.scope .user .power .«经设置注销企业账号» s1 = .yes := by
  decide +kernel

theorem emergencyReview :
    let s0 := observe [.«企业账号违规», .«企业级处置», .«企业账号处理结果有异议»] [.«涉嫌违法», .«紧急安全风险»]
    let s1 := observe [.«企业账号违规», .«企业级处置», .«紧急安全风险», .«企业账号处理结果有异议»] [.«涉嫌违法»]
    paragraph_11069.scope .provider .duty .«事先通知企业管理员» s0 = .yes ∧
    paragraph_11069.scope .provider .duty .«给予合理整改期» s0 = .yes ∧
    paragraph_11069.scope .provider .duty .«事先通知企业管理员» s1 = .no ∧
    paragraph_11069.scope .provider .duty .«给予合理整改期» s1 = .no ∧
    paragraph_11069.scope .provider .duty .«妥善处理剩余订阅点数等权益» s1 = .yes ∧
    paragraph_11069.scope .user .permission .«申请复核» s1 = .yes ∧
    paragraph_11069.scope .organization .permission .«申请复核» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.FeishuAccount
