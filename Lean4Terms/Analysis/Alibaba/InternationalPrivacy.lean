import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem humanReview :
    let s0 := observe
      [.«纯自动决定», .«已申诉», .«法律或类似重大影响», .«适用法支持», .«足以识别决定», .«美国用户», .«拟用自动技术作重大决定», .«适用州法要求»]
      [.«严重执行措施», .«有申诉入口», .«欧英用户»]
    let s1 := observe [.«风险拒限付款», .«严重执行措施»] [.«纯自动决定»]
    paragraph_23105.scope .provider .possibility .«员工复查» s0 = .yes ∧
    paragraph_23105.scope .provider .duty .«人工复核» s0 = .no ∧
    paragraph_24154.scope .user .permission .«请求人工复核» s0 = .yes ∧
    paragraph_24154.scope .user .permission .«经申诉功能申请» s0 = .no ∧
    paragraph_24154.scope .user .permission .«经第十四节联系» s0 = .yes ∧
    paragraph_43559.scope .provider .duty .«使用技术作重大决定前通知» s0 = .yes ∧
    paragraph_41256.scope .user .claim .«人工介入陈述质疑» s0 = .no ∧
    paragraph_23105.scope .provider .effect .«风险评估实质协助员工决定» s1 = .yes ∧
    paragraph_23105.scope .provider .duty .«人工复核» s1 = .yes ∧
    paragraph_24154.scope .user .permission .«请求人工复核» s1 = .no := by
  decide +kernel

theorem copies :
    let s0 := observe [.«使用国际站即时通信», .«提供国际站音视频会议», .«用户位于美国»] [.«持续正当业务需要», .«法律要求或许可»]
    paragraph_21840.scope .external .effect .«钉钉收聊天及设备信息并共享聊天副本» s0 (toward := some .user) = .yes ∧
    paragraph_30622.scope .external .ban .«向国际站共享所收个人信息» s0 = .yes ∧
    paragraph_31223.scope .provider .duty .«删除或匿名化信息» s0 = .yes ∧
    paragraph_42863.scope .provider .duty .«在美国存储用户所供信息按本文处理» s0 = .yes ∧
    paragraph_48354.scope .provider .effect .«美国服务器存储» s0 = .yes ∧
    paragraph_48526.scope .provider .effect .«对大陆与新加坡部分集团实体开放有限远程访问» s0 = .unknown := by
  decide +kernel

theorem limits :
    let s0 := observe [.«买家», .«选择不共享最近浏览», .«可访问中国用户个人信息», .«注册地韩国»] [.«欧英用户»]
    let s1 := observe [.«注册会员», .«来自大陆以外», .«买家»] [.«注册地中国大陆», .«注册地韩国», .«选择不共享最近浏览»]
    paragraph_7062.scope .parties .effect .«本政策不适用» s0 = .yes ∧
    paragraph_13551.scope .provider .effect .«共享最近浏览详情使卖家及关联方服务商联系» s0 = .no ∧
    paragraph_51669.scope .user .duty .«遵守网站用户数据处理条款» s0 = .yes ∧
    paragraph_37640.scope .user .permission .«买家隐私设置拒绝共享最近浏览» s0 = .no ∧
    paragraph_7062.scope .parties .effect .«国际站网页应用等隐私政策适用» s1 = .yes ∧
    paragraph_13551.scope .provider .effect .«共享最近浏览详情使卖家及关联方服务商联系» s1 = .yes ∧
    paragraph_55709.scope .parties .effect .«阿里新加坡电商签约» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalPrivacy
