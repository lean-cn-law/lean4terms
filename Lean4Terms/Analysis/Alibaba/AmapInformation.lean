import Lean4Terms.Corporations.Alibaba.Amap.CN.Information.Effective20251128Hf0b0d4b3.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapInformation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Information.Effective20251128Hf0b0d4b3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem whichTerms :
    let s0 := observe [.«两组条款冲突», .«发布时间相同»] [.«主条款发布更晚», .«信息服务条款发布更晚»]
    let s1 := observe [.«两组条款冲突»] []
    let s2 := observe [.«信息服务条款待明确有歧义或未规定»] []
    paragraph_133.scope .provider .priority .«信息服务条款优先» s0 = .yes ∧
    paragraph_133.scope .provider .priority .«服务主条款优先» s0 = .no ∧
    paragraph_133.scope .provider .priority .«信息服务条款优先» s1 = .unknown ∧
    paragraph_133.scope .provider .priority .«服务主条款优先» s1 = .unknown ∧
    paragraph_133.scope .provider .priority .«服务主条款补充» s2 = .yes := by
  decide +kernel

theorem threeSteps :
    let s0 := observe [.«点击提交订单», .«系统确认成功», .«提交订单», .«下单», .«合同成立», .«部分预订订单»] [.«支付成功»]
    let s1 := observe [.«已支付价款», .«订单未生效»] [.«合同生效»]
    paragraph_3820.scope .user .effect .«与服务方合同成立» s0 = .yes ∧
    paragraph_3820.scope .user .effect .«另须服务方确认才生效» s0 = .yes ∧
    paragraph_4012.scope .user .effect .«无权要求提供团购商品服务» s0 = .yes ∧
    paragraph_4213.scope .user .permission .«凭订单或核销码二维码获商品服务» s0 = .unknown ∧
    paragraph_3820.scope .provider .effect .«已付款项原路退回» s1 = .yes ∧
    paragraph_4213.scope .user .permission .«凭订单或核销码二维码获商品服务» s1 = .no := by
  decide +kernel

theorem hotel :
    let s0 := observe [.«不可抗力或服务方原因无法提供», .«高德核实属实», .«酒店等有特殊取消政策订单»] []
    let s1 := observe [.«不可抗力或服务方原因无法提供», .«高德核实属实»] [.«酒店等有特殊取消政策订单»]
    let s2 := observe [.«拒绝变更», .«客观变化页面错误系统故障等需修改合同», .«酒店等有特殊取消政策订单»] []
    paragraph_4580.scope .user .claim .«要求服务方退款» s0 = .no ∧
    paragraph_4702.scope .user .claim .«要求服务方退款» s0 = .unknown ∧
    paragraph_4580.scope .user .claim .«要求服务方退款» s1 = .yes ∧
    paragraph_4580.scope .user .effect .«与服务方合同解除» s1 = .yes ∧
    paragraph_4641.scope .user .claim .«要求服务方退款» s2 = .yes ∧
    paragraph_4641.scope .user .effect .«与服务方合同解除» s2 = .yes := by
  decide +kernel

theorem consumed :
    let s0 := observe [.«已实际消费后要求退款», .«已消费», .«充分证据证明实质瑕疵或不符»] [.«提供服务时违法», .«严重质量问题»]
    let s1 := observe [.«已实际消费后要求退款», .«已消费», .«严重质量问题»] [.«充分证据证明实质瑕疵或不符»]
    paragraph_4767.scope .external .power .«原则上拒绝退款» s0 = .yes ∧
    paragraph_5000.scope .provider .effect .«排除一般原路退款条款» s0 = .no ∧
    paragraph_4767.scope .external .power .«原则上拒绝退款» s1 = .no ∧
    paragraph_5000.scope .provider .effect .«排除一般原路退款条款» s1 = .yes := by
  decide +kernel

theorem risk :
    let s0 := observe [.«申请符合退款条件», .«存在高频大额退款等异常», .«购买咨询争议»] []
    let s1 := observe
      [.«申请符合退款条件», .«使用优惠券支付», .«发生退款»]
      [.«已消费且缺充分证据证明实质瑕疵或不符», .«明示不支持退款», .«不合服务方取消或退款政策», .«存在高频大额退款等异常»]
    paragraph_4949.scope .provider .effect .«退款沿支付原路退至支付账户» s0 = .no ∧
    paragraph_5093.scope .provider .power .«视情要求解释及充分抗辩证据» s0 = .yes ∧
    paragraph_6349.scope .user .claim .«经司法执法机关要求提供相关资料» s0 = .yes ∧
    paragraph_4949.scope .provider .effect .«退款沿支付原路退至支付账户» s1 = .yes ∧
    paragraph_5350.scope .provider .effect .«退款总额先扣券额余下依流程退» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapInformation
