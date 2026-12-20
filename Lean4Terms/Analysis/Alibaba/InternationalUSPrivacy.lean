import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalUSPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem exercise :
    let s0 := observe
      [.«美国居民», .«加州居民», .«适用州法且无例外», .«未采取行动», .«代理请求», .«删除具体信息»]
      [.«符合特定情形», .«获得同意»]
    paragraph_7880.scope .user .claim .«收集时或之前获类别目的售享与期限告知» s0 = .yes ∧
    paragraph_11186.scope .user .claim .«删除本人信息» s0 = .no ∧
    paragraph_11186.scope .user .claim .«更正不准确信息» s0 = .yes ∧
    paragraph_13252.scope .user .permission .«经联系节申诉» s0 = .yes ∧
    paragraph_13513.scope .provider .duty .«接受前要求代理证明» s0 = .yes ∧
    paragraph_13513.scope .provider .duty .«依法定确定程度验证身份» s0 = .yes ∧
    paragraph_15481.scope .provider .ban .«为第三方自己直销共享» s0 = .yes := by
  decide +kernel

theorem signals :
    let s0 := observe [.«美国居民», .«检测到GPC等选择信号», .«法律要求»] [.«事前肯定同意»]
    let s1 := observe [.«美国居民», .«已选择退出售享», .«法律另许»] []
    paragraph_8462.scope .provider .ban .«收集敏感信息» s0 = .yes ∧
    paragraph_14569.scope .provider .effort .«依法合理努力尊重GPC等信号» s0 = .yes ∧
    paragraph_11367.scope .provider .ban .«以所定义定向广告或售享方式使用披露提供相应资料» s0 = .unknown ∧
    paragraph_15015.scope .provider .effect .«不响应DNT信号» s0 = .yes ∧
    paragraph_11367.scope .provider .ban .«以所定义定向广告或售享方式使用披露提供相应资料» s1 = .yes ∧
    paragraph_11367.scope .parties .effect .«不追溯先前售享及不停止全部兴趣广告» s1 = .yes ∧
    paragraph_12642.scope .provider .ban .«差别价格或服务品质» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalUSPrivacy
