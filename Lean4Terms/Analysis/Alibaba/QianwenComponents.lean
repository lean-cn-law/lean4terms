import Lean4Terms.Corporations.Alibaba.Qwen.CN.SDK.Observed20261220Hc1e48171.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenComponents
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.SDK.Observed20261220Hc1e48171

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem mobile :
    let s0 := observe [.«千问内闪购下单», .«使用iOS版», .«分享至钉钉»] [.«安卓», .«安卓或鸿蒙»]
    paragraph_6096.scope .external .possibility .«自采无线参数网络类型屏幕密度» s0 (toward := some .user) = .yes ∧
    paragraph_6096.scope .external .possibility .«自采卡及设备标识无线参数网络类型屏幕密度传感器列表运营商等» s0 (toward := some .user) = .no ∧
    paragraph_1675.scope .external .possibility .«自采剪贴板» s0 (toward := some .user) = .yes ∧
    paragraph_1675.scope .external .ban .«收个人信息» s0 (toward := some .user) = .no := by
  decide +kernel

theorem localProcessing :
    let s0 := observe [.«华为推送», .«Tinker安全修复», .«Qigsaw动态研发框架», .«千问位置服务调用高德»] []
    paragraph_1075.scope .external .ban .«上传系统设置运营商SSID及IP至华为服务器» s0 (toward := some .user) = .yes ∧
    paragraph_7076.scope .external .ban .«保存或上传系统版本厂商本应用进程» s0 (toward := some .user) = .yes ∧
    paragraph_6956.scope .external .effect .«不向提供方传输个人信息» s0 (toward := some .user) = .yes ∧
    paragraph_6394.scope .external .possibility .«地图组件采经纬设备网络标识应用系统及起终点» s0 (toward := some .user) = .yes ∧
    paragraph_6675.scope .external .possibility .«定位组件采经纬设备网络标识应用系统及起终点» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenComponents
