import Lean4Terms.Corporations.Alibaba.Quark.CN.Infringement.Observed20261220Hee89c6c5.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkComplaint
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Infringement.Observed20261220Hee89c6c5

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem routes :
    let s0 := observe
      [.«夸克网盘», .«四项指定业务侵权投诉», .«选择其他渠道», .«收到不合格通知», .«有理由确信明显侵权»]
      [.«收到符合指引的投诉通知», .«已补正», .«有证据证明反复侵权»]
    paragraph_617.scope .provider .effect .«侵权平台支持投诉» s0 = .yes ∧
    paragraph_735.scope .user .effect .«影响结果和反馈时长» s0 = .yes ∧
    paragraph_3357.scope .provider .duty .«尽快依法删除断链等必要处理» s0 = .no ∧
    paragraph_3539.scope .provider .power .«暂不处理» s0 = .yes ∧
    paragraph_3574.scope .provider .power .«不预告直接处理内容» s0 (toward := some .otherUser) = .yes ∧
    paragraph_3574.scope .provider .power .«随时停服含取消资格» s0 (toward := some .otherUser) = .no := by
  decide +kernel

theorem counter :
    let s0 := observe [.«处理投诉中», .«网络用户依法提交反通知», .«认为被处置内容未侵权», .«收到申诉», .«反通知有异议»] []
    paragraph_3733.scope .provider .permission .«依法转送投诉通知» s0 (toward := some .otherUser) = .yes ∧
    paragraph_3733.scope .provider .duty .«转送反通知» s0 = .yes ∧
    paragraph_3733.scope .user .duty .«经行政或司法程序直接解决» s0 = .yes ∧
    paragraph_3840.scope .otherUser .permission .«经指定邮箱申诉恢复链接或账号» s0 = .yes ∧
    paragraph_3840.scope .provider .duty .«依法及时处理» s0 (toward := some .otherUser) = .yes := by
  decide +kernel

theorem copies :
    let s0 := observe [.«个人类投诉», .«著作权投诉», .«网络平台首发», .«要求原件», .«确有合理理由不能提供原件»] [.«授权取得»]
    paragraph_1054.scope .user .duty .«提供真实姓名电话邮箱证件类型号码及有效扫描件等» s0 = .yes ∧
    paragraph_1646.scope .user .duty .«提供完整授权链» s0 = .no ∧
    paragraph_1646.scope .user .duty .«提供首发链接与作品登录后台注册信息截图» s0 = .yes ∧
    paragraph_4017.scope .user .duty .«配合提供原件» s0 = .no ∧
    paragraph_4103.scope .user .duty .«提交签章或签名复印件» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkComplaint
