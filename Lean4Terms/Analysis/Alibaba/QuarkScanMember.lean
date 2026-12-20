import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkScanMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem identity :
    let s0 := observe [.«无法完成验证», .«使用会员服务», .«遵约守法», .«发现违反使用规范»] [.«验证通过», .«依本节处理»]
    let s1 := observe [.«验证通过», .«无法登录或享受服务»] []
    paragraph_1665.scope .provider .power .«合理怀疑异常或被盗并中止服务或进一步处理» s0 = .yes ∧
    paragraph_1665.scope .provider .duty .«进一步提供会员服务» s0 = .no ∧
    paragraph_2677.scope .user .permission .«个人不可转让非排他使用会员服务» s0 = .yes ∧
    paragraph_2677.scope .user .ban .«超出私人非商业用途使用会员产出» s0 = .yes ∧
    paragraph_4489.scope .provider .power .«封禁账号» s0 = .yes ∧
    paragraph_4498.scope .provider .noDuty .«退还费用» s0 = .no ∧
    paragraph_1665.scope .provider .duty .«进一步提供会员服务» s1 = .yes ∧
    paragraph_5415.scope .user .permission .«咨询在线客服» s1 = .yes := by
  decide +kernel

theorem refund :
    let s0 := observe [.«与所列协议冲突», .«确需退费», .«会员费扣款成功», .«调价生效前开通», .«到期续费», .«调价生效»] []
    paragraph_396.scope .provider .priority .«会员冲突» s0 = .yes ∧
    paragraph_1846.scope .provider .effect .«相关费用不退» s0 = .yes ∧
    paragraph_1846.scope .user .advice .«联系客服» s0 = .yes ∧
    paragraph_2246.scope .user .effect .«原已开通服务不受调价影响» s0 = .yes ∧
    paragraph_2246.scope .user .duty .«按新生效收费标准支付» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkScanMember
