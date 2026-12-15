import Lean
import CaLaw.Semantics.HomicideScenarios

open Lean CaLaw.Semantics CaLaw.Semantics.Scenarios

deriving instance FromJson, ToJson for Evidence, Observations, Determinations, Issue, Scenario
deriving instance ToJson for Kind, Outcome, Problem, Comparison

def parsePolicy : String → Except String Policy
  | "compare" => .ok .compareOnly
  | "english" => .ok .englishHypothesis
  | "french" => .ok .frenchHypothesis
  | "shared" => .ok .sharedException
  | "lenity-after-review" => .ok (.residualLenity true)
  | _ => .error "Expected compare, english, french, shared or lenity-after-review"

def evaluate (p : Policy) (s : Scenario) : Json × Bool :=
  match analyze p s with
  | .error err => (Json.mkObj [("input", toJson s), ("invalid", toJson err)], false)
  | .ok r =>
    let changes := r.changes.map fun (i, t, c) => Json.mkObj [
      ("issue", toJson i), ("contested", toJson (s.contested.contains i)),
      ("alternative", toJson t), ("result", toJson c)]
    (Json.mkObj [("input", toJson s), ("baseline", toJson r.baseline),
      ("readingsDiffer", toJson (decide (r.baseline.en ≠ r.baseline.fr))),
      ("changes", toJson changes)], true)

def main (args : List String) : IO UInt32 := do
  let [file, policy] := args | throw (IO.userError "Expected a scenarios JSON path and a policy")
  let p ← IO.ofExcept (parsePolicy policy)
  let json ← IO.ofExcept (Json.parse (← IO.FS.readFile file))
  let scenarios : List Scenario ← IO.ofExcept (fromJson? json)
  if scenarios.isEmpty then throw (IO.userError "Supply at least one scenario")
  let results := scenarios.map (evaluate p)
  IO.println (Json.mkObj [("policy", toJson policy), ("reports", toJson (results.map Prod.fst))]).pretty
  return if results.all Prod.snd then 0 else 1
