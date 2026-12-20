import Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkCarbon
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem zero :
    let s0 := observe [.«提交关闭申请»] [.«仍有未用积分», .«已确认无未用积分», .«已关闭碳账户服务»]
    let s1 := observe [.«提交关闭申请», .«仍有未用积分», .«已关闭碳账户服务»] [.«已确认无未用积分»]
    paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s0 .positiveBalance = .no ∧
    paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s0 .unconfirmedBalance = .yes ∧
    paragraph_1844.scope .provider .duty .«停收停用相关信息» s0 = .no ∧
    paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s1 .positiveBalance = .yes ∧
    paragraph_1844.scope .provider .effect .«清零减碳量和碳积分» s1 .unconfirmedBalance = .yes ∧
    paragraph_1844.scope .user .effect .«碳账户同步注销» s1 = .yes := by
  decide +kernel

theorem transfer :
    let s0 := observe
      [.«绑定第三方账户», .«已统计汇总», .«在法律允许范围», .«协议终止»]
      [.«提供发布或使用中形成的非个人信息», .«另行声明», .«法律明确规定»]
    paragraph_2230.scope .provider .duty .«依合意与隐私政策收集第三方日志并统计汇总» s0 = .yes ∧
    paragraph_2230.scope .provider .duty .«减碳量一比一转为积分» s0 = .yes ∧
    paragraph_4538.scope .provider .permission .«再许可第三方» s0 = .no ∧
    paragraph_6855.scope .provider .noDuty .«向用户或指定第三人披露账号信息» s0 = .yes ∧
    paragraph_6954.scope .provider .power .«按法定期限方式继续保存其他内容信息» s0 = .yes := by
  decide +kernel

theorem channels :
    let s0 := observe
      [.«司法机关发至指定联系方式», .«司法多方式送达», .«变更生效前停用», .«明示拒绝变更»]
      [.«发送成功», .«按所给地址交邮后第五自然日»]
    paragraph_5795.scope .provider .effect .«电子书面通知视为送达» s0 = .no ∧
    paragraph_5795.scope .provider .effect .«纸质书面通知视为送达» s0 = .no ∧
    paragraph_5925.scope .user .effect .«法律文书视为送达» s0 = .yes ∧
    paragraph_6122.scope .user .effect .«最先送达为准» s0 = .yes ∧
    paragraph_6519.scope .user .power .«终止协议» s0 = .yes ∧
    paragraph_6476.scope .user .power .«终止协议» s0 = .unknown := by
  decide +kernel

theorem breach :
    let s0 := observe [.«构成违约», .«影响平台及用户的站外行为», .«根本违约», .«用户行为引起第三方主张»] [.«已承担给付等义务», .«站内行为»]
    paragraph_5193.scope .provider .power .«中止部分或全部服务» s0 = .yes ∧
    paragraph_5193.scope .provider .power .«查封账户» s0 = .yes ∧
    paragraph_5477.scope .provider .claim .«追偿全部损失» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkCarbon
