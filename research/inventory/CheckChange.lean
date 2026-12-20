import Lean4Terms.Domains.Terms.Probe

namespace Lean4Terms.Agreements.Probe

/-- A finite set of masks, encoded with one bit per mask. -/
def maskBits : List Nat → Nat
  | [] => 0
  | m :: ms => (1 <<< m) ||| maskBits ms

theorem maskBits_spec (ms : List Nat) (m : Nat) :
    (maskBits ms).testBit m = ms.contains m := by
  induction ms with
  | nil => simp [maskBits]
  | cons x xs ih =>
    simp [maskBits, Nat.testBit_or, Nat.shiftLeft_eq, Nat.testBit_two_pow,
      ih, eq_comm]

def unionBits (hits : List (List Nat)) : List Nat → Nat
  | [] => 0
  | i :: is => maskBits (hits[i]?.getD []) ||| unionBits hits is

theorem unionBits_spec (hits : List (List Nat)) (ids : List Nat) (m : Nat) :
    (unionBits hits ids).testBit m = supports hits ids m := by
  unfold supports
  induction ids with
  | nil => simp [unionBits]
  | cons i is ih => simp [unionBits, Nat.testBit_or, maskBits_spec, ih]

def checkChange (s : Slice) (hits : List (List Nat)) (left right lost gained kept : List Nat) :
    Bool :=
  let masks := List.range (2 ^ s.atoms.length)
  let old := (unionBits hits left).testBit
  let proposed := (unionBits hits right).testBit
  masks.filter (fun m ↦ old m && !proposed m) == lost &&
    masks.filter (fun m ↦ !old m && proposed m) == gained &&
    masks.filter (fun m ↦ old m && proposed m) == kept

theorem change_eq : change = checkChange := by
  funext s hits left right lost gained kept
  simp only [change, checkChange, unionBits_spec]

end Lean4Terms.Agreements.Probe
