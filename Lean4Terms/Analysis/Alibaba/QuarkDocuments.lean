import Lean4Terms.Corporations.Alibaba.Quark.CN.Document.Effective20230606Hd802a03d.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDocuments
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Document.Effective20230606Hd802a03d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem expiry :
    let s0 := observe [.«购买付费内容», .«版权到期无法继续在线打开», .«不满意付费服务»] [.«已及时存本地或网盘»]
    let s1 := observe [.«已及时存本地或网盘», .«版权到期无法继续在线打开»] []
    paragraph_1072.scope .user .permission .«联系客服处理» s0 = .yes ∧
    paragraph_1206.scope .user .advice .«及时存本地或网盘» s0 = .yes ∧
    paragraph_1206.scope .provider .disclaimer .«版权到期无法继续在线打开的责任» s0 = .yes ∧
    paragraph_1609.scope .anyone .ban .«任意下载复制改编传播等超范围使用» s0 = .yes ∧
    paragraph_1206.scope .provider .disclaimer .«版权到期无法继续在线打开的责任» s1 = .no := by
  decide +kernel

theorem notice :
    let s0 := observe [.«发现侵权内容», .«被权利人投诉侵权», .«牟利», .«依约依规依法限制冻结或终止»] []
    paragraph_2148.scope .provider .power .«追究责任» s0 = .yes ∧
    paragraph_2429.scope .provider .effect .«不恢复相关数据» s0 = .yes ∧
    paragraph_2837.scope .user .duty .«立即经邮箱或详情页举报并提供初步权利证据» s0 = .yes ∧
    paragraph_2837.scope .user .duty .«及时经邮箱或详情页举报入口联系» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDocuments
