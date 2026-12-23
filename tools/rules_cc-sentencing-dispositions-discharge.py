#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6 (condition lift only)
# Reader: OpenAI Codex GPT-6 (same-family second reading of the lift)
# Drafter: OpenAI GPT-6
# Reader: OpenAI GPT-6, separate blind bilingual second reading (same family).
"""Encode Criminal Code ss. 730–732, including s. 731.1.

Steward-approved child of claim #1280, statement hash stmt-7f28dbe9.
The pinned English and French source, temporal boundaries, definition
closure and pre-draft goldens are recorded with the verification packet.
"""


import html
import json
import os
import re
import sys
from collections import Counter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml")
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "SentencingDischarge.lean")
CHAPTER = "C-46"
BLOCK = "cc-sentencing-dispositions-discharge"
JSON_OUT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")
NAMESPACE = "CaLaw.Rules.SentencingDischarge"
KINDS = {"duty", "power", "permission", "prohibition", "definition", "applicationGate", "saving"}
OKINDS = {"subjectTo", "exception", "deeming", "forGreaterCertainty"}
EXTERNAL_DEFINITIONS = {
    "cc-foundations-general": "CC-2-AG",
    "cc-parties-defences": "CC-2-ORG",
}


def norm_text(s):
    return re.sub(
        r"\s+", " ",
        html.unescape(s)
        .replace("\u2019", "'").replace("\u2018", "'")
        .replace("\u201c", '"').replace("\u201d", '"')
        .replace("\u00a0", " "),
    ).strip()


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    return norm_text(s)


def section_texts(xml_path):
    text = open(xml_path, encoding="utf-8", errors="replace").read()
    body = text.split("<Body", 1)[1].split("</Body>", 1)[0]
    out = {}
    for m in re.finditer(r"<Section\b[^>]*>(.*?)</Section>", body, re.S):
        inner = m.group(1)
        lm = re.search(r"<Label>([^<]+)</Label>", inner)
        if not lm:
            continue
        label = lm.group(1).strip()
        if label not in out:
            out[label] = strip_tags(inner)
    return out


def load_section_labels(xml_path):
    if os.path.exists(CACHE):
        cache = json.load(open(CACHE, encoding="utf-8"))
        for a in cache.get("en-acts", []):
            if a.get("chapter") == CHAPTER:
                return [s["label"] for s in a["sections"] if s.get("ctx") == "body"]
    return list(section_texts(xml_path).keys())


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def lean_name(rid):
    return "r_" + re.sub(r"[^A-Za-z0-9_]", "_", rid)


def R(rid, prov, sec, kind, actor, stmt, quote, conds=None, overrides=None, amounts=None, def_links=None):
    return {
        "id": rid,
        "provision": prov,
        "section": sec,
        "kind": kind,
        "actor": actor,
        "statement": stmt,
        "conditions": conds or [],
        "overrides": overrides or [],
        "quote": quote,
        "formula": None,
        "amounts": amounts or [],
        "defLinks": def_links or [],
    }


def O(kind, target, words, note=""):
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }



DATA = [
    R(
        "CC-730-1", "730(1)", "730", "power", "the court before which the accused appears",
        "The court may discharge the accused by order, absolutely or subject to the conditions of a probation order under s. 731(2), instead of entering a conviction. Bilingual gap: the French describes an offence with no statutory minimum or an offence not punishable by fourteen years or life. The English requires both negative eligibility descriptions to hold. Cases where only one French eligibility limb is met remain open for shared-meaning adjudication.",
        "instead of convicting the accused, by order direct that the accused be discharged absolutely or on the conditions prescribed in a probation order made under subsection 731(2)",
        conds=[
            "The accused is not an organization and pleads guilty to or is found guilty of the offence.",
            "The common modeled case is an offence with no prescribed minimum that is not punishable by imprisonment for fourteen years or for life. Where only one of those negatives holds, the narrower English and the literal French or differ, and the rule gives no conclusion.",
            "The court considers discharge in the accused's best interests and consistent with the public interest in the sense that it is not contrary to that interest.",
        ],
        amounts=[["excluded term of imprisonment (years)", 14, 1]],
        def_links=["CC-2-ORG"],
    ),
    R(
        "CC-730-2", "730(2)", "730", "applicationGate", "the accused subject to the appearance notice, summons, undertaking or release order",
        "The appearance notice, summons, undertaking or release order issued to, given or entered into by the accused continues in force until disposition under s. 730(1). Part XVI and the instrument's own terms govern the continuation. If the court, judge or justice orders the accused into custody pending that disposition at the time of the plea or finding, the instrument does not continue under this subsection.",
        "the appearance notice, summons, undertaking or release order issued to, given or entered into by the accused continues in force",
        conds=[
            "The accused has not been taken into custody or was released from custody under a provision of Part XVI.",
            "The accused pleads guilty or is found guilty and has not been convicted.",
            "Continuation lasts until disposition under s. 730(1), subject to Part XVI and the instrument's own terms.",
            "At the plea or finding, the court, judge or justice does not order custody pending the s. 730(1) disposition.",
        ],
        overrides=[
            O("subjectTo", "Part XVI", "Subject to Part XVI", "Part XVI and its transitional rules are outside this slice."),
            O("subjectTo", "terms of the appearance notice, summons, undertaking or release order", "subject to its terms"),
            O("exception", "custody order pending disposition", "unless, at the time the accused pleads guilty or is found guilty, the court, judge or justice orders that the accused be taken into custody pending such a disposition"),
        ],
    ),
    R(
        "CC-730-3", "730(3)", "730", "definition", "the Act",
        "An offender discharged under s. 730(1) is treated as having no conviction for that offence, subject to the special appeal and autrefois convict rules in paragraphs (a) to (c).",
        "the offender shall be deemed not to have been convicted of the offence except that",
        conds=["A court directs under s. 730(1) that the offender be discharged of the offence."],
        overrides=[
            O("deeming", "conviction status for the discharged offence", "shall be deemed not to have been convicted of the offence"),
            O("exception", "730(3)(a)", "except that"),
            O("exception", "730(3)(b)", "except that"),
            O("exception", "730(3)(c)", "except that"),
        ],
    ),
    R(
        "CC-730-3A", "730(3)(a)", "730", "permission", "the discharged offender",
        "The offender may appeal the determination of guilt treating it as a conviction for the offence.",
        "the offender may appeal from the determination of guilt as if it were a conviction in respect of the offence",
        conds=["The offender is discharged of the offence under s. 730(1)."],
        overrides=[O("deeming", "appeal treatment of the determination of guilt", "as if it were a conviction in respect of the offence")],
    ),
    R(
        "CC-730-3B", "730(3)(b)", "730", "permission", "the Attorney General, with the informant or the informant's agent also eligible in summary conviction proceedings",
        "An authorized appellant may appeal the court's decision to withhold conviction, treating that decision as an acquittal judgment or verdict for the offence or a dismissal of the information against the offender.",
        "may appeal from the decision of the court not to convict the offender of the offence as if that decision were a judgment or verdict of acquittal of the offence or a dismissal of the information against the offender",
        conds=[
            "The court discharges the offender under s. 730(1) instead of entering a conviction.",
            "The informant and the informant's agent have this route only in summary conviction proceedings.",
        ],
        overrides=[O("deeming", "appeal treatment of the decision not to convict", "as if that decision were a judgment or verdict of acquittal of the offence or a dismissal of the information against the offender")],
        def_links=["CC-2-AG"],
    ),
    R(
        "CC-730-3C", "730(3)(c)", "730", "permission", "the discharged offender",
        "The discharged offender may plead autrefois convict against a subsequent charge relating to the discharged offence.",
        "the offender may plead autrefois convict in respect of any subsequent charge relating to the offence",
        conds=["The offender is discharged under s. 730(1), and the later charge relates to the same offence."],
    ),
    R(
        "CC-730-4A", "730(4)", "730", "power", "the court that made the probation order",
        "The original court may revoke the discharge, convict the offender of the discharged offence and impose any sentence that could have been imposed had the offender been convicted at the time of discharge. It may act in addition to or instead of its authority under s. 732.2(5). Bilingual gap: s. 732.2(5)(a) connects expiry and no appeal with and in English and ou in French. The disputed one-limb situations are withheld.",
        "revoke the discharge, convict the offender of the offence to which the discharge relates and impose any sentence that could have been imposed if the offender had been convicted at the time of discharge",
        conds=[
            "The offender is bound by a probation order made when the offender was directed to be discharged under s. 730.",
            "The offender is convicted of an offence, including an offence under s. 733.1.",
            "The original court acts at a time when it could act under s. 732.2(5): on the narrower reading the appeal period has expired and the offender has not appealed, or a conviction appeal has been dismissed, or the offender has notified the convicting court in writing of the election not to appeal or the abandonment of the appeal.",
        ],
    ),
    R(
        "CC-730-4B", "730(4)", "730", "prohibition", "a party seeking to appeal the resulting conviction",
        "An appeal from the conviction entered under s. 730(4) does not lie if the original discharge order was appealed.",
        "no appeal lies from a conviction under this subsection where an appeal was taken from the order directing that the offender be discharged",
        conds=[
            "The conviction is entered under s. 730(4).",
            "An appeal was taken from the order directing the discharge.",
        ],
    ),
    R(
        "CC-731-1A", "731(1)(a)", "731", "power", "the court",
        "The court may suspend the passing of sentence and direct release on the conditions set in a probation order.",
        "if no minimum punishment is prescribed by law, suspend the passing of sentence and direct that the offender be released on the conditions prescribed in a probation order",
        conds=[
            "The offender is convicted of an offence with no minimum punishment prescribed by law.",
            "The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character.",
        ],
    ),
    R(
        "CC-731-1B", "731(1)(b)", "731", "power", "the court",
        "The court may, in addition to imposing a fine or a term of imprisonment of no more than two years, direct the offender to comply with the conditions set in a probation order.",
        "in addition to fining or sentencing the offender to imprisonment for a term not exceeding two years, direct that the offender comply with the conditions prescribed in a probation order",
        conds=[
            "The offender is convicted of an offence.",
            "The court imposes a fine or sentences the offender to imprisonment for a term of at most two years.",
            "The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character.",
        ],
        amounts=[["maximum custodial term (years)", 2, 1]],
    ),
    R(
        "CC-731-2", "731(2)", "731", "power", "the court",
        "The court may make a probation order when it discharges the accused under s. 730(1).",
        "A court may also make a probation order where it discharges an accused under subsection 730(1)",
        conds=["The court discharges the accused under s. 730(1)."],
    ),
    R(
        "CC-731.1-1", "731.1(1)", "731.1", "duty", "the court",
        "Before making a probation order the court must consider whether s. 109 or s. 110 applies.",
        "Before making a probation order, the court shall consider whether section 109 or 110 is applicable",
        conds=["Before the court makes the probation order."],
    ),
    R(
        "CC-731.1-2", "731.1(2)", "731.1", "saving", "the court assessing the effect of a probation order",
        "A probation condition under s. 732.1(3)(d) does not affect the operation of ss. 109 and 110.",
        "For greater certainty, a condition of a probation order referred to in paragraph 732.1(3)(d) does not affect the operation of section 109 or 110",
        conds=["The probation order contains a condition referred to in s. 732.1(3)(d)."],
        overrides=[
            O("forGreaterCertainty", "109", "For greater certainty", "This saving leaves the operation of both ss. 109 and 110 intact."),
            O("forGreaterCertainty", "110", "For greater certainty"),
        ],
    ),
    R(
        "CC-732-1A", "732(1)(a)", "732", "power", "the sentencing court (the French specifies the court that both convicts and sentences; separate-court cases are withheld)",
        "The court may order the sentence to be served intermittently at the times specified in the order.",
        "that the sentence be served intermittently at such times as are specified in the order",
        conds=[
            "The court imposes imprisonment of at most ninety days on an offender convicted of an offence, whether for fine default or otherwise.",
            "The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character, and expressly describes the court as the one that convicts and sentences.",
            "The court has regard to the availability of appropriate accommodation to ensure compliance with the sentence. The French refers to an establishment suitable for serving the sentence.",
        ],
        amounts=[["maximum intermittent sentence (days)", 90, 1]],
    ),
    R(
        "CC-732-1B", "732(1)(b)", "732", "power", "the sentencing court (the French specifies the court that both convicts and sentences; separate-court cases are withheld)",
        "The court may require the offender to comply with the conditions in a probation order during periods outside confinement while the intermittent sentence is being served. The English also allows compliance on release after completion if the court so orders. The French refers to the conditions in the order without repeating ‘probation’ and requires compliance on leaving prison without the express English qualification. The order terminology and disputed post-completion cases remain bilingual gaps.",
        "that the offender comply with the conditions prescribed in a probation order when not in confinement during the period that the sentence is being served and, if the court so orders, on release from prison after completing the intermittent sentence",
        conds=[
            "The court imposes imprisonment of at most ninety days on an offender convicted of an offence, whether for fine default or otherwise.",
            "The court has regard to the age and character of the offender, the nature of the offence, the circumstances of its commission and the availability of appropriate accommodation. The French uses réputation for character, describes accommodation suitable for serving the sentence, and expressly describes the court as the one that convicts and sentences.",
            "Two alternatives govern the timing. The interim limb applies when the offender is outside confinement during service. The English post-completion limb applies on release after completion if the court orders compliance. The French adds compliance on leaving prison without that express qualification; disputed post-completion cases are withheld.",
        ],
        amounts=[["maximum intermittent sentence (days)", 90, 1]],
    ),
    R(
        "CC-732-2", "732(2)", "732", "permission", "the offender ordered to serve intermittently (French: an offender already serving intermittently)",
        "The offender may apply to the court that imposed the sentence for leave to serve the sentence on consecutive days. The English describes an offender ordered to serve intermittently, while the French describes an offender already serving the sentence. Applicability to a pre-service request is a bilingual gap.",
        "on giving notice to the prosecutor, apply to the court that imposed the sentence to allow it to be served on consecutive days",
        conds=[
            "The English describes an offender ordered to serve intermittently. The French describes an offender already serving intermittently. An application made before the offender begins serving the intermittent sentence presents a bilingual gap.",
            "The offender gives notice to the prosecutor.",
            "The application is made to the court that imposed the sentence.",
        ],
    ),
    R(
        "CC-732-3", "732(3)", "732", "duty", "the offender subject to the intermittent sentence (French: the offender already serving it)",
        "The unexpired portion of the intermittent sentence is to be served on consecutive days unless the court directs otherwise. The English speaks of being subject to the intermittent sentence, while the French speaks of already serving it. Applicability before service begins is a bilingual gap.",
        "the unexpired portion of the intermittent sentence shall be served on consecutive days unless the court otherwise orders",
        conds=[
            "The court imposes a sentence of imprisonment, and the person is subject to an intermittent sentence for another offence. The French requires that the person be already serving it; the pre-service case is withheld.",
            "The court does not order otherwise.",
        ],
        overrides=[O("exception", "court order varying consecutive-day service", "unless the court otherwise orders")],
    ),
]


COMBOS = [
    ("CC-730-3", "730(3)(a)", "exception"),
    ("CC-730-3", "730(3)(b)", "exception"),
    ("CC-730-3", "730(3)(c)", "exception"),
]

# Lock structural expectations from the separately recorded pre-draft cases.
GOLDEN = [
    ("golden_release_continuation",
     'r_CC_730_2.kind = .applicationGate ∧ '
     'edgeExists rules "CC-730-2" "Part XVI" .subjectTo = true ∧ '
     'edgeExists rules "CC-730-2" "custody order pending disposition" .exception = true'),
    ("golden_discharge_deeming",
     'r_CC_730_3.kind = .definition ∧ '
     'edgeExists rules "CC-730-3" "conviction status for the discharged offence" .deeming = true'),
    ("golden_probation_custodial_limit",
     'r_CC_731_1B.kind = .power ∧ r_CC_731_1B.amounts.map (·.2) = [⟨2, 1⟩]'),
    ("golden_firearm_orders_preserved",
     'r_CC_731_1_2.kind = .saving ∧ '
     'edgeExists rules "CC-731.1-2" "109" .forGreaterCertainty = true ∧ '
     'edgeExists rules "CC-731.1-2" "110" .forGreaterCertainty = true'),
    ("golden_intermittent_cap",
     'r_CC_732_1A.kind = .power ∧ r_CC_732_1A.amounts.map (·.2) = [⟨90, 1⟩] ∧ '
     'r_CC_732_1B.amounts = r_CC_732_1A.amounts'),
    ("golden_consecutive_days_default",
     'r_CC_732_3.kind = .duty ∧ '
     'edgeExists rules "CC-732-3" "court order varying consecutive-day service" .exception = true'),
]


GATES = {
    "730-1": "discharge", "730-2": "continuation", "730-3": "discharged",
    "730-3A": "discharged", "730-3B": "prosecutionAppeal", "730-3C": "sameOffence",
    "730-4A": "revocation", "730-4B": "priorAppeal",
    "731-1A": "suspendedSentence", "731-1B": "combinedSentence", "731-2": "discharged",
    "731.1-1": "beforeOrder", "731.1-2": "orderCondition",
    "732-1A": "intermittent", "732-1B": "compliance", "732-2": "application",
    "732-3": "continuousService",
}

LOGIC = """
inductive ServicePhase where
  | beforeStart | inCustody | betweenPeriods | releasedOnCompletion
  deriving DecidableEq, BEq

def ServicePhase.serving (p : ServicePhase) : Bool :=
  p == .inCustody || p == .betweenPeriods

/-- Local findings for one offender. Times are ordered instants in a shared
    chronology. Sentence lengths use their statutory units, with months for
    the two-year limit. No conversion from calendar years to days is assumed.
    False means that the common reading has not been established, including
    the bilingual gaps recorded in the underlying rule statements. -/
structure CaseFacts where
  naturalPerson : Bool := false
  guiltyPlea : Bool := false
  foundGuilty : Bool := false
  noMinimum : Bool := false
  neitherFourteenYearsNorLife : Bool := false
  bestInterests : Bool := false
  notContraryToPublicInterest : Bool := false
  neverInCustody : Bool := false
  releasedUnderPartXVI : Bool := false
  notConvicted : Bool := false
  validInstrumentUnderPartXVIAndTerms : Bool := false
  dispositionPending : Bool := false
  noCustodyOrderAtPleaOrFinding : Bool := false
  discharged730 : Bool := false
  attorneyGeneral : Bool := false
  informantOrAgent : Bool := false
  summaryProceeding : Bool := false
  laterChargeSameOffence : Bool := false
  originalProbationCourt : Bool := false
  boundByDischargeProbation : Bool := false
  subsequentConviction : Bool := false
  appealPeriodExpired : Bool := false
  noAppeal : Bool := false
  convictionAppealDismissed : Bool := false
  writtenElectionOrAbandonmentNotifiedToCourt : Bool := false
  convictedUnder730Four : Bool := false
  dischargeAppealed : Bool := false
  convicted : Bool := false
  consideredAgeAndCharacter : Bool := false
  consideredNatureAndCircumstances : Bool := false
  fine : Bool := false
  prisonMonths : Option Nat := none
  now : Nat := 0
  probationOrderAt : Option Nat := none
  condition732OneThreeD : Bool := false
  prisonDays : Option Nat := none
  convictingCourtSentences : Bool := false
  consideredAccommodation : Bool := false
  phase : ServicePhase := .beforeStart
  postReleaseComplianceOrdered : Bool := false
  intermittentOrder : Bool := false
  prosecutorNotified : Bool := false
  applicationToSentencingCourt : Bool := false
  newImprisonmentForDifferentOffence : Bool := false
  noContraryOrder : Bool := false

def gateHolds (c : CaseFacts) (g : DischargeCond) : Bool :=
  let guilt := c.guiltyPlea || c.foundGuilty
  let assessed := c.convicted && c.consideredAgeAndCharacter && c.consideredNatureAndCircumstances
  let shortTerm := assessed && c.convictingCourtSentences && c.consideredAccommodation &&
    c.prisonDays.any (fun d => decide (0 < d ∧ d ≤ 90))
  let serving := c.intermittentOrder && c.phase.serving
  match g with
  | .discharge => c.naturalPerson && guilt && c.noMinimum && c.neitherFourteenYearsNorLife &&
      c.bestInterests && c.notContraryToPublicInterest
  | .continuation => (c.neverInCustody || c.releasedUnderPartXVI) && guilt && c.notConvicted &&
      c.validInstrumentUnderPartXVIAndTerms && c.dispositionPending && c.noCustodyOrderAtPleaOrFinding
  | .discharged => c.discharged730
  | .prosecutionAppeal => c.discharged730 &&
      (c.attorneyGeneral || (c.informantOrAgent && c.summaryProceeding))
  | .sameOffence => c.discharged730 && c.laterChargeSameOffence
  | .revocation => c.originalProbationCourt && c.boundByDischargeProbation && c.subsequentConviction &&
      ((c.appealPeriodExpired && c.noAppeal) || c.convictionAppealDismissed ||
        c.writtenElectionOrAbandonmentNotifiedToCourt)
  | .priorAppeal => c.convictedUnder730Four && c.dischargeAppealed
  | .suspendedSentence => assessed && c.noMinimum
  | .combinedSentence => assessed && (c.fine || c.prisonMonths.any (fun m => decide (0 < m ∧ m ≤ 24)))
  | .beforeOrder => c.probationOrderAt.any (fun t => decide (c.now < t))
  | .orderCondition => c.condition732OneThreeD
  | .intermittent => shortTerm
  | .compliance => shortTerm && (c.phase == .betweenPeriods ||
      (c.phase == .releasedOnCompletion && c.postReleaseComplianceOrdered))
  | .application => serving && c.prosecutorNotified && c.applicationToSentencingCourt
  | .continuousService => serving && c.newImprisonmentForDifferentOffence && c.noContraryOrder

def applies (r : Rule) (c : CaseFacts) : Bool := r.dischargeCond.any (gateHolds c)

theorem coverage : rules.all (fun r => r.dischargeCond.isSome) = true := by decide

private def assessedCase : CaseFacts :=
  { convicted := true, consideredAgeAndCharacter := true, consideredNatureAndCircumstances := true,
    convictingCourtSentences := true, consideredAccommodation := true, prisonDays := some 90 }

theorem duration_limits :
    applies r_CC_731_1B { assessedCase with prisonMonths := some 24 } = true ∧
    applies r_CC_731_1B { assessedCase with prisonMonths := some 25 } = false ∧
    applies r_CC_732_1A assessedCase = true ∧
    applies r_CC_732_1A { assessedCase with prisonDays := some 91 } = false := by decide

theorem before_order_strict :
    applies r_CC_731_1_1 { now := 9, probationOrderAt := some 10 } = true ∧
    applies r_CC_731_1_1 { now := 10, probationOrderAt := some 10 } = false := by decide

theorem timing_limb :
    applies r_CC_732_1B { assessedCase with phase := .betweenPeriods } = true ∧
    applies r_CC_732_1B { assessedCase with phase := .releasedOnCompletion } = false ∧
    applies r_CC_732_1B { assessedCase with phase := .releasedOnCompletion, postReleaseComplianceOrdered := true } = true := by decide

private def servingCase : CaseFacts :=
  { intermittentOrder := true, phase := .betweenPeriods, prosecutorNotified := true,
    applicationToSentencingCourt := true, newImprisonmentForDifferentOffence := true,
    noContraryOrder := true }

theorem service_boundaries :
    applies r_CC_732_2 servingCase = true ∧
    applies r_CC_732_2 { servingCase with phase := .beforeStart } = false ∧
    applies r_CC_732_3 servingCase = true ∧
    applies r_CC_732_3 { servingCase with noContraryOrder := false } = false := by decide

theorem appeal_window :
    applies r_CC_730_4A { boundByDischargeProbation := true, subsequentConviction := true, appealPeriodExpired := true, noAppeal := true } = false ∧
    applies r_CC_730_4A { originalProbationCourt := true, boundByDischargeProbation := true, subsequentConviction := true, appealPeriodExpired := true, noAppeal := true } = true ∧
    applies r_CC_730_4A { originalProbationCourt := true, boundByDischargeProbation := true, subsequentConviction := true, noAppeal := true } = false := by decide
"""


def render(rules, labels, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Criminal Code (C-46), ss. 730–732: discharge, probation and intermittent sentences.",
        "import CaLaw.Rules.FoundationsGeneral",
        "import CaLaw.Rules.PartiesDefences",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in labels)}]",
        "",
        "def definitionIds : List String := [",
        "  CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG.id,",
        "  CaLaw.Rules.PartiesDefences.rule_CC_2_ORG.id]",

        "",
    ]
    names = []
    for r in rules:
        name = lean_name(r["id"])
        names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['section'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        lines.append(f"    conditions := [{conds}],")
        if r["overrides"]:
            lines.append("    overrides := [")
            for o in r["overrides"]:
                lines.append(
                    f"      {{ kind := .{o['kind']}, "
                    f"target := {lean_str(o['target'])}, "
                    f"targetEncoded := {'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, "
                    f"note := {lean_str(o['note'])} }},")
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}],")
        lines.append(f"    dischargeCond := some .{r['dischargeCond']} }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines += [
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ]
    for i, (rid, target, kind) in enumerate(combos):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide")
    for name, statement in GOLDEN:
        lines.append(f"theorem {name} : {statement} := by decide")
    lines += [LOGIC, f"end {NAMESPACE}", ""]
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    xml_path = os.path.join(XML_DIR, "eng", "acts", f"{CHAPTER}.xml")
    structural_labels = set(load_section_labels(xml_path))
    labels = ["730", "731", "731.1", "732"]
    if not set(labels) <= structural_labels:
        sys.exit("A section in the approved scope is missing from the structural cache.")
    texts = section_texts(xml_path)
    rules = DATA
    if {"CC-" + k for k in GATES} != {r["id"] for r in rules if r["conditions"]}:
        raise ValueError("Discharge gate coverage has changed")
    for r in rules:
        r["dischargeCond"] = GATES[r["id"][3:]]
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(r["id"]) for r in rules]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    linked_definitions = set()
    for block, rid in EXTERNAL_DEFINITIONS.items():
        path = os.path.join(ROOT, "results", f"{block}-rules.json")
        with open(path, encoding="utf-8") as source:
            landed = json.load(source)
        if any(rule["id"] == rid and rule["kind"] == "definition" for rule in landed):
            linked_definitions.add(rid)
        else:
            failures.append(f"{block}: missing definition {rid}")
    provisions = {r["provision"] for r in rules}
    expected = {
        "730(1)", "730(2)", "730(3)", "730(3)(a)", "730(3)(b)", "730(3)(c)", "730(4)",
        "731(1)(a)", "731(1)(b)", "731(2)", "731.1(1)", "731.1(2)",
        "732(1)(a)", "732(1)(b)", "732(2)", "732(3)",
    }
    if provisions != expected:
        failures.append(f"approved scope mismatch: missing {sorted(expected - provisions)}, "
                        f"unexpected {sorted(provisions - expected)}")
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer for {CHAPTER}")
        if not (r["provision"] == r["section"]
                or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or norm_text(r["quote"]) not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if norm_text(o["words"]) not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            o["targetEncoded"] = (o["kind"] != "deeming"
                                  and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in linked_definitions:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    for rid, target, kind in COMBOS:
        if not any(r["id"] == rid and any(
                o["target"] == target and o["kind"] == kind
                for o in r["overrides"]) for r in rules):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")
    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, COMBOS, SLICE)
    os.makedirs(os.path.dirname(JSON_OUT), exist_ok=True)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    n_conds = sum(len(r["conditions"]) for r in rules)
    kinds = Counter(r["kind"] for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules "
        f"({len(definition_ids)} definitions; kinds: "
        f"{dict(sorted(kinds.items()))}), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, "
        f"{n_conds} prose conditions, {len(COMBOS)} combination theorems, {len(GOLDEN)} golden theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
