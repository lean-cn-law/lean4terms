import Lean4Terms.Corporations.Alibaba.Youku.CN.Rights.Effective20261013H2d429c9d.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuStatement
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.CN.Rights.Effective20261013H2d429c9d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem agent :
    let s0 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«触发安全校验»] [.«完成必要安全合规评估»]
    let s1 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«完成必要安全合规评估», .«优酷或关联方许可»] []
    paragraph_813.scope .external .ban .«访问调用操作产品服务» s0 = .yes ∧
    paragraph_813.scope .external .duty .«如实响应配合» s0 = .yes ∧
    paragraph_813.scope .external .ban .«访问调用操作产品服务» s1 = .no ∧
    paragraph_813.scope .external .permission .«访问调用操作产品服务» s1 = .unknown ∧
    paragraph_813.scope .external .ban .«伪装或隐匿身份授权» s1 = .yes ∧
    paragraph_321.scope .anyone .ban .«扫描探测优酷系统» s1 .common .assist = .no := by
  decide +kernel

theorem complaint :
    let s0 := observe [.«权利人认为被侵权»] [.«收到权利人合格通知»]
    let s1 := observe [.«收到权利人合格通知»] []
    paragraph_660.scope .user .permission .«经知识产权平台投诉» s0 = .yes ∧
    paragraph_660.scope .provider .duty .«依法依规及时处理» s0 = .no ∧
    paragraph_660.scope .provider .duty .«依法依规及时处理» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuStatement
