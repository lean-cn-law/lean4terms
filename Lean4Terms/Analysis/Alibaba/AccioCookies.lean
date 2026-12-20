import Lean4Terms.Corporations.Alibaba.Accio.US.Cookies.Effective20250127H32ac7a34.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioCookies
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.US.Cookies.Effective20250127H32ac7a34

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem browser :
    let s0 := observe [.«浏览器拦截必要Cookie», .«已调浏览器隐私», .«屏蔽Cookie»] [.«已调移动设备隐私»]
    let s1 := observe [.«已调浏览器隐私», .«已调移动设备隐私»] []
    paragraph_3653.scope .parties .effect .«必要Cookie不能禁用» s0 = .yes ∧
    paragraph_3653.scope .user .effect .«部分网站功能失效» s0 = .yes ∧
    paragraph_6006.scope .parties .effect .«移动设备继续收集» s0 = .yes ∧
    paragraph_6006.scope .parties .effect .«浏览器继续收集» s0 = .no ∧
    paragraph_6900.scope .user .possibility .«无法登录或失去相关功能与偏好» s0 = .yes ∧
    paragraph_6006.scope .parties .effect .«移动设备继续收集» s1 = .no ∧
    paragraph_6006.scope .parties .effect .«浏览器继续收集» s1 = .no ∧
    paragraph_5892.scope .user .permission .«使用Cookie同意管理工具» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioCookies
