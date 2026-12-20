import Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e.Agreement

namespace Lean4Terms.Analysis.Alibaba.DamaiShow
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem payment :
    let s0 := observe [.«成功提交订单», .«规定期限已过»] [.«按时付清», .«完成付款»]
    let s1 := observe [.«成功提交订单», .«完成付款», .«按时付清», .«订单已生效», .«异常订购»] []
    paragraph_549.scope .parties .effect .«订单成立» s0 = .yes ∧
    paragraph_549.scope .parties .effect .«订单生效» s0 = .no ∧
    paragraph_549.scope .provider .effect .«订单自动取消» s0 = .yes ∧
    paragraph_549.scope .parties .effect .«订单生效» s1 = .yes ∧
    paragraph_549.scope .provider .effect .«订单自动取消» s1 = .no ∧
    paragraph_701.scope .provider .power .«取消订单» s1 = .yes := by
  decide +kernel

theorem oneUsed :
    let s0 := observe [.«票页无忧退», .«同订单有票用过», .«完成付款»] [.«整单均未用»]
    let s1 := observe [.«票页无忧退», .«整单均未用», .«完成付款», .«退票流程结束», .«需退款»] [.«原渠道支持退款»]
    paragraph_2389.scope .provider .effect .«剩余票不能无忧退» s0 = .yes ∧
    paragraph_2466.scope .user .permission .«随时在线申请整单退» s0 = .no ∧
    paragraph_2466.scope .user .permission .«随时在线申请整单退» s1 = .yes ∧
    paragraph_2466.scope .provider .duty .«流程结束后七工作日内原路退实付款» s1 = .no ∧
    paragraph_2466.scope .provider .duty .«联系取得新渠道» s1 = .yes := by
  decide +kernel

theorem feeAndOverride :
    let s0 := observe [.«票页条件退», .«用户原因», .«申请距开演大于三日», .«距开演超过三至三十天»] [.«项目另定»]
    let s1 := observe [.«票页条件退», .«用户原因», .«项目另定»] [.«申请距开演大于三日»]
    paragraph_3119.scope .provider .effect .«手续费八成» s0 = .yes ∧
    paragraph_2660.scope .provider .effect .«不支持退票» s0 = .no ∧
    paragraph_2660.scope .provider .effect .«不支持退票» s1 = .no ∧
    paragraph_3133.scope .provider .priority .«退票规则» s1 = .yes := by
  decide +kernel

theorem exchange :
    let s0 := observe
      [.«票页限时换», .«误购需换票», .«付款两小时内联系», .«同一项目», .«有库存», .«提出距举办正好三天»]
      [.«提出距举办超过三天»]
    let s1 := observe [.«票页限时换», .«误购需换票», .«同一项目», .«有库存», .«提出距举办超过三天»] [.«付款两小时内联系»]
    paragraph_3228.scope .user .permission .«申请限时换» s0 .exactlyThreeIncluded = .yes ∧
    paragraph_3228.scope .user .permission .«申请限时换» s0 .strictlyEarlier = .no ∧
    paragraph_3228.scope .user .permission .«申请限时换» s1 .strictlyEarlier = .no ∧
    paragraph_3228.scope .user .effect .«不能换票» s1 = .yes := by
  decide +kernel

theorem gift :
    let s0 := observe [.«发起转赠»] [.«受赠人票夹确认»]
    let s1 := observe [.«发起转赠», .«受赠人票夹确认»] []
    let s2 := observe [.«转赠完成», .«需退票», .«主办方主动取消», .«电子票»] []
    paragraph_3534.scope .user .permission .«撤回转赠» s0 = .yes ∧
    paragraph_3534.scope .parties .effect .«转赠完成» s0 = .no ∧
    paragraph_3534.scope .user .permission .«撤回转赠» s1 = .no ∧
    paragraph_3534.scope .parties .effect .«转赠完成» s1 = .yes ∧
    paragraph_3593.scope .user .duty .«沿原路径逐级转回原始订票人» s2 .returnAlways = .yes ∧
    paragraph_3593.scope .user .duty .«沿原路径逐级转回原始订票人» s2 .hostVoids = .no ∧
    paragraph_3593.scope .provider .effect .«受赠票自动作废» s2 = .yes ∧
    paragraph_3593.scope .provider .duty .«退款退至原始订票人账户» s2 = .yes := by
  decide +kernel

theorem advance :
    let s0 := observe [.«预售付款», .«预售缺票未获订票»] []
    paragraph_4119.scope .user .ban .«因实收座位区域不理想申请退票» s0 = .yes ∧
    paragraph_4212.scope .provider .duty .«返还已付订票款» s0 = .yes ∧
    paragraph_4212.scope .provider .disclaimer .«缺票违约赔偿» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DamaiShow
