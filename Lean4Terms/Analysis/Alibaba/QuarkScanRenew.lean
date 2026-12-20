import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkScanRenew
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem pending :
    let s0 := observe [.«已开通续费», .«选择终止前已委托扫描王自动扣款», .«至少提前二十四小时选择取消»] [.«已据此扣费», .«至少提前二十四小时完成取消»]
    let s1 := observe [.«已据此扣费», .«选择终止前已委托扫描王自动扣款», .«已开通续费», .«至少提前二十四小时完成取消»] []
    paragraph_2582.scope .provider .effect .«既有指令仍有效» s0 = .yes ∧
    paragraph_2582.scope .provider .effect .«不退基于既有指令扣取费用» s0 = .no ∧
    paragraph_2659.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelChosen = .no ∧
    paragraph_2659.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes ∧
    paragraph_2582.scope .provider .effect .«不退基于既有指令扣取费用» s1 = .yes ∧
    paragraph_2659.scope .provider .effect .«按服务自动续订并扣款» s1 .cancelCompleted = .no := by
  decide +kernel

theorem steps :
    let s0 := observe
      [.«已开通续费», .«独立端开通», .«鸿蒙华为订阅用户», .«取消续费成功», .«至少提前二十四小时完成取消», .«与所列其他协议冲突»]
      []
    let s1 := observe [.«已开通续费», .«自动扣款成功», .«自动续费成功», .«确需退费»] [.«至少提前二十四小时完成取消»]
    paragraph_245.scope .provider .priority .«续费条款冲突» s0 = .yes ∧
    paragraph_851.scope .user .effect .«每号每次仅一个类别计费周期生效» s0 = .yes ∧
    paragraph_2405.scope .user .permission .«从付费与账单取消扫描王订阅» s0 = .yes ∧
    paragraph_2405.scope .provider .effect .«到期不再续费» s0 = .yes ∧
    paragraph_3103.scope .provider .permission .«扣款尝试» s0 .cancelCompleted = .no ∧
    paragraph_3103.scope .provider .permission .«扣款尝试» s1 .cancelCompleted = .yes ∧
    paragraph_2659.scope .provider .duty .«延长会员服务有效期» s1 = .yes ∧
    paragraph_1896.scope .user .advice .«联系客服» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkScanRenew
