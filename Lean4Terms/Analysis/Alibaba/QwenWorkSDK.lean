import Lean4Terms.Corporations.Alibaba.QwenWork.CN.SDK.Observed20261220H43a20afd.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkSDK
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.SDK.Observed20261220H43a20afd

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem location :
    let s0 := observe [.«应用启动», .«关闭定位»] [.«使用录音定位», .«调用淘宝开放接口», .«点击分享微博»]
    paragraph_911.scope .external .effect .«淘宝UT收集» s0 (toward := some .user) = .yes ∧
    paragraph_1651.scope .external .effect .«阿里安全收集» s0 (toward := some .user) = .yes ∧
    paragraph_2479.scope .external .effect .«淘宝开放平台按需收集» s0 (toward := some .user) = .no ∧
    paragraph_2804.scope .external .duty .«停止录音定位收集» s0 (toward := some .user) = .yes ∧
    paragraph_2804.scope .external .effect .«录音定位收集» s0 (toward := some .user) = .no ∧
    paragraph_2966.scope .external .effect .«分享微博收一次» s0 (toward := some .user) = .no := by
  decide +kernel

theorem events :
    let s0 := observe [.«苹果系统», .«应用崩溃», .«点击分享钉钉»] [.«安卓», .«点击分享微信», .«点击分享朋友圈»]
    paragraph_1841.scope .external .effect .«崩溃或异常收一次» s0 (toward := some .user) = .yes ∧
    paragraph_2138.scope .external .effect .«崩溃或异常收一次» s0 (toward := some .user) = .no ∧
    paragraph_3130.scope .external .effect .«分享微信或朋友圈收一次» s0 (toward := some .user) = .no ∧
    paragraph_3409.scope .external .effect .«分享钉钉收一次» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWorkSDK
