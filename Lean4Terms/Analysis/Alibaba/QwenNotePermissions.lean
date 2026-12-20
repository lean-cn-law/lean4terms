import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Permissions.Updated20260815He8c2c520.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNotePermissions
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Permissions.Updated20260815He8c2c520

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem position :
    let s0 := observe [.«苹果系统», .«录音»] [.«正在使用应用», .«声纹录制»]
    let s1 := observe [.«安卓», .«录音», .«A1录制», .«声纹录制»] []
    paragraph_1362.scope .provider .ban .«通过使用时权限定位» s0 = .yes ∧
    paragraph_1377.scope .provider .possibility .«获取地理位置» s0 = .no ∧
    paragraph_1426.scope .provider .possibility .«用麦克风录音» s0 = .no ∧
    paragraph_458.scope .provider .possibility .«获取精准位置» s1 = .yes ∧
    paragraph_532.scope .provider .possibility .«获取粗略位置» s1 = .yes ∧
    paragraph_1030.scope .provider .possibility .«前台服务保活» s1 = .yes ∧
    paragraph_1102.scope .provider .possibility .«用麦克风录音» s1 = .yes := by
  decide +kernel

theorem control :
    let s0 := observe [.«产品升级», .«权限种类或目的变动», .«接入第三方组件»] []
    paragraph_126.scope .user .permission .«按需管理权限» s0 = .yes ∧
    paragraph_190.scope .provider .duty .«及时调整列表» s0 = .yes ∧
    paragraph_260.scope .external .possibility .«申请或使用系统权限» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNotePermissions
