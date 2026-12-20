import Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226.Agreement
import Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af.Agreement

namespace Lean4Terms.Analysis.Alibaba.ShowDates
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Damai.CN.ShowTickets.Updated20250811Hba30193e
  (paragraph_2774 paragraph_2660 paragraph_3119 paragraph_3133)
open Lean4Terms.Corporations.Alibaba.Damai.US.ShowTickets.Effective20201118H44d2a226
  (paragraph_10701 paragraph_13174 paragraph_12567 paragraph_12922 paragraph_13005
   paragraph_13087 paragraph_13188 paragraph_13193 paragraph_12579)
open Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af
  (paragraph_2279)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A successfully filed paper return. The parcel was already moving at
    the call and had not yet reached the customer. -/
def moving := observe [.«票页条件退», .«纸票», .«电话告知客服», .«告知时已进配送», .«平台收到退票»]
  [.«告知时已送达»]

theorem inTransit :
    paragraph_2774.scope .provider .effect .«以电话告知日为申请日» moving = .no ∧
    paragraph_2774.scope .provider .effect .«以回寄签收单日期为申请日» moving = .yes ∧
    paragraph_10701.scope .provider .effect .«以电话告知日为申请日» moving .beforeDelivery = .yes ∧
    paragraph_10701.scope .provider .effect .«以回寄签收单日期为申请日» moving .beforeDelivery = .yes ∧
    paragraph_10701.scope .provider .effect .«以电话告知日为申请日» moving .beforeDispatch = .no ∧
    paragraph_10701.scope .provider .effect .«以回寄签收单日期为申请日» moving .beforeDispatch = .yes := by
  decide +kernel

/-- One application has one date. This comparison holds only under the
    in-transit reading that activates both clocks in the English text. -/
def clocks (call proof filing : Nat) :=
  (paragraph_2774.scope .provider .effect .«以回寄签收单日期为申请日» moving = .yes ∧ filing = proof) ∧
  (paragraph_10701.scope .provider .effect .«以电话告知日为申请日» moving .beforeDelivery = .yes ∧
    filing = call) ∧
  (paragraph_10701.scope .provider .effect .«以回寄签收单日期为申请日» moving .beforeDelivery =
    .yes ∧ filing = proof)

theorem oneDate (call proof : Nat) :
    (∃ filing, clocks call proof filing) ↔ call = proof := by
  simp [clocks, inTransit.2.1, inTransit.2.2.1, inTransit.2.2.2.1, eq_comm]

def standard (longer : Truth) : Evidence
  | .«票页条件退» | .«用户原因» => .yes
  | .«项目另定» => .no
  | .«申请距开演大于三日» => longer
  | _ => .unknown

def blocked (longer : Truth) :=
  (paragraph_2660.scope .provider .effect .«不支持退票» (standard longer),
   paragraph_13174.scope .provider .effect .«不支持退票» (standard longer))

def over (days : Nat) := if 3 < days then Truth.yes else .no

theorem lossWindow (atCall shipping : Nat) :
    (blocked (over atCall) = (.no, .no) ∧
      blocked (over (atCall - shipping)) = (.yes, .yes)) ↔
      3 < atCall ∧ atCall ≤ shipping + 3 := by
  have step : ∀ x, blocked x = (invert x, invert x) := by
    intro x; cases x <;> decide +kernel
  rw [step, step]
  unfold over
  split <;> split <;> simp [invert] <;> omega

/-- Negative days are not part of this reading. Filing dates and event dates use
    the same local calendar. None of these rates determine a rounding rule. -/
def evidence (days : Nat) : Evidence
  | .«距开演大于九十天» => if 90 < days then .yes else .no
  | .«距开演超过六十至九十天» => if 60 < days ∧ days ≤ 90 then .yes else .no
  | .«距开演超过三十至六十天» => if 30 < days ∧ days ≤ 60 then .yes else .no
  | .«距开演超过三至三十天» => if 3 < days ∧ days ≤ 30 then .yes else .no
  | .«票页条件退» => .yes
  | .«项目另定» | .«异常订购» => .no
  | .«申请距开演大于三日» => over days
  | _ => .unknown

def rates (days : Nat) :=
  let s := evidence days
  (both (paragraph_3119.scope .provider .effect .«手续费免收» s)
       (paragraph_12567.scope .provider .effect .«手续费免收» s),
   both (paragraph_3119.scope .provider .effect .«手续费三成» s)
       (paragraph_12922.scope .provider .effect .«手续费三成» s),
   both (paragraph_3119.scope .provider .effect .«手续费五成» s)
       (paragraph_13005.scope .provider .effect .«手续费五成» s),
   both (paragraph_3119.scope .provider .effect .«手续费八成» s)
       (paragraph_13087.scope .provider .effect .«手续费八成» s),
   both (paragraph_3119.scope .provider .effect .«不支持退票并列百分之百» s)
       (paragraph_13188.scope .provider .effect .«不支持退票并列百分之百» s))

theorem edges :
    rates 91 = (.yes, .no, .no, .no, .no) ∧
    rates 90 = (.no, .yes, .no, .no, .no) ∧ rates 61 = rates 90 ∧
    rates 60 = (.no, .no, .yes, .no, .no) ∧ rates 31 = rates 60 ∧
    rates 30 = (.no, .no, .no, .yes, .no) ∧ rates 4 = rates 30 ∧
    rates 3 = (.no, .no, .no, .no, .yes) ∧ rates 0 = rates 3 := by
  repeat' apply And.intro
  all_goals decide +kernel

theorem overrides :
    let changed := observe [.«事前已购票», .«拟调整安排», .«票页条件退», .«用户原因», .«项目另定»]
      [.«申请距开演大于三日»]
    let nonstandard := observe [.«票页条件退», .«异常订购»] [.«项目另定»]
    paragraph_2279.scope .provider .priority .«演出电影演旅等退换改» changed = .yes ∧
    paragraph_3133.scope .provider .priority .«退票规则» changed = .yes ∧
    paragraph_2660.scope .provider .effect .«不支持退票» changed = .no ∧
    paragraph_13193.scope .provider .priority .«退票规则» changed = .yes ∧
    paragraph_13174.scope .provider .effect .«不支持退票» changed = .no ∧
    paragraph_3119.scope .provider .power .«不办理退票» nonstandard = .yes ∧
    paragraph_12579.scope .provider .effect .«不支持退票» nonstandard = .yes := by decide +kernel

/-- Review preserves a timestamp but does not perform a refund. Require
    independent order evidence, and a receipt no later than the event. -/
def review (atCall transit : Nat) (evidenceOK : Truth) :=
  let a := blocked (over atCall)
  let b := blocked (over (atCall - transit))
  both evidenceOK (both (invert a.1) b.2)

theorem preserve (atCall transit : Nat) (clear : Truth) (beforeShow : transit ≤ atCall) :
    review atCall transit clear = .yes ↔
      clear = .yes ∧ 3 < atCall ∧ atCall ≤ transit + 3 ∧ transit ≤ atCall := by
  have step : ∀ x, blocked x = (invert x, invert x) := by
    intro x; cases x <;> decide +kernel
  simp only [review, step, over]
  split <;> split <;> cases clear <;> simp [both, invert] <;> omega

theorem replay :
    review 4 1 .yes = .yes ∧ review 5 1 .yes = .no ∧ review 3 1 .yes = .no ∧
    review 4 1 .unknown = .unknown ∧ review 4 1 .no = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.ShowDates
