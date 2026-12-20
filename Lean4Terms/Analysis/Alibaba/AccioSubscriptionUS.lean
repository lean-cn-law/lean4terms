import Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioSubscriptionUS
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem changes :
    let s0 := observe [.«用国际站凭据注册Accio», .«订阅已修改», .«经销商订阅», .«拟取消订阅», .«提出取消», .«个人加购»] []
    paragraph_3702.scope .parties .effect .«两账户自动关联» s0 = .yes ∧
    paragraph_3702.scope .parties .effect .«共享含积分的套餐权益» s0 = .yes ∧
    paragraph_3702.scope .parties .effect .«修改自动同时适用于Accio与关联的国际站人工智能功能含AI模式和智能助手» s0 = .yes ∧
    paragraph_7887.scope .user .duty .«依经销商条款经经销商取消» s0 = .yes ∧
    paragraph_3099.scope .parties .priority .«经销商支付账单退款规则取代本条款» s0 = .yes ∧
    paragraph_515.scope .user .duty .«先为有效付费订户按指引加购» s0 = .yes ∧
    paragraph_9534.scope .parties .effect .«周期结束后取消生效» s0 = .yes := by
  decide +kernel

theorem trial :
    let s0 := observe [.«试用中退免费», .«试用中切换升降级», .«加购成功», .«法律要求退款»] []
    let s1 := observe [.«加购成功», .«月度耗尽», .«超过加购六个月», .«加购有余额»] [.«法律要求退款»]
    paragraph_9886.scope .parties .effect .«订阅立即终止未用权限没收» s0 = .yes ∧
    paragraph_10068.scope .parties .effect .«试用立即终止» s0 = .yes ∧
    paragraph_11597.scope .parties .effect .«不支持退订退款中途取消» s0 = .no ∧
    paragraph_11597.scope .parties .effect .«不支持退订退款中途取消» s1 = .yes ∧
    paragraph_10970.scope .parties .effect .«清零且不延长恢复» s1 = .yes ∧
    paragraph_11277.scope .provider .effect .«自动启用加购» s1 = .yes := by
  decide +kernel

theorem paid :
    let s0 := observe [.«付费订阅», .«欲免续期扣费», .«涨价»] [.«已取消订阅», .«涨价续期前依第十一及十二条取消»]
    paragraph_4700.scope .user .effect .«同意涨价» s0 = .yes ∧
    paragraph_6540.scope .parties .effect .«平台或经销商预定日扣费等长连续续订» s0 = .yes ∧
    paragraph_7267.scope .user .duty .«末日起点前至少二十四小时取消» s0 .lastDayStart = .yes ∧
    paragraph_7267.scope .user .duty .«到期前至少二十四小时取消» s0 .termExpiry = .yes ∧
    paragraph_8341.scope .parties .effect .«管辖争议依使用条款» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioSubscriptionUS
