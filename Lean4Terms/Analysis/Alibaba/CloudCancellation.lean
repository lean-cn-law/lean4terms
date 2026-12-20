import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudCancellation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem verification :
    let s0 := observe [.«正式提交注销申请», .«正在自动核查», .«发现费用未结清»] [.«核查确认符合注销条件»]
    let s1 := observe [.«核查失败», .«仍想注销», .«发现账号遭投诉», .«注销期间»] []
    paragraph_221.scope .provider .duty .«依注销提示逐一核查用户及账号» s0 = .yes ∧
    paragraph_221.scope .parties .effect .«注销协议生效» s0 = .no ∧
    paragraph_430.scope .provider .effect .«自动核查不能强制停止» s0 = .yes ∧
    paragraph_430.scope .provider .effect .«自动删除账号» s0 = .no ∧
    paragraph_493.scope .provider .effect .«提示错误自动终止且不自动恢复» s0 = .yes ∧
    paragraph_493.scope .user .duty .«按提示完成准备后重新申请» s1 = .yes ∧
    paragraph_642.scope .provider .power .«无须另获同意终止注销» s1 = .yes := by
  decide +kernel

theorem waiver :
    let s0 := observe [.«主动注销完成», .«新持有人注册成功», .«注销保护期已过»] []
    let s1 := observe [.«主动注销完成»] []
    paragraph_902.scope .user .effect .«不当然免减此前账户行为及责任» s0 = .yes ∧
    paragraph_1096.scope .provider .noDuty .«展示披露相关信息或恢复找回数据或其他服务» s0 = .yes ∧
    paragraph_1204.scope .external .permission .«申请注册该账号» s0 = .yes ∧
    paragraph_1204.scope .external .disclaimer .«承担注销前账号行为责任» s0 = .yes ∧
    paragraph_1204.scope .external .permission .«申请注册该账号» s1 = .unknown := by
  decide +kernel

theorem conflict :
    let s0 := observe [.«与以前签署的有关条款冲突», .«注销协议内容或执行争议»] [.«协商不成»]
    paragraph_1428.scope .parties .priority .«注销协议优先» s0 = .yes ∧
    paragraph_1365.scope .parties .permission .«向平台所在地有管辖权法院起诉» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudCancellation
