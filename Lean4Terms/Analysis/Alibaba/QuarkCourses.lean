import Lean4Terms.Corporations.Alibaba.Quark.CN.Course.Effective20230606H110251ae.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkCourses
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Course.Effective20230606H110251ae

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem purchase :
    let s0 := observe [.«课程标识试听», .«购买付费内容», .«不满意付费服务»] []
    paragraph_865.scope .user .permission .«免费试学» s0 = .yes ∧
    paragraph_898.scope .user .permission .«购买职业考试课程» s0 = .yes ∧
    paragraph_1138.scope .user .effect .«付费内容不退换且无法转移» s0 = .yes ∧
    paragraph_1138.scope .user .permission .«联系客服处理» s0 = .yes ∧
    paragraph_1272.scope .user .possibility .«版权到期无法继续在线打开» s0 = .yes ∧
    paragraph_1272.scope .user .advice .«及时存本地或网盘» s0 = .unknown := by
  decide +kernel

theorem use :
    let s0 := observe [.«发现超范围使用», .«被权利人投诉侵权»] [.«公司事先许可»]
    paragraph_1613.scope .provider .power .«视情暂封或永久查封并要求赔偿» s0 = .yes ∧
    paragraph_1874.scope .anyone .ban .«经自动设备或手动程序监视复制课程及内容» s0 = .yes ∧
    paragraph_2841.scope .user .duty .«及时经邮箱或详情页举报入口联系» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkCourses
