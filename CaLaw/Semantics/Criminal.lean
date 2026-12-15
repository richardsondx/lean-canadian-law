import CaLaw.Rules.HomicideCausation

/-! Section 222. The pilot checks the raw predicate. Separate proofs cover
ordinary but-for findings, statutory means, and the effect of the exception.
See semantic/interpretations/cc-222.json for assumptions and authorities. -/
namespace CaLaw.Semantics
open CaLaw.Rules CaLaw.Rules.HomicideCausation

structure DeclaredCausationFacts where
  causesDeathOfHumanBeing : Bool
  deriving DecidableEq, Repr

def homicideDeclared (f : DeclaredCausationFacts) : Bool :=
  f.causesDeathOfHumanBeing

theorem homicideDeclared_iff (f : DeclaredCausationFacts) :
    homicideDeclared f = f.causesDeathOfHumanBeing := rfl

def declaredFacts (c : HomicideCase) : DeclaredCausationFacts :=
  ⟨c.facts.contains .causesDeathOfHumanBeing⟩

theorem homicide_iff (c : HomicideCase) :
    homicideDeclared (declaredFacts c) = true ↔
    evalRuleHomicideCond rule_CC_222_1 c = true := Iff.rfl

/-- Findings about a single death. Significance is assessed in light of
all intervening events (Nette and Maybin). Neither indirectness nor an
intervention automatically severs causation. -/
structure CausalFindings where
  humanDied : Bool
  wouldHaveDiedWhenTheyDidWithoutConduct : Bool
  directContribution : Bool
  indirectContribution : Bool
  significantContributionAtDeath : Bool

def causalReference (f : CausalFindings) : Prop :=
  f.humanDied = true ∧ f.wouldHaveDiedWhenTheyDidWithoutConduct = false ∧
  (f.directContribution = true ∨ f.indirectContribution = true) ∧
  f.significantContributionAtDeath = true

def caseFromFindings (f : CausalFindings) : HomicideCase :=
  if f.humanDied && !f.wouldHaveDiedWhenTheyDidWithoutConduct &&
      (f.directContribution || f.indirectContribution) && f.significantContributionAtDeath
  then ⟨[.causesDeathOfHumanBeing]⟩ else {}

theorem findings_iff (f : CausalFindings) :
    causalReference f ↔ evalRuleHomicideCond rule_CC_222_1 (caseFromFindings f) = true := by
  rw [← homicide_iff]
  have h : ∀ b : Bool, homicideDeclared (declaredFacts
      (if b then ⟨[.causesDeathOfHumanBeing]⟩ else {})) = b := by
    intro b
    cases b <;> rfl
  unfold caseFromFindings
  rw [h]
  simp [causalReference, and_assoc]

def statutoryMeans (c : HomicideCase) : Bool :=
  c.facts.contains .byUnlawfulAct || (c.facts.contains .byCriminalNegligence ||
    (c.facts.contains .byThreatsFearOrDeceptionCausingSelfAct ||
      (c.facts.contains .byWilfullyFrightening && c.facts.contains .victimIsChildOrSickPerson)))

def culpableReference (c : HomicideCase) : Prop :=
  (declaredFacts c).causesDeathOfHumanBeing = true ∧
    (c.facts.contains .byUnlawfulAct = true ∨ c.facts.contains .byCriminalNegligence = true ∨
     c.facts.contains .byThreatsFearOrDeceptionCausingSelfAct = true ∨
     (c.facts.contains .byWilfullyFrightening = true ∧
      c.facts.contains .victimIsChildOrSickPerson = true))

theorem pathways_iff (c : HomicideCase) :
    culpableReference c ↔ evalRuleHomicideCond rule_CC_222_5 c = true := by
  change _ ↔ ((declaredFacts c).causesDeathOfHumanBeing && statutoryMeans c) = true
  simp [culpableReference, statutoryMeans]

inductive Reading where
  | broadEvidence | testimonyOnly
  deriving DecidableEq, BEq

inductive Evidence where
  | noneFalse | falseTestimony | otherFalseEvidence
  deriving DecidableEq, BEq, Repr

/-- The base case supplies causation and means only. The detailed findings
replace any existing summary flag for (6), including a contradictory one. -/
structure SectionCase where
  base : HomicideCase
  reading : Reading
  evidence : Evidence
  procuredConvictionAndDeathBySentence : Bool
  otherBasis : Bool

def exceptionCase (x : SectionCase) : HomicideCase :=
  let covered := x.evidence == .falseTestimony ||
    (x.reading == .broadEvidence && x.evidence == .otherFalseEvidence)
  let sole := covered && x.procuredConvictionAndDeathBySentence && !x.otherBasis
  let death := (declaredFacts x.base).causesDeathOfHumanBeing
  ⟨(if death then [.causesDeathOfHumanBeing] else []) ++
    (if sole then [.solelyByProcuringExecutionViaFalseEvidence] else [])⟩

def excluded (x : SectionCase) : Bool :=
  evalRuleHomicideCond rule_CC_222_6 (exceptionCase x)

def exceptionReference (x : SectionCase) : Bool :=
  let covered := match x.reading with
    | .broadEvidence => x.evidence != .noneFalse
    | .testimonyOnly => x.evidence == .falseTestimony
  (declaredFacts x.base).causesDeathOfHumanBeing &&
    (covered && x.procuredConvictionAndDeathBySentence && !x.otherBasis)

theorem exclusion_eq (x : SectionCase) : excluded x = exceptionReference x := by
  have h : ∀ d s : Bool, evalRuleHomicideCond rule_CC_222_6
      ⟨(if d then [.causesDeathOfHumanBeing] else []) ++
       (if s then [.solelyByProcuringExecutionViaFalseEvidence] else [])⟩ = (d && s) := by
    intro d s
    cases d <;> cases s <;> rfl
  unfold excluded exceptionCase
  simp only [h]
  unfold exceptionReference
  cases x.reading <;> cases x.evidence <;> rfl

inductive Kind where
  | murder | manslaughter | infanticide
  deriving DecidableEq, Repr

/-- (4) is an unconditional definition. Keep its quoted classification
and links under test. Offence-specific elements are outside this section. -/
def kinds (r : Rule) : List Kind :=
  if r.quote == "Culpable homicide is murder or manslaughter or infanticide." &&
      r.defLinks.contains "CC-222-1" && r.defLinks.contains "CC-222-5"
  then [.murder, .manslaughter, .infanticide] else []

structure Outcome where
  homicide : Bool
  culpable : Bool
  possibleKinds : List Kind
  deriving DecidableEq, Repr

def sectionOutcome (x : SectionCase) : Outcome :=
  let defeats := fun (r : Rule) =>
    edgeExists rules rule_CC_222_6.id r.provision .notwithstanding && excluded x
  let homicide := evalRuleHomicideCond rule_CC_222_1 x.base && !defeats rule_CC_222_1
  let culpable := evalRuleHomicideCond rule_CC_222_5 x.base && !defeats rule_CC_222_5
  ⟨homicide, culpable, if culpable then kinds rule_CC_222_4 else []⟩

def outcomeReference (x : SectionCase) : Outcome :=
  let death := (declaredFacts x.base).causesDeathOfHumanBeing
  let homicide := death && !exceptionReference x
  let culpable := homicide && statutoryMeans x.base
  ⟨homicide, culpable, if culpable then [.murder, .manslaughter, .infanticide] else []⟩

theorem outcome_eq (x : SectionCase) : sectionOutcome x = outcomeReference x := by
  have swap (a b c : Bool) : (a && b && c) = (a && c && b) := by
    cases a <;> cases b <;> cases c <;> rfl
  have raw : evalRuleHomicideCond rule_CC_222_5 x.base =
      ((declaredFacts x.base).causesDeathOfHumanBeing && statutoryMeans x.base) := rfl
  have k : kinds rule_CC_222_4 = [.murder, .manslaughter, .infanticide] := by decide
  unfold sectionOutcome outcomeReference
  simp only [raw, k, exclusion_eq]
  rw [show edgeExists rules rule_CC_222_6.id rule_CC_222_1.provision .notwithstanding = true
        from combo_edge_1,
      show edgeExists rules rule_CC_222_6.id rule_CC_222_5.provision .notwithstanding = true
        from combo_edge_2]
  simp only [Bool.true_and]
  rw [swap _ (statutoryMeans x.base) (!exceptionReference x)]
  rfl

theorem outcome_iff (q : SectionCase × Outcome) :
    outcomeReference q.1 = q.2 ↔ sectionOutcome q.1 = q.2 := by
  rw [outcome_eq]

private def sample : SectionCase :=
  ⟨⟨[.causesDeathOfHumanBeing, .byUnlawfulAct]⟩, .broadEvidence, .otherFalseEvidence, true, false⟩

example : sectionOutcome sample = ⟨false, false, []⟩ := by decide
example : (sectionOutcome { sample with reading := .testimonyOnly }).culpable = true := by decide
example : (sectionOutcome { sample with otherBasis := true }).homicide = true := by decide
example : (sectionOutcome { sample with reading := .testimonyOnly, evidence := .falseTestimony }).homicide = false := by decide
example : (sectionOutcome { sample with base := ⟨[.causesDeathOfHumanBeing]⟩, evidence := .noneFalse }) = ⟨true, false, []⟩ := by decide
example : caseFromFindings ⟨true, false, false, true, true⟩ =
    ⟨[.causesDeathOfHumanBeing]⟩ := by decide
example : caseFromFindings ⟨true, false, true, false, false⟩ = {} := by decide
example : caseFromFindings ⟨true, true, true, false, true⟩ = {} := by decide

end CaLaw.Semantics
