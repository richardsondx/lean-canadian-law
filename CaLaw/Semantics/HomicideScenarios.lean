import CaLaw.Semantics.Criminal

/-! Conditional analysis of s. 222. Inputs are complete hypotheses about one
person and one death. No rule here chooses a credible narrative or a language. -/
namespace CaLaw.Semantics.Scenarios
open CaLaw.Rules

def english (x : SectionCase) := sectionOutcome { x with reading := .broadEvidence }
def french (x : SectionCase) := sectionOutcome { x with reading := .testimonyOnly }

/-- Hypothesized broad EN and narrow FR scopes. The extra evidence must be
the means of procurement, not merely present somewhere in the record. -/
def divergence (x : SectionCase) : Prop :=
  (declaredFacts x.base).causesDeathOfHumanBeing = true ∧
  x.evidence = .otherFalseEvidence ∧
  x.procuredConvictionAndDeathBySentence = true ∧ x.otherBasis = false

theorem divergence_iff (x : SectionCase) :
    divergence x ↔ english x ≠ french x := by
  unfold english french
  rw [outcome_eq, outcome_eq]
  unfold outcomeReference exceptionReference divergence
  cases h : (declaredFacts x.base).causesDeathOfHumanBeing <;>
    cases e : x.evidence <;> cases p : x.procuredConvictionAndDeathBySentence <;>
    cases o : x.otherBasis <;> simp +decide <;> rfl

theorem narrower_exception (x : SectionCase) :
    excluded { x with reading := .testimonyOnly } = true →
    excluded { x with reading := .broadEvidence } = true := by
  rw [exclusion_eq, exclusion_eq]
  unfold exceptionReference
  cases e : x.evidence <;> simp +decide <;> grind

inductive Policy where
  | compareOnly
  | englishHypothesis
  | frenchHypothesis
  | sharedException
  /-- Only for a caller who has assessed context and found genuine residual ambiguity. -/
  | residualLenity (genuineAmbiguity : Bool)
  deriving Repr

/-- Intersection of the two exceptions is the testimony reading by
narrower_exception. On divergence only EN excludes homicide. -/
def resolve (p : Policy) (x : SectionCase) : Option Outcome :=
  if english x = french x then some (english x)
  else match p with
    | .compareOnly | .residualLenity false => none
    | .englishHypothesis | .residualLenity true => some (english x)
    | .frenchHypothesis | .sharedException => some (french x)

theorem contested_iff (x : SectionCase) :
    divergence x ↔ resolve .compareOnly x = none := by
  rw [divergence_iff]
  simp [resolve]

structure Observations where
  humanDied : Bool
  childOrSick : Bool
  evidence : Evidence
  convictionAndDeathBySentence : Bool
  deriving Repr

/-- Supplied counterfactual and mixed questions, including complete findings
on each (5) pathway. They are never inferred from the source label. -/
structure Determinations where
  sameTimeWithoutConduct : Bool
  direct : Bool
  indirect : Bool
  significant : Bool
  unlawfulAct : Bool
  criminalNegligence : Bool
  inducedFatalAct : Bool
  wilfulFright : Bool
  otherBasis : Bool
  deriving Repr

inductive Issue where
  | death | vulnerability | evidence | procurement
  | counterfactual | direct | indirect | significance
  | unlawfulAct | negligence | inducement | fright | otherBasis
  deriving Repr, DecidableEq

structure Scenario where
  theory : String
  source : String
  observations : Observations
  standards : Determinations
  contested : List Issue
  deriving Repr

inductive Problem where
  | missingProvenance | contributionWithoutDeath | significanceWithoutContribution
  | sentenceDeathWithoutDeath | falseProcurementWithoutSentence
  deriving DecidableEq, Repr

/-- Evidence class describes the procurement of this conviction and death.
Ordinary evidence offered at a trial belongs in provenance instead. -/
def validate (s : Scenario) : Option Problem :=
  let f := s.observations
  let d := s.standards
  if s.source.toList.all Char.isWhitespace || s.theory.toList.all Char.isWhitespace then some .missingProvenance
  else if !f.humanDied && (d.direct || d.indirect) then some .contributionWithoutDeath
  else if d.significant && !(d.direct || d.indirect) then some .significanceWithoutContribution
  else if f.convictionAndDeathBySentence && !f.humanDied then some .sentenceDeathWithoutDeath
  else if f.evidence != .noneFalse && !f.convictionAndDeathBySentence then
    some .falseProcurementWithoutSentence
  else none

private def flag (b : Bool) (f : HomicideFact) : List HomicideFact :=
  if b then [f] else []

def toSection (s : Scenario) (reading : Reading) : SectionCase :=
  let f := s.observations
  let d := s.standards
  let cause := caseFromFindings ⟨f.humanDied, d.sameTimeWithoutConduct, d.direct,
    d.indirect, d.significant⟩
  let means := flag d.unlawfulAct .byUnlawfulAct ++
    flag d.criminalNegligence .byCriminalNegligence ++
    flag d.inducedFatalAct .byThreatsFearOrDeceptionCausingSelfAct ++
    flag d.wilfulFright .byWilfullyFrightening ++
    flag f.childOrSick .victimIsChildOrSickPerson
  ⟨⟨cause.facts ++ means⟩, reading, f.evidence, f.convictionAndDeathBySentence, d.otherBasis⟩

structure Comparison where
  en : Outcome
  fr : Outcome
  selected : Option Outcome
  deriving Repr, DecidableEq

def assess (p : Policy) (s : Scenario) : Except Problem Comparison :=
  match validate s with
  | some err => .error err
  | none =>
    let x := toSection s .broadEvidence
    .ok ⟨english x, french x, resolve p x⟩

def admissibleInput (s : Scenario) : Prop :=
  s.source.toList.all Char.isWhitespace = false ∧
  s.theory.toList.all Char.isWhitespace = false ∧
  (s.standards.direct = true ∨ s.standards.indirect = true → s.observations.humanDied = true) ∧
  (s.standards.significant = true → s.standards.direct = true ∨ s.standards.indirect = true) ∧
  (s.observations.convictionAndDeathBySentence = true → s.observations.humanDied = true) ∧
  (s.observations.evidence ≠ .noneFalse → s.observations.convictionAndDeathBySentence = true)

def accepted (s : Scenario) : Bool :=
  match assess .compareOnly s with
  | .ok _ => true
  | .error _ => false

theorem accepted_iff (s : Scenario) : admissibleInput s ↔ accepted s = true := by
  have h : accepted s = true ↔ validate s = none := by
    unfold accepted assess
    cases validate s <;> simp
  rw [h]
  unfold admissibleInput validate
  generalize s.source.toList.all Char.isWhitespace = a
  generalize s.theory.toList.all Char.isWhitespace = b
  dsimp only
  cases s.observations.evidence <;> simp +decide <;> (repeat' split) <;> simp_all <;> grind

theorem invalid_rejected (s : Scenario) (p : Policy) (e : Problem)
    (h : validate s = some e) : assess p s = .error e := by
  simp [assess, h]

theorem valid_significance (s : Scenario) (h : validate s = none)
    (hs : s.standards.significant = true) :
    s.observations.humanDied = true ∧
    (s.standards.direct = true ∨ s.standards.indirect = true) := by
  unfold validate at h
  simp [hs] at h
  grind

/-- Mutate one input at a time. Evidence has two alternatives. -/
def alternatives (s : Scenario) (i : Issue) : List Scenario :=
  let f := s.observations
  let d := s.standards
  let obs := fun x => { s with observations := x }
  let std := fun x => { s with standards := x }
  match i with
  | .death => [obs { f with humanDied := !f.humanDied }]
  | .vulnerability => [obs { f with childOrSick := !f.childOrSick }]
  | .evidence => [Evidence.noneFalse, .falseTestimony, .otherFalseEvidence].filterMap
      fun e => if e == f.evidence then none else some (obs { f with evidence := e })
  | .procurement => [obs { f with convictionAndDeathBySentence := !f.convictionAndDeathBySentence }]
  | .counterfactual => [std { d with sameTimeWithoutConduct := !d.sameTimeWithoutConduct }]
  | .direct => [std { d with direct := !d.direct }]
  | .indirect => [std { d with indirect := !d.indirect }]
  | .significance => [std { d with significant := !d.significant }]
  | .unlawfulAct => [std { d with unlawfulAct := !d.unlawfulAct }]
  | .negligence => [std { d with criminalNegligence := !d.criminalNegligence }]
  | .inducement => [std { d with inducedFatalAct := !d.inducedFatalAct }]
  | .fright => [std { d with wilfulFright := !d.wilfulFright }]
  | .otherBasis => [std { d with otherBasis := !d.otherBasis }]

structure Report where
  input : Scenario
  policy : Policy
  baseline : Comparison
  changes : List (Issue × Scenario × Comparison)
  deriving Repr

def analyze (p : Policy) (s : Scenario) : Except Problem Report := do
  let baseline ← assess p s
  let issues : List Issue := [.death, .vulnerability, .evidence, .procurement,
    .counterfactual, .direct, .indirect, .significance, .unlawfulAct, .negligence,
    .inducement, .fright, .otherBasis]
  let changes := issues.flatMap fun i => (alternatives s i).filterMap fun t =>
    match assess p t with
    | .ok result => if result = baseline then none else some (i, t, result)
    | .error _ => none
  return ⟨s, p, baseline, changes⟩

/-- The broader exception is strictly more protective at the only disputed edge. -/
theorem protective_iff (x : SectionCase) :
    divergence x ↔ (english x).homicide = false ∧ (french x).homicide = true := by
  unfold english french
  rw [outcome_eq, outcome_eq]
  unfold outcomeReference exceptionReference divergence
  cases (declaredFacts x.base).causesDeathOfHumanBeing <;>
    cases x.evidence <;> cases x.procuredConvictionAndDeathBySentence <;>
    cases x.otherBasis <;> simp +decide

theorem policy_agreement (x : SectionCase) (p : Policy) (h : ¬ divergence x) :
    resolve p x = some (english x) := by
  rw [divergence_iff] at h
  simp [resolve, (Classical.byContradiction h : english x = french x)]

/-- A complete synthetic witness, also checked through the validated input path. -/
def witness : Scenario :=
  ⟨"illustrative", "synthetic procurement scenario",
    ⟨true, false, .otherFalseEvidence, true⟩,
    ⟨false, false, true, true, true, false, false, false, false⟩, [.evidence]⟩

theorem strict_witness :
    validate witness = none ∧
    excluded (toSection witness .broadEvidence) = true ∧
    excluded (toSection witness .testimonyOnly) = false := by decide

example : resolve .compareOnly (toSection witness .broadEvidence) = none := by decide
example : resolve (.residualLenity false) (toSection witness .broadEvidence) = none := by decide
example : (resolve (.residualLenity true) (toSection witness .broadEvidence)).map
    Outcome.homicide = some false := by decide
example : (resolve .sharedException (toSection witness .broadEvidence)).map
    Outcome.homicide = some true := by decide

end CaLaw.Semantics.Scenarios
