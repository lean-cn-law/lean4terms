import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingEntrustment
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem requests :
    let s0 := observe [.«组织控制数据所涉个人信息权利请求», .«组织终止使用钉钉»] [.«注销钉钉企业组织架构»]
    let s1 := observe [.«收到最终用户权利请求», .«组织终止使用钉钉», .«注销钉钉企业组织架构»] []
    paragraph_5306.scope .provider .duty .«完整记录并书面转告组织权利请求及必要信息» s0 (toward := some .organization) = .yes ∧
    paragraph_7064.scope .organization .duty .«即时响应成员个人信息权利请求» s0 (toward := some .user) = .unknown ∧
    paragraph_5921.scope .provider .duty .«删除或匿名化组织控制数据及相关个人信息含备份» s0 (toward := some .organization) = .no ∧
    paragraph_7064.scope .organization .duty .«即时响应成员个人信息权利请求» s1 (toward := some .user) = .yes ∧
    paragraph_5921.scope .provider .duty .«删除或匿名化组织控制数据及相关个人信息含备份» s1 (toward := some .organization) = .yes := by
  decide +kernel

theorem event :
    let s0 := observe [.«发现或发生约定安全事件», .«书面约定»] [.«组织书面要求», .«符合适用保护法律»]
    paragraph_6324.scope .provider .duty .«启动预案补救并及时详报风险原因危害与措施» s0 .detectedAlone (toward := some .organization) = .yes ∧
    paragraph_6324.scope .provider .duty .«启动预案补救并及时详报风险原因危害与措施» s0 .writtenTrigger (toward := some .organization) = .no ∧
    paragraph_4828.scope .provider .ban .«向第三方提供或公开受托数据» s0 .agreementOrNecessaryCompliant (toward := some .organization) = .no ∧
    paragraph_4828.scope .provider .ban .«向第三方提供或公开受托数据» s0 .complianceAlways (toward := some .organization) = .yes ∧
    paragraph_4828.scope .provider .ban .«导致数据提供方违反保护法律义务的处理» s0 (toward := some .organization) = .yes := by
  decide +kernel

theorem audit :
    let s0 := observe [.«为依法监督审计钉钉及成员处理行为», .«受托违约或安全事件致约定损害», .«依法及最终判决认定赔偿»] []
    paragraph_4672.scope .organization .permission .«通过既有接口报表和产品功能访问控制导出审计组织控制数据» s0 = .yes ∧
    paragraph_4672.scope .user .permission .«通过既有接口报表和产品功能访问控制导出审计组织控制数据» s0 = .unknown ∧
    paragraph_8206.scope .provider .duty .«赔偿所担责任全部实际损失及合理费用» s0 (toward := some .organization) = .yes ∧
    paragraph_8206.scope .provider .duty .«赔偿所担责任全部实际损失及合理费用» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingEntrustment
