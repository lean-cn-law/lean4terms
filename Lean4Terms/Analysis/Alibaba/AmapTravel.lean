import Lean4Terms.Corporations.Alibaba.Amap.CN.Travel.Observed20261220H498d2998.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapTravel
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Travel.Observed20261220H498d2998

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem interface :
    let s0 := observe [.«第三方票务发生问题», .«第三方票务致损», .«为出行人卡片及订单展示»] []
    let s1 := observe [] [.«为出行人卡片及订单展示», .«第三方票务发生问题»]
    paragraph_61.scope .provider .effect .«仅提供查询及订票链接接口且结果仅供参考» s0 = .yes ∧
    paragraph_176.scope .user .duty .«按第三方规则协商» s0 = .yes ∧
    paragraph_176.scope .provider .disclaimer .«第三方票务损失» s0 = .yes ∧
    paragraph_308.scope .external .permission .«与高德共享已交乘客联系方式起终点票价车次等订单信息» s0 = .yes ∧
    paragraph_176.scope .user .duty .«按第三方规则协商» s1 = .no ∧
    paragraph_308.scope .external .permission .«与高德共享已交乘客联系方式起终点票价车次等订单信息» s1 = .no ∧
    paragraph_520.scope .parties .effect .«未明确按服务及隐私条款» s1 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapTravel
