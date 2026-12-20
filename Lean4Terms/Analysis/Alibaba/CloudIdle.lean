import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudIdle
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_3331 paragraph_3970 paragraph_3155 paragraph_3808 paragraph_3849
   paragraph_3512 paragraph_3246 paragraph_7924 paragraph_8258 paragraph_8688
   paragraph_3550)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
  (paragraph_1096 paragraph_430 paragraph_731)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_11947 paragraph_12006 paragraph_12058)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Count completed consecutive months without a website login.
    In the counterfactual, frozen months are removed from this count.
    An active service blocks this ground even if the account is frozen. -/
def eligible (months : Nat) (active : Truth) : Truth :=
  let s : Evidence := fun
    | .«含冻结期连续十二个月未登录网站» => if 12 ≤ months then .yes else .no
    | .«存在未到期云服务» => active
    | _ => .unknown
  paragraph_3331.scope .provider .power .«闲置注销» s

theorem frozenTime (before frozen : Nat) :
    (eligible (before + frozen) .no = .yes ↔ 12 ≤ before + frozen) ∧
    eligible (before + frozen) .yes = .no ∧
    (eligible (before + frozen) .no ≠ eligible before .no ↔
      before < 12 ∧ 12 ≤ before + frozen) ∧
    eligible (11 + 1) .no = .yes ∧ eligible 11 .no = .no ∧
    eligible (11 + 1) .unknown = .unknown ∧
    paragraph_3970.scope .provider .power .«长期冻结且限制部分或全部功能»
      (observe [.«审核未过»] [.«情形已合理纠正», .«已按闲置条款注销»]) = .yes ∧
    paragraph_1096.scope .provider .noDuty .«展示披露相关信息或恢复找回数据或其他服务»
      (observe [] [.«主动注销完成»]) = .no := by
  have yes (n : Nat) (h : 12 ≤ n) (a : Truth) : eligible n a = invert a := by
    unfold eligible
    simp only [if_pos h]
    cases a <;> decide +kernel
  have no (n : Nat) (h : ¬ 12 ≤ n) (a : Truth) : eligible n a = .no := by
    unfold eligible
    simp only [if_neg h]
    cases a <;> decide +kernel
  refine ⟨?_, ?_, ?_, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel⟩
  · by_cases h : 12 ≤ before + frozen
    · exact ⟨fun _ => h, fun _ => yes _ h _⟩
    · rw [no _ h]
      simp [h]
  · by_cases h : 12 ≤ before + frozen
    · exact yes _ h _
    · exact no _ h _
  · by_cases h : 12 ≤ before + frozen
    · rw [yes _ h]
      by_cases q : 12 ≤ before
      · rw [yes _ q]
        simp [Nat.not_lt.mpr q]
      · rw [no _ q]
        simp [invert, h, Nat.lt_of_not_ge q]
    · rw [no _ h, no before (by omega)]
      simp [h]

/-- No causal link from discretion to exercise is assumed. -/
theorem exercise (chosen : Truth) :
    let s : Evidence := fun
      | .«含冻结期连续十二个月未登录网站» | .«冻结账号» | .«申诉解冻或解除注销» => .yes
      | .«存在未到期云服务» | .«正式提交注销申请» => .no
      | .«平台选择闲置注销» => chosen
      | _ => .unknown
    paragraph_3155.scope .provider .effect .«账号将注销» s = .unknown ∧
    paragraph_3331.scope .provider .power .«闲置注销» s = .yes ∧
    paragraph_3331.scope .provider .noDuty .«闲置注销» s = .yes ∧
    paragraph_3331.scope .provider .effect .«账号将注销» s .headingConsequence = .yes ∧
    paragraph_3331.scope .provider .effect .«账号将注销» s .idleDecision = chosen ∧
    paragraph_3808.scope .user .permission .«按程序申诉» s = .yes ∧
    paragraph_3849.scope .provider .power .«决定是否同意申诉» s = .yes ∧
    paragraph_3512.scope .user .effect .«无法找回个人交易业务历史等资料» s = .unknown ∧
    paragraph_430.scope .provider .effect .«自动删除账号» s = .no := by
  cases chosen <;> decide +kernel

/-- A proposed hold applies only to idle closure. `independent` records
    a separate established ground. The model does not grant a new appeal. -/
def permit (months : Nat) (independent pending : Bool) : Prop :=
  independent = true ∨ (eligible months .no = .yes ∧ pending = false)

theorem hold (n : Nat) (other : Bool) :
    let s := observe [.«有权机关要求注销», .«通知发送成功»]
      [.«登录阿里云网站», .«登录阿里云App»]
    paragraph_3246.scope .provider .effect .«注销相关账号» s = .yes ∧
    paragraph_7924.scope .provider .effect .«通知视为送达» s = .yes ∧
    paragraph_11947.scope .user .permission .«网站安全设置申请注销» s = .no ∧
    paragraph_12006.scope .user .permission .«App账号与安全申请注销» s = .no ∧
    (permit n other true ↔ other = true) ∧
    (permit n false false ↔ eligible n .no = .yes) ∧
    ¬ permit 12 false true ∧ permit 12 false false ∧ permit 2 true true := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_, Or.inl rfl⟩
  · simp [permit]
  · simp [permit]
  · simp [permit]
  · exact Or.inr ⟨rfl, rfl⟩

theorem survival :
    let s := observe [.«主动注销完成», .«账号已注销», .«网站条款终止»]
      [.«法律法规另规», .«行业监管规则另规»]
    paragraph_8258.scope .parties .effect .«网站条款终止» s = .yes ∧
    paragraph_8688.scope .parties .effect .«保密知识产权准据管辖及性质应存续条款继续有效» s = .yes ∧
    paragraph_3808.scope .user .permission .«按程序申诉» s = .yes ∧
    paragraph_3550.scope .user .effect .«不当然免减此前账户行为及责任» s = .yes ∧
    paragraph_731.scope .parties .effect .«解除账户协议及该账号下所有服务条款协议合同» s = .yes ∧
    paragraph_1096.scope .provider .noDuty .«展示披露相关信息或恢复找回数据或其他服务» s = .yes ∧
    paragraph_12058.scope .provider .duty .«停供并删除或匿名化个人信息» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudIdle
