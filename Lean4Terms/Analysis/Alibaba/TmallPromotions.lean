import Lean4Terms.Corporations.Alibaba.Tmall.CN.Marketing.Observed20261220H02679041.Agreement

namespace Lean4Terms.Analysis.Alibaba.TmallPromotions
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Tmall.CN.Marketing.Observed20261220H02679041

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem rules :
    let s0 := observe
      [.«参加营销或经工具获取使用权益», .«合理怀疑有失信行为», .«任一身份行为字段相同»]
      [.«违反所列行为规范», .«获利或非法获利», .«转让或转移权益», .«非本人使用», .«合理怀疑不当使用优惠工具权益»]
    let s1 := observe [.«参加营销或经工具获取使用权益», .«合理怀疑不当使用优惠工具权益», .«同一用户», .«注册持有使用或控制多个淘宝账号»] []
    paragraph_681.scope .provider .effect .«认定同一用户» s0 = .yes ∧
    paragraph_403.scope .provider .possibility .«限制部分或全部优惠权益获取及使用» s0 = .yes ∧
    paragraph_247.scope .provider .effect .«取消优惠权益资格» s0 = .no ∧
    paragraph_979.scope .provider .effect .«按规则处罚» s0 = .no ∧
    paragraph_247.scope .provider .power .«收回已用及未用权益» s1 = .yes ∧
    paragraph_681.scope .user .effect .«列入失信情形» s1 = .yes := by
  decide +kernel

theorem context :
    let s0 := observe [.«营销活动期间», .«情势变更»] []
    paragraph_1069.scope .provider .possibility .«因拥堵等延迟» s0 = .yes ∧
    paragraph_1124.scope .provider .power .«依法主张免责» s0 = .yes ∧
    paragraph_1226.scope .provider .effect .«规则依法生效» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TmallPromotions
