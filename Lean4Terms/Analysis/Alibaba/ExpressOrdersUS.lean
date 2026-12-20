import Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressOrdersUS
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8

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
    paragraph_56652.scope .user .duty .«收决定后二十日内提请HKIAC并通知平台» s0 = .yes ∧
    paragraph_56652.scope .parties .effect .«视为同意平台决定终局且有约束» s0 .onePartyLate = .yes ∧
    paragraph_56652.scope .parties .effect .«视为同意平台决定终局且有约束» s0 .bothPartiesLate = .no ∧
    paragraph_59867.scope .parties .permission .«向有管辖权法院寻求禁令或其他衡平救济» s0 = .yes ∧
    paragraph_56652.scope .parties .effect .«视为同意平台决定终局且有约束» s1 .bothPartiesLate = .yes := by
  decide +kernel

theorem payment :
    let s0 := observe [.«买方», .«支付宝或平台账户收到全款», .«使用支付宝服务», .«卖方订购计划»] [.«购买落入保障范围», .«按双方同意本约及支付协议»]
    let s1 := observe [.«卖方订购计划», .«购买落入保障范围»] []
    paragraph_31771.scope .user .effect .«付款义务完全履行» s0 = .yes ∧
    paragraph_32982.scope .external .ban .«处置交易资金» s0 (toward := some .user) = .yes ∧
    paragraph_21645.scope .parties .effect .«交易适用买方保护» s0 = .no ∧
    paragraph_22557.scope .parties .effect .«支付宝服务协议3点4不适用» s0 = .no ∧
    paragraph_21645.scope .parties .effect .«交易适用买方保护» s1 = .yes ∧
    paragraph_22557.scope .parties .effect .«支付宝服务协议3点4不适用» s1 = .yes ∧
    paragraph_22630.scope .parties .effect .«补充服务协议3点4不适用» s1 = .yes := by
  decide +kernel

theorem exit :
    let s0 := observe [.«会员提前终止», .«会员注册终止», .«仍有有效在线交易», .«买卖争议», .«已受理买卖争议»] []
    paragraph_17263.scope .user .effect .«无交易服务使用资格» s0 = .yes ∧
    paragraph_17263.scope .provider .power .«酌定全部部分退买方或放款卖方» s0 = .yes ∧
    paragraph_23793.scope .provider .power .«酌定接受驳回支持文件» s0 = .yes ∧
    paragraph_25105.scope .provider .noDuty .«决定争议» s0 = .yes := by
  decide +kernel

theorem retention :
    let s0 := observe [.«交易或服务终止», .«法定义务必要»] [.«交易必要»]
    paragraph_47848.scope .user .duty .«立即删除保密信息» s0 .anyEnd = .yes ∧
    paragraph_47848.scope .user .duty .«立即删除保密信息» s0 .continuedNeed = .no ∧
    paragraph_47848.scope .user .ban .«保留保密信息» s0 = .no := by
  decide +kernel

theorem invalid :
    let s0 := observe [.«最新资料电邮发出满二十四小时», .«获知邮箱无效»] [.«邮寄后第五天»]
    let s1 := observe [.«邮寄后第五天»] []
    paragraph_55114.scope .user .effect .«视为收到通知» s0 = .no ∧
    paragraph_55114.scope .user .effect .«视为收到通知» s1 = .yes := by
  decide +kernel

theorem record :
    let s0 := observe [.«在线交易争议»] [.«法律禁止»]
    let s1 := observe [.«在线交易争议», .«法律禁止»] []
    paragraph_26674.scope .parties .priority .«平台记录优先且终局» s0 = .yes ∧
    paragraph_26674.scope .parties .priority .«平台记录优先且终局» s1 = .no := by
  decide +kernel

theorem translation :
    let s0 := observe [.«使用交易服务», .«法律允许», .«税款应由平台支付»] [.«平台依法计算征收或缴纳»]
    let s1 := observe [.«使用交易服务引起», .«法律禁止»] []
    paragraph_52952.scope .provider .disclaimer .«间接损害» s0 = .yes ∧
    paragraph_44882.scope .user .duty .«自缴交易标的相关税关税征费等» s0 = .no ∧
    paragraph_46222.scope .user .duty .«赔平台及关联方人员代理使免直接间接损失含全额法律费用» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ExpressOrdersUS
