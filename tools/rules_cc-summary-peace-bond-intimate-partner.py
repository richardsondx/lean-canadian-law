#!/usr/bin/env python3
"""Generate section 810.03 rules under claim #1790."""
# Drafter: OpenAI Codex GPT-6, 2026-12-19.
# Reader: separate OpenAI Codex bilingual reading and Google Gemini 4 Neon review, recorded in verifications.
# Parent statement stmt-34039b28; Justice Canada XML 855cdfc65207a6906c414e09a77d7f93267c5356.
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree
from accounting import find_labelled

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-peace-bond-intimate-partner"
MODULE = "CcSummaryPeaceBondIntimatePartner"
SCOPE = ("810.03",)
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"

def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), definitions=(), overrides=(), amounts=()):
    designation = provision.replace("(", "-").replace(")", "")
    identifier = f"CC-{designation}-{limb}" if limb else f"CC-{designation}"
    return dict(id=identifier, provision=provision, section=provision.partition("(")[0],
                kind=kind, actor=actor, statement=statement, conditions=list(conditions),
                overrides=list(overrides), quote=quote, defLinks=list(definitions),
                amounts=list(amounts), formula=None)

def lean_id(value):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value)

PERSON = "CC-2-PERSON"
JUSTICE = "CC-2-JUSTICE"
AG = "CC-2-AG"
INFO = "CC-785-INFORMATION"
INFORMANT = "CC-785-INFORMANT"
ORDER = "CC-785-ORDER"
PROCEEDINGS = "CC-785-PROCEEDINGS"
DEMAND = "CC-810.3-2-a"
INTERVAL = "CC-810.3-2-b"
PROVIDERS = ("CcAppealsSupremeCourt", "FoundationsGeneral", "CcJuryPriorConvictionsJurisdiction",
             "CcSummaryConvictionCommencement", "CcSummaryRecognizanceAdministration")
EXTERNAL = {
    "cc-appeals-supreme-court-rules.json": {PERSON: f"CcAppealsSupremeCourt.{lean_id(PERSON)}.id"},
    "cc-foundations-general-rules.json": {AG: f"FoundationsGeneral.{lean_id(AG)}.id"},
    "cc-jury-prior-convictions-jurisdiction-rules.json": {JUSTICE: f"CcJuryPriorConvictionsJurisdiction.{lean_id(JUSTICE)}.id"},
    "cc-summary-conviction-commencement-rules.json": {x: f"CcSummaryConvictionCommencement.{lean_id(x)}.id" for x in (INFO, INFORMANT, ORDER, PROCEEDINGS)},
}
REFERENCED_RULES = {"cc-summary-recognizance-administration-rules.json": {DEMAND, INTERVAL}}
BENCH = "the justice"
HEARING = "The parties appear before a justice under section 810.03."
FEAR = "The hearing justice is satisfied by the evidence adduced that the informant has reasonable grounds for the fear."
PRIOR = "The justice is also satisfied that the defendant was previously convicted of an offence involving violence used, threatened or attempted against any intimate partner of the defendant, any child of any intimate partner, or any child of the defendant."
FRAMING = "The justice is deciding what conditions to include in the section 810.03 recognizance."
STANDARD = "The proposed condition is reasonable and the justice considers it desirable to secure the defendant's good conduct or the safety and security of the intimate partner, a child of the defendant or a child of the defendant's intimate partner."
PROHIBITION = "The justice decides the subsection 810.03(7) possession prohibition is desirable for the safety of the intimate partner or another person."
ADDED = "The justice adds a condition described in subsection 810.03(7)."
def exception(target, words, note=""):
    return dict(kind="exception", target=target, words=words, note=note)
def optional(letter, statement, quote, links=(), conditions=(), overrides=()):
    return rule(f"810.03(6)({letter})", "power", BENCH, statement, quote,
                conditions=(FRAMING, STANDARD, *conditions), definitions=(JUSTICE, ORDER, *links), overrides=overrides)

DATA = [
    rule("810.03(1)", "permission", "a person who fears an offence causing personal injury",
         "A person who reasonably fears another person will commit an offence causing personal injury to that other person's intimate partner or child, or to a child of that other person's intimate partner, may lay an information before a justice. Section 2 defines intimate partner inclusively.",
         "may lay an information before a justice",
         conditions=("The fear is based on reasonable grounds and concerns an offence that will cause personal injury to one of the persons described in subsection 810.03(1).",),
         definitions=(PERSON, INFO, JUSTICE)),
    rule("810.03(2)", "power", BENCH,
         "The justice receiving the information may cause the parties to appear before a justice.",
         "may cause the parties to appear before a justice",
         conditions=("The justice receives information under subsection 810.03(1).",), definitions=(INFO, JUSTICE)),
    rule("810.03(3)", "power", BENCH,
         "On the required evidentiary finding, the justice hearing the parties may order the defendant to enter a recognizance to keep the peace and be of good behaviour for at most twelve months. The separate youth justice jurisdiction under YCJA subsection 14(2) remains applicable.",
         "to keep the peace and be of good behaviour for a period of not more than 12 months",
         conditions=(HEARING, FEAR), definitions=(JUSTICE, INFORMANT, ORDER),
         amounts=(("ordinary recognizance maximum months", 12, 1),)),
    rule("810.03(4)", "power", BENCH,
         "With the subsection 810.03(3) evidentiary finding and an additional finding of a previous conviction for an offence involving violence used, threatened or attempted against a person in the listed intimate-partner or child categories, the justice may order a recognizance for at most two years. The categories include any intimate partner of the defendant, any child of any intimate partner and any child of the defendant.",
         "for a period of not more than two years",
         conditions=(HEARING, FEAR, PRIOR), definitions=(JUSTICE, INFORMANT, ORDER),
         amounts=(("extended recognizance maximum years", 2, 1),),
         overrides=(exception("810.03(3)", "However, if the justice is also satisfied", "The additional prior-conviction finding permits the longer maximum."),)),
    rule("810.03(4.1)", "duty", BENCH,
         "If the defendant or the person on whose behalf the information is laid is Indigenous, the justice must consider whether it would be more appropriate to recommend provision of Indigenous support services, if available, instead of making an order under subsection (3) or (4). The recommendation itself is not mandatory. The French directs the justice to decide whether it is more appropriate.",
         "the justice shall consider whether, instead of making an order under subsection (3) or (4), it would be more appropriate to recommend that Indigenous support services, if any are available, be provided",
         conditions=("The defendant or the person on whose behalf the information is laid is Indigenous.",), definitions=(JUSTICE, INFO, ORDER)),
    rule("810.03(5)", "power", BENCH,
         "The justice may commit the defendant to prison for at most twelve months on failure or refusal to enter the recognizance. YCJA subsection 14(2) directs the youth justice court to the separate sanctions regime for a young person. Section 811 concerns subsequent breach after entry.",
         "may commit the defendant to prison for a term not exceeding 12 months",
         conditions=("The defendant fails or refuses to enter the ordered recognizance.",), definitions=(JUSTICE, ORDER),
         amounts=(("non-entry committal maximum months", 12, 1),)),
    rule("810.03(6)", "power", BENCH,
         "The justice may add any reasonable conditions considered desirable for the defendant's good conduct or the safety and security of the intimate partner, a child of the defendant or a child of the defendant's intimate partner. The paragraphs give examples.",
         "may add any reasonable conditions to the recognizance that the justice considers desirable",
         conditions=(FRAMING, STANDARD), definitions=(JUSTICE, ORDER)),
    optional("a", "The justice may require attendance at a treatment program, such as an addiction treatment program or domestic violence counselling program.",
             "to attend a treatment program, such as an addiction treatment program or a domestic violence counselling program"),
    optional("b", "The justice may require the defendant to remain in a specified geographic area unless the justice gives written permission to leave.",
             "unless written permission to leave that area is obtained from the justice",
             overrides=(exception("the geographic-area restriction", "unless written permission to leave that area is obtained from the justice", "Written permission qualifies the restriction once imposed."),)),
    optional("c", "The justice may require the defendant to refrain from going to a specified place or being within a specified distance of it, except in accordance with specified conditions the justice considers necessary.",
             "to refrain from going to any specified place or being within a specified distance of any specified place",
             overrides=(exception("the place or distance restriction", "except in accordance with any specified conditions that the justice considers necessary", "Specified conditions qualify the restriction."),)),
    optional("d", "The justice may require electronic monitoring with the consent of the Attorney General. A request alone does not supply the required consent.",
             "to wear an electronic monitoring device, with the consent of the Attorney General", (AG,),
             ("The Attorney General consents to the condition.",)),
    optional("e", "The justice may require the defendant to abstain from direct or indirect communication with the intimate partner, a child of the intimate partner or of the defendant, or any relative or close friend of the intimate partner, except in accordance with specified conditions the justice considers necessary. The French uses pronouns for these relationships. Outcomes depending on any broader reading are reserved.",
             "to abstain from communicating, directly or indirectly, with the intimate partner",
             overrides=(exception("the communication restriction", "except in accordance with any specified conditions that the justice considers necessary", "Specified conditions qualify the restriction."),)),
    optional("f", "The justice may require abstention from drugs except in accordance with a medical prescription, alcohol or any other intoxicating substance.",
             "to abstain from the consumption of drugs — except in accordance with a medical prescription — of alcohol or of any other intoxicating substance",
             overrides=(exception("the drug-abstention condition", "except in accordance with a medical prescription", "The prescription exception applies to drugs."),)),
    optional("g", "The justice may require a prescribed bodily-substance sample for analysis on demand by a peace officer, probation officer or person designated under paragraph 810.3(2)(a). The demander specifies the date, time and place and must have reasonable grounds to believe the defendant breached an abstention condition concerning drugs, alcohol or other intoxicating substances. Section 810.3(2)(a) still refers to paragraph 810.03(7)(g), while the current demand condition is in (6)(g). The effect of the stale reference is reserved.",
             "if that person has reasonable grounds to believe that the defendant has breached a condition of the recognizance",
             conditions=("The recognizance requires abstention from drugs, alcohol or another intoxicating substance.",)),
    optional("h", "The justice may require a prescribed bodily-substance sample for analysis at regular intervals specified by a probation officer or person designated under paragraph 810.3(2)(b) in a Form 51 notice served on the defendant, where the recognizance requires abstention from drugs, alcohol or other intoxicating substances. Sections 810.3(2)(b) and (6) still refer to paragraph 810.03(7)(h), while the current condition is in (6)(h). The effect of the stale reference is reserved.",
             "in a notice in Form 51 served on the defendant",
             conditions=("The recognizance requires abstention from drugs, alcohol or another intoxicating substance.",)),
    rule("810.03(7)", "duty", BENCH,
         "The justice must consider whether a possession prohibition covering any or all of the classes specified in subsection 810.03(7) is desirable for the safety of the intimate partner or another person. The French requires the justice to decide whether it is desirable. Sections 2 and 2.1 and subsection 84(1) supply external definitions. Classification of particular things is outside this record.",
         "shall consider whether it is desirable, in the interests of the intimate partner’s safety or that of any other person",
         limb="CONSIDER", conditions=(FRAMING,), definitions=(JUSTICE, ORDER)),
    rule("810.03(7)", "duty", BENCH,
         "If the justice decides the subsection 810.03(7) prohibition is desirable, the justice must add the condition and specify its period.",
         "shall add that condition to the recognizance and specify the period during which the condition applies",
         limb="ADD", conditions=(PROHIBITION,), definitions=(JUSTICE, ORDER)),
    rule("810.03(8)", "duty", BENCH,
         "After adding a subsection 810.03(7) condition, the justice must specify in the recognizance how the things referred to there in the defendant's possession are to be surrendered, disposed of, detained, stored or dealt with. The French lists surrender, detention, storage and disposal. Outcomes depending on the additional general handling language in English are reserved.",
         "in the defendant’s possession shall be surrendered, disposed of, detained, stored or dealt with",
         limb="THINGS", conditions=(ADDED,), definitions=(JUSTICE, ORDER)),
    rule("810.03(8)", "duty", BENCH,
         "After adding a subsection 810.03(7) condition, the justice must specify in the recognizance how the authorizations, licences and registration certificates held by the defendant are to be surrendered. The French directs the recognizance to specify surrender by the holder. Sections 2.1 and 84(1) supply applicable external instrument definitions.",
         "how the authorizations, licences and registration certificates held by the defendant shall be surrendered",
         limb="DOCUMENTS", conditions=(ADDED,), definitions=(JUSTICE, ORDER)),
    rule("810.03(9)", "duty", BENCH,
         "If the justice does not add the condition described in subsection (7), the justice must include in the record reasons for not adding it.",
         "shall include in the record a statement of the reasons for not adding the condition",
         conditions=("The justice does not add the subsection 810.03(7) condition.",), definitions=(JUSTICE, ORDER)),
    rule("810.03(10)", "power", BENCH,
         "A justice may vary conditions fixed in the recognizance on application by the Attorney General, informant, person on whose behalf the information is laid, or defendant.",
         "on application of the Attorney General, the informant, the person on whose behalf the information is laid or the defendant",
         conditions=("One of the listed persons applies to vary a fixed condition.",), definitions=(JUSTICE, AG, INFORMANT, INFO, ORDER)),
    rule("810.03(11)", "duty", BENCH,
         "If the defendant applies under subsection (10), the justice must consider the safety and security needs of the person on whose behalf the information is laid before varying any conditions. The express duty is triggered by the defendant's application.",
         "the justice shall, before varying any conditions, consider the safety and security needs of the person on whose behalf the information is laid",
         conditions=("The defendant makes an application under subsection 810.03(10).",), definitions=(JUSTICE, INFO, ORDER)),
    rule("810.03(12)", "permission", "the authority issuing a warrant of committal",
         "A warrant of committal to prison for failure or refusal to enter the subsection (3) recognizance may be in Form 23.",
         "may be in Form 23",
         conditions=("The warrant concerns failure or refusal to enter the subsection 810.03(3) recognizance.",), definitions=(ORDER,)),
    rule("810.03(13)", "applicationGate", "the authority conducting the proceeding",
         "Part XXVII applies to proceedings under section 810.03 with necessary modifications. Section 117 of the Protecting Victims Act, 2026 c. 19, applies the section as amended to matters or proceedings ongoing on the commencement day.",
         "The provisions of this Part apply, with any modifications that the circumstances require, to proceedings under this section",
         conditions=("The proceeding is under section 810.03.",), definitions=(PROCEEDINGS,)),
]
COMBINATIONS = (
    ("CC-810.03-4", "810.03(3)", "exception"),
    ("CC-810.03-6-b", "the geographic-area restriction", "exception"),
)
GOLDEN_KINDS = {"CC-810.03-1": "permission", "CC-810.03-4.1": "duty",
                "CC-810.03-5": "power", "CC-810.03-7-CONSIDER": "duty",
                "CC-810.03-12": "permission", "CC-810.03-13": "applicationGate"}
GOLDEN_CONDITIONS = (
    ("extension_evidence", "CC-810.03-4", FEAR),
    ("extension_prior", "CC-810.03-4", PRIOR),
    ("indigenous_gate", "CC-810.03-4.1", "The defendant or the person on whose behalf the information is laid is Indigenous."),
    ("monitoring_consent", "CC-810.03-6-d", "The Attorney General consents to the condition."),
    ("sample_demand", "CC-810.03-6-g", "The recognizance requires abstention from drugs, alcohol or another intoxicating substance."),
    ("positive_prohibition", "CC-810.03-7-ADD", PROHIBITION),
    ("variation_safety", "CC-810.03-11", "The defendant makes an application under subsection 810.03(10)."),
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
    if len(bilingual_inventory) != 22:
        raise ValueError("Expected fourteen subsections and eight lettered conditions")
    if designations(french) != bilingual_inventory or {item["provision"] for item in DATA} != bilingual_inventory:
        raise ValueError("The draft must cover every paired English and French designation")
    for source in (english, french):
        for designation in sorted(bilingual_inventory):
            expected_date = ("2025-04-08" if designation in ("810.03(6)", "810.03(6)(d)", "810.03(6)(f)", "810.03(6)(g)", "810.03(6)(h)", "810.03(12)") or (designation == "810.03(8)" and source is french) else "2026-07-18")
            node = provision_node(source, designation)
            if node.get(LIMS + "inforce-start-date") != expected_date:
                raise ValueError(f"Unexpected commencement date in {designation}")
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
    for export, referenced in REFERENCED_RULES.items():
        records = json.loads((ROOT / "results" / export).read_text(encoding="utf-8"))
        if not referenced <= {item["id"] for item in records}:
            raise ValueError(f"Missing referenced rules in {export}")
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
        "-- Criminal Code Part XXVII, s. 810.03. Claim #1790, parent statement hash stmt-34039b28.",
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
