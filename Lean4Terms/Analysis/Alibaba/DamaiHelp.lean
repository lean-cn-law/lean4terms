import Lean4Terms.Corporations.Alibaba.Damai.CN.HelpAgreement.Effective20240326H4a34e1bc.Agreement

namespace Lean4Terms.Analysis.Alibaba.DamaiHelp
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.CN.HelpAgreement.Effective20240326H4a34e1bc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem dispute :
    let s0 := observe [.«与主办方出现争议», .«协商不成»] [.«法律明确规定»]
    paragraph_5611.scope .provider .effort .«协调保障利益» s0 = .yes ∧
    paragraph_5611.scope .provider .effect .«无权处理争议» s0 = .yes ∧
    paragraph_5611.scope .provider .disclaimer .«演出赛事票务代理责任» s0 = .yes ∧
    paragraph_6111.scope .parties .permission .«向北京东城区人民法院起诉» s0 = .yes := by
  decide +kernel

theorem orders :
    let s0 := observe [.«允许他人用账号违规», .«违法或违反协议»] [.«造成大麦损失», .«大麦受第三方追索», .«大麦受行政处罚»]
    let s1 := observe [.«违法或违反协议», .«大麦受第三方追索»] []
    paragraph_4761.scope .provider .power .«取消订单» s0 = .yes ∧
    paragraph_5759.scope .provider .claim .«赔偿相应损失» s0 = .no ∧
    paragraph_5759.scope .provider .claim .«赔偿相应损失» s1 = .yes := by
  decide +kernel

theorem attack :
    let s0 := observe [.«遭攻击诈骗而受损»] []
    paragraph_2606.scope .provider .disclaimer .«主动泄露或攻击诈骗损失» s0 = .yes ∧
    paragraph_2606.scope .user .duty .«向侵权人追偿» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DamaiHelp
