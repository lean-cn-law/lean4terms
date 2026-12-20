import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkClosure
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem applied :
    let s0 := observe [.«申请注销», .«财产权益未处理», .«点击确认注销», .«曾开通自动续费», .«已提交注销申请»] [.«注销完成»]
    paragraph_1140.scope .user .effect .«同意放弃未耗权益和未来预期利益» s0 = .yes ∧
    paragraph_1140.scope .provider .power .«清除全部财产性权益» s0 .applicationWaiver = .yes ∧
    paragraph_1140.scope .provider .power .«清除全部财产性权益» s0 .completedWaiver = .no ∧
    paragraph_1919.scope .user .effect .«视为自愿放弃财产权» s0 = .yes ∧
    paragraph_2093.scope .user .duty .«按指引取消自动续费» s0 = .yes ∧
    paragraph_2355.scope .user .effect .«视为成功提交申请» s0 = .yes ∧
    paragraph_2355.scope .provider .duty .«提供七自然日锁定期» s0 = .yes ∧
    paragraph_885.scope .provider .duty .«删除或匿名处理账号信息» s0 = .no := by
  decide +kernel

theorem hold :
    let s0 := observe
      [.«申请注销期间», .«需要核实相关事项», .«锁定期内», .«重新登录使用»]
      [.«遭投诉», .«机关调查», .«诉讼或仲裁中», .«有其他合理理由», .«法规政策另定», .«已过锁定期»]
    paragraph_2544.scope .provider .power .«冻结并暂停注销» s0 .verificationAndOther = .no ∧
    paragraph_2544.scope .provider .power .«冻结并暂停注销» s0 .verificationOrOther = .yes ∧
    paragraph_2355.scope .provider .ban .«匿名处理账号信息» s0 = .yes ∧
    paragraph_2355.scope .user .effect .«视为撤回注销申请» s0 = .yes ∧
    paragraph_2355.scope .provider .effect .«永久注销» s0 = .no := by
  decide +kernel

theorem finalOrder :
    let s0 := observe [.«注销申请仍有效», .«已过锁定期»] [.«收到恢复请求», .«暂不提供注销服务»]
    let s1 := observe [.«注销完成», .«重新注册»] [.«法规另定»]
    paragraph_2355.scope .provider .effect .«永久注销» s0 = .yes ∧
    paragraph_885.scope .provider .duty .«删除或匿名处理账号信息» s1 = .yes ∧
    paragraph_1498.scope .user .effect .«重新注册为新号» s1 = .yes ∧
    paragraph_1600.scope .parties .effect .«相关协议文件终止但不影响先前行为责任承担» s1 = .yes ∧
    paragraph_2700.scope .user .effect .«不当然减免应负责任» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkClosure
