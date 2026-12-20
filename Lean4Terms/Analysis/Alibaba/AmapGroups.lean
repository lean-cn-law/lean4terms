import Lean4Terms.Corporations.Alibaba.Amap.CN.Group.Effective20230925H18119677.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapGroups
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Group.Effective20230925H18119677

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem permissionOnly :
    let s0 := observe [.«开启定位权限», .«特殊类型群组»] [.«开启群组共享开关»]
    let s1 := observe [.«开启定位权限», .«开启群组共享开关», .«使用群组服务»] [.«特殊类型群组»]
    let s2 := observe [.«开启定位权限», .«开启群组共享开关», .«特殊类型群组»] []
    paragraph_1008.scope .provider .effect .«自动执行位置共享» s0 = .no ∧
    paragraph_1008.scope .provider .effect .«后台持续记录位置» s0 = .no ∧
    paragraph_1008.scope .user .effect .«无法完整使用位置共享» s0 = .yes ∧
    paragraph_1008.scope .user .permission .«使用群组其他功能» s0 = .yes ∧
    paragraph_1008.scope .provider .effect .«自动执行位置共享» s1 = .yes ∧
    paragraph_1736.scope .provider .effect .«使用期间实时向他人共享位置» s1 = .yes ∧
    paragraph_1008.scope .provider .effect .«后台持续记录位置» s1 = .no ∧
    paragraph_1008.scope .provider .effect .«后台持续记录位置» s2 = .yes := by
  decide +kernel

theorem invitation :
    let s0 := observe [.«关闭剪切板使用», .«第三方链接申请入群»] [.«符合要求»]
    paragraph_1322.scope .user .effect .«口令功能无法正常使用» s0 = .yes ∧
    paragraph_1639.scope .provider .effect .«引导补充开启» s0 = .yes ∧
    paragraph_792.scope .external .effect .«钉钉回传聊天信息» s0 = .unknown := by
  decide +kernel

theorem moderation :
    let s0 := observe [.«用户举报用户群组违规»] [.«群组违规»]
    let s1 := observe [.«用户举报用户群组违规», .«群组违规», .«群主», .«成员违法违规»] []
    paragraph_2655.scope .provider .power .«强制解散群组» s0 .reportSuffices = .yes ∧
    paragraph_2655.scope .provider .power .«强制解散群组» s0 .violationRequired = .no ∧
    paragraph_2162.scope .user .duty .«立即处理成员违法违规» s1 = .yes ∧
    paragraph_2655.scope .provider .power .«强制解散群组» s1 .violationRequired = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapGroups
