import Lean4Terms.Corporations.Alibaba.DingTalk.US.Cookie.Observed20261220Hdce4e6f3.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingCookie
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.US.Cookie.Observed20261220Hdce4e6f3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem browser :
    let s0 := observe [.«禁用必要Cookie», .«使用arms_uid»] [.«使用ds_ssi»]
    paragraph_519.scope .parties .effect .«严格必要标识在平台系统中不可关闭» s0 = .yes ∧
    paragraph_1702.scope .user .permission .«在浏览器拒绝全部或设置发送提醒» s0 = .yes ∧
    paragraph_2017.scope .user .possibility .«网站部分功能异常» s0 = .yes ∧
    paragraph_883.scope .provider .effect .«关闭浏览器失效» s0 = .no ∧
    paragraph_1639.scope .provider .effect .«关闭浏览器失效» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingCookie
