import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalFreeCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem signature :
    let s0 := observe [.«来自中国大陆», .«推广服务», .«完成注册», .«点击同意»] [.«俄等速卖通指定用户», .«已激活账户»]
    let s1 := observe [.«来自中国大陆», .«推广服务», .«俄等速卖通指定用户»] []
    paragraph_2989.scope .parties .effect .«阿里香港公司签约» s0 = .yes ∧
    paragraph_2989.scope .parties .effect .«杭州阿里巴巴广告签约» s0 = .no ∧
    paragraph_3575.scope .user .effect .«同意会员使用上架隐私各条款» s0 = .yes ∧
    paragraph_3575.scope .parties .effect .«免费会员协议尚不生效» s0 = .yes ∧
    paragraph_2989.scope .parties .effect .«阿里香港公司签约» s1 = .no ∧
    paragraph_3342.scope .parties .effect .«速卖通俄罗斯控股签约» s1 = .yes := by
  decide +kernel

theorem change :
    let s0 := observe [.«已公告修订», .«继续使用», .«达到公示指定日期»] [.«公示已满七天»]
    let s1 := observe [.«达到公示指定日期», .«公示已满七天»] []
    paragraph_3810.scope .user .effect .«视为接受修订» s0 = .yes ∧
    paragraph_3810.scope .parties .effect .«修订生效» s0 = .no ∧
    paragraph_3810.scope .parties .effect .«修订生效» s1 = .yes := by
  decide +kernel

theorem account :
    let s0 := observe [.«完成注册», .«注册时大陆IP», .«邮箱已注册其他阿里站»] [.«早于2013年3月18日注册»]
    let s1 := observe [.«完成注册», .«注册时大陆IP»] [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»]
    paragraph_5299.scope .provider .effect .«加发支付宝用户名» s0 = .no ∧
    paragraph_5299.scope .provider .effect .«不加发支付宝用户名» s0 = .yes ∧
    paragraph_5299.scope .provider .effect .«加发支付宝用户名» s1 = .yes := by
  decide +kernel

theorem report :
    let s0 := observe [.«投诉平台服务», .«使用讨论区», .«依法应担责»] []
    let s1 := observe [.«使用索赔», .«访问使用索赔»] []
    paragraph_10908.scope .user .ban .«传含或提及平台服务投诉内容» s0 .common .post = .yes ∧
    paragraph_10908.scope .user .duty .«投向站内客服邮箱» s0 = .yes ∧
    paragraph_10105.scope .provider .disclaimer .«内容错漏及讨论区使用损失» s0 = .no ∧
    paragraph_12708.scope .provider .effect .«每会员每自然年总责上限港币一百» s1 = .yes ∧
    paragraph_12708.scope .user .duty .«证明实际损害» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalFreeCN
