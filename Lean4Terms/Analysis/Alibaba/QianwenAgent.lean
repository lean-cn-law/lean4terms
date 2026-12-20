import Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenAgent
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem blanket :
    let s0 := observe
      [.«高影响动作», .«用户授权», .«定时任务涉及不可逆动作»]
      [.«属已开通免密授权范围内支付», .«用户确认», .«针对执行结果授权», .«用户支付», .«免密扣款», .«已对该任务明确豁免确认»]
    let s1 := observe [.«高影响动作», .«属已开通免密授权范围内支付», .«定时任务涉及不可逆动作», .«已对该任务明确豁免确认», .«免密扣款»] []
    paragraph_3723.scope .provider .duty .«仅执行到待确认» s0 = .yes ∧
    paragraph_3723.scope .provider .duty .«经支付宝组件传指令直接支付» s0 = .no ∧
    paragraph_3723.scope .user .effect .«视为完全认可追认结果» s0 .scopeAuthorization = .yes ∧
    paragraph_3723.scope .user .effect .«视为完全认可追认结果» s0 .resultAuthorization = .no ∧
    paragraph_4615.scope .provider .possibility .«每次执行前弹出确认» s0 = .yes ∧
    paragraph_3723.scope .user .duty .«亲审详情» s1 .paymentStepOnly = .yes ∧
    paragraph_3723.scope .user .duty .«亲审详情» s1 .allStepsOfPayment = .no ∧
    paragraph_3723.scope .user .effect .«视为完全认可追认结果» s1 .resultAuthorization = .yes ∧
    paragraph_4615.scope .provider .possibility .«每次执行前弹出确认» s1 = .no := by
  decide +kernel

theorem pending :
    let s0 := observe [.«请求中断», .«请求已发出», .«第三方已接收», .«第三方消费纠纷»] []
    let s1 := observe [.«请求中断», .«请求已发出», .«第三方已接收», .«第三方继续处理»] []
    paragraph_4015.scope .provider .effort .«合理努力数秒内生效» s0 = .yes ∧
    paragraph_4015.scope .provider .possibility .«第三方仍最终完成» s0 = .unknown ∧
    paragraph_4146.scope .provider .duty .«能力范围内必要协助» s0 = .yes ∧
    paragraph_4146.scope .provider .disclaimer .«第三方履约担保» s0 = .yes ∧
    paragraph_4015.scope .provider .possibility .«第三方仍最终完成» s1 = .yes := by
  decide +kernel

theorem binding :
    let s0 := observe
      [.«授权绑定第三方账号», .«使用对应平台服务», .«下达具体目标», .«特定订单场景», .«支付前»]
      [.«用户许可», .«用户明确授权共享»]
    paragraph_3623.scope .user .permission .«继续享有第三方账号原有相应权益» s0 = .yes ∧
    paragraph_2741.scope .user .duty .«明确授权填单生成预单及调用支付宝组件协助付款» s0 = .yes ∧
    paragraph_3234.scope .provider .ban .«擅自共享敏感个人数据» s0 = .yes ∧
    paragraph_3234.scope .provider .effect .«按页面提示为绑定互通及功能授权共享必要信息» s0 = .no ∧
    paragraph_2959.scope .user .duty .«再核页面或源头最新信息» s0 = .yes ∧
    paragraph_3723.scope .provider .duty .«经支付宝组件传指令直接支付» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenAgent
