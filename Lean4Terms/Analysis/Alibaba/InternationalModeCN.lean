import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalModeCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem role :
    let s0 := observe [.«企业或专业身份», .«企业或企业代表», .«商业用途», .«平台提供译文»] []
    let s1 := observe [.«个人订阅»] [.«企业或专业身份», .«商业用途»]
    paragraph_660.scope .user .ban .«接受条款» s0 .literalRole = .yes ∧
    paragraph_660.scope .user .ban .«接受条款» s0 .omittedNot = .no ∧
    paragraph_813.scope .parties .priority .«使用访问以英文为准» s0 = .yes ∧
    paragraph_6875.scope .user .ban .«使用网站服务» s0 = .no ∧
    paragraph_660.scope .user .ban .«访问使用网站服务» s1 .literalRole = .no ∧
    paragraph_660.scope .user .ban .«访问使用网站服务» s1 .omittedNot = .yes ∧
    paragraph_6875.scope .user .ban .«个人消费或个人用途使用» s1 = .yes ∧
    paragraph_6875.scope .user .ban .«使用网站服务» s1 = .yes ∧
    paragraph_14469.scope .user .duty .«先创账户按指引完成订阅» s1 = .yes := by
  decide +kernel

theorem directLicense :
    let s0 := observe [.«传输披露非个人信息», .«法律允许», .«执行用户指示»] [.«发布展示用户内容»]
    let s1 := observe [.«发布展示用户内容», .«法律允许»] []
    paragraph_3563.scope .parties .effect .«上传提交不转移权利» s0 = .yes ∧
    paragraph_3563.scope .provider .permission .«使用非个人信息» s0 = .yes ∧
    paragraph_2954.scope .provider .permission .«移除部分含水印标记» s0 = .no ∧
    paragraph_2954.scope .provider .permission .«移除部分含水印标记» s1 = .yes := by
  decide +kernel

theorem withdraw :
    let s0 := observe [.«停用第三方服务», .«发现第三方输出侵权», .«接获上述举报»] []
    paragraph_3912.scope .provider .duty .«停止向该第三方传输信息» s0 = .yes ∧
    paragraph_4176.scope .user .permission .«通过入口反馈» s0 = .yes ∧
    paragraph_4176.scope .provider .duty .«及时受理处理并反馈» s0 = .yes := by
  decide +kernel

theorem reseller :
    let s0 := observe [.«经销商订阅», .«拟取消订阅», .«经销商渠道取消», .«用国际站凭据登录Accio», .«订阅已修改»] []
    paragraph_14990.scope .parties .priority .«经销商支付账单退款规则取代本条款» s0 = .yes ∧
    paragraph_15177.scope .user .ban .«经站外修改含取消» s0 .siteOnly = .yes ∧
    paragraph_15177.scope .user .ban .«经站外修改含取消» s0 .resellerRoute = .no ∧
    paragraph_15177.scope .parties .effect .«修改自动同时适用于AI模式与Accio» s0 = .yes ∧
    paragraph_16074.scope .user .duty .«依经销商条款经经销商取消» s0 = .yes := by
  decide +kernel

theorem prorated :
    let s0 := observe [.«同订阅期升档», .«按比例计价»] [.«月转年»]
    paragraph_16642.scope .parties .effect .«计费周期不变» s0 = .yes ∧
    paragraph_16655.scope .provider .effect .«依本期剩余天数收高档比例价抵低档比例价» s0 = .yes ∧
    paragraph_16755.scope .parties .effect .«升级日起重算计费周期» s0 = .no ∧
    paragraph_17114.scope .provider .effect .«四舍五入至两位小数» s0 = .yes := by
  decide +kernel

theorem arbitrators :
    let s0 := observe [.«依本条仲裁»] [.«争议额超过一百万美元»]
    let s1 := observe [.«依本条仲裁», .«争议额超过一百万美元»] []
    paragraph_13391.scope .parties .effect .«独任仲裁» s0 = .yes ∧
    paragraph_13391.scope .parties .effect .«三名仲裁员» s0 = .no ∧
    paragraph_13391.scope .parties .effect .«独任仲裁» s1 = .no ∧
    paragraph_13391.scope .parties .effect .«三名仲裁员» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalModeCN
