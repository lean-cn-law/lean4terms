import Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenUsage
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem report :
    let s0 := observe [.«经举报», .«认为执行错误», .«收到申诉»] []
    let s1 := observe [.«主动发现», .«违反使用政策»] []
    paragraph_2356.scope .provider .duty .«暂停或拒绝相关账号继续访问» s0 = .unknown ∧
    paragraph_2356.scope .user .permission .«经服务邮箱申诉» s0 = .yes ∧
    paragraph_2356.scope .provider .effort .«尽力改进服务» s0 = .yes ∧
    paragraph_2356.scope .provider .duty .«暂停或拒绝相关账号继续访问» s1 = .yes := by
  decide +kernel

theorem personal :
    let s0 := observe [.«发布AI生成合成内容»] []
    paragraph_328.scope .user .ban .«本人或他人敏感个人信息» s0 .common .input = .yes ∧
    paragraph_328.scope .user .ban .«本人或他人敏感个人信息» s0 .common .share = .yes ∧
    paragraph_544.scope .user .duty .«主动声明并用传播平台标识功能标注» s0 = .yes ∧
    paragraph_1945.scope .user .ban .«使用未成年人形象商业营销» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenUsage
