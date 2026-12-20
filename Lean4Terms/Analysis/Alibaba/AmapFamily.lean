import Lean4Terms.Corporations.Alibaba.Amap.CN.Family.Observed20261220Hc09e48b5.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapFamily
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Family.Observed20261220Hc09e48b5

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem background :
    let s0 := observe
      [.«安卓设备», .«始终位置权限», .«始终共享位置开关», .«开启位置共享», .«已开位置权限», .«已关后台权限»]
      [.«后台运行权限含自启电量设置»]
    let s1 := observe [.«苹果系统设备», .«始终位置权限», .«始终共享位置开关»] [.«后台运行权限含自启电量设置»]
    let s2 := observe [.«安卓设备», .«始终位置权限», .«始终共享位置开关», .«后台运行权限含自启电量设置»] []
    paragraph_434.scope .user .possibility .«未打开应用也能实时共享» s0 = .no ∧
    paragraph_434.scope .provider .effect .«仅运行时含后台可共享» s0 = .yes ∧
    paragraph_686.scope .user .possibility .«未打开应用也能实时共享» s1 = .yes ∧
    paragraph_434.scope .user .possibility .«未打开应用也能实时共享» s2 = .yes := by
  decide +kernel

theorem otherChannels :
    let s0 := observe [.«安卓设备», .«关闭服务位置共享», .«开启行程共享», .«使用家人地图即时通讯»] []
    let s1 := observe [.«苹果系统设备», .«关闭系统定位权限», .«钉钉回传聊天信息»] []
    paragraph_434.scope .provider .effect .«不能继续位置共享» s0 = .yes ∧
    paragraph_1170.scope .provider .effect .«向家人共享当日行程» s0 = .yes ∧
    paragraph_135.scope .provider .permission .«为安全及即时通讯向钉钉提供设备昵称头像» s0 = .yes ∧
    paragraph_135.scope .external .effect .«钉钉回传聊天信息» s0 = .yes ∧
    paragraph_135.scope .provider .permission .«为安全客服使用聊天信息» s0 = .unknown ∧
    paragraph_686.scope .user .power .«暂停位置共享» s1 = .yes ∧
    paragraph_135.scope .provider .permission .«为安全客服使用聊天信息» s1 = .yes := by
  decide +kernel

theorem separateHarms :
    let s0 := observe [.«家庭聊违规»] [.«家庭聊违规致损»]
    paragraph_1499.scope .provider .power .«不经同意删除所发传播内容» s0 = .yes ∧
    paragraph_1499.scope .group .power .«高德及钉钉向公安等机关举报并提供相关信息» s0 = .yes ∧
    paragraph_1499.scope .user .liability .«自负造成的责任损失» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapFamily
