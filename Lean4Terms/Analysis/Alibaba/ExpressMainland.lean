import Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressMainland
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem activation :
    let s0 := observe [.«完成注册», .«使用服务»] [.«已激活账户»]
    paragraph_1352.scope .user .effect .«表示接受下列条件» s0 = .yes ∧
    paragraph_1352.scope .user .effect .«同意会员使用上架隐私各条款» s0 = .yes ∧
    paragraph_1352.scope .parties .effect .«免费会员协议尚不生效» s0 = .yes := by
  decide +kernel

theorem mainland :
    let s0 := observe [.«来自中国大陆», .«杭州阿里巴巴广告签约»] [.«俄等指定地区用户», .«推广服务»]
    let s1 := observe [.«来自中国大陆», .«推广服务», .«阿里新加坡电商签约»] [.«俄等指定地区用户»]
    paragraph_563.scope .parties .effect .«杭州阿里巴巴广告签约» s0 = .yes ∧
    paragraph_14157.scope .parties .effect .«中国法及杭州互联网法院专属管辖» s0 .sameNumber = .unknown ∧
    paragraph_14157.scope .parties .effect .«中国法及杭州互联网法院专属管辖» s0 .crossReference = .yes ∧
    paragraph_563.scope .parties .effect .«杭州阿里巴巴广告签约» s1 = .no ∧
    paragraph_563.scope .parties .effect .«阿里新加坡电商签约» s1 = .yes ∧
    paragraph_14239.scope .parties .effect .«香港法排除冲突规则» s1 = .yes := by
  decide +kernel

theorem login :
    let s0 := observe [.«完成注册», .«注册时大陆IP»] [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»]
    let s1 := observe [.«完成注册», .«注册时大陆IP», .«邮箱已注册其他阿里站»] []
    paragraph_3230.scope .provider .effect .«加发支付宝用户名» s0 = .yes ∧
    paragraph_3230.scope .provider .effect .«加发支付宝用户名» s1 = .no ∧
    paragraph_3230.scope .provider .effect .«不加发支付宝用户名» s1 = .yes := by
  decide +kernel

theorem productRecall :
    let s0 := observe [.«召回», .«厂商或机关召回», .«临时或永久禁令»] []
    paragraph_5045.scope .user .ban .«上架销售所涉产品» s0 = .yes ∧
    paragraph_8320.scope .user .duty .«立即移除全部上架» s0 = .yes ∧
    paragraph_8320.scope .user .duty .«协助退回并随后销毁召回商品等» s0 = .yes := by
  decide +kernel

theorem complaint :
    let s0 := observe [.«使用讨论区», .«投诉平台服务», .«英文与其他语言版冲突»] []
    paragraph_10925.scope .user .duty .«投向站内客服邮箱» s0 = .yes ∧
    paragraph_14895.scope .parties .priority .«英文本优先» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ExpressMainland
