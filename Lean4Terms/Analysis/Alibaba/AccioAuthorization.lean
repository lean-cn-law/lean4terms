import Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioAuthorization
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem credentials :
    let s0 := observe [.«同意互联授权», .«互联服务目的», .«国际站助手已激活», .«任一端用点或查余额»] [.«已有对应Accio账户», .«已撤回互联授权»]
    let s1 := observe [.«同意互联授权», .«已有对应Accio账户», .«已撤回互联授权», .«撤回前已处理», .«任一端用点或查余额»] []
    paragraph_131.scope .provider .effect .«用国际站信息开户并关联» s0 = .yes ∧
    paragraph_131.scope .provider .effect .«关联已有账户» s0 = .no ∧
    paragraph_131.scope .provider .effect .«在对应Accio账户启用助手插件» s0 = .yes ∧
    paragraph_754.scope .provider .permission .«在列明类别目的场景内共同处理» s0 = .yes ∧
    paragraph_1351.scope .provider .permission .«同步展示点数信息» s0 = .yes ∧
    paragraph_131.scope .provider .effect .«关联已有账户» s1 = .yes ∧
    paragraph_754.scope .provider .permission .«在列明类别目的场景内共同处理» s1 = .no ∧
    paragraph_1351.scope .provider .permission .«同步展示点数信息» s1 = .no ∧
    paragraph_1880.scope .provider .duty .«停止共同处理信息» s1 = .yes ∧
    paragraph_1880.scope .parties .effect .«既往信息仍依各自隐私政策» s1 = .yes := by
  decide +kernel

theorem forum :
    let s0 := observe [.«与其他协议冲突»] [.«互联服务目的»]
    let s1 := observe [.«与其他协议冲突», .«互联服务目的»] []
    paragraph_2132.scope .parties .effect .«成立效力解释履行与争议各依两端使用条款» s0 = .yes ∧
    paragraph_2309.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s0 = .no ∧
    paragraph_2309.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioAuthorization
