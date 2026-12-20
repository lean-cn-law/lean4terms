import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.ReturnsReference.Effective20200527He76cfcfc.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaoReference
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.ReturnsReference.Effective20200527He76cfcfc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem purchase :
    let s0 := observe [.«确认订单», .«完成付款», .«需开发票»] []
    paragraph_3359.scope .user .effect .«接受全部内容并与合作影院成立购买合同» s0 = .yes ∧
    paragraph_3359.scope .user .duty .«向实际观影影院索要发票» s0 = .yes := by
  decide +kernel

theorem evidence :
    let s0 := observe [.«有合理怀疑», .«无法合理解释»] [.«资料问题致平台损失»]
    paragraph_4863.scope .provider .power .«要求解释改正» s0 = .yes ∧
    paragraph_4863.scope .provider .power .«中止终止服务或注销» s0 = .yes ∧
    paragraph_4863.scope .provider .claim .«相应赔偿» s0 = .no := by
  decide +kernel

theorem compensation :
    let s0 := observe [.«用户行为引起第三方主张»] [.«已向第三方履行给付等义务»]
    let s1 := observe [.«用户行为引起第三方主张», .«已向第三方履行给付等义务»] []
    paragraph_5886.scope .group .claim .«追偿相应损失» s0 = .no ∧
    paragraph_5886.scope .group .claim .«追偿相应损失» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaoReference
