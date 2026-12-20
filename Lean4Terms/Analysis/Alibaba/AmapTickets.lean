import Lean4Terms.Corporations.Alibaba.Amap.CN.Tickets.Effective20251128Hfd4bb261.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapTickets
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Tickets.Effective20251128Hfd4bb261

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem precedence :
    let s0 := observe [.«两组条款冲突», .«主条款发布更晚»] [.«门票条款发布更晚», .«发布时间相同»]
    let s1 := observe [.«两组条款冲突»] []
    paragraph_142.scope .provider .priority .«服务主条款优先» s0 = .yes ∧
    paragraph_142.scope .provider .priority .«门票条款优先» s0 = .no ∧
    paragraph_142.scope .provider .priority .«门票条款优先» s1 = .unknown := by
  decide +kernel

theorem ticketContract :
    let s0 := observe [.«点击提交订单», .«系统确认成功», .«提交订单», .«合同成立», .«下单», .«部分预订订单»] [.«支付成功»]
    let s1 := observe [.«支付成功», .«已支付价款», .«订单未生效», .«提交订单», .«订单明确说明线下向商家直付»] []
    paragraph_2654.scope .user .effect .«与商家合同成立» s0 = .yes ∧
    paragraph_2654.scope .user .effect .«另须商家确认才生效» s0 = .yes ∧
    paragraph_2901.scope .user .effect .«无权要求提供团购商品服务» s0 = .yes ∧
    paragraph_5251.scope .user .effect .«视为与商家合同成立» s0 = .no ∧
    paragraph_5251.scope .user .effect .«视为与商家合同成立» s1 = .yes ∧
    paragraph_2654.scope .provider .effect .«已付款项原路退回» s1 = .yes ∧
    paragraph_5095.scope .user .duty .«通过高德门票向商家支付» s1 = .no ∧
    paragraph_5095.scope .user .duty .«依与商家约定按时支付» s1 = .yes := by
  decide +kernel

theorem refund :
    let s0 := observe [.«申请符合退款条件», .«已消费», .«存在高频大额退款等异常»] [.«充分证据证明实质瑕疵或不符»]
    let s1 := observe
      [.«申请符合退款条件», .«使用优惠券支付», .«发生退款»]
      [.«已消费且缺充分证据证明实质瑕疵或不符», .«明示不支持退款», .«不合商家退票预订取消政策», .«适用取消退款费用», .«存在高频大额退款等异常»]
    paragraph_3135.scope .provider .effect .«排除一般原路退款条款» s0 = .yes ∧
    paragraph_3086.scope .provider .effect .«退款沿支付原路退至支付账户» s0 = .no ∧
    paragraph_3262.scope .provider .power .«视情要求解释及充分抗辩证据» s0 = .yes ∧
    paragraph_3086.scope .provider .effect .«退款沿支付原路退至支付账户» s1 = .yes ∧
    paragraph_3370.scope .provider .priority .«依页面确认券能否退回重用» s1 = .yes ∧
    paragraph_3419.scope .provider .effect .«退款总额先扣券额余下依流程退» s1 = .yes := by
  decide +kernel

theorem support :
    let s0 := observe [.«市场突变或不可抗力等致信息不准或滞后», .«代订»] [.«满足安心订条件»]
    let s1 := observe [.«其他恶意下单»] [.«利用退款规则取消订单»]
    paragraph_3589.scope .provider .effect .«仅受托按要求向商家或第三方购买» s0 = .yes ∧
    paragraph_3724.scope .provider .effort .«协助与商家沟通解决» s0 = .yes ∧
    paragraph_3724.scope .provider .duty .«按安心订保障约定处理» s0 = .no ∧
    paragraph_4797.scope .provider .power .«要求消除影响并赔偿损失» s1 = .no := by
  decide +kernel

theorem appendix :
    let s0 := observe [.«饮酒», .«快艇»] [.«获准离艇»]
    let s1 := observe [.«快艇», .«获准离艇»] []
    paragraph_7331.scope .user .ban .«参加高危活动» s0 = .yes ∧
    paragraph_7412.scope .user .ban .«参与漂流» s0 = .yes ∧
    paragraph_8077.scope .user .ban .«参与快艇» s0 = .yes ∧
    paragraph_8302.scope .user .ban .«途中离艇下水» s0 = .yes ∧
    paragraph_8761.scope .user .advice .«不宜参与滑草滑沙» s0 = .yes ∧
    paragraph_8302.scope .user .ban .«途中离艇下水» s1 = .no ∧
    paragraph_8077.scope .user .ban .«参与快艇» s1 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapTickets
