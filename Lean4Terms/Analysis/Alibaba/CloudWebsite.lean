import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudWebsite
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem counterEvidence :
    let s0 := observe [.«遭他人投诉», .«投诉人提供相关证据»] []
    let s1 := observe [.«遭他人投诉», .«投诉人提供相关证据», .«按要求提供相反证据», .«有权机关要求冻结»] []
    let s2 := observe [.«遭他人投诉», .«投诉人提供相关证据»] [.«按要求提供相反证据»]
    paragraph_2993.scope .provider .possibility .«冻结全部或部分权限或功能» s0 = .unknown ∧
    paragraph_2993.scope .provider .possibility .«冻结全部或部分权限或功能» s1 = .no ∧
    paragraph_3077.scope .provider .possibility .«冻结全部或部分权限或功能» s1 = .yes ∧
    paragraph_2993.scope .provider .possibility .«冻结全部或部分权限或功能» s2 = .yes := by
  decide +kernel

theorem duration :
    let s0 := observe [.«含冻结期连续十二个月未登录网站»] [.«存在未到期云服务», .«平台选择闲置注销»]
    let s1 := observe [.«含冻结期连续十二个月未登录网站», .«存在未到期云服务», .«审核未过»] [.«情形已合理纠正», .«已按闲置条款注销»]
    paragraph_3331.scope .provider .effect .«账号将注销» s0 .headingConsequence = .yes ∧
    paragraph_3331.scope .provider .effect .«账号将注销» s0 .idleDecision = .no ∧
    paragraph_3331.scope .provider .power .«闲置注销» s0 = .yes ∧
    paragraph_3331.scope .provider .noDuty .«闲置注销» s0 = .yes ∧
    paragraph_3331.scope .provider .power .«闲置注销» s1 = .no ∧
    paragraph_3970.scope .provider .power .«闲置注销» s1 = .no ∧
    paragraph_3970.scope .provider .power .«长期冻结且限制部分或全部功能» s1 = .yes := by
  decide +kernel

theorem afterExit :
    let s0 := observe [.«账号已注销», .«法律法规另有要求», .«申诉解冻或解除注销», .«网站条款终止»] []
    paragraph_3612.scope .provider .ban .«继续收存使用信息数据» s0 = .no ∧
    paragraph_3678.scope .provider .duty .«依法保障日常业务系统中数据不可检索访问» s0 = .yes ∧
    paragraph_3808.scope .user .permission .«按程序申诉» s0 = .yes ∧
    paragraph_3849.scope .provider .power .«决定是否同意申诉» s0 = .yes ∧
    paragraph_8258.scope .parties .effect .«网站条款终止» s0 = .yes ∧
    paragraph_8688.scope .parties .effect .«保密知识产权准据管辖及性质应存续条款继续有效» s0 = .yes := by
  decide +kernel

theorem scope :
    let s0 := observe [.«阿里云国际站», .«阿里云客户端», .«通知发送成功», .«使用阿里云服务»] []
    paragraph_328.scope .parties .effect .«适用浏览注册等网站服务» s0 = .no ∧
    paragraph_7924.scope .provider .effect .«通知视为送达» s0 = .yes ∧
    paragraph_4517.scope .user .ban .«侵权损害社会秩序治安公德的内容» s0 .common .store = .yes ∧
    paragraph_4517.scope .user .ban .«侵权损害社会秩序治安公德的内容» s0 .common .download = .unknown := by
  decide +kernel

theorem exceptions :
    let s0 := observe [.«约定允许提供», .«第三方开源软件», .«使用展示代码», .«司法裁定»] []
    paragraph_6012.scope .provider .ban .«向第三方披露用户信息» s0 = .no ∧
    paragraph_6012.scope .provider .duty .«对注册使用中提交或知悉的信息采取保密措施» s0 = .yes ∧
    paragraph_7107.scope .user .duty .«遵守第三方开源要求» s0 = .yes ∧
    paragraph_2092.scope .user .ban .«转让转借租售赠与或让他人继承云账号» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudWebsite
