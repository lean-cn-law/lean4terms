import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearSharing
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem safety :
    let s0 := observe [.«使用支付», .«调用支付安全模块»] [.«调用天翼号码认证»]
    paragraph_5644.scope .external .ban .«读取网络通信内容» s0 (toward := some .user) = .yes ∧
    paragraph_8174.scope .external .effect .«涉及应用或设备使用网络粗略位置及主动输入» s0 (toward := some .user) = .yes ∧
    paragraph_8174.scope .external .ban .«用地址定位推广告或画像» s0 (toward := some .user) = .yes ∧
    paragraph_4926.scope .external .effect .«未列使用敏感权限» s0 (toward := some .user) = .no := by
  decide +kernel

theorem vendor :
    let s0 := observe [.«展示天气», .«录音转写总结»] [.«调用联通号码认证»]
    let s1 := observe [.«调用联通号码认证»] []
    paragraph_7527.scope .provider .effect .«共享位置信息» s0 = .yes ∧
    paragraph_7650.scope .provider .effect .«向阿里云传去标识语音及用户对话内容» s0 = .yes ∧
    paragraph_7720.scope .provider .effect .«服务端接口传输» s0 = .yes ∧
    paragraph_4527.scope .external .effect .«软件包本机采集» s0 (toward := some .user) = .no ∧
    paragraph_4592.scope .external .effect .«未列使用敏感权限» s1 (toward := some .user) = .yes ∧
    paragraph_4541.scope .external .effect .«收网络类型地址运营商本机号设备类型系统厂商» s1 (toward := some .user) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearSharing
