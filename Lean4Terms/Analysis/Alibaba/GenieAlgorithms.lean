import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Algorithms.Updated20231020Hf107bc48.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieAlgorithms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Algorithms.Updated20231020Hf107bc48

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem confidence :
    let s0 := observe [.«低置信度»] [.«高置信度»]
    let s1 := observe [.«高置信度»] [.«低置信度»]
    paragraph_1318.scope .provider .effect .«引入人工审核» s0 = .yes ∧
    paragraph_1318.scope .provider .effect .«算法直接审核» s0 = .no ∧
    paragraph_1318.scope .provider .effect .«算法直接审核» s1 = .yes ∧
    paragraph_1318.scope .provider .effect .«引入人工审核» s1 = .no := by
  decide +kernel

theorem different :
    let s0 := observe [.«使用生成聊天», .«点播内容»] [.«提供个性化推荐»]
    paragraph_934.scope .user .permission .«通过关于天猫精灵的设置关闭个性化推荐» s0 = .yes ∧
    paragraph_493.scope .provider .effect .«结合设备日志与获权信息预测群体偏好» s0 = .no ∧
    paragraph_1689.scope .provider .effect .«具上下文记忆生成反馈文本» s0 = .yes ∧
    paragraph_1881.scope .provider .effect .«以文本相似度检索多来自第三方的资源» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.GenieAlgorithms
