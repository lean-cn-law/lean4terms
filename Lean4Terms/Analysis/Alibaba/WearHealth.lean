import Lean4Terms.Corporations.Alibaba.QwenWear.CN.CloudHealth.Observed20261220H86de532a.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearHealth
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.CloudHealth.Observed20261220H86de532a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem switchOff :
    let s0 := observe [.«健康云同步已关», .«有历史本地缓存», .«发出相关语音指令», .«欲关健康云同步»] [.«选择清除个人云端数据», .«已注销账号»]
    paragraph_166.scope .provider .duty .«停止新增健康记忆» s0 = .yes ∧
    paragraph_920.scope .user .duty .«二次确认» s0 = .yes ∧
    paragraph_1292.scope .provider .ban .«上传增量健康数据» s0 = .yes ∧
    paragraph_1345.scope .provider .effect .«语音拒答引导开云服务» s0 = .yes ∧
    paragraph_1431.scope .provider .effect .«展示缓存历史» s0 = .yes ∧
    paragraph_1496.scope .provider .duty .«清除账号全部运动健康云数据并关同步» s0 = .no ∧
    paragraph_1618.scope .provider .duty .«删除或匿名化健康数据» s0 = .no := by
  decide +kernel

theorem again :
    let s0 := observe [.«采集时同步及该类开启», .«断连时暂存», .«已重连», .«关闭该类别»] [.«当前同步及该类开启»]
    let s1 := observe [.«再次开启健康云同步», .«健康云同步开启», .«此类别开启», .«设备连接»] []
    paragraph_679.scope .provider .effect .«重连自动上传» s0 .currentSwitch = .no ∧
    paragraph_679.scope .provider .effect .«重连自动上传» s0 .collectionSwitch = .yes ∧
    paragraph_1028.scope .provider .effect .«该类仅留本地» s0 = .yes ∧
    paragraph_920.scope .user .noDuty .«二次确认» s1 = .yes ∧
    paragraph_631.scope .provider .effect .«采后约一分钟传应用并云存» s1 = .yes ∧
    paragraph_295.scope .provider .possibility .«为服务及相关模型优化» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearHealth
