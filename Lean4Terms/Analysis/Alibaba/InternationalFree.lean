import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalFree
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem individual :
    let s0 := observe [.«自然人会员», .«最终用户», .«访问或使用»] [.«商业用途»]
    let s1 := observe [.«自然人会员», .«最终用户», .«商业用途»] []
    paragraph_7517.scope .user .duty .«承认达到订约法龄» s0 = .yes ∧
    paragraph_7517.scope .user .ban .«访问使用网站服务» s0 = .yes ∧
    paragraph_7517.scope .user .liability .«非商业访问使用全部风险责任» s0 = .yes ∧
    paragraph_7517.scope .user .ban .«访问使用网站服务» s1 = .no := by
  decide +kernel

theorem merits :
    let s0 := observe [.«来自大陆以外», .«阿里新加坡电商签约», .«第九条定义争议», .«送达书面争议通知后三十天未解»] [.«适用法另定»]
    let s1 := observe [.«阿里香港公司签约»] [.«第九条定义争议», .«适用法另定»]
    let s2 := observe [.«阿里香港公司签约», .«第九条定义争议», .«适用法另定»] []
    paragraph_9294.scope .parties .effect .«阿里新加坡电商签约» s0 = .yes ∧
    paragraph_50912.scope .parties .effect .«仲裁为唯一救济» s0 = .yes ∧
    paragraph_51276.scope .parties .duty .«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁» s0 = .yes ∧
    paragraph_56027.scope .parties .effect .«香港法院专属管辖» s0 .courtAll = .yes ∧
    paragraph_56027.scope .parties .effect .«香港法院专属管辖» s0 .courtResidual = .no ∧
    paragraph_50912.scope .parties .effect .«仲裁为唯一救济» s1 = .no ∧
    paragraph_56027.scope .parties .effect .«香港法院专属管辖» s1 .courtResidual = .yes ∧
    paragraph_50912.scope .parties .effect .«仲裁为唯一救济» s2 = .yes ∧
    paragraph_56027.scope .parties .effect .«香港法院专属管辖» s2 .courtAll = .no := by
  decide +kernel

theorem activation :
    let s0 := observe [.«完成注册», .«点击同意», .«已公告修订»] [.«已激活账户»]
    paragraph_9727.scope .user .effect .«同意会员使用上架隐私各条款» s0 = .yes ∧
    paragraph_9727.scope .parties .effect .«免费会员协议尚不生效» s0 = .yes ∧
    paragraph_10599.scope .parties .effect .«公布即生效» s0 = .yes ∧
    paragraph_10599.scope .provider .noDuty .«公告外主动通知» s0 = .yes := by
  decide +kernel

theorem promotion :
    let s0 := observe [.«来自中国大陆», .«推广服务», .«阿里香港公司签约», .«第九条定义争议»] []
    paragraph_8943.scope .parties .effect .«阿里香港公司签约» s0 = .yes ∧
    paragraph_8943.scope .parties .effect .«杭州阿里巴巴广告签约» s0 = .no ∧
    paragraph_49709.scope .parties .effect .«通知款平台指称涵盖香港新加坡电商与杭州三公司» s0 = .yes ∧
    paragraph_50229.scope .parties .duty .«仲裁解决争议» s0 = .yes := by
  decide +kernel

theorem claim :
    let s0 := observe [.«访问使用索赔», .«使用索赔», .«法律允许», .«仲裁条款分割», .«英文与其他语言版冲突»] []
    paragraph_47756.scope .provider .effect .«每会员每自然年总责上限港币一百» s0 = .yes ∧
    paragraph_47756.scope .user .duty .«证明实际损害» s0 = .yes ∧
    paragraph_53765.scope .parties .effect .«九条四和十条八仍完全有效» s0 = .yes ∧
    paragraph_56724.scope .parties .priority .«英文本优先» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalFree
