import Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkStudyRenew
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem pending :
    let s0 := observe [.«已开通续费», .«选择终止前已委托学习自动扣款», .«至少提前二十四小时选择取消»] [.«已据此扣费», .«至少提前二十四小时完成取消»]
    let s1 := observe [.«已据此扣费», .«选择终止前已委托学习自动扣款», .«已开通续费», .«至少提前二十四小时完成取消»] []
    paragraph_1858.scope .provider .effect .«既有指令仍有效» s0 = .yes ∧
    paragraph_1858.scope .provider .effect .«不退基于既有指令扣取费用» s0 = .no ∧
    paragraph_2189.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelChosen = .no ∧
    paragraph_2189.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes ∧
    paragraph_1858.scope .provider .effect .«不退基于既有指令扣取费用» s1 = .yes ∧
    paragraph_2189.scope .provider .effect .«按服务自动续订并扣款» s1 .cancelCompleted = .no := by
  decide +kernel

theorem remedies :
    let s0 := observe [.«余额不足致无法使用续费», .«授权代扣致本人损失», .«扣费出问题», .«共同过错致损», .«无法区分各方过错»] []
    let s1 := observe [.«运营策略停止续费», .«已调价», .«不同意调价»] [.«取消自动续费»]
    paragraph_514.scope .provider .power .«不另通知暂停会员» s0 = .yes ∧
    paragraph_1920.scope .user .effect .«不向公司及关联公司主张权利追责» s0 = .yes ∧
    paragraph_2354.scope .parties .duty .«配合查明原因» s0 = .yes ∧
    paragraph_2354.scope .parties .liability .«均摊责任» s0 = .yes ∧
    paragraph_1997.scope .user .permission .«取消自动续费» s1 = .yes ∧
    paragraph_1997.scope .provider .effect .«后续代扣按调整后价格» s1 = .yes ∧
    paragraph_2119.scope .provider .effect .«当前周期届满之日终止学习会员» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkStudyRenew
