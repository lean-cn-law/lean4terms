import Lean
import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Mutations

/- Elaborate a proposition, never a proof. Expand the named analysis helpers
    in the registered statement, then replace only the designated clause.
    The original theorem remains untouched. Lean must check the new proposition
    or its negation, including every other conjunct of the old statement. -/
open Lean Elab Term in
elab "retest% " original:ident " at " ref:ident " with " replacement:term : term => do
  let name ← realizeGlobalConstNoOverloadWithInfo original
  let .thmInfo info ← getConstInfo name | throwError "expected a theorem"
  let clause ← realizeGlobalConstNoOverloadWithInfo ref
  let target ← Meta.deltaExpand info.type (fun n => (`Lean4Terms.Analysis).isPrefixOf n)
  unless target.getUsedConstants.contains clause do
    throwError "clause absent from statement"
  let value ← elabTermEnsuringType replacement (some (mkConst ``Agreements.Clause))
  return target.replace fun e => if e.isConstOf clause then some value else none

end Lean4Terms.Mutations
