#!/usr/bin/env python3
"""Render and validate the trial jurisdiction child of claim #1342.

Drafting family: OpenAI Codex GPT-6
"""

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from accounting import find_labelled, load_sections

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-trial-jurisdiction"
MODULE = "CcTrialJurisdiction"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("552", "553", "554", "555", "555.1", "556", "557", "558", "559")
OUT = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
DEFINITION_PROVIDERS = {
    "CC-2-PROVINCIAL-COURT-JUDGE": "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE",
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON",
    "CC-2-PROSECUTOR": "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR",
    "CC-2-ORGANIZATION": "CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION",
    "CC-2-COUNSEL": "CcJuryQualificationsEmpanelling.rule_CC_2_COUNSEL",
    "CC-2-JUSTICE": "CcJuryPriorConvictionsJurisdiction.rule_CC_2_JUSTICE",
    "CC-2-VICTIM": "FoundationsGeneral.rule_CC_2_VICTIM",
    "CC-2-PROP": "FoundationsGeneral.rule_CC_2_PROP",
    "CC-2-VS": "FoundationsGeneral.rule_CC_2_VS",
    "CC-361-1": "FalsePretences.rule_CC_361_1",
}

def rule(suffix, provision, kind, actor, statement, conditions=(), overrides=(),
         deflinks=()):
    return {"id": "CC-" + suffix, "provision": provision,
            "section": provision.split("(")[0], "kind": kind, "actor": actor,
            "statement": statement, "conditions": list(conditions),
            "overrides": list(overrides), "defLinks": list(deflinks),
            "amounts": [], "formula": None}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


PC = "CC-2-PROVINCIAL-COURT-JUDGE"
ORG = "CC-2-ORGANIZATION"
CO = "CC-2-COUNSEL"
PRO = "CC-2-PROSECUTOR"
J = "CC-2-JUSTICE"
LOCAL = "CC-552-JUDGE"
DATA = []
def add(provision,kind,actor,statement,conditions=(),links=(),edges=(),suffix=None):
    rid = provision.replace("(", "-").replace(")", "") if suffix is None else suffix
    DATA.append(rule(rid, provision, kind, actor, statement, conditions, edges, links))

add("552","definition","the Act","For this Part, judge means an Ontario or Nova Scotia judge of the superior court of criminal jurisdiction, a Court of Quebec judge, a New Brunswick Court of Queen’s Bench judge, the Chief Justice or a puisne Supreme Court judge in British Columbia, a Supreme Court judge in Prince Edward Island, the Chief Justice or a puisne Court of Queen’s Bench judge in Manitoba, a judge of the superior court of criminal jurisdiction in Saskatchewan or Alberta, a Supreme Court judge in Yukon or the Northwest Territories, or a Nunavut Court of Justice judge in Nunavut. The Newfoundland and Labrador alternative under paragraph (h.1) is a judge of the Supreme Court. That wording applies from July 15, 2026. Court titles follow the pinned statutory text; current institutional nomenclature remains outside this definition record.",suffix="552-JUDGE")


forum = "a provincial court judge, or a Nunavut Court of Justice judge in Nunavut"
property_gate = "The subject matter is not a testamentary instrument and its alleged value does not exceed $5,000."
charge = "The accused is charged in an information."
for sub,description in {
    "i":"theft other than theft of cattle",
    "ii":"obtaining money or property by false pretences",
    "iii":"unlawful possession of property, a thing, or proceeds, knowing that all or part was obtained or derived directly or indirectly from an offence punishable by indictment committed in Canada or an act or omission anywhere that would constitute an offence punishable by indictment if it had occurred in Canada",
    "iv":"defrauding the public or any person, ascertained or not, of property, money or valuable security by the means described in the provision",
    "v":"mischief under subsection 430(4)",
}.items():
    links = {
        "ii": ("CC-2-PROP", "CC-361-1"),
        "iii": ("CC-2-PROP",),
        "iv": ("CC-2-PROP", "CC-2-VS", "CC-2-PERSON"),
    }.get(sub, ())
    reservation = ""
    if sub == "iv":
        reservation = (
            " English lists deceit, falsehood or other fraudulent means. "
            "French uses « supercherie, mensonge et autre moyen dolosif ». "
            "Application where the result depends on an alternative or cumulative reading of the connector is reserved."
        )
    add(f"553(a)({sub})","applicationGate",forum,
        f"Trial jurisdiction is absolute and independent of the accused's consent for {description}." + reservation,
        (charge,property_gate),(PC,*links))
for sub,ref,extra in [("i","paragraph 553(a)",(property_gate,)),("ii","paragraph 553(c)",())]:
    add(f"553(b)({sub})","applicationGate",forum,"Trial jurisdiction is absolute and independent of the accused's consent when the information charges counselling, conspiracy, attempt, or being an accessory after the fact in relation to an offence in "+ref+".",(charge,*extra),(PC,))
for sub,ref in [("i","section 201"),("ii","section 202"),("iii","section 203"),("iv","section 206"),("v","section 209"),("viii","section 393"),("viii.01","section 490.031"),("viii.02","section 490.0311"),("viii.1","section 811"),("ix","subsection 733.1(1)"),("x","paragraph 4(4)(a) of the Controlled Drugs and Substances Act")]:
    add(f"553(c)({sub})","applicationGate",forum,f"Trial jurisdiction is absolute and independent of the accused's consent on a charge under {ref}.",(charge,),(PC,))
add("554(1)","power","a provincial court judge","Subject to subsection 554(2), the judge may try the accused on an election for trial by a provincial court judge.",(charge,"The offence is indictable, lies outside section 469 and is outside the provincial judge's absolute jurisdiction under section 553.","The accused elects trial by a provincial court judge."),(PC,),(edge("subjectTo","554(2)","Subject to subsection (2)"),))
add("554(2)","power","a Nunavut Court of Justice judge","In criminal proceedings in Nunavut, the judge may try the accused on an election for trial by a judge without a jury.",(charge,"The offence is indictable, lies outside section 469 and is outside that judge's absolute jurisdiction under section 553.","The accused elects trial by a judge without a jury."),(LOCAL,))
for sec,actor,elect,links in [("555","a provincial court judge","536(2.1)",(PC,)),("555.1","a Nunavut Court of Justice judge","536.1(2.1)",(LOCAL,))]:
    add(f"{sec}(1)","power",actor,"The judge may decide not to adjudicate.",("Proceedings under Part XIX are before the judge.","The charge appears to the judge to warrant prosecution by indictment.","The accused has not entered a defence."),links,suffix=sec+"-1-DECLINE")
    add(f"{sec}(1)","duty",actor,"The judge must then inform the accused of the decision.",("The judge decides not to adjudicate under this subsection.",),links,suffix=sec+"-1-NOTIFY")
    actor_note = " The French text specifies reading the information first. Any outcome-sensitive difference in that prerequisite is reserved." if sec=="555" else " The French text specifies reading the information first and names the justice of the peace for the election. The difference in actor is reserved."
    add(f"{sec}(1.1)","duty",actor,"Put the accused to the prescribed election between trial by a judge without a jury and trial by a judge and jury. The prescribed words state the deemed jury election on silence and explain that an accused choosing either mode or deemed to choose jury trial receives a preliminary inquiry only if entitled and if the accused or prosecutor requests it."+actor_note,("The judge has decided not to adjudicate.",),tuple(dict.fromkeys((*links,PRO,LOCAL))),(edge("deeming","jury election on failure to elect","you are deemed to have elected to be tried by a court composed of a judge and jury"),))
    inquiry = "The judge must continue proceedings as a preliminary inquiry."
    if sec=="555.1": inquiry = "The judge must endorse on the information the election or deemed election and continue the proceedings as a preliminary inquiry."
    add(f"{sec}(1.2)","duty",actor,inquiry,("The accused is entitled to a preliminary inquiry.","The accused or prosecutor requests one."),(*links,PRO))
    add(f"{sec}(2)","duty",actor,f"The judge must put the accused to their election under subsection {elect}.",("An accused before the judge faces a charge prosecuted by indictment under paragraph 553(a) or subparagraph 553(b)(i).","Before adjudication, the evidence establishes either that the subject matter is a testamentary instrument or that its value exceeds $5,000."),links)
add("555(3)(a)","duty","the provincial court judge","Endorse on the information the nature of the election or deemed election. The French version also expressly directs committal for trial. Its additional procedural reach is reserved.",("The accused was put to election under subsection 555(1.1) or (2).","The accused elects trial by a judge without a jury, elects trial by a judge and jury, or does not elect."),(PC,LOCAL))
add("555(3)(b)","duty","the provincial court judge","Endorse on the information the election and continue the trial.",("The accused was put to election under subsection 555(1.1) or (2) and elects trial by a provincial court judge.",),(PC,))
add("555.1(3)","duty","the Nunavut Court of Justice judge","Endorse on the information the nature of the election or deemed election and continue the trial.",("The accused was put to election under subsection (1.1) and no preliminary inquiry was requested, or was put to election under subsection (2).","The accused elects trial by a judge without a jury, elects trial by a judge and jury, or does not elect. The French version expressly ties the request in the first route to subsection 536.1(3)."),(LOCAL,))
add("555.1(4)","applicationGate","the court applying Part XIX","Apply section 555.1 in place of section 555 for criminal proceedings in Nunavut.",("The proceeding is a criminal proceeding in Nunavut.",),(),(edge("exception","555","This section, and not section 555, applies"),))
add("556(1)","duty","the accused organization","Appear by counsel or agent.",(),(ORG,CO))
for sub,kind,stmt,extra in [("a","power","The judge may proceed with the trial in the organization's absence.","The charge is within the judge's absolute jurisdiction."),("b","duty","Fix the trial date or the date on which the organization must appear in the trial court to have the trial date fixed.","The charge is outside the judge's absolute jurisdiction.")]:
    add(f"556(2)({sub})",kind,forum,stmt,("An accused organization does not appear pursuant to a summons and service is proved.",extra),(PC,ORG,LOCAL))
for sub,actor,gate,links in [("3","the provincial court judge","536(4)",(PC,ORG)),("4","the justice of the peace or Nunavut Court of Justice judge","536.1(3)",(J,LOCAL,ORG))]:
    qualification = "" if sub == "4" else " The French version refers to the appearing organization not requesting the inquiry. Reserve application where only another eligible requester acted."
    add(f"556({sub})","duty",actor,"Fix the trial date or the date on which the organization must appear in the trial court to have the trial date fixed."+qualification,(f"The accused organization appears and no preliminary inquiry is requested under subsection {gate}.",),links)
add("557","duty",forum,"Take evidence of prosecution and defence witnesses under Part XVIII's preliminary inquiry provisions, excluding subsections 540(7) to (9).",("The accused is tried by that judge under Part XIX.",),(PC,PRO,LOCAL),(edge("exception","540(7) to (9)","other than subsections 540(7) to (9)"),))
add("558","duty","the court applying Part XIX","Subject to Part XIX, the accused must be tried by a judge without a jury.",("The accused faces an indictable offence outside section 469.","The accused elects trial by a judge without a jury under section 536 or 536.1, or re-elects to that mode under section 561 or 561.1."),(LOCAL,),(edge("subjectTo","Part XIX","subject to this Part"),))
add("559(1)","applicationGate","a judge holding a Part XIX trial","The judge sits as a court of record for the trial and all proceedings connected with or relating to it.",(),(LOCAL,))
add("559(2)","duty","Part XIX record custody","The record of a trial held under Part XIX must be kept in the court over which the judge presides. The text fixes custody location without naming a custodian.",(),(LOCAL,))


def lean_str(s): return json.dumps(s, ensure_ascii=False)
def lean_name(rid): return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", rid.replace(".", "_dot_"))
def norm(s): return " ".join(s.split())


def content_segments(node):
    """Return separate operative text runs, excluding interleaved notes."""
    return [norm(" ".join(el.itertext())) for el in node.iter()
            if el.tag.split("}")[-1] in {"Text", "Oath", "Form"}
            and norm(" ".join(el.itertext()))]


def main():
    sources = {lang: load_sections(SOURCE / path / "C-46.xml", set(SCOPE))
               for lang, path in (("en", "eng/acts"), ("fr", "fra/lois"))}
    rules = {r["id"]: r for r in DATA}
    if len(rules) != len(DATA): raise ValueError("Duplicate rule ID")
    provisions = {r["provision"] for r in DATA}
    for r in DATA:
        sn = r["section"]
        for lang, (sections, _) in sources.items():
            node = sections[sn]
            for component in re.findall(r"\(([^)]+)\)", r["provision"][len(sn):]):
                node = find_labelled(node, component)
                if node is None: raise ValueError(f"Missing bilingual provision {r['provision']}")
            if lang == "fr" and r["provision"] == "553(a)(iv)":
                anchor = "supercherie, mensonge et autre moyen dolosif"
                if anchor not in norm(" ".join(node.itertext())):
                    raise ValueError(f"French connector anchor absent from {r['provision']}")
        sections, parents = sources["en"]
        packet = sections[sn]
        for component in re.findall(r"\(([^)]+)\)", r["provision"][len(sn):]):
            packet = find_labelled(packet, component)
        segments = content_segments(packet)
        if not segments: raise ValueError(f"No operative text for {r['provision']}")
        # Anchor one contiguous run. Do not join around paragraph labels.
        r["quote"] = segments[1] if r["id"] == LOCAL else segments[0]
        for e in r["overrides"]:
            if norm(e["words"]) not in norm(" ".join(packet.itertext())):
                raise ValueError(f"Override quote absent for {r['id']}: {e['words']}")
            e["targetEncoded"] = e["kind"] != "deeming" and e["target"] in provisions
    defs = [provider + ".id" for provider in DEFINITION_PROVIDERS.values()] + [lean_str(LOCAL)]
    assert all(set(r["defLinks"]) <= (DEFINITION_PROVIDERS.keys() | {LOCAL}) for r in DATA)
    lines = ["-- Generated by tools/rules_cc-trial-jurisdiction.py. Do not edit by hand.",
             "-- Claim #1684; approved child of #1342; scope hash stmt-33d7ea53.",
             "import CaLaw.Rules.CcAppealsSupremeCourt", "import CaLaw.Rules.CcJuryPriorConvictionsJurisdiction", "import CaLaw.Rules.FoundationsGeneral", "import CaLaw.Rules.CcJuryQualificationsEmpanelling", "import CaLaw.Rules.FalsePretences", "", "set_option maxRecDepth 16384", "",
             f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
             f"def definitionIds : List String := [{', '.join(defs)}]", ""]
    for r in DATA:
        lines += [f"def {lean_name(r['id'])} : Rule :=",
                  f"  {{ id := {lean_str(r['id'])}, provision := {lean_str(r['provision'])},",
                  f"    sectionLabel := {lean_str(r['section'])}, kind := .{r['kind']},",
                  f"    actor := {lean_str(r['actor'])}, statement := {lean_str(r['statement'])},",
                  "    conditions := [" + ", ".join(map(lean_str, r["conditions"])) + "],"]
        edges = ["{ kind := .%s, target := %s, targetEncoded := %s, words := %s, note := %s }" %
                 (e["kind"], lean_str(e["target"]), str(e["targetEncoded"]).lower(), lean_str(e["words"]), lean_str(e["note"])) for e in r["overrides"]]
        lines += ["    overrides := [" + ", ".join(edges) + "],",
                  f"    quote := {lean_str(r['quote'])},",
                  "    defLinks := [" + ", ".join(map(lean_str, r["defLinks"])) + "] }", ""]
    names = ", ".join(lean_name(r["id"]) for r in DATA)
    lines += [f"def sectionLabels : List String := [{', '.join(map(lean_str, SCOPE))}]",
              f"def rules : List Rule := [{names}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
              "theorem golden_election_ordinary : rule_CC_554_1.kind = .power := by decide",
              "theorem golden_election_nunavut : rule_CC_554_2.kind = .power := by decide",
              "theorem golden_organization_absolute : rule_CC_556_2_a.kind = .power := by decide",
              "theorem golden_organization_appearance_duty : rule_CC_556_1.kind = .duty ∧ rule_CC_556_2_a.overrides = [] := by decide",
              "theorem golden_organization_other : rule_CC_556_2_b.kind = .duty := by decide",
              "", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")
    OUT.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [e for r in DATA for e in r["overrides"]]
    print(f"{BLOCK}: {len(DATA)} rules; {len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved, {sum(not e['targetEncoded'] for e in edges)} marked unencoded); {sum(len(r['defLinks']) for r in DATA)} definition links; {sum(len(r['conditions']) for r in DATA)} prose conditions")
    print("all quote, override-words and section checks pass")

if __name__ == "__main__": main()
