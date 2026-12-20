import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipRenewal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem price :
    let s0 := observe
      [.«已成功开通自动续费», .«收到续费提示», .«选择不取消», .«续费时或之前续费价高于当期开通购买价»]
      [.«收到后已取消自动续费», .«扣款成功»]
    let s1 := observe [.«按路径成功取消», .«取消前已有委托扣款指令», .«依该指令扣费», .«收到续费提示», .«收到后已取消自动续费»] []
    paragraph_2206.scope .provider .duty .«当期届满前五日短信或推送等提醒» s0 = .yes ∧
    paragraph_2206.scope .provider .power .«按约通知扣下周期费用» s0 = .yes ∧
    paragraph_2320.scope .user .effect .«视为同意按约尝试扣款» s0 = .yes ∧
    paragraph_2320.scope .provider .effect .«不执行自动扣款» s0 = .yes ∧
    paragraph_2320.scope .provider .duty .«开通下期会员和自动续费» s0 = .no ∧
    paragraph_2748.scope .provider .effect .«原委托扣款指令仍有效» s1 = .yes ∧
    paragraph_2748.scope .provider .effect .«不退该指令已划费用» s1 = .yes ∧
    paragraph_2748.scope .provider .effect .«权益到期不再自动续费» s1 = .yes ∧
    paragraph_2206.scope .provider .power .«按约通知扣下周期费用» s1 = .no := by
  decide +kernel

theorem channels :
    let s0 := observe
      [.«本期即将到期», .«指定期内符合会员资格», .«账户已同意自动续费扣款», .«自动续费协议有效», .«通过支付宝支付»]
      [.«海外收银台支付»]
    let s1 := observe [.«海外收银台支付», .«申请自动续费时授权», .«本期即将到期», .«指定期内符合会员资格»] [.«账户已同意自动续费扣款»]
    paragraph_1485.scope .provider .power .«通知指定支付机构到期前二十四小时内扣下期费用» s0 = .yes ∧
    paragraph_1682.scope .user .duty .«依页签付款授权协议» s0 = .yes ∧
    paragraph_1872.scope .provider .power .«通知香港支付机构到期前二十四小时内从原支付账户扣下期费用» s0 = .no ∧
    paragraph_1872.scope .provider .power .«通知香港支付机构到期前二十四小时内从原支付账户扣下期费用» s1 = .yes ∧
    paragraph_1485.scope .provider .power .«通知指定支付机构到期前二十四小时内扣下期费用» s1 = .no := by
  decide +kernel

theorem duration :
    let s0 := observe [.«因续费失败或开通约定等会员服务终止», .«违反开通相关协议»] [.«指定期内符合会员资格»]
    let s1 := observe [.«已选择自动续费», .«按约自动扣费成功», .«自动续费成功», .«扣款成功»] []
    paragraph_911.scope .provider .possibility .«本期届满自动终止» s0 = .yes ∧
    paragraph_2134.scope .provider .effect .«续费服务长期有效» s0 = .no ∧
    paragraph_2855.scope .provider .effect .«自动续费同时终止» s0 = .yes ∧
    paragraph_2937.scope .provider .power .«视违约中止或终止自动续费» s0 = .yes ∧
    paragraph_1067.scope .provider .duty .«当期满后开通下一周期» s1 = .yes ∧
    paragraph_2320.scope .provider .duty .«开通下期会员和自动续费» s1 = .yes ∧
    paragraph_2527.scope .provider .effect .«不支持已划会员服务费退款» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipRenewal
