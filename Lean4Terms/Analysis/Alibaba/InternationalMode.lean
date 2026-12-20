import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalMode
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem role :
    let s0 := observe [.«企业或专业身份», .«企业或企业代表», .«商业用途», .«遵守授权协议»] []
    let s1 := observe [.«个人订阅»] [.«企业或专业身份»]
    paragraph_2202.scope .user .ban .«接受条款» s0 = .no ∧
    paragraph_24206.scope .user .ban .«使用网站服务» s0 = .no ∧
    paragraph_721.scope .user .permission .«用国际站凭据注册并关联Accio» s0 = .yes ∧
    paragraph_2202.scope .user .ban .«接受条款» s1 = .yes ∧
    paragraph_50790.scope .user .duty .«先创账户按指引完成订阅» s1 = .yes := by
  decide +kernel

theorem purpose :
    let s0 := observe [.«发布展示用户内容», .«法律允许»] [.«直接间接有利平台运营服务或用户业务»]
    let s1 := observe [.«发布展示用户内容», .«法律允许», .«直接间接有利平台运营服务或用户业务», .«受数据保护法保护»] []
    paragraph_10147.scope .provider .permission .«移除部分含水印标记» s0 = .no ∧
    paragraph_10147.scope .provider .permission .«移除部分含水印标记» s1 = .yes ∧
    paragraph_10147.scope .provider .duty .«仅依法使用保存» s1 = .yes := by
  decide +kernel

theorem reseller :
    let s0 := observe [.«经销商订阅», .«拟取消订阅», .«经销商渠道取消», .«用国际站凭据注册Accio», .«订阅已修改»] []
    let s1 := observe [.«网站订阅»] [.«符合附件二定价政策»]
    paragraph_52775.scope .parties .priority .«经销商支付账单退款规则取代本条款» s0 = .yes ∧
    paragraph_53377.scope .user .ban .«经站外修改含取消» s0 .siteOnly = .yes ∧
    paragraph_53377.scope .user .ban .«经站外修改含取消» s0 .resellerRoute = .no ∧
    paragraph_53377.scope .parties .effect .«修改自动同时适用于AI模式与Accio» s0 = .yes ∧
    paragraph_56687.scope .user .duty .«依经销商条款经经销商取消» s0 = .yes ∧
    paragraph_56687.scope .user .permission .«通过提供方式无理由取消» s1 = .no := by
  decide +kernel

theorem renewal :
    let s0 := observe [.«欲免续期扣费», .«取消付费订阅», .«到期前取消»] []
    paragraph_56080.scope .user .duty .«末日起点前至少二十四小时取消» s0 .lastDayStart = .yes ∧
    paragraph_56080.scope .user .duty .«到期前至少二十四小时取消» s0 .termExpiry = .yes ∧
    paragraph_56080.scope .parties .effect .«不退费且已付期内保持访问» s0 = .yes ∧
    paragraph_58250.scope .parties .effect .«剩余不退款» s0 = .yes := by
  decide +kernel

theorem prorated :
    let s0 := observe [.«月转年», .«按比例计价»] [.«同订阅期升档»]
    paragraph_58965.scope .parties .effect .«计费周期不变» s0 = .no ∧
    paragraph_59354.scope .parties .effect .«升级日起重算计费周期» s0 = .yes ∧
    paragraph_59410.scope .provider .effect .«收年度全价抵本期剩余天数月度比例价» s0 = .yes ∧
    paragraph_60700.scope .provider .effect .«向上取整至两位小数» s0 = .yes := by
  decide +kernel

theorem legacy :
    let s0 := observe [.«已取消旧版», .«试用中退免费»] []
    paragraph_59653.scope .user .ban .«重订原旧版» s0 = .yes ∧
    paragraph_59653.scope .user .permission .«随时订其他可用套餐» s0 = .yes ∧
    paragraph_60143.scope .parties .effect .«订阅立即终止未用权限没收» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalMode
