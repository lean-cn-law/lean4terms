import Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioPrivacyCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem localControl :
    let s0 := observe [.«智能体涉及敏感操作», .«主动授权连接第三方», .«关闭权限»] [.«用户确认敏感操作», .«另行授权同意»]
    let s1 := observe [.«智能体涉及敏感操作», .«用户确认敏感操作»] []
    paragraph_2482.scope .provider .duty .«按权限策略请求确认» s0 = .yes ∧
    paragraph_2482.scope .provider .ban .«执行敏感操作» s0 = .yes ∧
    paragraph_1999.scope .provider .effect .«从第三方按设置获取用户名头像匿名账户标识等» s0 = .no ∧
    paragraph_3301.scope .provider .effect .«收集外部账号授权范围状态指令回传数据结果用于授权内操作» s0 = .yes ∧
    paragraph_5471.scope .provider .ban .«继续基于该权限收用» s0 = .yes ∧
    paragraph_2482.scope .provider .ban .«执行敏感操作» s1 = .no := by
  decide +kernel

theorem objection :
    let s0 := observe
      [.«已去标识化», .«无法识别用户», .«使用智能客服», .«选择删除生成记录», .«已删除相关信息», .«备份待清除或匿名»]
      [.«法律另有规定», .«确保不能复识特定个人»]
    paragraph_2689.scope .provider .duty .«同步删除对应内容» s0 = .yes ∧
    paragraph_2894.scope .provider .possibility .«随机少量抽取输入上下文分析评测优化» s0 = .no ∧
    paragraph_3939.scope .provider .effect .«用沟通记录训练智能客服» s0 = .yes ∧
    paragraph_3939.scope .provider .duty .«显著提示» s0 = .yes ∧
    paragraph_9064.scope .provider .ban .«存储必要安全措施以外处理» s0 = .yes := by
  decide +kernel

theorem request :
    let s0 := observe
      [.«授权已撤回», .«已撤回同意», .«经保护邮箱联系», .«个人信息权利申请», .«经第八部分渠道联系», .«属政策或权利相关», .«无法经应用注销»]
      []
    paragraph_9244.scope .provider .ban .«相应处理» s0 = .yes ∧
    paragraph_9908.scope .parties .effect .«不影响此前处理及基于其他合法依据处理» s0 = .yes ∧
    paragraph_10293.scope .provider .duty .«十五天内完成身份核验和处理响应» s0 = .yes ∧
    paragraph_12498.scope .provider .duty .«十五天内完成身份核验和处理响应» s0 = .yes ∧
    paragraph_9440.scope .user .permission .«客服或保护邮箱请求注销» s0 = .yes ∧
    paragraph_9519.scope .provider .duty .«停止服务» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioPrivacyCN
