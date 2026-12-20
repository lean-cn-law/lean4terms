import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteFlagship
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem limit :
    let s0 := observe [.«达到当日额度», .«企业多席位», .«企业管理员依规则正常分配或调整席位»] [.«产品规则另有说明», .«另触发公平使用或防滥用机制»]
    let s1 := observe [.«达到当日额度», .«另触发公平使用或防滥用机制», .«认为用量有误»] []
    paragraph_2118.scope .parties .effect .«各席位单列不合并共享» s0 = .yes ∧
    paragraph_1885.scope .parties .effect .«不算账号共享或交换» s0 = .yes ∧
    paragraph_2395.scope .provider .possibility .«排队延后降速限流或终止当次任务» s0 = .no ∧
    paragraph_2523.scope .parties .effect .«不表示权益失效或受到处罚» s0 = .yes ∧
    paragraph_2395.scope .provider .possibility .«排队延后降速限流或终止当次任务» s1 = .yes ∧
    paragraph_2624.scope .user .permission .«经客服申请核查» s1 = .yes := by
  decide +kernel

theorem enterprise :
    let s0 := observe [.«企业购买协议另约», .«企业购买», .«说明与前述协议不一致», .«收到措施通知»] []
    paragraph_2695.scope .parties .priority .«企业席位变更续费取消退款依企业协议与后台» s0 = .yes ∧
    paragraph_3654.scope .parties .priority .«企业购买协议优先» s0 = .yes ∧
    paragraph_3654.scope .parties .priority .«听记规则和渠道主协议优先» s0 = .yes ∧
    paragraph_2930.scope .user .permission .«收通知后七日内经客服提出异议» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteFlagship
