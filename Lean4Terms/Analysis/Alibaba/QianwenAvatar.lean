import Lean4Terms.Corporations.Alibaba.Qwen.CN.Theater.Observed20261220H1ad707f5.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenAvatar
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Theater.Observed20261220H1ad707f5

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem release :
    let s0 := observe [.«选择公开发布小剧场视频», .«调整形象权限», .«形象权限设为仅自己», .«他人用本人分身生成内容»] []
    let s1 := observe [.«删除已录制分身»] []
    paragraph_1081.scope .otherUser .permission .«翻拍该公开视频» s0 (toward := some .user) = .yes ∧
    paragraph_1020.scope .provider .effect .«不影响已生成视频» s0 = .yes ∧
    paragraph_1220.scope .provider .effect .«已发布视频不再支持他人翻拍» s0 = .yes ∧
    paragraph_848.scope .provider .duty .«及时消息通知» s0 = .yes ∧
    paragraph_1175.scope .user .permission .«始终查看他人用本人形象生成的内容» s0 = .yes ∧
    paragraph_1020.scope .provider .effect .«不影响已生成视频» s1 = .yes ∧
    paragraph_1220.scope .provider .effect .«已发布视频不再支持他人翻拍» s1 = .unknown := by
  decide +kernel

theorem separation :
    let s0 := observe [.«小剧场视频生成完毕»] [.«用户明确授权», .«合法授权»]
    paragraph_551.scope .provider .ban .«提取可供识别身份的面部特征» s0 = .yes ∧
    paragraph_551.scope .provider .duty .«自动删除面部特征数据» s0 = .yes ∧
    paragraph_551.scope .provider .ban .«用于人脸识别技术训练通用人脸模型» s0 = .yes ∧
    paragraph_422.scope .user .ban .«提示词仿真人形象声音» s0 .common .induce = .yes ∧
    paragraph_509.scope .user .ban .«技术去除视频自动显隐标识» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenAvatar
