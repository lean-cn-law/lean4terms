import Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0.Agreement

namespace Lean4Terms.Analysis.Alibaba.NotesFeedback
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem rating :
    let s0 := observe [.«点击负面反馈»] [.«主动选择服务优化», .«主动授权听记优化»]
    let s1 := observe [.«主动选择服务优化», .«主动授权听记优化», .«同意反馈规则», .«使用听记优化服务», .«点击负面反馈»] []
    paragraph_569.scope .provider .duty .«在页面询问优化建议» s0 = .yes ∧
    paragraph_603.scope .provider .effect .«依第三条处理个人信息供听记质量优化» s0 = .no ∧
    paragraph_654.scope .provider .duty .«只作匿名统计» s0 = .yes ∧
    paragraph_654.scope .provider .ban .«使用听记内容优化服务» s0 = .yes ∧
    paragraph_754.scope .parties .effect .«不影响钉钉听记其他功能» s0 = .yes ∧
    paragraph_603.scope .provider .effect .«依第三条处理个人信息供听记质量优化» s1 = .yes ∧
    paragraph_654.scope .provider .ban .«使用听记内容优化服务» s1 = .no ∧
    paragraph_754.scope .provider .effect .«自行或委托合作模型方经模型处理» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.NotesFeedback
