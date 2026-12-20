import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b.Agreement

namespace Lean4Terms.Analysis.Alibaba.NotesVoice
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem gate :
    let s0 := observe [.«组织或团队已开启声纹», .«听记所有者»] [.«本人主动开启声纹»]
    let s1 := observe [.«组织或团队已开启声纹», .«本人主动开启声纹», .«启用声纹服务», .«可分享协作文档», .«有权查看纪要»] []
    paragraph_572.scope .user .permission .«使用声纹识别» s0 = .no ∧
    paragraph_572.scope .user .permission .«手动标记发言人» s0 = .yes ∧
    paragraph_572.scope .user .permission .«使用声纹识别» s1 = .yes ∧
    paragraph_769.scope .provider .possibility .«在本人或他人录音会议纪要中比对» s1 = .yes ∧
    paragraph_979.scope .otherUser .effect .«可见发言人标注» s1 (toward := some .user) = .yes ∧
    paragraph_1347.scope .provider .duty .«为本目的定期更新声纹» s1 = .yes := by
  decide +kernel

theorem remove :
    let s0 := observe [.«已撤回声纹授权»] [.«启用声纹服务»]
    paragraph_1347.scope .provider .duty .«为本目的定期更新声纹» s0 = .no ∧
    paragraph_1347.scope .provider .duty .«删除声纹特征» s0 = .yes ∧
    paragraph_1347.scope .parties .effect .«不影响既往基于同意的处理» s0 = .yes ∧
    paragraph_979.scope .otherUser .effect .«可见发言人标注» s0 (toward := some .user) = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.NotesVoice
