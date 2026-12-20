import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipClock
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519
  (paragraph_2128 paragraph_1412 paragraph_2298)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb
  (paragraph_497 paragraph_583)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e
  (paragraph_9100 paragraph_9370 paragraph_5150 paragraph_5314 paragraph_6026
   paragraph_6724 paragraph_6512)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a
  (paragraph_1067)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The day index is a local calendar day. Day zero counts. The term
    excludes the first day following 31 covered days. -/
def covers (start day : Nat) : Truth :=
  if start ≤ day ∧ day < start + 31 then .yes else .no

def entry (first : Truth) : Evidence
  | .«首次开通» => first
  | .«自动续费成功» => invert first
  | _ => .unknown

def starts (s : Evidence) :=
  (paragraph_2128.scope .provider .effect .«首开次日起算三十一天» s,
   paragraph_497.scope .provider .effect .«首开次日起算三十一天» s,
   paragraph_9100.scope .provider .effect .«首开次日起算三十一天» s)

def renewals (paid day : Nat) :=
  let s := entry .no
  let same := paragraph_2128.scope .provider .effect .«自动续费扣费当日起算三十一天» s
  let later := paragraph_497.scope .provider .effect .«自动续费扣费次日起算三十一天» s
  let annex := paragraph_9100.scope .provider .effect .«自动续费扣费次日起算三十一天» s
  (both same (covers paid day), both later (covers (paid+1) day), both annex (covers (paid+1) day))

theorem initial :
    starts (entry .yes) = (.yes, .yes, .yes) ∧
    starts (entry .no) = (.no, .no, .no) ∧
    starts (entry .unknown) = (.unknown, .unknown, .unknown) := by decide +kernel

theorem endpoints (paid day : Nat) :
    let v := renewals paid day
    v.2.1 = v.2.2 ∧
    (v.1 ≠ v.2.1 ↔ day = paid ∨ day = paid + 31) ∧
    (v.1 = .yes ∧ v.2.1 = .yes ↔ paid < day ∧ day < paid + 31) := by
  have h : renewals paid day =
      (covers paid day, covers (paid+1) day, covers (paid+1) day) := by
    have step : ∀ x : Truth, both .yes x = x := by intro x; cases x <;> rfl
    change (both .yes _, both .yes _, both .yes _) = _
    simp [step]
  simp only [h, covers]
  split <;> split <;> simp <;> omega

theorem lastDay :
    let s := observe [.«自动续费成功», .«与本协议不一致»] []
    renewals 30 30 = (.yes, .no, .no) ∧
    renewals 30 31 = (.yes, .yes, .yes) ∧
    renewals 30 61 = (.no, .yes, .yes) ∧
    paragraph_1067.scope .provider .duty .«当期满后开通下一周期» s = .yes ∧
    paragraph_1412.scope .provider .priority .«月卡条件套餐权益及细则以具体规则或会员中心为准» s =
      .yes ∧
    paragraph_2298.scope .provider .priority .«对应具体权益使用规则优先» s = .unknown ∧
    paragraph_9370.scope .parties .effect .«文末月卡规则补充并纳入会员权益规则» s = .yes := by
  decide +kernel

/-- Self-mail requires a supported route. Payment timing, actual membership,
    the three-month test and proof of payment are separate facts. -/
def filing (same timely kept : Truth) : Evidence
  | .«官方上门取件未覆盖» | .«自行寄件» | .«自行寄件已垫付» => .yes
  | .«发起退货三个月内申请» => timely
  | .«申请与退货发起同会员周期» => same
  | .«付款时失去会员身份» => invert kept
  | _ => .unknown

def timelyFile (grant timely same kept : Truth) :=
  let s := filing same timely kept
  both grant (both (paragraph_5150.scope .user .permission .«自寄垫付后申请红包补贴» s)
    (both (invert (paragraph_5314.scope .provider .effect .«不支持自寄补贴» s))
      (invert (paragraph_6026.scope .provider .effect .«不可再使用运费权益» s))))

def month :=
  let s := observe [.«购物月卡有效期内», .«开通购物月卡»] []
  both (paragraph_583.scope .user .permission .«退货包运费» s)
    (paragraph_6724.scope .provider .effect .«运费权益周期与月卡服务期一致» s)

theorem concurrent (timely same kept : Truth) :
    timelyFile month timely same kept = both timely (both same kept) := by
  cases timely <;> cases same <;> cases kept <;> decide +kernel

/-- Initiation is strictly inside both candidate terms. Contact occurs
    on or after initiation. The payment has already been made in time. -/
def attempts (paid day : Nat) :=
  let v := renewals paid day
  (timelyFile month .yes v.1 .yes, timelyFile month .yes v.2.2 .yes)

theorem lastOpportunity (paid day : Nat) (after : paid < day) :
    (attempts paid day = (.no, .yes) ↔ day = paid + 31) ∧
    ((attempts paid day).1 = .yes → (attempts paid day).2 = .yes) := by
  have h : attempts paid day = (covers paid day, covers (paid+1) day) := by
    have step : ∀ a : Truth, timelyFile month .yes (both .yes a) .yes = a := by
      intro a
      cases a <;> decide +kernel
    change (timelyFile month .yes (both .yes _) .yes, timelyFile month .yes (both .yes _) .yes) = _
    simp [step]
  rw [h]
  unfold covers
  split <;> split <;> simp <;> omega

theorem carriedOver :
    let s := observe [.«自行寄件已垫付», .«官方上门取件未覆盖», .«符合权益条件», .«核实完毕»] []
    attempts 30 60 = (.yes, .yes) ∧ attempts 30 61 = (.no, .yes) ∧
    attempts 30 62 = (.no, .no) ∧
    timelyFile month .yes .no .yes = .no ∧
    timelyFile month .yes .unknown .yes = .unknown ∧
    timelyFile month .yes .yes .no = .no ∧
    timelyFile month .no .yes .yes = .no ∧
    paragraph_6512.scope .provider .duty .«以购物红包返还垫付运费并以展示为期» s = .yes := by
  decide +kernel

/-- Preserve the contact timestamp for review in the disputed day. Never
    declare an additional automatic award or extend the three-month limit. -/
def queue (paid day : Nat) (timely kept : Truth) : Truth :=
  let v := attempts paid day
  both (both timely kept) (both (invert v.1) v.2)

theorem review (paid day : Nat) (after : paid < day) (timely kept : Truth) :
    queue paid day timely kept = .yes ↔
      day = paid + 31 ∧ timely = .yes ∧ kept = .yes := by
  have step : ∀ a b c d : Truth,
      both (both a b) (both (invert c) d) = .yes ↔
        (c, d) = (Truth.no, Truth.yes) ∧ a = .yes ∧ b = .yes := by
    intro a b c d
    cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel
  unfold queue
  rw [step]
  exact and_congr (lastOpportunity paid day after).1 Iff.rfl

end Lean4Terms.Analysis.Alibaba.VipClock
