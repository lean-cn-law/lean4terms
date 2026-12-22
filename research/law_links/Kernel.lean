import CnLaw.Kernel.LawSource
import CnLaw.Kernel.TimePeriod
import CnLaw.Kernel.Allocation

/-!
Isolated checks against the pinned Kernel. No contract or statutory interpretation is imported.
The caller supplies real Sec declarations separately, after checking their Git blobs.
-/
namespace Lean4Terms.KernelPilot
open CnLaw

def locate (s : Sec) (p : Nat) : Loc :=
  if p = 0 then ⟨s, "", none⟩ else ⟨s, toString p, some (p - 1)⟩

/-- An address can be valid without a verified text snapshot. -/
def agrees (s : Sec) (law title key : String) (a p : Nat) (hash : Option String) : Bool :=
  let loc := locate s p
  let path := if p = 0 then [] else [p]
  let obtainDigest := fun id => if id == law then hash else none
  let pinned := TextPosition.ofLoc? obtainDigest loc
  let ref : LawSource.Provision := match hash with
    | some _ =>
      (LawSource.SourceText.inEdition ⟨law, key⟩ (.ordinary a) (toString p) "").provision
    | none => ⟨.pending law title, key, .ordinary a, toString p⟩
  let addr : ProvisionAddr := ⟨law, ref.article, path⟩
  !ref.edition.isEmpty && s.lawId == law && s.articleId == ref.article && loc.inForce &&
    loc.structuralPath? == some path && s.hasPath path &&
    pinned == TextPosition.ofPath? obtainDigest s path &&
    match hash, pinned with
    | some h, some pos =>
      let source : LawSource.PositionedSource := ⟨pos, ⟨ref, ""⟩⟩
      pos.addr == addr && pos.sha256 == h && source.addressMatches
    | none, none => true
    | _, _ => false

/-- The two section fragments are used for structural existence only. -/
def pairExists (site target : Sec) (p q : Nat) (h k words : String) : Bool :=
  let hashes := fun id =>
    if id == site.lawId then some h else if id == target.lawId then some k else none
  let siteText : Statute := { (default : Statute) with id := site.lawId, sections := [site] }
  let targetText : Statute := { (default : Statute) with id := target.lawId, sections := [target] }
  let fromSite := TextPosition.ofLoc? hashes (locate site p)
  match fromSite, TextPosition.ofLoc? hashes (locate target q) with
  | some a, some b =>
    let r : PinnedRef := ⟨a, b, words⟩
    !r.words.isEmpty && a.sha256 == h && b.sha256 == k &&
      r.validIn hashes [siteText, targetText]
  | _, _ => false

theorem noDigestNoPin (l : Loc) : TextPosition.ofLoc? (fun _ => none) l = none := by
  unfold TextPosition.ofLoc?
  cases l.structuralPath? <;> rfl

theorem articleIsNotFirst (s : Sec) :
    (locate s 0).structuralPath? ≠ (locate s 1).structuralPath? := by
  have hw : (locate s 0).structuralPath? = some [] := rfl
  rw [hw]
  simp [Loc.structuralPath?, locate]

open TimePeriod

/-- Synthetic local wall time, at minute precision. No inference about a platform's clock. -/
theorem hourWindow :
    addHours ⟨2024, 2, 28⟩ 540 48 = .determined (⟨2024, 3, 1⟩, 540) ∧
    checkDeadline ⟨2024, 2, 28⟩ ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ (some (540, 540)) =
      .determined .timely ∧
    checkDeadline ⟨2024, 2, 28⟩ ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ (some (541, 540)) =
      .determined .expired ∧
    checkDeadline ⟨2024, 2, 28⟩ ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ none =
      .unknown .missingLastDayClock := by decide

open Allocation

/-- Fee rounding and net rounding can differ even at a fixed exact rate. -/
theorem roundingGap :
    let price := ExactRat.ofNat 10001
    let fee := price.divNat 5 (by decide)
    let net := (price.mul (.ofNat 4)).divNat 5 (by decide)
    fee.floor = 2000 ∧ fee.ceil = 2001 ∧ net.floor = 8000 ∧
      10001 - fee.floor = net.floor + 1 := by decide

end Lean4Terms.KernelPilot
