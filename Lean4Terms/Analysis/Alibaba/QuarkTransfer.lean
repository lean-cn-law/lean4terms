import Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkTransfer
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem continuity :
    let s0 := observe [.«变更日或之后», .«仅本次主体变更», .«既有用户»] []
    let s1 := observe [.«变更日或之后», .«既有用户»] [.«仅本次主体变更»]
    paragraph_31.scope .provider .effect .«广州市动悦承接广州市动景运营» s0 = .yes ∧
    paragraph_31.scope .parties .effect .«共同履行用户隐私等协议规则» s0 = .yes ∧
    paragraph_31.scope .provider .effect .«不影响已有服务和权益» s0 = .yes ∧
    paragraph_31.scope .provider .effect .«不影响已有服务和权益» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkTransfer
