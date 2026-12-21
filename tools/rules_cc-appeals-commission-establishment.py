#!/usr/bin/env python3
"""Check and render the active C-46 ss. 696.7–696.79 for claim #1393."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-appeals-commission-establishment"
MODULE = "CcAppealsCommissionEstablishment"
SCOPE = ("696.7", *(f"696.7{number}" for number in range(1, 10)))
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
PROVIDER = "CcAppealsSupremeCourt"
PERSON = "CC-2-PERSON"
COMMISSION = "CC-696.7-COMMISSION"
MINISTER = "CC-696.7-MINISTER"
COMMENCEMENT = "Section 3 of S.C. 2024, c. 33 has come into force."
ACTING_LIMIT = "is not, however, authorized to act as Chief Commissioner for more than 90 days without the Governor in Council’s approval"


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), overrides=(),
         definitions=()):
    return {
        "id": f"CC-{provision.replace('(', '-').replace(')', '')}{suffix}",
        "provision": provision,
        "section": provision.partition("(")[0],
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "defLinks": list(definitions),
        "amounts": [],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule(
        "696.7", "definition", "the Act",
        "In Part XXI.2, for a miscarriage-of-justice review application made to the Commission, "
        "the applicant is the person who is the subject of the finding or verdict in question.",
        "means the person who is the subject of the finding or verdict in question",
        suffix="-APPLICANT",
        conditions=("There is a miscarriage-of-justice review application made to the Commission.",),
        definitions=(PERSON, COMMISSION),
    ),
    rule(
        "696.7", "definition", "the Act",
        "In Part XXI.2, the Commission is the Miscarriage of Justice Review Commission established "
        "under subsection 696.71(1).",
        "means the Miscarriage of Justice Review Commission established under subsection 696.71(1)",
        suffix="-COMMISSION",
    ),
    rule(
        "696.7", "definition", "the Act",
        "In Part XXI.2, Minister means the Minister of Justice.",
        "means the Minister of Justice",
        suffix="-MINISTER",
    ),
    rule(
        "696.71(1)", "definition", "the Act",
        "This subsection establishes the Miscarriage of Justice Review Commission.",
        "The Miscarriage of Justice Review Commission is established",
    ),
    rule(
        "696.71(2)", "definition", "the Act",
        "The Commission consists of the Chief Commissioner and four to eight other commissioners.",
        "The Commission consists of a Chief Commissioner and four to eight other commissioners",
        suffix="-COMPOSITION", definitions=(COMMISSION,),
    ),
    rule(
        "696.71(2)", "power", "the Governor in Council",
        "The Governor in Council appoints the Chief Commissioner and the other commissioners "
        "on the Minister's recommendation, to hold office during good behaviour.",
        "appointed to hold office during good behaviour by the Governor in Council on the recommendation of the Minister",
        suffix="-APPOINTMENT",
        conditions=("The Minister recommends the appointment.",),
        definitions=(COMMISSION, MINISTER),
    ),
    rule(
        "696.71(3)", "duty", "the Commission",
        "The Commission must have its head office in the place in Canada designated by the Governor in Council.",
        "The head office of the Commission must be in a place in Canada that is designated by the Governor in Council",
        definitions=(COMMISSION,),
    ),
    rule(
        "696.72(a)", "applicationGate", "the Commission",
        "The active Body text gives the Commission a mandate to review applications for miscarriage of "
        "justice made under Part XXI.1 after section 3 of S.C. 2024, c. 33 comes into force. That "
        "commencement has not occurred at the source pin, so the clause supplies no operative review "
        "authority for an application under the old scheme. The separately enacted future replacement "
        "of section 696.72 is outside this encoding.",
        "review applications made under Part XXI.1 on the grounds of miscarriage of justice after section 3",
        conditions=(COMMENCEMENT, "The application is made under Part XXI.1 on miscarriage-of-justice grounds."),
        definitions=(COMMISSION,),
    ),
    rule(
        "696.72(b)", "definition", "the Act",
        "The Commission's mandate includes making recommendations to address systemic issues that may "
        "lead to miscarriages of justice, to relevant public authorities and bodies. Examples include "
        "the Law Commission of Canada, federal-provincial-territorial committees and working groups, "
        "federal departments and agencies, and parliamentary committees.",
        "make recommendations to address systemic issues that may lead to miscarriages of justice",
        definitions=(COMMISSION,),
    ),
    rule(
        "696.73", "duty", "the Minister",
        "When recommending commissioner appointments, the Minister must seek to reflect Canadian "
        "society's diversity and consider factors such as gender equality and overrepresentation of "
        "groups in the criminal justice system, including Indigenous peoples and Black persons.",
        "the Minister must seek to reflect the diversity of Canadian society",
        conditions=("The Minister is making recommendations for commissioner appointments.",),
        definitions=(MINISTER,),
    ),
    rule(
        "696.74", "definition", "the Act",
        "The Chief Commissioner serves full-time.",
        "The Chief Commissioner is a full-time commissioner",
        suffix="-CHIEF",
    ),
    rule(
        "696.74", "power", "the Governor in Council",
        "Commissioners other than the Chief Commissioner may be appointed full-time or part-time.",
        "The other commissioners may be appointed as full-time or part-time commissioners",
        suffix="-OTHER",
        conditions=("The appointment concerns a commissioner other than the Chief Commissioner.",),
    ),
    rule(
        "696.75(1)", "duty", "commissioners",
        "Commissioners must have knowledge and experience related to the Commission's mandate in the "
        "Governor in Council's opinion.",
        "must have, in the opinion of the Governor in Council, knowledge and experience",
        conditions=("The Governor in Council considers the knowledge and experience related to the mandate.",),
        definitions=(COMMISSION,),
    ),
    rule(
        "696.75(2)", "duty", "the Governor in Council as appointing authority",
        "At least one third of the commissioners, including the Chief Commissioner, must be members "
        "in good standing of a provincial bar and have at least ten years' criminal-law practice "
        "experience at appointment.",
        "At least one third of the commissioners, including the Chief Commissioner",
        conditions=("Count commissioners who satisfy both the bar-standing and ten-year experience tests "
                    "at the time of appointment. The Chief Commissioner must be one of them.",),
    ),
    rule(
        "696.75(3)", "duty", "the Governor in Council as appointing authority",
        "If possible, at least one half of the commissioners must be outside the class of commissioners "
        "described in subsection (2).",
        "At least one half of the commissioners must not, if possible, be persons described in subsection (2)",
        conditions=("Meeting the minimum share outside the subsection (2) qualified class is possible.",),
    ),
    rule(
        "696.76(1)", "definition", "the Act",
        "The Chief Commissioner is the Commission's chief executive officer and supervises and directs "
        "its work and employees.",
        "has supervision over and direction of the work and employees of the Commission",
        definitions=(COMMISSION,),
    ),
    rule(
        "696.76(2)", "power", "the Commission",
        "The Commission may authorize another commissioner described in subsection 696.75(2) to act "
        "as Chief Commissioner during the Chief's absence or incapacity or a vacancy in the office. "
        "The approval limit in the same subsection applies.",
        "the Commission may authorize another commissioner who is a person described in subsection 696.75(2)",
        suffix="-ACTING",
        conditions=("The Chief Commissioner is absent or incapacitated, or that office is vacant.",
                    "The other commissioner is a person described in subsection 696.75(2)."),
        definitions=(COMMISSION,),
    ),
    rule(
        "696.76(2)", "prohibition", "the authorized acting Chief Commissioner",
        "A commissioner authorized under this subsection may act as Chief Commissioner for more "
        "than 90 days only with the Governor in Council's approval.",
        ACTING_LIMIT,
        suffix="-LIMIT",
        conditions=("The commissioner was authorized to act as Chief Commissioner under this subsection.",
                    "The acting period would exceed 90 days and the Governor in Council has not approved it."),
        overrides=(edge("exception", "696.76(2)", ACTING_LIMIT,
                        "Restricts the acting authority given earlier in this subsection."),),
        definitions=(COMMISSION,),
    ),
    rule(
        "696.77(1)", "duty", "the Governor in Council as appointing authority",
        "A commissioner is appointed for at most seven years. To the extent possible, terms must be "
        "staggered so that at most half of the commissioners' terms end in any calendar year.",
        "a term not exceeding seven years such that, to the extent possible",
        conditions=("A commissioner is appointed and a term of office is fixed.",
                    "The staggering requirement applies to the extent possible and uses calendar years."),
    ),
    rule(
        "696.77(2)", "power", "the Governor in Council as appointing authority",
        "A commissioner may be reappointed.",
        "A commissioner may be reappointed",
    ),
    rule(
        "696.77(3)", "power", "the Governor in Council",
        "The Governor in Council may remove a commissioner for cause.",
        "A commissioner may be removed for cause by the Governor in Council",
        conditions=("There is cause for removal.",),
    ),
    rule(
        "696.78(1)", "permission", "a commissioner",
        "A commissioner is entitled to receive the remuneration fixed by the Governor in Council. "
        "This provision gives no numerical rate.",
        "A commissioner is to receive the remuneration that is fixed by the Governor in Council",
    ),
    rule(
        "696.78(2)", "permission", "a commissioner",
        "A commissioner is entitled under Treasury Board directives to payment for travel and living "
        "expenses incurred while absent in the course of their duties and functions from their "
        "ordinary place of work if full-time, or ordinary residence if part-time. English expressly "
        "qualifies the expenses as reasonable. The French expense description lacks that express "
        "modifier, and the treatment of an expense disputed as unreasonable remains outside the encoding.",
        "reasonable travel and living expenses incurred while absent in the course of their duties and functions",
        conditions=("The commissioner incurred travel or living expenses in the course of their duties and functions.",
                    "The commissioner was absent from their ordinary workplace if full-time, or ordinary residence if part-time.",
                    "Payment is in accordance with Treasury Board directives.",
                    "The English text limits payment to reasonable expenses. The treatment of an expense "
                    "disputed as unreasonable under the French wording is reserved."),
    ),
    rule(
        "696.78(3)", "definition", "the Act",
        "A commissioner is deemed an employee for purposes of the Government Employees Compensation Act.",
        "is deemed to be an employee for the purposes of the Government Employees Compensation Act",
        suffix="-COMPENSATION",
        overrides=(edge("deeming", "employee for purposes of the Government Employees Compensation Act",
                        "is deemed to be an employee for the purposes of the Government Employees Compensation Act"),),
    ),
    rule(
        "696.78(3)", "definition", "the Act",
        "A commissioner is deemed employed in the federal public administration for purposes of any "
        "regulations made under section 9 of the Aeronautics Act.",
        "to be employed in the federal public administration for the purposes of any regulations made under section 9 of the Aeronautics Act",
        suffix="-AERONAUTICS",
        overrides=(edge("deeming", "employed in the federal public administration for regulations under Aeronautics Act s. 9",
                        "to be employed in the federal public administration"),),
    ),
    rule(
        "696.79(1)", "duty", "the Chief Commissioner",
        "The Chief Commissioner convenes and presides at Commission meetings.",
        "The Chief Commissioner convenes and presides at meetings of the Commission",
        definitions=(COMMISSION,),
    ),
    rule(
        "696.79(2)", "definition", "the Act",
        "One half of the commissioners holding office constitutes a quorum.",
        "One half of the commissioners holding office constitutes a quorum",
    ),
    rule(
        "696.79(3)", "definition", "the Act",
        "A decision of a majority of the commissioners present at the meeting constitutes a Commission decision.",
        "A decision of a majority of the commissioners at a meeting is a decision of the Commission",
        definitions=(COMMISSION,),
    ),
]

GOLDEN_KINDS = {
    "CC-696.7-APPLICANT": "definition",
    "CC-696.72-a": "applicationGate",
    "CC-696.72-b": "definition",
    "CC-696.76-2-LIMIT": "prohibition",
    "CC-696.78-3-COMPENSATION": "definition",
    "CC-696.78-3-AERONAUTICS": "definition",
    "CC-696.79-2": "definition",
    "CC-696.79-3": "definition",
}
COMBINATIONS = (
    ("CC-696.76-2-LIMIT", "696.76(2)", "exception"),
    ("CC-696.78-3-COMPENSATION", "employee for purposes of the Government Employees Compensation Act", "deeming"),
    ("CC-696.78-3-AERONAUTICS", "employed in the federal public administration for regulations under Aeronautics Act s. 9", "deeming"),
)


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_id(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id)


def lean_strings(values):
    return "[" + ", ".join(map(lean_str, values)) + "]"


LIFTED = {
    "CC-696.7-APPLICANT": "applicant",
    "CC-696.71-2-APPOINTMENT": "appoint",
    "CC-696.72-a": "reviewMandate",
    "CC-696.73": "diversityConsideration",
    "CC-696.74-OTHER": "otherAppointment",
    "CC-696.75-1": "relevantKnowledgeAndExperience",
    "CC-696.75-2": "qualifiedRoster",
    "CC-696.75-3": "outsideClassTarget",
    "CC-696.76-2-ACTING": "authorizeActing",
    "CC-696.76-2-LIMIT": "actingApprovalRequired",
    "CC-696.77-1": "termFixed",
    "CC-696.77-3": "removeForCause",
    "CC-696.78-2": "expensePayment",
}


def render(definition_ids):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1393, statement hash stmt-e0f39e28. Criminal Code ss. 696.7–696.79.",
        "import CaLaw.Rules",
        f"import CaLaw.Rules.{PROVIDER}",
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
    ]
    for item in DATA:
        lines.extend([
            f"def {lean_id(item['id'])} : Rule :=",
            f"  {{ id := {lean_str(item['id'])},",
            f"    provision := {lean_str(item['provision'])},",
            f"    sectionLabel := {lean_str(item['section'])},",
            f"    kind := .{item['kind']},",
            f"    actor := {lean_str(item['actor'])},",
            f"    statement := {lean_str(item['statement'])},",
            f"    conditions := {lean_strings(item['conditions'])},",
        ])
        if gate := item.get("commissionEstablishmentCond"):
            lines.append(f"    commissionEstablishmentCond := some .{gate},")
        edges = [
            f"{{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
            f"targetEncoded := {str(edge['targetEncoded']).lower()}, words := {lean_str(edge['words'])}, "
            f"note := {lean_str(edge['note'])} }}"
            for edge in item["overrides"]
        ]
        lines.extend([
            f"    overrides := [{', '.join(edges)}],",
            f"    quote := {lean_str(item['quote'])},",
            f"    defLinks := {lean_strings(item['defLinks'])} }}",
            "",
        ])
    lines.extend([
        f"def sectionLabels : List String := {lean_strings(SCOPE)}",
        f"def definitionIds : List String := {lean_strings(sorted(definition_ids))} ++ [{PROVIDER}.rule_CC_2_PERSON.id]",
        f"def rules : List Rule := [{', '.join(lean_id(item['id']) for item in DATA)}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])
    for index, (rid, target, kind) in enumerate(COMBINATIONS, 1):
        lines.append(f"theorem combo_{index} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide")
    for rid, kind in GOLDEN_KINDS.items():
        lines.append(f"theorem golden_{lean_id(rid)} : {lean_id(rid)}.kind = .{kind} := by decide")
    lines.extend([
        "",
        "theorem golden_case_review_commencement :",
        f"  List.contains rule_CC_696_72_a.conditions {lean_str(COMMENCEMENT)} = true := by decide",
        "",
        """private def qualified : CommissionAppointmentQualifications :=
  { provincialBarMemberInGoodStanding := true, yearsOfCriminalLawPractice := 10 }

private def roster : CommissionEstablishmentCase :=
  { chiefQualifications := some qualified, otherQualifications := [{}, {}] }

example : CommissionEstablishmentCond.eval roster .qualifiedRoster = true := by decide
example : CommissionEstablishmentCond.eval
    { roster with otherQualifications := [{}, {}, {}] } .qualifiedRoster = false := by decide
example : CommissionEstablishmentCond.eval
    { roster with chiefQualifications := some {}, otherQualifications := [qualified] }
    .qualifiedRoster = false := by decide
example : CommissionEstablishmentCase.outsideClassMinimumMet
    { roster with otherQualifications := [{}] } = true := by decide
example : CommissionEstablishmentCase.outsideClassMinimumMet
    { roster with otherQualifications := [qualified, {}] } = false := by decide
example : CommissionEstablishmentCond.eval {} .applicant = false := by decide
example : CommissionEstablishmentCond.eval
    { miscarriageReviewApplicationMadeToCommission := true } .applicant = true := by decide
example : CommissionEstablishmentCond.eval
    { partXXI1MiscarriageReviewApplicationAfterCommencement := true } .reviewMandate = false := by decide
example : CommissionEstablishmentCond.eval
    { section3SubstitutionInForce := true } .reviewMandate = false := by decide
example : CommissionEstablishmentCond.eval
    { section3SubstitutionInForce := true
      partXXI1MiscarriageReviewApplicationAfterCommencement := true } .reviewMandate = true := by decide
example : CommissionEstablishmentCond.eval
    { chiefAvailability := .absent
      otherCommissionerActingCandidateQualifications := some qualified } .authorizeActing = true := by decide
example : CommissionEstablishmentCond.eval
    { chiefAvailability := .absent } .authorizeActing = false := by decide
example : CommissionEstablishmentCond.eval
    { actingChiefAuthorized := true, actingPeriodDays := 90 } .actingApprovalRequired = false := by decide
example : CommissionEstablishmentCond.eval
    { actingChiefAuthorized := true, actingPeriodDays := 91 } .actingApprovalRequired = true := by decide
example : CommissionEstablishmentCond.eval
    { actingChiefAuthorized := true, actingPeriodDays := 91
      governorInCouncilApprovesExtendedActing := true } .actingApprovalRequired = false := by decide
example : CommissionEstablishmentCase.termMaximumYears { appointmentWithTermFixed := true } =
    some 7 := by decide
example : CommissionEstablishmentCase.calendarYearStaggerMet [1, 1, 2, 2] 1 = true := by decide
example : CommissionEstablishmentCase.calendarYearStaggerMet [1, 1, 2] 1 = false := by decide

private def expense : CommissionEstablishmentCase :=
  { travelOrLivingExpenseIncurredOnDuty := true, absentFromOrdinaryWorkplace := true
    paymentFollowsTreasuryBoardDirectives := true, expenseReasonable := true }

example : CommissionEstablishmentCond.eval expense .expensePayment = true := by decide
example : CommissionEstablishmentCond.eval { expense with expenseReasonable := false }
    .expensePayment = false := by decide
example : CommissionEstablishmentCond.eval { expense with servicePattern := .partTime }
    .expensePayment = false := by decide
example : CommissionEstablishmentCond.eval
    { expense with servicePattern := .partTime, absentFromOrdinaryResidence := true }
    .expensePayment = true := by decide
""",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def text_of(element):
    return " ".join("".join(element.itertext()).split())


def load_body(path):
    root = ElementTree.parse(path).getroot()
    body = {
        section.findtext("Label"): section
        for section in root.findall("Body/Section")
        if section.findtext("Label") in SCOPE
    }
    if set(body) != set(SCOPE):
        raise ValueError(f"Incomplete active scope in {path}")
    for label, section in body.items():
        if section.get("{http://justice.gc.ca/lims}inforce-start-date") != "2025-03-06":
            raise ValueError(f"Unexpected in-force start for Body {label} in {path}")
    future = [
        section
        for section in root.findall(".//Schedule[@id='NifProvs']//Section")
        if section.findtext("Label") == "696.72"
    ]
    if len(future) != 1 or not body["696.72"].findall("Paragraph") or future[0].findall("Paragraph"):
        raise ValueError(f"Expected distinct active and future s. 696.72 in {path}")
    return body


def main():
    if LIFTED.keys() != {item["id"] for item in DATA if item["conditions"]}:
        raise ValueError("Typed gate inventory does not match accepted conditional records")
    for item in DATA:
        if gate := LIFTED.get(item["id"]):
            item["commissionEstablishmentCond"] = gate
    sources = [load_body(SOURCE / path) for path in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    provisions = {item["provision"] for item in DATA}
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Rules must cover all sections in scope")
    if len({lean_id(item["id"]) for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule or Lean identifier")
    local_definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    provider_records = json.loads(
        (ROOT / "results/cc-appeals-supreme-court-rules.json").read_text(encoding="utf-8")
    )
    if not any(item["id"] == PERSON and item["kind"] == "definition" for item in provider_records):
        raise ValueError("Missing externally linked Criminal Code person definition")
    for item in DATA:
        section = item["section"]
        designations = re.findall(r"\((\w+)\)", item["provision"][len(section):])
        matching = []
        for source in sources:
            node = source[section]
            for designation in designations:
                node = find_labelled(node, designation)
                if node is None:
                    raise ValueError(f"Missing bilingual designation {item['provision']}")
            matching.append(node)
        english = text_of(matching[0])
        if item["quote"] not in english:
            raise ValueError(f"Quote missing from its active English provision: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in english:
                raise ValueError(f"Override words missing from its active English provision: {item['id']}")
            override["targetEncoded"] = override["kind"] != "deeming" and override["target"] in provisions
        if set(item["defLinks"]) - (local_definitions | {PERSON}):
            raise ValueError(f"Unresolved definition link: {item['id']}")
    render(local_definitions)
    EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [edge for item in DATA for edge in item["overrides"]]
    resolved = sum(edge["targetEncoded"] for edge in edges)
    kinds = dict(sorted(Counter(item["kind"] for item in DATA).items()))
    print(f"C-46 {BLOCK}: {len(DATA)} rules {kinds}; {len(edges)} edges, {resolved} internal; "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combination theorems, {len(GOLDEN_KINDS) + 1} golden theorems")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
