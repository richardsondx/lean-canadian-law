# City of Kamloops · Building Regulation Bylaw No. 11-84 — Logic lift

This lift turns the [Rules review](rules.md) for this block into a decision procedure. The procedure is an ordered evaluation that returns one finding per check, never a single pass for a project. It follows the [Text](text.md) edition, the City's consolidation of Bylaw No. 11-84 with Bylaw No. 44-13, SHA-256 `2254e86c19db525878743907a6f38e4981cb6a65c4521dbb561b06ff89c5bb35`. The record indexes and describes the provisions only. It reproduces no bylaw text. Measurements and periods appear only where a predicate needs them to state a strict boundary. Code editions and their dates are caller-supplied facts, never stated here.

Claim: none yet · Proposed block `kam-building-regulations-11-84`

Reviewer status, stated plainly: the drafter is an AI agent (Claude Opus 5.5, via Claude Code). No second reading by a separate model run has been done. No human has reviewed this record, and no independent approval is asserted.

## Evaluation order

1. **Scope.** Is the thing in the City (§ 6.1), and is the activity one the bylaw reaches (§§ 6.2 and 6.6: new work, Alteration, demolition, relocation, change of use or occupancy, or a move into or within the City)? If not, every later step returns not applicable.
2. **Exemptions under § 6.4.** Check each paragraph's own conditions. Paragraphs (b), (d), (h) and (l) have measured limits, all strict. Paragraph (d) depends on contestable point C6, and paragraph (l) borders the gap in contestable point C15. Record the paragraph relied on. If an exemption holds, the bylaw's other steps return not applicable for that thing. The finding notes that the Building Code is not disapplied by § 6.4 (§ 4.3).
3. **The Building Code and its edition.**
   - General references (§ 4.2(a)): the edition current on the date of application for the Building Permit. With no application date, the edition is unresolved (contestable point C2), and the finding says so.
   - The § 4.5 terms: the adoption-date edition under Reading A of C3, or the § 4.2(a) edition under Reading B. Report both when they differ.
   - The instrument itself is contestable point C1, and is reported with any finding that turns on conformity.
4. **The § 7.1 gate.** The activity is satisfied only if:
   - (a) it conforms with the Building Code (step 3's edition) and the bylaw; and
   - (b) a Building Official has issued a valid Permit for it.

   Each is its own finding, and failing either fails the gate. Then § 7.11: if a Stop Work Order is posted, only the remedial work it requires may continue.
5. **Existing buildings.** Apply the § 6.5 limit only if all of these hold:
   - the building was built before enactment (contestable point C4 for the date);
   - it is not under Construction;
   - it has an occupancy Permit;
   - the Building Code does not provide otherwise;
   - no express provision applies.

   Sections 6.7 to 6.10 are express provisions. For an Alteration (§ 6.7) or Addition (§ 6.8), record the extent of new health and safety issues: the whole-building upgrade reaches that far and no further. For damage over the § 6.10 threshold, report the threshold finding and contestable point C5. No consequence is drawn.
6. **Other Part 7 prohibitions.** Each is its own finding:
   - occupancy (§ 7.2 (a) and (b) separately; § 7.12);
   - change of use without a Building Permit (§ 7.9);
   - false information, plans, notices, variance, covering (§§ 7.3 to 7.6, 7.10);
   - entry (§ 7.7, see C12) and civic address (§ 7.8);
   - site conduct (§§ 7.13 to 7.15);
   - pools (§§ 7.16 to 7.18);
   - disconnection (§ 7.19, with § 33.1, see C13);
   - permit expiry (§ 7.20, see C8).
7. **The Building Official's decisions.**
   - Refusal under § 8.4: record the ground or grounds. Under Reading A of C9 an unlisted reason does not authorize a refusal. Written reasons follow contestable point C10.
   - Revocation under § 8.5.1, with notice under § 8.5.2.
   - Orders under § 8.7, each subject to applicable enactments, and reaching the owner's agent or constructor (§ 8.8).
   - Compliance with a served notice under § 8.9.
8. **The owner's duties.**
   - The permit duty: §§ 9.1 (fifteen classes, see C11 for "subject to Part 12") and 13.1.
   - Compliance and documents: § 9.2.
   - Entry at a reasonable time: § 9.4 (C12).
   - Site duties: § 9.5.
   - Damage costs: §§ 9.6 and 9.7, with the 30-day invoice and the tax-roll collection (C14).
   - The notice duties, each with its own hours or timing: §§ 9.8 to 9.14.
   - The Part 12 conditions: transfer, boundaries, alternative solutions.
   - The savings in §§ 9.3, 12.3 and 12.5 are checked as a rule against inference. No finding of compliance may rest on a Permit, a plan review or an inspection alone.
9. **Offences.**
   - Under § 32.1, count one offence per violation, and one per day it continues, with at least one per violation. The maximum fine is per offence; no minimum is stated.
   - Under § 32.4, an Owner is deemed liable for violations concerning work on their parcel, unless § 32.5 is proved on a balance of probabilities.
   - Under § 32.6, correction orders, the need for a Permit to correct, and the duty otherwise to comply survive that proof.

A finding is one of: satisfied, not satisfied, incomplete (a required input or step is missing), unresolved (a contestable point decides it and no reading is chosen), or not applicable (the step does not reach this thing). No step's finding is evidence for another step.

## Executable predicates

The Lean 4 definitions below cover selected branches only: the routing and edition decisions above. Every fact a branch consumes is an input. They run without imports on Lean 4.23.0.

```lean
namespace KamloopsBuilding

/-- A code edition, as a caller-supplied fact: the date (yyyymmdd) from
    which it is current, and a label. -/
structure Edition where
  currentFrom : Nat
  label : Nat
  deriving DecidableEq

/-- The edition current on `date`: the latest one current on or before it. -/
def currentEdition (eds : List Edition) (date : Nat) : Option Nat :=
  let live := eds.filter (fun e => e.currentFrom ≤ date)
  (live.foldl (fun (best : Option Edition) e =>
      match best with
      | none => some e
      | some b => if b.currentFrom ≤ e.currentFrom then some e else some b) none).map (·.label)

/-- § 4.2(a): the edition current on the date of application for the
    Building Permit. With no application date the text fixes none
    (contestable point C2); the predicate returns `none`, not a guess. -/
def codeEdition (eds : List Edition) (applicationDate : Option Nat) : Option Nat :=
  applicationDate.bind (currentEdition eds)

/-- Contestable point C3, as an input: do the § 4.5 terms freeze at the
    adoption-date edition, or float with § 4.2(a)? -/
inductive TermReading
  | frozenAtAdoption
  | floating
  deriving DecidableEq

/-- The edition that gives a § 4.5 term its meaning. `adoption` is the
    adoption date from the signing block, supplied by the caller. -/
def termEdition (r : TermReading) (eds : List Edition) (adoption : Nat)
    (applicationDate : Option Nat) : Option Nat :=
  match r with
  | .frozenAtAdoption => currentEdition eds adoption
  | .floating => codeEdition eds applicationDate

/-- § 7.1 and § 7.11. A § 6.4 exemption disapplies the bylaw. Otherwise
    the Work must (a) conform with the Building Code and the bylaw and
    (b) have a valid Permit, and a posted Stop Work Order lets only the
    remedial Work it requires continue. -/
def workLawful (exempt regulated conforms permitIssued stopWorkPosted remedialOnly : Bool) : Bool :=
  if exempt then true
  else if !regulated then true
  else conforms && permitIssued && (!stopWorkPosted || remedialOnly)

/-- § 6.4(h): a deck or patio under 600 mm, detached, with no walls or
    roof. The limit is strict. -/
def deckExempt (heightMm : Nat) (attached hasWalls hasRoof : Bool) : Bool :=
  decide (heightMm < 600) && !attached && !hasWalls && !hasRoof

/-- Contestable point C6, as an input: is the Building Official's opinion
    in § 6.4(d)(iii) an independent limb, or a qualifier on (i) and (ii)? -/
inductive WallReading
  | independentLimbs
  | opinionQualifies
  deriving DecidableEq

/-- § 6.4(d): a retaining wall under 1.2 m, or a compliant sequence of low
    walls, or one the Building Official considers not potentially unsafe. -/
def retainingWallExempt (r : WallReading) (heightMm : Nat) (sequenceOk notUnsafeOpinion : Bool) : Bool :=
  match r with
  | .independentLimbs => decide (heightMm < 1200) || sequenceOk || notUnsafeOpinion
  | .opinionQualifies => (decide (heightMm < 1200) || sequenceOk) && notUnsafeOpinion

/-- § 6.5: the existing-building limit holds only for a building built
    before enactment (C4 decides the date; the caller supplies the
    result), not under Construction, with an occupancy Permit, where
    neither the Building Code nor an express provision (§§ 6.7 to 6.10, or
    another enactment) requires the work. -/
def existingLimitApplies (builtBefore underConstruction hasOccupancyPermit
    codeProvides expressProvision : Bool) : Bool :=
  builtBefore && !underConstruction && hasOccupancyPermit && !codeProvides && !expressProvision

/-- § 32.1: one offence per violation, and one per day it continues; a
    violation that did not continue past its first day counts once. Each
    entry is one violation's number of days. -/
def offenceCount (daysPerViolation : List Nat) : Nat :=
  (daysPerViolation.map (fun d => max d 1)).sum

/-- §§ 32.4 and 32.5: an Owner's deemed liability, defeated by proof that
    the work came before their ownership. § 32.6 obligations (correction,
    a Permit to correct, compliance) are not modelled as defeasible: they
    do not depend on this proof. -/
def ownerDeemedLiable (provedPriorToOwnership : Bool) : Bool :=
  !provedPriorToOwnership

end KamloopsBuilding
```

What each definition models:
- `currentEdition` and `codeEdition`: the § 4.2(a) step, with C2 returned as `none`.
- `termEdition`: the § 4.5 step, with C3 as an input.
- `workLawful`: the § 7.1 gate and § 7.11 (step 4), after the step 2 exemption.
- `deckExempt` and `retainingWallExempt`: two step 2 exemptions, with C6 as an input.
- `existingLimitApplies`: the § 6.5 limit (step 5).
- `offenceCount` and `ownerDeemedLiable`: step 9.

The other prohibitions, the refusal and order powers, the owner's notice duties and the reconnection rule are specified in prose above and in the Rules review. They are not modelled here. The full implementation in this branch models the refusal readings (C9, C10), reconnection (C13), the expiry window (C8), the racking band (C15), the accessory-building and racking exemptions and the § 6.10 threshold.

## Limits

- The predicates take every conformity, permit, opinion and existing-building fact as an input. They decide routing and edition selection, not whether a building conforms to any code.
- Contestable points C1 to C15 are not settled by these predicates. Where a predicate depends on one, it takes the reading or the classification as an input (C3, C6), or returns no answer (C2). The others are outside this small model.
- No code edition or edition date is asserted. The predicates select among editions the caller lists.
- The full implementation in this branch (`CaLaw/Rules/KamBuilding1184.lean` and `KamBuilding1184Properties.lean`) is described in the Rules review. These predicates are a smaller, self-contained model of the same routing.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/204248/ and run `shasum -a 256` on it. The hash must match the Text file. Save the Lean block above as a file and run `lean` on it with Lean 4.23.0.
