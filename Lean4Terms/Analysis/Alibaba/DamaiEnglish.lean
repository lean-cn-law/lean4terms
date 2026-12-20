import Lean4Terms.Corporations.Alibaba.Damai.US.Website.Effective20201118H43cfa8e0.Agreement

namespace Lean4Terms.Analysis.Alibaba.DamaiEnglish
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.US.Website.Effective20201118H43cfa8e0

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem preconditions :
    let s0 := observe [.«依页面完成注册信息», .«同意协议», .«已发变更通知»] []
    let s1 := observe [.«收到行政或司法机关通知»] [.«收到解除通知»]
    let s2 := observe [.«收到行政或司法机关通知», .«收到解除通知»] []
    paragraph_1319.scope .user .effect .«成为网站会员» s0 = .yes ∧
    paragraph_2633.scope .parties .effect .«通知后七日生效» s0 = .yes ∧
    paragraph_6418.scope .provider .power .«立即中断冻结账户及余额» s1 = .yes ∧
    paragraph_6418.scope .provider .power .«立即中断冻结账户及余额» s2 = .no := by
  decide +kernel

theorem gift :
    let s0 := observe [.«相关财产权益»] []
    let s1 := observe [.«有司法裁定»] [.«相关财产权益», .«平台同意»]
    paragraph_8404.scope .user .ban .«转让赠与继承大麦账户» s0 = .no ∧
    paragraph_8404.scope .user .ban .«转让赠与继承大麦账户» s1 = .yes := by
  decide +kernel

theorem poster :
    let s0 := observe [.«上传内容», .«大麦推广等用途»] [.«发布内容»]
    paragraph_13245.scope .provider .permission .«授权合作媒体运营商播放传播» s0 = .yes ∧
    paragraph_13865.scope .group .permission .«审查删除修改» s0 = .no ∧
    paragraph_13984.scope .provider .claim .«优先合作» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DamaiEnglish
