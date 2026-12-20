import Lean4Terms.Corporations.ByteDance.Lark.US.UserServices.Effective20260122H31116d90.Agreement

namespace Lean4Terms.Analysis.ByteDance.LarkUsers
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Lark.US.UserServices.Effective20260122H31116d90

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem individualMeeting :
    let s0 := observe [.«个人用户», .«支持免注册», .«商业或职业用途»] [.«登录或适当操作»]
    let s1 := observe [.«个人用户», .«登录或适当操作», .«法律及协议允许»] []
    paragraph_3577.scope .user .permission .«免注册使用部分服务» s0 = .yes ∧
    paragraph_3577.scope .user .permission .«删除个人内容或个人信息» s0 = .no ∧
    paragraph_3577.scope .user .permission .«删除个人内容或个人信息» s1 = .yes := by
  decide +kernel

theorem externalControl :
    let s0 := observe [.«授权用户», .«资料置于客户工作区», .«提交客户数据»] [.«与客户有权属约定»]
    let s1 := observe [.«授权用户», .«资料置于客户工作区», .«提交客户数据», .«与客户有权属约定»] []
    paragraph_4806.scope .external .effect .«享有工作区客户数据权利并控制» s0 = .yes ∧
    paragraph_4806.scope .external .power .«管理集成权限留存导出» s0 = .yes ∧
    paragraph_4806.scope .external .effect .«享有工作区客户数据权利并控制» s1 = .no ∧
    paragraph_4806.scope .user .effect .«客户资料权属依双方协议» s1 = .yes ∧
    paragraph_4806.scope .external .power .«管理集成权限留存导出» s1 = .yes := by
  decide +kernel

theorem licenseAndContent :
    let s0 := observe [.«条款范围内», .«经本服务», .«明示用途许可»] [.«许可已撤销», .«平台或相应许可方事先书面同意»]
    let s1 := observe [.«条款范围内», .«经本服务», .«许可已撤销», .«平台或相应许可方事先书面同意»] [.«明示用途许可»]
    paragraph_8775.scope .user .permission .«访问Lark内容» s0 = .yes ∧
    paragraph_8775.scope .provider .power .«无需理由随时终止许可» s0 = .yes ∧
    paragraph_9222.scope .user .ban .«复制重制Lark内容» s0 = .yes ∧
    paragraph_9222.scope .user .ban .«使用Lark内容» s0 = .no ∧
    paragraph_8775.scope .user .permission .«访问Lark内容» s1 = .no ∧
    paragraph_9222.scope .user .ban .«复制重制Lark内容» s1 = .no ∧
    paragraph_9222.scope .user .ban .«使用Lark内容» s1 = .yes := by
  decide +kernel

theorem onlyAccused :
    let s0 := observe [.«被指侵犯知识产权», .«情形适当»] [.«用户侵害他人著作权等知识产权», .«侵犯知识产权»]
    paragraph_17479.scope .provider .power .«暂停禁用终止账号或访问» s0 = .no ∧
    paragraph_19990.scope .provider .power .«无预告阻止访问或停用终止账号» s0 = .yes ∧
    paragraph_19990.scope .provider .duty .«无预告阻止访问或停用终止账号» s0 = .unknown := by
  decide +kernel

theorem accountDeletion :
    let s0 := observe [.«选择删除账号», .«从服务中删除用户内容»] []
    paragraph_7906.scope .user .effect .«无法取回所加资料» s0 = .yes ∧
    paragraph_15794.scope .otherUser .possibility .«继续使用或允许他人使用副本» s0 = .yes ∧
    paragraph_15794.scope .otherUser .permission .«继续使用或允许他人使用副本» s0 = .unknown := by
  decide +kernel

theorem lossExceptions :
    let s0 := observe [.«依赖输出作为或不作为致损», .«使用输出», .«法律允许»] [.«法律要求担责»]
    let s1 := observe [.«依赖输出作为或不作为致损», .«使用输出», .«法律要求担责»] []
    paragraph_25344.scope .group .disclaimer .«依赖输出损失» s0 = .yes ∧
    paragraph_23042.scope .user .duty .«审查验证及决定输出用途» s0 = .yes ∧
    paragraph_25344.scope .group .disclaimer .«依赖输出损失» s1 = .no ∧
    paragraph_23042.scope .user .duty .«审查验证及决定输出用途» s1 = .yes := by
  decide +kernel

theorem language :
    let s0 := observe [.«法律允许», .«英文与译本冲突»] [.«适用译本明确另定»]
    let s1 := observe [.«法律允许», .«英文与译本冲突», .«适用译本明确另定»] []
    paragraph_33953.scope .provider .priority .«英文优先» s0 = .yes ∧
    paragraph_33953.scope .provider .priority .«英文优先» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.LarkUsers
