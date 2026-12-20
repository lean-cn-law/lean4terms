import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.RenewalNotice.Effective20230606H915de272.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDriveRenewNotice
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.RenewalNotice.Effective20230606H915de272

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem pending :
    let s0 := observe [.«已开通续费», .«选择终止前已委托网盘自动扣款», .«至少提前二十四小时选择取消»] [.«已据此扣费», .«至少提前二十四小时完成取消»]
    let s1 := observe [.«已据此扣费», .«选择终止前已委托网盘自动扣款», .«已开通续费», .«至少提前二十四小时完成取消»] []
    paragraph_2278.scope .provider .effect .«既有指令仍有效» s0 = .yes ∧
    paragraph_2278.scope .provider .effect .«不退基于既有指令扣取费用» s0 = .no ∧
    paragraph_2354.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelChosen = .no ∧
    paragraph_2354.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes ∧
    paragraph_2278.scope .provider .effect .«不退基于既有指令扣取费用» s1 = .yes ∧
    paragraph_2354.scope .provider .effect .«按服务自动续订并扣款» s1 .cancelCompleted = .no := by
  decide +kernel

theorem older :
    let s0 := observe [.«已开通续费», .«仅购自动续费套餐», .«有变更», .«发出提示», .«回复未满足系统要求», .«苹果端开通自动续费»] []
    let s1 := observe [.«仅购自动续费套餐»] [.«有变更»]
    paragraph_524.scope .user .effect .«表为不可撤销授权到期前后代扣含充值通信账户» s0 = .yes ∧
    paragraph_1437.scope .provider .duty .«期满前短信站内信等续费提示» s0 = .yes ∧
    paragraph_1437.scope .provider .power .«视为委托按默认方式继续收款» s0 = .yes ∧
    paragraph_2052.scope .user .permission .«经苹果设置订阅取消» s0 = .yes ∧
    paragraph_1437.scope .provider .duty .«期满前短信站内信等续费提示» s1 = .no ∧
    paragraph_2797.scope .provider .permission .«扣款前通知» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDriveRenewNotice
