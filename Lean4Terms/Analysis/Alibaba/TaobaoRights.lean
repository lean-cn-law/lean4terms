import Lean4Terms.Corporations.Alibaba.Taobao.CN.LegalStatement.Effective20261007H49eebbcc.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoRights
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.LegalStatement.Effective20261007H49eebbcc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem permission :
    let s0 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«触发安全校验»] [.«完成必要安全合规评估»]
    let s1 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«完成必要安全合规评估»] []
    paragraph_450.scope .external .ban .«访问调用或操作平台产品服务» s0 = .yes ∧
    paragraph_450.scope .external .duty .«如实响应配合» s0 = .yes ∧
    paragraph_450.scope .external .ban .«访问调用或操作平台产品服务» s1 = .no ∧
    paragraph_450.scope .external .ban .«隐匿伪装身份或授权» s1 = .yes ∧
    paragraph_450.scope .external .permission .«访问调用或操作平台产品服务» s1 = .unknown := by
  decide +kernel

theorem contact :
    let s0 := observe [.«收到相应反馈投诉»] [.«收到权利人合格通知»]
    paragraph_986.scope .provider .duty .«及时核实依法处理» s0 = .yes ∧
    paragraph_1126.scope .provider .duty .«依法依规及时处理» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoRights
