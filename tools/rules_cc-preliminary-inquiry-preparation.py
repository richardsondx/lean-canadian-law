#!/usr/bin/env python3
"""Render and validate the preliminary inquiry preparation child of claim #1342.

Drafting family: OpenAI Codex GPT-6
"""

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from accounting import find_labelled, load_sections

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-preliminary-inquiry-preparation"
MODULE = "CcPreliminaryInquiryPreparation"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("536.3", "536.4", "536.5", "537", "538", "539")
OUT = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
DEFINITION_PROVIDERS = {
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON",
    "CC-2-PROSECUTOR": "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR",
    "CC-2-ORGANIZATION": "CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION",
    "CC-2-COUNSEL": "CcJuryQualificationsEmpanelling.rule_CC_2_COUNSEL",
    "CC-2-JUSTICE": "CcJuryPriorConvictionsJurisdiction.rule_CC_2_JUSTICE",
    "CC-2-VICTIM": "FoundationsGeneral.rule_CC_2_VICTIM",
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


DATA = [
 rule("536.3", "536.3", "duty", "the prosecutor or counsel for the accused", "The prosecutor must provide the court and the other party with a statement identifying the issues on which the requesting party wants evidence and the witnesses it wants to hear. If the accused made the request, counsel for the accused supplies the statement. The French text expressly calls for the names of the witnesses.", ("A preliminary inquiry is requested.", "Use the period fixed by rules under section 482 or 482.1, or the period fixed by the justice if there are no such rules."), deflinks=("CC-2-PROSECUTOR", "CC-2-JUSTICE", "CC-2-COUNSEL")),
 rule("536.4-1", "536.4(1)", "power", "the justice who will hold the inquiry", "The justice may order a hearing to help identify the issues and witnesses, accounting for witnesses’ needs and circumstances, and encourage consideration of other matters promoting a fair and expeditious inquiry.", ("The prosecutor or accused applies or the justice acts on their own motion.", "Use the period fixed by rules under section 482 or 482.1, or the period fixed by the justice if there are no such rules."), deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR")),
 rule("536.4-2", "536.4(2)", "duty", "the justice", "The justice must record the agreed admissions of fact and any agreement reached by the parties. The French version refers to admissions and all points on which the parties agreed.", ("The section 536.4 hearing has finished.",), deflinks=("CC-2-JUSTICE",)),
 rule("536.5-AGREE", "536.5", "permission", "the prosecutor and accused", "The prosecutor and accused may agree to limit the inquiry to specific issues whether or not a section 536.4 hearing is held.", deflinks=("CC-2-PROSECUTOR",)),
 rule("536.5-FILE", "536.5", "duty", "the filer or the recording justice, as applicable", "The agreement must be filed with the court or recorded under subsection 536.4(2), as appropriate. The filing clause does not specify the filer.", ("The prosecutor and accused have agreed to limit the scope to specific issues.",), deflinks=("CC-2-PROSECUTOR", "CC-2-JUSTICE")),
 rule("537-1-a", "537(1)(a)", "power", "a justice acting under Part XVIII", "The justice may adjourn the inquiry from time to time and change the place of hearing.", ("The justice considers this desirable because a witness is absent, a witness who is ill cannot attend at the ordinary place, or another sufficient reason exists.",), deflinks=("CC-2-JUSTICE",)),
 rule("537-1-b", "537(1)(b)", "power", "a justice acting under Part XVIII", "The justice may remand the accused to custody for the purposes of the Identification of Criminals Act.", deflinks=("CC-2-JUSTICE",)),
 rule("537-1-c", "537(1)(c)", "power", "a justice acting under Part XVIII", "The justice may remand the accused to custody in a prison by a Form 19 warrant.", ("The accused is not authorized under Part XVI to be at large.",), (edge("exception", "Part XVI authorization to be at large", "except where the accused is authorized pursuant to Part XVI to be at large", "The authorization displaces this remand power."),), ("CC-2-JUSTICE",)),
 rule("537-1-d", "537(1)(d)", "power", "a justice acting under Part XVIII", "The justice may resume the inquiry before the adjournment period expires.", ("The prosecutor consents and either the accused or counsel for the accused consents.",), deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR", "CC-2-COUNSEL")),
 rule("537-1-e", "537(1)(e)", "power", "a justice acting under Part XVIII", "The justice may order in writing in Form 30 that the accused be brought before that justice or another justice for the same territorial division.", ("The appearance is before the time for which the accused was remanded expires.",), deflinks=("CC-2-JUSTICE",)),
 rule("537-1-f", "537(1)(f)", "power", "a justice acting under Part XVIII", "The justice may grant or refuse permission for the prosecutor or their counsel to address the justice in support of the charge through opening, summing up or reply to evidence given on behalf of the accused.", deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR", "CC-2-COUNSEL")),
 rule("537-1-g", "537(1)(g)", "power", "a justice acting under Part XVIII", "The justice may receive evidence on behalf of the prosecutor or accused after hearing any evidence already given on behalf of either.", deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR")),
 rule("537-1-h", "537(1)(h)", "power", "a justice acting under Part XVIII", "The justice may exclude people from access to or continued presence in the inquiry room while preserving access for the prosecutor, accused and their counsel.", ("The justice considers this would best serve the ends of justice.",), deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR", "CC-2-PERSON", "CC-2-COUNSEL")),
 rule("537-1-i", "537(1)(i)", "power", "a justice acting under Part XVIII", "The justice may regulate the course of the inquiry in a way the justice considers desirable, including to promote a fair and expeditious inquiry.", ("The measure is consistent with the Code.", "The measure accords with any admissions or agreement under subsection 536.4(2), or agreement under section 536.5, unless the justice is satisfied that adhering to them would be contrary to the best interests of the administration of justice. The French text refers to the best interests of justice."), (edge("exception", "adherence to 536.4(2) and 536.5 admissions or agreements", "unless the justice is satisfied that to do so would be contrary to the best interests of the administration of justice", "This exception qualifies adherence to agreements, while consistency with the Code still applies."),), ("CC-2-JUSTICE",)),
 rule("537-1-j", "537(1)(j)", "power", "a justice acting under Part XVIII", "The justice may allow the accused to appear by counsel for the part of the inquiry concerned.", ("The prosecutor and the accused consent.", "The part does not involve taking a witness’s evidence."), deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR", "CC-2-COUNSEL")),
 rule("537-1-j.1", "537(1)(j.1)", "power", "a justice acting under Part XVIII", "The justice may permit the accused to be out of court during the whole inquiry or any part of it, on conditions the justice considers appropriate.", ("The accused requests permission to be out of court.",), deflinks=("CC-2-JUSTICE",)),
 rule("537-1.001", "537(1.001)", "duty", "the justice", "The justice must consider the interests of justice when deciding whether to adjourn under paragraph (1)(a). This includes the interests of any victim of the offence in question if related information is readily available. The French text refers to information available to the justice.", ("The justice is deciding whether to adjourn the inquiry under paragraph 537(1)(a).", "The duty came into force on July 18, 2026 and, under section 108 of the Protecting Victims Act, applies to any matter or proceeding ongoing at commencement."), deflinks=("CC-2-JUSTICE", "CC-2-VICTIM")),
 rule("537-1.01", "537(1.01)", "power", "the justice", "For paragraph (1)(i), the justice may limit the inquiry to specific issues and limit the witnesses to be heard on them. The French version specifies limiting the number of witnesses. Application beyond the shared wording is reserved.", ("The justice exercises the inquiry regulation power under paragraph 537(1)(i).",), deflinks=("CC-2-JUSTICE",)),
 rule("537-1.02", "537(1.02)", "duty", "the court", "The court must inform the accused that evidence taken during their absence could still be admissible under section 715 or 715.01. The French reference names both provisions. The rule records the warning and leaves the admissibility determination to the applicable provision.", ("A justice grants a request under paragraph 537(1)(j.1).",), deflinks=("CC-2-JUSTICE",)),
 rule("537-1.1", "537(1.1)", "duty", "a justice acting under Part XVIII", "The justice must order the immediate cessation of the affected part of an examination or cross-examination of a witness.", ("The justice considers that part abusive, too repetitive or otherwise inappropriate. The French text requires cessation without expressly stating immediacy.",), deflinks=("CC-2-JUSTICE",)),
 rule("537-2", "537(2)", "power", "a justice with jurisdiction at the receiving place", "A justice with jurisdiction at the receiving place may continue the hearing. The French version specifies a transfer to another territorial division of the same province. The application of the different formulations where jurisdictions overlap remains reserved.", ("Under paragraph 537(1)(a), the original justice changes the place of hearing within the same province to a place outside a territorial division in which that justice has jurisdiction under the English text, or another territorial division under the French text.",), deflinks=("CC-2-JUSTICE",)),
 rule("538", "538", "applicationGate", "the court applying Part XVIII", "Apply subsections 556(1) and (2) with the modifications the circumstances require.", ("The accused is an organization.",), deflinks=("CC-2-ORGANIZATION",)),
 rule("539-1-PROSECUTOR", "539(1)", "power", "the justice holding the preliminary inquiry", "On the prosecutor's application the justice may order that evidence taken at the inquiry remain unpublished and not broadcast or transmitted in any way until all accused have reached their applicable endpoint. For each accused, the endpoint is discharge or, if ordered to stand trial, the end of their trial.", ("The taking of evidence at the preliminary inquiry has not started.", "The prosecutor applies for the order."), deflinks=("CC-2-JUSTICE", "CC-2-PROSECUTOR")),
 rule("539-1-ACCUSED", "539(1)", "duty", "the justice holding the preliminary inquiry", "On an application by any accused the justice must order that evidence taken at the inquiry remain unpublished and not broadcast or transmitted in any way until all accused have reached their applicable endpoint. For each accused, the endpoint is discharge or, if ordered to stand trial, the end of their trial.", ("The taking of evidence at the preliminary inquiry has not started.", "Any of the accused applies for the order."), deflinks=("CC-2-JUSTICE",)),
 rule("539-2", "539(2)", "duty", "the justice holding the preliminary inquiry", "The justice must inform the accused of the right to apply under subsection (1).", ("The accused is unrepresented by counsel.", "The taking of evidence at the preliminary inquiry has not started."), deflinks=("CC-2-JUSTICE", "CC-2-COUNSEL")),
 rule("539-3", "539(3)", "prohibition", "everyone subject to an order", "Failure to comply with an order under subsection (1) is an offence punishable on summary conviction.", ("An order has been made under subsection 539(1).",), deflinks=("CC-2-PERSON",)),
]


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
        for sections, _ in sources.values():
            node = sections[sn]
            for component in re.findall(r"\(([^)]+)\)", r["provision"][len(sn):]):
                node = find_labelled(node, component)
                if node is None: raise ValueError(f"Missing bilingual provision {r['provision']}")
        sections, parents = sources["en"]
        packet = sections[sn]
        for component in re.findall(r"\(([^)]+)\)", r["provision"][len(sn):]):
            packet = find_labelled(packet, component)
        segments = content_segments(packet)
        if not segments: raise ValueError(f"No operative text for {r['provision']}")
        # Anchor one contiguous run. Do not join around paragraph labels.
        r["quote"] = segments[0]
        for e in r["overrides"]:
            if norm(e["words"]) not in norm(" ".join(packet.itertext())):
                raise ValueError(f"Override quote absent for {r['id']}: {e['words']}")
            e["targetEncoded"] = e["kind"] != "deeming" and e["target"] in provisions
    defs = [provider + ".id" for provider in DEFINITION_PROVIDERS.values()]
    assert all(set(r["defLinks"]) <= DEFINITION_PROVIDERS.keys() for r in DATA)
    lines = ["-- Generated by tools/rules_cc-preliminary-inquiry-preparation.py. Do not edit by hand.",
             "-- Claim #1665; approved child of #1342; scope hash stmt-aa1c5b41.",
             "import CaLaw.Rules.CcAppealsSupremeCourt", "import CaLaw.Rules.CcJuryPriorConvictionsJurisdiction", "import CaLaw.Rules.FoundationsGeneral", "import CaLaw.Rules.CcJuryQualificationsEmpanelling", "", "set_option maxRecDepth 16384", "",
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
              "theorem golden_publication_prosecutor_discretion : rule_CC_539_1_PROSECUTOR.kind = .power := by decide",
              "theorem golden_publication_accused_duty : rule_CC_539_1_ACCUSED.kind = .duty := by decide",
              "theorem golden_absence_warning : rule_CC_537_1_dot_02.kind = .duty := by decide",
              "theorem golden_venue_continuation : rule_CC_537_2.kind = .power := by decide",
              "", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")
    OUT.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [e for r in DATA for e in r["overrides"]]
    print(f"{BLOCK}: {len(DATA)} rules; {len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved, {sum(not e['targetEncoded'] for e in edges)} marked unencoded); {sum(len(r['defLinks']) for r in DATA)} definition links; {sum(len(r['conditions']) for r in DATA)} prose conditions")
    print("all quote, override-words and section checks pass")

if __name__ == "__main__": main()
