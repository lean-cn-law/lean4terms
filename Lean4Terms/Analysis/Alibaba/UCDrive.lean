import Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCDrive
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.Drive.Effective20250717H3e90f273

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem link :
    let s0 := observe [.«点击第三方网盘分享链接», .«第三方账号登录», .«文件分享»] []
    paragraph_1591.scope .user .effect .«视为开通UC网盘» s0 = .yes ∧
    paragraph_1992.scope .user .duty .«提供手机号完成账号核验» s0 = .yes ∧
    paragraph_2701.scope .user .duty .«保证数据权利完整或获明确授权且不侵权» s0 .common .share = .yes ∧
    paragraph_2529.scope .user .duty .«立即通知» s0 = .unknown := by
  decide +kernel

theorem quota :
    let s0 := observe [.«容量调整», .«原存储超出调整后容量»] [.«取消网盘服务», .«终止网盘服务»]
    let s1 := observe [.«取消网盘服务»] [.«容量调整»]
    paragraph_1462.scope .provider .duty .«至少提前七日公示» s0 = .yes ∧
    paragraph_1462.scope .provider .ban .«强删超出新限额的原存数据» s0 = .yes ∧
    paragraph_5737.scope .user .possibility .«存储信息无法恢复» s0 = .no ∧
    paragraph_1462.scope .provider .ban .«强删超出新限额的原存数据» s1 = .no ∧
    paragraph_5737.scope .provider .noDuty .«提供理由或通知用户» s1 = .yes ∧
    paragraph_5737.scope .user .effect .«服务权利立即终止» s1 = .yes ∧
    paragraph_5737.scope .user .possibility .«存储信息无法恢复» s1 = .yes := by
  decide +kernel

theorem copyright :
    let s0 := observe [.«上传内容允许他人访问或分发», .«收到侵权通知»] [.«收到合格侵权通知»]
    paragraph_5093.scope .user .duty .«立即删除或阻断访问» s0 = .yes ∧
    paragraph_5093.scope .user .duty .«同时联系通知人» s0 = .yes ∧
    paragraph_5150.scope .provider .duty .«依法处理且按要求删除或阻断访问» s0 = .no := by
  decide +kernel

theorem loss :
    let s0 := observe [.«停用后新机主登录致资料损害»] [.«停用前销号», .«停用前换绑», .«停用前解绑»]
    let s1 := observe [.«停用后新机主登录致资料损害», .«停用前换绑»] []
    paragraph_5935.scope .user .liability .«新机主登录窃取篡改删除资料的损害» s0 = .yes ∧
    paragraph_5935.scope .user .liability .«新机主登录窃取篡改删除资料的损害» s1 = .no := by
  decide +kernel

theorem free :
    let s0 := observe [.«不可抗力有实质影响», .«变更中断或终止服务»] [.«免费服务»]
    paragraph_5252.scope .provider .power .«随时变更中断终止部分全部网络服务» s0 = .yes ∧
    paragraph_5252.scope .provider .noDuty .«通知» s0 = .no ∧
    paragraph_5252.scope .provider .effort .«商业合理措施保障权益» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCDrive
