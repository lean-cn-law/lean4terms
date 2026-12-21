import Lean4Terms.Domains.Terms.Agreement

/- Each experiment changes a single rule in a local copy of its clause or
   changes one decision made from that clause. No change to the corpus. -/
namespace Lean4Terms.Mutations
open Lean4Terms.Agreements

inductive Change where
  | swap | negate | modality
  | exceptionAt (i : Nat) | conditionAt (i : Nat) | connect
  | cutoff | complement | reverseOrder | assumeYes | assumeNo
  deriving DecidableEq

inductive Consequence where
  | none | fee (percent : Nat) | special | general
  deriving DecidableEq

structure Answer where
  scope : Truth
  mirror : Truth
  consequence : Consequence
  deriving DecidableEq

def rate : Action → Option Nat
  | .«手续费三成» => some 30
  | .«手续费五成» => some 50
  | .«手续费八成» => some 80
  | _ => none

def cutoffDay : Action → Option Nat
  | .«永久注销» => some 7
  | .«视为撤回注销申请» => some 14
  | _ => none

def retype : Force → Option Force
  | .power | .possibility | .permission => some .duty
  | .duty => some .permission
  | _ => none

def changes (r : Rule) : List Change :=
  let g := r.gate
  (if r.actor != r.counterpart then [.swap] else []) ++
  (if r.force == .ban || r.force == .permission then [.negate] else []) ++
  (if (retype r.force).isSome then [.modality] else []) ++
  ((List.range g.excluded.length).map Change.exceptionAt) ++
  ((List.range g.required.length).map Change.conditionAt) ++
  (if (g.required.length ≥ 2 && g.alternatives.isEmpty) || g.alternatives.length ≥ 2
   then [.connect] else []) ++
  (if (cutoffDay r.action).isSome then [.cutoff] else []) ++
  (if (rate r.action).isSome then [.complement] else []) ++
  (if r.force == .priority && !r.takesPriority.isEmpty then [.reverseOrder] else []) ++
  [.assumeYes, .assumeNo]

def edit (r : Rule) (change : Change) : Rule :=
  let g := r.gate
  match change with
  | .swap => { r with actor := r.counterpart, counterpart := r.actor }
  | .negate => { r with force := if r.force == .permission then .ban else .permission }
  | .modality => { r with force := (retype r.force).getD r.force }
  | .exceptionAt i => { r with gate := { g with excluded := g.excluded.eraseIdx i } }
  | .conditionAt i => { r with gate := { g with required := g.required.eraseIdx i } }
  | .connect =>
    if g.alternatives.isEmpty then
      { r with gate := { g with required := [], alternatives := g.required } }
    else
      { r with gate := { g with required := g.required ++ g.alternatives, alternatives := [] } }
  | _ => r

/-- The input order belongs to the unmodified gate, including for a deleted fact. -/
def evidenceFor (r : Rule) (inputs : List Truth) : Evidence := fun f =>
  let keys := r.gate.required ++ r.gate.excluded ++ r.gate.alternatives
  match keys.idxOf? f with
  | some i => inputs[i]?.getD .unknown
  | none => .unknown

def query (c : Clause) (r : Rule) (s : Evidence) (verified : Truth) : Truth :=
  if r.force == .priority then
    c.preference r.action s ⟨c.start, r.takesPriority.headD "", "synthetic", verified⟩
      r.reading r.actor
  else
    c.scope r.actor r.force r.action s r.reading r.way (some r.counterpart)

def observeRule (c : Clause) (r : Rule) (mirror : Option Rule) (s : Evidence)
    (verified : Truth) (change : Option Change) : Answer :=
  let raw := query c r s verified
  let value := match raw, change with
    | .unknown, some .assumeYes => Truth.yes
    | .unknown, some .assumeNo => Truth.no
    | _, _ => raw
  let other := match mirror with
    | some target => query c target s verified
    | none => Truth.unknown
  let detail := match value, rate r.action with
    | .yes, some n => Consequence.fee (if change == some .complement then 100 - n else n)
    | .yes, none =>
      if r.force != .priority then .none
      else if change == some .reverseOrder then .general else .special
    | _, _ => .none
  ⟨value, other, detail⟩

def changeClause (c : Clause) (i : Nat) (op : Change) : Clause :=
  { c with rules := c.rules.modify i (fun r => edit r op) }

def experiment (c : Clause) (i : Nat) (op : Change) (inputs : List Truth) :
    Option (Answer × Answer) := do
  let r ← c.rules[i]?
  let next := edit r op
  let changed := changeClause c i op
  let mirror := match op with
    | .swap | .negate | .modality => some next
    | _ => none
  let s := evidenceFor r inputs
  let binding := inputs.getLast?.getD .unknown
  return (observeRule c r mirror s binding none, observeRule changed r mirror s binding (some op))

/-- Compare the joint decision itself. Only one endpoint changes at a time. -/
def boundary (onDay : Nat → Truth) (mismatch : Truth → Truth → Truth)
    (c : Clause) (i day : Nat) : Option (Truth × Truth) := do
  let r ← c.rules[i]?
  let limit ← cutoffDay r.action
  let short := if limit = 7 then day < 7 else day ≤ 7
  let long := if limit = 14 then day < 14 else day ≤ 14
  return (onDay day, mismatch (if short then .yes else .no) (if long then .yes else .no))

end Lean4Terms.Mutations
