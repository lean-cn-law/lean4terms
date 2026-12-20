import Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaReturns.Effective20251226H5098545d.Agreement

namespace Lean4Terms.Analysis.Alibaba.DamaiFilm
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.CN.CinemaReturns.Effective20251226H5098545d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem threshold :
    let s0 := observe [.«实付低于退票服务费», .«影院可退标记»] [.«特殊场次不退»]
    let s1 := observe [.«退票成功»] [.«实付低于退票服务费»]
    paragraph_683.scope .external .effect .«支持退票» s0 = .yes ∧
    paragraph_2129.scope .provider .effect .«不支持退票» s0 = .yes ∧
    paragraph_2129.scope .provider .effect .«不支持退票» s1 = .no ∧
    paragraph_2129.scope .provider .duty .«成功后七工作日内原路退实付减费至支付宝» s1 = .yes := by
  decide +kernel

theorem selfService :
    let s0 := observe [.«已取票», .«影院规定时限内», .«电影票已购», .«不能前往或需改期», .«符合影院政策», .«符合本协议条件»] []
    let s1 := observe [.«影院规定时限内», .«电影票已购», .«不能前往或需改期», .«符合影院政策», .«符合本协议条件»] [.«已取票»]
    paragraph_1440.scope .provider .effect .«具备退改时间取票前提» s0 = .no ∧
    paragraph_584.scope .provider .duty .«提供线上自助退改服务» s0 = .no ∧
    paragraph_1440.scope .provider .effect .«具备退改时间取票前提» s1 = .yes ∧
    paragraph_584.scope .provider .duty .«提供线上自助退改服务» s1 = .yes := by
  decide +kernel

theorem exchange :
    let s0 := observe [.«符合影院政策», .«符合本协议条件»] [.«已经改签», .«大麦微信小程序»]
    let s1 := observe
      [.«符合影院政策», .«符合本协议条件», .«已经改签», .«改签», .«原单附赠商品», .«原单购买小食等»]
      [.«大麦微信小程序», .«影院系统退商品»]
    paragraph_2314.scope .user .permission .«同一订单改签一次» s0 = .yes ∧
    paragraph_2314.scope .user .permission .«同一订单改签一次» s1 = .no ∧
    paragraph_2314.scope .provider .effect .«不支持再次改签或退票» s1 = .yes ∧
    paragraph_2514.scope .provider .effect .«保留商品不支持更换» s1 = .yes ∧
    paragraph_2514.scope .provider .effect .«赠品收回不再赠送» s1 = .yes := by
  decide +kernel

theorem differentAssets :
    let s0 := observe [.«退票», .«原单同时开卡», .«原单购买小食等», .«退改后», .«原用影城卡特权», .«原用电影券代金券兑换券»] []
    paragraph_2226.scope .provider .effect .«同单新开影城卡不可退» s0 = .yes ∧
    paragraph_2226.scope .provider .duty .«实付商品款随票款退支付宝» s0 = .yes ∧
    paragraph_1601.scope .provider .effect .«自动退回电影券代金券兑换券» s0 = .yes ∧
    paragraph_1601.scope .user .effect .«仍计一次购票优惠» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DamaiFilm
