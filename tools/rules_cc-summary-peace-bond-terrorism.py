#!/usr/bin/env python3
"""Generate the section 810.011 rules under claim #1785."""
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
BLOCK = "cc-summary-peace-bond-terrorism"
MODULE = "CcSummaryPeaceBondTerrorism"
SCOPE = ("810.011",)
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

PERSON = "CC-2-PERSON"
JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
AG = "CC-2-AG"
INFO = "CC-785-INFORMATION"
INFORMANT = "CC-785-INFORMANT"
ORDER = "CC-785-ORDER"
DEMAND = "CC-810.3-2-a"
INTERVAL = "CC-810.3-2-b"
PROVIDERS = ("CcAppealsSupremeCourt", "FoundationsGeneral", "CcSummaryConvictionCommencement",
             "CcSummaryRecognizanceAdministration")
def lean_id(value):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value)
EXTERNAL = {
    "cc-appeals-supreme-court-rules.json": {x: f"CcAppealsSupremeCourt.{lean_id(x)}.id" for x in (PERSON, JUDGE)},
    "cc-foundations-general-rules.json": {AG: f"FoundationsGeneral.{lean_id(AG)}.id"},
    "cc-summary-conviction-commencement-rules.json": {x: f"CcSummaryConvictionCommencement.{lean_id(x)}.id" for x in (INFO, INFORMANT, ORDER)},

}
REFERENCED_RULES = {"cc-summary-peace-bond-general-rules.json": {"CC-810-4", "CC-810-5"},
                    "cc-summary-recognizance-administration-rules.json": {DEMAND, INTERVAL}}
BENCH = "the provincial court judge"
HEARING = "The parties appear before the provincial court judge under section 810.011."
FEAR = "The hearing judge is satisfied by the evidence adduced that the informant has reasonable grounds for the fear."
PRIOR = "The hearing judge is also satisfied that the defendant was previously convicted of a terrorism offence."
FRAMING = "The judge is deciding what conditions to include in the section 810.011 recognizance."
STANDARD = "The proposed condition is reasonable and the judge considers it desirable to secure the defendant's good conduct."
PROHIBITION = "The judge decides the subsection 810.011(7) possession prohibition is desirable for the safety of the defendant or another person."
ADDED = "The judge adds a condition described in subsection 810.011(7)."
TRAVEL = "The document is a passport or other travel document issued in the defendant's name and in their possession or control."
TRAVEL_DECISION = "The judge decides the deposit condition is desirable to secure the defendant's good conduct."
AREA_DECISION = "The judge decides the geographic condition is desirable to secure the defendant's good conduct."
def exception(target, words, note=""):
    return dict(kind="exception", target=target, words=words, note=note)
def optional(letter, statement, quote, links=(), conditions=()):
    return rule(f"810.011(6)({letter})", "power", BENCH, statement, quote,
                conditions=(FRAMING, STANDARD, *conditions), definitions=(JUDGE, ORDER, *(x for x in links if x not in (DEMAND, INTERVAL)), *(("CC-810.011-14",) if AG in links else ())))

