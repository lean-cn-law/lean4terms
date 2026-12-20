import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkLegal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem conditions :
    let s0 := observe
      [.«平台事先书面许可», .«事前明确书面许可», .«第三方智能体或自动程序», .«触发安全校验»]
      [.«完成必要安全合规评估», .«依协议用平台提供允许方式能力»]
    let s1 := observe [.«依协议用平台提供允许方式能力»] [.«事前明确书面许可», .«完成必要安全合规评估»]
    paragraph_730.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s0 .bothChecks = .yes ∧
    paragraph_730.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s0 .writtenException = .no ∧
    paragraph_730.scope .external .ban .«规避突破校验或安全措施» s0 = .yes ∧
    paragraph_730.scope .external .duty .«如实配合» s0 = .yes ∧
    paragraph_730.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s1 .bothChecks = .no := by
  decide +kernel

theorem complaint :
    let s0 := observe [.«转载涉嫌侵权», .«知产权利人认为侵权», .«收到转载反馈投诉»] [.«收到知产权利人合格通知», .«平台或关联方许可»]
    paragraph_571.scope .anyone .ban .«扫描探测系统或以自动方式等擅取用内容» s0 .common .authorize = .yes ∧
    paragraph_1463.scope .provider .duty .«及时核实依法处理» s0 = .yes ∧
    paragraph_1598.scope .anyone .permission .«经公布渠道发书面通知» s0 = .yes ∧
    paragraph_1598.scope .provider .duty .«依法尽快处理» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWorkLegal
