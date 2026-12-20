import Lean4Terms.Corporations.Alibaba.Quark.CN.Engineering.Effective20230606Hb8ded434.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkEngineering
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Engineering.Effective20230606Hb8ded434

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem localCopy :
    let s0 := observe [.«购买付费内容», .«三年有效期内存至本地»] [.«三年有效期内存至网盘»]
    let s1 := observe [.«三年有效期内存至网盘»] []
    paragraph_1162.scope .provider .effect .«购买之日起在线有效三年» s0 = .yes ∧
    paragraph_1162.scope .user .permission .«在本地永久使用» s0 = .yes ∧
    paragraph_1162.scope .user .permission .«在网盘永久使用» s0 = .no ∧
    paragraph_1532.scope .user .possibility .«版权到期无法继续在线打开» s0 = .yes ∧
    paragraph_1162.scope .user .permission .«在网盘永久使用» s1 = .yes ∧
    paragraph_1162.scope .user .permission .«在本地永久使用» s1 = .unknown := by
  decide +kernel

theorem publication :
    let s0 := observe [.«非法传播», .«被权利人投诉侵权»] []
    paragraph_1873.scope .anyone .ban .«任意下载复制改编传播等超范围使用» s0 = .yes ∧
    paragraph_2452.scope .user .effect .«购买不转移知识产权» s0 = .yes ∧
    paragraph_2452.scope .provider .power .«追究责任» s0 = .yes ∧
    paragraph_3163.scope .user .duty .«及时经邮箱联系» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkEngineering
