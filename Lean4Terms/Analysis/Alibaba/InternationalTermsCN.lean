import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalTermsCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem professional :
    let s0 := observe [.«注册会员», .«来自中国大陆», .«公司目的», .«公司或公司代表»] []
    let s1 := observe [.«注册会员», .«来自中国大陆», .«从指定法域访问并使用»] [.«公司目的»]
    let s2 := observe [.«来自大陆港澳以外»] [.«注册会员»]
    paragraph_3382.scope .parties .effect .«杭州阿里巴巴广告签约» s0 = .yes ∧
    paragraph_9115.scope .user .ban .«个人消费或个人用途使用» s0 = .yes ∧
    paragraph_9115.scope .user .ban .«使用网站服务» s0 = .no ∧
    paragraph_3382.scope .parties .effect .«杭州阿里巴巴广告签约» s1 = .yes ∧
    paragraph_3503.scope .parties .effect .«阿里新加坡电商签约» s1 = .yes ∧
    paragraph_9115.scope .user .ban .«使用网站服务» s1 = .yes ∧
    paragraph_3479.scope .parties .effect .«阿里新加坡电商签约» s2 = .no := by
  decide +kernel

theorem agent :
    let s0 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可»] [.«完成必要安全合规评估»]
    let s1 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«完成必要安全合规评估», .«触发安全校验»] []
    paragraph_4776.scope .external .ban .«访问调用或操作平台产品服务» s0 = .yes ∧
    paragraph_4776.scope .external .ban .«访问调用或操作平台产品服务» s1 = .no ∧
    paragraph_4776.scope .external .duty .«如实响应配合» s1 = .yes ∧
    paragraph_4776.scope .external .ban .«隐匿伪装身份或授权» s1 = .yes := by
  decide +kernel

theorem forum :
    let s0 := observe [.«杭州阿里巴巴广告签约», .«阿里新加坡电商签约»] [.«适用法另定»]
    let s1 := observe [.«阿里新加坡电商签约», .«适用法另定»] []
    paragraph_16778.scope .parties .effect .«中国法与杭州余杭基层法院专属管辖» s0 = .yes ∧
    paragraph_16778.scope .parties .effect .«香港法院专属管辖» s0 = .yes ∧
    paragraph_16778.scope .parties .effect .«香港法院专属管辖» s1 = .no ∧
    paragraph_17154.scope .parties .priority .«英文规则优先» s1 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«向平台法律通知», .«免费公开区域公告»] [.«依指定方式平台收到»]
    paragraph_15892.scope .user .duty .«书面面交快递或挂号寄香港指定法务地址» s0 = .yes ∧
    paragraph_15892.scope .parties .effect .«对平台通知生效» s0 = .no ∧
    paragraph_16242.scope .user .effect .«视为收到通知» s0 = .yes := by
  decide +kernel

theorem reuse :
    let s0 := observe
      [.«受数据保护法保护», .«法律允许», .«直接间接有利平台运营服务推广或用户业务», .«发布展示用户内容», .«平台或关联方依约用用户内容创作衍生»]
      []
    paragraph_5561.scope .provider .permission .«移除部分含水印标记» s0 = .yes ∧
    paragraph_5561.scope .provider .duty .«仅依法使用保存» s0 = .yes ∧
    paragraph_15781.scope .provider .permission .«自由转让许可授予第三方或关联方» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalTermsCN
