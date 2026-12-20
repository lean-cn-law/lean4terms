import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Complaints.Updated20260420H4a2292fc.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearComplaint
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Complaints.Updated20260420H4a2292fc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem timing :
    let s0 := observe [.«其他形式有效通知», .«认为展示播放信息侵权»] [.«已进入处理流程»]
    let s1 := observe [.«已进入处理流程», .«合格投诉», .«书面通知», .«非本人投诉», .«著作权投诉»] []
    paragraph_699.scope .user .claim .«书面要求删除屏蔽断链等» s0 = .yes ∧
    paragraph_1164.scope .provider .duty .«进入流程后五至十工作日内处理完并反馈» s0 = .no ∧
    paragraph_1240.scope .provider .effect .«接受但不鼓励» s0 = .yes ∧
    paragraph_1240.scope .provider .disclaimer .«上述时间处理完毕保证» s0 = .yes ∧
    paragraph_1164.scope .provider .duty .«进入流程后五至十工作日内处理完并反馈» s1 = .yes ∧
    paragraph_899.scope .user .duty .«另附投诉方身份证明及签章授权文件» s1 = .yes ∧
    paragraph_1028.scope .user .duty .«有效权属证明及作品样本» s1 = .yes ∧
    paragraph_389.scope .provider .duty .«采取措施» s1 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearComplaint
