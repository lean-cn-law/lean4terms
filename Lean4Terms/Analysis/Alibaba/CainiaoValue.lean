import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoValue
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a
  (paragraph_1719 paragraph_7855 paragraph_8004 paragraph_8204 paragraph_7632)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4
  (paragraph_1337 paragraph_6092 paragraph_6242 paragraph_6439 paragraph_5872)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Model whole elapsed days. A reversed timestamp never becomes a zero-day
    interval through natural-number subtraction. No sub-day rounding assumed. -/
def inTime (paid returned : Nat) : Truth :=
  if paid ≤ returned ∧ returned ≤ paid + 180 then .yes else .no

def priceLog (timely network offline used approved : Truth) : Evidence
  | .«系统在线下单» => .yes
  | .«特别约定» => .no
  | .«支付在先与回传相差至多一百八十天» => timely
  | .«阿里自有或合法运营平台可核实成交价» | .«电商平台可核实成交价» => network
  | .«闲鱼交易» | .«二手平台交易» => used
  | .«线下交易凭证等充分证明» => offline
  | .«菜鸟确认» => approved
  | _ => .unknown

def value (s : Evidence) (r : Reading := .excludeTransaction) :=
  (paragraph_1719.scope .user .effect .«成交价可作有效货值» s,
   paragraph_1337.scope .user .effect .«成交价可作有效货值» s r)

theorem paymentWindow (paid returned : Nat) :
    value (priceLog (inTime paid returned) .yes .no .no .yes) = (.yes, .yes) ↔
    paid ≤ returned ∧ returned ≤ paid + 180 := by
  unfold inTime
  split
  · exact iff_of_true (by decide +kernel) (by assumption)
  · exact iff_of_false (by decide +kernel) (by assumption)

theorem priceControls :
    value (priceLog (inTime 20 200) .yes .no .no .yes) = (.yes, .yes) ∧
    value (priceLog (inTime 20 201) .yes .no .no .yes) = (.no, .no) ∧
    value (priceLog (inTime 20 19) .yes .no .no .yes) = (.no, .no) ∧
    value (priceLog .yes .no .yes .no .yes) = (.no, .yes) ∧
    value (priceLog .yes .yes .no .no .unknown) = (.unknown, .unknown) ∧
    value (priceLog .yes .yes .yes .yes .yes) = (.no, .no) ∧
    value (priceLog .yes .yes .yes .yes .yes) .excludePlatformProof = (.no, .yes) := by
  decide +kernel

/-- In a complete record, after the first scan, with a known due date,
    compare elapsed whole days, treating 'after' as a strict threshold. -/
def transit (stale overdue : Nat) (signed disproved : Truth) : Evidence
  | .«首条物流后节点停更四天» => if 4 ≤ stale then .yes else .no
  | .«首条物流后节点停更十四天» => if 14 ≤ stale then .yes else .no
  | .«应签收时效加三天后仍无签收信息» =>
    if 3 < overdue then invert signed else .no
  | .«应签收时效加七天后仍无签收信息» =>
    if 7 < overdue then invert signed else .no
  | .«双方核实未实际丢失» => disproved
  | _ => .unknown

def presumed (s : Evidence) (r : Reading := .eitherDelay) :=
  (paragraph_7855.scope .provider .effect .«视为丢失» s r,
   paragraph_6092.scope .provider .effect .«视为丢失» s r)

theorem delayControls :
    presumed (transit 3 3 .no .no) = (.no, .no) ∧
    presumed (transit 4 3 .no .no) = (.yes, .no) ∧
    presumed (transit 4 3 .no .no) .combinedDelay = (.no, .no) ∧
    presumed (transit 3 4 .no .no) = (.yes, .no) ∧
    presumed (transit 4 7 .no .no) = (.yes, .no) ∧
    presumed (transit 4 8 .no .no) = (.yes, .yes) ∧
    presumed (transit 13 0 .no .no) = (.yes, .no) ∧
    presumed (transit 14 0 .no .no) = (.yes, .yes) ∧
    presumed (transit 14 8 .no .no) .combinedDelay = (.yes, .yes) ∧
    presumed (transit 14 8 .no .unknown) = (.unknown, .unknown) ∧
    presumed (transit 14 8 .no .yes) = (.no, .no) := by decide +kernel

theorem earlier (stale overdue : Nat) :
    let p := presumed (transit stale overdue .no .no)
    (p = (.yes, .no) ↔ (4 ≤ stale ∨ 3 < overdue) ∧ stale < 14 ∧ overdue ≤ 7) ∧
    (p.2 = .yes → p.1 = .yes) := by
  change (presumed (transit stale overdue .no .no) = (.yes, .no) ↔ _) ∧
    ((presumed (transit stale overdue .no .no)).2 = .yes →
     (presumed (transit stale overdue .no .no)).1 = .yes)
  have step : ∀ a b c d : Truth,
      let s : Evidence := fun
        | .«首条物流后节点停更四天» => a
        | .«首条物流后节点停更十四天» => b
        | .«应签收时效加三天后仍无签收信息» => c
        | .«应签收时效加七天后仍无签收信息» => d
        | .«双方核实未实际丢失» => .no
        | _ => .unknown
      presumed s = (either a c, either b d) := by
    intro a b c d
    cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel
  have h : presumed (transit stale overdue .no .no) =
      (either (if 4 ≤ stale then .yes else .no) (if 3 < overdue then .yes else .no),
       either (if 14 ≤ stale then .yes else .no) (if 7 < overdue then .yes else .no)) :=
    step _ _ _ _
  rw [h]
  split <;> split <;> split <;> split <;> simp [either] <;> omega

/-- Eligibility is an input. These are bounds on full, uninsured loss with
    insufficient value evidence, never actual awards or net receipts. -/
def unsupported (fee : Nat) (s : Evidence) (r : Reading) :=
  let a := paragraph_8004.scope .user .claim .«整件按最多十倍运费且最高六百元赔» s r
  let b := paragraph_6242.scope .user .claim .«整件按最多三倍运费且最高三百元赔» s r
  (if a = .yes then some (min (10 * fee) 600) else none,
   if b = .yes then some (min (3 * fee) 300) else none)

def ordinary := observe [.«系统在线下单», .«线上与线下面单一致», .«整件丢失»]
  [.«保价», .«能证明有效货值», .«淘系逆向件»]

theorem freightGap (fee : Nat) :
    let p := unsupported fee ordinary .ordinaryUnproven
    p = (some (min (10 * fee) 600), some (min (3 * fee) 300)) ∧
    ((p.2.getD 0 < p.1.getD 0) ↔ 0 < fee) ∧
    (p.1.getD 0 ≤ p.2.getD 0 + 420) ∧
    (p.1.getD 0 = p.2.getD 0 + 420 ↔ fee = 60) := by
  constructor
  · rfl
  change (min (3 * fee) 300 < min (10 * fee) 600 ↔ 0 < fee) ∧
    min (10 * fee) 600 ≤ min (3 * fee) 300 + 420 ∧
    (min (10 * fee) 600 = min (3 * fee) 300 + 420 ↔ fee = 60)
  omega

theorem ceilings :
    let reverse := observe [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«淘系逆向件»]
      [.«保价», .«能证明有效货值»]
    let part := observe [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»]
      [.«保价», .«能证明有效货值», .«淘系逆向件»]
    unsupported 60 ordinary .allUnproven = (some 600, some 180) ∧
    unsupported 60 reverse .allUnproven = (some 600, some 180) ∧
    unsupported 60 reverse .ordinaryUnproven = (none, none) ∧
    unsupported 60 (observe [] []) .allUnproven = (none, none) ∧
    paragraph_8204.scope .user .claim .«少件按十倍运费赔且最高六百元» part .ordinaryUnproven = .yes ∧
    paragraph_6439.scope .user .claim .«少件按三倍运费赔且最高三百元» part .ordinaryUnproven = .yes := by
  decide +kernel

theorem valueOrDamage :
    let s := observe [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«能证明有效货值»]
      [.«保价», .«淘系逆向件»]
    let t := observe [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«能证明有效货值»]
      [.«保价», .«影响主要功能»]
    paragraph_8004.scope .user .claim .«按整件有效货值赔且最高六百元» s = .yes ∧
    paragraph_6242.scope .user .claim .«按整件有效货值赔且最高三百元» s = .yes ∧
    paragraph_7632.scope .provider .duty .«按有效货值两成赔且最高三百元» t = .yes ∧
    paragraph_5872.scope .provider .duty .«按有效货值两成赔且最高三百元» t = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.CainiaoValue
