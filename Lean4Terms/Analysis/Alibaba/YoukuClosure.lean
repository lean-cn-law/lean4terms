import Lean4Terms.Corporations.Alibaba.Youku.CN.Closure.Observed20261220H7b656597.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuClosure
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.CN.Closure.Observed20261220H7b656597

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem pending :
    let s0 := observe [.«注销期间», .«被投诉», .«申请注销时»] [.«正在核查», .«需要核查»]
    let s1 := observe [.«申请注销时», .«需要核查»] [.«注销期间»]
    paragraph_619.scope .provider .power .«暂停注销» s0 = .yes ∧
    paragraph_807.scope .provider .power .«继续冻结账号或全部部分资金» s0 = .no ∧
    paragraph_619.scope .provider .power .«暂停注销» s1 = .no ∧
    paragraph_807.scope .provider .power .«继续冻结账号或全部部分资金» s1 = .yes := by
  decide +kernel

theorem survival :
    let s0 := observe [.«自行注销完成», .«有未用会员», .«约定存续»] []
    paragraph_122.scope .user .effect .«无法再用或找回绑定内容信息与会员积分等级权益含同号重注» s0 = .yes ∧
    paragraph_258.scope .parties .effect .«主协议及相关规则权义终止» s0 = .no ∧
    paragraph_406.scope .user .possibility .«未用会员作废不退费» s0 = .yes ∧
    paragraph_406.scope .user .effect .«未用会员作废不退费» s0 = .unknown ∧
    paragraph_807.scope .user .effect .«不减免原行为责任» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuClosure
