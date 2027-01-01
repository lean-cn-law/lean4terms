import Std

/-! One buyer, account, sale and performance. A unit can be a ticket or a whole order.
The clock and order checks are external. A negative answer only closes this channel. -/
namespace Ticket

structure Ledger where
  issued : Nat
  cutoff : Option Nat
  paid : List Nat
  deriving DecidableEq

def empty : Ledger := ⟨0, none, []⟩

def buy (s : Ledger) (n : Nat) : Ledger := { s with issued := s.issued + n }

def limit (s : Ledger) := s.cutoff.getD s.issued

def eligible (s : Ledger) (i : Nat) (gate : Bool) :=
  gate && decide (i < s.issued) && !(s.paid.contains i)

def once (s : Ledger) (i : Nat) (gate : Bool) :=
  eligible s i gate && s.paid.isEmpty

def cohort (s : Ledger) (i : Nat) (gate : Bool) :=
  eligible s i gate && decide (i < limit s)

def settle (s : Ledger) (i : Nat) : Ledger :=
  ⟨s.issued, some (limit s), i :: s.paid⟩

def request (s : Ledger) (i : Nat) (gate : Bool) :=
  if cohort s i gate then settle s i else s

def together := request (buy empty 2) 0 true
def later := buy (request (buy empty 1) 0 true) 1

theorem twoPaths :
    together.paid = [0] ∧ later.paid = [0] ∧
    once together 1 true = false ∧ cohort together 1 true = true ∧
    cohort later 1 true = false ∧ cohort together 0 true = false := by decide

/-- Even the complete list of paid identifiers and issue count can lose the distinction. -/
theorem missingOrder (f : Nat → List Nat → Nat → Bool) :
    ¬ (f together.issued together.paid 1 = cohort together 1 true ∧
       f later.issued later.paid 1 = cohort later 1 true) := by
  change ¬ (f 2 [0] 1 = true ∧ f 2 [0] 1 = false)
  simp

def channel (inTime wholeOnly complete : Bool) := inTime && (!wholeOnly || complete)

theorem controls :
    request (buy empty 1) 0 (channel true true false) = buy empty 1 ∧
    cohort together 1 (channel true true false) = false ∧
    cohort (buy empty 1) 0 (channel true true true) = true ∧
    cohort together 1 (channel false false true) = false ∧
    request empty 0 true = empty ∧ request (buy empty 2) 0 false = buy empty 2 := by decide

theorem denial (s : Ledger) (i : Nat) (g : Bool) (h : eligible s i g = false) :
    request s i g = s := by simp [request, cohort, h]

/-- Reachable ledgers, including failed requests and empty batches. -/
inductive Reach : Ledger → Prop where
  | start : Reach empty
  | issue {s} (h : Reach s) (n : Nat) : Reach (buy s n)
  | ask {s} (h : Reach s) (i : Nat) (g : Bool) : Reach (request s i g)

theorem witnesses : Reach together ∧ Reach later :=
  ⟨.ask (.issue .start 2) 0 true, .issue (.ask (.issue .start 1) 0 true) 1⟩

theorem sound {s : Ledger} (h : Reach s) :
    limit s ≤ s.issued ∧ s.paid.Nodup ∧ (∀ i ∈ s.paid, i < limit s) := by
  induction h with
  | start => simp [empty, limit]
  | @issue s _ n ih =>
    have inc : limit s ≤ limit (buy s n) ∧ limit (buy s n) ≤ (buy s n).issued := by
      have b := ih.1
      unfold limit at *
      cases e : s.cutoff <;> simp [buy, e] at * <;> omega
    exact ⟨inc.2, ih.2.1, fun i hi ↦ Nat.lt_of_lt_of_le (ih.2.2 i hi) inc.1⟩
  | @ask s _ i g ih =>
    unfold request
    split
    · rename_i ok
      simp [cohort, eligible] at ok
      have bound : limit (settle s i) = limit s := rfl
      rw [bound]
      exact ⟨ih.1, List.nodup_cons.mpr ⟨ok.1.2, ih.2.1⟩, by
        simpa [settle] using And.intro ok.2 ih.2.2⟩
    · exact ih

inductive Event where
  | issue (count : Nat)
  | ask (id : Nat) (gate : Bool)

def step (s : Ledger) : Event → Ledger
  | .issue n => buy s n
  | .ask i g => request s i g

/-- Any intervening purchases and decisions leave the first boundary unchanged. -/
theorem frozen (events : List Event) (s : Ledger) (k : Nat) (h : s.cutoff = some k) :
    (events.foldl step s).cutoff = some k := by
  induction events generalizing s with
  | nil => exact h
  | cons e es ih =>
    apply ih
    cases e with
    | issue => exact h
    | ask i g =>
      simp only [step, request]
      split <;> simp [settle, limit, h]

theorem boundary (s : Ledger) (i : Nat) (g : Bool) (ok : cohort s i g = true)
    (events : List Event) (j : Nat) (gate : Bool) :
    let t := events.foldl step (request s i g)
    cohort t j gate = true ↔ eligible t j gate = true ∧ j < limit s := by
  have h : (request s i g).cutoff = some (limit s) := by simp [request, ok, settle]
  simp [cohort, limit, frozen events _ _ h]

/-- A different successful refund cannot change a live unit's decision at the same gate. -/
theorem independent (s : Ledger) (i j : Nat) (g b : Bool) (ne : i ≠ j) :
    cohort (request s i g) j b = cohort s j b := by
  unfold request
  split
  · have keep : (settle s i).paid.contains j = s.paid.contains j := by
      apply Bool.eq_iff_iff.mpr
      simp [settle, Ne.symm ne]
    unfold cohort eligible
    rw [keep]
    rfl
  · rfl

theorem first (s : Ledger) (i : Nat) (g : Bool)
    (fresh : s.cutoff = none) (unpaid : s.paid = []) :
    once s i g = cohort s i g := by
  simp [once, cohort, eligible, limit, fresh, unpaid]

/-- A rolling cutoff (resetting at each successful refund) reopens a later purchase. -/
theorem rollingLeak :
    let t := buy together 1
    let u := request t 1 true
    cohort t 1 true = true ∧ cohort u 2 true = false ∧
      cohort { u with cutoff := some t.issued } 2 true = true := by decide

/-! Two candidate boundaries. Only purchases can interleave with the first decision here.
An accepted application records the unit and eligibility at receipt. Other refunds queue.
Each queued request must be checked against the updated ledger before it can settle. -/

inductive Boundary where
  | filing
  | success
  deriving DecidableEq

def resolve (mode : Boundary) (s : Ledger) (i : Nat) (gate : Bool)
    (added : Nat) (approved : Bool) : Ledger :=
  if approved && cohort s i gate then
    match mode with
    | .filing => buy (settle s i) added
    | .success => settle (buy s added) i
  else buy s added

theorem rollback (mode : Boundary) (s : Ledger) (i added : Nat) (gate approved : Bool)
    (h : approved = false ∨ cohort s i gate = false) :
    resolve mode s i gate added approved = buy s added := by
  rcases h with ha | he <;> simp [resolve, *]

/-- Both outcomes are realizable as histories of the original serial model. -/
theorem serial {s : Ledger} (h : Reach s) (mode : Boundary) (i n : Nat) (g ok : Bool) :
    Reach (resolve mode s i g n ok) := by
  unfold resolve
  split
  · rename_i admitted
    have a := (Bool.and_eq_true_iff.mp admitted).2
    cases mode with
    | filing =>
      have r := Reach.issue (Reach.ask h i g) n
      simpa [request, a] using r
    | success =>
      have b : cohort (buy s n) i g = true := by
        have le : limit s ≤ limit (buy s n) := by
          unfold limit
          cases e : s.cutoff <;> simp [buy, e]
        simp [cohort, eligible] at a ⊢
        exact ⟨⟨⟨a.1.1.1, Nat.lt_of_lt_of_le a.1.1.2 (Nat.le_add_right _ _)⟩,
                a.1.2⟩, Nat.lt_of_lt_of_le a.2 le⟩
      have r := Reach.ask (Reach.issue h n) i g
      simpa [request, b] using r
  · exact .issue h n

/-- A later approval cannot reset an existing boundary, including during a new sale. -/
theorem locked (s : Ledger) (i n k : Nat) (g ok : Bool) (h : s.cutoff = some k) :
    resolve .success s i g n ok = resolve .filing s i g n ok ∧
    (resolve .filing s i g n ok).cutoff = some k := by
  simp [resolve]
  split <;> simp [settle, limit, buy, h]

/-- Exactly which units change eligibility when waiting until first success, from a fresh batch.
The pending request was valid, no other refunds settle before it, and the new unit
must still pass its own gate. -/
theorem interval (old i n j : Nat) (live : Bool) (hi : i < old) :
    let before := buy empty old
    let a := resolve .filing before i true n true
    let b := resolve .success before i true n true
    (cohort a j live ≠ cohort b j live ↔ live = true ∧ old ≤ j ∧ j < old + n) ∧
    (cohort a j live = true → cohort b j live = true) := by
  simp [resolve, buy, settle, empty, cohort, eligible, limit, hi]
  cases live <;> simp
  constructor
  · rw [Bool.eq_iff_iff]
    simp
    omega
  · omega

/-- A single cutoff applies to all live queries. Ticket zero was the only refund. -/
def joint (k : Nat) (gate : Nat → Bool) (i : Nat) := gate i && decide (i < k)

/-- Every consistent pair of counts has a serialized witness, including purchases
during the first review and purchases after payment. -/
theorem jointHistory (mode : Boundary) (filed paid n : Nat)
    (hf : 0 < filed) (hp : filed ≤ paid) (hn : paid ≤ n) :
    let k := match mode with | .filing => filed | .success => paid
    let t := buy (resolve mode (buy empty filed) 0 true (paid - filed) true) (n - paid)
    Reach t ∧ t = ⟨n, some k, [0]⟩ := by
  refine ⟨.issue (serial (.issue .start filed) mode 0 _ true true) _, ?_⟩
  cases mode <;> simp [resolve, buy, settle, limit, cohort, eligible, empty, hf,
    Nat.add_sub_of_le hp, Nat.add_sub_of_le hn]

/-- Exactly the joint answers compatible with the issued count, a single refund
and any additional bounds on the observed cutoff. No per-query choice of history. -/
theorem jointAnswers (n lo hi : Nat) (gate answer : Nat → Bool) :
    (∃ s, Reach s ∧ s.issued = n ∧ s.paid = [0] ∧ lo ≤ limit s ∧ limit s ≤ hi ∧
      ∀ i, 0 < i → i < n → cohort s i (gate i) = answer i) ↔
    ∃ k, 0 < k ∧ k ≤ n ∧ lo ≤ k ∧ k ≤ hi ∧
      ∀ i, 0 < i → i < n → joint k gate i = answer i := by
  constructor
  · rintro ⟨s, hs, rfl, paid, lower, upper, answers⟩
    have valid := sound hs
    refine ⟨limit s, valid.2.2 0 (by simp [paid]), valid.1, lower, upper, ?_⟩
    intro i pos lt
    simpa [cohort, eligible, joint, paid, lt, Nat.ne_of_gt pos] using answers i pos lt
  · rintro ⟨k, pos, le, lower, upper, answers⟩
    have witness := jointHistory .success k k n pos (Nat.le_refl _) le
    have reach : Reach ⟨n, some k, [0]⟩ := witness.2 ▸ witness.1
    refine ⟨_, reach, rfl, rfl, lower, upper, ?_⟩
    intro i live lt
    rw [← answers i live lt]
    simp [cohort, eligible, limit, joint, lt, Nat.ne_of_gt live]
    rfl

/-- Two boundaries are indistinguishable exactly when no ticket between them
passes its own gate. With all gates open, every distinct cutoff changes the vector. -/
theorem sameAnswers (n a b : Nat) (gate : Nat → Bool)
    (ha : 0 < a) (hab : a ≤ b) (hb : b ≤ n) :
    (∀ i, 0 < i → i < n → joint a gate i = joint b gate i) ↔
    ∀ i, a ≤ i → i < b → gate i = false := by
  constructor
  · intro eq i left right
    simpa [joint, Nat.not_lt.mpr left, right] using (eq i (by omega) (by omega)).symm
  · intro closed i _ _
    by_cases left : i < a
    · simp [joint, left, Nat.lt_of_lt_of_le left hab]
    by_cases right : i < b
    · simp [joint, closed i (by omega) right]
    simp [joint, left, right]

theorem queued :
    let s := buy empty 2
    let fail := resolve .filing s 0 true 1 false
    let a := resolve .filing s 0 true 1 true
    let b := resolve .success s 0 true 1 true
    Reach s ∧ cohort fail 0 true = true ∧
    cohort a 1 true = true ∧ cohort b 1 true = true ∧
    cohort a 2 true = false ∧ cohort b 2 true = true ∧
    cohort b 3 true = false ∧
    resolve .success b 0 true 1 true = buy b 1 := by
  exact ⟨.issue .start 2, by decide⟩

/-! Compare the minute slots printed for Wanzhou with a hypothetical 48-hour
purchase clock. Minutes are local, nonnegative offsets from the presale opening.
These tests do not decide refund entitlement or the effect of an appeal. -/

inductive Slot where
  | verify
  | wholeOrder
  | contact
  | free
  | charged
  | closed
  deriving DecidableEq, Repr

def wanzhou (minute : Option Nat) (whole service : Option Bool) : Slot :=
  match minute, whole with
  | _, some false => .wholeOrder
  | some t, some true =>
    if t < 2880 then
      match service with
      | some true => .free
      | some false => .contact
      | none => .verify
    else if t < 17280 then .charged else .closed
  | _, _ => .verify

theorem clocks (b t : Nat) (ordered : b ≤ t) :
    (t - b < 2880 ∧ wanzhou (some t) (some true) (some true) = .charged) ↔
      2880 ≤ t ∧ t < min (b + 2880) 17280 := by
  simp only [wanzhou]
  split <;> simp <;> omega

theorem slots :
    let full := some true
    let absent := some false
    wanzhou (some 2879) full full = .free ∧ wanzhou (some 2880) full full = .charged ∧
    wanzhou (some 17279) full none = .charged ∧ wanzhou (some 17280) full full = .closed ∧
    wanzhou (some 1482) full absent = .contact ∧ wanzhou (some 1482) absent full = .wholeOrder ∧
    wanzhou (some 2922) full full = .charged ∧ 2922 - 1482 < 2880 ∧
    wanzhou none full full = .verify ∧ wanzhou (some 0) full none = .verify := by decide

/-- Candidate triage. The original channel, evidence of a material omission and
a detected same-person cross-channel match are independent questions. A hold
does not erase a request. No double sale, fee or merits are decided here. -/
inductive Route where
  | verify
  | ordinary
  | other
  | disclosure
  | duplicate
  | both
  deriving DecidableEq, Repr

def triage (ordinary omission duplicate : Option Bool) : Route :=
  match omission, duplicate with
  | some true, some true => .both
  | some true, some false => .disclosure
  | some false, some true => .duplicate
  | some false, some false =>
    match ordinary with
    | some true => .ordinary
    | some false => .other
    | none => .verify
  | _, _ => .verify

theorem ordinaryOnly (g m d : Option Bool) :
    triage g m d = .ordinary ↔ g = some true ∧ m = some false ∧ d = some false := by
  unfold triage
  split <;> simp_all <;> grind

theorem independentReview (g : Option Bool) :
    triage g (some true) (some false) = .disclosure ∧
    triage g (some false) (some true) = .duplicate ∧
    triage g (some true) (some true) = .both ∧
    triage g none (some true) = .verify ∧
    triage g (some false) none = .verify := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem appeal :
    let no := some false
    let yes := some true
    triage no yes no = .disclosure ∧ triage no no no = .other ∧
    triage yes no yes = .duplicate ∧ triage yes no no = .ordinary ∧
    triage none no no = .verify ∧ triage yes none no = .verify := by decide

/-- Proposed only for the ordinary free channel. Use the independently verified
receipt slot, even after a review. Other remedies have separate decisions. -/
def process (mode : Boundary) (s : Ledger) (i added : Nat)
    (recorded omission duplicate : Option Bool) : Ledger :=
  resolve mode s i (triage recorded omission duplicate == .ordinary) added true

theorem noConsumption (mode : Boundary) (s : Ledger) (i n : Nat) (g m d : Option Bool)
    (hold : triage g m d ≠ .ordinary) : process mode s i n g m d = buy s n := by
  apply rollback
  right
  simp [cohort, eligible, hold]

/-- Clearing a disputed match after a free window ends. Reusing the receipt
reopens only the original unit here. Charging at the later slot would differ. -/
theorem delayedReview :
    let freeAt := fun t => some (wanzhou (some t) (some true) (some true) == .free)
    let s := buy empty 1
    let pending := process .filing s 0 1 (freeAt 2879) (some false) none
    let cleared := process .filing s 0 1 (freeAt 2879) (some false) (some false)
    let late := process .filing s 0 1 (freeAt 2880) (some false) (some false)
    pending = buy s 1 ∧ late = pending ∧ cleared.paid = [0] ∧
    cohort cleared 1 true = false ∧
    process .filing cleared 0 0 (freeAt 2879) (some false) (some false) = cleared := by decide

/-! Amounts in fen for the same unit and beneficiary. A new target must already
be justified independently. No handling fee is inferred from a short payment. -/

def fee (base percent : Nat) := base * percent / 100

def afterFee (base percent : Nat) := base - fee base percent

/-- A missing receipt or an inconsistent ledger requires review. Zero means settled. -/
def supplement (target credited : Option Nat) : Option Nat :=
  match target, credited with
  | some due, some seen => if seen ≤ due then some (due - seen) else none
  | _, _ => none

theorem exactBalance (target credited : Option Nat) (x : Nat) :
    supplement target credited = some x ↔
      ∃ seen, credited = some seen ∧ target = some (seen + x) := by
  cases target <;> cases credited <;> simp [supplement]
  omega

theorem paidOnce (due seen : Nat) (h : seen ≤ due) :
    let delta := due - seen
    supplement (some due) (some seen) = some delta ∧
    supplement (some due) (some (seen + delta)) = some 0 ∧
    (due < seen + delta + delta ↔ seen < due) := by
  simp [supplement, h]
  omega

/-- If review later justifies a full refund, which fee base was used affects
the remaining balance. Three fen need not change a 30% fee. -/
theorem differentBase (paid face : Nat) (h : paid + 4 ≤ face) (fits : fee face 30 ≤ paid) :
    supplement (some paid) (some (paid - fee paid 30)) = some (fee paid 30) ∧
    supplement (some paid) (some (paid - fee face 30)) = some (fee face 30) ∧
    fee paid 30 < fee face 30 ∧ fee 10003 30 = fee 10000 30 := by
  simp [exactBalance]
  unfold fee at *
  omega

/-- Rounding down the fee and rounding down the refund give distinct answers
exactly when one fifth is not an integer number of fen. -/
theorem rounding (price : Nat) :
    afterFee price 20 = price * 80 / 100 + (if price % 5 = 0 then 0 else 1) := by
  unfold afterFee fee
  have residues : price % 5 = 0 ∨ price % 5 = 1 ∨ price % 5 = 2 ∨
      price % 5 = 3 ∨ price % 5 = 4 := by omega
  rcases residues with h | h | h | h | h <;> simp [h] <;> omega

theorem examples :
    supplement (some 10000) (some 8000) = some 2000 ∧
    afterFee 10000 80 = 2000 ∧
    supplement (some 316000) (some 189600) = some 126400 ∧
    supplement (some 189600) (some 189600) = some 0 ∧
    200000 + 4 ≤ 256000 ∧ fee 256000 30 ≤ 200000 ∧
    fee 256000 30 = 76800 ∧
    fee 200000 30 = 60000 ∧
    afterFee 10001 20 = 8001 ∧
    supplement (some 10000) none = none ∧ supplement none (some 0) = none ∧
    supplement (some 2000) (some 8000) = none := by decide

end Ticket
