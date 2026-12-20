import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipUpgrade.Observed20261220Hc766ac70.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipUpgrade
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipUpgrade.Observed20261220Hc766ac70

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem upgrade :
    let s0 := observe [.«开通购物月卡», .«购物月卡有效期内», .«购物月卡体验卡», .«下期续费已付»] [.«距本期到期二十四小时内»]
    let s1 := observe [.«开通购物月卡», .«购物月卡有效期内», .«月卡升年卡», .«本年度有效期内»] [.«购物月卡体验卡», .«已用升级机会»]
    paragraph_626.scope .user .permission .«补差价升任一年卡一次» s0 = .no ∧
    paragraph_340.scope .provider .effect .«暂不支持升级及切换下期套餐» s0 .eitherLock = .yes ∧
    paragraph_340.scope .provider .effect .«暂不支持升级及切换下期套餐» s0 .bothLocks = .no ∧
    paragraph_626.scope .user .permission .«补差价升任一年卡一次» s1 = .yes ∧
    paragraph_626.scope .provider .effect .«按目标年费与已开月卡单月费之差» s1 = .yes ∧
    paragraph_780.scope .user .ban .«切回购物月卡» s1 = .yes := by
  decide +kernel

theorem terms :
    let s0 := observe [.«升全能卡», .«本年度有效期内», .«已升级», .«升级前已开自动续费»] [.«升级规则另定», .«主动切换»]
    let s1 := observe [.«处于二零二五年二月十八日零时至三月二十四日十二时», .«页面另行调整暂停时间»] []
    paragraph_95.scope .provider .effect .«新期限从原开通日起算» s0 = .yes ∧
    paragraph_451.scope .provider .effect .«差价按八十元乘剩余日数除三百六十五» s0 = .yes ∧
    paragraph_548.scope .provider .effect .«原权益立即失效新权益升级日生效» s0 = .yes ∧
    paragraph_158.scope .provider .effect .«按升级后套餐续下期» s0 = .yes ∧
    paragraph_846.scope .provider .effect .«暂停月卡升级年卡» s1 = .no ∧
    paragraph_846.scope .provider .priority .«按页面公告确定窗口» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipUpgrade
