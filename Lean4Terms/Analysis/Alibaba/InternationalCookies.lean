import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Cookies.Updated20240103H52dc4ba5.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalCookies
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Cookies.Updated20240103H52dc4ba5

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem separate :
    let s0 := observe [.«已调移动设备隐私»] [.«已调浏览器隐私»]
    let s1 := observe [.«浏览器拒绝Cookie», .«屏蔽Cookie», .«已调浏览器隐私»] []
    paragraph_14397.scope .parties .effect .«浏览器继续收集» s0 = .yes ∧
    paragraph_14397.scope .parties .effect .«移动设备继续收集» s0 = .no ∧
    paragraph_14397.scope .user .permission .«仍可用网站» s1 = .yes ∧
    paragraph_15661.scope .user .possibility .«无法登录或失去相关功能与偏好» s1 = .yes ∧
    paragraph_11183.scope .parties .effect .«必要Cookie不能禁用» s1 = .yes := by
  decide +kernel

theorem analysis :
    let s0 := observe [.«代谷歌进一步处理»] [.«欧盟或欧洲经济区»]
    paragraph_15978.scope .external .effect .«传给谷歌存美国服务器» s0 (toward := some .user) = .yes ∧
    paragraph_16530.scope .provider .effect .«使用匿名工具截短IP» s0 = .no ∧
    paragraph_16876.scope .external .possibility .«披露给第三方» s0 (toward := some .user) = .yes ∧
    paragraph_17507.scope .user .permission .«用退出插件在当前浏览器今后禁用谷歌分析» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalCookies
