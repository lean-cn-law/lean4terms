import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Terms.Effective20260317H35fa2155.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Terms.Effective20260317H35fa2155

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem endUse :
    let s0 := observe [.«注册会员», .«拟完成购买», .«最终用户», .«违反转售资格取得商品»] [.«以批发商身份使用», .«以转售商身份使用»]
    let s1 := observe [.«注册会员», .«以转售商身份使用»] [.«以批发商身份使用»]
    paragraph_3275.scope .user .ban .«访问使用网站服务» s0 .wholesaleAndResale = .yes ∧
    paragraph_3275.scope .user .ban .«访问使用网站服务» s0 .wholesaleOrResale = .yes ∧
    paragraph_25496.scope .user .ban .«使用网站服务» s0 = .yes ∧
    paragraph_24278.scope .user .effect .«构成重大违约» s0 = .yes ∧
    paragraph_29241.scope .user .duty .«确认非工业职业个人自用最终用户» s0 = .yes ∧
    paragraph_29420.scope .provider .noDuty .«独立认定监控核实身份用途» s0 = .yes ∧
    paragraph_3275.scope .user .ban .«访问使用网站服务» s1 .wholesaleAndResale = .yes ∧
    paragraph_3275.scope .user .ban .«访问使用网站服务» s1 .wholesaleOrResale = .no ∧
    paragraph_16817.scope .user .duty .«保证只为向第三方转售的批发业务访问使用» s1 = .yes := by
  decide +kernel

theorem translation :
    let s0 := observe [.«译文歧义», .«使用或信赖自动翻译»] [.«已在账户关闭自动收信翻译»]
    let s1 := observe [.«已在账户关闭自动收信翻译»] []
    paragraph_10914.scope .provider .effect .«默认启用自动翻译收信» s0 = .yes ∧
    paragraph_11395.scope .parties .priority .«原语言内容优先» s0 = .yes ∧
    paragraph_11619.scope .user .liability .«误解交易争议损失风险» s0 = .yes ∧
    paragraph_10914.scope .provider .effect .«默认启用自动翻译收信» s1 = .no := by
  decide +kernel

theorem service :
    let s0 := observe
      [.«注册会员», .«来自大陆以外», .«阿里新加坡电商签约», .«向平台法律通知», .«第十二条定义争议», .«免费公开区域公告»]
      [.«依指定方式平台收到»]
    let s1 := observe [.«阿里新加坡电商签约», .«第十二条定义争议», .«依十一条一款送达书面争议通知后三十天未解»] []
    paragraph_5529.scope .parties .effect .«阿里新加坡电商签约» s0 = .yes ∧
    paragraph_50998.scope .user .duty .«书面面交快递或挂号信寄新加坡指定地址» s0 = .yes ∧
    paragraph_50998.scope .parties .effect .«对平台通知生效» s0 = .no ∧
    paragraph_52006.scope .user .effect .«视为收到通知» s0 = .yes ∧
    paragraph_58091.scope .parties .duty .«仲裁解决争议» s0 = .yes ∧
    paragraph_59153.scope .parties .duty .«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁» s0 = .unknown ∧
    paragraph_59153.scope .parties .duty .«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁» s1 = .yes := by
  decide +kernel

theorem review :
    let s0 := observe [.«违反规则中心规则», .«发现反复滥用», .«依本款受限»] [.«涉欧盟或欧洲经济区用户本节»]
    let s1 := observe [.«涉欧盟或欧洲经济区用户本节», .«发现反复滥用», .«拟依滥用款暂停或终止», .«依本款受限»] []
    paragraph_52506.scope .provider .power .«暂停服务» s0 = .yes ∧
    paragraph_57767.scope .user .permission .«依内部投诉机制异议» s0 = .no ∧
    paragraph_57084.scope .provider .power .«暂停受理通知投诉» s1 = .yes ∧
    paragraph_57293.scope .provider .duty .«先行警告给合理停止机会» s1 = .yes ∧
    paragraph_57767.scope .user .permission .«依内部投诉机制异议» s1 = .yes := by
  decide +kernel

theorem reserved :
    let s0 := observe [.«法律允许», .«仲裁条款部分违法或不可执行», .«仲裁条款分割», .«第十二条定义争议»] []
    paragraph_60942.scope .parties .effect .«分割违法或不可执行部分» s0 = .yes ∧
    paragraph_61714.scope .parties .effect .«十二条四和十三条八仍完全有效» s0 = .yes ∧
    paragraph_64015.scope .parties .ban .«发起参加集体诉讼仲裁私人检察或代表程序» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalTerms
