import Lean4Terms.Corporations.Alibaba.Youku.CN.VipClosure.Observed20261220Hbe284017.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuVipClosure
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.CN.VipClosure.Observed20261220Hbe284017

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem halt :
    let s0 := observe [.«注销期间», .«被投诉», .«申请注销时», .«正在核查»] [.«有必要»]
    let s1 := observe [.«申请注销时», .«需要核查», .«有必要», .«终止注销»] []
    paragraph_611.scope .provider .power .«自行终止注销» s0 = .yes ∧
    paragraph_611.scope .provider .power .«暂停注销» s0 = .unknown ∧
    paragraph_820.scope .provider .power .«继续冻结账号或全部部分资金» s0 = .yes ∧
    paragraph_820.scope .provider .permission .«举报欺诈或非法行为» s0 (toward := some .authority) = .no ∧
    paragraph_611.scope .provider .noDuty .«另取同意» s1 = .yes ∧
    paragraph_820.scope .provider .permission .«举报欺诈或非法行为» s1 (toward := some .authority) = .yes ∧
    paragraph_820.scope .provider .permission .«举报欺诈或非法行为» s1 (toward := some .user) = .unknown := by
  decide +kernel

theorem bound :
    let s0 := observe [.«自行注销完成», .«有未用会员»] [.«通过优酷登录或绑定第三方», .«性质存续», .«约定存续»]
    paragraph_253.scope .parties .effect .«主协议及相关规则权义终止» s0 = .yes ∧
    paragraph_399.scope .user .possibility .«未用会员作废不退费» s0 = .yes ∧
    paragraph_534.scope .user .possibility .«失去相应第三方登录使用及记录» s0 = .no ∧
    paragraph_820.scope .user .effect .«不减免原行为责任» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuVipClosure
