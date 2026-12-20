import Lean4Terms.Corporations.Alibaba.Qwen.US.Cookies.Updated20260917Ha4510d4a.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenCookies
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.US.Cookies.Updated20260917Ha4510d4a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem choices :
    let s0 := observe [.«删除Cookie», .«列为必要», .«使用qwen_age_verification», .«使用acw_tc», .«使用_ga»] []
    paragraph_4545.scope .provider .duty .«严格遵循使用决定» s0 = .yes ∧
    paragraph_4820.scope .user .possibility .«部分功能可能异常» s0 = .yes ∧
    paragraph_5483.scope .user .effect .«无法禁用» s0 = .yes ∧
    paragraph_5902.scope .user .duty .«逐设备逐浏览器设置偏好» s0 = .yes ∧
    paragraph_2876.scope .provider .effect .«主域功能三百六十五天» s0 = .yes ∧
    paragraph_2516.scope .provider .effect .«模型及对话域安全三十分钟» s0 = .yes ∧
    paragraph_3406.scope .external .effect .«主域分析七百六十五天» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenCookies
