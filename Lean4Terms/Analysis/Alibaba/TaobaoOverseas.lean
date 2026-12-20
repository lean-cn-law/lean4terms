import Lean4Terms.Corporations.Alibaba.Taobao.US.Overseas.Effective20250902Hef28ba99.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoOverseas
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.US.Overseas.Effective20250902Hef28ba99

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem loginScope :
    let s0 := observe [.«连续六个月未登录淘宝及约定关联平台», .«无活跃业务»] []
    let s1 := observe [.«实际停用账户»] [.«无活跃业务»]
    paragraph_9767.scope .provider .power .«停用账户» s0 = .yes ∧
    paragraph_9767.scope .provider .effect .«相应服务终止» s0 = .unknown ∧
    paragraph_39405.scope .provider .power .«通知终止协议» s0 = .unknown ∧
    paragraph_9767.scope .provider .power .«停用账户» s1 = .no ∧
    paragraph_9767.scope .provider .effect .«相应服务终止» s1 = .yes ∧
    paragraph_39405.scope .provider .power .«通知终止协议» s1 = .unknown := by
  decide +kernel

theorem reachAndCure :
    let s0 := observe [.«未按要求及时提供资料»] []
    let s1 := observe [.«因资料问题相应处置»] []
    paragraph_11370.scope .provider .power .«要求重新验证» s0 = .yes ∧
    paragraph_11370.scope .provider .power .«中止或终止部分或全部服务» s0 = .yes ∧
    paragraph_11370.scope .provider .disclaimer .«资料问题处置责任» s0 = .unknown ∧
    paragraph_11370.scope .provider .disclaimer .«资料问题处置责任» s1 = .yes := by
  decide +kernel

theorem receipt :
    let s0 := observe [.«依约电子书面通知», .«发送成功»] []
    let s1 := observe [.«平台交易争议», .«司法机关发往指定联系信息», .«多渠道送达»] [.«发送成功», .«寄出后第五自然日»]
    paragraph_35789.scope .provider .effect .«视为平台通知送达» s0 = .yes ∧
    paragraph_36276.scope .user .effect .«视为司法文书送达» s0 = .unknown ∧
    paragraph_35789.scope .provider .effect .«视为平台通知送达» s1 = .no ∧
    paragraph_36276.scope .user .effect .«视为司法文书送达» s1 = .yes ∧
    paragraph_37155.scope .user .effect .«以最先送达为准» s1 = .yes := by
  decide +kernel

theorem eitherAnswer :
    let s0 := observe [.«用户数据异常», .«合理解释»] [.«充分举证»]
    let s1 := observe [.«用户数据异常»] [.«充分举证», .«合理解释»]
    let s2 := observe [.«用户数据异常»] [.«合理解释»]
    paragraph_28178.scope .user .duty .«充分举证或合理解释» s0 = .yes ∧
    paragraph_28178.scope .user .effect .«被认定违约» s0 = .no ∧
    paragraph_28178.scope .user .effect .«被认定违约» s1 = .yes ∧
    paragraph_28178.scope .user .effect .«被认定违约» s2 = .unknown := by
  decide +kernel

theorem stopOrDisagree :
    let s0 := observe [.«变更已生效», .«仍不同意变更»] [.«已依约停止使用»]
    let s1 := observe [.«变更已生效», .«仍不同意变更», .«已依约停止使用»] []
    paragraph_34215.scope .user .effect .«变更对本人不生效» s0 .unlessStopped = .no ∧
    paragraph_34215.scope .user .effect .«视为同意变更» s0 .unlessStopped = .yes ∧
    paragraph_34215.scope .user .effect .«变更对本人不生效» s0 .unlessObjecting = .yes ∧
    paragraph_34215.scope .user .effect .«视为同意变更» s0 .unlessObjecting = .no ∧
    paragraph_34215.scope .user .effect .«变更对本人不生效» s1 .unlessStopped = .yes ∧
    paragraph_34215.scope .user .effect .«视为同意变更» s1 .unlessObjecting = .no := by
  decide +kernel

theorem paymentGround :
    let s0 := observe [.«发生违约», .«欺诈», .«用户行为致第三方损失»] [.«为保护社会公共利益»]
    let s1 := observe [.«应支付所述赔偿», .«支付账户余额不足»] [.«平台已垫付»]
    paragraph_29448.scope .provider .duty .«按风险程度指示停收停付等» s0 = .yes ∧
    paragraph_30851.scope .group .power .«指示支付机构划扣相应款项» s0 = .no ∧
    paragraph_31522.scope .provider .power .«指示支付机构划扣赔偿款» s0 = .unknown ∧
    paragraph_31522.scope .group .power .«抵减其他协议权益» s1 = .yes ∧
    paragraph_30851.scope .user .duty .«返还垫款并赔偿平台全部损失» s1 = .no := by
  decide +kernel

theorem twoKindsOfDispute :
    let s0 := observe [.«与其他用户交易争议»] [.«有相应仲裁协议»]
    let s1 := observe [.«与平台服务有关争议», .«协商不成»] []
    paragraph_17380.scope .group .permission .«依仲裁协议申请仲裁» s0 = .no ∧
    paragraph_17526.scope .group .permission .«向有管辖权法院起诉» s0 = .yes ∧
    paragraph_41381.scope .parties .permission .«向香港国际仲裁中心提请仲裁» s0 = .unknown ∧
    paragraph_41381.scope .parties .permission .«向香港国际仲裁中心提请仲裁» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoOverseas
