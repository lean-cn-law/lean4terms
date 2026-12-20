import Lean4Terms.Corporations.Alibaba.Youku.CN.VIP.Effective20260714H4f4d6cd6.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuVip
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.CN.VIP.Effective20260714H4f4d6cd6

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem remedy :
    let s0 := observe [.«已开通会员», .«持续重大缺陷», .«合同目的不能实现»] [.«经优酷核实由此核心服务完全不能使用»]
    let s1 := observe
      [.«平台重大违约», .«经优酷核实由此核心服务完全不能使用», .«合同目的不能实现», .«已申请退款», .«满足任一退费事由», .«双方另有约定»]
      []
    paragraph_7024.scope .provider .effect .«原则不支持无理由退款» s0 = .yes ∧
    paragraph_7094.scope .user .permission .«申请退款» s0 = .no ∧
    paragraph_7094.scope .user .power .«解除协议» s1 = .yes ∧
    paragraph_7275.scope .provider .duty .«核实后按使用情况等独立核算并安排退款» s1 = .yes ∧
    paragraph_7275.scope .provider .duty .«原则原路退还付款人» s1 = .no := by
  decide +kernel

theorem channels :
    let s0 := observe [.«已开自动续费», .«已绑账户», .«已购会员», .«渠道自行定期», .«拟发起续费»] [.«足额扣款成功»]
    paragraph_9297.scope .provider .permission .«委托渠道届满前二十四小时及期后扣下期费» s0 = .yes ∧
    paragraph_9297.scope .provider .priority .«自主渠道扣费周期» s0 = .yes ∧
    paragraph_9297.scope .provider .effect .«自动扣费服务实现» s0 = .no ∧
    paragraph_9582.scope .provider .duty .«发起前五日短信或站内等提醒» s0 = .yes := by
  decide +kernel

theorem tiers :
    let s0 := observe [.«优酷VIP会员», .«同有两种优酷会员»] [.«优酷SVIP会员»]
    let s1 := observe [.«优酷SVIP会员», .«超出使用限制»] []
    paragraph_3597.scope .user .duty .«同时登录至多三台» s0 = .yes ∧
    paragraph_3597.scope .user .duty .«同时享受权益至多两台» s0 = .yes ∧
    paragraph_3734.scope .user .duty .«同时享受权益至多三台» s0 = .no ∧
    paragraph_6289.scope .provider .priority .«会员时长消耗» s0 = .yes ∧
    paragraph_3734.scope .user .duty .«同时登录至多八台» s1 = .yes ∧
    paragraph_3734.scope .user .duty .«同时享受权益至多三台» s1 = .yes ∧
    paragraph_3879.scope .user .duty .«立即关其他设备播放» s1 = .yes := by
  decide +kernel

theorem timeout :
    let s0 := observe [.«连续包月», .«取消续订», .«已停续费», .«限期加购», .«单项期满», .«未使用»] []
    paragraph_6139.scope .user .effect .«取消不影响当期权益» s0 = .yes ∧
    paragraph_5843.scope .provider .effect .«周期届满终止服务» s0 = .yes ∧
    paragraph_5843.scope .provider .effect .«不延长会员期限» s0 = .yes ∧
    paragraph_8236.scope .provider .effect .«期满不论用完与否不退款» s0 = .yes := by
  decide +kernel

theorem guest :
    let s0 := observe [.«苹果游客购买», .«系统升级还原清空等», .«游客绑定设备变化致损»] [.«会员账号注销»]
    paragraph_4084.scope .user .effect .«不能继续用绑定权益» s0 = .yes ∧
    paragraph_4084.scope .user .liability .«相应损失» s0 = .yes ∧
    paragraph_4352.scope .user .effect .«不能继续使用会员» s0 = .no := by
  decide +kernel

theorem termination :
    let s0 := observe [.«中止或终止会员服务后», .«本会员协议另定», .«有在途交易», .«会员通知发出»] []
    paragraph_10570.scope .provider .effect .«发送日视为送达» s0 = .yes ∧
    paragraph_10914.scope .provider .noDuty .«确保收到特别提示通知» s0 = .yes ∧
    paragraph_11029.scope .provider .effect .«不退已收费用» s0 = .no ∧
    paragraph_11113.scope .provider .power .«决定退费或扣作违约金» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuVip
