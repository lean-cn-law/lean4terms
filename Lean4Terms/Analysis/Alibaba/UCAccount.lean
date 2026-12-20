import Lean4Terms.Corporations.Alibaba.UC.CN.Account.Effective20241216Hdad4f710.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCAccount
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.Account.Effective20241216Hdad4f710

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem idle :
    let s0 := observe
      [.«账号已注册», .«连续超一百八十日未登录», .«连续超一百八十日未同时登录使用»]
      [.«连续超一百八十日未使用», .«连续超六历月未同时登录使用», .«连续超六历月未登录»]
    let s1 := observe [.«满足闲置条件», .«未按提示按时操作», .«即将闲置冻结»] [.«账号被收回»]
    paragraph_2307.scope .provider .power .«冻结或收回» s0 .idleDaysNeither = .no ∧
    paragraph_2307.scope .provider .power .«冻结或收回» s0 .idleDaysJoint = .yes ∧
    paragraph_2307.scope .provider .power .«冻结或收回» s0 .idleMonthsNeither = .no ∧
    paragraph_2307.scope .provider .power .«冻结或收回» s0 .idleMonthsJoint = .no ∧
    paragraph_2307.scope .provider .duty .«事前适当提示» s1 = .yes ∧
    paragraph_2307.scope .provider .effect .«冻结或收回» s1 = .unknown ∧
    paragraph_2307.scope .user .effect .«无法找回登录使用且信息及使用记录无法恢复» s1 = .no := by
  decide +kernel

theorem appeal :
    let s0 := observe [.«账号丢失», .«申诉找回», .«发现未经许可使用账号», .«停用关联手机号»] []
    paragraph_1756.scope .user .permission .«按申诉途径及时找回» s0 = .yes ∧
    paragraph_1756.scope .provider .effect .«只识别验证资料是否与记录一致且无法识别真实所有人» s0 = .yes ∧
    paragraph_1756.scope .user .duty .«立即通知并采取改密等保护措施» s0 = .yes ∧
    paragraph_2508.scope .user .duty .«主动登录按指引解绑» s0 = .yes := by
  decide +kernel

theorem authority :
    let s0 := observe [.«合法拥有第三方账号», .«第三方限制或禁止», .«第三方账号登录», .«法规另定»] [.«用户同意», .«UC公司许可»]
    paragraph_785.scope .user .permission .«以第三方账号注册登录» s0 = .no ∧
    paragraph_785.scope .user .duty .«保证第三方账号已实名认证且合规» s0 = .yes ∧
    paragraph_1228.scope .provider .ban .«向第三方披露个人信息» s0 = .no ∧
    paragraph_1975.scope .user .ban .«赠借租转售账号或许可他人使用» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCAccount
