import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Legal.Effective20261010Hd64192b4.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteLegal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Legal.Effective20261010Hd64192b4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem permission :
    let s0 := observe [.«平台书面许可»] [.«完成必要安全合规评估»]
    paragraph_336.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s0 .bothChecks = .yes ∧
    paragraph_336.scope .external .ban .«以第三方智能体或自动程序访问调用操作» s0 .writtenException = .no ∧
    paragraph_336.scope .provider .effect .«未授权第三方智能体经屏幕自动化操作» s0 = .yes ∧
    paragraph_522.scope .parties .effect .«上述限制不影响本人正常下载注册使用» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteLegal
