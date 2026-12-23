import CaLaw.Lifts.CcDangerousOffenders

/-!
# Criminal Code, dangerous and long-term offenders

The reference predicates interpret the *conditions* in the 75 conditional
records of cc-dangerous-offenders. They assume the actor, forum and subject
of each rule. They do not adjudicate evidence, resolve overrides, impose
sentences or prove an exhaustive historical consolidation.

A historical date is the date of the legislative version, not the date of
trial. Dates are valid YYYYMMDD values supplied by the caller. The caller
also determines calendar anniversaries, clear days, and which convictions
individually qualify for each count. In particular, subsection 752.01(b)
does not import the two-year term threshold from (a).
-/
namespace CaLaw.Meaning.DangerousOffenders
open CaLaw.Lifts.CcDangerousOffenders

/-- A nonempty intersection with a listed group of offence findings. -/
def listed (xs : List Bool) : Prop := true ∈ xs

@[simp] private theorem listed_cons (v : Bool) (vs : List Bool) :
    listed (v :: vs) ↔ v = true ∨ listed vs := by
  simp [listed, eq_comm]

@[simp] private theorem listed_empty : ¬ listed [] := by simp [listed]

def completedOrInchoate (c : CaseFacts) : Prop :=
  c.completed ∨ c.attempt ∨ c.conspiracy

/-- Section 752, primary designated offence, paragraphs (a) through (d).
    The former s. 246(1) conviction must have the listed intent. -/
def primaryList (c : CaseFacts) : Prop :=
  listed [c.offence151, c.offence152, c.offence153, c.offence155,
    c.offence239, c.offence244, c.offence267, c.offence268, c.offence271,
    c.offence272, c.offence273, c.offence279sub1] ∨
  (c.c34VersionKnown ∧ c.versionDateCount < 19830104 ∧
    (listed [c.offence144, c.offence145, c.offence149, c.offence156, c.offence245sub2] ∨
      (c.offence246sub1 ∧ c.intendsListedHistoricalOffence))) ∨
  (c.enactedByChapter125section19 ∧ listed [c.offence246p1, c.offence246p2, c.offence246p3]) ∨
  (c.c34VersionKnown ∧ c.versionDateCount < 19880101 ∧
    listed [c.offence146sub1, c.offence153sub1a])

/-- Designated offences, paragraphs (b), (c) and (c.1). The last cutoff
    is 30 days after assent to S.C. 2014, c. 25 on November 6, 2014. -/
def otherDesignatedList (c : CaseFacts) : Prop :=
  listed [c.offence81a, c.offence81b, c.offence85, c.offence87, c.offence98,
    c.offence98p1, c.offence153p1, c.offence163p1, c.offence170, c.offence171,
    c.offence172p1, c.offence172p2, c.offence245, c.offence266, c.offence269,
    c.offence269p1, c.offence270sub1a, c.offence273p3, c.offence279sub2,
    c.offence279p01, c.offence279p011, c.offence279p02, c.offence279p03,
    c.offence279p1, c.offence280, c.offence281, c.offence286p1sub2,
    c.offence286p2, c.offence286p3, c.offence320p13, c.offence320p14sub1,
    c.offence320p14sub2, c.offence320p14sub3, c.offence320p15,
    c.offence320p16, c.offence320p17, c.offence344, c.offence348] ∨
  (c.c34VersionKnown ∧ c.versionDateCount < 19880101 ∧
    listed [c.offence146sub2, c.offence148, c.offence166, c.offence167]) ∨
  (c.former212VersionKnown ∧ c.versionDateCount < 20141206 ∧
    listed [c.offence212sub1, c.offence212sub2, c.offence212sub2p1, c.offence212sub4])

def seriousA (c : CaseFacts) : Prop :=
  c.indictable ∧ c.notTreasonOrHighTreason ∧ c.notFirstOrSecondDegreeMurder ∧
  (c.lifeMaximum ∨ (c.maximumKnown ∧ 10 ≤ c.maximumYears)) ∧
  (c.violenceAgainstAnother ∨ c.attemptedViolenceAgainstAnother ∨
    c.actualOrLikelyDangerToAnother ∨ c.actualOrLikelySeverePsychologicalDamage)

/-- Paragraph (b) includes attempts but has no independent conspiracy route. -/
def seriousB (c : CaseFacts) : Prop :=
  (c.completed ∨ c.attempt) ∧
  listed [c.offence151, c.offence152, c.offence153, c.offence153p1, c.offence171p1,
    c.offence172p1, c.offence172p2, c.offence271, c.offence272, c.offence273]

def noticeContext (c : CaseFacts) : Prop :=
  c.offenceDateKnown ∧ 20260718 ≤ c.offenceDateCount ∧ c.foundGuilty ∧
  c.prosecutorFindsSeriousPersonalInjury

def threatContext (c : CaseFacts) : Prop :=
  c.applicationAfterReport7521 ∧ c.courtSatisfiedParagraphAConviction ∧ c.establishedThreat

def lateApplication (c : CaseFacts) : Prop :=
  c.beforeSentenceNoticeBothApplications ∧ c.applicationAfterSentencing ∧ c.intervalKnown ∧
  c.applicationDateCount ≤ c.sixMonthDeadlineCount ∧ c.relevantEvidenceNowAvailable ∧
  c.notReasonablyAvailableAtSentence

def longTermPredicate (c : CaseFacts) : Prop :=
  c.convicted ∧
  (listed [c.offence151, c.offence152, c.offence153, c.offence153p1, c.offence163p1,
    c.offence170, c.offence171, c.offence171p1, c.offence172p1, c.offence172p2,
    c.offence173sub2, c.offence271, c.offence272, c.offence273, c.offence279p011,
    c.offence279p02sub2, c.offence279p03sub2, c.offence286p1sub2,
    c.offence286p2sub2, c.offence286p3sub2] ∨ c.seriousSexualConductInOtherConviction)

def supervisionStart (c : CaseFacts) : Prop :=
  c.subjectToSupervision ∧ c.predicateSentenceCompleted ∧ c.allOtherImprisonmentCompleted

def breach (c : CaseFacts) : Prop :=
  (c.failureToComply ∨ c.refusalToComply) ∧ c.longTermSupervision ∧ c.noReasonableExcuse

def indeterminateCustody (c : CaseFacts) : Prop :=
  c.custody ∧ c.indeterminatePenitentiarySentence

/-- Conditions are indexed by the immutable statutory rule IDs below.
    For 753(2), 753(4.1) and 753.01(5)–(6), a positive answer identifies
    the exception. For 754(1) it identifies compliance with the safeguards.
    The similar-offence qualification in 753.1(2)(b)(ii) follows English. -/
def reference (c : CaseFacts) : Gate → Prop
  | .g0 | .g1 | .g2 => c.withinCriminalCode
  | .g3 | .g5 => c.partXXIV
  | .g4 => c.partXXIV ∧ completedOrInchoate c ∧ (primaryList c ∨ otherDesignatedList c)
  | .g6 => c.partXXIV ∧ completedOrInchoate c ∧ primaryList c
  | .g7 => c.partXXIV ∧ (seriousA c ∨ seriousB c)
  | .g8 => noticeContext c ∧ c.designated ∧ 2 ≤ c.priorDesignatedWithTwoYearTermCount
  | .g9 => noticeContext c ∧ (c.intimatePartner ∨ c.partnerFamily ∨ c.offenderFamily) ∧
      2 ≤ c.priorDesignatedOrSeriousAgainstListedPersonsCount
  | .g10 => c.prosecutorApplies ∧ (c.convictedSeriousPersonalInjury ∨ c.convicted7531sub2a) ∧
      (c.reasonableGroundsDangerousFinding ∨ c.reasonableGroundsLongTermFinding)
  | .g11 => c.remand7521
  | .g12 | .g15 => c.prosecutorApplies ∧ c.courtSatisfiedGroundsForExtension
  | .g13 => c.prosecutorApplies ∧ c.priorDangerousFinding ∧
      (c.subsequentSeriousInjuryConviction ∨ c.subsequent7533BreachConviction)
  | .g14 => c.remand75301
  | .g16 => threatContext c ∧ c.repetitiveBehaviourIncludingOffence ∧
      c.failureOfRestraint ∧ c.likelyFutureDeathInjuryOrSeverePsychologicalDamage
  | .g17 => threatContext c ∧ c.persistentAggressionIncludingOffence ∧
      c.substantialIndifferenceToForeseeableConsequences
  | .g18 => threatContext c ∧ c.brutalityCompelsConclusion ∧ c.unlikelyFutureInhibitionByNormalRestraint
  | .g19 => c.applicationAfterReport7521 ∧ c.courtSatisfiedParagraphBConviction ∧
      c.sexualConductIncludingOffence ∧ c.failedImpulseControl ∧ c.likelyHarmThroughFutureFailure
  | .g20 => c.primaryConviction ∧ c.appropriateTermKnown ∧ 2 * 12 ≤ c.appropriateMonths ∧
      2 ≤ c.priorPrimaryWithTwoYearTermCount
  | .g21 | .g22 => lateApplication c
  | .g23 => c.dangerousFinding ∧ c.subjectToProtectionTest
  | .g24 => c.dangerousFinding ∧ c.courtSatisfiedFromHearing ∧
      (c.reasonableProtectionByB ∨ c.reasonableProtectionByC)
  | .g25 => lateApplication c ∧ c.applicationAfterServiceStarted ∧ c.specifiedDisposition
  | .g26 | .g27 => c.noDangerousFinding
  | .g28 => c.laterConvictionReportFiled
  | .g29 => c.applicationSeeksIndeterminateDetention ∧ c.courtSatisfiedFromHearing ∧
      (c.reasonableProtectionBySentenceAlone ∨ c.reasonableProtectionWithFreshSupervision)
  | .g30 => c.applicationSeeksNewSupervision ∧ c.courtSatisfiedFromHearing ∧
      c.reasonableProtectionBySentenceAlone
  | .g31 => c.witnessVictim ∧ c.offenderConvictedOfThatOffence
  | .g32 => c.applicationAfterReport7521 ∧ c.appropriateTermKnown ∧ 2 * 12 ≤ c.appropriateMonths ∧
      c.substantialReoffendingRisk ∧ c.reasonableProspectCommunityControl
  | .g33 => longTermPredicate c ∧ c.repetitiveBehaviourIncludingOffence ∧
      c.likelyFutureDeathInjuryOrSeverePsychologicalDamage
  | .g34 => longTermPredicate c ∧ c.sexualConductIncludingOffence ∧
      c.likelyFutureHarmThroughSimilarOffences
  | .g35 => c.longTermFinding ∧ c.exception7531sub3p1Inapplicable
  | .g36 => c.longTermFinding ∧ c.subjectTo755Limits
  | .g37 => c.longTermFinding ∧ lateApplication c ∧ c.applicationAfterServiceStarted ∧ c.convertedUnder753sub5a
  | .g38 => c.noLongTermFinding
  | .g39 => supervisionStart c
  | .g40 => supervisionStart c ∧ c.noImprisonmentRequired
  | .g41 => c.noLongerSubstantialReoffendingRiskAndDanger ∧
      (c.supervisedOffenderApplies ∨ c.boardMemberApplies ∨ (c.paroleSupervisorApplies ∧ c.boardApproves))
  | .g42 | .g43 => c.reductionApplication7532 ∨ c.terminationApplication7532
  | .g44 => breach c
  | .g45 => breach c ∧ c.indictment
  | .g46 => breach c ∧ c.summary
  | .g47 => c.charged7533
  | .g48 => c.charged7533 ∧ (c.discoveryOutsideProvince ∨ c.arrestOutsideProvince ∨ c.custodyOutsideProvince)
  | .g49 | .g50 => c.subjectToSupervision ∧ c.newStatutoryOffence ∧ c.imprisonmentForNewOffence
  | .g51 => c.partApplication ∧ c.provincialAGConsent ∧ c.noticeAfterApplication ∧
      c.basisStated ∧ 7 ≤ c.clearDays ∧ (c.filedWithClerk ∨ c.filedWithProvincialJudge)
  | .g52 => c.partApplication
  | .g53 => c.partApplication ∧ c.admissionsAboutNoticeAllegations
  | .g54 => (c.purportedNomination ∨ c.purportedConsent) ∧ c.apparentAGSignature ∧ c.noContraryEvidence
  | .g55 => c.lifeImprisonment
  | .g56 => c.allConcurrentPeriodsAggregated
  | .g57 => c.evidence757AtIssue
  | .g58 => c.dangerousStatusIssue ∨ c.longTermStatusIssue ∨ c.sentenceUnderPart ∨ c.orderUnderPart
  | .g59 => c.partApplicationHearing ∧ c.noException758
  | .g60 => c.partApplicationHearing ∧ c.inPrison
  | .g61 => c.partApplicationHearing ∧ c.notInPrison
  | .g62 => c.partApplicationHearing ∧ c.misconductInterrupts ∧ c.continuationInPresenceInfeasible
  | .g63 => c.partApplicationHearing ∧ c.courtSetsProperConditions
  | .g64 | .g72 => c.dangerousFinding ∨ c.longTermFinding
  | .g65 => c.challengePartXXIVDecision
  | .g66 | .g67 | .g68 | .g71 => c.appeal759BeforeAppealCourt
  | .g69 => c.appeal759BeforeAppealCourt ∧ c.appellateCourtDecides
  | .g70 => c.appealCourtImposesSentence759
  | .g73 => indeterminateCustody c
  | .g74 => indeterminateCustody c ∧ c.sentenceDateKnown ∧ c.sentenceDateCount < 19771015

set_option maxHeartbeats 1500000 in
theorem correct (c : CaseFacts) (g : Gate) :
    evaluate c g = true ↔ reference c g := by
  cases g <;> simp [evaluate, reference, completedOrInchoate, primaryList, otherDesignatedList,
    seriousA, seriousB, noticeContext, threatContext, lateApplication, longTermPredicate,
    supervisionStart, breach, indeterminateCustody, and_assoc, or_assoc]

  intro _
  rw [← and_or_left]
  simp only [or_assoc]

/-- The designation implication is structural, without an independent
    assumption that someone has already classified this offence. -/
theorem primary_implies_designated (c : CaseFacts) (h : evaluate c .g6 = true) :
    evaluate c .g4 = true := by
  obtain ⟨part, mode, offence⟩ := (correct c .g6).mp h
  exact (correct c .g4).mpr ⟨part, mode, Or.inl offence⟩

/-- Both post-service paths require the same late-application exception. -/
theorem after_service_requires_exception (c : CaseFacts)
    (h : evaluate c .g25 = true ∨ evaluate c .g37 = true) :
    evaluate c .g21 = true ∧ evaluate c .g22 = true := by
  have late : lateApplication c := by
    rcases h with a | b
    · exact ((correct c .g25).mp a).1
    · exact ((correct c .g37).mp b).2.1
  exact ⟨(correct c .g21).mpr late, (correct c .g22).mpr late⟩

/-- Only the supervisor requires Board approval. In this branch no
    application by the offender or a Board member is being considered. -/
theorem supervisor_needs_approval (c : CaseFacts)
    (offender : c.supervisedOffenderApplies = false) (member : c.boardMemberApplies = false)
    (supervisor : c.paroleSupervisorApplies = true) :
    evaluate c .g41 = true ↔
      c.noLongerSubstantialReoffendingRiskAndDanger ∧ c.boardApproves := by
  simp [correct, reference, offender, member, supervisor]

/-- Exclusive, exhaustive breach routes require a prosecution election.
    The raw facts themselves do not impose that consistency invariant. -/
theorem breach_routes (c : CaseFacts) (route : c.indictment ≠ c.summary) :
    ((evaluate c .g45 = true ∨ evaluate c .g46 = true) ↔ evaluate c .g44 = true) ∧
    ¬(evaluate c .g45 = true ∧ evaluate c .g46 = true) := by
  cases hi : c.indictment <;> cases hs : c.summary <;>
    simp_all [correct, reference]

theorem historical_subset (c : CaseFacts) (h : evaluate c .g74 = true) :
    evaluate c .g73 = true := by
  exact (correct c .g73).mpr ((correct c .g74).mp h).1

/-- Pin gate numbers to reviewed rule IDs. -/
def ruleId : Gate → String
  | .g0 => "CC-2-INTIMATE-PARTNER"
  | .g1 => "CC-2-PRISON"
  | .g2 => "CC-2-SUPERIOR-CRIMINAL-COURT"
  | .g3 => "CC-752-COURT"
  | .g4 => "CC-752-DESIGNATED"
  | .g5 => "CC-752-SUPERVISION"
  | .g6 => "CC-752-PRIMARY"
  | .g7 => "CC-752-SERIOUS"
  | .g8 => "CC-752.01-A"
  | .g9 => "CC-752.01-B"
  | .g10 => "CC-752.1-1"
  | .g11 => "CC-752.1-2"
  | .g12 => "CC-752.1-3"
  | .g13 => "CC-753.01-1"
  | .g14 => "CC-753.01-2"
  | .g15 => "CC-753.01-3"
  | .g16 => "CC-753-1-A-I"
  | .g17 => "CC-753-1-A-II"
  | .g18 => "CC-753-1-A-III"
  | .g19 => "CC-753-1-B"
  | .g20 => "CC-753-1.1"
  | .g21 => "CC-753-2"
  | .g22 => "CC-753-3"
  | .g23 => "CC-753-4"
  | .g24 => "CC-753-4.1"
  | .g25 => "CC-753-4.2"
  | .g26 => "CC-753-5-A"
  | .g27 => "CC-753-5-B"
  | .g28 => "CC-753.01-4"
  | .g29 => "CC-753.01-5"
  | .g30 => "CC-753.01-6"
  | .g31 => "CC-753.02"
  | .g32 => "CC-753.1-1"
  | .g33 => "CC-753.1-2-B-I"
  | .g34 => "CC-753.1-2-B-II"
  | .g35 => "CC-753.1-3-A"
  | .g36 => "CC-753.1-3-B"
  | .g37 => "CC-753.1-3.1"
  | .g38 => "CC-753.1-6"
  | .g39 => "CC-753.2-1"
  | .g40 => "CC-753.2-2"
  | .g41 => "CC-753.2-3"
  | .g42 => "CC-753.2-3-ONUS"
  | .g43 => "CC-753.2-4"
  | .g44 => "CC-753.3-1"
  | .g45 => "CC-753.3-1-A"
  | .g46 => "CC-753.3-1-B"
  | .g47 => "CC-753.3-2"
  | .g48 => "CC-753.3-2-CONSENT"
  | .g49 => "CC-753.4-1"
  | .g50 => "CC-753.4-2"
  | .g51 => "CC-754-1"
  | .g52 => "CC-754-2"
  | .g53 => "CC-754-3"
  | .g54 => "CC-754-4"
  | .g55 => "CC-755-1"
  | .g56 => "CC-755-2"
  | .g57 => "CC-757"
  | .g58 => "CC-757-ADMIT"
  | .g59 => "CC-758-1"
  | .g60 => "CC-758-1-A"
  | .g61 => "CC-758-1-B"
  | .g62 => "CC-758-2-A"
  | .g63 => "CC-758-2-B"
  | .g64 => "CC-759-1"
  | .g65 => "CC-759-2"
  | .g66 => "CC-759-3-A-I"
  | .g67 => "CC-759-3-A-II"
  | .g68 => "CC-759-3-B"
  | .g69 => "CC-759-4"
  | .g70 => "CC-759-6"
  | .g71 => "CC-759-7"
  | .g72 => "CC-760"
  | .g73 => "CC-761-1"
  | .g74 => "CC-761-2"

set_option maxHeartbeats 1000000 in
theorem lookup (g : Gate) : gateFor (ruleId g) = some g := by
  cases g <;> rfl

theorem applies_correct (r : CaLaw.Rules.Rule) (g : Gate) (id : r.id = ruleId g)
    (c : CaseFacts) : applies r c = some true ↔ reference c g := by
  simp [applies, id, lookup, correct]

/-- For a paragraph (b) attempt the ten-year maximum is irrelevant. -/
theorem attempt_without_ten_year_maximum :
    evaluate { partXXIV := true, attempt := true, offence151 := true,
               maximumKnown := true, maximumYears := 5 } .g7 = true := by decide

/-- A conspiracy is primary here, but those facts alone cannot establish
    the serious-personal-injury predicate. -/
theorem primary_not_sufficient_for_serious :
    ∃ c, evaluate c .g6 = true ∧ evaluate c .g7 = false := by
  exact ⟨{ partXXIV := true, conspiracy := true, offence151 := true }, by decide⟩

theorem before_transition (c : CaseFacts) (earlier : c.offenceDateCount < 20260718) :
    evaluate c .g8 = false ∧ evaluate c .g9 = false := by
  simp [evaluate, Nat.not_le.mpr earlier]

end CaLaw.Meaning.DangerousOffenders
