import Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCRenew
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem two :
    let s0 := observe
      [.«已开通续费», .«已选择取消», .«至少提前二十四小时选择取消», .«选择终止前已有扣款委托», .«据指令在取消完成前扣费»]
      [.«至少提前二十四小时完成取消»]
    paragraph_2118.scope .provider .permission .«扣款尝试» s0 = .no ∧
    paragraph_2983.scope .provider .effect .«先前委托扣款指令仍有效» s0 = .yes ∧
    paragraph_2983.scope .provider .effect .«不退不补完成取消前所扣费用» s0 = .yes ∧
    paragraph_3060.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelChosen = .no ∧
    paragraph_3060.scope .provider .effect .«按服务自动续订并扣款» s0 .cancelCompleted = .yes := by
  decide +kernel

theorem pause :
    let s0 := observe [.«普通一次性会员有效期与续费并存», .«仍有一次性会员余额»] [.«续费服务终止»]
    let s1 := observe [.«续费服务终止», .«仍有一次性会员余额», .«已取消自动续费»] []
    paragraph_1949.scope .provider .duty .«优先自动续费并暂停普通会员时长» s0 = .yes ∧
    paragraph_1949.scope .provider .duty .«继续消耗一次性会员» s0 = .no ∧
    paragraph_1949.scope .provider .duty .«继续消耗一次性会员» s1 = .yes ∧
    paragraph_2915.scope .user .effect .«取消不影响当期权益» s1 = .yes := by
  decide +kernel

theorem channels :
    let s0 := observe [.«已开通续费», .«安卓端», .«安卓微信渠道», .«未开浏览器通知»] [.«苹果渠道», .«鸿蒙端»]
    paragraph_1659.scope .provider .duty .«会员到期前五日以短信站内信系统通知等显著提醒» s0 = .yes ∧
    paragraph_1809.scope .user .possibility .«无法及时收到续费提示» s0 = .yes ∧
    paragraph_2653.scope .user .permission .«经微信钱包支付设置关闭扣费» s0 = .yes ∧
    paragraph_2765.scope .user .permission .«经会员中心订阅管理取消» s0 = .yes ∧
    paragraph_2828.scope .user .permission .«经网盘会员福利购买会员帮助中心订阅管理说明取消» s0 = .no := by
  decide +kernel

theorem trouble :
    let s0 := observe [.«扣费出问题», .«共同过错致损», .«无法区分各方过错», .«余额不足等致续费失败»] []
    paragraph_1292.scope .provider .effect .«续费服务和相关会员终止» s0 = .yes ∧
    paragraph_3281.scope .provider .duty .«配合查明原因» s0 = .yes ∧
    paragraph_3281.scope .parties .liability .«均摊责任» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCRenew
