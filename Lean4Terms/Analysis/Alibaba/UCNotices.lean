import Lean4Terms.Corporations.Alibaba.UC.CN.Infringement.Observed20261220He6d09723.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCNotices
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.Infringement.Observed20261220He6d09723

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem rebuttal :
    let s0 := observe [.«被投诉人依法提交反通知», .«认为未侵权», .«收到反通知申诉», .«权利人异议»] []
    paragraph_3716.scope .provider .duty .«转送反通知给权利人» s0 = .yes ∧
    paragraph_3716.scope .user .duty .«通过行政司法程序直接处理争议» s0 = .yes ∧
    paragraph_3823.scope .otherUser .permission .«经法务邮箱申请恢复链接或账号» s0 = .yes ∧
    paragraph_3823.scope .provider .duty .«依法及时处理» s0 = .yes ∧
    paragraph_3823.scope .provider .duty .«经法务邮箱申请恢复链接或账号» s0 = .unknown := by
  decide +kernel

theorem file :
    let s0 := observe
      [.«已告知驳回», .«重复投诉», .«收到不合格投诉», .«确有合理理由不能提供», .«被要求原件», .«直播侵权投诉»]
      [.«已补正», .«实质补充»]
    paragraph_3104.scope .user .effect .«属调整事由» s0 = .yes ∧
    paragraph_3522.scope .provider .power .«补正前暂不处理» s0 = .yes ∧
    paragraph_4078.scope .user .duty .«配合提交原件» s0 = .no ∧
    paragraph_4164.scope .user .duty .«提交签章复印件» s0 = .yes ∧
    paragraph_2835.scope .user .duty .«提交直播链接时间点及截图或录屏» s0 = .yes := by
  decide +kernel

theorem status :
    let s0 := observe [.«网盘», .«有理由确信明显侵权»] [.«有证据反复侵权», .«收到合格侵权通知»]
    paragraph_599.scope .provider .effect .«投诉平台支持» s0 = .yes ∧
    paragraph_3557.scope .provider .power .«不事前通知直接处理» s0 = .yes ∧
    paragraph_3557.scope .provider .power .«随时停服含取消资格» s0 = .no ∧
    paragraph_3335.scope .provider .duty .«尽快依法删除或断链等必要处理» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCNotices
