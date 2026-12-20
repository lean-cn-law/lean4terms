import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearCalls
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem choose :
    let s0 := observe [.«已勾选», .«使用语音通话», .«启用语音通话», .«用眼镜拨系统电话», .«已取通讯录»] [.«收到眼镜端选择结果»]
    paragraph_53.scope .user .effect .«视为了解同意处理及权限授权» s0 = .yes ∧
    paragraph_215.scope .provider .effect .«识别指令查云备份传匹配姓名手机号至眼镜» s0 = .yes ∧
    paragraph_215.scope .provider .effect .«拨打系统电话» s0 = .no ∧
    paragraph_504.scope .provider .possibility .«每次启用均取通讯录» s0 = .yes ∧
    paragraph_504.scope .provider .duty .«加密等保护通讯录并云备份» s0 = .yes ∧
    paragraph_757.scope .user .permission .«手机端眼镜设置电话关闭语音通话并删除通讯录信息» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearCalls
