import Lean4Terms.Corporations.Alibaba.Taobao.US.LegalStatement.Effective20261019Hf0e3772a.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoLegal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.US.LegalStatement.Effective20261019Hf0e3772a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem publicUse :
    let s0 := observe [.«服务方或关联方许可», .«属第三方代理或自动化程序»] [.«事先明确书面许可»]
    let s1 := observe [.«属第三方代理或自动化程序», .«事先明确书面许可», .«触发验证»] []
    let s2 := observe [.«属第三方代理或自动化程序», .«事先明确书面许可», .«完成必要安全及合规评估»] []
    paragraph_933.scope .anyone .ban .«获取或使用站内内容» s0 .common .assist = .no ∧
    paragraph_1585.scope .external .ban .«访问使用操作相关产品或服务» s0 = .yes ∧
    paragraph_1585.scope .external .ban .«访问使用操作相关产品或服务» s1 = .unknown ∧
    paragraph_1585.scope .external .duty .«如实配合验证» s1 = .yes ∧
    paragraph_1585.scope .external .ban .«访问使用操作相关产品或服务» s2 = .no ∧
    paragraph_1585.scope .external .permission .«访问使用操作相关产品或服务» s2 = .unknown ∧
    paragraph_1585.scope .external .ban .«隐瞒虚报身份或授权状态» s2 = .yes := by
  decide +kernel

theorem rightsHolder :
    let s0 := observe [.«权利人», .«认为平台内容侵权», .«收到反馈或投诉»] []
    let s1 := observe [.«收到权利人合格通知»] []
    paragraph_4468.scope .anyone .permission .«经阿里知识产权保护平台投诉» s0 = .yes ∧
    paragraph_4468.scope .provider .duty .«依法依规及时处理» s0 = .unknown ∧
    paragraph_3264.scope .provider .duty .«及时核实并依法处理» s0 = .yes ∧
    paragraph_4468.scope .provider .duty .«依法依规及时处理» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoLegal
