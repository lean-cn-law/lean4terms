import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudProcessor
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem appointment :
    let s0 := observe [.«数据保护法要求», .«个人数据在会员内容中或由其产生»] [.«平台作为处理者»]
    let s1 := observe
      [.«数据保护法要求», .«个人数据在会员内容中或由其产生», .«平台作为处理者», .«处理附录适用», .«其他协议及附录或双方有关数据协议冲突», .«与本附录间接冲突»]
      []
    paragraph_276.scope .parties .effect .«处理附录适用» s0 = .no ∧
    paragraph_276.scope .parties .effect .«处理附录适用» s1 = .yes ∧
    paragraph_569.scope .parties .priority .«处理附录仅冲突范围优先» s1 = .yes ∧
    paragraph_17765.scope .parties .priority .«标准合同条款优先» s1 = .yes := by
  decide +kernel

theorem audit :
    let s0 := observe [.«书面要求», .«数据保护法特别赋权», .«已签相关保密约定»] []
    let s1 := observe [.«书面要求», .«数据保护法特别赋权», .«已签相关保密约定», .«核实不是竞争者»] []
    paragraph_9094.scope .provider .duty .«提供报告与认证摘要副本» s0 = .unknown ∧
    paragraph_9094.scope .provider .duty .«提供报告与认证摘要副本» s1 = .yes ∧
    paragraph_10307.scope .provider .noDuty .«提供其他客户任何资料» s1 = .yes := by
  decide +kernel

theorem objection :
    let s0 := observe [.«分包方将变更», .«聘任或更换前», .«有合理数据保护理由», .«提出合格异议»] [.«可放弃相应安排»]
    paragraph_6068.scope .provider .duty .«至少提前十个工作日更新变更详情» s0 = .yes ∧
    paragraph_6318.scope .user .permission .«对聘任或更换提出异议» s0 = .yes ∧
    paragraph_6318.scope .provider .duty .«不聘任或更换» s0 = .no ∧
    paragraph_6318.scope .user .power .«终止有关服务及相应附录部分» s0 = .yes := by
  decide +kernel

theorem returnData :
    let s0 := observe [.«平台占有或控制数据», .«协议终止», .«法律允许留存», .«属于留存例外»] [.«法律要求且尚不能删除», .«不再含个人数据»]
    let s1 := observe [.«平台占有或控制数据», .«协议终止»] [.«法律要求留存», .«法律允许留存», .«备份归档»]
    paragraph_8544.scope .provider .duty .«依用户选择删除或返还全部数据» s0 = .no ∧
    paragraph_8544.scope .provider .duty .«安全隔离保护» s0 = .yes ∧
    paragraph_8544.scope .provider .ban .«进一步处理保留数据» s0 = .yes ∧
    paragraph_8544.scope .provider .duty .«依用户选择删除或返还全部数据» s1 = .yes := by
  decide +kernel

theorem regions :
    let s0 := observe [.«处理涉及转出所选区域», .«在欧英两法规范围外»] [.«欧盟GDPR适用», .«英国GDPR适用», .«当地允许使用欧盟标准条款»]
    paragraph_13337.scope .provider .duty .«作为处理者采取必要措施保障传输合规» s0 = .yes ∧
    paragraph_2279.scope .parties .effect .«属限制性传输» s0 = .no ∧
    paragraph_2527.scope .parties .effect .«属限制性传输» s0 = .no ∧
    paragraph_17112.scope .parties .effect .«依法调整适用欧盟标准条款» s0 = .no := by
  decide +kernel

theorem liability :
    let s0 := observe [.«协议附录标准条款相关主张», .«重大修改附录»] []
    paragraph_18840.scope .provider .effect .«各相关主体合计责任按第十一点五条后段所限» s0 .postCapLiteral = .yes ∧
    paragraph_18840.scope .provider .effect .«各相关主体合计责任按会员协议第十一点五条上限» s0 .postCapLiteral = .unknown ∧
    paragraph_18840.scope .provider .effect .«各相关主体合计责任按会员协议第十一点五条上限» s0 .membershipCap = .yes ∧
    paragraph_19293.scope .provider .duty .«至少提前十五日书面通知可平台或账号展示» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudProcessor
