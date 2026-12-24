import CaLaw.Rules.KamBuilding1184

/-!
# Kamloops Building Regulation Bylaw No. 11-84: lifted decision logic and properties

Hand-written companion to the generated slice `CaLaw.Rules.KamBuilding1184`.
It lifts the parts of the bylaw's slice that carry checkable structure:

* how the bylaw points at the Building Code: the edition fixed by the date
  of application for the Building Permit (4.2(a)), and the edition frozen
  at adoption for the 4.5 terms, with contestable points C2 and C3 carried
  as explicit inputs, never settled;
* the permit gate of 7.1: conformity and a valid Permit are both needed,
  unless a 6.4 exemption takes the thing out of the bylaw;
* the 6.4 exemptions that carry measurements (accessory buildings, decks,
  retaining walls, storage racking), with their strict limits in metric
  units (6.3 gives metric precedence);
* the existing-building limit of 6.5 and its exceptions, and the 75%
  damage threshold of 6.10 (whose operative clause is missing, C5);
* the refusal grounds of 8.4 under both readings of C9 and C10;
* reconnection after a hazardous disconnection, 7.19 and 33.1, under both
  readings of C13;
* the offence count and maximum fine of 32.1, and the owner's deemed
  liability under 32.4 with the 32.5 defence and the 32.6 saving.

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

/-- Contestable point C3: the 4.5 terms take their meaning from the code
    "as of the date of the adoption of this bylaw", while 4.2(a) makes every
    Building Code reference float with the application date. -/
inductive TermReading where
  /-- Reading A: 4.5 freezes its terms at the edition current on adoption. -/
  | frozenAtAdoption
  /-- Reading B: 4.2(a) governs every reference, including 4.5's. -/
  | floating
  deriving DecidableEq, Repr

/-- The edition that gives a 4.5 term its meaning, under the chosen reading. -/
def termEditionFor (r : TermReading) (eds : List Edition) (applicationDate : Option Nat) :
    Option Nat :=
  match r with
  | .frozenAtAdoption => currentEdition eds adoptionDate
  | .floating => codeEditionFor eds applicationDate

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

/-- Under Reading A of C3, the 4.5 meaning does not depend on the
    application date at all. -/
theorem frozen_terms_ignore_application (eds : List Edition) (a b : Option Nat) :
    termEditionFor .frozenAtAdoption eds a = termEditionFor .frozenAtAdoption eds b := rfl

/-- The two readings of C3 come apart as soon as a new edition becomes
    current between adoption and the application date. -/
theorem term_readings_diverge :
    termEditionFor .frozenAtAdoption twoEditions (some 20260601) = some 1 ∧
    termEditionFor .floating twoEditions (some 20260601) = some 2 := by decide

/-- And they agree for an application made while the adoption-date edition
    is still current. -/
theorem term_readings_agree_before_new_edition :
    termEditionFor .frozenAtAdoption twoEditions (some 20250601) =
      termEditionFor .floating twoEditions (some 20250601) := by decide

/-! ## Section 6.4: measured exemptions (metric, 6.3) -/

/-- 6.4(b): accessory building under 10 m² of floor area (100,000 cm²)
    with no electrical or plumbing facilities. -/
def accessoryExempt (floorAreaCm2 : Nat) (electricalOrPlumbing : Bool) : Bool :=
  decide (floorAreaCm2 < 100000) && !electricalOrPlumbing

/-- 6.4(h): deck or patio under 600 mm from the ground or finished grade,
    not attached to a Building, with no walls or roof. -/
def deckExempt (heightMm : Nat) (attached hasWalls hasRoof : Bool) : Bool :=
  decide (heightMm < 600) && !attached && !hasWalls && !hasRoof

/-- Contestable point C6: whether 6.4(d)(iii) (the Building Official's
    opinion that the wall is not a potentially unsafe condition) is an
    independent alternative, or qualifies limbs (i) and (ii). -/
inductive WallReading where
  /-- Reading A: the three limbs are independent alternatives. -/
  | independentLimbs
  /-- Reading B: limb (iii) is needed in addition to (i) or (ii). -/
  | opinionQualifies
  deriving DecidableEq, Repr

/-- 6.4(d): a Retaining Wall supporting soil. `sequenceOk` is limb (ii)
    (each wall in the sequence under 1.2 m and spaced more than two
    horizontal to one vertical), `notUnsafeOpinion` limb (iii). -/
def retainingWallExempt (r : WallReading) (heightMm : Nat) (sequenceOk notUnsafeOpinion : Bool) : Bool :=
  match r with
  | .independentLimbs => decide (heightMm < 1200) || sequenceOk || notUnsafeOpinion
  | .opinionQualifies => (decide (heightMm < 1200) || sequenceOk) && notUnsafeOpinion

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

/-- C6: the readings differ for a 2 m wall the Building Official considers
    not potentially unsafe, and for a low wall without that opinion. -/
theorem wall_readings_diverge :
    retainingWallExempt .independentLimbs 2000 false true = true ∧
    retainingWallExempt .opinionQualifies 2000 false true = false ∧
    retainingWallExempt .independentLimbs 1000 false false = true ∧
    retainingWallExempt .opinionQualifies 1000 false false = false := by decide

/-- Reading B never exempts a wall that Reading A does not. -/
theorem wall_reading_b_narrower (h : Nat) (s o : Bool) :
    retainingWallExempt .opinionQualifies h s o = true →
      retainingWallExempt .independentLimbs h s o = true := by
  cases s <;> cases o <;> simp [retainingWallExempt]

/-- Contestable point C15: non-machine-loaded racking from 2.4 m to 2.6 m
    is neither exempt under 6.4(l) nor within the racking limb of the
    "Structure" definition. The band is real in the text; what follows for
    such racking is not settled here. -/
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
  /-- 7.11: a Stop Work Order is posted. -/
  stopWorkPosted : Bool := false
  /-- 7.11: the Work is a remedial action the order requires. -/
  remedialOnly : Bool := false
  deriving Repr

/-- Whether the Work may lawfully be commenced or continued under 7.1 and
    7.11. A 6.4 exemption disapplies the bylaw (not the Building Code, which
    applies of its own force: 4.3). Otherwise both 7.1 paragraphs must be
    met, and a posted Stop Work Order stops everything but remedial Work. -/
def workLawful (c : WorkCase) : Bool :=
  if c.exempt64 then true
  else if !c.regulated then true
  else c.conforms && c.permitIssued && (!c.stopWorkPosted || c.remedialOnly)

/-- 7.1(a) and (b) are joined by "and": a Permit does not cure
    non-conforming Work. -/
theorem permit_does_not_cure_nonconformity (c : WorkCase)
    (hEx : c.exempt64 = false) (hReg : c.regulated = true) (hConf : c.conforms = false) :
    workLawful c = false := by
  simp [workLawful, hEx, hReg, hConf]

/-- And conforming Work still needs the Permit. -/
theorem conformity_does_not_replace_permit (c : WorkCase)
    (hEx : c.exempt64 = false) (hReg : c.regulated = true) (hP : c.permitIssued = false) :
    workLawful c = false := by
  simp [workLawful, hEx, hReg, hP]

/-- A 6.4 exemption removes the bylaw's permit and conformity gate. -/
theorem exemption_lifts_gate (c : WorkCase) (hEx : c.exempt64 = true) : workLawful c = true := by
  simp [workLawful, hEx]

/-- 7.11: a posted Stop Work Order stops permitted, conforming Work, except
    the remedial Work it requires. -/
theorem stop_work_order_binds :
    workLawful { conforms := true, permitIssued := true, stopWorkPosted := true } = false ∧
    workLawful { conforms := true, permitIssued := true, stopWorkPosted := true, remedialOnly := true } = true := by
  decide

/-! ## Existing buildings (6.5, 6.7 to 6.10) -/

/-- Section 6.5: the limit that enacting the bylaw does not require an
    Existing Building to be reconstructed or altered. It holds only for a
    building constructed before enactment, not under Construction, with an
    occupancy Permit, where neither the Building Code nor an express
    provision (6.7 to 6.10, or another bylaw, regulation or statute) says
    otherwise. Which date "enactment" means is contestable point C4 and is
    the caller's `builtBeforeEnactment` input. -/
def existingLimitApplies (builtBeforeEnactment underConstruction hasOccupancyPermit
    codeProvides expressProvision : Bool) : Bool :=
  builtBeforeEnactment && !underConstruction && hasOccupancyPermit && !codeProvides && !expressProvision

theorem existing_limit_needs_occupancy_permit (b u c e : Bool) :
    existingLimitApplies b u false c e = false := by
  cases b <;> cases u <;> simp [existingLimitApplies]

theorem express_provision_overrides_limit (b u o c : Bool) :
    existingLimitApplies b u o c true = false := by
  cases b <;> cases u <;> cases o <;> cases c <;> simp [existingLimitApplies]

/-- C4: the two candidate dates leave a window (March 4 to March 31, 2025)
    in which a building completed counts as built before enactment on one
    reading and not the other. -/
theorem enactment_window : adoptionDate < effectiveDate ∧ adoptionDate < 20250331 ∧ 20250331 < effectiveDate := by decide

/-- Section 6.10: damage greater than 75% of the assessed value upon the
    Foundations. Strict: exactly 75% does not meet it. Amounts are in any
    common unit. What follows when it is met is missing from the printed
    text (contestable point C5); the lift states only the threshold. -/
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

/-- Contestable point C9: are the listed grounds the only ones? -/
inductive GroundsReading where
  | exhaustive
  | open
  deriving DecidableEq, Repr

/-- Whether a refusal is authorized, given the grounds made out and whether
    the Building Official relies on some unlisted reason. -/
def refusalAuthorized (r : GroundsReading) (grounds : List Ground) (otherReason : Bool) : Bool :=
  match r with
  | .exhaustive => !grounds.isEmpty
  | .open => !grounds.isEmpty || otherReason

/-- Contestable point C10: do the written reasons in 8.4(a) attach only to
    a refusal on ground (a), or to every refusal? -/
inductive ReasonsReading where
  | groundAOnly
  | everyRefusal
  deriving DecidableEq, Repr

def writtenReasonsRequired (r : ReasonsReading) (grounds : List Ground) : Bool :=
  match r with
  | .groundAOnly => grounds.contains .contravention
  | .everyRefusal => true

theorem refusal_readings :
    refusalAuthorized .exhaustive [] true = false ∧ refusalAuthorized .open [] true = true ∧
    refusalAuthorized .exhaustive [.parcel] false = true := by decide

theorem reasons_readings :
    writtenReasonsRequired .groundAOnly [.failedTests] = false ∧
    writtenReasonsRequired .everyRefusal [.failedTests] = true ∧
    writtenReasonsRequired .groundAOnly [.parcel, .contravention] = true := by decide

/-- On a listed ground, both readings of C9 authorize the refusal. -/
theorem listed_ground_authorizes_either_way (g : Ground) (gs : List Ground) (o : Bool) :
    refusalAuthorized .exhaustive (g :: gs) o = true ∧ refusalAuthorized .open (g :: gs) o = true := by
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

/-- Contestable point C13. Reading A: 7.19 ("until allowed by a Building
    Official") and 33.1 are separate bars, both to be cleared. Reading B:
    33.1's steps are what "allowed" consists of. -/
inductive ReconnectReading where
  | separateBars
  | sameGate
  deriving DecidableEq, Repr

def reconnectionLawful (r : ReconnectReading) (allowedByOfficial : Bool) (s : SafetySteps) : Bool :=
  match r with
  | .separateBars => allowedByOfficial && s.allMet
  | .sameGate => s.allMet

/-- Reading A is never more permissive than Reading B. -/
theorem separate_bars_stricter (a : Bool) (s : SafetySteps) :
    reconnectionLawful .separateBars a s = true → reconnectionLawful .sameGate a s = true := by
  cases a <;> simp [reconnectionLawful]

/-- Under either reading, a missing 33.1 step bars reconnection. -/
theorem missing_step_bars (r : ReconnectReading) (a : Bool) :
    reconnectionLawful r a ⟨true, true, false, true⟩ = false := by
  cases r <;> cases a <;> decide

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

/-- Sections 32.4 and 32.5: an Owner is deemed liable for a violation on
    their parcel, unless they prove, on a balance of probabilities, that the
    Construction or change of use happened before they became Owner. -/
def deemedLiable (provedPriorToOwnership : Bool) : Bool := !provedPriorToOwnership

/-- Section 32.6: the 32.5 defence does not touch the City's right to
    require correction, the obligation to obtain a Permit to correct, or the
    obligation otherwise to comply. Modelled as: those obligations do not
    take the 32.5 fact as an input at all. -/
def correctionObligationsRemain (_provedPriorToOwnership : Bool) : Bool := true

theorem defence_removes_deemed_liability_only :
    deemedLiable true = false ∧ correctionObligationsRemain true = true ∧ deemedLiable false = true := by
  decide

/-! ## Timing readings (7.20, C8) -/

/-- Contestable point C8: "within 30-days of the Permit expiration date". -/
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

/-- The two readings share only the expiry day itself. -/
theorem expiry_windows_meet_only_on_expiry :
    withinExpiryWindow .beforeExpiry 100 100 = true ∧ withinExpiryWindow .afterExpiry 100 100 = true ∧
    withinExpiryWindow .beforeExpiry 100 70 = true ∧ withinExpiryWindow .afterExpiry 100 70 = false ∧
    withinExpiryWindow .beforeExpiry 100 130 = false ∧ withinExpiryWindow .afterExpiry 100 130 = true := by
  decide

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

/-- 7.19 and 33.1 are both encoded as prohibitions, as Reading A of C13 needs. -/
theorem lift_matches_reconnection_rules :
    (rules.filter (fun r => (r.sectionLabel == "7.19" || r.sectionLabel == "33.1") && r.kind == .prohibition)).length = 3 := by
  decide

/-- The 32.5 defence is encoded as an exemption aimed at 32.4 only. -/
theorem lift_matches_owner_defence :
    (rules.filter (fun r => r.overrides.any (fun o => o.target == "32.4"))).map (·.id) = ["K1184-32.5"] := by decide

end CaLaw.Rules.KamBuilding1184