DATA = [
    rule("810.011(1)", "permission", "a person who fears a terrorism offence",
         "A person who reasonably fears that another person may commit a terrorism offence may, with the Attorney General's consent, lay an information before a provincial court judge. Section 810.011(14) supplies the Attorney General for these proceedings. The section 2 definition of terrorism offence is external to this record.",
         "may, with the Attorney General’s consent, lay an information before a provincial court judge",
         conditions=("The person fears on reasonable grounds that another person may commit a terrorism offence.", "The Attorney General consents under subsection 810.011(14)."),
         definitions=(PERSON, AG, INFO, JUDGE, "CC-810.011-14")),
    rule("810.011(2)", "power", BENCH,
         "The provincial court judge receiving the information may cause the parties to appear before a provincial court judge.",
         "may cause the parties to appear before a provincial court judge",
         conditions=("The judge receives an information under subsection 810.011(1).",), definitions=(JUDGE, INFO)),
    rule("810.011(3)", "power", BENCH,
         "On the required evidentiary finding, the judge hearing the parties may order the defendant to enter a recognizance, with or without sureties, to keep the peace and be of good behaviour for at most twelve months. The separate youth justice jurisdiction under YCJA subsection 14(2) remains applicable.",
         "with or without sureties, to keep the peace and be of good behaviour for a period of not more than 12 months",
         conditions=(HEARING, FEAR), definitions=(JUDGE, INFORMANT, ORDER),
         amounts=(("ordinary recognizance maximum months", 12, 1),)),
    rule("810.011(4)", "power", BENCH,
         "With the subsection 810.011(3) evidentiary finding and an additional finding of a previous terrorism offence conviction, the judge may order a recognizance for at most five years.",
         "for a period of not more than five years",
         conditions=(HEARING, FEAR, PRIOR), definitions=(JUDGE, INFORMANT, ORDER),
         amounts=(("extended recognizance maximum years", 5, 1),),
         overrides=(exception("810.011(3)", "However, if the provincial court judge is also satisfied", "The additional prior-conviction finding permits the longer maximum."),)),
    rule("810.011(5)", "power", BENCH,
         "The judge may commit the defendant to prison for at most twelve months on failure or refusal to enter the recognizance. YCJA subsection 14(2) directs the youth justice court to the separate sanctions regime for a young person. Section 811 concerns subsequent breach after entry.",
         "may commit the defendant to prison for a term of not more than 12 months",
         conditions=("The defendant fails or refuses to enter the ordered recognizance.",), definitions=(JUDGE, ORDER),
         amounts=(("non-entry committal maximum months", 12, 1),)),
    rule("810.011(6)", "power", BENCH,
         "The judge may add any reasonable conditions considered desirable to secure the defendant's good conduct. The paragraphs give examples.",
         "may add any reasonable conditions to the recognizance that the judge considers desirable to secure the good conduct of the defendant",
         conditions=(FRAMING, STANDARD), definitions=(JUDGE, ORDER, "CC-810.011-14")),
    optional("a", "The judge may require the defendant to participate in a treatment program.", "to participate in a treatment program"),
    optional("b", "The judge may require the defendant to wear an electronic monitoring device if the Attorney General requests it. A request is the statutory requirement.",
             "to wear an electronic monitoring device, if the Attorney General makes that request", (AG,),
             ("The Attorney General requests the condition.",)),
    optional("c", "The judge may require the defendant to return to and remain at their residence at specified times.",
             "to return to and remain at their place of residence at specified times"),
    optional("d", "The judge may require abstention from drugs except in accordance with a medical prescription, alcohol or any other intoxicating substance.",
             "to abstain from the consumption of drugs, except in accordance with a medical prescription, of alcohol or of any other intoxicating substance"),
    optional("e", "The judge may require a prescribed bodily-substance sample for analysis on demand by a peace officer, probation officer or person designated under paragraph 810.3(2)(a). The demander specifies the date, time and place and must have reasonable grounds to believe the defendant breached an abstention condition concerning drugs, alcohol or other intoxicating substances.",
             "if that person has reasonable grounds to believe that the defendant has breached a condition of the recognizance",
             (DEMAND,), ("The recognizance requires abstention from drugs, alcohol or another intoxicating substance.",)),
    optional("f", "The judge may require a prescribed bodily-substance sample for analysis at regular intervals specified by a probation officer or person designated under paragraph 810.3(2)(b) in a Form 51 notice served on the defendant, where the recognizance requires abstention from drugs, alcohol or other intoxicating substances.",
             "in a notice in Form 51 served on the defendant", (INTERVAL,),
             ("The recognizance requires abstention from drugs, alcohol or another intoxicating substance.",)),
    rule("810.011(7)", "duty", BENCH,
         "The judge must consider whether a possession prohibition covering any or all of the classes specified in subsection 810.011(7) is desirable for the safety of the defendant or another person. The French requires the judge to decide whether it is desirable. The current classes apply from September 1, 2024. Sections 2 and 2.1 and subsection 84(1) supply external definitions. Classification of particular things is outside this record.",
         "shall consider whether it is desirable, in the interests of the defendant’s safety or that of any other person",
         limb="CONSIDER", conditions=(FRAMING,), definitions=(JUDGE, ORDER)),
    rule("810.011(7)", "duty", BENCH,
         "If the judge decides the subsection 810.011(7) prohibition is desirable, the judge must add the condition to the recognizance and specify its period.",
         "shall add that condition to the recognizance and specify the period during which it applies",
         limb="ADD", conditions=(PROHIBITION,), definitions=(JUDGE, ORDER)),
    rule("810.011(8)", "duty", BENCH,
         "After adding a subsection 810.011(7) condition, the judge must specify in the recognizance how the things referred to there in the defendant's possession are to be surrendered, disposed of, detained, stored or dealt with. The French lists surrender, detention, storage and disposal. Outcomes depending on the additional general handling language in English are reserved.",
         "in the defendant’s possession shall be surrendered, disposed of, detained, stored or dealt with",
         limb="THINGS", conditions=(ADDED,), definitions=(JUDGE, ORDER)),
    rule("810.011(8)", "duty", BENCH,
         "After adding a subsection 810.011(7) condition, the judge must specify in the recognizance how the authorizations, licences and registration certificates held by the defendant are to be surrendered. The French likewise directs the recognizance to specify surrender by the holder. Sections 2.1 and 84(1) supply applicable external instrument definitions.",
         "how the authorizations, licences and registration certificates that are held by the defendant shall be surrendered",
         limb="DOCUMENTS", conditions=(ADDED,), definitions=(JUDGE, ORDER)),
    rule("810.011(9)", "duty", BENCH,
         "The judge must consider whether requiring deposit of a passport or other travel document issued in the defendant's name is desirable to secure good conduct. The document must be in the defendant's possession or control.",
         "shall consider whether it is desirable, to secure the good conduct of the defendant",
         limb="CONSIDER", conditions=(FRAMING,), definitions=(JUDGE, ORDER)),
    rule("810.011(9)", "duty", BENCH,
         "If the judge finds the deposit desirable, the judge must add the condition requiring deposit in the specified manner and specify its period.",
         "shall add the condition to the recognizance and specify the period during which it applies",
         limb="ADD", conditions=(TRAVEL, TRAVEL_DECISION), definitions=(JUDGE, ORDER)),
    rule("810.011(10)", "duty", BENCH,
         "The judge must consider whether a condition requiring the defendant to remain within a specified geographic area is desirable to secure good conduct, unless written permission to leave is obtained from the judge or an individual designated by the judge. The French directs the judge to decide whether it is desirable.",
         "shall consider whether it is desirable, to secure the good conduct of the defendant",
         limb="CONSIDER", conditions=(FRAMING,), definitions=(JUDGE, ORDER)),
    rule("810.011(10)", "duty", BENCH,
         "If the judge finds the geographic condition desirable, the judge must add it and specify its period. Written permission to leave may be obtained from the judge or an individual the judge designates.",
         "shall add the condition to the recognizance and specify the period during which it applies",
         limb="ADD", conditions=(AREA_DECISION,), definitions=(JUDGE, ORDER)),
    rule("810.011(11)", "duty", BENCH,
         "If the judge does not add a condition described in subsection (7), (9) or (10), the judge must include in the record reasons for not adding it. Each omitted condition requires reasons.",
         "shall include in the record a statement of the reasons for not adding it",
         conditions=("A condition described in subsection 810.011(7), (9) or (10) is not added.",), definitions=(JUDGE, ORDER)),
    rule("810.011(12)", "power", BENCH,
         "The judge may vary conditions fixed in the recognizance on application by the informant, Attorney General or defendant.",
         "on application of the informant, the Attorney General or the defendant, vary the conditions fixed in the recognizance",
         conditions=("The informant, Attorney General or defendant applies to vary a fixed condition.",), definitions=(JUDGE, INFORMANT, AG, ORDER, "CC-810.011-14")),
    rule("810.011(13)", "applicationGate", BENCH,
         "Subsections 810(4) and (5) apply with necessary modifications to recognizances made under section 810.011. Subsection 810(4) permits Form 23 for a warrant of committal on failure or refusal to enter the recognizance. Subsection 810(5) applies Part XXVII with necessary modifications.",
         "Subsections 810(4) and (5) apply, with any modifications that the circumstances require",
         conditions=("A recognizance is made under section 810.011.",), definitions=(JUDGE, ORDER)),
    rule("810.011(14)", "definition", "the Act",
         "For proceedings under section 810.011, Attorney General means the Attorney General of Canada or of the province where proceedings are taken and includes the lawful deputy of either.",
         "the Attorney General of Canada or the Attorney General of the province in which those proceedings are taken and includes the lawful deputy of any of them",
         definitions=()),
    rule("810.011(15)", "duty", "the Attorney General of Canada",
         "Each year the Attorney General of Canada must prepare and cause to be laid before each House of Parliament a report setting out the number of recognizances entered into under this section in the previous year.",
         "Each year, the Attorney General of Canada shall prepare and cause to be laid before each House of Parliament a report",
         definitions=(ORDER,)),
]
COMBINATIONS = (("CC-810.011-4", "810.011(3)", "exception"),)
GOLDEN_KINDS = {"CC-810.011-1": "permission", "CC-810.011-5": "power", "CC-810.011-7-CONSIDER": "duty", "CC-810.011-14": "definition"}
GOLDEN_CONDITIONS = (
    ("extension_evidence", "CC-810.011-4", FEAR),
    ("extension_prior", "CC-810.011-4", PRIOR),
    ("monitoring_request", "CC-810.011-6-b", "The Attorney General requests the condition."),
    ("possession_decision", "CC-810.011-7-ADD", PROHIBITION),
    ("travel_control", "CC-810.011-9-ADD", TRAVEL),
    ("travel_decision", "CC-810.011-9-ADD", TRAVEL_DECISION),
    ("area_decision", "CC-810.011-10-ADD", AREA_DECISION),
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
    if len(bilingual_inventory) != 21:
        raise ValueError("Expected fifteen subsections and six lettered conditions")
    if designations(french) != bilingual_inventory or {item["provision"] for item in DATA} != bilingual_inventory:
        raise ValueError("The draft must cover every paired English and French designation")
    for source in (english, french):
        for designation in sorted(bilingual_inventory):
            expected_date = "2024-09-01" if designation == "810.011(7)" else "2019-06-21" if designation == "810.011(15)" else "2015-07-19"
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
        "-- Criminal Code Part XXVII, s. 810.011. Claim #1785, parent statement hash stmt-34039b28.",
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
