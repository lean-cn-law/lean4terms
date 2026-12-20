import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalRules
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem soleSupplier :
    let s0 := observe
      [.«注册会员», .«来自大陆以外», .«选定全球供应商服务», .«第十二条定义争议», .«向平台法律通知», .«法律允许»]
      [.«选定电商公司», .«阿里新加坡电商签约», .«杭州阿里巴巴广告签约»]
    let s1 := observe [.«注册会员», .«来自大陆以外», .«选定全球供应商服务», .«选定电商公司», .«阿里新加坡电商签约», .«第十二条定义争议»] []
    let s2 := observe [.«注册会员», .«来自大陆以外»] []
    paragraph_12460.scope .parties .effect .«新加坡电商或全球供应商服务或两者签约» s0 = .yes ∧
    paragraph_12460.scope .parties .effect .«阿里新加坡电商签约» s0 = .no ∧
    paragraph_12460.scope .parties .effect .«全球供应商服务签约» s0 = .yes ∧
    paragraph_59724.scope .user .duty .«书面面交快递或挂号信寄新加坡指定地址» s0 = .no ∧
    paragraph_66817.scope .parties .duty .«仲裁解决争议» s0 = .no ∧
    paragraph_72078.scope .parties .effect .«香港法排除冲突规则» s0 = .no ∧
    paragraph_72741.scope .parties .duty .«个别解决» s0 = .yes ∧
    paragraph_12460.scope .parties .effect .«阿里新加坡电商签约» s1 = .yes ∧
    paragraph_12460.scope .parties .effect .«全球供应商服务签约» s1 = .yes ∧
    paragraph_66817.scope .parties .duty .«仲裁解决争议» s1 = .yes ∧
    paragraph_12460.scope .parties .effect .«阿里新加坡电商签约» s2 = .unknown ∧
    paragraph_12460.scope .parties .effect .«全球供应商服务签约» s2 = .unknown := by
  decide +kernel

theorem machine :
    let s0 := observe [.«第三方智能体或自动化程序», .«事先明确书面许可», .«触发安全校验»] [.«完成必要安全合规评估»]
    let s1 := observe [.«第三方智能体或自动化程序»] [.«完成必要安全合规评估», .«事先明确书面许可»]
    let s2 := observe [.«第三方智能体或自动化程序», .«完成必要安全合规评估», .«事先明确书面许可»] []
    paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s0 .bothChecks = .yes ∧
    paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s0 .eachMissingOnly = .no ∧
    paragraph_16437.scope .external .duty .«如实响应配合» s0 = .yes ∧
    paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s1 .eachMissingOnly = .yes ∧
    paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s1 .bothChecks = .yes ∧
    paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s2 .eachMissingOnly = .no ∧
    paragraph_16437.scope .external .ban .«访问调用或操作平台产品服务» s2 .bothChecks = .no ∧
    paragraph_16437.scope .external .ban .«隐匿伪装身份或授权» s2 = .yes := by
  decide +kernel

theorem professional :
    let s0 := observe [.«注册会员», .«最终用户», .«拟完成购买»] []
    paragraph_34222.scope .user .ban .«使用网站服务» s0 = .yes ∧
    paragraph_37967.scope .user .duty .«确认非工业职业个人自用最终用户» s0 = .yes ∧
    paragraph_38146.scope .provider .noDuty .«独立认定监控核实身份用途» s0 = .yes := by
  decide +kernel

theorem received :
    let s0 := observe [.«译文不一致», .«使用或信赖自动翻译», .«已在账户关闭自动收信翻译»] []
    paragraph_19640.scope .provider .effect .«默认启用自动翻译收信» s0 = .no ∧
    paragraph_20121.scope .parties .priority .«原语言内容优先» s0 = .yes ∧
    paragraph_20345.scope .user .liability .«误解交易争议损失风险» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalRules
