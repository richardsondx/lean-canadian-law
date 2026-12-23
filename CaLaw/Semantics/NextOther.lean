import CaLaw.Rules

/-! Local disposition on supplied findings. Each premise includes its
internal alternatives. Only explicit defeaters count against the local
reading. Neither upstream findings nor amounts are inferred here. -/
namespace CaLaw.Semantics.NextOther
open CaLaw.Rules

structure Findings (α : Type) where
  facts : α
  actorInScope : String → Bool
  premise : String → Bool
  defeats : String → Bool
  performed : String → Bool
  invoked : String → Bool
  candidate : String → Bool
  incident : String → Bool

def disposition {α : Type} (r : Rule) (x : Findings α) : Bool :=
  if !(x.actorInScope r.actor) then false
  else if r.conditions.any (fun label => !(x.premise label)) then false
  else if r.overrides.any (fun edge => match edge.kind with
    | .subjectTo | .exception => x.defeats edge.target
    | _ => false) then false
  else match r.kind with
  | .duty => !(x.performed r.statement)
  | .prohibition => x.performed r.statement
  | .permission | .power => x.invoked r.statement
  | .penalty => x.incident r.statement
  | _ => x.candidate r.statement

end CaLaw.Semantics.NextOther
