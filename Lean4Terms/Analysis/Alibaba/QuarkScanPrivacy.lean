import Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkScanPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem localFiles :
    let s0 := observe [.«保存扫描文件», .«离线扫描»] [.«保存转换后文件»]
    let s1 := observe [.«保存转换后文件», .«转换文件送云端»] []
    paragraph_1438.scope .provider .effect .«发送扫描文件至云端» s0 = .no ∧
    paragraph_1580.scope .provider .ban .«上传扫描及保存文件» s0 = .yes ∧
    paragraph_1670.scope .provider .effect .«发送文件至云端» s0 = .no ∧
    paragraph_1670.scope .provider .effect .«发送文件至云端» s1 = .yes ∧
    paragraph_1670.scope .provider .ban .«识别或作其他未授权用途» s1 = .yes ∧
    paragraph_1670.scope .provider .duty .«加密传输» s1 = .yes := by
  decide +kernel

theorem face :
    let s0 := observe [.«证件照等处理», .«使用防盗或签章», .«同意授权», .«查生僻字»] []
    paragraph_1903.scope .provider .ban .«收集使用个人信息» s0 = .yes ∧
    paragraph_1991.scope .provider .effect .«本地或云端都需相机存储并作文字识别» s0 = .yes ∧
    paragraph_2229.scope .provider .effect .«服务端算法转译处理拍摄导入照片» s0 = .yes ∧
    paragraph_2229.scope .provider .ban .«存储原始照片» s0 = .yes ∧
    paragraph_2229.scope .provider .ban .«采集存储人脸特征数据» s0 = .yes := by
  decide +kernel

theorem submit :
    let s0 := observe [.«已登录», .«不满意回复»] [.«主动注销完成»]
    paragraph_8272.scope .user .permission .«经扫描王我的头像账号与安全提交注销申请» s0 = .yes ∧
    paragraph_8363.scope .provider .duty .«依法删除或匿名化» s0 = .no ∧
    paragraph_10424.scope .user .permission .«向被告住所地有管辖权法院起诉» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkScanPrivacy
