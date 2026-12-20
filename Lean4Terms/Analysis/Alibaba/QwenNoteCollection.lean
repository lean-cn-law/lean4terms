import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Collection.Observed20261220Had1018f7.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteCollection
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Collection.Observed20261220Had1018f7

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem typed :
    let s0 := observe [.«实时转写或翻译», .«分享»] [.«上传音频文件», .«主动跳转第三方应用分享»]
    let s1 := observe [.«主动跳转第三方应用分享», .«上传音频文件»] []
    paragraph_233.scope .provider .possibility .«收无线强度标识传感器及位置» s0 = .yes ∧
    paragraph_308.scope .provider .possibility .«收无线强度标识位置网络日志» s0 = .no ∧
    paragraph_424.scope .provider .possibility .«收目标应用安装信息» s0 = .no ∧
    paragraph_460.scope .provider .possibility .«收含收藏分享历史的服务日志» s0 = .yes ∧
    paragraph_308.scope .provider .possibility .«收无线强度标识位置网络日志» s1 = .yes ∧
    paragraph_424.scope .provider .possibility .«收目标应用安装信息» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteCollection
