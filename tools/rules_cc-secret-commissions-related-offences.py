#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6 (condition lift only)
# Reader: OpenAI Codex GPT-6 (same-family second reading of the lift)
"""Criminal Code Part X, ss. 424, 424.1, 425, 425.1 and 426.
Claim #1811, approved split #1800, retained #1671 / #976, stmt-464bad8c.
Drafting family: OpenAI Codex. Reading family: Google Gemini.
"""
from pathlib import Path
import hashlib
import json
import re
import xml.etree.ElementTree as ET

ROOT=Path(__file__).resolve().parent.parent
EN_XML=ROOT/"src-data/laws-lois-xml/eng/acts/C-46.xml"
FR_XML=ROOT/"src-data/laws-lois-xml/fra/lois/C-46.xml"
SECTION_LABELS=["424","424.1","425","425.1","426"]
sections={}
for sec in ET.parse(EN_XML).iter("Section"):
    label=sec.findtext("Label")
    if label in SECTION_LABELS and label not in sections:
        sections[label]=sec

def unit(provision):
    node=sections[provision.split("(")[0]]
    for label in re.findall(r"\(([^)]+)\)",provision):
        node=next(c for c in node if c.findtext("Label")==f"({label})")
    return node

def paragraph_quote(provision):
    node=unit(provision)
    return " ".join("".join(node.find("Text").itertext()).split()) + "".join("".join(child.itertext()) for child in node if child.tag in ("Definition", "List", "Subparagraph"))

PERSON="CC-2-PERSON"
ORG="CC-2-ORGANIZATION"
AGENT="CC-426-4-AGENT"
PRINCIPAL="CC-426-4-PRINCIPAL"
RULES=[]
def add(provision,kind,actor,statement,conditions=(),links=(),amounts=(),suffix="",q=None):
    node=unit(provision)
    quote=q or " ".join("".join(node.find("Text").itertext()).split())
    ident="CC-"+re.sub(r"\(([^)]+)\)",r"-\1",provision).upper()+suffix
    RULES.append(dict(id=ident,provision=provision,section=provision.split("(")[0],kind=kind,
        actor=actor,statement=statement,conditions=list(conditions),defLinks=list(links),
        amounts=list(amounts),overrides=[],quote=quote,formula=None))

offences="235, 236, 266, 267, 268, 269, 269.1, 271, 272, 273, 279 or 279.1"
add("424","prohibition","every person",
    f"A person commits an offence by threatening to commit an offence under section {offences} against an internationally protected person.",
    ["The person threatens to commit a listed offence against an internationally protected person."],[PERSON],suffix="-PROTECTED")
add("424","prohibition","every person",
    "A person commits an offence by threatening to commit an offence under section 431.",
    ["The person threatens to commit an offence under section 431."],[PERSON],suffix="-431")
for letter,text,amounts in [
    ("a","An offence under section 424 is indictable and punishable by imprisonment for up to five years.",[["maximum imprisonment on indictment, years",5,1]]),
    ("b","An offence under section 424 is also punishable on summary conviction.",[])]:
    add(f"424({letter})","penalty","the Act",text,["An offence under section 424 is committed."],amounts=amounts)
compel="The person intends to compel a person, group of persons, state or international or intergovernmental organization to do or refrain from doing an act."
add("424.1","prohibition","every person",
    f"A person commits an offence by threatening to commit an offence under section {offences} against a member of United Nations personnel or associated personnel, with intent to compel a person, group, state or international or intergovernmental organization to do or refrain from an act. The French text describes an intention to incite (inciter).",
    [compel,"The person threatens to commit a listed offence against a member of United Nations personnel or associated personnel."],[PERSON,ORG],suffix="-UN")
add("424.1","prohibition","every person",
    "A person commits an offence by threatening to commit an offence under section 431.1 with intent to compel a person, group, state or international or intergovernmental organization to do or refrain from an act. The French text describes an intention to incite (inciter).",
    [compel,"The person threatens to commit an offence under section 431.1."],[PERSON,ORG],suffix="-431.1")
for letter,text,amounts in [
    ("a","An offence under section 424.1 is indictable and punishable by imprisonment for up to ten years.",[["maximum imprisonment on indictment, years",10,1]]),
    ("b","An offence under section 424.1 is also punishable on summary conviction.",[])]:
    add(f"424.1({letter})","penalty","the Act",text,["An offence under section 424.1 is committed."],amounts=amounts)

employer="The actor is an employer or an employer's agent and acts wrongfully and without lawful authority."
add("425(a)","prohibition","an employer or an employer's agent",
    "An employer or agent commits an offence by wrongfully and without lawful authority refusing to employ or dismissing a person solely because of membership in a lawful trade union or lawful association or combination of workers or employees formed to advance their interests lawfully and organized to protect them in regulating wages and working conditions.",
    [employer,"The sole reason for refusal or dismissal is membership in the qualifying lawful union, association or combination."],[PERSON])
add("425(b)","prohibition","an employer or an employer's agent",
    "An employer or agent commits an offence by wrongfully and without lawful authority seeking, by intimidation, threat or actual loss of position or employment, or threat or imposition of a pecuniary penalty, to compel workers or employees to abstain from membership in a union, association or combination they have a lawful right to join.",
    [employer,"The actor seeks to compel non-membership by a listed means.","The workers or employees have a lawful right to belong."],[PERSON])
add("425(c)","prohibition","an employer or an employer's agent",
    "An employer or agent commits an offence by wrongfully and without lawful authority conspiring, combining, agreeing or arranging with another employer or its agent to do something in 425(a) or (b).",
    [employer,"The arrangement with another employer or agent is to do an act described in 425(a) or (b)."],[PERSON])
add("425","penalty","the Act","An offence under section 425 is punishable on summary conviction.",
    ["An offence under section 425 is committed."],suffix="-PENALTY",q="is guilty of an offence punishable on summary conviction.")

actor="The actor is the employer, acts on its behalf, or is in a position of authority over the employee."
adverse="The actor disciplines, demotes, terminates or otherwise adversely affects the employee's employment, or threatens to do so."
info="The information concerns an offence the employee believes has been or is being committed contrary to a federal or provincial Act or regulation by the employer, its officer or employee, or, for a corporate employer, one or more directors."
add("425.1(1)(a)","prohibition","an employer or person acting on its behalf or in authority over the employee",
    "The actor must not adversely affect an employee's employment or threaten to do so with intent to compel the employee to withhold information about a believed past or ongoing offence by the employer, its officer or employee or a corporate director from a person whose duties include enforcing federal or provincial law.",
    [actor,adverse,"The actor intends to compel the employee to abstain from providing the information to a person whose duties include enforcing federal or provincial law.",info],[PERSON])
add("425.1(1)(b)","prohibition","an employer or person acting on its behalf or in authority over the employee",
    "The actor must not adversely affect an employee's employment or threaten to do so with intent to retaliate because the employee provided the information described in 425.1(1)(a) to a person whose duties include enforcing federal or provincial law.",
    [actor,adverse,"The actor intends to retaliate because the employee provided the information to a person whose duties include enforcing federal or provincial law.",info],[PERSON])
for letter,text,amounts in [
    ("a","An offence under 425.1(1) is indictable and punishable by imprisonment for up to five years.",[["maximum imprisonment on indictment, years",5,1]]),
    ("b","An offence under 425.1(1) is also punishable on summary conviction.",[])]:
    add(f"425.1(2)({letter})","penalty","the Act",text,["An offence under 425.1(1) is committed."],amounts=amounts)
consideration="The reward, advantage or benefit is consideration for doing or not doing, or having done or not done, an act relating to the principal's affairs or business, or for showing or not showing favour or disfavour to a person in relation to those affairs or business."
add("426(1)(a)","prohibition","the giver",
    "A person commits an offence by directly or indirectly corruptly giving, offering or agreeing to give or offer a reward, advantage or benefit of any kind to an agent or anyone for the agent's benefit as consideration for an act, omission, favour or disfavour relating to the principal's affairs or business.",
    ["The giver acts corruptly, directly or indirectly, and gives, offers or agrees to give or offer the benefit to an agent or someone for the agent's benefit.",consideration],[PERSON,AGENT,PRINCIPAL],suffix="-GIVER")
add("426(1)(a)","prohibition","the agent",
    "An agent commits an offence by directly or indirectly corruptly demanding, accepting, offering or agreeing to accept from any person a reward, advantage or benefit of any kind for themselves or another as consideration for an act, omission, favour or disfavour relating to the principal's affairs or business.",
    ["The actor is an agent and acts corruptly, directly or indirectly.","The agent demands, accepts, offers or agrees to accept the benefit from any person for themselves or another.",consideration],[PERSON,AGENT,PRINCIPAL],suffix="-AGENT")
writing=["The writing is a receipt, account or other writing in which the principal has an interest.","It contains a statement false, erroneous or defective in a material particular.","It is intended to mislead the principal."]
add("426(1)(b)","prohibition","the giver",
    "A person commits an offence by giving an agent of a principal a receipt, account or other writing with intent to deceive the principal, where the principal has an interest in it, it contains a materially false, erroneous or defective statement and it is intended to mislead the principal.",
    ["The person gives the writing to an agent of the principal with intent to deceive the principal."]+writing,[PERSON,AGENT,PRINCIPAL],suffix="-GIVER",q=paragraph_quote("426(1)(b)"))
add("426(1)(b)","prohibition","the agent",
    "An agent commits an offence by using a receipt, account or other writing with intent to deceive their principal, where the principal has an interest in it, it contains a materially false, erroneous or defective statement and it is intended to mislead the principal.",
    ["The actor is an agent who uses the writing with intent to deceive the principal."]+writing,[PERSON,AGENT,PRINCIPAL],suffix="-AGENT",q=paragraph_quote("426(1)(b)"))
add("426(2)","prohibition","every person",
    "A person commits an offence by being knowingly privy to the commission of an offence under 426(1). The French text describes knowingly contributing to its commission.",
    ["An offence under 426(1) is committed.","The person is knowingly privy to its commission."],[PERSON])
for letter,text,amounts in [
    ("a","An offence under section 426 is indictable and punishable by imprisonment for up to five years.",[["maximum imprisonment on indictment, years",5,1]]),
    ("b","An offence under section 426 is also punishable on summary conviction.",[])]:
    add(f"426(3)({letter})","penalty","the Act",text,["An offence under section 426 is committed."],amounts=amounts)
add("426(4)","definition","the Act","In section 426, agent includes an employee.",
    ["The inclusive definition applies only in section 426."],suffix="-AGENT")
add("426(4)","definition","the Act","In section 426, principal includes an employer.",
    ["The inclusive definition applies only in section 426."],suffix="-PRINCIPAL")

# Each group is a required element. A space separates alternatives within it.
# Facts concern the same incident, person, information or writing as applicable.
listed = " ".join("threat" + n.replace(".", "p") for n in offences.replace(" or ", ", ").split(", "))
employment = ["employer employerAgent", "wrongfully", "withoutLawfulAuthority"]
disclosure = [
    "employer actingForEmployer authorityOverEmployee",
    "discipline demote terminate otherAdverseEmployment threatenAdverseEmployment",
    "employeeBelievesPastOffence employeeBelievesOngoingOffence",
    "federalAct federalRegulation provincialAct provincialRegulation",
    "byEmployer byOfficer byEmployee byCorporateEmployerDirector",
    "recipientEnforcesFederalLaw recipientEnforcesProvincialLaw",
]
exchange = [
    "corruptly", "direct indirect", "reward advantage benefit", "principalBusinessOrAffairs", "asConsiderationForConduct",
    "futureAct pastAct futureOmission pastOmission showFavour withholdFavour showDisfavour withholdDisfavour",
]
document = [
    "intentDeceivePrincipal", "receipt account otherWriting", "principalInterested",
    "falseStatement erroneousStatement defectiveStatement", "materialParticular", "intendedMisleadPrincipal",
]
GATES = {
    "protectedThreat": [listed, "internationallyProtectedPerson"],
    "threat431": ["threat431"],
    "offence424": ["committed424"],
    "unThreat": [listed, "unPersonnel associatedPersonnel", "intendCompelListedPartyToAct intendCompelListedPartyToRefrain"],
    "threat4311": ["threat431p1", "intendCompelListedPartyToAct intendCompelListedPartyToRefrain"],
    "offence4241": ["committed424p1"],
    "unionMembership": employment + [
        "refuseEmployment dismiss", "solelyForMembership", "lawfulUnion qualifyingLawfulAssociation qualifyingLawfulCombination"],
    "unionCoercion": employment + [
        "seekCompelWorkerNonmembership", "lawfulRightToBelong",
        "intimidation threatenedPositionOrJobLoss actualPositionOrJobLoss threatenedPecuniaryPenalty imposedPecuniaryPenalty"],
    "unionAgreement": employment + [
        "conspire combine agree arrange", "withOtherEmployer withOtherEmployerAgent", "object425a object425b"],
    "offence425": ["committed425"],
    "withholding": disclosure + ["intendCompelNondisclosure"],
    "retaliation": disclosure + ["employeeProvidedInformation", "intendRetaliateForReport"],
    "offence4251": ["committed425p1sub1"],
    "giveBenefit": exchange + ["give offer agreeGive agreeOffer", "toAgent forAgentBenefit"],
    "receiveBenefit": exchange + ["actorAgent", "demand accept offerToAccept agreeAccept", "forSelf forAnother"],
    "giveWriting": document + ["giveToPrincipalAgent"],
    "useWriting": document + ["actorAgent", "useWriting"],
    "privy": ["committed426sub1", "knowinglyPrivy"],
    "offence426": ["committed426"],
    "section426": ["within426"],
}
BINDINGS = {
    "424-PROTECTED": "protectedThreat", "424-431": "threat431",
    "424-A": "offence424", "424-B": "offence424",
    "424.1-UN": "unThreat", "424.1-431.1": "threat4311",
    "424.1-A": "offence4241", "424.1-B": "offence4241",
    "425-A": "unionMembership", "425-B": "unionCoercion",
    "425-C": "unionAgreement", "425-PENALTY": "offence425",
    "425.1-1-A": "withholding", "425.1-1-B": "retaliation",
    "425.1-2-A": "offence4251", "425.1-2-B": "offence4251",
    "426-1-A-GIVER": "giveBenefit", "426-1-A-AGENT": "receiveBenefit",
    "426-1-B-GIVER": "giveWriting", "426-1-B-AGENT": "useWriting",
    "426-2": "privy", "426-3-A": "offence426", "426-3-B": "offence426",
    "426-4-AGENT": "section426", "426-4-PRINCIPAL": "section426",
}
if {"CC-" + k for k in BINDINGS} != {r["id"] for r in RULES if r["conditions"]}:
    raise ValueError("Update commission gates for changed rule ids")
for rule in RULES:
    rule["commissionCond"] = BINDINGS[rule["id"][3:]]


def typed_logic():
    lines = [
        "/-- Established facts about a single incident. Offence findings are independent",
        "    inputs for penalties. Compulsion and knowing privity follow the English reading. -/",
        "inductive CommissionFact where",
    ]
    facts = dict.fromkeys(f for groups in GATES.values() for g in groups for f in g.split())
    lines.extend("  | " + f for f in facts)
    lines += ["  deriving BEq, DecidableEq, Repr", "",
              "def matchesCommission (facts : List CommissionFact) : CommissionCond → Bool"]
    for name, groups in GATES.items():
        lines.append(f"  | .{name} =>")
        lines.append("      " + " &&\n      ".join(
            "(" + " || ".join("facts.contains ." + f for f in g.split()) + ")" for g in groups))
    lines += ["", "def evalCommission (r : Rule) (facts : List CommissionFact) : Bool :=",
              "  r.commissionCond.any (matchesCommission facts)", "",
              "theorem all_conditions_lifted : rules.all (fun r => r.commissionCond.isSome) = true := by decide", ""]
    for r in RULES:
        name = lean_name(r["id"])
        groups = GATES[r["commissionCond"]]
        witness = ["." + group.split()[0] for group in groups]
        lines += [f"theorem {name}_applies :",
                  f"    evalCommission {name} [{', '.join(witness)}] = true := by decide",
                  f"theorem {name}_missing_element :",
                  f"    evalCommission {name} [{', '.join(witness[:-1])}] = false := by decide", ""]
    lines.extend("""
theorem associated_personnel_require_compulsion :
    evalCommission rule_CC_424p1_UN [.threat279p1, .associatedPersonnel] = false ∧
    evalCommission rule_CC_424p1_UN [.threat279p1, .associatedPersonnel,
      .intendCompelListedPartyToRefrain] = true := by decide

theorem union_membership_requires_no_authority :
    evalCommission rule_CC_425_A [.employerAgent, .wrongfully, .dismiss,
      .solelyForMembership, .qualifyingLawfulCombination] = false := by decide

theorem indirect_offer_requires_exchange :
    evalCommission rule_CC_426_1_A_GIVER [.corruptly, .indirect, .advantage,
      .principalBusinessOrAffairs, .withholdDisfavour, .offer, .forAgentBenefit] = false ∧
    evalCommission rule_CC_426_1_A_GIVER [.corruptly, .indirect, .advantage,
      .principalBusinessOrAffairs, .withholdDisfavour, .offer, .forAgentBenefit,
      .asConsiderationForConduct] = true := by decide
""".splitlines())
    return lines


EXPECTED_EN_SHA256="acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"
EXPECTED_FR_SHA256="b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"
def verify_source_pins():
    for path,expected in [(EN_XML,EXPECTED_EN_SHA256),(FR_XML,EXPECTED_FR_SHA256)]:
        assert hashlib.sha256(path.read_bytes().replace(b"\r\n",b"\n")).hexdigest()==expected,path
    bodies={s:" ".join(" ".join("".join(c.itertext()).split()) for c in node
        if c.tag not in ("HistoricalNote","MarginalNote","Label")) for s,node in sections.items()}
    for r in RULES:
        assert r["quote"] in bodies[r["section"]],(r["id"],r["quote"])

DEFINITION_PROVIDER_REFS=[
    "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
    "CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION.id",
    "rule_CC_426_4_AGENT.id",
    "rule_CC_426_4_PRINCIPAL.id",
]

def lean_name(rule_id: str) -> str:
    return "rule_" + rule_id.replace("-", "_").replace(".", "p")


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def lean_str_list(items: list[str]) -> str:
    if not items:
        return "[]"
    return "[" + ", ".join(lean_str(x) for x in items) + "]"


def lean_amounts(items: list[list]) -> str:
    if not items:
        return "[]"
    parts = []
    for name, num, den in items:
        if den == 1:
            parts.append(f"({lean_str(name)}, Amount.ofInt {num})")
        else:
            parts.append(f"({lean_str(name)}, ⟨{num}, {den}⟩)")
    return "[" + ", ".join(parts) + "]"


def lean_overrides(items: list[dict]) -> str:
    if not items:
        return "[]"
    parts = []
    for ov in items:
        parts.append(
            "{ "
            f"kind := .{ov['kind']}, "
            f"target := {lean_str(ov['target'])}, "
            f"targetEncoded := {'true' if ov['targetEncoded'] else 'false'}, "
            f"words := {lean_str(ov['words'])}, "
            f"note := {lean_str(ov['note'])} "
            "}"
        )
    return "[" + ", ".join(parts) + "]"


def build_lean() -> str:
    lines = [
        "-- Generated by tools/rules_cc-secret-commissions-related-offences.py. Do not edit by hand.",
        "-- Criminal Code Part X, ss. 424-426 (pinned XML 2026-07-18 / current-date 2026-07-21;",
        "-- EN LF sha256:acfbc183b0281f0e; FR LF sha256:b55a7f16c667b5fb).",
        "-- Claim #1811 (Ref #1671, Ref #976), statement hash stmt-464bad8c.",
        "import CaLaw.Rules",
        "import CaLaw.Rules.CcAppealsSupremeCourt",
        "",
        "set_option maxRecDepth 16384",
        "",
        "namespace CaLaw.Rules.CcSecretCommissionsRelatedOffences",
        "open CaLaw.Rules",
        "",
    ]

    rule_names = []
    for r in RULES:
        name = lean_name(r["id"])
        rule_names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['section'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        lines.append(f"    conditions := {lean_str_list(r['conditions'])},")
        lines.append(f"    amounts := {lean_amounts(r['amounts'])},")
        lines.append(f"    overrides := {lean_overrides(r['overrides'])},")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append(f"    commissionCond := some .{r['commissionCond']},")
        lines.append(f"    defLinks := {lean_str_list(r['defLinks'])} }}")
        lines.append("")

    lines.append(f"def sectionLabels : List String := {lean_str_list(SECTION_LABELS)}")
    lines.append(f"def definitionIds : List String := [{', '.join(DEFINITION_PROVIDER_REFS)}]")
    lines.append(f"def rules : List Rule := [{', '.join(rule_names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels rules = true := by decide")
    lines.append("theorem provisions_match_sections : provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true := by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules = true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide")
    lines.append("")



    lines.append("theorem local_commission_definitions_linked :")
    lines.append('  rule_CC_426_1_A_GIVER.defLinks.contains rule_CC_426_4_AGENT.id = true ∧')
    lines.append('  rule_CC_426_1_B_AGENT.defLinks.contains rule_CC_426_4_PRINCIPAL.id = true := by decide')
    lines.extend(typed_logic())
    lines.append("end CaLaw.Rules.CcSecretCommissionsRelatedOffences")
    lines.append("")
    return "\n".join(lines)

def main():
    verify_source_pins()
    (ROOT/"CaLaw/Rules/CcSecretCommissionsRelatedOffences.lean").write_text(build_lean(),encoding="utf-8",newline="\n")
    keys=["id","provision","section","kind","actor","statement","conditions","overrides","quote","defLinks","amounts","formula","commissionCond"]
    (ROOT/"results/cc-secret-commissions-related-offences-rules.json").write_text(
        json.dumps([{k:r[k] for k in keys} for r in RULES],indent=2,ensure_ascii=False)+"\n",encoding="utf-8",newline="\n")
    print(f"cc-secret-commissions-related-offences: {len(RULES)} rules; source pins and quotes verified")

if __name__ == "__main__":
    main()
