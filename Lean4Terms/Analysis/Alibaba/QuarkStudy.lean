import Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkStudy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem offer :
    let s0 := observe [.«课程标识试听», .«不满意付费服务», .«特价课», .«优惠课程购买成功»] [.«公司事先书面许可»]
    let s1 := observe [.«不满意付费服务», .«公司事先书面许可»] [.«特价课»]
    paragraph_680.scope .user .permission .«免费试学» s0 = .yes ∧
    paragraph_948.scope .user .permission .«联系客服处理» s0 = .no ∧
    paragraph_1036.scope .provider .effect .«不退款» s0 = .yes ∧
    paragraph_1461.scope .anyone .ban .«任意下载复制含录屏翻录改编课程等超范围使用» s0 = .yes ∧
    paragraph_948.scope .user .permission .«联系客服处理» s1 = .yes ∧
    paragraph_1461.scope .anyone .ban .«任意下载复制含录屏翻录改编课程等超范围使用» s1 = .no := by
  decide +kernel

theorem liability :
    let s0 := observe [.«账号密码被未经授权使用», .«立即通知», .«服务已终止», .«使用付费服务期间违规», .«有子服务单独协议»] []
    paragraph_830.scope .user .duty .«立即通知» s0 = .yes ∧
    paragraph_830.scope .user .effect .«视为本人行为» s0 = .no ∧
    paragraph_1210.scope .provider .power .«保留全部使用信息» s0 = .yes ∧
    paragraph_1210.scope .provider .power .«追究法律责任» s0 = .yes ∧
    paragraph_2137.scope .parties .effect .«子服务受单独协议约束» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkStudy
