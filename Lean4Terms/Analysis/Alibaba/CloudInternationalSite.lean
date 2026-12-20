import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudInternationalSite
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.WebsiteTerms.Updated20260904H9d9f7639

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem timing :
    let s0 := observe [.«重大修订», .«适用新功能», .«与附加协议冲突»] [.«限所辖服务部分»]
    paragraph_1891.scope .provider .effect .«发布十五天后生效» s0 = .no ∧
    paragraph_1891.scope .provider .effect .«即时或指定日生效» s0 = .yes ∧
    paragraph_2723.scope .parties .priority .«附加协议优先» s0 = .no := by
  decide +kernel

theorem associated :
    let s0 := observe [.«实现统一登录», .«账号安全», .«在一处更改账号»] [.«已作合理通知»]
    let s1 := observe [.«启用了账号同步», .«在一处更改账号», .«已作合理通知»] []
    paragraph_14397.scope .provider .permission .«与关联方在关联平台间共享处理账号标识信息» s0 = .yes ∧
    paragraph_14759.scope .provider .effect .«变更同时影响其他全部关联平台» s0 = .unknown ∧
    paragraph_15406.scope .provider .power .«决定是否纳入任一现有或未来平台» s0 = .yes ∧
    paragraph_15585.scope .provider .power .«全部或部分停用统一账号系统» s0 = .no ∧
    paragraph_14759.scope .provider .effect .«变更同时影响其他全部关联平台» s1 = .yes ∧
    paragraph_15585.scope .provider .power .«全部或部分停用统一账号系统» s1 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«自行认定违反附加协议»] [.«已通知用户»]
    let s1 := observe [.«自行认定违反附加协议», .«已通知用户»] []
    paragraph_16371.scope .provider .power .«即时暂停终止或限制账号» s0 = .no ∧
    paragraph_16371.scope .provider .power .«即时暂停终止或限制账号» s1 = .yes := by
  decide +kernel

theorem disclosure :
    let s0 := observe [.«默示同意», .«与平台使用有关», .«个人数据»] []
    let s1 := observe [.«默示同意», .«与平台使用有关»] [.«个人数据»]
    paragraph_10588.scope .provider .permission .«对外披露非个人数据» s0 = .no ∧
    paragraph_10588.scope .provider .permission .«对外披露非个人数据» s1 = .yes := by
  decide +kernel

theorem assignment :
    let s0 := observe [.«平台事先书面同意»] []
    paragraph_5227.scope .user .ban .«向任何主体转让全部或部分条款» s0 = .yes ∧
    paragraph_24963.scope .user .ban .«向第三方委托转让再许可分包权义» s0 = .no ∧
    paragraph_13830.scope .user .ban .«出售转让或再许可账号» s0 = .no := by
  decide +kernel

theorem copyright :
    let s0 := observe [.«已先发侵权通知», .«已给充分移除机会», .«随后拒绝移除», .«收到合格侵权通知»] []
    let s1 := observe [.«符合版权法其他适用法及条款»] [.«英文通知»]
    paragraph_21370.scope .user .ban .«对平台就侵权材料采取法律行动或救济» s0 = .no ∧
    paragraph_21370.scope .provider .duty .«妥善考虑侵权通知» s0 = .yes ∧
    paragraph_21370.scope .user .permission .«对平台就侵权材料采取法律行动或救济» s0 = .unknown ∧
    paragraph_21169.scope .provider .effect .«拒绝不合通知» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudInternationalSite
