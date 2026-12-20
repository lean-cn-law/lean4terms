import Lean4Terms.Corporations.Alibaba.Quark.CN.Biometrics.Effective20230606H0a64decb.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkBiometric
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Biometrics.Effective20230606H0a64decb

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem device :
    let s0 := observe
      [.«生物识别登录服务», .«已开通相应登录», .«指纹或人脸校验通过», .«已录他人生物识别信息», .«设备通过生物识别发操作指令»]
      [.«已禁用或清除»]
    paragraph_276.scope .user .permission .«免密码直登加密空间» s0 = .yes ∧
    paragraph_562.scope .provider .ban .«采集保存指纹人脸特征» s0 = .yes ∧
    paragraph_1268.scope .user .effect .«视为本人意愿» s0 = .yes ∧
    paragraph_1268.scope .provider .duty .«按指令操作» s0 = .yes ∧
    paragraph_1268.scope .user .liability .«他人登录操作风险» s0 = .yes := by
  decide +kernel

theorem replacement :
    let s0 := observe [.«更换设备», .«终止生物识别服务»] [.«已开通相应登录»]
    let s1 := observe [.«协议更新», .«清除本地数据», .«不同意更新»] []
    paragraph_1011.scope .user .duty .«重新开通并确认协议» s0 = .yes ∧
    paragraph_276.scope .user .permission .«免密码直登加密空间» s0 = .no ∧
    paragraph_1699.scope .provider .noDuty .«事先通知» s0 = .yes ∧
    paragraph_1699.scope .user .advice .«使用账号密码» s0 = .yes ∧
    paragraph_1832.scope .provider .duty .«公告客户端短信弹窗等通知» s1 = .yes ∧
    paragraph_1036.scope .user .duty .«重新开通并确认协议» s1 = .yes ∧
    paragraph_1947.scope .user .permission .«停用并关闭生物识别登录» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkBiometric
