import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Permissions.Observed20261220Hd6616466.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingPermissions
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Permissions.Observed20261220Hd6616466

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem watch :
    let s0 := observe [.«鸿蒙手表», .«无线快传», .«切后台»] [.«可获取精准位置»]
    let s1 := observe [.«鸿蒙手表», .«无线快传», .«可获取精准位置»] []
    paragraph_5481.scope .provider .possibility .«以粗略位置辅助发现连接» s0 = .yes ∧
    paragraph_5308.scope .parties .effect .«云端同步和下载更新列为未来用途» s0 = .yes ∧
    paragraph_5226.scope .provider .possibility .«保障录音等长任务连续完整» s0 = .yes ∧
    paragraph_5481.scope .provider .possibility .«以粗略位置辅助发现连接» s1 = .no ∧
    paragraph_5391.scope .provider .possibility .«以精准位置辅助发现设备优化传输» s1 = .yes := by
  decide +kernel

theorem ports :
    let s0 := observe [.«苹果系统», .«正在使用应用», .«位置考勤»] [.«开启通讯录权限»]
    let s1 := observe [.«鸿蒙主表», .«已打开钉钉», .«开启通讯录权限»] []
    let s2 := observe
      [.«安卓», .«一键联网»]
      [.«钉钉智能办公网络设备用户», .«安全保障», .«位置考勤», .«聊天发送位置», .«小程序地理服务», .«AI表格填写实时定位», .«无线网络考勤»]
    let s3 := observe [.«安卓», .«AI表格填写实时定位»] []
    paragraph_2448.scope .provider .possibility .«获取地理位置» s0 = .yes ∧
    paragraph_2538.scope .provider .possibility .«读通讯录推荐好友或匹配推荐同事» s0 = .no ∧
    paragraph_4227.scope .provider .possibility .«读剪贴板用于AI助理等交互» s1 = .yes ∧
    paragraph_3967.scope .provider .possibility .«读通讯录推荐好友或匹配推荐同事» s1 = .yes ∧
    paragraph_1095.scope .provider .possibility .«获取精准位置» s2 = .no ∧
    paragraph_1260.scope .provider .possibility .«获取粗略位置» s2 = .no ∧
    paragraph_1095.scope .provider .possibility .«获取精准位置» s3 = .yes ∧
    paragraph_1260.scope .provider .possibility .«获取粗略位置» s3 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingPermissions
