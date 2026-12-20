import Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressOrdersCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem dispute :
    let s0 := observe [.«买卖争议», .«不服平台决定», .«卖方二十日未申请», .«仲裁前»] [.«买方二十日未申请», .«适用法另有规定»]
    let s1 := observe [.«买卖争议», .«买方二十日未申请», .«卖方二十日未申请»] []
    paragraph_16787.scope .user .duty .«收决定后二十日内提请HKIAC并通知平台» s0 = .yes ∧
    paragraph_16787.scope .parties .effect .«视为同意平台决定终局且有约束» s0 .onePartyLate = .yes ∧
    paragraph_16787.scope .parties .effect .«视为同意平台决定终局且有约束» s0 .bothPartiesLate = .no ∧
    paragraph_17693.scope .parties .permission .«向有管辖权法院寻求禁令或其他衡平救济» s0 = .yes ∧
    paragraph_16787.scope .parties .effect .«视为同意平台决定终局且有约束» s1 .bothPartiesLate = .yes := by
  decide +kernel

theorem payment :
    let s0 := observe [.«买方», .«支付宝或平台账户收到全款», .«使用支付宝服务», .«卖方订购计划»] [.«购买落入保障范围», .«按双方同意本约及支付协议»]
    let s1 := observe [.«卖方订购计划», .«购买落入保障范围»] []
    paragraph_9773.scope .user .effect .«付款义务完全履行» s0 = .yes ∧
    paragraph_10127.scope .external .ban .«处置交易资金» s0 (toward := some .user) = .yes ∧
    paragraph_6976.scope .parties .effect .«交易适用买方保护» s0 = .no ∧
    paragraph_7244.scope .parties .effect .«支付宝服务协议3点4不适用» s0 = .no ∧
    paragraph_6976.scope .parties .effect .«交易适用买方保护» s1 = .yes ∧
    paragraph_7244.scope .parties .effect .«支付宝服务协议3点4不适用» s1 = .yes ∧
    paragraph_7269.scope .parties .effect .«补充服务协议3点4不适用» s1 = .yes := by
  decide +kernel

theorem exit :
    let s0 := observe [.«会员提前终止», .«会员注册终止», .«仍有有效在线交易», .«买卖争议», .«已受理买卖争议»] []
    paragraph_5770.scope .user .effect .«无交易服务使用资格» s0 = .yes ∧
    paragraph_5770.scope .provider .power .«酌定全部部分退买方或放款卖方» s0 = .yes ∧
    paragraph_7555.scope .provider .power .«酌定接受驳回支持文件» s0 = .yes ∧
    paragraph_7936.scope .provider .noDuty .«决定争议» s0 = .yes := by
  decide +kernel

theorem retention :
    let s0 := observe [.«交易或服务终止», .«法定义务必要»] [.«交易必要»]
    paragraph_14198.scope .user .duty .«立即删除保密信息» s0 .anyEnd = .yes ∧
    paragraph_14198.scope .user .duty .«立即删除保密信息» s0 .continuedNeed = .no ∧
    paragraph_14198.scope .user .ban .«保留保密信息» s0 = .no := by
  decide +kernel

theorem invalid :
    let s0 := observe [.«最新资料电邮发出满二十四小时», .«获知邮箱无效»] [.«邮寄后第五天»]
    let s1 := observe [.«邮寄后第五天»] []
    paragraph_16256.scope .user .effect .«视为收到通知» s0 = .no ∧
    paragraph_16256.scope .user .effect .«视为收到通知» s1 = .yes := by
  decide +kernel

theorem record :
    let s0 := observe [.«在线交易争议»] [.«法律禁止»]
    let s1 := observe [.«在线交易争议», .«法律禁止»] []
    paragraph_8315.scope .parties .priority .«平台记录优先且终局» s0 = .yes ∧
    paragraph_8315.scope .parties .priority .«平台记录优先且终局» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ExpressOrdersCN
