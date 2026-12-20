import Lean4Terms.Corporations.Alibaba.DingTalk.US.Voiceprint.Effective20250828Hd7ebc6ae.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingVoiceprint
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.US.Voiceprint.Effective20250828Hd7ebc6ae

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem tags :
    let s0 := observe [.«听记所有者», .«手动标记发言人有异议», .«本人主动开启声纹»] [.«听记所属组织已开启声纹»]
    let s1 := observe [.«本人主动开启声纹», .«听记所属组织已开启声纹», .«启用声纹服务», .«同组织他人录音»] []
    paragraph_1787.scope .user .permission .«使用声纹识别» s0 = .no ∧
    paragraph_1787.scope .user .permission .«手动标记发言人» s0 = .yes ∧
    paragraph_1787.scope .user .permission .«联系所有者修改» s0 (toward := some .otherUser) = .yes ∧
    paragraph_1787.scope .user .permission .«使用声纹识别» s1 = .yes ∧
    paragraph_3031.scope .provider .effect .«匹配验证并写入展示发言人标注» s1 = .yes := by
  decide +kernel

theorem withdraw :
    let s0 := observe [.«已撤回声纹授权»] []
    paragraph_4096.scope .provider .duty .«删除声纹特征» s0 = .yes ∧
    paragraph_4096.scope .provider .duty .«主动删除个人信息» s0 = .unknown ∧
    paragraph_4096.scope .parties .effect .«不影响既往基于同意的处理» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingVoiceprint
