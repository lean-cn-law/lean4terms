import Lean4Terms.Corporations.Alibaba.Hema.CN.XBenefits.Observed20261219He84c13ab.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaXBenefits
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Hema.CN.XBenefits.Observed20261219He84c13ab

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem differentPoints :
    let s0 := observe
      [.«积分商品退货或退款», .«所余积分不足扣还», .«用积分订单退货退款», .«返还时原积分过期», .«X会员有效期已终止»]
      [.«恶意退货退款», .«异常套现积分»]
    paragraph_1981.scope .provider .effect .«按差额记负且新分优先抵负» s0 = .yes ∧
    paragraph_2064.scope .provider .power .«单方终止服务» s0 = .no ∧
    paragraph_2701.scope .provider .duty .«按退款比例返还抵扣积分» s0 = .yes ∧
    paragraph_2701.scope .user .effect .«返还到账起七天有效» s0 = .yes ∧
    paragraph_4028.scope .user .effect .«各项X权益无法继续使用» s0 = .yes := by
  decide +kernel

theorem channel :
    let s0 := observe [.«选定会员日», .«非盒马应用的其他线上渠道», .«单用或混用非支付宝付款», .«购买积分商品»] []
    paragraph_1367.scope .user .effect .«不参加八八折» s0 = .yes ∧
    paragraph_1418.scope .user .effect .«所有商品不参与积分» s0 = .yes ∧
    paragraph_1775.scope .user .effect .«仅支付宝支付部分参与积分» s0 = .yes ∧
    paragraph_2596.scope .user .effect .«不可使用积分» s0 = .yes := by
  decide +kernel

theorem priceExample :
    let s0 := observe [.«盒马应用或门店», .«可用积分商品», .«可用积分不少于五百», .«可用积分不少于一千», .«商品额高于五元»] [.«商品额高于十元»]
    paragraph_2176.scope .user .permission .«五百分抵五元» s0 = .yes ∧
    paragraph_2176.scope .user .permission .«一千分抵十元» s0 = .no := by
  decide +kernel

theorem productAndGift :
    let s0 := observe [.«已领指定菜», .«退货退款后剩余实付不足门槛», .«新增或已有未列业务»] [.«已通知或明示可用»]
    paragraph_3349.scope .user .duty .«退还指定菜或返还对应价款» s0 = .yes ∧
    paragraph_4566.scope .user .effect .«权益不自动扩展至未提及业务» s0 = .yes ∧
    paragraph_2064.scope .provider .effect .«不退已付X会费» s0 = .unknown := by
  decide +kernel

theorem firstPurchase :
    let s0 := observe [.«会员店首次消费», .«X会员有效»] []
    paragraph_3709.scope .user .permission .«在X会员店及其应用渠道购物» s0 = .yes ∧
    paragraph_3764.scope .provider .effect .«记入已享权益二百五十八元» s0 = .yes ∧
    paragraph_3829.scope .user .effect .«会员店商品不得叠加其他X权益» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HemaXBenefits
