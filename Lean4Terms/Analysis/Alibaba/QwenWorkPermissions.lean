import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Permissions.Observed20261220Hb544534b.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkPermissions
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.Permissions.Observed20261220Hb544534b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem mic :
    let s0 := observe
      [.«安卓», .«进入麦克风设置», .«安卓十四及以上», .«主界面截屏», .«下载文件», .«安卓十及以上»]
      [.«苹果系统», .«鸿蒙», .«安卓九及以下»]
    paragraph_1226.scope .provider .effect .«查麦克风状态转系统不直接申请» s0 = .yes ∧
    paragraph_1715.scope .provider .effect .«直接申请麦克风» s0 = .no ∧
    paragraph_737.scope .provider .effect .«申请旧写入权限» s0 = .no ∧
    paragraph_3002.scope .provider .effect .«用MediaStore发布公共目录» s0 = .yes ∧
    paragraph_3219.scope .provider .ban .«以监听读取截图内容» s0 = .yes := by
  decide +kernel

theorem again :
    let s0 := observe [.«鸿蒙», .«进入位置设置», .«首次进入位置管理页»] [.«已获定位权限»]
    let s1 := observe [.«鸿蒙», .«从系统设置返回», .«下载文件»] [.«已获定位权限», .«首次进入位置管理页»]
    let s2 := observe [.«苹果系统», .«进入麦克风设置», .«麦克风首次点开启», .«相册新增入口»] []
    paragraph_2503.scope .provider .effect .«补发一次定位请求» s0 = .no ∧
    paragraph_2503.scope .provider .effect .«补发一次定位请求» s1 = .yes ∧
    paragraph_3104.scope .provider .effect .«应用下载目录建任务系统进度且不索广泛读写不显位置选择» s1 = .yes ∧
    paragraph_1715.scope .provider .effect .«直接申请麦克风» s2 = .yes ∧
    paragraph_1627.scope .provider .ban .«用于读整相册» s2 = .yes ∧
    paragraph_3971.scope .parties .effect .«指定照片文件访问和广泛授权分开» s2 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWorkPermissions
