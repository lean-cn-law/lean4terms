import Lean4Terms.Corporations.Alibaba.Hema.CN.Conduct.Observed20261219H3672f1fc.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaConduct
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Hema.CN.Conduct.Observed20261219H3672f1fc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem returnIsNotEnough :
    let s0 := observe [.«为免费取得开续卡权益或其他不当利益»] [.«违反X会员服务协议», .«违反诚信»]
    let s1 := observe [.«为免费取得开续卡权益或其他不当利益», .«违反X会员服务协议»] []
    let s2 := observe [.«违反诚信», .«影响门店运力及管理秩序»] []
    paragraph_694.scope .user .ban .«开通X会员后要求退卡» s0 = .no ∧
    paragraph_487.scope .user .ban .«短期频繁小额取消拒收或开X会员后要求退卡等» s0 = .no ∧
    paragraph_694.scope .user .ban .«开通X会员后要求退卡» s1 = .yes ∧
    paragraph_487.scope .user .ban .«短期频繁小额取消拒收或开X会员后要求退卡等» s2 = .yes ∧
    paragraph_694.scope .user .ban .«开通X会员后要求退卡» s2 = .unknown := by
  decide +kernel

theorem reportOnly :
    let s0 := observe [.«收到他人举报或投诉»] [.«有合理理由相信违反会员协议或规范»]
    let s1 := observe [.«有合理理由相信违反会员协议或规范», .«合理审慎排查发现消费维权等异常»] []
    paragraph_1364.scope .provider .power .«按情节警告限用封禁或注销» s0 .reportSuffices = .yes ∧
    paragraph_1364.scope .provider .power .«按情节警告限用封禁或注销» s0 .violationRequired = .no ∧
    paragraph_1575.scope .user .liability .«独立承担由此产生的法律责任» s0 = .unknown ∧
    paragraph_1364.scope .provider .power .«按情节警告限用封禁或注销» s1 .reportSuffices = .yes ∧
    paragraph_1364.scope .provider .power .«按情节警告限用封禁或注销» s1 .violationRequired = .yes := by
  decide +kernel

theorem loss :
    let s0 := observe [.«违反协议规范等引发第三方主张»] [.«致盒马损失»]
    paragraph_1676.scope .user .liability .«独立承担索赔要求损失» s0 = .yes ∧
    paragraph_1676.scope .user .liability .«赔偿盒马损失» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HemaConduct
