import Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioSubscriptionCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem year :
    let s0 := observe
      [.«年付», .«有未开始月份», .«本单期耗用本单套餐积分», .«申请退款»]
      [.«加油包», .«不符条件历史周期», .«法律不支持退款», .«渠道不支持退款», .«所请范围内套餐积分已用», .«所请范围内权益已发已用», .«苹果订阅»]
    let s1 := observe [.«订阅成功起七日内», .«审核同意退款»] [.«本单期耗用本单套餐积分», .«本单其他权益已用», .«苹果订阅»]
    paragraph_3472.scope .user .permission .«就未开始月份申请退款» s0 = .yes ∧
    paragraph_3472.scope .user .permission .«申请七日退款» s0 = .no ∧
    paragraph_3677.scope .parties .effect .«本项退款不适用» s0 .wholeSubscription = .yes ∧
    paragraph_3677.scope .parties .effect .«本项退款不适用» s0 .futureMonths = .no ∧
    paragraph_4061.scope .provider .duty .«合理期内按订单状态积分渠道风险法律审核» s0 = .yes ∧
    paragraph_4061.scope .provider .duty .«按月份及权益发放使用定额扣实际不可退支付手续费原路退» s0 = .unknown ∧
    paragraph_3472.scope .user .permission .«申请七日退款» s1 = .yes ∧
    paragraph_4061.scope .provider .duty .«按月份及权益发放使用定额扣实际不可退支付手续费原路退» s1 = .yes := by
  decide +kernel

theorem late :
    let s0 := observe
      [.«选择自动续订», .«主动退订», .«受渠道规则限制», .«届满前二十四小时内取消», .«渠道已成功扣下期款», .«已按期退订», .«取消前已有持续委托», .«渠道按该指令扣款»]
      [.«取消前授权具体指令»]
    paragraph_5849.scope .provider .permission .«依渠道规则到期后一定期内重试含余额不足» s0 = .no ∧
    paragraph_6525.scope .external .possibility .«可能已代扣下期费用» s0 (toward := some .user) = .yes ∧
    paragraph_6525.scope .parties .effect .«本期期满终止» s0 = .no ∧
    paragraph_6525.scope .parties .effect .«延至下一期期末» s0 = .yes ∧
    paragraph_7317.scope .parties .effect .«不退对应扣款» s0 .directInstruction = .no ∧
    paragraph_7317.scope .parties .effect .«不退对应扣款» s0 .recurringMandate = .yes := by
  decide +kernel

theorem debit :
    let s0 := observe
      [.«第三方渠道订阅», .«苹果订阅», .«扣款授权与订阅协议冲突», .«涉及扣款授权», .«平台指令错误», .«渠道超时», .«已设扣款顺序»]
      []
    let s1 := observe [.«依正确指令扣款», .«已建立扣款授权»] [.«平台指令错误», .«平台未依约操作»]
    paragraph_1352.scope .parties .priority .«第三方支付账单退款流程规则优先» s0 = .yes ∧
    paragraph_4061.scope .parties .priority .«苹果规则和审核结果优先» s0 = .yes ∧
    paragraph_7484.scope .parties .priority .«扣款事项本授权协议优先» s0 = .yes ∧
    paragraph_8233.scope .external .duty .«按用户顺序扣款» s0 (toward := some .user) = .no ∧
    paragraph_8543.scope .provider .disclaimer .«正确指令执行损失责任» s0 = .no ∧
    paragraph_7753.scope .external .noDuty .«逐笔验证» s1 (toward := some .user) = .yes ∧
    paragraph_8543.scope .provider .disclaimer .«正确指令执行损失责任» s1 = .yes := by
  decide +kernel

theorem credits :
    let s0 := observe [.«加购成功», .«月度过期», .«超过加购六个月», .«加购有余额»] []
    paragraph_4764.scope .provider .effect .«自动启用加购» s0 = .yes ∧
    paragraph_4685.scope .parties .effect .«清零且不延长恢复» s0 = .yes ∧
    paragraph_4838.scope .parties .effect .«不支持退订退款中途取消» s0 = .yes ∧
    paragraph_4872.scope .user .ban .«加购兑现金转让或换外部等值凭证» s0 = .yes := by
  decide +kernel

theorem monthly :
    let s0 := observe
      [.«续订按月», .«有效期调价», .«涨价», .«不同意调价», .«选择自动续订»]
      [.«主动退订», .«平台取消自动续订», .«涨价续期前依第十及十一条取消», .«主动按期退订», .«续订按年»]
    paragraph_1851.scope .user .effect .«同意涨价» s0 = .yes ∧
    paragraph_5795.scope .parties .effect .«持续自动续费不限次» s0 = .yes ∧
    paragraph_6119.scope .provider .duty .«扣费日前五日以短信邮件等提醒» s0 = .yes ∧
    paragraph_6119.scope .provider .duty .«扣费日前三十日以短信邮件等提醒» s0 = .no ∧
    paragraph_6274.scope .user .permission .«依本规则退订» s0 = .yes ∧
    paragraph_6274.scope .parties .effect .«委托扣款不可撤销» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioSubscriptionCN
