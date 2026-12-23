import CaLaw.Rules

/-! Date selection for block-specific evaluators. Supply ordinal civil days on
one calendar, including the source's actual bounds. No fallback to today's law. -/
namespace CaLaw.Lifts

inductive Version where
  | unknown
  | snapshot (day : Nat)
  | interval (firstDay firstExcludedDay : Nat)
  deriving Repr

inductive Outcome where
  | missingVersion
  | invalidInterval
  | unsupportedDay
  | noGate
  | evaluated (holds : Bool)
  deriving Repr, DecidableEq

/-- Bind the version evidence to the actual rule before running the gate. -/
structure DatedRule where
  rule : CaLaw.Rules.Rule
  version : Version

def Version.run (v : Version) (day : Nat) (test : Unit → Option Bool) : Outcome :=
  let result := fun _ : Unit => match test () with
    | none => Outcome.noGate
    | some b => Outcome.evaluated b
  match v with
  | .unknown => .missingVersion
  | .snapshot d => if day = d then result () else .unsupportedDay
  | .interval lo hi =>
    if hi ≤ lo then .invalidInterval
    else if lo ≤ day ∧ day < hi then result () else .unsupportedDay

def DatedRule.atDay {Facts : Type} (r : DatedRule) (day : Nat)
    (gate : CaLaw.Rules.Rule → Facts → Option Bool) (facts : Facts) : Outcome :=
  r.version.run day fun _ => gate r.rule facts

theorem beforeStart (lo hi d : Nat) (test : Unit → Option Bool)
    (ordered : lo < hi) (early : d < lo) :
    (Version.interval lo hi).run d test = .unsupportedDay := by
  simp [Version.run, Nat.not_le.mpr ordered, Nat.not_le.mpr early]

theorem sunset (lo hi d : Nat) (test : Unit → Option Bool)
    (ordered : lo < hi) (late : hi ≤ d) :
    (Version.interval lo hi).run d test = .unsupportedDay := by
  simp [Version.run, Nat.not_le.mpr ordered, Nat.not_lt.mpr late]

example : (Version.interval 4 5).run 4 (fun _ => some false) = .evaluated false := by decide
example : (Version.interval 5 5).run 5 (fun _ => some true) = .invalidInterval := by decide
example : (Version.snapshot 4).run 5 (fun _ => some true) = .unsupportedDay := by decide
example : (Version.snapshot 4).run 4 (fun _ => none) = .noGate := by decide
example : Version.unknown.run 4 (fun _ => some true) = .missingVersion := by decide

end CaLaw.Lifts
