#!/usr/bin/env python3
"""First-pass rules for PCMLTFR compliance programs and special measures.

Scope: SOR/2002-184 sections 156 and 157, with five locally encoded
definition rules and six definitions reused from block A. Statement hash:
stmt-54ad21cb, issued on the live block page.

The checker verifies structural labels, verbatim quotes, override words,
definition links, scope completeness, and exact amounts. It renders
CaLaw/Rules/PcmltfrComplianceProgram.lean and exports JSON. The rendered
Lean file is generated, never edited by hand.

No formula or typed condition is invented. Prose conditions are marked debt
under Design Plan v2. The two-year review interval and 30-day reporting
deadline are also carried as exact rational amounts.

Run: python3 tools/rules_pcmltfr-compliance-program.py
Then: lake env lean CaLaw/Rules/PcmltfrComplianceProgram.lean
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
REG_XML = os.path.join(
    ROOT, "src-data", "laws-lois-xml", "eng", "regulations", "SOR-2002-184.xml"
)
ACT_XML = os.path.join(
    ROOT, "src-data", "laws-lois-xml", "eng", "acts", "P-24.501.xml"
)
REG_CHAPTER = "SOR/2002-184"
ACT_CHAPTER = "P-24.501"
BLOCK = "pcmltfr-compliance-program"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "PcmltfrComplianceProgram.lean")
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")
NAMESPACE = "CaLaw.Rules.PcmltfrComplianceProgram"

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}

# Reused definition IDs from pcmltfr-msb-vasp-reporting-a.
D_ACT = "PCMLTFR-D-ACT"
D_CLIENT = "PCMLTFR-D-CLIENT"
D_ENTITY = "PCMLTFR-D-ENTITY"
D_IEFT = "PCMLTFR-D-IEFT"
D_PERSON = "PCMLTFR-D-PERSON"
D_PRESCRIBED = "PCMLTFR-D-PRESCRIBED"
REUSED_DEFS = {
    D_ACT, D_CLIENT, D_ENTITY, D_IEFT, D_PERSON, D_PRESCRIBED,
}

D_AFFILIATED = "PCMLTFR-D-AFFILIATED"
D_CORRESPONDENT = "PCMLTFR-D-CORRESPONDENT-BANKING-RELATIONSHIP"
D_MLO = "PCMLTFR-D-MONEY-LAUNDERING-OFFENCE"
D_SENIOR = "PCMLTFR-D-SENIOR-OFFICER"
D_TAFO = "PCMLTFR-D-TERRORIST-ACTIVITY-FINANCING-OFFENCE"

PERSON_ENTITY = [D_PERSON, D_ENTITY]
RISK_DEFS = [D_MLO, D_TAFO]
HIGH_RISK_CONDITION = (
    "under unencoded Act subsection 9.6(3), the person or entity considers "
    "the subsection 9.6(2) risk high, or prescribed circumstances apply"
)
REVIEW_AMOUNTS = [("review interval in years", 2, 1)]
REPORT_AMOUNTS = [("review report deadline in days", 30, 1)]


def E(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def R(rid, provision, section, kind, actor, statement, *,
      conditions=(), overrides=(), quote="", amounts=(), def_links=(),
      instrument="reg", local_def=False):
    statement = statement.strip()
    if conditions:
        statement += " Prose conditions are marked debt under Design Plan v2."
    if amounts:
        statement += " The period is also carried as an exact amount; no formula is encoded."
    return {
        "id": rid,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "formula": None,
        "amounts": list(amounts),
        "defLinks": list(def_links),
        "_instrument": instrument,
        "_localDef": local_def,
    }


DATA = [
    R(
        D_CORRESPONDENT, "1(2)", "1", "definition", "the Act",
        "Correspondent banking relationship has the meaning in Act subsection 9.4(3): a relationship created by an agreement or arrangement under which an entity referred to in Act paragraphs 5(a), (b), (d), (e) or (e.1), or a prescribed entity referred to in Act section 5, undertakes to provide a prescribed foreign entity with prescribed services or international electronic funds transfers, cash management or cheque clearing services. Act subsection 9.4(3), the listed Act provisions, prescribed services, and the prescribed foreign entity are not encoded in this block.",
        conditions=[
            "the relationship is created by an agreement or arrangement",
            "the provider is an entity referred to in Act paragraphs 5(a), (b), (d), (e) or (e.1), or an entity referred to in Act section 5 that is prescribed",
            "the provider undertakes to provide the services to a prescribed foreign entity",
            "the services are prescribed services or international electronic funds transfers, cash management or cheque clearing services",
        ],
        quote="correspondent banking relationship has the same meaning as in subsection 9.4(3) of the Act",
        def_links=[D_ACT, D_ENTITY, D_PRESCRIBED, D_IEFT], local_def=True,
    ),
    R(
        D_SENIOR, "1(2)", "1", "definition", "the Act",
        "Senior officer, in respect of an entity, means a director of the entity who is one of its full-time employees; the entity’s chief executive officer, chief operating officer, president, secretary, treasurer, controller, chief financial officer, chief accountant, chief auditor or chief actuary, or any person who performs any of those functions; or any other officer who reports directly to the entity’s board of directors, chief executive officer or chief operating officer.",
        conditions=[
            "paragraph (a) covers a director of the entity who is one of its full-time employees",
            "paragraph (b) covers the entity’s chief executive officer, chief operating officer, president, secretary, treasurer, controller, chief financial officer, chief accountant, chief auditor or chief actuary, or any person who performs any of those functions",
            "paragraph (c) covers any other officer who reports directly to the entity’s board of directors, chief executive officer or chief operating officer",
        ],
        quote="senior officer , in respect of an entity, means (a) a director of the entity who is one of its full-time employees;",
        def_links=PERSON_ENTITY, local_def=True,
    ),
    R(
        D_MLO, "2(1)", "2", "definition", "the Act",
        "Money laundering offence means an offence under subsection 462.31(1) or (2.1) of the Criminal Code. Those Criminal Code offences are not encoded in this block.",
        conditions=[
            "the offence is under subsection 462.31(1) or (2.1) of the Criminal Code",
        ],
        quote="money laundering offence means an offence under subsection 462.31(1) or (2.1) of the Criminal Code",
        instrument="act", local_def=True,
    ),
    R(
        D_TAFO, "2(1)", "2", "definition", "the Act",
        "Terrorist activity financing offence means an offence under section 83.02, 83.03 or 83.04 of the Criminal Code, or an offence under section 83.12 of the Criminal Code arising out of a contravention of section 83.08 of that Act. Those Criminal Code offences and the section 83.08 contravention are not encoded in this block.",
        conditions=[
            "the first branch is an offence under section 83.02, 83.03 or 83.04 of the Criminal Code",
            "the second branch is an offence under section 83.12 of the Criminal Code arising out of a contravention of section 83.08 of that Act",
        ],
        quote="terrorist activity financing offence means an offence under section 83.02, 83.03 or 83.04 of the Criminal Code or an offence under section 83.12 of the Criminal Code arising out of a contravention of section 83.08 of that Act",
        instrument="act", local_def=True,
    ),
    R(
        D_AFFILIATED, "4", "4", "definition", "the Act",
        "For the purposes of the Regulations, an entity is affiliated with another entity if one of them is wholly owned by the other, if both are wholly owned by the same entity, or if their financial statements are consolidated.",
        conditions=[
            "first alternative: one entity is wholly owned by the other",
            "second alternative: both entities are wholly owned by the same entity",
            "third alternative: the entities’ financial statements are consolidated",
        ],
        quote="For the purposes of these Regulations, an entity is affiliated with another entity if one of them is wholly owned by the other, if both are wholly owned by the same entity or if their financial statements are consolidated.",
        def_links=[D_ENTITY], local_def=True,
    ),
    R(
        "PCMLTFR-156-1", "156(1)", "156", "duty", "a person or entity referred to in subsection 9.6(1) of the Act",
        "For the purposes of Act subsection 9.6(1), implement the compliance program referred to in that subsection by every means listed in paragraphs 156(1)(a) to (f). Act subsection 9.6(1), including its reference to Parts 1 and 1.1 of the Act, is not encoded in this block.",
        conditions=[
            "the person or entity is referred to in Act subsection 9.6(1)",
            "implementation includes every element in paragraphs (a) to (f)",
        ],
        quote="For the purposes of subsection 9.6(1) of the Act, a person or entity referred to in that subsection shall implement the compliance program referred to in that subsection by",
        def_links=[D_ACT] + PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-156-1A", "156(1)(a)", "156", "duty", "a person or entity implementing the compliance program",
        "Implement the compliance program by appointing a person who is to be responsible for implementing it or, in the case of a person, taking responsibility for implementing it.",
        conditions=[
            "the person or entity appoints a person responsible for implementing the program, or, if the reporting person is an individual, takes responsibility for implementing it personally",
        ],
        quote="appointing a person who is to be responsible for implementing the program or, in the case of a person, taking responsibility for implementing the program;",
        def_links=PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-156-1B", "156(1)(b)", "156", "duty", "a person or entity implementing the compliance program",
        "Develop and apply written compliance policies and procedures that are kept up to date and, in the case of an entity, are approved by a senior officer.",
        conditions=[
            "the compliance policies and procedures are developed and applied",
            "the policies and procedures are written",
            "the policies and procedures are kept up to date",
            "in the case of an entity, the policies and procedures are approved by a senior officer",
        ],
        quote="developing and applying written compliance policies and procedures that are kept up to date and, in the case of an entity, are approved by a senior officer;",
        def_links=PERSON_ENTITY + [D_SENIOR],
    ),
    R(
        "PCMLTFR-156-1C", "156(1)(c)", "156", "duty", "a person or entity implementing the compliance program",
        "Assess and document the risk referred to in Act subsection 9.6(2), taking into consideration every factor in subparagraphs (i) to (v). Act subsection 9.6(2), Act paragraphs 5(a) to (g), and the repealed business relationship definition are not encoded in this block.",
        conditions=[
            "assess and document the risk referred to in Act subsection 9.6(2)",
            "subparagraph (i) requires consideration of their clients, business relationships and correspondent banking relationships",
            "subparagraph (ii) requires consideration of their products, services and delivery channels",
            "subparagraph (iii) requires consideration of the geographic location of their activities",
            "subparagraph (iv) applies in the case of an entity referred to in any of Act paragraphs 5(a) to (g)",
            "subparagraph (iv) requires consideration of any risk resulting from the activities of an affiliated entity that either is referred to in any of those paragraphs or carries out activities outside Canada similar to those of a person or entity referred to in any of those paragraphs",
            "subparagraph (v) requires consideration of any other relevant factor",
        ],
        quote="assessing and documenting the risk referred to in subsection 9.6(2) of the Act, taking into consideration",
        def_links=[D_ACT, D_CLIENT, D_CORRESPONDENT, D_AFFILIATED] + PERSON_ENTITY + RISK_DEFS,
    ),
    R(
        "PCMLTFR-156-1D", "156(1)(d)", "156", "duty", "a person or entity implementing the compliance program that has employees, agents or mandataries or other authorized persons",
        "If the person or entity has employees, agents or mandataries or other persons authorized to act on their behalf, develop and maintain a written, ongoing compliance training program for those employees, agents or mandataries or other persons.",
        conditions=[
            "the person or entity has employees, agents or mandataries or other persons authorized to act on their behalf",
            "the compliance training program is developed and maintained for those employees, agents or mandataries or other persons",
            "the compliance training program is written and ongoing",
        ],
        quote="if the person or entity has employees, agents or mandataries or other persons who are authorized to act on their behalf, developing and maintaining a written, ongoing compliance training program for those employees, agents or mandataries or other persons;",
        def_links=PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-156-1E", "156(1)(e)", "156", "duty", "a person or entity implementing the compliance program",
        "Institute and document a plan for the ongoing compliance training program and deliver the training.",
        conditions=[
            "a plan for the ongoing compliance training program is instituted",
            "the plan is documented",
            "the training is delivered",
        ],
        quote="instituting and documenting a plan for the ongoing compliance training program and delivering the training; and",
        def_links=PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-156-1F", "156(1)(f)", "156", "duty", "a person or entity implementing the compliance program",
        "Institute and document a plan for a review of the compliance program for the purpose of testing its effectiveness.",
        conditions=[
            "a plan for a review of the compliance program is instituted",
            "the plan is documented",
            "the purpose of the review is testing the compliance program’s effectiveness",
        ],
        quote="instituting and documenting a plan for a review of the compliance program for the purpose of testing its effectiveness.",
        def_links=PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-156-2", "156(2)", "156", "duty", "a person or entity intending a new development or new technology",
        "Before carrying out a new development or introducing a new technology that may have an impact on a listed aspect of their activities, assess and document the Act subsection 9.6(2) risk in accordance with paragraph 156(1)(c). Act subsection 9.6(2) and the repealed business relationship definition are not encoded in this block.",
        conditions=[
            "the person or entity intends to carry out a new development or introduce a new technology",
            "the development or technology may have an impact on their clients, business relationships, products, services or delivery channels, or the geographic location of their activities",
            "they assess and document the risk referred to in Act subsection 9.6(2)",
            "the assessment and documentation occur before carrying out the development or introducing the technology",
            "the assessment and documentation are in accordance with paragraph 156(1)(c)",
        ],
        overrides=[E(
            "subjectTo", "156(1)(c)", "in accordance with paragraph (1)(c)",
            "The new-development or new-technology assessment must follow the encoded paragraph 156(1)(c) risk assessment.",
        )],
        quote="If the person or entity intends to carry out a new development or introduce a new technology that may have an impact on their clients, business relationships, products, services or delivery channels or the geographic location of their activities, they shall, in accordance with paragraph (1)(c), assess and document the risk referred to in subsection 9.6(2) of the Act before doing so.",
        def_links=[D_ACT, D_CLIENT] + PERSON_ENTITY + RISK_DEFS,
    ),
    R(
        "PCMLTFR-156-3", "156(3)", "156", "duty", "an internal or external auditor of the person or entity, or the person or entity if they do not have an auditor",
        "Carry out the review referred to in paragraph 156(1)(f) and document its results every two years. An internal or external auditor of the person or entity carries out the review, or the person or entity does so if they do not have an auditor.",
        conditions=[
            "the review is the review referred to in paragraph 156(1)(f)",
            "an internal or external auditor of the person or entity carries out the review, or the person or entity carries it out if they do not have an auditor",
            "the review is carried out every two years",
            "the results are documented every two years",
        ],
        quote="A review referred to in paragraph (1)(f) shall be carried out and the results documented every two years by an internal or external auditor of the person or entity, or by the person or entity if they do not have an auditor.",
        amounts=REVIEW_AMOUNTS, def_links=PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-156-4", "156(4)", "156", "duty", "an entity whose compliance program review has been completed",
        "Report the review findings, any updates made to the policies and procedures within the reporting period, and the implementation status of those updates in writing to a senior officer within 30 days after the day on which the review is completed.",
        conditions=[
            "the report contains the findings of the review",
            "the report contains any updates made to the policies and procedures within the reporting period",
            "the report contains the status of implementation of those updates",
            "the report is made in writing to a senior officer",
            "the English text requires the report within 30 days after the day the review is completed; the French text refers to 30 days following the date of the review",
        ],
        quote="An entity shall report the findings of the review, any updates made to the policies and procedures within the reporting period and the status of the implementation of those updates in writing to a senior officer within 30 days after the day on which the review is completed.",
        amounts=REPORT_AMOUNTS, def_links=[D_ENTITY, D_SENIOR],
    ),
    R(
        "PCMLTFR-157", "157", "157", "definition", "the Act",
        "For Act subsection 9.6(3), the prescribed special measures required of a person or entity referred to in Act subsection 9.6(1) are the development and application of written policies and procedures for the measures in paragraphs 157(a) and (b). The high-risk or prescribed-circumstances trigger is in Act subsection 9.6(3), which is not encoded; section 157 does not prescribe those circumstances.",
        conditions=[
            "the person or entity is referred to in Act subsection 9.6(1) and acts for the purposes of Act subsection 9.6(3)",
            HIGH_RISK_CONDITION,
            "the special measures are the development and application of written policies and procedures for paragraphs (a) and (b)",
        ],
        quote="The prescribed special measures that are required to be taken by a person or entity referred to in subsection 9.6(1) of the Act for the purposes of subsection 9.6(3) of the Act are the development and application of written policies and procedures for",
        def_links=[D_ACT, D_PRESCRIBED] + PERSON_ENTITY,
    ),
    R(
        "PCMLTFR-157-A", "157(a)", "157", "duty", "a person or entity taking special measures for the purposes of Act subsection 9.6(3)",
        "Develop and apply written policies and procedures for taking enhanced measures, based on an assessment of the risk, to verify the identity of any person or entity.",
        conditions=[
            HIGH_RISK_CONDITION,
            "the policies and procedures are written, developed and applied",
            "the enhanced measures are based on an assessment of the risk",
            "the enhanced measures verify the identity of any person or entity",
        ],
        quote="taking enhanced measures, based on an assessment of the risk, to verify the identity of any person or entity; and",
        def_links=[D_ACT, D_PRESCRIBED] + PERSON_ENTITY + RISK_DEFS,
    ),
    R(
        "PCMLTFR-157-B", "157(b)", "157", "duty", "a person or entity taking special measures for the purposes of Act subsection 9.6(3)",
        "Develop and apply written policies and procedures for taking any other enhanced measure to mitigate the risks, including both measures listed in subparagraphs (i) and (ii).",
        conditions=[
            HIGH_RISK_CONDITION,
            "the policies and procedures are written, developed and applied",
            "the measure is any other enhanced measure to mitigate the risks",
            "the other enhanced measures include the information update in subparagraph (i) and the ongoing monitoring in subparagraph (ii)",
        ],
        quote="taking any other enhanced measure to mitigate the risks, including",
        def_links=[D_ACT, D_PRESCRIBED] + PERSON_ENTITY + RISK_DEFS,
    ),
    R(
        "PCMLTFR-157-BI", "157(b)(i)", "157", "duty", "a person or entity taking special measures for the purposes of Act subsection 9.6(3)",
        "At a frequency appropriate to the level of risk, ensure that client identification information and information collected under section 138 are up to date. Section 138 is not encoded in this block.",
        conditions=[
            HIGH_RISK_CONDITION,
            "the frequency is appropriate to the level of risk",
            "client identification information is kept up to date",
            "information collected under section 138 is kept up to date",
        ],
        quote="ensuring, at a frequency appropriate to the level of risk, that client identification information and information collected under section 138 is up to date, and",
        def_links=[D_ACT, D_CLIENT, D_PRESCRIBED] + PERSON_ENTITY + RISK_DEFS,
    ),
    R(
        "PCMLTFR-157-BII", "157(b)(ii)", "157", "duty", "a person or entity taking special measures for the purposes of Act subsection 9.6(3)",
        "At a frequency appropriate to the level of risk, conduct ongoing monitoring of business relationships referred to in section 123.1. Section 123.1 is not encoded. The section 1 definitions of ongoing monitoring and business relationship are repealed, so no current definition is encoded for either term.",
        conditions=[
            HIGH_RISK_CONDITION,
            "the frequency is appropriate to the level of risk",
            "the conduct is ongoing monitoring of business relationships referred to in section 123.1",
            "the repealed section 1 definitions of ongoing monitoring and business relationship supply no current definition",
        ],
        quote="conducting, at a frequency appropriate to the level of risk, the ongoing monitoring of business relationships referred to in section 123.1.",
        def_links=[D_ACT, D_PRESCRIBED] + PERSON_ENTITY + RISK_DEFS,
    ),
]

EXPECTED_OPERATIVE = {
    "156(1)", "156(1)(a)", "156(1)(b)", "156(1)(c)", "156(1)(d)",
    "156(1)(e)", "156(1)(f)", "156(2)", "156(3)", "156(4)",
    "157", "157(a)", "157(b)", "157(b)(i)", "157(b)(ii)",
}
EXPECTED_DEFINITIONS = {
    D_AFFILIATED, D_CORRESPONDENT, D_MLO, D_SENIOR, D_TAFO,
}
COMBOS = [
    ("PCMLTFR-156-2", "156(1)(c)", "subjectTo"),
]


def strip_tags(value):
    value = re.sub(r"<[^>]+>", " ", value)
    value = html.unescape(value)
    return re.sub(r"\s+", " ", value).strip()


def section_texts(path):
    """Return first body section text per label, without notes."""
    with open(path, encoding="utf-8") as source:
        xml = source.read()
    out = {}
    for match in re.finditer(r"<Section [^>]*>(.*?)</Section>", xml, re.S):
        body = match.group(1)
        label_match = re.search(r"<Label>([^<]+)</Label>", body)
        if not label_match:
            continue
        body = re.sub(r"<MarginalNote\b.*?</MarginalNote>", " ", body, flags=re.S)
        body = re.sub(r"<HistoricalNote\b.*?</HistoricalNote>", " ", body, flags=re.S)
        label = label_match.group(1).strip()
        if label not in out:
            out[label] = strip_tags(body)
    return out


def lean_str(value):
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_name(rid):
    return "rule_" + rid.replace(".", "_d").replace("-", "_")


def render(rules, labels, local_defs, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- PCMLTFR SOR/2002-184 sections 156 and 157, with local and reused definitions.",
        "-- Reuses definition IDs from CaLaw.Rules.PcmltfrMsbVaspReportingA.",
        "import CaLaw.Rules",
        "import CaLaw.Rules.PcmltfrMsbVaspReportingA",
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
        f"def definitionIds : List String := [{', '.join(lean_str(x) for x in local_defs)}] ++",
        "  CaLaw.Rules.PcmltfrMsbVaspReportingA.definitionIds",
        "",
    ]
    names = []
    for rule in rules:
        name = lean_name(rule["id"])
        names.append(name)
        lines.extend([
            f"def {name} : Rule :=",
            f"  {{ id := {lean_str(rule['id'])},",
            f"    provision := {lean_str(rule['provision'])},",
            f"    sectionLabel := {lean_str(rule['section'])},",
            f"    kind := .{rule['kind']},",
            f"    actor := {lean_str(rule['actor'])},",
            f"    statement := {lean_str(rule['statement'])},",
            f"    conditions := [{', '.join(lean_str(x) for x in rule['conditions'])}],",
        ])
        if rule["overrides"]:
            lines.append("    overrides := [")
            for edge in rule["overrides"]:
                lines.append(
                    f"      {{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
                    f"targetEncoded := {'true' if edge['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(edge['words'])}, note := {lean_str(edge['note'])} }},"
                )
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(rule['quote'])},")
        lines.append("    formula := none,")
        amounts = ", ".join(
            f"({lean_str(name)}, ⟨{num}, {den}⟩)"
            for name, num, den in rule["amounts"]
        )
        lines.append(f"    amounts := [{amounts}],")
        lines.append(
            f"    defLinks := [{', '.join(lean_str(x) for x in rule['defLinks'])}] }}"
        )
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.extend([
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])
    for index, (rid, target, kind) in enumerate(COMBOS, 1):
        lines.append(
            f"theorem combo_{index} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide"
        )
    lines.extend([
        "",
        "-- Golden cases fixed in results/pcmltfr-compliance-program-golden.md before drafting.",
        "theorem golden_review_kind : rule_PCMLTFR_156_3.kind = .duty := by decide",
        "theorem golden_review_actor : rule_PCMLTFR_156_3.conditions.contains \"an internal or external auditor of the person or entity carries out the review, or the person or entity carries it out if they do not have an auditor\" = true := by decide",
        "theorem golden_review_interval : rule_PCMLTFR_156_3.amounts.contains (\"review interval in years\", ⟨2, 1⟩) = true := by decide",
        "theorem golden_report_kind : rule_PCMLTFR_156_4.kind = .duty := by decide",
        "theorem golden_report_contents : (rule_PCMLTFR_156_4.conditions.contains \"the report contains the findings of the review\") && (rule_PCMLTFR_156_4.conditions.contains \"the report contains any updates made to the policies and procedures within the reporting period\") && (rule_PCMLTFR_156_4.conditions.contains \"the report contains the status of implementation of those updates\") = true := by decide",
        "theorem golden_report_deadline : rule_PCMLTFR_156_4.amounts.contains (\"review report deadline in days\", ⟨30, 1⟩) = true := by decide",
        "theorem golden_special_measures_kinds : (rule_PCMLTFR_157.kind == .definition) && (rule_PCMLTFR_157_A.kind == .duty) && (rule_PCMLTFR_157_B.kind == .duty) && (rule_PCMLTFR_157_BI.kind == .duty) && (rule_PCMLTFR_157_BII.kind == .duty) = true := by decide",
        "theorem golden_special_measures_trigger : rule_PCMLTFR_157_A.conditions.contains \"under unencoded Act subsection 9.6(3), the person or entity considers the subsection 9.6(2) risk high, or prescribed circumstances apply\" = true := by decide",
        "theorem golden_new_development_kind : rule_PCMLTFR_156_2.kind = .duty := by decide",
        "theorem golden_new_development_edge : edgeExists rules \"PCMLTFR-156-2\" \"156(1)(c)\" .subjectTo = true := by decide",
        "",
        f"end {NAMESPACE}",
        "",
    ])
    with open(path, "w", encoding="utf-8") as output:
        output.write("\n".join(lines))


def main():
    with open(CACHE, encoding="utf-8") as source:
        cache = json.load(source)
    reg_inst = {inst["chapter"]: inst for inst in cache["en-regs"]}[REG_CHAPTER]
    act_inst = {inst["chapter"]: inst for inst in cache["en-acts"]}[ACT_CHAPTER]
    reg_labels = [s["label"] for s in reg_inst["sections"] if s["ctx"] == "body"]
    act_labels = [s["label"] for s in act_inst["sections"] if s["ctx"] == "body"]
    all_labels = sorted(set(reg_labels) | set(act_labels))
    texts = {"reg": section_texts(REG_XML), "act": section_texts(ACT_XML)}
    labels = {"reg": reg_labels, "act": act_labels}

    with open(os.path.join(ROOT, "results", "pcmltfr-msb-vasp-reporting-a-rules.json"), encoding="utf-8") as source:
        block_a = json.load(source)
    block_a_defs = {rule["id"] for rule in block_a if rule["kind"] == "definition"}
    failures = []
    if not REUSED_DEFS <= block_a_defs:
        failures.append(f"missing reused definitions: {sorted(REUSED_DEFS - block_a_defs)}")

    ids = [rule["id"] for rule in DATA]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(rid) for rid in ids]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")

    local_defs = [rule["id"] for rule in DATA if rule["_localDef"]]
    if set(local_defs) != EXPECTED_DEFINITIONS:
        failures.append("local definition closure mismatch")
    operative = {rule["provision"] for rule in DATA if not rule["_localDef"]}
    if operative != EXPECTED_OPERATIVE:
        failures.append(
            f"operative scope mismatch: missing {sorted(EXPECTED_OPERATIVE - operative)}, "
            f"unexpected {sorted(operative - EXPECTED_OPERATIVE)}"
        )
    if len(DATA) != 20:
        failures.append(f"expected 20 rules, found {len(DATA)}")

    valid_def_ids = set(local_defs) | REUSED_DEFS
    provisions = {rule["provision"] for rule in DATA}
    output_rules = []
    for original in DATA:
        rule = dict(original)
        instrument = rule.pop("_instrument")
        rule.pop("_localDef")
        if rule["kind"] not in KINDS:
            failures.append(f"{rule['id']}: bad kind {rule['kind']}")
        if rule["section"] not in labels[instrument]:
            failures.append(f"{rule['id']}: section not in {instrument} structural labels")
        if not (
            rule["provision"] == rule["section"]
            or rule["provision"].startswith(rule["section"] + "(")
        ):
            failures.append(f"{rule['id']}: provision does not match its section")
        text = texts[instrument].get(rule["section"])
        if text is None:
            failures.append(f"{rule['id']}: no {instrument} XML section text")
            continue
        if not rule["quote"] or rule["quote"] not in text:
            failures.append(f"{rule['id']}: quote is not a verbatim operative substring")
        if rule["formula"] is not None:
            failures.append(f"{rule['id']}: unexpected formula")
        for edge in rule["overrides"]:
            if edge["kind"] not in OKINDS:
                failures.append(f"{rule['id']}: bad override kind {edge['kind']}")
            if not edge["words"] or edge["words"] not in text:
                failures.append(f"{rule['id']}: override words are not verbatim operative text")
            edge["targetEncoded"] = edge["kind"] != "deeming" and edge["target"] in provisions
        for link in rule["defLinks"]:
            if link not in valid_def_ids:
                failures.append(f"{rule['id']}: dangling defLink {link}")
        for amount in rule["amounts"]:
            if (
                len(amount) != 3 or not isinstance(amount[1], int)
                or not isinstance(amount[2], int) or amount[2] <= 0
            ):
                failures.append(f"{rule['id']}: bad amount {amount!r}")
        output_rules.append(rule)

    for rid, target, kind in COMBOS:
        if not any(
            rule["id"] == rid
            and any(
                edge["target"] == target and edge["kind"] == kind
                for edge in rule["overrides"]
            )
            for rule in output_rules
        ):
            failures.append(f"combo {rid} to {target} ({kind}) is missing")

    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(output_rules, all_labels, local_defs, SLICE)
    with open(EXPORT, "w", encoding="utf-8") as output:
        json.dump(output_rules, output, indent=1, ensure_ascii=False)
        output.write("\n")

    edges = [edge for rule in output_rules for edge in rule["overrides"]]
    resolved = sum(1 for edge in edges if edge["targetEncoded"])
    by_kind = {}
    for rule in output_rules:
        by_kind[rule["kind"]] = by_kind.get(rule["kind"], 0) + 1
    print(
        f"{REG_CHAPTER} {BLOCK}: {len(output_rules)} rules ({by_kind}), "
        f"{len(local_defs)} local definitions (+{len(REUSED_DEFS)} reused from block A), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {len(COMBOS)} combination theorem"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for failure in failures:
            print(" -", failure)
        sys.exit(1)
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
