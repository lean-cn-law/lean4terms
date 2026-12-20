import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardCharter.Effective20160328H19cec621.Agreement

namespace Lean4Terms.Analysis.Alibaba.XiangtaoCharter
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardCharter.Effective20160328H19cec621

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem roles :
    let s0 := observe
      [.«卡已售出», .«三类人为不同主体», .«合法授权持卡人», .«实际用已激活卡购买商品服务»]
      [.«属购买人», .«本人购卡», .«申请退卡»]
    let s1 := observe [.«一次购卡至少一万元»] [.«一次购卡超一万元»]
    paragraph_404.scope .user .effect .«属持卡人» s0 = .yes ∧
    paragraph_664.scope .user .effect .«卡附权益仅归购买人» s0 = .yes ∧
    paragraph_710.scope .user .effect .«激活人与持卡人使用视为合法授权» s0 = .yes ∧
    paragraph_776.scope .provider .liability .«对用卡承担法律和章程责任» s0 = .yes ∧
    paragraph_1762.scope .user .permission .«申请退卡» s0 = .no ∧
    paragraph_923.scope .userOrThird .duty .«先出示有效身份证件» s1 .thresholdInclusive = .yes ∧
    paragraph_923.scope .userOrThird .duty .«先出示有效身份证件» s1 .thresholdStrict = .no := by
  decide +kernel

theorem time :
    let s0 := observe [.«有效期已满», .«已绑定», .«仍有余额», .«已逾期无效», .«属购买人», .«购买凭证与购卡时一致»] [.«该卡已延期过»]
    let s1 := observe
      [.«有效期已满», .«已绑定», .«仍有余额», .«已逾期无效», .«属购买人», .«已激活», .«该卡已延期过»]
      [.«购买凭证与购卡时一致»]
    paragraph_1303.scope .provider .permission .«为持卡人延期六个月» s0 = .yes ∧
    paragraph_1369.scope .user .permission .«凭购买凭证申请续期» s0 = .yes ∧
    paragraph_1303.scope .provider .permission .«为持卡人延期六个月» s1 = .no ∧
    paragraph_1369.scope .user .permission .«凭购买凭证申请续期» s1 = .no := by
  decide +kernel

theorem unused :
    let s0 := observe [.«申请退卡», .«已激活», .«余额为零», .«属购买人», .«发生合理运输费»] [.«违反第五点六未及时采取措施»]
    let s1 := observe [.«申请退卡», .«余额为零», .«属购买人», .«违反第五点六未及时采取措施», .«满足第六条第一款所列全部条件»] [.«已激活»]
    let s2 := observe [.«申请退卡», .«已开发票», .«部分退款», .«购卡开电子发票», .«办理退卡»] []
    paragraph_1809.scope .user .effect .«满足未激活零余额要求» s0 = .no ∧
    paragraph_1762.scope .user .permission .«申请退卡» s0 = .no ∧
    paragraph_1809.scope .user .effect .«满足未激活零余额要求» s1 = .yes ∧
    paragraph_1762.scope .user .permission .«申请退卡» s1 = .yes ∧
    paragraph_1975.scope .provider .duty .«按实际消费重开电子发票» s2 = .yes ∧
    paragraph_1975.scope .provider .duty .«系统冲红原电子发票» s2 = .yes ∧
    paragraph_1975.scope .user .duty .«提供发票原件» s2 .invoiceIfIssued = .yes := by
  decide +kernel

theorem meaning :
    let s0 := observe [.«双方另约», .«系统维护优化升级», .«向购买人出示»] [.«章程未尽事宜»]
    let s1 := observe [.«章程未尽事宜», .«双方另约»] [.«向购买人公布», .«向购买人出示»]
    paragraph_3636.scope .provider .priority .«按双方另约执行» s0 .gapOnly = .no ∧
    paragraph_3636.scope .provider .priority .«按双方另约执行» s0 .generalOverride = .yes ∧
    paragraph_3636.scope .provider .priority .«按双方另约执行» s0 = .unknown ∧
    paragraph_2684.scope .provider .power .«暂停激活使用等服务» s0 = .yes ∧
    paragraph_3689.scope .provider .effect .«章程修改生效» s0 = .yes ∧
    paragraph_3636.scope .provider .priority .«按双方另约执行» s1 .gapOnly = .yes ∧
    paragraph_3636.scope .provider .priority .«按双方另约执行» s1 .generalOverride = .yes ∧
    paragraph_3689.scope .provider .effect .«章程修改生效» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.XiangtaoCharter
