import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudInternationalPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem california :
    let s0 := observe [.«平台代客处理», .«收到访问请求»] [.«加州附录适用», .«韩国数据主体»]
    let s1 := observe [.«按加州法作为企业处理», .«加州附录适用», .«收到行权请求», .«选择加州注册代理行权»] [.«差异与信息相关», .«法律另许»]
    let s2 := observe
      [.«按加州法作为企业处理», .«加州附录适用», .«收到行权请求», .«选择加州注册代理行权»]
      [.«差异与信息相关», .«法律另许», .«平台代客处理»]
    paragraph_30440.scope .parties .effect .«加州附录不适用» s0 = .yes ∧
    paragraph_24506.scope .user .advice .«向作为控制者的云客户提出访问更正删除请求» s0 = .yes ∧
    paragraph_42849.scope .provider .duty .«十日内答复» s0 = .no ∧
    paragraph_31400.scope .provider .possibility .«要求足够核身资料含使用情况验证» s0 = .no ∧
    paragraph_30440.scope .parties .effect .«加州附录不适用» s1 = .unknown ∧
    paragraph_30440.scope .parties .effect .«加州附录不适用» s2 = .no ∧
    paragraph_31400.scope .provider .possibility .«要求委托书或有效书面授权证明» s2 = .yes ∧
    paragraph_31400.scope .provider .ban .«差别价格或服务质量» s2 = .yes ∧
    paragraph_23509.scope .provider .duty .«应请求说明是否持有并在合理时间回应» s2 = .yes := by
  decide +kernel

theorem holding :
    let s0 := observe [.«法律允许留存», .«申请修改或删除»] [.«其他法规规定必须收集»]
    let s1 := observe [.«无法删除且无法匿名化»] [.«有持续正当业务需要», .«存在法律理由»]
    paragraph_21525.scope .provider .effect .«留存个人数据» s0 = .yes ∧
    paragraph_23509.scope .provider .effect .«个资不能删除» s0 = .no ∧
    paragraph_22400.scope .provider .duty .«删除或匿名化个人信息» s1 = .no ∧
    paragraph_22400.scope .provider .duty .«安全存储隔离直至可删除» s1 = .yes := by
  decide +kernel

theorem organisation :
    let s0 := observe [.«用组织电邮注册并购买或使用云服务», .«组织内部规则隐私问题»] []
    paragraph_1754.scope .organization .possibility .«监控或控制账号及访问处理控制个人数据通信文件» s0 = .yes ∧
    paragraph_1754.scope .user .duty .«向组织管理员咨询» s0 (toward := some .administrator) = .yes ∧
    paragraph_1754.scope .provider .disclaimer .«组织隐私或安全做法» s0 = .yes := by
  decide +kernel

theorem privacyFramework :
    let s0 := observe [.«相应框架数据», .«第三方代处理不符框架», .«与本政策冲突»] [.«证明对致损事件无责»]
    let s1 := observe [.«相应框架数据», .«第三方代处理不符框架», .«证明对致损事件无责», .«框架投诉未解决»] []
    paragraph_16383.scope .parties .priority .«相关框架原则优先» s0 = .yes ∧
    paragraph_17855.scope .provider .liability .«美国两实体承担再传输责任» s0 = .yes ∧
    paragraph_17855.scope .provider .liability .«美国两实体承担再传输责任» s1 = .no ∧
    paragraph_18975.scope .provider .duty .«将未决框架投诉交TRUSTe» s1 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«重大政策变动», .«实质不同目的使用», .«继续使用平台»] []
    paragraph_28580.scope .provider .duty .«生效前以账号电邮或网站通知» s0 = .yes ∧
    paragraph_29051.scope .provider .duty .«美国两实体提供选择退出机会» s0 = .yes ∧
    paragraph_29407.scope .user .effect .«接受隐私变动» s0 = .yes := by
  decide +kernel

theorem korea :
    let s0 := observe [.«韩国数据主体», .«收到访问请求», .«韩国营销同意», .«韩国向CloIT供数», .«接收方与平台合同终止»] [.«法定留存»]
    paragraph_42849.scope .provider .duty .«十日内答复» s0 = .yes ∧
    paragraph_40683.scope .provider .duty .«至撤回或注销先到为止保留营销资料» s0 = .yes ∧
    paragraph_45856.scope .external .duty .«合同终止起三十日内删除» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudInternationalPrivacy
