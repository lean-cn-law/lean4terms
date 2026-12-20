import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalAuthorization
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem newAccount :
    let s0 := observe [.«同意互联授权», .«国际站助手已激活»] [.«已有对应Accio账户»]
    let s1 := observe [.«同意互联授权», .«已有对应Accio账户»] [.«国际站助手已激活»]
    paragraph_374.scope .provider .effect .«用国际站信息开户并关联» s0 = .yes ∧
    paragraph_374.scope .provider .effect .«关联已有账户» s0 = .no ∧
    paragraph_374.scope .provider .effect .«在对应Accio账户启用助手插件» s0 = .yes ∧
    paragraph_374.scope .provider .effect .«关联已有账户» s1 = .yes ∧
    paragraph_374.scope .provider .effect .«在对应Accio账户启用助手插件» s1 = .no := by
  decide +kernel

theorem consent :
    let s0 := observe [.«同意互联授权», .«任一端用点或查余额», .«使用对应平台相关功能», .«为理解需要支持功能或互联»] [.«已撤回互联授权»]
    let s1 := observe
      [.«同意互联授权», .«任一端用点或查余额», .«使用对应平台相关功能», .«为理解需要支持功能或互联», .«已撤回互联授权», .«撤回前已处理»]
      []
    paragraph_4274.scope .provider .permission .«同步展示点数信息» s0 = .yes ∧
    paragraph_3951.scope .provider .permission .«取显关联账户功能信息» s0 = .yes ∧
    paragraph_5345.scope .provider .duty .«停止共同处理信息» s0 = .no ∧
    paragraph_4274.scope .provider .permission .«同步展示点数信息» s1 = .no ∧
    paragraph_3951.scope .provider .permission .«取显关联账户功能信息» s1 = .no ∧
    paragraph_5345.scope .provider .duty .«停止共同处理信息» s1 = .yes ∧
    paragraph_5345.scope .parties .effect .«既往信息仍依各自隐私政策» s1 = .yes := by
  decide +kernel

theorem priority :
    let s0 := observe [.«与其他协议冲突», .«互联服务目的»] []
    let s1 := observe [.«与其他协议冲突»] [.«互联服务目的»]
    paragraph_6707.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s0 = .yes ∧
    paragraph_5143.scope .user .permission .«随时向Accio指定邮箱请求撤回» s0 = .yes ∧
    paragraph_5143.scope .user .permission .«随时向国际站指定邮箱请求撤回» s0 = .yes ∧
    paragraph_6707.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalAuthorization
