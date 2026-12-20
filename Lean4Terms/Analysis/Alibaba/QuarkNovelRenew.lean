import Lean4Terms.Corporations.Alibaba.Quark.CN.NovelRenewal.Effective20250617Hb2b98d40.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkNovelRenew
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.NovelRenewal.Effective20250617Hb2b98d40

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem pending :
    let s0 := observe [.«已开通续费», .«选择终止前已委托小说自动扣款», .«至少提前二十四小时选择取消»] [.«已据此扣费», .«至少提前二十四小时完成取消»]
    let s1 := observe [.«已据此扣费», .«选择终止前已委托小说自动扣款», .«已开通续费», .«至少提前二十四小时完成取消»] []
    paragraph_2140.scope .provider .effect .«既有指令仍有效» s0 = .yes ∧
    paragraph_2140.scope .provider .effect .«不退基于既有指令扣取费用» s0 = .no ∧
    paragraph_2221.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelChosen = .no ∧
    paragraph_2221.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes ∧
    paragraph_2140.scope .provider .effect .«不退基于既有指令扣取费用» s1 = .yes ∧
    paragraph_2221.scope .provider .effect .«按服务自动续订并扣款» s1 .cancelCompleted = .no := by
  decide +kernel

theorem date :
    let s0 := observe
      [.«已购小说续费套餐», .«最迟前一日已按规定取消», .«已开通续费», .«部分用户可用入口», .«微信购买»]
      [.«至少提前二十四小时完成取消»]
    let s1 := observe [.«扣费出问题», .«双方过错不等致损», .«确需退费»] []
    paragraph_1361.scope .provider .effect .«继续触发自动扣费» s0 .previousDate = .no ∧
    paragraph_1361.scope .provider .effect .«继续触发自动扣费» s0 .elapsedDay = .yes ∧
    paragraph_2221.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes ∧
    paragraph_1998.scope .user .permission .«从会员中心管理订阅关闭» s0 = .yes ∧
    paragraph_2390.scope .user .duty .«配合查明原因» s1 = .yes ∧
    paragraph_2390.scope .parties .liability .«按过错程度担责» s1 = .yes ∧
    paragraph_2140.scope .user .advice .«联系客服» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkNovelRenew
