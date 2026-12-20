import Lean4Terms.Corporations.Alibaba.Youku.CN.Generation.Observed20261220H7e99c000.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuCreation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.CN.Generation.Observed20261220H7e99c000

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem input :
    let s0 := observe [.«提交素材前», .«上传素材», .«改进本服务»] [.«属生成结果»]
    let s1 := observe [.«属生成结果», .«改进本服务»] [.«法律另定», .«双方另有约定»]
    let s2 := observe [.«属生成结果»] [.«提供本服务», .«保障本服务», .«改进本服务»]
    paragraph_1129.scope .user .duty .«确保有权授权» s0 = .yes ∧
    paragraph_1034.scope .user .duty .«保证拥有相应权利或合法获权且可用于本服务» s0 = .yes ∧
    paragraph_1129.scope .provider .permission .«全球永久不可撤销可转让可再许可免费非独家使用» s0 = .no ∧
    paragraph_1034.scope .user .effect .«生成结果所有权属于用户» s1 = .yes ∧
    paragraph_1129.scope .provider .permission .«全球永久不可撤销可转让可再许可免费非独家使用» s1 = .yes ∧
    paragraph_1129.scope .provider .permission .«全球永久不可撤销可转让可再许可免费非独家使用» s2 = .no := by
  decide +kernel

theorem service :
    let s0 := observe [.«重要变更», .«本规则未提及»] []
    paragraph_3142.scope .provider .effort .«提前通知» s0 = .yes ∧
    paragraph_3142.scope .provider .duty .«提前通知» s0 = .unknown ∧
    paragraph_3321.scope .parties .priority .«生成服务» s0 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«发现传播虚假信息», .«违反使用约定»] [.«违规致第三方权益受损»]
    paragraph_1683.scope .user .ban .«生成获取传播虚假信息» s0 .common .assist = .yes ∧
    paragraph_1683.scope .provider .duty .«立即停生成传输消除防扩散留存上报» s0 = .yes ∧
    paragraph_1841.scope .provider .power .«警示限制暂停终止关闭账号等» s0 = .yes ∧
    paragraph_1841.scope .user .liability .«依法担责» s0 (toward := some .external) = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuCreation
