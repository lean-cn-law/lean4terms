import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingAIPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem inputs :
    let s0 := observe [.«受托模型提供方», .«受托处理AI组织控制数据»] [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI», .«市场第三方AI»]
    let s1 := observe [.«市场第三方AI»] []
    paragraph_662.scope .parties .effect .«本规则不适用» s0 = .no ∧
    paragraph_1215.scope .provider .ban .«输入用于模型训练优化» s0 = .yes ∧
    paragraph_1215.scope .external .ban .«输入用于模型训练优化» s0 (toward := some .user) = .yes ∧
    paragraph_1328.scope .provider .duty .«仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出» s0 = .yes ∧
    paragraph_662.scope .parties .effect .«本规则不适用» s1 = .yes ∧
    paragraph_662.scope .provider .effect .«仅提供上架分发» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingAIPrivacy
