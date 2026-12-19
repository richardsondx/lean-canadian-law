#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 821–828.

Drafter: OpenAI Codex GPT-6 Luna.
Reader: independent blind OpenAI Codex GPT-6 Luna, 2026-12-18.
Source: Justice Canada laws-lois-xml commit 855cdfc65207a6906c414e09a77d7f93267c5356.
"""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET

from accounting import find_labelled, norm

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-appeal-procedure"
MODULE = "CcSummaryAppealProcedure"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
SCOPE = tuple(str(n) for n in range(821, 829))
LIMS = "{http://justice.gc.ca/lims}"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
APPEALS = "CcSummaryAppealInitiationRelease"
COMMENCEMENT = "CcSummaryConvictionCommencement"
SUPREME = "CcAppealsSupremeCourt"
FOUNDATIONS = "FoundationsGeneral"
JUSTICE_DEFS = "CcJuryPriorConvictionsJurisdiction"
QUALIFICATIONS = "CcJuryQualificationsEmpanelling"
APPEAL_COURT = "CC-812-1"
NUNAVUT_APPEAL_COURT = "CC-812-2"
RULES = []


def add(provision, kind, actor, statement, quote, *, suffix="", conditions=(), defs=(), overrides=()):
    section = provision.split("(")[0]
    RULES.append({
        "id": "CC-" + provision.replace("(", "-").replace(")", "") + suffix,
        "section": section, "provision": provision, "kind": kind,
        "actor": actor, "statement": statement, "conditions": list(conditions),
        "overrides": [dict(kind=k, target=t, words=w, note=n) for k,t,w,n in overrides],
        "quote": quote, "defLinks": list(defs), "amounts": [], "formula": None,
    })


def edge(kind, target, words, note=""):
    return kind, target, words, note


PART = "The matter is an appeal under Part XXVII."
PROCEEDINGS = "CC-785-PROCEEDINGS"
SUMMARY_COURT = "CC-785-SUMMARY-CONVICTION-COURT"
INFO = "CC-785-INFORMATION"
ORDER = "CC-785-ORDER"
SENTENCE = "CC-785-SENTENCE"
INFORMANT = "CC-785-INFORMANT"
PROSECUTOR = "CC-785-PROSECUTOR"
DEFS = (APPEAL_COURT, NUNAVUT_APPEAL_COURT, PROCEEDINGS, SUMMARY_COURT, INFO, ORDER, SENTENCE,
        INFORMANT, PROSECUTOR, "CC-785-CLERK-OF-APPEAL-COURT", "CC-785-TRIAL")

# Section 821: notification, transmission, preservation, and transcript.
add("821(1)", "duty", "the clerk of the appeal court",
    "After notice of appeal is given under the applicable rules, the clerk must notify the summary conviction court that made the appealed conviction or order, or imposed the appealed sentence.",
    "the clerk of the appeal court shall notify the summary conviction court",
    conditions=("Notice of appeal has been given in accordance with the rules referred to in section 815.",),
    defs=(APPEAL_COURT, SUMMARY_COURT))
add("821(1)", "duty", "the summary conviction court receiving notice",
    "On receiving notice, the summary conviction court must send the conviction, order or dismissal order and all other proceeding materials in its possession to the appeal court before the hearing, or within any further time the appeal court directs.",
    "on receipt of the notification that summary conviction court shall transmit the conviction, order or order of dismissal and all other material in its possession",
    suffix="-TRANSMIT", conditions=("The summary conviction court has received notice of appeal.",),
    defs=(APPEAL_COURT, SUMMARY_COURT, PROCEEDINGS))
add("821(1)", "duty", "the clerk of the appeal court",
    "The clerk must keep the transmitted materials with the appeal court's records.",
    "the material shall be kept by the clerk of the appeal court with the records of the appeal court",
    suffix="-RECORD", conditions=("The materials have been transmitted to the appeal court.",), defs=(APPEAL_COURT,))
add("821(2)", "saving", "the appeal court",
    "An appeal must not be dismissed solely because someone other than the appellant failed to comply with this Part's appeal provisions.",
    "An appeal shall not be dismissed by the appeal court by reason only that a person other than the appellant failed to comply",
    conditions=("A person other than the appellant failed to comply with this Part's appeal provisions.",), defs=(APPEAL_COURT,),
    overrides=(edge("exception", "dismissal of an appeal based solely on another person's failure to comply with this Part", "An appeal shall not be dismissed by the appeal court by reason only that a person other than the appellant failed to comply", "Saving against dismissal based only on another person's procedural non-compliance."),))
add("821(3)", "duty", "the appellant",
    "If trial evidence was taken by a sworn stenographer or sound recording apparatus, the appellant must provide the appeal court and respondent with a transcript certified by the stenographer or under subsection 540(6), as applicable, for use on appeal, unless the appeal court orders otherwise or the section 815 rules provide otherwise.",
    "the appellant shall, unless the appeal court otherwise orders or the rules referred to in section 815 otherwise provide, cause a transcript thereof",
    conditions=("The evidence at trial was taken by a duly sworn stenographer or sound recording apparatus.", "The appeal court has not ordered otherwise and the section 815 rules do not provide otherwise."), defs=(APPEAL_COURT,))

# Section 822: selected provisions are incorporated with necessary modifications;
# the exclusions and each operative trial de novo branch stay visible.
add("822(1)", "applicationGate", "the appeal court",
    "On an appeal under section 813 concerning a conviction, acquittal, sentence, verdict or order, sections 683–689 apply with necessary modifications, except subsections 683(3) and 686(5).",
    "sections 683 to 689, with the exception of subsections 683(3) and 686(5), apply, with such modifications as the circumstances require",
    conditions=("An appeal is taken under section 813 concerning a listed disposition.",),
    overrides=(edge("exception", "the incorporation of subsection 683(3)", "with the exception of subsections 683(3) and 686(5)", "Subsection 683(3) is excluded from the incorporated provisions."),
               edge("exception", "the incorporation of subsection 686(5)", "with the exception of subsections 683(3) and 686(5)", "")))
add("822(2)", "duty", "the authority holding a new trial ordered by the appeal court",
    "A new trial must be held before a summary conviction court other than the court that tried the defendant initially, unless the appeal court directs it be held before that initial court.",
    "it shall be held before a summary conviction court other than the court that tried the defendant in the first instance",
    conditions=("The appeal court has ordered a new trial.",), defs=(APPEAL_COURT, SUMMARY_COURT),
    overrides=(edge("exception", "the requirement for a different summary conviction court", "unless the appeal court directs that the new trial be held before the summary conviction court that tried the accused in the first instance", "The appeal court may direct the original court to hold the new trial."),))
add("822(3)", "power", "the appeal court",
    "When it orders a new trial, the appeal court may order the appellant released or detained pending trial as a justice could under section 515; the order may be enforced as a justice's section 515 order, and Part XVI applies with necessary modifications.",
    "it may make such order for the release or detention of the appellant pending the trial as may be made by a justice pursuant to section 515",
    conditions=("The appeal court has ordered a new trial.",), defs=(APPEAL_COURT,))
add("822(4)", "power", "the appeal court",
    "Despite subsections 822(1)–(3), on a section 813 appeal the appeal court may order a trial de novo in accordance with any rules that may be made under sections 482 or 482.1 if, because of the trial record's condition or another reason, it considers that the interests of justice are better served that way, on application by the defendant, informant, Attorney General or the Attorney General's agent. Sections 793–809 then apply with necessary modifications.",
    "the appeal court, on application of the defendant, the informant, the Attorney General or the Attorney General’s agent, is of the opinion that the interests of justice would be better served",
    conditions=("An appeal is taken under section 813.", "The defendant, informant, Attorney General or the Attorney General's agent applies.", "Because of the record's condition or another reason, the appeal court considers the interests of justice better served by a trial de novo."),
    defs=(APPEAL_COURT, INFORMANT, PROSECUTOR),
    overrides=(edge("notwithstanding", "822(1)", "Despite subsections (1) to (3)", "Trial de novo is available despite the ordinary appeal procedures in subsection (1), new-trial rule in subsection (2), and release/detention power in subsection (3)."),
               edge("notwithstanding", "822(2)", "Despite subsections (1) to (3)", ""),
               edge("notwithstanding", "822(3)", "Despite subsections (1) to (3)", "")))
add("822(5)", "power", "the appeal court",
    "For hearing and determining a trial de novo appeal under subsection 822(4), the appeal court may permit authenticated evidence taken before the summary conviction court to be read if the appellant and respondent consent, the court is satisfied it cannot reasonably obtain the witness’s attendance, or the court is satisfied the opposite party will not be prejudiced because of the evidence’s formal nature or another reason; that evidence has the same force and effect as evidence given before the appeal court.",
    "may, for the purpose of hearing and determining an appeal under subsection (4), permit the evidence of any witness taken before the summary conviction court to be read if that evidence has been authenticated in accordance with section 540",
    conditions=("The appeal is being heard and determined by trial de novo under subsection 822(4).", "The evidence was authenticated under section 540.", "The appellant and respondent both consent, the appeal court is satisfied that the witness’s attendance cannot reasonably be obtained, or the appeal court is satisfied because of the evidence’s formal nature or another reason that the opposite party will not be prejudiced."),
    defs=(APPEAL_COURT, SUMMARY_COURT))
add("822(6)", "duty", "the appeal court",
    "On a trial de novo appeal against sentence, unless the sentence is fixed by law, the appeal court must consider the sentence's fitness.",
    "the appeal court shall, unless the sentence is one fixed by law, consider the fitness of the sentence appealed against",
    conditions=("The trial de novo appeal is against sentence.", "The sentence is not fixed by law."), defs=(APPEAL_COURT, SENTENCE))
add("822(6)", "power", "the appeal court",
    "On a trial de novo sentence appeal, the appeal court may, by order, dismiss the appeal or vary the sentence within the lawful limits, based on evidence it thinks fit to require or receive; in varying it, the court may account for time the defendant spent in custody because of the offence.",
    "may, on such evidence, if any, as it thinks fit to require or receive, by order",
    suffix="-DISPOSITION", conditions=("The appeal is a trial de novo appeal against sentence.",), defs=(APPEAL_COURT, SENTENCE))
add("822(7)(a)", "prohibition", "the appeal court",
    "On a trial de novo appeal based on an objection to an information or process, judgment must not favour the appellant for a substantive or formal defect or a variance between the information or process and trial evidence. The prohibition is subject to the statutory exception where the objection was raised at trial and an adjournment was refused despite the variance having misled the appellant.",
    "judgment shall not be given in favour of the appellant",
    conditions=("The trial de novo appeal is based on an objection to an information or process.", "The objection concerns a defect or variance."), defs=(APPEAL_COURT, INFO),
    overrides=(edge("exception", "the prohibition on judgment for an information or process defect or variance", "unless it is shown", "The statutory exception requires both the trial objection and the refused adjournment despite a misleading variance; labels (iii) and (iv) separate the full text."),))
add("822(7)(b)", "duty", "the appeal court",
    "On a trial de novo appeal based on a defect in a conviction or order, the court must not give judgment for the appellant and must make an order curing the defect.",
    "judgment shall not be given in favour of the appellant, but the court shall make an order curing the defect",
    conditions=("The trial de novo appeal is based on a defect in a conviction or order.",), defs=(APPEAL_COURT, ORDER))

# Section 823 remains a repeal marker, with no operative rule.
add("823", "definition", "the Act", "Section 823 is repealed; no operative appeal rule is stated.", "[Repealed, 1991, c. 43, s. 9]")

add("824(1)", "power", "the appeal court", "The appeal court may adjourn an appeal hearing from time to time as necessary.",
    "The appeal court may adjourn the hearing of an appeal from time to time as may be necessary", defs=(APPEAL_COURT,))
add("824(2)", "duty", "the appeal court", "When deciding whether to adjourn an appeal hearing, the appeal court must consider the interests of justice, including any offence victim's interests if related information is readily available.",
    "the appeal court shall consider the interests of justice, including the interests of any victim of the offence in question if information related to the victim’s interests is readily available",
    conditions=("The appeal court is deciding whether to adjourn the appeal hearing.",), defs=(APPEAL_COURT,))

add("825(a)", "power", "the appeal court", "The appeal court may dismiss the appeal on proof that notice was given and the appellant failed to comply with a condition of a release order made under section 816 or a recognizance entered into under section 817.",
    "the appellant has failed to comply with the conditions of a release order made under section 816 or of a recognizance entered into under section 817", conditions=("Proof establishes that notice of appeal was given.", "Proof establishes noncompliance by the appellant with a condition of a section 816 release order or a section 817 recognizance."), defs=(APPEAL_COURT,))
add("825(b)", "power", "the appeal court", "The appeal court may dismiss the appeal on proof that notice was given and the appeal has not been proceeded with or was abandoned.",
    "the appeal has not been proceeded with or has been abandoned", conditions=("Proof establishes that notice of appeal was given.", "Proof establishes that the appeal has not been proceeded with or was abandoned."), defs=(APPEAL_COURT,))
add("826", "power", "the appeal court", "When an appeal is heard and determined, abandoned, or dismissed for want of prosecution, the appeal court may make any costs order it considers just and reasonable.",
    "the appeal court may make any order with respect to costs that it considers just and reasonable", conditions=("The appeal was heard and determined, abandoned, or dismissed for want of prosecution.",), defs=(APPEAL_COURT,))

add("827(1)", "duty", "the appeal court", "When ordering the appellant or respondent to pay costs, the court's order must direct payment to the clerk of the court (identified in French as the appeal court clerk) for payment to the person entitled and fix the payment period.",
    "the order shall direct that the costs be paid to the clerk of the court, to be paid by him to the person entitled to them, and shall fix the period within which the costs shall be paid", conditions=("The appeal court orders the appellant or respondent to pay costs.",), defs=(APPEAL_COURT,))
add("827(2)", "duty", "the clerk of the court (the French text specifies the appeal court clerk)", "If costs are not fully paid within the fixed period and the payer is not bound by a recognizance to pay them, the clerk must, on application by or for the person entitled and on payment of any authorized fee, issue a Form 42 certificate certifying that the costs or part of them remain unpaid.",
    "the clerk of the court shall, on application by the person entitled to the costs, or by any person on his behalf",
    conditions=("Costs were not fully paid within the fixed period.", "The payer was not bound by a recognizance to pay them.", "The person entitled or someone on their behalf applies and pays any authorized clerk's fee."), defs=(APPEAL_COURT,))
add("827(3)", "power", "a justice with jurisdiction in the territorial division where the certificate issued", "On production of a subsection 827(2) certificate, the justice may by Form 26 warrant commit the defaulter for up to one month, unless the costs and, where the justice thinks fit to order, the committal and conveyance costs are paid sooner.",
    "may, on production of the certificate, by warrant in Form 26, commit the defaulter to imprisonment for a term not exceeding one month", conditions=("The certificate issued under subsection 827(2) is produced before the justice.", "The costs and any ordered committal and conveyance costs have not been paid."), defs=(APPEAL_COURT,))

add("828(1)(a)", "power", "the authority enforcing the appeal court's conviction or order", "A conviction or order made by the appeal court may be enforced in the same manner as if made by the summary conviction court.",
    "in the same manner as if it had been made by the summary conviction court", conditions=("The appeal court made the conviction or order.",), defs=(APPEAL_COURT, SUMMARY_COURT, ORDER))
add("828(1)(b)", "power", "the appeal court", "A conviction or order made by the appeal court may be enforced by its process.",
    "by process of the appeal court", conditions=("The appeal court made the conviction or order.",), defs=(APPEAL_COURT, ORDER))
add("828(2)", "power", "the originating summary conviction court or a justice for the same territorial division", "If an appeal against a conviction or money-payment order is dismissed, the originating summary conviction court or a justice for the same territorial division may issue a committal warrant as if no appeal had been taken.",
    "may issue a warrant of committal as if no appeal had been taken", conditions=("The appeal against a conviction or an order adjudging payment of money was dismissed.",), defs=(APPEAL_COURT, SUMMARY_COURT, ORDER))
add("828(3)", "duty", "the clerk of the appeal court", "When an appeal court conviction or order is to be enforced by a justice, the clerk must send the justice the conviction or order and related writings, except the notice of intention to appeal and any undertaking, release order or recognizance.",
    "the clerk of the appeal court shall send to the justice the conviction or order and all writings relating to that conviction or order, except the notice of intention to appeal", conditions=("A conviction or order made by the appeal court is to be enforced by a justice.",), defs=(APPEAL_COURT, ORDER))

# These two s. 2 definitions are in the block's closure but not its
# existing dependency slices, so the slice records them once here.
add("2", "definition", "the Act", "In the Criminal Code, recognizance means a recognizance in Form 32 entered into before a judge or justice.",
    "means a recognizance in Form 32 entered into before a judge or justice", conditions=("The term is used in ss. 825(a) and 828(3).",), suffix="-RECOGNIZANCE")
add("2", "definition", "the Act", "In the Criminal Code, release order means an order in Form 11 made by a judge as defined in section 493 or a justice.",
    "means an order in Form 11 made by a judge as defined in section 493 or a justice", conditions=("The term is used in ss. 825(a) and 828(3).",), suffix="-RELEASE-ORDER")

GOLDENS = (
    ("section_821_transmission_duty", "CC-821-1-TRANSMIT", "duty"),
    ("saving_non_appellant_default", "CC-821-2", "saving"),
    ("new_trial_court_exception", "CC-822-2", "duty"),
    ("victim_interests_if_available", "CC-824-2", "duty"),
    ("costs_certificate", "CC-827-2", "duty"),
    ("appeal_order_enforcement", "CC-828-1-a", "power"),
)
GOLDEN_CASES = [
    {"id": "appeal-file-transmission", "facts": ["Notice of appeal was given under the section 815 rules.", "The appeal court clerk notified the summary conviction court."], "expectedRules": ["CC-821-1", "CC-821-1-TRANSMIT", "CC-821-1-RECORD"], "expectedResult": "The summary conviction court sends the record before hearing or a directed extension, and the appeal clerk keeps it with the court records."},
    {"id": "non-appellant-procedural-default", "facts": ["A person other than the appellant did not comply with Part XXVII appeal provisions."], "expectedRules": ["CC-821-2"], "expectedResult": "That failure alone cannot support dismissal of the appeal."},
    {"id": "new-trial-default-forum", "facts": ["The appeal court orders a new trial.", "It does not direct that the original court retry the matter."], "expectedRules": ["CC-822-2"], "expectedResult": "The new trial is held before a different summary conviction court."},
    {"id": "victim-information-readily-available", "facts": ["The appeal court is deciding whether to adjourn an appeal hearing.", "Information about a victim's interests is readily available."], "expectedRules": ["CC-824-1", "CC-824-2"], "expectedResult": "The court has adjournment power and must consider the interests of justice, including the victim's interests."},
    {"id": "unpaid-costs-certificate", "facts": ["Costs were not fully paid within the fixed period.", "The payer is not bound by recognizance.", "The entitled person applies and pays an authorized fee."], "expectedRules": ["CC-827-2"], "expectedResult": "The clerk must issue a Form 42 certificate recording the unpaid costs."},
    {"id": "witness-attendance-court-satisfaction", "facts": ["A trial de novo is underway and the prior evidence was authenticated.", "Only the appellant consents. The court has not made a finding on attendance or prejudice."], "expectedRules": ["CC-822-5"], "expectedResult": "The evidence may not be read under subsection (5) unless the appeal court is satisfied on one of the other grounds."},
    {"id": "adjournment-in-ongoing-proceeding-without-victim-information", "facts": ["The appeal is already ongoing on July 18, 2026.", "The court considers an adjournment and victim-related information is not readily available."], "expectedRules": ["CC-824-1", "CC-824-2"], "expectedResult": "The court considers the interests of justice without the conditional victim-information limb. Section 108 of the amending Act expressly applies the provision to the ongoing appeal."},
    {"id": "no-proof-of-recognizance-condition-noncompliance", "facts": ["Notice of appeal is proved and a section 817 recognizance was entered.", "No failure to comply with a condition is proved."], "expectedRules": ["CC-825-a"], "expectedResult": "The recognizance dismissal ground is unavailable on these facts."},
    {"id": "costs-certificate-issued-without-production", "facts": ["A subsection 827(2) certificate was issued in the division.", "The certificate has not been produced before the justice."], "expectedRules": ["CC-827-3"], "expectedResult": "The committal power is unavailable until the certificate is produced."},
]


def source():
    out = []
    ids = (
        ("133193", "133202", "133233", "133234", "133238", "133245", "133249", "133258"),
        ("129745", "129754", "129785", "129786", "129790", "129797", "129801", "129810"),
    )
    for (path, digest), expected in zip(PINS, ids):
        raw = (SOURCE / path).read_bytes()
        if sha256(raw).hexdigest() != digest:
            raise ValueError(f"Wrong source pin: {path}")
        root = ET.fromstring(raw)
        if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
            raise ValueError(f"Wrong source dates: {path}")
        all_sections = {s.findtext("Label"): s for s in root.findall("Body/Section")}
        sections = {label: all_sections[label] for label in SCOPE if label in all_sections}
        if tuple(sections) != SCOPE or tuple(s.get(LIMS + "id") for s in sections.values()) != expected:
            raise ValueError(f"Unexpected section inventory: {path}")
        sections["2"] = all_sections["2"]
        expected_s2 = "115012" if path.startswith("eng/") else "111946"
        if sections["2"].get(LIMS + "id") != expected_s2 or sections["2"].get(LIMS + "inforce-start-date") != "2018-12-18":
            raise ValueError(f"Unexpected section 2 definition source: {path}")
        s2_text = norm(text(sections["2"]))
        required_s2 = ("recognizance means a recognizance in form 32", "release order means an order in form 11") if path.startswith("eng/") else ("engagement engagement contracté", "ordonnance de mise en liberté ordonnance rendue")
        if any(term not in s2_text for term in required_s2):
            raise ValueError(f"Missing bilingual s. 2 definition: {path}")
        if sections["823"].find("Text/Repealed") is None:
            raise ValueError(f"Missing s. 823 repeal metadata: {path}")
        if find_labelled(sections["824"], "2").get(LIMS + "inforce-start-date") != "2026-07-18":
            raise ValueError(f"Wrong s. 824(2) commencement boundary: {path}")
        if len(sections["822"].findall("Subsection")) != 7:
            raise ValueError(f"Incomplete s. 822 inventory: {path}")
        out.append(sections)
    return out


def text(node):
    if node.tag in {"MarginalNote", "HistoricalNote", "Label"}:
        return ""
    return (node.text or "") + "".join(text(c) + (c.tail or "") for c in node)


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lname(value):
    return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", value.replace(".", "_dot_"))


def render():
    lines = ["-- Generated by tools/rules_cc-summary-appeal-procedure.py. Do not edit by hand.",
             "-- Claim #1628, stmt-c796e0dd. Criminal Code Part XXVII, ss. 821–828.",
             f"import CaLaw.Rules.{APPEALS}", f"import CaLaw.Rules.{COMMENCEMENT}",
             f"import CaLaw.Rules.{SUPREME}", f"import CaLaw.Rules.{FOUNDATIONS}",
             f"import CaLaw.Rules.{JUSTICE_DEFS}", f"import CaLaw.Rules.{QUALIFICATIONS}", "",
             "set_option maxRecDepth 16384", f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
             "def definitionIds : List String := [" + ", ".join(
                 [f"{APPEALS}.{lname(APPEAL_COURT)}.id", f"{APPEALS}.{lname(NUNAVUT_APPEAL_COURT)}.id"] +
                 [f"{COMMENCEMENT}.{lname(i)}.id" for i in DEFS[2:]] +
                 [f"{SUPREME}.{lname('CC-2-PERSON')}.id", f"{SUPREME}.{lname('CC-2-PROSECUTOR')}.id",
                  f"{FOUNDATIONS}.{lname('CC-2-AG')}.id", f"{FOUNDATIONS}.{lname('CC-2-VICTIM')}.id",
                  f"{JUSTICE_DEFS}.{lname('CC-2-JUSTICE')}.id", f"{QUALIFICATIONS}.{lname('CC-2-CLERK')}.id"] +
                 [lean_str(r["id"]) for r in RULES if r["provision"] == "2"]) + "]", ""]
    for rule in RULES:
        lines += [f"def {lname(rule['id'])} : Rule :=", f"  {{ id := {lean_str(rule['id'])},",
                  f"    provision := {lean_str(rule['provision'])},", f"    sectionLabel := {lean_str(rule['section'])},",
                  f"    kind := .{rule['kind']},", f"    actor := {lean_str(rule['actor'])},",
                  f"    statement := {lean_str(rule['statement'])},",
                  "    conditions := [" + ", ".join(map(lean_str, rule["conditions"])) + "],"]
        edges = ", ".join("{ kind := .%s, target := %s, targetEncoded := %s, words := %s, note := %s }" %
                           (e["kind"], lean_str(e["target"]), str(e["targetEncoded"]).lower(), lean_str(e["words"]), lean_str(e["note"]))
                           for e in rule["overrides"])
        lines += [f"    overrides := [{edges}],", f"    quote := {lean_str(rule['quote'])},",
                  "    defLinks := [" + ", ".join(map(lean_str, rule["defLinks"])) + "] }", ""]
    lines += ["def sectionLabels : List String := [" + ", ".join(map(lean_str, ("2",) + SCOPE)) + "]",
              "def rules : List Rule := [" + ", ".join(lname(r["id"]) for r in RULES) + "]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide"]
    lines += [f"theorem golden_{n} : {lname(rid)}.kind = .{kind} := by decide" for n, rid, kind in GOLDENS]
    lines += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    sources = source()
    if {r["section"] for r in RULES} != set(SCOPE) | {"2"} or len({r["id"] for r in RULES}) != len(RULES):
        raise ValueError("Rule coverage or IDs invalid")
    dependency_data = {
        APPEALS: json.loads((ROOT / "results" / "cc-summary-appeal-initiation-release-rules.json").read_text()),
        COMMENCEMENT: json.loads((ROOT / "results" / "cc-summary-conviction-commencement-rules.json").read_text()),
        SUPREME: json.loads((ROOT / "results" / "cc-appeals-supreme-court-rules.json").read_text()),
        FOUNDATIONS: json.loads((ROOT / "results" / "cc-foundations-general-rules.json").read_text()),
        JUSTICE_DEFS: json.loads((ROOT / "results" / "cc-jury-prior-convictions-jurisdiction-rules.json").read_text()),
        QUALIFICATIONS: json.loads((ROOT / "results" / "cc-jury-qualifications-empanelling-rules.json").read_text()),
    }
    present = {r["id"] for rows in dependency_data.values() for r in rows if r["kind"] == "definition"}
    needed_defs = set(DEFS) | {"CC-2-PERSON", "CC-2-PROSECUTOR", "CC-2-AG", "CC-2-VICTIM", "CC-2-JUSTICE", "CC-2-CLERK"}
    if not needed_defs <= present:
        raise ValueError(f"Missing external definitions: {needed_defs - present}")
    definitions = needed_defs | {r["id"] for r in RULES if r["provision"] == "2"}
    for rule in RULES:
        used = (rule["actor"] + rule["statement"] + " ".join(rule["conditions"])).lower()
        if rule["provision"] != "2" and "appeal court" in used:
            rule["defLinks"].extend((APPEAL_COURT, NUNAVUT_APPEAL_COURT))
        if rule["provision"] != "2":
            if "attorney general" in used:
                rule["defLinks"].append("CC-2-AG")
            if "victim" in used:
                rule["defLinks"].append("CC-2-VICTIM")
            if re.search(r"\bperson\b", used):
                rule["defLinks"].append("CC-2-PERSON")
            if "clerk" in used:
                rule["defLinks"].append("CC-2-CLERK")
            if "clerk of the appeal court" in used:
                rule["defLinks"].append("CC-785-CLERK-OF-APPEAL-COURT")
            if rule["provision"] in {"827(1)", "827(2)"}:
                rule["defLinks"].append("CC-785-CLERK-OF-APPEAL-COURT")
            if re.search(r"\btrial\b", used):
                rule["defLinks"].append("CC-785-TRIAL")
            if re.search(r"\border\b", used) and rule["provision"] not in {"821(3)", "822(4)", "827(3)"}:
                rule["defLinks"].append("CC-785-ORDER")
            if re.search(r"\bsentence\b", used):
                rule["defLinks"].append("CC-785-SENTENCE")
            if "recognizance" in used:
                rule["defLinks"].append("CC-2-RECOGNIZANCE")
            if "release order" in used:
                rule["defLinks"].append("CC-2-RELEASE-ORDER")
            defined_officer_justice = re.sub(r"interests of justice", "", used)
            if re.search(r"\bjustice\b", defined_officer_justice):
                rule["defLinks"].append("CC-2-JUSTICE")
            if rule["provision"] == "827(3)":
                rule["defLinks"].append("CC-2-PERSON")
        rule["defLinks"] = list(dict.fromkeys(rule["defLinks"]))
        paired_nodes = []
        for sections in sources:
            node = sections[rule["section"]]
            for part in re.findall(r"\(([^()]+)\)", rule["provision"][len(rule["section"]):]):
                node = find_labelled(node, part)
                if node is None or node.find("Text/Repealed") is not None:
                    raise ValueError(f"Missing live provision: {rule['provision']}")
            paired_nodes.append(node)
        en, fr = (norm(text(node)) for node in paired_nodes)
        if norm(rule["quote"]) not in en or not fr:
            raise ValueError(f"Quote or bilingual text missing: {rule['id']}")
        for override in rule["overrides"]:
            if norm(override["words"]) not in en:
                raise ValueError(f"Override quote missing: {rule['id']}")
            override["targetEncoded"] = any(other is not rule and other["provision"] == override["target"] for other in RULES)
        if set(rule["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition link: {rule['id']}")
    render()
    EXPORT.write_text(json.dumps(RULES, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    (ROOT / "results" / f"{BLOCK}-golden.json").write_text(json.dumps(GOLDEN_CASES, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    edges = [e for r in RULES for e in r["overrides"]]
    print(f"C-46 {BLOCK}: {len(RULES)} rules {dict(sorted(Counter(r['kind'] for r in RULES).items()))}; {len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved); {sum(len(r['defLinks']) for r in RULES)} definition links; {sum(len(r['conditions']) for r in RULES)} prose conditions; {len(GOLDENS)} golden theorems; {len(GOLDEN_CASES)} worked golden cases")
    print("All paired scope, repeal, version, quote and override-words checks passed.")


if __name__ == "__main__":
    main()
