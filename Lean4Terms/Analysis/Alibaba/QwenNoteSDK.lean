import Lean4Terms.Corporations.Alibaba.QwenNote.CN.SDK.Observed20261220Hb85dc862.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteSDK
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.SDK.Observed20261220Hb85dc862

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem twoLists :
    let s0 := observe [.«应用进入后台», .«使用录音定位», .«关闭定位»] []
    paragraph_170.scope .parties .effect .«下列清单适用于独立应用» s0 .notesInventory = .yes ∧
    paragraph_170.scope .parties .effect .«下列清单适用于独立应用» s0 .dingInventory = .unknown ∧
    paragraph_170.scope .parties .effect .«下列清单适用于钉钉应用» s0 .dingInventory = .yes ∧
    paragraph_926.scope .external .effect .«淘宝UT收集» s0 = .yes ∧
    paragraph_2824.scope .external .effect .«录音定位收集» s0 = .no ∧
    paragraph_2824.scope .external .duty .«停止录音定位收集» s0 = .yes := by
  decide +kernel

theorem sharing :
    let s0 := observe [.«点击分享钉钉», .«调用支付功能», .«应用异常»] [.«安卓», .«点击分享微博»]
    paragraph_3439.scope .external .effect .«分享钉钉收一次» s0 = .yes ∧
    paragraph_2986.scope .external .effect .«分享微博收一次» s0 = .no ∧
    paragraph_590.scope .external .effect .«每次发起或调用支付收集» s0 = .yes ∧
    paragraph_1860.scope .external .effect .«崩溃或异常收一次» s0 = .yes ∧
    paragraph_2158.scope .external .effect .«崩溃或异常收一次» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteSDK
