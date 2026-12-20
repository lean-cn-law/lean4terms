import Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenPrevious
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem handling :
    let s0 := observe [.«安全加密处理», .«严格去标识», .«无法重新识别特定个人», .«提供反馈»] []
    let s1 := observe [.«严格去标识», .«无法重新识别特定个人»] [.«安全加密处理»]
    paragraph_10147.scope .provider .permission .«为提供维护开发改进服务使用内容» s0 = .yes ∧
    paragraph_10147.scope .provider .ban .«输入或输出用于模型训练» s0 = .yes ∧
    paragraph_11705.scope .user .effect .«转让全部反馈权益» s0 = .yes ∧
    paragraph_11705.scope .provider .noDuty .«使用反馈» s0 = .yes ∧
    paragraph_10147.scope .provider .permission .«为提供维护开发改进服务使用内容» s1 = .no := by
  decide +kernel

theorem closed :
    let s0 := observe [.«决定停服», .«相关争议», .«协商期满未决»] [.«已登录», .«地区补充另定协商», .«地区补充另定争议机制»]
    paragraph_2036.scope .user .effect .«部分功能不可用» s0 = .yes ∧
    paragraph_12967.scope .provider .duty .«提供通知» s0 = .yes ∧
    paragraph_17384.scope .parties .duty .«经客服渠道送达争议通知起三十日先友好协商» s0 = .yes ∧
    paragraph_17903.scope .parties .duty .«提交新加坡国际仲裁中心依届时规则终局仲裁» s0 = .yes ∧
    paragraph_19455.scope .user .permission .«依法投诉举报及行政救济» s0 (toward := some .authority) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenPrevious
