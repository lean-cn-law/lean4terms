import Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipPaymentPartner
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem payments :
    let s0 := observe [.«单渠道资金或额度不足», .«产品支持组合», .«已设置支付顺序», .«扣款失败»] []
    let s1 := observe [.«已设置支付顺序»] [.«另行设置或同意场景», .«渠道响应超时», .«扣款失败»]
    let s2 := observe [.«周期性扣款等除外场景», .«扣款涉及交易»] []
    paragraph_1105.scope .provider .permission .«按设定顺序组合多渠道扣款» s0 = .yes ∧
    paragraph_1105.scope .provider .permission .«按付款习惯组合多渠道扣款» s0 = .no ∧
    paragraph_1332.scope .provider .duty .«按用户所设支付顺序提供服务» s0 = .no ∧
    paragraph_1332.scope .provider .duty .«按用户所设支付顺序提供服务» s1 = .yes ∧
    paragraph_1476.scope .provider .effect .«一般每日交易不超过一千元» s2 = .no ∧
    paragraph_1476.scope .provider .effect .«不受该日常额度限制» s2 = .yes ∧
    paragraph_2304.scope .group .duty .«经客户端账单短信等展示交易» s2 = .yes := by
  decide +kernel

theorem termination :
    let s0 := observe [.«申请撤回特定第三方付款授权», .«限制支付账户功能», .«付款授权尚未终止»] []
    let s1 := observe [.«限制支付账户功能», .«任一所列事由成立»] [.«付款授权尚未终止»]
    paragraph_1934.scope .user .permission .«依指引或客服申请提前终止» s0 = .yes ∧
    paragraph_1934.scope .provider .possibility .«要求未完结订单及存续付款义务等条件» s0 = .yes ∧
    paragraph_1934.scope .provider .possibility .«继续执行相关授权指令» s0 = .yes ∧
    paragraph_2527.scope .provider .effect .«属停止服务事由» s0 = .yes ∧
    paragraph_1934.scope .provider .possibility .«继续执行相关授权指令» s1 = .no ∧
    paragraph_2369.scope .provider .power .«暂停中止或终止付款授权服务» s1 = .yes := by
  decide +kernel

theorem error :
    let s0 := observe [.«操作或传递错误», .«所列原因致不能正常提供服务», .«无法正常提供服务»] []
    let s1 := observe [.«服务终止后发现此前违法或违规目的使用», .«造成支付宝损失»] [.«未遵照指令或授权», .«操作或传递错误»]
    paragraph_1808.scope .provider .disclaimer .«本服务损失» s0 = .no ∧
    paragraph_2676.scope .provider .disclaimer .«无法正常提供服务» s0 = .yes ∧
    paragraph_2919.scope .provider .effort .«采取合理行动积极促使恢复» s0 = .yes ∧
    paragraph_1808.scope .provider .disclaimer .«本服务损失» s1 = .yes ∧
    paragraph_2604.scope .provider .claim .«要求相应赔偿» s1 = .yes := by
  decide +kernel

theorem channel :
    let s0 := observe [.«未及时足额付款», .«服务机构已经代偿商户»] [.«机构依法享有债权», .«提供服务商户», .«商户与用户共同确认的第三方»]
    let s1 := observe [.«未及时足额付款», .«服务机构已经代偿商户», .«机构依法享有债权», .«收到获授权第三方指令»] []
    let s2 := observe [.«履约争议», .«协商不成»] [.«本协议有约定»]
    paragraph_900.scope .external .effect .«属可授权特定第三方» s0 = .no ∧
    paragraph_900.scope .external .effect .«属可授权特定第三方» s1 = .yes ∧
    paragraph_900.scope .provider .permission .«转交其他付款渠道执行» s1 = .yes ∧
    paragraph_3207.scope .parties .permission .«向被告住所地有管辖权法院起诉» s2 = .yes ∧
    paragraph_3269.scope .provider .priority .«按支付服务协议等处理» s2 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipPaymentPartner
