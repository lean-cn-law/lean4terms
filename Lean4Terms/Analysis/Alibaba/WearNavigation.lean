import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Navigation.Effective20251212H76042c70.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearNavigation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Navigation.Effective20251212H76042c70

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem display :
    let s0 := observe [.«使用导航», .«授予网络权限», .«授予蓝牙权限»] [.«给予精确位置», .«违法影响驾驶安全»]
    paragraph_386.scope .provider .possibility .«申请精确位置网络蓝牙» s0 = .yes ∧
    paragraph_426.scope .provider .effect .«获取定位按起终点等调用高德» s0 = .no ∧
    paragraph_507.scope .provider .effect .«连接配对传输至设备屏显» s0 = .yes ∧
    paragraph_558.scope .user .liability .«全部风险和责任» s0 = .no ∧
    paragraph_742.scope .external .disclaimer .«导航数据服务准确及时完整保证» s0 (toward := some .user) = .yes ∧
    paragraph_742.scope .user .ban .«仅据辅助驾驶导航界面出行» s0 = .yes ∧
    paragraph_742.scope .group .disclaimer .«事故处罚损失的法定外责任» s0 (toward := some .user) = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearNavigation
