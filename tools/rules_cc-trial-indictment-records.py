#!/usr/bin/env python3
"""Encode Criminal Code Part XIX trial indictment records, claim #1686.

Drafting family: OpenAI Codex GPT-6
"""

from collections import Counter
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET

from accounting import norm

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-trial-indictment-records"
MODULE = "CcTrialIndictmentRecords"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("566", "566.1", "567", "567.1", "568", "569", "570", "571", "572")
CLAIM = 1686
STATEMENT = "stmt-a3aea792"

AG = "CC-2-AG"
CLERK = "CC-2-CLERK"
INDICTMENT = "CC-2-IND"
JUSTICE = "CC-2-JUSTICE"
ORGANIZATION = "CC-2-ORGANIZATION"
PERSON = "CC-2-PERSON"
PEACE_OFFICER = "CC-2-PO"
PROSECUTOR = "CC-2-PROSECUTOR"
PROVINCIAL_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
VICTIM = "CC-2-VICTIM"

PROVIDERS = {
    AG: "FoundationsGeneral.rule_CC_2_AG",
    CLERK: "CcJuryQualificationsEmpanelling.rule_CC_2_CLERK",
    INDICTMENT: "CcJuryQualificationsEmpanelling.rule_CC_2_IND",
    JUSTICE: "CcJuryPriorConvictionsJurisdiction.rule_CC_2_JUSTICE",
    ORGANIZATION: "CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION",
    PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON",
    PEACE_OFFICER: "CcAssaults.rule_CC_2_PO",
    PROSECUTOR: "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR",
    PROVINCIAL_JUDGE: "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE",
    VICTIM: "FoundationsGeneral.rule_CC_2_VICTIM",
}

ORDINARY = "The criminal proceeding is outside Nunavut."
NUNAVUT = "The criminal proceeding is in Nunavut."
PART_XIX = "The proceeding is under Part XIX."
TRIED_UNDER_PART_XIX = "The accused is tried under Part XIX."
JOINT_INFORMATION = (
    "Two or more persons are charged in one information. The English text says they are jointly charged. "
    "The French text states the single-information requirement without a separate jointness label. "
    "A result that depends on a separate jointness test is reserved."
)
JUDGE = "the judge or provincial court judge, as applicable"
PREFERRER = "the person entitled to prefer the indictment"
TRIAL_COURT = "the court applying Part XIX"


def rule(suffix, provision, kind, actor, statement, en, fr, conditions=(), links=(), edges=()):
    return {
        "id": f"CC-{suffix}", "section": provision.split("(")[0], "provision": provision,
        "kind": kind, "actor": actor, "statement": statement, "conditions": list(conditions),
        "amounts": [], "formula": None, "quote": en, "frAnchor": fr,
        "overrides": list(edges), "defLinks": list(links),
    }


def edge(kind, target, words, note="", french=""):
    return {"kind": kind, "target": target, "words": words, "note": note, "frAnchor": french}


def nunavut_switch(suffix, provision, replacement, displaced):
    text = f"This section, and not section {displaced}, applies in respect of criminal proceedings in Nunavut."
    french = f"contrairement à l’article {displaced}"
    return rule(suffix, provision, "applicationGate", TRIAL_COURT,
                f"Apply section {replacement} in place of section {displaced}.",
                text, french, (NUNAVUT,),
                edges=(edge("exception", displaced, f"and not section {displaced}", french=french),))


DATA = [
    rule("566-1", "566(1)", "duty", TRIAL_COURT,
         "The trial must proceed on an indictment in writing setting out the offence with which the accused is charged.",
         "shall be on an indictment in writing setting forth the offence with which he is charged",
         "exige un acte d’accusation écrit énonçant l’infraction dont il est accusé",
         (ORDINARY, "The accused is being tried for an indictable offence.",
          "The trial is not before a provincial court judge."), (INDICTMENT, PROVINCIAL_JUDGE)),
    rule("566-2", "566(2)", "permission", PREFERRER,
         "An indictment in Form 4 may be preferred for the judge-alone trial.",
         "an indictment in Form 4 may be preferred",
         "un acte d’accusation selon la formule 4 peut être déposé",
         (ORDINARY, "The accused elects under section 536 or re-elects under section 561 to be tried by a judge without a jury."),
         (INDICTMENT,)),
    rule("566-3", "566(3)", "applicationGate", TRIAL_COURT,
         "Apply section 574 and subsection 576(1) to the preferring of that indictment, with modifications required by the circumstances.",
         "Section 574 and subsection 576(1) apply, with such modifications as the circumstances require",
         "L’article 574 et le paragraphe 576(1) s’appliquent, avec les adaptations nécessaires",
         (ORDINARY, "An indictment is preferred under subsection 566(2)."), (INDICTMENT,)),
    rule("566.1-1", "566.1(1)", "duty", TRIAL_COURT,
         "The trial must proceed on an indictment in writing setting out the offence charged. The English text excepts offences referred to in section 553 or offences with a judge-alone election or re-election for which no party requested an inquiry under subsection 536.1(3) or was not entitled to make such a request. The French coordinates the scope as « non mentionné à l’article 553 ou autre qu’une infraction » and refers to no party requesting an inquiry or having the right to do so under that subsection. An outcome that turns on the bilingual coordination or the request and entitlement wording is reserved.",
         "must be on an indictment in writing setting out the offence with which the accused is charged",
         "non mentionné à l’article 553 ou autre qu’une infraction",
         (NUNAVUT, "The accused is being tried for an indictable offence.",
          "Under the English text the offence is outside section 553.",
          "Under the English text the offence is outside the judge-alone exception described in the statement. The bilingual coordination and request or entitlement reservations apply."),
         (INDICTMENT,)),
    rule("566.1-2", "566.1(2)", "permission", PREFERRER,
         "An indictment in Form 4 may be preferred for the judge-alone trial.",
         "an indictment in Form 4 may be preferred",
         "la tenue d’une enquête préliminaire est demandée par une partie au titre du paragraphe 536.1(3)",
         (NUNAVUT, "The accused elects under section 536.1 or re-elects under section 561.1 to be tried by a judge without a jury.",
          "One of the parties requests a preliminary inquiry under subsection 536.1(3)."), (INDICTMENT,)),
    rule("566.1-3", "566.1(3)", "applicationGate", TRIAL_COURT,
         "Apply section 574 and subsection 576(1) to the preferring of that indictment, with modifications required by the circumstances.",
         "to the preferring of an indictment under subsection (2)",
         "au dépôt de cet acte d’accusation",
         (NUNAVUT, "An indictment is preferred under subsection 566.1(2)."), (INDICTMENT,)),
    nunavut_switch("566.1-4", "566.1(4)", "566.1", "566"),
    rule("567", "567", "power", "a justice, provincial court judge or judge",
         "The decision-maker may decline to record an election, re-election or deemed election for trial by a provincial court judge or by a judge without a jury.",
         "may decline to record any election, re-election or deemed election for trial by a provincial court judge or a judge without a jury",
         "le juge de paix ou le juge de la cour provinciale ou le juge peut refuser d’enregistrer",
         (ORDINARY, JOINT_INFORMATION,
          "Their elections, re-elections and deemed elections do not all select the same mode of trial."),
         (JUSTICE, PROVINCIAL_JUDGE, PERSON),
         (edge("notwithstanding", "other provisions of Part XIX", "Despite any other provision of this Part",
               french="Nonobstant toute autre disposition de la présente partie"),)),
    rule("567.1-1", "567.1(1)", "power", "a justice of the peace or a judge",
         "The decision-maker may decline to record an election, re-election or deemed election for trial by a judge without a jury. The French labels the choice subject to refusal « le choix » after listing all three routes in the trigger. A result that depends on a narrower reading of that French label is reserved.",
         "may decline to record any election, re-election or deemed election for trial by a judge without a jury",
         "peut refuser d’enregistrer le choix d’être jugé par un juge sans jury",
         (NUNAVUT, JOINT_INFORMATION,
          "Their elections, re-elections and deemed elections do not all select the same mode of trial."),
         (JUSTICE, PERSON),
         (edge("notwithstanding", "other provisions of Part XIX", "Despite any other provision of this Part",
               french="Malgré les autres dispositions de la présente partie"),)),
    nunavut_switch("567.1-2", "567.1(2)", "567.1", "567"),
]


JURY_LIMIT = "The alleged offence is not punishable with imprisonment for five years or less."
INQUIRY_LIMITS = ("A preliminary inquiry has not already been held.",
                  "The accused did not re-elect under subsection 565(2).")


def jury_requirement(sec, provision, place, first, second, mode, request, bench, links,
                     french_limit, en_loss, fr_loss, fr_inquiry):
    election = (
        f"The accused elects under section {first}, or re-elects under section {second} or subsection 565(2), "
        f"to be tried by {mode}."
    )
    precedence = f"Even if an accused elects under section {first} or re-elects under section {second} or subsection 565(2)"
    french_precedence = f"Même si {'le prévenu' if first == '536' else 'un accusé'} fait un choix en vertu de l’article {first}"
    required = f"The Attorney General validly requires a judge and jury under section {provision}."
    return [
        rule(f"{sec}-JURY", provision, "power", "the Attorney General",
             "The Attorney General may require trial by a court composed of a judge and jury.",
             "the Attorney General may require the accused to be tried by a court composed of a judge and jury",
             french_limit, (place, election, JURY_LIMIT), (AG, *links),
             tuple(edge("notwithstanding", target, precedence, french=french_precedence)
                   for target in (first, second, "565(2)"))),
        rule(f"{sec}-JURISDICTION", provision, "applicationGate", bench,
             "The judge loses jurisdiction to try the accused under Part XIX.",
             en_loss, fr_loss, (place, required), (AG, *links),
             (edge("exception", "jurisdiction to try the accused under Part XIX", en_loss, french=fr_loss),)),
        rule(f"{sec}-INQUIRY", provision, "duty", "the court responsible for the preliminary inquiry",
             f"A preliminary inquiry must be held on a qualifying request under subsection {request}.",
             f"a preliminary inquiry must be held if requested under subsection {request}",
             fr_inquiry, (place, required, f"A preliminary inquiry is requested under subsection {request}.",
                          *INQUIRY_LIMITS), (AG,)),
    ]


DATA += jury_requirement(
    "568", "568", ORDINARY, "536", "561", "a judge or a provincial court judge, as applicable",
    "536(4)", JUDGE, (PROVINCIAL_JUDGE,),
    "à moins que l’infraction présumée ne soit punissable d’un emprisonnement de cinq ans ou moins",
    "has no jurisdiction to try the accused under this Part", "n’a pas compétence pour le juger aux termes de la présente partie",
    "sauf si une telle enquête a déjà eu lieu",
)
DATA += jury_requirement(
    "569-1", "569(1)", NUNAVUT, "536.1", "561.1", "a judge without a jury",
    "536.1(3)", "the judge in Nunavut", (),
    "à moins que l’infraction en cause ne soit punissable d’un emprisonnement de cinq ans ou moins",
    "has no jurisdiction to try the accused under this Part", "n’a plus compétence pour juger l’accusé selon la présente partie",
    "sauf s’il y en a déjà eu une",
)

GUILT = (TRIED_UNDER_PART_XIX, "The judge or provincial court judge, as applicable, determines that the accused is guilty of an offence by accepting a guilty plea or making a finding of guilt.")
REQUEST = "The accused, prosecutor, a peace officer or any other person requests the conviction or order record."
ACQUITTAL = (TRIED_UNDER_PART_XIX, "The accused is found not guilty of an offence charged.")
ADJOURNMENT_DECISION = (
    PART_XIX,
    "The judge or provincial court judge is deciding whether to adjourn a trial on or after July 18, 2026, including in a matter or proceeding already ongoing on that date.",
)
VICTIM_INFORMATION = "In English the related information is readily available. In French it is at the judge’s disposal. The stated bilingual reservation applies."

DATA += [
    nunavut_switch("569-2", "569(2)", "569", "568"),
    rule("570-1-ENDORSE", "570(1)", "duty", JUDGE,
         "Endorse the information to record the determination of guilt.",
         "shall endorse the information accordingly",
         "inscrit sur la dénonciation une mention en ce sens", GUILT, (PROVINCIAL_JUDGE,)),
    rule("570-1-DISPOSE", "570(1)", "duty", JUDGE,
         "Sentence the accused or otherwise deal with the accused in a manner authorized by law.",
         "shall sentence the accused or otherwise deal with the accused in the manner authorized by law",
         "inflige une peine au prévenu ou autrement le traite de la manière autorisée par la loi", GUILT, (PROVINCIAL_JUDGE,)),
    rule("570-1-DRAW", "570(1)", "duty", "the person responsible for drawing up the record",
         "Draw up the Form 35 conviction and its certified copy, or the Form 36 order and its certified copy, as applicable.",
         "a conviction in Form 35 and a certified copy of it, or an order in Form 36 and a certified copy of it, shall be drawn up",
         "une déclaration de culpabilité est rédigée selon la formule 35",
         (*GUILT, REQUEST), (PROSECUTOR, PEACE_OFFICER, PERSON)),
    rule("570-1-DELIVER", "570(1)", "duty", "the person responsible for delivering the certified copy",
         "Deliver the certified copy to the person who made the request.",
         "the certified copy shall be delivered to the person making the request",
         "la copie certifiée est remise à la personne ayant fait la demande",
         (*GUILT, REQUEST), (PROSECUTOR, PEACE_OFFICER, PERSON)),
    rule("570-2-ACQUIT", "570(2)", "duty", JUDGE,
         "Acquit the accused immediately in respect of the offence.",
         "shall immediately acquit the accused in respect of that offence",
         "l’acquitte immédiatement de cette infraction", ACQUITTAL, (PROVINCIAL_JUDGE,)),
    rule("570-2-DRAW", "570(2)", "duty", "the person responsible for drawing up the order",
         "Draw up an acquittal order in Form 37.",
         "an order in Form 37 shall be drawn up",
         "une ordonnance est rédigée selon la formule 37", ACQUITTAL),
    rule("570-2-COPY", "570(2)", "duty", "the person responsible for drawing up and delivering the copy",
         "Draw up a certified copy of the Form 37 order and deliver the copy to the accused.",
         "on request, a certified copy shall be drawn up and delivered to the accused",
         "une copie certifiée de l’ordonnance est établie et remise au prévenu",
         (*ACQUITTAL, "A certified copy is requested.")),
    rule("570-3", "570(3)", "duty", "the provincial court judge",
         "Transmit the written charge, the memorandum of adjudication and the conviction, if any, into the custody directed by the Attorney General. The English refers to the conviction and the French to « la condamnation ». Reserve a result that turns on a difference between those terms.",
         "shall transmit the written charge, the memorandum of adjudication and the conviction, if any, into such custody as the Attorney General may direct",
         "la condamnation, s’il en est, à telle garde que le procureur général peut déterminer",
         (PART_XIX, "The accused elects to be tried by a provincial court judge."), (PROVINCIAL_JUDGE, AG)),
    rule("570-4", "570(4)", "applicationGate", "the court applying the evidence rule",
         "The copy is sufficient evidence in any legal proceeding to prove the person’s conviction or the making of the order against the person or the acquittal, as applicable, for the offence mentioned in the copy. The French uses « condamnation » for the conviction proved. An outcome that depends on a difference between the terms is reserved.",
         "is, on proof of the identity of the person to whom the conviction or order relates, sufficient evidence in any legal proceedings",
         "sur preuve de l’identité de la personne qu’elle vise",
         ("The copy is of a Form 35 conviction or a Form 36 or 37 order.",
          "The judge, the clerk or other proper officer of the court, or the provincial court judge, as applicable, certified the copy, or it is proved to be a true copy.",
          "The identity of the person to whom the conviction or order relates is proved."),
         (CLERK, PROVINCIAL_JUDGE, PERSON)),
    rule("570-5-WARRANT", "570(5)", "duty", JUDGE,
         "Issue a warrant of committal in Form 21. The English uses « convicted » and the French uses « condamné ». A result that depends on the difference between those words is reserved.",
         "shall issue a warrant of committal in Form 21",
         "Lorsqu’un prévenu, autre qu’une organisation, est condamné",
         ("An accused other than an organization is convicted, subject to the stated bilingual reservation.",),
         (ORGANIZATION, PROVINCIAL_JUDGE)),
    rule("570-5-528", "570(5)", "applicationGate", TRIAL_COURT,
         "Apply section 528 to the warrant of committal.",
         "section 528 applies in respect of a warrant of committal issued under this subsection",
         "l’article 528 s’applique à l’égard d’un mandat de dépôt décerné sous le régime du présent paragraphe",
         ("The warrant of committal was issued under subsection 570(5).",)),
    rule("570-6", "570(6)", "applicationGate", "the court applying the evidence rule",
         "The certified copy of the warrant of committal is admissible in evidence in any proceeding.",
         "a copy of the warrant of committal, certified by the clerk, is admissible in evidence in any proceeding",
         "signé par le greffier du tribunal lorsqu’elle est certifiée conforme par celui-ci",
         ("A court clerk signed the warrant of committal.", "The same clerk certified the copy of the warrant."),
         (CLERK,)),
    rule("571-1", "571(1)", "power", JUDGE,
         "Adjourn the trial from time to time until it is finally terminated.",
         "may from time to time adjourn a trial until it is finally terminated",
         "peut, à l’occasion, ajourner un procès jusqu’à ce qu’il soit définitivement terminé",
         (PART_XIX, "The trial has not finally terminated."), (PROVINCIAL_JUDGE,)),
    rule("571-2-JUSTICE", "571(2)", "duty", JUDGE,
         "Consider the interests of justice when deciding whether to adjourn.",
         "shall consider the interests of justice",
         "prend en considération l’intérêt de la justice", ADJOURNMENT_DECISION, (PROVINCIAL_JUDGE,)),
    rule("571-2-VICTIM", "571(2)", "duty", JUDGE,
         "Include the interests of any victim of the offence in deciding whether to adjourn. The English asks whether information related to those interests is readily available, and the French asks whether it is at the judge's disposal. An outcome that depends on the difference is reserved.",
         "including the interests of any victim of the offence in question if information related to the victim’s interests is readily available",
         "si les renseignements à ce sujet sont à sa disposition, l’intérêt de toute victime de l’infraction en cause",
         (*ADJOURNMENT_DECISION, VICTIM_INFORMATION), (PROVINCIAL_JUDGE, VICTIM)),
]

PARTS = (
    ("XVI", "The provisions of Part XVI", "Les dispositions de la partie XVI", (), ()),
    ("XVIII", "the provisions of Part XVIII relating to transmission of the record by a provincial court judge",
     "les dispositions de la partie XVIII relatives à la transmission du dossier par un juge de la cour provinciale",
     ("The provision concerns transmission of the record by a provincial court judge who holds a preliminary inquiry.",),
     (PROVINCIAL_JUDGE,)),
    ("XX", "the provisions of Parts XX and XXIII", "les dispositions des parties XX et XXIII", (), ()),
    ("XXIII", "the provisions of Parts XX and XXIII", "les dispositions des parties XX et XXIII", (), ()),
)
for part, english, french, conditions, links in PARTS:
    subject = "those record transmission provisions of Part XVIII" if part == "XVIII" else f"the provisions of Part {part}"
    DATA.append(
        rule(f"572-{part}", "572", "applicationGate", TRIAL_COURT,
             f"Apply {subject} to the Part XIX proceeding to the extent compatible with Part XIX, with modifications required by the circumstances.",
             english, french, (PART_XIX, *conditions, "The referred provision is consistent with Part XIX to the extent applied."),
             links, (edge("subjectTo", "Part XIX", "in so far as they are not inconsistent with this Part",
                          french="dans la mesure où elles ne sont pas incompatibles avec la présente partie"),))
    )


# The worked cases were sealed in pre-draft.md. These examples check their
# RuleData boundaries. The legal predicates remain prose in the rules layer.
GOLDEN_CHECKS = {
    "ordinary_written_indictment": (
        'rule_CC_566_1.conditions.contains "The trial is not before a provincial court judge." = true'
    ),
    "nunavut_form_4_request": (
        'rule_CC_566_dot_1_2.conditions.contains "One of the parties requests a preliminary inquiry under subsection 536.1(3)." = true'
    ),
    "nunavut_displacement": 'edgeExists rules "CC-566.1-4" "566" .exception = true',
    "joint_election_requires_disagreement": (
        'rule_CC_567.conditions[2]! = rule_CC_567_dot_1_1.conditions[2]! ∧ '
        'rule_CC_567.conditions[2]! = "Their elections, re-elections and deemed elections do not all select the same mode of trial."'
    ),
    "joint_information_has_paired_qualifications": (
        "rule_CC_567.conditions[1]! = rule_CC_567_dot_1_1.conditions[1]! ∧ "
        f"rule_CC_567.conditions[1]! = {json.dumps(JOINT_INFORMATION, ensure_ascii=False)}"
    ),
    "five_years_is_excluded": (
        "rule_CC_568_JURY.conditions[2]! = rule_CC_569_1_JURY.conditions[2]! ∧ "
        'rule_CC_568_JURY.conditions[2]! = "The alleged offence is not punishable with imprisonment for five years or less."'
    ),
    "inquiry_exceptions_are_separate": (
        "rule_CC_568_INQUIRY.conditions.drop 3 = rule_CC_569_1_INQUIRY.conditions.drop 3 ∧ "
        'rule_CC_568_INQUIRY.conditions.drop 3 = ["A preliminary inquiry has not already been held.", '
        '"The accused did not re-elect under subsection 565(2)."]'
    ),
    "request_is_not_an_acquittal_gate": (
        "rule_CC_570_2_ACQUIT.conditions = rule_CC_570_2_DRAW.conditions ∧ "
        'rule_CC_570_2_COPY.conditions = rule_CC_570_2_DRAW.conditions ++ ["A certified copy is requested."]'
    ),
    "guilt_and_acquittal_require_a_part_xix_trial": (
        "rule_CC_570_1_ENDORSE.conditions[0]! = rule_CC_570_2_ACQUIT.conditions[0]! ∧ "
        'rule_CC_570_1_ENDORSE.conditions[0]! = "The accused is tried under Part XIX."'
    ),
    "identity_is_required_for_sufficiency": (
        'rule_CC_570_4.conditions.contains "The identity of the person to whom the conviction or order relates is proved." = true'
    ),
    "warrant_excludes_organizations": (
        'rule_CC_570_5_WARRANT.conditions = ["An accused other than an organization is convicted, subject to the stated bilingual reservation."]'
    ),
    "warrant_copy_requires_same_clerk": (
        'rule_CC_570_6.conditions = ["A court clerk signed the warrant of committal.", '
        '"The same clerk certified the copy of the warrant."]'
    ),
    "justice_and_conditional_victim_interests": (
        "rule_CC_571_2_VICTIM.conditions.take 2 = rule_CC_571_2_JUSTICE.conditions ∧ "
        "rule_CC_571_2_VICTIM.conditions.length = 3"
    ),
    "preliminary_inquiry_import_is_limited_to_transmission": (
        'rule_CC_572_XVIII.conditions.contains "The provision concerns transmission of the record by a provincial court judge who holds a preliminary inquiry." = true'
    ),
}


def lean_string(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", rule_id.replace(".", "_dot_"))


def render(rules, definitions):
    imports = sorted({PROVIDERS[key].split(".")[0] for key in definitions})
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        f"-- Claim #{CLAIM}, {STATEMENT}. Criminal Code Part XIX, sections 566 through 572.",
        "import CaLaw.Rules",
        *(f"import CaLaw.Rules.{module}" for module in imports),
        "", "set_option maxRecDepth 16384", "",
        f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
        "def definitionIds : List String := [" + ", ".join(PROVIDERS[key] + ".id" for key in definitions) + "]", "",
    ]
    for row in rules:
        edges = ", ".join(
            "{ kind := ." + item["kind"] + ", target := " + lean_string(item["target"])
            + ", targetEncoded := " + str(item["targetEncoded"]).lower()
            + ", words := " + lean_string(item["words"]) + ", note := " + lean_string(item["note"]) + " }"
            for item in row["overrides"]
        )
        lines += [
            f"def {lean_name(row['id'])} : Rule :=",
            f"  {{ id := {lean_string(row['id'])}, provision := {lean_string(row['provision'])},",
            f"    sectionLabel := {lean_string(row['section'])}, kind := .{row['kind']},",
            f"    actor := {lean_string(row['actor'])},",
            f"    statement := {lean_string(row['statement'])},",
            "    conditions := [" + ", ".join(map(lean_string, row["conditions"])) + "],",
            f"    overrides := [{edges}],",
            f"    quote := {lean_string(row['quote'])},",
            "    defLinks := [" + ", ".join(map(lean_string, row["defLinks"])) + "] }", "",
        ]
    lines += [
        "def sectionLabels : List String := [" + ", ".join(map(lean_string, SCOPE)) + "]",
        "def rules : List Rule := [" + ", ".join(lean_name(row["id"]) for row in rules) + "]", "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", "",
    ]
    for name, predicate in GOLDEN_CHECKS.items():
        lines += [f"theorem golden_{name} : {predicate} := by decide", ""]
    return "\n".join([*lines, f"end CaLaw.Rules.{MODULE}", ""])


def load_provisions(path, form_word):
    root = ET.parse(path).getroot()
    packets = {}
    for section in root.findall("Body/Section"):
        label = section.findtext("Label")
        if label not in SCOPE:
            continue
        subsections = section.findall("Subsection")
        for unit in subsections or [section]:
            provision = label + (unit.findtext("Label") if subsections else "")
            if unit.find("Repealed") is not None or unit.get("in-force") == "no":
                raise ValueError(f"Unexpected repeal or uncommenced text in {path}: {provision}")
            packets[provision] = " ".join("".join(text.itertext()) for text in unit.findall("Text"))
    forms = {
        match.group(1)
        for form in root.iter("ScheduleFormHeading")
        if (match := re.match(form_word + r"\s+(\d+)", " ".join(form.itertext()).strip(), flags=re.I))
    }
    missing_forms = {"4", "21", "35", "36", "37"} - forms
    if missing_forms:
        raise ValueError(f"Missing forms in {path}: {sorted(missing_forms)}")
    latest = next(section for section in root.findall("Body/Section") if section.findtext("Label") == "571")
    dates = {node.get("{http://justice.gc.ca/lims}inforce-start-date") for node in latest.findall("Subsection")}
    if dates != {"2026-07-18"}:
        raise ValueError(f"Unexpected paired section 571 in-force dates in {path}: {dates}")
    return packets


def check_anchor(words, packet, rule_id, kind):
    if norm(words) not in norm(packet):
        raise ValueError(f"{rule_id}: {kind} absent from provision: {words}")


def main():
    en = load_provisions(SOURCE / "eng" / "acts" / "C-46.xml", "FORM")
    fr = load_provisions(SOURCE / "fra" / "lois" / "C-46.xml", "FORMULE")
    provisions = {row["provision"] for row in DATA}
    if en.keys() != provisions or fr.keys() != provisions or len(provisions) != 22:
        raise ValueError("The draft does not match the 22 live units in both pinned editions.")
    if len({row["id"] for row in DATA}) != len(DATA):
        raise ValueError("Duplicate rule IDs.")
    definitions = sorted({key for row in DATA for key in row["defLinks"]})
    if set(definitions) - PROVIDERS.keys():
        raise ValueError("An encoded definition link lacks a landed provider.")

    rules = []
    for draft in DATA:
        rule_id = draft["id"]
        provision = draft["provision"]
        check_anchor(draft["quote"], en[provision], rule_id, "English quote")
        check_anchor(draft["frAnchor"], fr[provision], rule_id, "French quote")
        edges = []
        for item in draft["overrides"]:
            check_anchor(item["words"], en[provision], rule_id, "English override")
            check_anchor(item["frAnchor"], fr[provision], rule_id, "French override")
            kept = {key: value for key, value in item.items() if key != "frAnchor"}
            kept["targetEncoded"] = item["kind"] != "deeming" and item["target"] in provisions
            edges.append(kept)
        row = {key: value for key, value in draft.items() if key != "frAnchor"}
        row["overrides"] = edges
        rules.append(row)

    (ROOT / "results" / f"{BLOCK}-rules.json").write_text(
        json.dumps(rules, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    (ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean").write_text(render(rules, definitions), encoding="utf-8")
    edges = [item for row in rules for item in row["overrides"]]
    resolved = sum(item["targetEncoded"] for item in edges)
    kinds = dict(sorted(Counter(row["kind"] for row in rules).items()))
    print(f"{BLOCK}: {len(rules)} rules {kinds}, {len(edges)} edges "
          f"({resolved} resolved, {len(edges) - resolved} marked unencoded), "
          f"{sum(len(row['defLinks']) for row in rules)} definition links, "
          f"{sum(len(row['conditions']) for row in rules)} prose conditions, "
          f"{len(GOLDEN_CHECKS)} Lean golden assertions")
    print("all paired quote, override-words, forms, section and section 571 commencement checks pass")


if __name__ == "__main__":
    main()
