import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkLinkedClosure
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem charge :
    let s0 := observe
      [.«取消续费成功», .«选择终止前已委托网盘自动扣款», .«申请注销», .«已提交注销申请», .«锁定期内», .«曾开通自动续费»]
      [.«已据此扣费», .«法规政策另定», .«注销完成»]
    let s1 := observe [.«已据此扣费», .«选择终止前已委托网盘自动扣款»] []
    paragraph_1811.scope .user .duty .«按指引取消自动续费» s0 = .yes ∧
    paragraph_2248.scope .user .effect .«不影响当期生效权益» s0 = .yes ∧
    paragraph_2248.scope .provider .effect .«到期不再续费» s0 = .yes ∧
    paragraph_2317.scope .provider .effect .«既有指令仍有效» s0 = .yes ∧
    paragraph_2317.scope .provider .effect .«不退基于既有指令扣取费用» s0 = .no ∧
    paragraph_2384.scope .provider .ban .«删除账号信息» s0 = .yes ∧
    paragraph_2384.scope .provider .duty .«提供十四自然日锁定期» s0 = .yes ∧
    paragraph_880.scope .user .effect .«同意放弃未耗权益和未来预期利益» s0 = .yes ∧
    paragraph_880.scope .provider .power .«清除全部财产性权益» s0 .completedWaiver = .no ∧
    paragraph_2317.scope .provider .effect .«不退基于既有指令扣取费用» s1 = .yes := by
  decide +kernel

theorem completion :
    let s0 := observe [.«注销完成», .«相同方式重新注册», .«与主协议不一致»] []
    paragraph_1164.scope .provider .duty .«保留使用日志不少于六个月» s0 = .yes ∧
    paragraph_1164.scope .user .effect .«重新注册为新号» s0 = .yes ∧
    paragraph_1333.scope .parties .effect .«相关协议文件终止但不影响原有责任减免» s0 = .yes ∧
    paragraph_2769.scope .user .effect .«不当然减免应负责任» s0 = .yes ∧
    paragraph_2835.scope .provider .priority .«注销冲突» s0 = .yes := by
  decide +kernel

theorem complaint :
    let s0 := observe [.«申请注销期间», .«遭投诉», .«暂不提供注销服务», .«已过锁定期», .«注销申请仍有效»] [.«收到恢复请求»]
    paragraph_2617.scope .provider .power .«冻结并暂停注销» s0 .verificationAndOther = .yes ∧
    paragraph_2617.scope .provider .power .«冻结并暂停注销» s0 .verificationOrOther = .yes ∧
    paragraph_2384.scope .provider .effect .«永久注销» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkLinkedClosure
