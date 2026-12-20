import Lean4Terms.Corporations.Alibaba.Qwen.US.Usage.Effective20260908Hee9d74a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenUsage
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.US.Usage.Effective20260908Hee9d74a1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem age :
    let s0 := observe [.«已满十八岁»] [.«达到当地同意年龄»]
    paragraph_2168.scope .user .effect .«满足使用年龄» s0 .minimumEither = .yes ∧
    paragraph_2168.scope .user .effect .«满足使用年龄» s0 .higherAge = .no ∧
    paragraph_2342.scope .user .duty .«使用安全有效的千问账号登录» s0 = .yes := by
  decide +kernel

theorem appeal :
    let s0 := observe [.«违反使用政策», .«主动发现», .«认为执行错误», .«收到申诉»] [.«营利目的»]
    paragraph_7424.scope .provider .power .«暂停或拒绝相关账号继续访问» s0 = .yes ∧
    paragraph_7424.scope .user .permission .«提交申诉» s0 = .yes ∧
    paragraph_7424.scope .provider .effort .«尽力纠错» s0 = .yes ∧
    paragraph_5180.scope .user .ban .«生成传播侵犯知识产权隐私等内容» s0 = .no ∧
    paragraph_5046.scope .user .ban .«侵犯他人合法权益» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenUsage
