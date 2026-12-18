#!/usr/bin/env python3
"""Generate the Part XXVII personal injury peace-bond rules for claim #1654."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-peace-bond-personal-injury"
MODULE = "CcSummaryPeaceBondPersonalInjury"
SCOPE = ("810.1", "810.2")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"

INFO = "CC-785-INFORMATION"
INFORMANT = "CC-785-INFORMANT"
PROCEEDINGS = "CC-785-PROCEEDINGS"
PERSON = "CC-2-PERSON"
JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
AG = "CC-2-AG"
PEACE_OFFICER = "CC-2-PO"
PROVIDERS = ("CcSummaryConvictionCommencement", "CcAppealsSupremeCourt", "FoundationsGeneral", "CcAssaults")
EXTERNAL = {
    "cc-summary-conviction-commencement-rules.json": {
        link: f"CcSummaryConvictionCommencement.rule_{link.replace('-', '_')}.id"
        for link in (INFO, INFORMANT, PROCEEDINGS)
    },
    "cc-appeals-supreme-court-rules.json": {
        link: f"CcAppealsSupremeCourt.rule_{link.replace('-', '_')}.id"
        for link in (PERSON, JUDGE)
    },
    "cc-foundations-general-rules.json": {AG: "FoundationsGeneral.rule_CC_2_AG.id"},
    "cc-assaults-rules.json": {PEACE_OFFICER: "CcAssaults.rule_CC_2_PO.id"},
}

BENCH = "the provincial court judge"
FEAR = "The judge hearing the parties is satisfied by the evidence that the informant has reasonable grounds for the fear."
CONSENT = "The Attorney General consents to laying the information."
PRIOR_810_1 = "The judge is also satisfied that the defendant was convicted previously of a sexual offence in respect of a person under 18."
PRIOR_810_2 = "The judge is also satisfied that the defendant was convicted previously of an offence referred to in subsection 810.2(1)."
NON_ENTRY = "The defendant fails or refuses to enter into the recognizance."
ADULT_COMMITTAL = "The adult Code disposition applies. YCJA subsection 14(2) supplies the separate youth sanctions."
CONDITION_STANDARD = "The proposed condition is reasonable and the judge considers it desirable to secure the defendant’s good conduct."
FIREARM_FINDING = "The judge decides a prohibition on possession is desirable for the safety of the defendant or another person."
REPORTING_FINDING = "The judge decides a reporting requirement is desirable."
YOUTH_FORUM = "For an order against a young person, YCJA subsection 14(2) supplies exclusive youth justice court jurisdiction and the adapted procedure."
WEAPONS = (
    "any firearm, cross-bow, prohibited weapon, restricted weapon, prohibited device, firearm part, "
    "ammunition, prohibited ammunition or explosive substance, or all of these things"
)
LISTED_OFFENCES = (
    "sections 151 or 152, subsection 153(1), section 155, subsection 160(2) or (3), sections 163.1, 170, 171, "
    "171.1, 172.1 or 172.2, subsection 173(2), sections 271, 272, 273 or 279.011, subsection 279.02(2) "
    "or 279.03(2), sections 280 or 281, or subsection 286.1(2), 286.2(2) or 286.3(2)"
)


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), definitions=(), overrides=()):
    designation = provision.replace("(", "-").replace(")", "")
    identifier = f"CC-{designation}-{limb}" if limb else f"CC-{designation}"
    return {
        "id": identifier,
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


def duration_override(section):
    return {
        "kind": "exception",
        "target": f"{section}(3)",
        "words": "However, if the provincial court judge is also satisfied",
        "note": "The additional prior conviction finding permits a two-year ceiling under this route.",
    }


def framing(section):
    return f"The judge is deciding which conditions to put in a recognizance under section {section}."


DATA = [
    rule("810.1(1)", "permission", "the person laying the information",
         "A person who reasonably fears that another person will commit a listed offence against one or more "
         "persons under 18 may lay an information before a provincial court judge. The potential victims may be unnamed.",
         "one or more persons who are under the age of 18 years, may lay an information before a provincial court judge",
         conditions=(f"The person fears on reasonable grounds that another will commit an offence under {LISTED_OFFENCES}.",
                     "The feared offence is in respect of at least one person under 18."),
         definitions=(PERSON, INFO, JUDGE)),
    rule("810.2(1)", "permission", "the person laying the information",
         "A person who reasonably fears that another person will commit a serious personal injury offence "
         "as defined in section 752 may lay an information before a provincial court judge with the Attorney "
         "General’s consent. The potential victims may be unnamed.",
         "may, with the consent of the Attorney General, lay an information before a provincial court judge",
         conditions=("The person fears on reasonable grounds that another will commit an offence that satisfies section 752.",
                     CONSENT),
         definitions=(PERSON, INFO, JUDGE, AG)),
]

for section, extension, prior, prior_quote, refusal, variation, incorporation in (
    ("810.1", "3.01", PRIOR_810_1, "a sexual offence in respect of a person who is under the age of 18 years",
     "3.1", "4", "5"),
    ("810.2", "3.1", PRIOR_810_2, "an offence referred to in subsection (1)", "4", "7", "8"),
):
    applicants = "the informant or defendant" if section == "810.1" else "the informant, Attorney General or defendant"
    application_quote = ("on application of the informant or the defendant" if section == "810.1"
                         else "on application of the informant, of the Attorney General or of the defendant")
    applicant_defs = (INFORMANT, JUDGE) if section == "810.1" else (INFORMANT, AG, JUDGE)
    DATA.extend((
        rule(f"{section}(2)", "power", "the provincial court judge receiving the information",
             "The judge who receives the information may cause the parties to appear before a provincial court judge.",
             "may cause the parties to appear before a provincial court judge",
             conditions=(f"The judge receives an information under subsection {section}(1).",), definitions=(INFO, JUDGE)),
        rule(f"{section}(3)", "power", BENCH,
             "The judge before whom the parties appear may order the defendant to enter a peace and good "
             "behaviour recognizance for up to twelve months. " + YOUTH_FORUM,
             "to keep the peace and be of good behaviour for a period that does not exceed 12 months",
             conditions=(FEAR,), definitions=(JUDGE, INFORMANT)),
        rule(f"{section}({extension})", "power", BENCH,
             "With the additional prior-conviction finding, the judge may order the merits recognizance "
             "for up to two years. " + YOUTH_FORUM,
             prior_quote, conditions=(FEAR, prior), definitions=(JUDGE, INFORMANT),
             overrides=(duration_override(section),)),
        rule(f"{section}({refusal})", "power", BENCH,
             "If the defendant fails or refuses to enter the recognizance, the judge may commit an adult "
             "defendant to prison for up to twelve months. For a young person, the separate disposition under "
             "YCJA subsections 14(2) and 42(2) is an external dependency.",
             "may commit the defendant to prison for a term not exceeding twelve months if the defendant fails or refuses",
             conditions=(NON_ENTRY, ADULT_COMMITTAL), definitions=(JUDGE,)),
        rule(f"{section}({variation})", "power", "a provincial court judge",
             f"A provincial court judge may vary the conditions fixed in the recognizance on application by {applicants}.",
             application_quote, conditions=(f"{applicants.capitalize()} applies to vary the conditions.",),
             definitions=applicant_defs),
        rule(f"{section}({incorporation})", "applicationGate", "the authority applying the recognizance procedure",
             f"Subsections 810(4) and (5) apply to recognizances made under section {section} with necessary "
             "modifications. The incorporated subsection 810(5) applies Part XXVII to eligible proceedings. "
             "Through section 795, consistent Part XVI provisions apply with necessary adaptations, including "
             "compelling appearance. Before the merits decision, the adult judicial interim release-from-custody "
             "route applies after lawful arrest and detention in the proceeding. A court adjourning the hearing "
             "of a defendant appearing under a summons cannot impose interim release conditions on that basis. "
             "Review of an undertaking under subsection 499(3) remains an external dependency. See R. v. Penunsi, "
             "2019 SCC 39, paragraphs 48, 65–67 and 74–77.",
             "Subsections 810(4) and (5) apply, with such modifications as the circumstances require, to recognizances made under this section",
             conditions=(f"The proceeding is under section {section}.",), definitions=(PROCEEDINGS,)),
        rule(f"{section}({incorporation})", "permission", "the authority issuing the committal warrant",
             "The incorporated subsection 810(4) permits Form 23 for a warrant of committal to prison upon "
             "failure or refusal to enter, with necessary modifications.",
             "Subsections 810(4) and (5) apply, with such modifications as the circumstances require",
             limb="FORM-23",
             conditions=(f"An order to enter a recognizance has been made under section {section}.",
                         NON_ENTRY, ADULT_COMMITTAL)),
    ))

DATA.extend((
    rule("810.1(3.02)", "power", BENCH, "The judge may add reasonable conditions considered desirable to secure the defendant’s good conduct, including those listed here.",
         "may add any reasonable conditions to the recognizance", conditions=(framing("810.1"), CONDITION_STANDARD), definitions=(JUDGE,)),
    rule("810.2(4.1)", "power", BENCH, "The judge may add reasonable conditions considered desirable to secure the defendant’s good conduct, including those listed here.",
         "may add any reasonable conditions to the recognizance", conditions=(framing("810.2"), CONDITION_STANDARD), definitions=(JUDGE,)),
))


def condition(provision, statement, quote, *extra, definitions=(JUDGE,)):
    section = provision.partition("(")[0]
    return rule(provision, "power", BENCH, statement, quote,
                conditions=(framing(section), CONDITION_STANDARD, *extra), definitions=definitions)


DATA.extend((
    condition("810.1(3.02)(a)", "Prohibit contact, including communication by any means, with a person under 18 unless supervised by a person the judge considers appropriate.",
              "under the supervision of a person whom the judge considers appropriate", definitions=(JUDGE, PERSON)),
    condition("810.1(3.02)(a.1)", "Prohibit use of the Internet or another digital network except in accordance with conditions set by the judge.",
              "using the Internet or other digital network, unless the defendant does so in accordance with conditions set by the judge"),
    condition("810.1(3.02)(b)", "Prohibit attending a public park or public swimming area where persons under 18 are present or can reasonably be expected, or a daycare centre, schoolground or playground.",
              "are present or can reasonably be expected to be present, or a daycare centre, schoolground or playground",
              definitions=(JUDGE, PERSON)),
    condition("810.1(3.02)(b.1)", "Prohibit direct or indirect communication with a person identified in the recognizance or attendance at a specified place, except in accordance with the conditions in the recognizance the judge considers necessary.",
              "except in accordance with the conditions specified in the recognizance that the judge considers necessary",
              definitions=(JUDGE, PERSON)),
))

for provision, paragraphs in (("810.1(3.02)", "cdefghi"), ("810.2(4.1)", "abcdefg")):
    treatment, monitor, geographic, residence, drugs, demand, periodic = paragraphs
    DATA.extend((
        condition(f"{provision}({treatment})", "Require participation in a treatment program.",
                  "participate in a treatment program"),
        condition(f"{provision}({monitor})", "Require the defendant to wear an electronic monitoring device if the Attorney General requests the condition.",
                  "wear an electronic monitoring device, if the Attorney General makes the request",
                  "The Attorney General requests electronic monitoring.", definitions=(JUDGE, AG)),
        condition(f"{provision}({geographic})", "Require remaining within a specified geographic area unless written permission to leave is obtained from the provincial court judge.",
                  "remain within a specified geographic area unless written permission to leave that area is obtained from the provincial court judge"),
        condition(f"{provision}({residence})", "Require returning to and remaining at the defendant’s residence at specified times.",
                  "return to and remain at his or her place of residence at specified times"),
        condition(f"{provision}({drugs})", "Require abstention from drugs except as medically prescribed, from alcohol or from other intoxicating substances.",
                  "abstain from the consumption of drugs except in accordance with a medical prescription"),
        condition(f"{provision}({demand})",
                  "The condition may require a prescribed bodily substance sample for analysis at the place, "
                  "time and day specified by a peace officer, probation officer or person designated to make a "
                  "demand under paragraph 810.3(2)(a). The obligation to provide a sample arises on that person's "
                  "demand if they have reasonable grounds to believe the defendant breached a recognizance "
                  "condition requiring abstinence from drugs, alcohol or other intoxicating substances.",
                  "on the demand of a peace officer, a probation officer or someone designated under paragraph 810.3(2)(a)",
                  definitions=(JUDGE, PERSON, PEACE_OFFICER)),
        condition(f"{provision}({periodic})",
                  "The condition may require prescribed bodily substance samples for analysis at regular intervals "
                  "if the recognizance requires abstinence from drugs, alcohol or other intoxicating substances. "
                  "The obligation to provide samples at those intervals depends on a probation officer or person "
                  "designated to specify them under paragraph 810.3(2)(b) doing so in a Form 51 notice served "
                  "on the defendant.",
                  "in a notice in Form 51 served on the defendant", definitions=(JUDGE, PERSON)),
    ))

for section, firearm, surrender, reporting in (("810.1", "3.03", "3.04", "3.05"), ("810.2", "5", "5.1", "6")):
    firearm_provision = f"{section}({firearm})"
    surrender_provision = f"{section}({surrender})"
    report_provision = f"{section}({reporting})"
    DATA.extend((
        rule(firearm_provision, "duty", BENCH,
             f"The judge must consider whether safety of the defendant or another person makes it desirable to prohibit possession of {WEAPONS}.",
             "shall consider whether it is desirable, in the interests of the defendant’s safety or that of any other person",
             conditions=(framing(section),), definitions=(JUDGE, PERSON)),
        rule(firearm_provision, "duty", BENCH, "On a positive safety determination, the judge must add the possession prohibition and specify its period.",
             "shall add that condition to the recognizance and specify the period during which the condition applies",
             limb="ADD", conditions=(framing(section), FIREARM_FINDING), definitions=(JUDGE,)),
        rule(surrender_provision, "duty", BENCH,
             f"The recognizance must specify how the things described in subsection {firearm_provision} that "
             "are in the defendant’s possession are to be surrendered, disposed of, detained, stored or dealt with.",
             "that are in the defendant’s possession should be surrendered, disposed of, detained, stored or dealt with",
             conditions=(f"The judge adds the possession condition described in subsection {firearm_provision}.",),
             definitions=(JUDGE,)),
        rule(surrender_provision, "duty", BENCH,
             "The recognizance must specify how any authorizations, licences and registration certificates held by the defendant are to be surrendered.",
             "how the authorizations, licences and registration certificates that are held by the defendant should be surrendered",
             limb="DOCUMENTS", conditions=(f"The judge adds the possession condition described in subsection {firearm_provision}.",),
             definitions=(JUDGE,)),
        rule(report_provision, "duty", BENCH,
             "The judge must consider whether reporting to a provincial correctional authority or an appropriate police authority is desirable.",
             "shall consider whether it is desirable to require the defendant to report to the correctional authority of a province",
             conditions=(framing(section),), definitions=(JUDGE,)),
        rule(report_provision, "duty", BENCH,
             "On a positive reporting determination, the judge must add the reporting condition to the recognizance.",
             "If the judge decides that it is desirable to do so, the judge shall add that condition to the recognizance",
             limb="ADD", conditions=(framing(section), REPORTING_FINDING), definitions=(JUDGE,)),
    ))

DATA.append(
    rule("810.2(5.2)", "duty", BENCH, "If the judge omits the firearm possession condition, the judge must put the reasons for omission on the record.",
         "shall include in the record a statement of the reasons for not adding the condition",
         conditions=("The judge makes a recognizance under section 810.2.",
                     "The judge does not add the condition described in subsection 810.2(5)."), definitions=(JUDGE,))
)

COMBINATIONS = (("CC-810.1-3.01", "810.1(3)", "exception"), ("CC-810.2-3.1", "810.2(3)", "exception"))
GOLDEN_KINDS = {
    "CC-810.1-1": "permission",
    "CC-810.2-1": "permission",
    "CC-810.1-3.1": "power",
    "CC-810.2-5.2": "duty",
    "CC-810.2-8": "applicationGate",
}
GOLDEN_CONDITIONS = (
    ("special_consent", "CC-810.2-1", CONSENT),
    ("listed_extension", "CC-810.1-3.01", PRIOR_810_1),
    ("serious_extension", "CC-810.2-3.1", PRIOR_810_2),
    ("extension_keeps_evidence", "CC-810.2-3.1", FEAR),
    ("separate_refusal", "CC-810.1-3.1", NON_ENTRY),
    ("demand_condition_scope", "CC-810.1-3.02-h", framing("810.1")),
    ("periodic_condition_scope", "CC-810.2-4.1-g", framing("810.2")),
    ("interim_proceeding", "CC-810.2-8", "The proceeding is under section 810.2."),
    ("post_refusal_form", "CC-810.2-8-FORM-23", NON_ENTRY),
)


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_id(value):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value)


def lean_strings(values):
    return "[" + ", ".join(map(lean_str, values)) + "]"


def operative(element):
    """Return normalized provision text, omitting marginal and editorial material."""
    if element.tag in {"Label", "MarginalNote", "HistoricalNote"}:
        return ""
    text = [element.text or ""]
    for child in element:
        text.extend((operative(child), child.tail or ""))
    return "".join(text)


def text_of(element):
    return " ".join(operative(element).split())


def provision_node(source, provision):
    section = provision.partition("(")[0]
    node = source[section]
    for subdivision in re.findall(r"\(([a-zA-Z0-9.]+)\)", provision[len(section):]):
        child = find_labelled(node, subdivision)
        if child is None:
            raise ValueError(f"Missing official designation {provision}")
        node = child
    return node


def load_body(relative, digest):
    raw = (SOURCE / relative).read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Unexpected bilingual source digest for {relative}")
    root = ElementTree.fromstring(raw)
    if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
        raise ValueError(f"Unexpected source dates for {relative}")
    body = {node.findtext("Label"): node for node in root.findall("Body/Section")
            if node.findtext("Label") in SCOPE}
    if set(body) != set(SCOPE):
        raise ValueError(f"Incomplete active Part XXVII scope in {relative}")
    section_752 = next(node for node in root.findall("Body/Section") if node.findtext("Label") == "752")
    serious_offence = next(
        node for node in section_752.findall("Definition")
        if "serious personal injury offence" in text_of(node)
    )
    for letter in ("a", "b"):
        if find_labelled(serious_offence, letter).get(LIMS + "inforce-start-date") != "2026-07-18":
            raise ValueError(f"Unexpected indirect section 752 version in {relative}")
    return body


def designations(body):
    labels = set()
    for section, node in body.items():
        for subsection in node.findall("Subsection"):
            name = section + subsection.findtext("Label")
            if subsection.find(".//Repealed") is not None:
                raise ValueError(f"Unexpected repeal in {name}")
            labels.add(name)
            for paragraph in subsection.findall("Paragraph"):
                labels.add(f"{name}({paragraph.findtext('Label').strip('().')})")
    return labels


def check():
    english, french = [load_body(*pin) for pin in PINS]
    bilingual_inventory = designations(english)
    if len(bilingual_inventory) != 41:
        raise ValueError("Expected 23 operative subsections and 18 lettered conditions")
    if designations(french) != bilingual_inventory or {item["provision"] for item in DATA} != bilingual_inventory:
        raise ValueError("The draft must cover every paired English and French designation")
    for source in (english, french):
        for provision in ("810.1(3.03)", "810.2(5)"):
            if provision_node(source, provision).get(LIMS + "inforce-start-date") != "2024-09-01":
                raise ValueError(f"Unexpected firearm-part dates in {provision}")
        for provision in ("810.1(1)", "810.1(3.01)", "810.1(3.02)(a)", "810.1(3.02)(b)"):
            if provision_node(source, provision).get(LIMS + "inforce-start-date") != "2026-07-18":
                raise ValueError(f"Unexpected age boundary in {provision}")
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Incomplete operative scope")
    if len({lean_id(item["id"]) for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule identifier")
    provisions = {item["provision"] for item in DATA}
    available = {item["id"] for item in DATA if item["kind"] == "definition"}
    for export, links in EXTERNAL.items():
        records = json.loads((ROOT / "results" / export).read_text(encoding="utf-8"))
        if not links.keys() <= {item["id"] for item in records if item["kind"] == "definition"}:
            raise ValueError(f"Missing linked definition in {export}")
        available.update(links)
    for item in DATA:
        en_node = provision_node(english, item["provision"])
        if not text_of(provision_node(french, item["provision"])):
            raise ValueError(f"Missing French text for {item['id']}")
        operative = text_of(en_node)
        if item["quote"] not in operative:
            raise ValueError(f"Quote missing from its active English provision: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in operative:
                raise ValueError(f"Override words missing from active English provision: {item['id']}")
            override["targetEncoded"] = override["kind"] != "deeming" and override["target"] in provisions
        if set(item["defLinks"]) - available:
            raise ValueError(f"Unresolved definition link for {item['id']}")


def render():
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Criminal Code Part XXVII, ss. 810.1 and 810.2. Claim #1654, statement hash stmt-0d539eb2.",
        "import CaLaw.Rules",
        *(f"import CaLaw.Rules.{provider}" for provider in PROVIDERS),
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
        edges = [
            f"{{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
            f"targetEncoded := {str(edge['targetEncoded']).lower()}, words := {lean_str(edge['words'])}, "
            f"note := {lean_str(edge['note'])} }}"
            for edge in item["overrides"]
        ]
        amounts = ", ".join(
            f"({lean_str(label)}, ⟨{numerator}, {denominator}⟩)"
            for label, numerator, denominator in item["amounts"]
        )
        lines.extend([
            f"    amounts := [{amounts}],",
            f"    overrides := [{', '.join(edges)}],",
            f"    quote := {lean_str(item['quote'])},",
            f"    defLinks := {lean_strings(item['defLinks'])} }}",
            "",
        ])
    local_names = [lean_id(item["id"]) for item in DATA if item["kind"] == "definition"]
    imported_names = [name for refs in EXTERNAL.values() for name in refs.values()]
    names = ", ".join([*(f"{name}.id" for name in local_names), *imported_names])
    lines.extend([
        f"def sectionLabels : List String := {lean_strings(SCOPE)}",
        f"def definitionIds : List String := [{names}]",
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
        name = lean_id(rid)
        lines.append(f"theorem golden_{name} : {name}.kind = .{kind} := by decide")

    for label, rid, condition in GOLDEN_CONDITIONS:
        lines.append(
            f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_id(rid)}.conditions := by decide"
        )

    lines.extend([
        "",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    check()
    render()
    EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [override for item in DATA for override in item["overrides"]]
    kinds = dict(sorted(Counter(item["kind"] for item in DATA).items()))
    print(f"C-46 {BLOCK}: {len(DATA)} rules {kinds}; {len(edges)} edges with "
          f"{sum(override['targetEncoded'] for override in edges)} internal; "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combination and {len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS)} Lean golden checks")
    print("all bilingual designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
