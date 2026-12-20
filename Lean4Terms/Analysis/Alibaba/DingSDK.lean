import Lean4Terms.Corporations.Alibaba.DingTalk.CN.SDK.Observed20261220Hf295ab4b.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingSDK
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.SDK.Observed20261220Hf295ab4b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem camera :
    let s0 := observe [.«基本业务功能»] [.«安全相机扩展», .«意愿认证»]
    let s1 := observe [.«安全相机扩展», .«意愿认证»] [.«基本业务功能»]
    paragraph_9962.scope .external .ban .«收集个人信息» s0 = .yes ∧
    paragraph_9962.scope .external .duty .«仅端侧处理面容且不留存» s0 = .no ∧
    paragraph_8757.scope .external .effect .«收敏感声纹及语音» s0 = .no ∧
    paragraph_9962.scope .external .duty .«仅端侧处理面容且不留存» s1 = .yes ∧
    paragraph_8757.scope .external .effect .«收敏感声纹及语音» s1 = .yes ∧
    paragraph_10896.scope .external .duty .«不留存或上传所列识别特征» s1 = .yes := by
  decide +kernel

theorem branches :
    let s0 := observe [.«安卓», .«非FileProvider分享多媒体文件»] [.«苹果系统»]
    let s1 := observe [.«苹果系统»] [.«安卓»]
    paragraph_1949.scope .external .ban .«通过第三方应用收集用户个人数据» s0 = .yes ∧
    paragraph_1949.scope .external .effect .«读取剪贴板提供分享» s0 = .no ∧
    paragraph_5684.scope .external .effect .«调用相册及内存卡权限» s0 = .yes ∧
    paragraph_1949.scope .external .effect .«读取剪贴板提供分享» s1 = .yes ∧
    paragraph_1949.scope .external .ban .«通过第三方应用收集用户个人数据» s1 = .no := by
  decide +kernel

theorem localHandling :
    let s0 := observe [] []
    paragraph_7977.scope .parties .effect .«读本地上传下载的外存权限可选» s0 = .yes ∧
    paragraph_9402.scope .external .duty .«仅端侧处理网络小区信息» s0 = .yes ∧
    paragraph_10332.scope .external .duty .«仅端侧处理图片视频相册名输入文本且不留存» s0 = .yes ∧
    paragraph_10404.scope .external .duty .«仅端侧处理网络小区信息» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingSDK
