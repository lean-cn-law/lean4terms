import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Renewal.Effective20231011H805bd06f.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDriveRenew
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Renewal.Effective20231011H805bd06f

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
    paragraph_2614.scope .provider .effect .«既有指令仍有效» s0 = .yes ∧
    paragraph_2614.scope .provider .effect .«不退基于既有指令扣取费用» s0 = .no ∧
    paragraph_2690.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelChosen = .no ∧
    paragraph_2690.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes ∧
    paragraph_2614.scope .provider .effect .«不退基于既有指令扣取费用» s1 = .yes ∧
    paragraph_2690.scope .provider .effect .«按服务自动续订并扣款» s1 .cancelCompleted = .no := by
  decide +kernel

theorem retry :
    let s0 := observe [.«余额不足等致续费失败», .«已开通续费», .«卸载夸克或注销账号致无法使用»] [.«续费服务已变更», .«续费服务终止»]
    let s1 := observe [.«余额不足等致续费失败», .«续费服务终止», .«仍有一次性会员余额»] []
    paragraph_1114.scope .provider .effect .«相关会员无法继续» s0 = .yes ∧
    paragraph_1114.scope .provider .duty .«到期后尝试重扣» s0 = .yes ∧
    paragraph_1528.scope .provider .duty .«期满前发送消息站内信等续费提示» s0 = .yes ∧
    paragraph_1528.scope .user .effect .«无法收到提醒» s0 = .yes ∧
    paragraph_1114.scope .provider .duty .«到期后尝试重扣» s1 = .no ∧
    paragraph_1741.scope .provider .duty .«继续消耗一次性会员» s1 = .yes := by
  decide +kernel

theorem price :
    let s0 := observe [.«续费时或之前调价», .«扣费出问题», .«双方过错不等致损»] [.«扣款时或之前调价»]
    paragraph_1842.scope .provider .duty .«按当时有效价格收下期费用» s0 = .yes ∧
    paragraph_3133.scope .provider .duty .«按当时有效价格收下期费用» s0 = .no ∧
    paragraph_2865.scope .parties .duty .«配合查明原因» s0 = .yes ∧
    paragraph_2865.scope .parties .liability .«按过错程度担责» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDriveRenew
