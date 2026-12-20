import Lean4Terms.Corporations.Alibaba.UC.CN.Coins.Updated20240119H1e1ae996.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCCoins
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.Coins.Updated20240119H1e1ae996

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem misplaced :
    let s0 := observe [.«成年误充值打赏», .«自身账号金额操作错误或不明计费等致损», .«核实通过»] [.«未成年人误充值打赏», .«未成年人误充»]
    let s1 := observe [.«核实通过», .«未成年人误充», .«未成年人误充值打赏»] [.«成年误充值打赏»]
    paragraph_2704.scope .user .duty .«经未成年人误充退款入口提交证明» s0 .literalAdult = .yes ∧
    paragraph_2704.scope .guardian .duty .«经未成年人误充退款入口提交证明» s0 .intendedMinor = .no ∧
    paragraph_2704.scope .provider .duty .«十五工作日内返还未成年人误充金额» s0 = .no ∧
    paragraph_967.scope .provider .effect .«不补偿或赔偿» s0 = .yes ∧
    paragraph_2704.scope .user .duty .«经未成年人误充退款入口提交证明» s1 .literalAdult = .no ∧
    paragraph_2704.scope .guardian .duty .«经未成年人误充退款入口提交证明» s1 .intendedMinor = .yes ∧
    paragraph_2704.scope .provider .duty .«十五工作日内返还未成年人误充金额» s1 = .yes := by
  decide +kernel

theorem amount :
    let s0 := observe [.«发现处理错误», .«纠正措施导致少收»] [.«已确认处理错误», .«错误导致多收»]
    let s1 := observe [.«已确认处理错误», .«纠正措施导致少收»] []
    paragraph_1376.scope .provider .power .«纠正任何原因处理错误» s0 = .yes ∧
    paragraph_1376.scope .provider .duty .«尽快补足账户差额» s0 = .no ∧
    paragraph_1376.scope .provider .power .«直接扣除账户差额» s0 = .no ∧
    paragraph_1376.scope .provider .duty .«尽快补足账户差额» s1 = .yes := by
  decide +kernel

theorem banned :
    let s0 := observe [.«使用充值涉嫌犯罪»] [.«账号已封禁»]
    let s1 := observe [.«账号已封禁»] [.«已解禁»]
    let s2 := observe [.«账号已封禁», .«已解禁»] []
    paragraph_3190.scope .provider .power .«视性质程度暂时或永久封禁» s0 = .yes ∧
    paragraph_3190.scope .provider .effect .«不退购币现金价值» s0 = .no ∧
    paragraph_3190.scope .provider .effect .«暂冻或全扣剩余U币» s1 = .yes ∧
    paragraph_3190.scope .user .effect .«不能继续用余额消费» s1 = .yes ∧
    paragraph_3190.scope .provider .effect .«暂冻或全扣剩余U币» s2 = .no := by
  decide +kernel

theorem distinct :
    let s0 := observe [.«依安全运营等决定中断中止终止», .«交易或转让U币»] []
    paragraph_3593.scope .provider .duty .«公告或适当通知» s0 = .yes ∧
    paragraph_3593.scope .provider .noDuty .«另行单独通知» s0 = .yes ∧
    paragraph_519.scope .provider .power .«采取冻结注销等适当措施» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCCoins
