# City of Kamloops · Tree Protection Bylaw No. 50-1 — Logic lift

This lift turns the [Rules review](rules.md) for this block into a decision procedure. The procedure is an ordered evaluation that returns one finding per check, never a single pass for a tree. It follows the [Text](text.md) edition, the City's consolidation of Bylaw No. 50-1, SHA-256 `5a6fe4e0ab610fb9d9ae8906eb52b179e808e4b9fb88c20a8526ab06b5fc6908`. The record indexes and describes the provisions only. It reproduces no bylaw text and no table values. Periods, thresholds and setbacks enter as caller-supplied facts, resolved against the pinned consolidation, and are never stated here as numbers.

Claim: none yet · Proposed block `kam-trees-50-1`

Reviewer status, stated plainly: the drafter is an AI agent (Claude Opus 5.5, via Claude Code). The Rules review and the implementation had two second readings by separate model runs (Claude and GPT-6.3 Astra). No human has reviewed this record, and no independent approval is asserted.

## Evaluation order

1. **Fix the land class.** Boulevard, other City Lands, or Private Lands. Record it with every later finding. Where the land class is not established, the tree stays unresolved and no later step runs. For §§ 4.3 and 11.1, a tree counts as on Private Lands by the trunk-share rule those sections state.
2. **Check City work under § 5.2.** It is exempt only if three facts all hold:
   - the work is by or under City authority;
   - it falls in one of the three listed classes;
   - where the City proposes to cut or to carry out a Tree-damaging Activity, the Director reviewed and approved the work first.

   If the exemption holds, the bylaw's other provisions return not applicable for this work, with one exception: § 5.2 reaches § 9.3 (E3), but City work on a Boulevard tree that § 9.4 covers still waits for the cost-sharing agreement (E2). If it fails, evaluation continues as for any Person.
3. **Boulevard.** For anyone but exempt City work, cutting, planting, pruning, spraying and Tree-damaging Activity on a Boulevard are not satisfied under §§ 9.2 and 9.3. No permit or exemption changes that. A request routes to the Department. If the tree is non-City, self-seeded or straddling, the § 9.4 cost-sharing precondition attaches to the City's work.
4. **Schedule "A" on City Lands.** For a tree on a Boulevard or other City Lands next to construction or development activity, the first-part guidelines apply. Cutting or Tree-damaging Activity is not satisfied, and the protection, security and relocation duties attach to the Person undertaking construction. The second-part construction-site guidelines are evaluated as their own checks, for the same Boulevard and City Lands trees. They do not reach private construction sites (E4).
5. **Permit override under § 6.5.** If the tree is identified in an issued Tree Cutting Permit, it may be cut only strictly per that permit. A cut outside the permit is not satisfied, whatever other route the Person claims, including § 5.1.
6. **The § 4.1 gate.** Cutting, or Tree-damaging Activity, is satisfied only through one of three routes, each recorded:
   - (i) a § 5.1 ground, for a Person on their own Private Lands, with the ground named;
   - (ii) a permit obtained first that specifically permits the Person to cut the tree, with every term complied with;
   - (iii) compliance with a Director requirement under Division Seven.

   § 5.1 is never available off the Person's own Private Lands. For Tree-damaging Activity, a permit that covers the activity satisfies route (ii), read with § 6.5 (E7).
7. **Permit path.** Application under § 6.1: the form, the fee (amounts are outside this procedure), no fee for Division Seven hazards, and one permit per parcel. Then the Director's optional steps under § 6.3. Then the decision under § 6.2: issued, issued with conditions, or refused. A refusal is reconsiderable under step 9, whichever section the Director cites (E8).
8. **Hazard path.** Division Seven runs on a Director determination that a Private Lands tree is a Hazardous Tree:
   - Notice under § 7.1 is served personally or by registered mail.
   - For mail, receipt is deemed the stated number of business days after posting. Business days skip weekends.
   - The removal deadline runs from delivery. For a mailed notice, delivery is the deemed receipt date (E9).
   - After the deadline, § 7.2 allows a Director request to Council for a remedial action requirement. It is a separate finding.
9. **Reconsideration.** A permit refusal or a § 7.1 notice is reconsiderable under § 8.1. Every refusal counts as a § 6.4 refusal (E8). A request is in time under § 8.2(a) if it is made on or after the day of receipt and within the window after it. It must also carry the § 8.2(b) particulars. Both parts are checked.
10. **After a contravention.** These are separate findings, each in addition to any offence:
    - Replacement under § 10.1 follows the land class: plant and maintain on Private Lands, pay the Replacement Cost Amount for City Lands. Any contravention that contributes to the cutting is enough (E5).
    - Root damage costs fall under § 11.1.
    - Offences are counted under §§ 12.3 and 12.4: per tree, and per day for each tree, with at least one per tree.

A finding is one of: satisfied, not satisfied, incomplete (a required input or step is missing), or not applicable (the step does not reach this tree). No step's finding is evidence for another step.

## Executable predicates

The Lean 4 definitions below cover selected branches only: the routing decisions above, not the bylaw's numbers, which enter as caller-supplied facts. They run without imports on Lean 4.23.0.

```lean
namespace KamloopsTrees

/-- Where the tree stands. A Boulevard is kept apart from other City Lands
    because Division Nine and the first part of Schedule "A" treat it
    separately. -/
inductive LandClass
  | boulevard
  | cityLands
  | privateLands
  deriving DecidableEq

/-- § 5.2: the City-work exemption. All three conditions are caller-supplied
    facts: the work is by or under City authority; it falls in one of the
    three listed classes (work on City Lands, public works or services, or
    removal of a Hazardous Tree under the bylaw); and, where the City
    proposes to cut or to carry out a Tree-damaging Activity, the Director
    has reviewed and approved the work first. -/
def cityWorkExempt (cityAuthority listedClass cityProposed directorApproved : Bool) : Bool :=
  cityAuthority && listedClass && (!cityProposed || directorApproved)

/-- § 4.1, the three routes out of the prohibition, as one gate. `ownerExempt`
    is a § 5.1 result (a Person on their own Private Lands, with one of the
    grounds (a) to (h) recorded), `permitCovers` and `permitComplied` are the
    two halves of route (ii), and `hazardDirected` is route (iii). -/
def section41Allows (ownerExempt permitCovers permitComplied hazardDirected : Bool) : Bool :=
  ownerExempt || (permitCovers && permitComplied) || hazardDirected

/-- Cutting a tree, evaluated in the order the Logic lift states. A § 5.2
    exemption is checked first. A Boulevard tree is then closed to everyone
    but the City (§§ 9.2 and 9.3). A tree on other City Lands next to
    construction or development activity is caught by the first Schedule "A"
    guideline. A tree identified in an issued permit must be cut strictly
    per that permit (§ 6.5), whatever other route is claimed. Otherwise
    § 4.1 decides. § 5.1 is never available off the Person's own Private
    Lands. -/
def cuttingLawful (land : LandClass) (cityExempt adjacentActivity
    identifiedInPermit cutPerPermit ownerExempt permitCovers permitComplied
    hazardDirected : Bool) : Bool :=
  if cityExempt then true
  else match land with
    | .boulevard => false
    | .cityLands =>
        if adjacentActivity then false
        else if identifiedInPermit && !cutPerPermit then false
        else section41Allows false permitCovers permitComplied hazardDirected
    | .privateLands =>
        if identifiedInPermit && !cutPerPermit then false
        else section41Allows ownerExempt permitCovers permitComplied hazardDirected

/-- § 9.4 against § 5.2 (E2): City work on a Boulevard tree that § 9.4
    covers (not planted by the City, self-seeded, or straddling the property
    line) proceeds only once the cost-sharing agreement is in place, even when
    `cityWorkExempt` holds. -/
def cityBoulevardWorkMayProceed (section94Applies costSharingAgreed : Bool) : Bool :=
  !section94Applies || costSharingAgreed

/-- § 8.1: the decisions open to reconsideration. Every permit refusal is a
    § 6.4 refusal, since § 6.4 covers refusal for any reason (E8), so any
    refusal is listed, as is a § 7.1 hazard notice; anything else is not. -/
inductive Decision
  | refusal
  | hazardNotice71
  | other
  deriving DecidableEq

def reconsiderable : Decision → Bool
  | .refusal => true
  | .hazardNotice71 => true
  | .other => false

/-- § 8.2(a): a request is in time when it is made on or after the day the
    notice was received and no later than the window after it. Days are
    caller-supplied day numbers; the window length is read from § 8.2(a). -/
def requestInTime (receiptDay requestDay window : Nat) : Bool :=
  decide (receiptDay ≤ requestDay) && decide (requestDay ≤ receiptDay + window)

/-- §§ 12.3 and 12.4: one offence per tree, and one per day that the
    offence continues. A tree whose offence lasted part of one day still
    counts once. Each list entry is one tree's number of days. -/
def offenceCount (daysPerTree : List Nat) : Nat :=
  (daysPerTree.map (fun d => max d 1)).sum

/-- § 10.1: the replacement route follows where the cut tree stood: plant
    and maintain on Private Lands, pay the Replacement Cost Amount for City
    Lands. A Boulevard is City Lands for this purpose. -/
inductive Replacement
  | plantAndMaintain
  | payReplacementCost
  deriving DecidableEq

def replacementRoute : LandClass → Replacement
  | .privateLands => .plantAndMaintain
  | .cityLands => .payReplacementCost
  | .boulevard => .payReplacementCost

end KamloopsTrees
```

What each definition models:
- `cityWorkExempt`: step 2.
- `cuttingLawful`: the order of steps 2 to 6 for a cutting.
- `section41Allows`: the step 6 gate.
- `cityBoulevardWorkMayProceed`: the § 9.4 gate on exempt City Boulevard work in step 2.
- `reconsiderable`: step 9's list.
- `requestInTime`: the § 8.2(a) window, with the window length as a parameter.
- `offenceCount`: step 10's offence count.
- `replacementRoute`: the § 10.1 split.

The permit application path, the hazard notice timing in business days, the § 9.4 cost split, the Schedule "A" duties and the setback rule are specified in prose above and in the Rules review. They are not modelled here. The full implementation in this PR models the business-day timing, and its generator checks the setback rows.

## Limits

- The predicates take every exemption ground, permit fact and hazard fact as an input. They decide routing, not whether a ground is made out on real facts.
- The predicates follow the nine adjudicated readings (E2, E3, E4, E5, E7, E8, E9, E10, E12). The three open points (E1, E6, E11) do not affect any modelled branch.
- The full implementation in this PR (`CaLaw/Rules/KamTrees501.lean` and `KamTrees501Properties.lean`) is described in the Rules review. These predicates are a smaller, self-contained model of the same routing.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/8156 and run `shasum -a 256` on it. The hash must match the Text file. Save the Lean block above as a file and run `lean` on it with Lean 4.23.0.
