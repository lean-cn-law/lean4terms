import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Vision.Observed20261220H10b397e4.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearVision
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Vision.Observed20261220H10b397e4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem retained :
    let s0 := observe [.«视觉总开关关闭», .«选择关总开关», .«已确认关闭», .«持续性服务任务», .«正在录音»] [.«视觉感知运行»]
    let s1 := observe [.«再次开启感知», .«首次已确认», .«开启视觉总开关»] [.«首次开启视觉总开关»]
    paragraph_286.scope .provider .effect .«停全部感知子功能并保留其状态» s0 = .yes ∧
    paragraph_1542.scope .provider .effect .«停传感器» s0 = .yes ∧
    paragraph_2016.scope .provider .effect .«指示灯等对外提示» s0 = .yes ∧
    paragraph_2484.scope .provider .effect .«仅拉起不主动关闭» s0 = .yes ∧
    paragraph_2484.scope .user .duty .«明确指令退出» s0 = .yes ∧
    paragraph_1288.scope .user .noDuty .«重复确认» s1 = .yes ∧
    paragraph_1424.scope .provider .effect .«画集默认开» s1 .firstDefault = .no ∧
    paragraph_1424.scope .provider .effect .«画集默认开» s1 .resetDefault = .yes := by
  decide +kernel

theorem scope :
    let s0 := observe [.«视觉感知运行», .«识别到值得记录画面», .«画集开启», .«拟拍录含他人画面或声音»] [.«手动上传彩照»]
    let s1 := observe [.«视觉感知运行», .«仅关闭画集», .«编排并激活场景任务», .«识别命中», .«触发会议室纪要任务»] []
    paragraph_956.scope .provider .effect .«主摄拍彩照留本地» s0 = .yes ∧
    paragraph_956.scope .provider .effect .«云分析并生成画集» s0 = .no ∧
    paragraph_384.scope .provider .ban .«云AI处理彩照» s0 = .yes ∧
    paragraph_857.scope .provider .ban .«灰度上传或云处理» s0 = .yes ∧
    paragraph_1731.scope .user .duty .«事先告知在场人员并获同意尊重拒绝» s0 = .yes ∧
    paragraph_1848.scope .user .ban .«开启或使用感知» s0 = .unknown ∧
    paragraph_384.scope .provider .ban .«再拍彩照或记录画集» s1 = .yes ∧
    paragraph_603.scope .provider .effect .«自动触发对应任务» s1 = .yes ∧
    paragraph_1051.scope .provider .effect .«开录音生成记录» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearVision
