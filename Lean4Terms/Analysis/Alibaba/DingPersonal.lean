import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Personal.Effective20230707H5e03c134.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingPersonal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Personal.Effective20230707H5e03c134

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem twoAccounts :
    let s0 := observe [.«勾选同意个人版协议», .«拟勾选个人版协议»] [.«该手机号已注册云盘»]
    let s1 := observe [.«勾选同意个人版协议», .«该手机号已注册云盘»] []
    let s2 := observe [.«勾选同意个人版协议»] []
    paragraph_1230.scope .provider .duty .«免费创建云盘账号» s0 = .yes ∧
    paragraph_1230.scope .user .duty .«事先阅读并同意云盘协议及隐私政策» s0 = .yes ∧
    paragraph_1404.scope .provider .duty .«绑定云盘账号» s0 = .no ∧
    paragraph_1480.scope .user .permission .«直接备份至云盘» s0 = .unknown ∧
    paragraph_1230.scope .provider .duty .«免费创建云盘账号» s1 = .no ∧
    paragraph_1404.scope .provider .duty .«绑定云盘账号» s1 = .yes ∧
    paragraph_1230.scope .provider .duty .«免费创建云盘账号» s2 = .unknown ∧
    paragraph_1404.scope .provider .duty .«绑定云盘账号» s2 = .unknown := by
  decide +kernel

theorem switchingAccounts :
    let s0 := observe [.«已绑定云盘», .«个人版服务», .«组织已购标准版权益», .«切换到个人版»] []
    let s1 := observe [.«已解绑云盘», .«个人版服务»] [.«已绑定云盘»]
    paragraph_1480.scope .user .permission .«直接备份至云盘» s0 = .yes ∧
    paragraph_1715.scope .user .power .«随时解除云盘绑定» s0 = .yes ∧
    paragraph_1823.scope .user .effect .«不能用标准版已购权益» s0 = .yes ∧
    paragraph_1715.scope .user .effect .«失去钉钉直接备份读取路径» s1 = .yes ∧
    paragraph_1480.scope .user .permission .«直接备份至云盘» s1 = .no := by
  decide +kernel

theorem differentFaults :
    let s0 := observe [.«云盘空间故障或不可用»] [.«钉钉原因»]
    let s1 := observe [.«云盘空间故障或不可用», .«钉钉原因»] []
    paragraph_1634.scope .external .duty .«解决云盘故障» s0 = .yes ∧
    paragraph_1634.scope .external .liability .«对用户承担故障责任» s0 = .yes ∧
    paragraph_1634.scope .external .duty .«解决云盘故障» s1 = .no ∧
    paragraph_1634.scope .provider .liability .«对用户承担故障责任» s1 = .unknown := by
  decide +kernel

theorem newCharges :
    let s0 := observe [.«免费试用», .«已公布收费»] [.«继续使用对应服务»]
    let s1 := observe [.«已公布收费», .«继续使用对应服务»] []
    let s2 := observe [.«不同意变更», .«个人版协议有约定»] []
    paragraph_1937.scope .provider .effect .«不放弃后续收费权» s0 = .yes ∧
    paragraph_1937.scope .user .duty .«按公布标准缴费» s0 = .no ∧
    paragraph_1937.scope .user .duty .«按公布标准缴费» s1 = .yes ∧
    paragraph_513.scope .user .duty .«立即停止使用» s2 = .yes ∧
    paragraph_2101.scope .parties .effect .«按钉钉服务协议和隐私政策填补» s2 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingPersonal
