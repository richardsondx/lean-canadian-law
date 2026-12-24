import CaLaw.Rules.KamBuilding1184

/-!
# Kamloops Building Regulation Bylaw No. 11-84: lifted decision logic and properties

Hand-written companion to the generated slice `CaLaw.Rules.KamBuilding1184`.
It lifts the parts of the bylaw's slice that carry checkable structure:

* how the bylaw points at the Building Code: the edition fixed by the date
  of application for the Building Permit (4.2(a)), with the C2 gap returned
  as `none`; and, for the 4.5 terms, the cited section of the
  adoption-date edition, which 4.2(b) does not move (C3, settled by the
  Layer 6 adjudication: Reading A);
* the permit gate of 7.1: conformity and a valid Permit are both needed,
  unless a 6.4 exemption takes the thing out of the bylaw;
* the 6.4 exemptions that carry measurements (accessory buildings, decks,
  retaining walls, storage racking), with their strict limits in metric
  units (6.3 gives metric precedence), with C6 settled by the Layer 6
  adjudication (Reading B: a wall in a sequence must meet limb (ii));
* the existing-building limit of 6.5 and its exceptions, evaluated per
  portion of the building, with the enactment date (contestable point
  C4, left open by the Layer 6 adjudication) as an input, and the 75%
  damage threshold of 6.10 (a fragment that, as printed, requires nothing:
  C5, settled by the Layer 6 adjudication);
* refusal of a Permit under 8.4, the 8.4(a) written-reasons duty, and the
  separate 13.28 confirmation duty (C9 and C10, both closed on the text);
* reconnection after a hazardous disconnection: 7.19 and 33.1 are both
  bars (C13, closed);
* the offence count and maximum fine of 32.1, and the owner's deemed
  liability under 32.4 with the 32.5 defence and the 32.6 saving;
* the open contestable points the adjudication left open, each under both
  readings: the 7.20 windows (C8), proved for every day; obstruction of
  entry under 7.7 (C12); and the 9.7(b) tax-roll reach (C14).

Facts such as "the Building Official is of the opinion the wall is not a
potentially unsafe condition", whether Work conforms to the Building Code,
or which code editions exist and when they came into force, are inputs.
This file does not prove them; it proves what follows from them.

Dates are written as natural numbers in the form yyyymmdd (20250304 is
March 4, 2025), which keeps their order. The adoption date is read from the
signing block of the pinned consolidation. No Building Code edition date is
asserted here: editions enter as a caller-supplied list.
-/

namespace CaLaw.Rules.KamBuilding1184

/-! ## The Building Code edition (4.2(a), 4.5) -/

/-- The date the bylaw was adopted, from the signing block (March 4, 2025). -/
def adoptionDate : Nat := 20250304

/-- The date the bylaw took effect, section 34.1 (April 1, 2025). -/
def effectiveDate : Nat := 20250401

/-- A Building Code edition, as a caller-supplied fact: a label and the
    date (yyyymmdd) from which it is the current edition. -/
structure Edition where
  label : Nat
  currentFrom : Nat
  deriving DecidableEq, Repr

/-- The edition current on `date`: the one with the latest `currentFrom`
    on or before `date`. `none` if no listed edition was yet current. -/
def currentEdition (eds : List Edition) (date : Nat) : Option Nat :=
  (eds.foldl (fun (best : Option Edition) e =>
      if e.currentFrom ≤ date then
        match best with
        | none => some e
        | some b => if b.currentFrom ≤ e.currentFrom then some e else some b
      else best) none).map (·.label)

/-- Section 4.2(a): the edition for a general Building Code reference is the
    one current on the date of application for the Building Permit. Where no
    Building Permit application exists (unpermitted Work, or a Permit of
    another kind), the text fixes no date: contestable point C2. The lift
    returns `none` there rather than choosing a date. -/
def codeEditionFor (eds : List Edition) (applicationDate : Option Nat) : Option Nat :=
  applicationDate.bind (currentEdition eds)

/-- Where a 4.5 meaning is read: an edition label and a section within it
    (a section number such as 1412 for 1.4.1.2). -/
structure CodeSource where
  edition : Nat
  sectionNo : Nat
  deriving DecidableEq, Repr

/-- Section 4.5: the meaning is read at the cited section of the edition
    current on the adoption date. Contestable point C3, settled by the Layer
    6 adjudication (Reading A): 4.5's express adoption-date anchor displaces
    the general successor-section rule in 4.2(b) for these citations, so no
    successor map and no later reading date enter. The rejected Reading B
    (carry the citation to its successor section, read at a date the text
    does not fix) is not modelled. -/
def termSource (eds : List Edition) (cited : Nat) : Option CodeSource :=
  (currentEdition eds adoptionDate).map (fun e => ⟨e, cited⟩)

/-- Two hypothetical editions, labelled 1 and 2; edition 2 becomes current
    after the bylaw's adoption. The dates are test inputs, not facts about
    any real code. -/
def twoEditions : List Edition := [⟨1, 20240101⟩, ⟨2, 20260101⟩]

/-- 4.2(a): the application date picks the edition. -/
theorem edition_follows_application_date :
    codeEditionFor twoEditions (some 20250601) = some 1 ∧
    codeEditionFor twoEditions (some 20260601) = some 2 ∧
    codeEditionFor twoEditions (some 20260101) = some 2 ∧
    codeEditionFor twoEditions (some 20251231) = some 1 := by decide

/-- C2: with no Building Permit application, the lift fixes no edition. -/
theorem no_application_no_edition (eds : List Edition) : codeEditionFor eds none = none := rfl

/-- C3 (settled): a 4.5 meaning stays at the cited section of the
    adoption-date edition, even once a later edition is current and a
    Building Permit application picks that later edition for general
    references under 4.2(a). -/
theorem term_source_fixed_at_adoption :
    termSource twoEditions 1412 = some ⟨1, 1412⟩ ∧
    codeEditionFor twoEditions (some 20260601) = some 2 := by decide

/-- C3 (settled): the 4.5 source does not depend on any application date;
    it is a function of the edition list and the cited section alone. -/
theorem term_source_is_the_adoption_edition (eds : List Edition) (c : Nat) :
    termSource eds c = (codeEditionFor eds (some adoptionDate)).map (fun e => ⟨e, c⟩) := rfl

/-! ## Section 6.4: measured exemptions (metric, 6.3) -/

/-- 6.4(b): accessory building under 10 m² of floor area (100,000 cm²)
    with no electrical or plumbing facilities. -/
def accessoryExempt (floorAreaCm2 : Nat) (electricalOrPlumbing : Bool) : Bool :=
  decide (floorAreaCm2 < 100000) && !electricalOrPlumbing

/-- 6.4(h): deck or patio under 600 mm from the ground or finished grade,
    not attached to a Building, with no walls or roof. -/
def deckExempt (heightMm : Nat) (attached hasWalls hasRoof : Bool) : Bool :=
  decide (heightMm < 600) && !attached && !hasWalls && !hasRoof

/-- 6.4(d): a Retaining Wall supporting soil. `inSequence` says the wall is
    one of a sequence; `sequenceOk` is limb (ii) (each wall in the sequence
    under 1.2 m and spaced more than two horizontal to one vertical);
    `notUnsafeOpinion` is limb (iii). The opinion limb stands alone. C6,
    settled by the Layer 6 adjudication (Reading B): a wall in a sequence
    must meet limb (ii) or (iii), and cannot rely on limb (i) alone; limb
    (i) covers a wall that is not part of a sequence. -/
def retainingWallExempt (heightMm : Nat) (inSequence sequenceOk notUnsafeOpinion : Bool) : Bool :=
  (if inSequence then sequenceOk else decide (heightMm < 1200)) || notUnsafeOpinion

/-- 6.4(l): Storage Racking under 2.4 m that is not machine loaded. -/
def rackingExempt (heightMm : Nat) (machineLoaded : Bool) : Bool :=
  decide (heightMm < 2400) && !machineLoaded

/-- The "Structure" definition lists interior storage racking over 2.6 m. -/
def rackingListedAsStructure (heightMm : Nat) : Bool := decide (2600 < heightMm)

theorem accessory_boundary :
    accessoryExempt 99999 false = true ∧ accessoryExempt 100000 false = false ∧
    accessoryExempt 50000 true = false := by decide

theorem deck_boundary :
    deckExempt 599 false false false = true ∧ deckExempt 600 false false false = false ∧
    deckExempt 300 true false false = false ∧ deckExempt 300 false false true = false := by decide

/-- The opinion limb stands alone: a 2 m wall the Building Official
    considers not potentially unsafe is exempt, in a sequence or not. -/
theorem wall_opinion_limb_independent (h : Nat) (i s : Bool) :
    retainingWallExempt h i s true = true := by
  cases i <;> simp [retainingWallExempt]

/-- C6 (settled): a 1 m wall in a sequence that fails the spacing test,
    with no opinion, is not exempt; a lone 1 m wall is; a 1 m wall in a
    compliant sequence is. -/
theorem wall_sequence_must_be_spaced :
    retainingWallExempt 1000 true false false = false ∧
    retainingWallExempt 1000 false false false = true ∧
    retainingWallExempt 1000 true true false = true := by decide

/-- C6 (settled), for every input: a wall in a sequence that fails limb
    (ii), with no favourable opinion, is never exempt, whatever its height. -/
theorem wall_in_failing_sequence_not_exempt (h : Nat) :
    retainingWallExempt h true false false = false := rfl

/-- The 1.2 m limit is strict. -/
theorem wall_boundary_strict :
    retainingWallExempt 1200 false false false = false ∧
    retainingWallExempt 1199 false false false = true := by decide

/-- C15 (closed): non-machine-loaded racking from 2.4 m to 2.6 m is neither
    exempt under 6.4(l) nor within the racking limb of the "Structure"
    definition. The band is a drafting gap, not an open question: installing
    the racking is Construction, it is not exempt, and 9.1(c) and 24.1 (not
    encoded) require a Permit. The theorem shows only that the band exists. -/
theorem racking_band_exists :
    rackingExempt 2500 false = false ∧ rackingListedAsStructure 2500 = false ∧
    rackingExempt 2399 false = true ∧ rackingListedAsStructure 2601 = true := by decide

/-! ## Section 7.1: the permit gate -/

/-- The facts the 7.1 gate consumes. Each is an input. -/
structure WorkCase where
  /-- A 6.4 ground takes the thing out of the bylaw. -/
  exempt64 : Bool := false
  /-- The activity is within the 7.1 chapeau (Construction, Alteration,
      excavation, demolition, relocation, change of use or occupancy, or
      other Work related to Construction). -/
  regulated : Bool := true
  /-- 7.1(a): the Work conforms with the Building Code and this bylaw. -/
  conforms : Bool := false
  /-- 7.1(b): a Building Official has issued a valid Permit for the Work. -/
  permitIssued : Bool := false
  /-- 7.11: the person is continuing Work already begun (7.11 bars
      continuing, not commencing). -/
  continuing : Bool := true
  /-- 7.11: a Building Official has posted a Stop Work Order. -/
  stopWorkPosted : Bool := false
  /-- 7.11: the Work is a remedial action the order requires. -/
  remedialOnly : Bool := false
  deriving Repr

/-- The 7.1 gate alone: outside its chapeau it does not bite; inside it,
    both paragraphs must be met. -/
def gate71 (c : WorkCase) : Bool :=
  !c.regulated || (c.conforms && c.permitIssued)

/-- 7.11, evaluated separately from the 7.1 gate: continuing Work while a
    Building Official's Stop Work Order is posted is barred, except the
    remedial actions the order requires. -/
def stopWorkOk (c : WorkCase) : Bool :=
  !(c.continuing && c.stopWorkPosted && !c.remedialOnly)

/-- Whether the Work may lawfully be commenced or continued under 7.1 and
    7.11. A 6.4 exemption disapplies the bylaw (not the Building Code, which
    applies of its own force: 4.3). Otherwise the 7.1 gate and 7.11 are each
    checked. -/
def workLawful (c : WorkCase) : Bool :=
  c.exempt64 || (gate71 c && stopWorkOk c)

/-- 7.1(a) and (b) are joined by "and": a Permit does not cure
    non-conforming Work. -/
theorem permit_does_not_cure_nonconformity (c : WorkCase)
    (hEx : c.exempt64 = false) (hReg : c.regulated = true) (hConf : c.conforms = false) :
    workLawful c = false := by
  simp [workLawful, gate71, hEx, hReg, hConf]

/-- And conforming Work still needs the Permit. -/
theorem conformity_does_not_replace_permit (c : WorkCase)
    (hEx : c.exempt64 = false) (hReg : c.regulated = true) (hP : c.permitIssued = false) :
    workLawful c = false := by
  simp [workLawful, gate71, hEx, hReg, hP]

/-- A 6.4 exemption removes the bylaw's permit and conformity gate. -/
theorem exemption_lifts_gate (c : WorkCase) (hEx : c.exempt64 = true) : workLawful c = true := by
  simp [workLawful, hEx]

/-- 7.11: a posted Stop Work Order stops permitted, conforming Work, except
    the remedial Work it requires. -/
theorem stop_work_order_binds :
    workLawful { conforms := true, permitIssued := true, stopWorkPosted := true } = false ∧
    workLawful { conforms := true, permitIssued := true, stopWorkPosted := true, remedialOnly := true } = true := by
  decide

/-- 7.11 reaches Work outside the 7.1 chapeau too: the order is checked on
    its own, not behind the 7.1 gate. -/
theorem stop_work_order_independent_of_gate :
    workLawful { regulated := false, stopWorkPosted := true } = false ∧
    workLawful { regulated := false, stopWorkPosted := true, continuing := false } = true := by
  decide

/-! ## Existing buildings (6.5, 6.7 to 6.10) -/

/-- One portion of a building, for 6.5. "Existing" is defined per portion
    (the portion constructed before the Permit application), and 6.5's
    carve-outs run "to the extent" the building is under Construction or
    lacks an occupancy Permit, so the limit is evaluated portion by portion. -/
structure Portion where
  /-- The portion was constructed before the Permit application (Existing). -/
  existing : Bool
  /-- It was constructed before enactment. Contestable point C4, left open
      by the Layer 6 adjudication: whether enactment is adoption or the
      effective date. The caller supplies the result for the date chosen. -/
  builtBeforeEnactment : Bool
  underConstruction : Bool
  hasOccupancyPermit : Bool
  /-- The Building Code provides otherwise for this portion. -/
  codeProvides : Bool
  /-- An express provision requires work on this portion: 6.7 or 6.8, or
      another enactment. 6.9 is not one. 6.10 is not one either: as printed
      it has no main clause and requires nothing (C5, settled by the Layer 6
      adjudication). -/
  expressProvision : Bool
  deriving DecidableEq, Repr

/-- Section 6.5 for one portion. -/
def existingLimitApplies (p : Portion) : Bool :=
  p.existing && p.builtBeforeEnactment && !p.underConstruction && p.hasOccupancyPermit &&
    !p.codeProvides && !p.expressProvision

/-- The limit across a building: one result per portion. -/
def existingLimitByPortion (ps : List Portion) : List Bool := ps.map existingLimitApplies

theorem existing_limit_needs_occupancy_permit (p : Portion) (h : p.hasOccupancyPermit = false) :
    existingLimitApplies p = false := by
  simp [existingLimitApplies, h]

theorem express_provision_overrides_limit (p : Portion) (h : p.expressProvision = true) :
    existingLimitApplies p = false := by
  simp [existingLimitApplies, h]

theorem limit_needs_existing_portion (p : Portion) (h : p.existing = false) :
    existingLimitApplies p = false := by
  simp [existingLimitApplies, h]

/-- Work on one portion does not remove the protection of another: the
    result for each portion depends only on that portion's facts. -/
theorem portions_independent (ps qs : List Portion) (p : Portion) :
    existingLimitByPortion (ps ++ p :: qs) =
      existingLimitByPortion ps ++ existingLimitApplies p :: existingLimitByPortion qs := by
  simp [existingLimitByPortion]

/-- C4 (left open): the two candidate dates leave a window (March 4 to March 31, 2025)
    in which a building completed counts as built before enactment on one
    reading and not the other. -/
theorem enactment_window : adoptionDate < effectiveDate ∧ adoptionDate < 20250331 ∧ 20250331 < effectiveDate := by decide

/-- Section 6.10: damage greater than 75% of the assessed value upon the
    Foundations. Strict: exactly 75% does not meet it. Amounts are in any
    common unit. Nothing follows when it is met: the printed sentence has
    no main clause, and as printed it requires nothing (C5, settled by the
    Layer 6 adjudication). The lift states only the threshold. -/
def damageOver75 (damage assessedValue : Nat) : Bool := decide (75 * assessedValue < 100 * damage)

theorem damage_threshold_strict :
    damageOver75 75 100 = false ∧ damageOver75 76 100 = true ∧ damageOver75 750001 1000000 = true := by
  decide

/-! ## Section 8.4: refusal grounds (C9, C10) -/

/-- The four listed refusal grounds. -/
inductive Ground where
  | contravention   -- 8.4(a)
  | failedTests     -- 8.4(b)
  | parcel          -- 8.4(c)
  | unremedied      -- 8.4(d)
  deriving DecidableEq, Repr

/-- C9 (closed): a refusal needs a listed 8.4 ground, or another provision
    that authorizes refusing the Permit. None is identified in this slice:
    an unmet condition of 13.31 (not encoded) removes the duty to issue but
    is not shown to be a power to refuse. Section 8.1 makes the power
    administrative; it supplies no free-standing ground. `otherProvision` is
    the caller fact that some such provision applies. -/
def refusalAuthorized (grounds : List Ground) (otherProvision : Bool) : Bool :=
  !grounds.isEmpty || otherProvision

/-- C10 (closed): the 8.4(a) duty to state reasons in writing attaches to a
    refusal on ground (a) only. -/
def writtenReasonsRequired (grounds : List Ground) : Bool :=
  grounds.contains .contravention

/-- Section 13.28 (not encoded) is a different duty: on a completed
    application, written confirmation, within a set time, that the City will
    issue the Permit or refuse it with reasons for the denial. It turns on
    completeness, not on the ground, and is not the 8.4(a) format duty. -/
def confirmationRequired (completedApplication : Bool) : Bool := completedApplication

theorem refusal_needs_authority :
    refusalAuthorized [] false = false ∧ refusalAuthorized [] true = true ∧
    refusalAuthorized [.parcel] false = true := by decide

theorem reasons_examples :
    writtenReasonsRequired [.failedTests] = false ∧
    writtenReasonsRequired [.parcel, .contravention] = true := by decide

/-- A completed application refused for failed tests calls for the 13.28
    confirmation but not the 8.4(a) duty; an incomplete one refused on
    ground (a) calls for the 8.4(a) duty but not the confirmation. -/
theorem reasons_and_confirmation_distinct :
    (confirmationRequired true = true ∧ writtenReasonsRequired [.failedTests] = false) ∧
    (confirmationRequired false = false ∧ writtenReasonsRequired [.contravention] = true) := by
  decide

/-- A listed ground always authorizes the refusal. -/
theorem listed_ground_authorizes (g : Ground) (gs : List Ground) (o : Bool) :
    refusalAuthorized (g :: gs) o = true := by
  simp [refusalAuthorized]

/-! ## Reconnection after a hazardous disconnection (7.19, 33.1; C13) -/

/-- Section 33.1(a) to (d), each a caller-supplied fact. -/
structure SafetySteps where
  appliedAndPaid : Bool
  inspected : Bool
  permitsObtained : Bool
  worksCompleteAndCompliant : Bool
  deriving DecidableEq, Repr

def SafetySteps.allMet (s : SafetySteps) : Bool :=
  s.appliedAndPaid && s.inspected && s.permitsObtained && s.worksCompleteAndCompliant

/-- C13 (closed): 7.19 (no reconnection until a Building Official allows
    it) and 33.1 (no reconnection until its four steps are met) are both
    unconditional bars, so reconnection needs both. Completing the 33.1
    steps is not itself the Building Official's allowance. -/
def reconnectionLawful (allowedByOfficial : Bool) (s : SafetySteps) : Bool :=
  allowedByOfficial && s.allMet

/-- Both bars forbid reconnection of the supply to the Building or
    Structure. 7.19 alone reaches use, and occupancy of a Structure; 33.1
    speaks of occupying the Building. For use of a Structure, only the
    allowance is in issue. -/
def structureUseLawful (allowedByOfficial : Bool) : Bool := allowedByOfficial

/-- Without the Building Official's allowance, completed steps do not
    permit reconnection. -/
theorem steps_alone_do_not_allow (s : SafetySteps) : reconnectionLawful false s = false := rfl

/-- A missing 33.1 step bars reconnection even with the allowance. -/
theorem missing_step_bars (a : Bool) :
    reconnectionLawful a ⟨true, true, false, true⟩ = false := by
  cases a <;> decide

/-! ## Offences (32.1, 32.4 to 32.6) -/

/-- Section 32.1: one offence per violation, and a separate offence for each
    day it continues. A violation that did not continue past its first day
    still counts once. Each list entry is one violation's number of days. -/
def offenceCount (daysPerViolation : List Nat) : Nat :=
  (daysPerViolation.map (fun d => max d 1)).sum

/-- Section 32.1: the maximum fine is $10,000 per offence (no minimum is
    stated), before the costs of prosecution. -/
def maxFine (daysPerViolation : List Nat) : Nat := 10000 * offenceCount daysPerViolation

/-- Section 32.1: the maximum term of imprisonment, in months. -/
def maxImprisonmentMonths : Nat := 3

theorem offence_count_examples :
    offenceCount [1] = 1 ∧ offenceCount [0, 5] = 6 ∧ maxFine [3, 1] = 40000 := by decide

theorem max_fine_scales (ds : List Nat) : maxFine ds = 10000 * offenceCount ds := rfl

/-- Sections 32.4 and 32.5: an Owner is deemed liable for a violation of
    the bylaw that concerns Construction on the parcel they own, or a change
    in the use or occupancy (or both) of a Building or Structure, or part of
    one, on it, unless they
    prove, on a balance of probabilities, that the Construction or change
    happened before they became Owner. -/
def deemedLiable (violationConcernsOwnedParcel provedPriorToOwnership : Bool) : Bool :=
  violationConcernsOwnedParcel && !provedPriorToOwnership

/-- Section 32.6: the 32.5 defence does not touch the City's right to
    require correction, the obligation to obtain a Permit to correct, or the
    obligation otherwise to comply. Modelled as: each such obligation, as it
    stands independently of 32.5 (`baseline`), passes through unchanged. -/
def obligationAfterDefence (baseline _provedPriorToOwnership : Bool) : Bool := baseline

/-- No qualifying violation, no deemed liability, whatever is proved. -/
theorem no_violation_no_deemed_liability (p : Bool) : deemedLiable false p = false := rfl

theorem defence_removes_deemed_liability_only :
    deemedLiable true true = false ∧ deemedLiable true false = true := by decide

/-- The 32.5 proof never changes a 32.6 obligation, and never creates one. -/
theorem defence_leaves_obligations_unchanged (b p : Bool) : obligationAfterDefence b p = b := rfl

/-! ## Timing readings (7.20, C8) -/

/-- Contestable point C8, left open by the Layer 6 adjudication: whether
    the 7.20 period runs before or after the Permit expiration date. Both
    readings are kept. -/
inductive WindowReading where
  | beforeExpiry
  | afterExpiry
  deriving DecidableEq, Repr

/-- Whether ceasing work or requesting an extension on day `day` (a day
    number) is within the 7.20 window, under the chosen reading. -/
def withinExpiryWindow (r : WindowReading) (expiryDay day : Nat) : Bool :=
  match r with
  | .beforeExpiry => decide (expiryDay ≤ day + 30) && decide (day ≤ expiryDay)
  | .afterExpiry => decide (expiryDay ≤ day) && decide (day ≤ expiryDay + 30)

/-- The two readings share only the expiry day itself, for every expiry
    day and every day (proved, not sampled). -/
theorem expiry_windows_meet_only_on_expiry (e d : Nat) :
    (withinExpiryWindow .beforeExpiry e d = true ∧ withinExpiryWindow .afterExpiry e d = true) ↔ d = e := by
  simp [withinExpiryWindow]
  omega

/-- Sample points on each side, for the reader. -/
theorem expiry_window_examples :
    withinExpiryWindow .beforeExpiry 100 70 = true ∧ withinExpiryWindow .afterExpiry 100 70 = false ∧
    withinExpiryWindow .beforeExpiry 100 130 = false ∧ withinExpiryWindow .afterExpiry 100 130 = true := by
  decide

/-! ## Entry and obstruction (7.7, 8.6, 9.4; C12) -/

/-- Contestable point C12, left open by the Layer 6 adjudication: whether
    declining a Building Official access outside a reasonable time is
    obstruction under 7.7. Community Charter section 16, which limits entry
    to a reasonable time except in an emergency, is external and not
    encoded; the adjudicator noted that neither reading reflects it. -/
inductive EntryReading where
  /-- Reading A: 7.7 is read with 9.4, so only declining entry at a
      reasonable time is obstruction. -/
  | readWithOwnerDuty
  /-- Reading B: 7.7 bars obstruction of any entry under 8.6 or 8.7(b),
      which the bylaw's own words do not limit to a reasonable time. -/
  | anyEntry
  deriving DecidableEq, Repr

/-- Whether declining an authorized entry is obstruction under 7.7, given
    whether the entry was sought at a reasonable time. -/
def decliningIsObstruction (r : EntryReading) (atReasonableTime : Bool) : Bool :=
  match r with
  | .readWithOwnerDuty => atReasonableTime
  | .anyEntry => true

/-- C12: the readings agree for an entry at a reasonable time, and differ
    for one outside it. -/
theorem entry_readings_diverge_only_outside_reasonable_time :
    decliningIsObstruction .readWithOwnerDuty true = decliningIsObstruction .anyEntry true ∧
    decliningIsObstruction .readWithOwnerDuty false = false ∧
    decliningIsObstruction .anyEntry false = true := by decide

/-! ## Tax-roll collection (9.7; C14) -/

/-- The two invoices 9.7 speaks of: for repair (9.7(a)) and for cleanup. -/
inductive InvoiceKind where
  | repair
  | cleanup
  deriving DecidableEq, Repr

/-- Contestable point C14, left open by the Layer 6 adjudication: which
    unpaid invoices 9.7(b) adds to the Owner's property taxes. -/
inductive TaxRollReading where
  /-- Reading A: only an invoice for cleanup, the invoice (b) names. -/
  | cleanupOnly
  /-- Reading B: the repair invoice of (a) too, to which (b)'s definite
      article may refer back. -/
  | eitherInvoice
  deriving DecidableEq, Repr

/-- Whether the unpaid amount is added to the Owner's property taxes.
    `unpaidAfter30` is the caller fact that the invoice was not paid within
    30 days; when those days start is not stated. -/
def addedToTaxes (r : TaxRollReading) (k : InvoiceKind) (unpaidAfter30 : Bool) : Bool :=
  unpaidAfter30 && match r, k with
    | .cleanupOnly, .repair => false
    | _, _ => true

/-- C14: the readings agree on a cleanup invoice and differ on a repair
    invoice; a paid invoice goes to the tax roll on neither. -/
theorem tax_roll_readings :
    addedToTaxes .cleanupOnly .cleanup true = true ∧ addedToTaxes .eitherInvoice .cleanup true = true ∧
    addedToTaxes .cleanupOnly .repair true = false ∧ addedToTaxes .eitherInvoice .repair true = true ∧
    (∀ r k, addedToTaxes r k false = false) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  intro r k; simp [addedToTaxes]

/-! ## Agreement between the lift and the encoding -/

/-- The lift's measured exemptions correspond to encoded 6.4 rules. -/
theorem lift_matches_measured_exemptions :
    (["K1184-6.4-b", "K1184-6.4-d", "K1184-6.4-h", "K1184-6.4-l"].all
      (fun i => rules.any (fun r => r.id == i && r.kind == .exemption))) = true := by decide

/-- The lift's four refusal grounds are the four encoded 8.4 powers, and the
    written-reasons duty is encoded once, on paragraph (a). -/
theorem lift_matches_refusal_grounds :
    (rules.filter (fun r => r.sectionLabel == "8.4" && r.kind == .power)).length = 4 ∧
    (rules.filter (fun r => r.sectionLabel == "8.4" && r.kind == .duty)).map (·.provision) = ["8.4(a)"] := by
  decide

/-- The lift's 7.1 gate uses both encoded 7.1 prohibitions. -/
theorem lift_matches_permit_gate :
    (rules.filter (fun r => r.sectionLabel == "7.1")).map (·.provision) = ["7.1(a)", "7.1(b)"] := by decide

/-- 7.19 and 33.1 are both encoded as prohibitions: both bars apply (C13). -/
theorem lift_matches_reconnection_rules :
    (rules.filter (fun r => (r.sectionLabel == "7.19" || r.sectionLabel == "33.1") && r.kind == .prohibition)).length = 3 := by
  decide

/-- C3 (settled): every encoded 4.5 rule carries the exception edge to
    4.2(b), so the lift's fixed source matches the encoding. -/
theorem lift_matches_term_anchor :
    (rules.filter (fun r => r.sectionLabel == "4.5")).length = 29 ∧
    (rules.filter (fun r => r.sectionLabel == "4.5")).all
      (fun r => r.overrides.any (fun o => o.target == "4.2(b)" && o.kind == .exception)) = true := by
  decide

/-- The 32.5 defence is encoded as an exemption aimed at 32.4 only. -/
theorem lift_matches_owner_defence :
    (rules.filter (fun r => r.overrides.any (fun o => o.target == "32.4"))).map (·.id) = ["K1184-32.5"] := by decide

end CaLaw.Rules.KamBuilding1184
