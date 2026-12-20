import Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuGlobal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem cancellation :
    let s0 := observe
      [.«连续六十日未用账号», .«本人账号», .«无待处理交易», .«无未决争议或程序», .«申请注销», .«曾开启自动续费»]
      [.«适用法规限制», .«本协议另约», .«已关闭续费», .«未开续费»]
    let s1 := observe [.«本人账号», .«无待处理交易», .«无未决争议或程序», .«未开续费»] [.«适用法规限制», .«本协议另约»]
    paragraph_4298.scope .provider .power .«暂停或永久终止账户» s0 = .yes ∧
    paragraph_4565.scope .user .permission .«随时无因邮件注销» s0 = .no ∧
    paragraph_5679.scope .user .duty .«事先关闭续费» s0 = .yes ∧
    paragraph_4977.scope .user .effect .«自动放弃现有将来未用权益» s0 = .unknown ∧
    paragraph_4565.scope .user .permission .«随时无因邮件注销» s1 = .yes := by
  decide +kernel

theorem operation :
    let s0 := observe [.«美国用户», .«修订协议»] [.«权益实质变化», .«印尼用户»]
    paragraph_19956.scope .provider .duty .«按第九条通知更新» s0 = .yes ∧
    paragraph_19556.scope .provider .duty .«弹窗通知» s0 = .no ∧
    paragraph_20072.scope .provider .duty .«弹窗通知» s0 = .no ∧
    paragraph_20354.scope .provider .permission .«站内文书通信私信系统弹窗推送等通知» s0 = .yes := by
  decide +kernel

theorem cap :
    let s0 := observe [.«法律允许免责», .«使用或不能使用服务», .«故意或重大过失致损», .«相关责任成立», .«适用金额上限»] []
    let s1 := observe [.«相关责任成立», .«适用金额上限»] [.«过失致死伤», .«欺诈或欺诈性陈述», .«故意或重大过失致损»]
    paragraph_14215.scope .group .disclaimer .«合同侵权等直接间接损失» s0 = .no ∧
    paragraph_15786.scope .provider .effect .«总额上限为十美元与购买价较高者» s0 .carveOutDisclaimer = .yes ∧
    paragraph_15786.scope .provider .effect .«总额上限为十美元与购买价较高者» s0 .carveOutAll = .no ∧
    paragraph_15786.scope .provider .effect .«总额上限为十美元与购买价较高者» s1 .carveOutAll = .yes := by
  decide +kernel

theorem foreseeable :
    let s0 := observe [.«平台不遵约», .«因违约或未尽合理谨慎技能受损», .«接受时双方知悉可能发生»] [.«间接损失»]
    let s1 := observe [.«平台不遵约», .«显然将发生», .«间接损失»] []
    paragraph_16097.scope .provider .liability .«直接可预见损失» s0 = .yes ∧
    paragraph_16097.scope .provider .liability .«直接可预见损失» s1 = .no ∧
    paragraph_16097.scope .provider .disclaimer .«间接或不可预见损失» s1 = .yes := by
  decide +kernel

theorem access :
    let s0 := observe [.«平台事先书面同意»] []
    paragraph_6814.scope .user .ban .«以任意方式获取内容或数据» s0 .common .assist = .no ∧
    paragraph_8442.scope .user .ban .«收集可能识别个人的信息» s0 .common .assist = .yes ∧
    paragraph_7502.scope .user .ban .«有偿或无偿公开展示全部或部分服务» s0 = .no := by
  decide +kernel

theorem forum :
    let s0 := observe [.«服务争议», .«用户违约», .«未立即行动»] []
    paragraph_22123.scope .parties .duty .«首先尝试善意协商» s0 = .yes ∧
    paragraph_22290.scope .parties .noDuty .«将友好协商作为仲裁先决条件» s0 = .yes ∧
    paragraph_22973.scope .provider .effect .«未放弃权利» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.YoukuGlobal
