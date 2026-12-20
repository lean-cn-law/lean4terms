import Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3.Agreement

namespace Lean4Terms.Analysis.Alibaba.GenieStore
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem contract :
    let s0 := observe [.«商城收到订单», .«生成订单», .«已付款», .«缺货»] [.«该件实际出库直接发运», .«订单取消»]
    let s1 := observe [.«已付款», .«缺货», .«订单取消»] []
    let s2 := observe [.«商城收到订单», .«该件实际出库直接发运», .«尚未妥投», .«符合法规», .«符合异常情形»] []
    paragraph_3353.scope .user .effect .«生成订单仅为要约» s0 = .yes ∧
    paragraph_3353.scope .user .effect .«就该件与精灵或商家成立合同» s0 = .no ∧
    paragraph_3900.scope .user .power .«取消订单» s0 = .yes ∧
    paragraph_3900.scope .provider .duty .«办理退款» s0 .uponCancellation = .no ∧
    paragraph_3900.scope .provider .duty .«办理退款» s0 .paidShortage = .yes ∧
    paragraph_3900.scope .provider .duty .«办理退款» s1 .uponCancellation = .yes ∧
    paragraph_3900.scope .provider .duty .«办理退款» s1 .paidShortage = .yes ∧
    paragraph_3353.scope .user .effect .«就该件与精灵或商家成立合同» s2 = .yes ∧
    paragraph_4220.scope .provider .power .«单方取消并退款到支付账户» s2 = .yes := by
  decide +kernel

theorem wording :
    let s0 := observe [.«符合法规», .«以技术拆单等套取利益», .«注册使用或合意使用商城账号»] [.«注册使用或合意使用百度账号»]
    paragraph_4645.scope .provider .power .«认定异常» s0 .literalBaidu = .no ∧
    paragraph_4645.scope .provider .power .«认定异常» s0 .storeAccount = .yes ∧
    paragraph_4740.scope .provider .power .«认定异常» s0 = .unknown := by
  decide +kernel

theorem invoice :
    let s0 := observe [.«需开发票», .«需要专票», .«提交专票审核»] [.«专票审核通过»]
    let s1 := observe [.«发票信息变化», .«收票未核验», .«平台过错致不能抵扣»] [.«十日内未通知寄回»]
    paragraph_6839.scope .user .duty .«订单完成后三十日内在订单勾选填写» s0 = .yes ∧
    paragraph_6839.scope .user .permission .«勾选开专票» s0 = .no ∧
    paragraph_6839.scope .provider .effect .«专票审核通常三工作日» s0 = .yes ∧
    paragraph_7027.scope .user .permission .«联系客服修改» s1 = .yes ∧
    paragraph_7168.scope .user .duty .«收到发票十天内通知寄回» s1 = .yes ∧
    paragraph_7168.scope .provider .effect .«逾期不换» s1 = .no := by
  decide +kernel

theorem device :
    let s0 := observe [.«所售产品服务», .«本人所有移动设备», .«正常安装所必需»] [.«仅平台组成部分»]
    let s1 := observe [.«所售产品服务», .«本人所有移动设备»] [.«正常安装所必需»]
    paragraph_5168.scope .user .permission .«下载» s0 = .yes ∧
    paragraph_5426.scope .user .ban .«下载» s0 .allDownloads = .yes ∧
    paragraph_5426.scope .user .ban .«下载» s0 .licensedInstall = .no ∧
    paragraph_5168.scope .user .permission .«下载» s1 = .yes ∧
    paragraph_5426.scope .user .ban .«下载» s1 .licensedInstall = .yes := by
  decide +kernel

theorem login :
    let s0 := observe [.«首次注册商城», .«名称被回收», .«唯一凭证失效»] [.«同号码已有精灵账号»]
    paragraph_1748.scope .provider .effect .«自动注册精灵账号» s0 = .yes ∧
    paragraph_2378.scope .user .effect .«不影响手机号登录使用» s0 = .yes ∧
    paragraph_2602.scope .provider .power .«拒绝找回» s0 = .yes := by
  decide +kernel

theorem returnFees :
    let s0 := observe [.«平台实物下单», .«收货后七天无理由退货»] [.«商品质量退货»]
    let s1 := observe [.«商品质量退货»] [.«收货后七天无理由退货»]
    paragraph_4941.scope .provider .effect .«包邮» s0 = .yes ∧
    paragraph_4941.scope .user .duty .«负担寄回费» s0 = .yes ∧
    paragraph_4941.scope .external .duty .«由实际销售方承担退货运费» s0 = .no ∧
    paragraph_4941.scope .user .duty .«负担寄回费» s1 = .no ∧
    paragraph_4941.scope .external .duty .«由实际销售方承担退货运费» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.GenieStore
