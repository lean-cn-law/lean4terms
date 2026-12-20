import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteMinutes
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem fair :
    let s0 := observe
      [.«发现涉嫌滥用或违约», .«相当且合理», .«任务超公平使用上限», .«已采取所述措施»]
      [.«实施所列行为致限停», .«采取第三项措施», .«采取第四项措施»]
    paragraph_2534.scope .provider .power .«排队延后降速限流或终止当次任务» s0 = .yes ∧
    paragraph_2609.scope .provider .duty .«事前合理通知并说明理由» s0 = .no ∧
    paragraph_2850.scope .provider .duty .«停止后续自动续费扣款» s0 .chargeOnAction = .yes ∧
    paragraph_2850.scope .provider .duty .«停止后续自动续费扣款» s0 .chargeOnProven = .no ∧
    paragraph_2760.scope .parties .effect .«已实际提供部分不退款» s0 = .no := by
  decide +kernel

theorem speaker :
    let s0 := observe [.«非本人录音»] [.«对系统算力或他人公平使用造成不合理负担», .«为规避计量或公平使用上限»]
    paragraph_2174.scope .user .ban .«提交异常音频或持续占用» s0 .allNeedBurden = .no ∧
    paragraph_2174.scope .user .ban .«提交异常音频或持续占用» s0 .occupationNeedsBurden = .yes ∧
    paragraph_2014.scope .user .ban .«多账号共享换号切设备网络拆分批传定时排队等» s0 = .no := by
  decide +kernel

theorem emergency :
    let s0 := observe [.«采取第四项措施», .«情况紧急», .«依本规则或主协议采取终止措施», .«通知期内»] [.«通知期届满»]
    paragraph_2609.scope .provider .duty .«事前合理通知并说明理由» s0 = .no ∧
    paragraph_1707.scope .provider .duty .«提前合理期限通知» s0 = .yes ∧
    paragraph_1707.scope .user .permission .«导出相关数据» s0 = .yes ∧
    paragraph_1707.scope .provider .duty .«删除相关数据» s0 = .no := by
  decide +kernel

theorem fault :
    let s0 := observe [.«平台原因未提供中断或未完全提供», .«平台重大过失致损», .«本条合理措施»] []
    paragraph_1066.scope .provider .duty .«按比例退还对应费用» s0 = .yes ∧
    paragraph_2911.scope .provider .disclaimer .«赔偿责任» s0 = .no ∧
    paragraph_3062.scope .parties .effect .«听记赔偿限于平台提供本服务实际收取费用总额» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNoteMinutes
