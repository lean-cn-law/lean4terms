import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingPartners
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem consent :
    let s0 := observe [.«合作方获单独同意»] []
    let s1 := observe [.«已开通并使用第三方服务», .«页面提示授权»] [.«合作方获单独同意»]
    paragraph_91.scope .provider .duty .«严格安全检测合作接口组件» s0 .consentLimitsAll = .no ∧
    paragraph_91.scope .provider .duty .«严格安全检测合作接口组件» s0 .consentLimitsHandling = .yes ∧
    paragraph_91.scope .provider .duty .«与合作方约定严格保护按政策保密安全措施处理» s0 = .no ∧
    paragraph_91.scope .provider .duty .«严格安全检测合作接口组件» s1 .consentLimitsAll = .yes ∧
    paragraph_91.scope .provider .duty .«与合作方约定严格保护按政策保密安全措施处理» s1 = .yes ∧
    paragraph_504.scope .provider .effect .«接口传输授权内容» s1 = .yes := by
  decide +kernel

theorem recipients :
    let s0 := observe [.«广告或分析合作方», .«广告投放», .«组织管理人事或办公数据»] [.«页面提示授权»]
    paragraph_690.scope .provider .effect .«通过提供在线服务处理» s0 = .yes ∧
    paragraph_833.scope .provider .effect .«接口传输去身份化数据» s0 = .yes ∧
    paragraph_504.scope .provider .effect .«接口传输授权内容» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingPartners
