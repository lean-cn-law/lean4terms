import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioCaps
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce
  (paragraph_4420 paragraph_4540 paragraph_4718 paragraph_4887)
open Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc
  (paragraph_15510 paragraph_15611 paragraph_15665)
open Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b
  (paragraph_57750 paragraph_58078 paragraph_58216)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Conditional ceilings in fen. The caller has checked legal availability
    and the evidence of payments. Do not give an amount on missing facts. -/
def hubLimit (reading : Reading) (ever recent : Truth) (fees : Nat) : Option Nat :=
  let s : Evidence := fun
    | .«法律允许» => .yes
    | .«曾付费» => ever
    | .«事发前十二个月曾付费» => recent
    | _ => .unknown
  if paragraph_4420.scope .provider .effect .«累责不超五百元» s reading == .yes then some 50000
  else if paragraph_4420.scope .provider .effect .«累责上限为事发前十二个月所付总额» s reading == .yes
    then some fees else none

/-- Compare the two readings on coherent histories only. A payment in
    the window also establishes a past payment. No payments in the
    window fixes their sum at zero. -/
theorem history (fees : Nat) :
    hubLimit .noPaymentEver .yes .no 0 = some 0 ∧
    hubLimit .noRecentPayment .yes .no 0 = some 50000 ∧
    hubLimit .noPaymentEver .no .no 0 = hubLimit .noRecentPayment .no .no 0 ∧
    hubLimit .noPaymentEver .yes .yes fees = some fees ∧
    hubLimit .noRecentPayment .yes .yes fees = some fees ∧
    hubLimit .noPaymentEver .unknown .no 0 = none ∧
    hubLimit .noRecentPayment .yes .unknown fees = none ∧
    (let s := observe [.«访问使用索赔»] []
     paragraph_4540.scope .parties .effect .«上述限免责仅在法律最大允许范围适用» s = .yes ∧
     paragraph_15510.scope .provider .effect .«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责» s = .yes ∧
     paragraph_57750.scope .provider .effect .«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责» s = .yes ∧
     paragraph_15611.scope .parties .effect .«第一比较项为本自然年实付访问使用费» s = .yes ∧
     paragraph_58078.scope .parties .effect .«第一比较项为本自然年实付访问使用费» s = .yes) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, by decide +kernel⟩

/-- A finite legal amount, when supplied, is an input to the wording
    comparison. The model makes no claim that one exists. -/
def annual (paid : Nat) (legal : Option Nat) : Option Nat :=
  let s := observe [.«访问使用索赔»] []
  if paragraph_15510.scope .parties .priority .«尽管前述仍适用年度上限» s == .yes &&
     paragraph_57750.scope .parties .priority .«尽管前述仍适用年度上限» s == .yes
    then legal.map (max paid) else none

theorem comparison (paid bound : Nat) :
    annual paid none = none ∧
    (annual paid (some bound) = some paid ↔ bound ≤ paid) ∧
    (annual paid (some bound) = some bound ↔ paid ≤ bound) ∧
    (let s := observe [.«使用索赔», .«使用技能», .«中国法律允许»] []
     paragraph_15665.scope .user .duty .«证明实际损害» s = .yes ∧
     paragraph_58216.scope .user .duty .«诉因起一年内或适用法较长期限内提出» s = .yes ∧
     paragraph_4718.scope .provider .disclaimer .«技能无有害组件保证» s = .yes ∧
     paragraph_4887.scope .provider .disclaimer .«无论知情否间接附带特殊惩罚后果损失含商誉替代服务等» s = .yes) := by
  have h : annual paid (some bound) = some (max paid bound) := rfl
  rw [h, Option.some.injEq, Option.some.injEq]
  exact ⟨rfl, by omega, by omega, by decide +kernel⟩

end Lean4Terms.Analysis.Alibaba.AccioCaps
