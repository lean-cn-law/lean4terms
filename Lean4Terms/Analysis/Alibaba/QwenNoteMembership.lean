import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteMembership
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem clock :
    let s0 := observe [.«高级会员», .«获硬件额外赠时», .«同一账号», .«转写额度用尽»] [.«标准会员»]
    paragraph_7024.scope .provider .effect .«自然月一日重置» s0 = .no ∧
    paragraph_7047.scope .provider .effect .«按开通日对应权益周期重置» s0 = .yes ∧
    paragraph_6913.scope .provider .effect .«赠送时长不结转自然月一日恢复» s0 = .yes ∧
    paragraph_7261.scope .user .permission .«继续录音导入音频及管理既有内容» s0 = .yes ∧
    paragraph_7261.scope .user .effect .«新记录暂不能完成文字转写» s0 = .yes ∧
    paragraph_7444.scope .parties .effect .«多设备共享账号额度» s0 = .yes := by
  decide +kernel

theorem cancel :
    let s0 := observe [.«苹果商店购买», .«连续包月», .«拟停续费», .«关闭自动续费», .«变更套餐», .«拟申请退款»] []
    paragraph_7723.scope .user .duty .«通过原购买渠道变更» s0 = .yes ∧
    paragraph_7905.scope .user .duty .«下次扣款前关闭自动续费» s0 = .yes ∧
    paragraph_7981.scope .parties .effect .«停止后续扣款且当期已付权益持续至期末» s0 = .yes ∧
    paragraph_8098.scope .external .effect .«苹果负责退款处理» s0 (toward := some .user) = .yes ∧
    paragraph_8098.scope .user .duty .«联系苹果支持» s0 (toward := some .external) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteMembership
