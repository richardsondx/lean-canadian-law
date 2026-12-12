#!/usr/bin/env python3
# Drafter: Google Gemini (Gemini 4 Hydrogen High)
# Reader: Google Gemini (Gemini Pro, blind bilingual second reading)
"""Rules block cc-homicide-causation: Criminal Code (C-46), Part VIII
homicide and causation provisions, ss. 222 to 228 (homicide, culpable
and non-culpable homicide, when a child becomes a human being and injury
before or during birth, death that might have been prevented, death from
treatment of injury, acceleration of death, medical assistance in dying
exemptions and s. 14 gate, and killing by influence on the mind), split
from cc-offences-person per Steward's decision on claim issue #180.

Statement hash: stmt-fc509f1b. Claim issue: #180.

No provision in ss. 222 to 228 computes a numeric amount or sets a
threshold; no rule carries a typed formula. Prose conditions in
`conditions` (17 conditions across 14 rules) are recorded as marked debt
under Design Plan v2 until Stage 4a Criminal Code domain structures
(Accused, ActusReus, MensRea) land.

Marked gaps (definition closure = 13 terms: 6 encoded in-block, 7 named
external/case-law gaps):
  - Encoded in-block (6): homicide (s. 222(1)), culpable homicide
    (ss. 222(4)-(5)), human being (s. 223(1)), medical assistance in dying
    (s. 227(5) -> s. 241.1), medical practitioner (s. 227(5) -> s. 241.1),
    nurse practitioner (s. 227(5) -> s. 241.1).
  - Named external/case-law gaps (7): person / every one / Act / offence /
    act or omission (s. 2 / ordinary meaning; cc-foundations), child
    (s. 214 definition repealed by 2002, c. 13, s. 9), criminal negligence
    (s. 219; proposed cc-duties-negligence), s. 14 consent to death
    (cc-foundations), ss. 241.1 and 241.2 MAID definitions and eligibility
    (proposed cc-maid-suicide-organs), murder / manslaughter / infanticide
    (ss. 229, 233, 234; proposed cc-murder-manslaughter), bodily injury
    (ss. 225-226, distinct from s. 2 bodily harm), and case-law doctrines
    (causation threshold for "directly or indirectly", objective
    dangerousness of "unlawful act", "dangerous nature", "good faith",
    and "reasonable but mistaken belief"). Uses pilot-cc's s. 21 ("party
    to") by reference without duplicating it.

This tool is the checker and renderer. It checks sections, verbatim
quotes, override words, definition links, and renders
CaLaw/Rules/HomicideCausation.lean and
results/cc-homicide-causation-rules.json.

Run: python3 tools/rules_cc-homicide-causation.py
Then: lake env lean CaLaw/Rules/HomicideCausation.lean
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "HomicideCausation.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-homicide-causation-rules.json")


def E(kind, target, words, note=""):
    """An override edge; targetEncoded is computed by main()."""
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


def R(id, provision, section, kind, actor, statement, conditions, quote,
      overrides=(), amounts=(), defLinks=()):
    return {
        "id": id,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "formula": None,
        "amounts": [list(a) for a in amounts],
        "defLinks": list(defLinks),
    }


DATA = [
    # ---------------- s. 222: Homicide ----------------
    R(
        "CC-222-1",
        "222(1)",
        "222",
        "definition",
        "the Act",
        "A person commits homicide when, directly or indirectly, by any "
        "means, the person causes the death of a human being. External gaps: "
        "'person' (s. 2, cc-foundations) and case-law causation thresholds "
        "('directly or indirectly'). Prose conditions marked debt (Design Plan v2).",
        ["directly or indirectly, by any means, causes the death of a human being"],
        "A person commits homicide when, directly or indirectly, by any "
        "means, he causes the death of a human being.",
        defLinks=["CC-223-1"],
    ),
    R(
        "CC-222-2",
        "222(2)",
        "222",
        "definition",
        "the Act",
        "Homicide is classified as either culpable or not culpable.",
        [],
        "Homicide is culpable or not culpable.",
        defLinks=["CC-222-1"],
    ),
    R(
        "CC-222-3",
        "222(3)",
        "222",
        "definition",
        "the Act",
        "Homicide that is not culpable is not an offence (scope boundary "
        "excluding non-culpable homicide from criminal offence status). "
        "Prose conditions marked debt (Design Plan v2).",
        ["the homicide is not culpable"],
        "Homicide that is not culpable is not an offence.",
        defLinks=["CC-222-1", "CC-222-2", "CC-222-4", "CC-222-5"],
    ),
    R(
        "CC-222-4",
        "222(4)",
        "222",
        "definition",
        "the Act",
        "Culpable homicide is murder, manslaughter, or infanticide. External "
        "gaps: murder, manslaughter, and infanticide (ss. 229, 233, 234; "
        "proposed cc-murder-manslaughter).",
        [],
        "Culpable homicide is murder or manslaughter or infanticide.",
        defLinks=["CC-222-1", "CC-222-5"],
    ),
    R(
        "CC-222-5",
        "222(5)",
        "222",
        "definition",
        "the Act",
        "A person commits culpable homicide when causing the death of a human "
        "being by (a) an unlawful act, (b) criminal negligence, (c) causing "
        "that human being, by threats or fear of violence or by deception, to "
        "do anything that causes their death, or (d) wilfully frightening that "
        "human being, in the case of a child or sick person. External gaps: "
        "'criminal negligence' (s. 219, proposed cc-duties-negligence), "
        "'child' (s. 214 definition repealed), and case-law 'unlawful act' "
        "objective dangerousness. Prose conditions marked debt (Design Plan v2).",
        [
            "causes the death of a human being by any of: (a) an unlawful act; "
            "(b) criminal negligence; (c) causing that human being, by threats "
            "or fear of violence or by deception, to do anything that causes "
            "their death; or (d) wilfully frightening that human being, in the "
            "case of a child or sick person"
        ],
        "A person commits culpable homicide when he causes the death of a "
        "human being, (a) by means of an unlawful act; (b) by criminal "
        "negligence; (c) by causing that human being, by threats or fear of "
        "violence or by deception, to do anything that causes his death; or "
        "(d) by wilfully frightening that human being, in the case of a child "
        "or sick person.",
        defLinks=["CC-222-1", "CC-223-1"],
    ),
    R(
        "CC-222-6",
        "222(6)",
        "222",
        "definition",
        "the Act",
        "Notwithstanding anything in section 222, a person does not commit "
        "homicide within the meaning of the Criminal Code by reason only of "
        "causing the death of a human being by procuring, by false evidence, "
        "the conviction and death of that human being by sentence of the law. "
        "Bilingual divergence (R. v. Daoust contestable point): EN reads "
        "\"by false evidence\" (covering fabricated evidence generally), "
        "whereas FR reads \"par de faux témoignages\" (false "
        "testimony only, narrower and wholly encompassed by EN under Daoust "
        "Step 1); EN is provisionally encoded with both texts marked "
        "pending Layer 6 adjudication. Prose conditions marked debt (Design Plan v2).",
        [
            "by reason only that the person causes the death of a human being "
            "by procuring, by false evidence [EN text provisionally encoded; "
            "FR reads \"par de faux témoignages\" (false testimony — narrower "
            "shared meaning under R. v. Daoust Step 1), marked contestable "
            "pending Layer 6 adjudication], the conviction and death of that "
            "human being by sentence of the law"
        ],
        "Notwithstanding anything in this section, a person does not commit "
        "homicide within the meaning of this Act by reason only that he "
        "causes the death of a human being by procuring, by false evidence, "
        "the conviction and death of that human being by sentence of the law.",
        overrides=[
            E(
                "notwithstanding",
                "222(1)",
                "Notwithstanding anything in this section",
                "Overrides s. 222 broadly ('anything in this section'); "
                "ss. 222(1) and 222(5) are the operative homicide-committing "
                "provisions in the section, while ss. 222(2)-(4) are "
                "classification rules.",
            ),
            E(
                "notwithstanding",
                "222(5)",
                "Notwithstanding anything in this section",
            ),
        ],
        defLinks=["CC-222-1", "CC-223-1"],
    ),
    # ---------------- s. 223: Human being and pre-birth injury ----------------
    R(
        "CC-223-1",
        "223(1)",
        "223",
        "definition",
        "the Act",
        "A child becomes a human being within the meaning of the Criminal "
        "Code when it has completely proceeded, in a living state, from the "
        "body of its mother, whether or not it has breathed, has an "
        "independent circulation, or the navel string is severed. External "
        "gap: 'child' (s. 214 definition repealed). Prose conditions marked debt (Design Plan v2).",
        [
            "the child has completely proceeded, in a living state, from the "
            "body of its mother (whether or not it has breathed, has an "
            "independent circulation, or the navel string is severed)"
        ],
        "A child becomes a human being within the meaning of this Act when "
        "it has completely proceeded, in a living state, from the body of its "
        "mother, whether or not (a) it has breathed; (b) it has an "
        "independent circulation; or (c) the navel string is severed.",
    ),
    R(
        "CC-223-2",
        "223(2)",
        "223",
        "definition",
        "the Act",
        "A person commits homicide when causing injury to a child before or "
        "during its birth as a result of which the child dies after becoming "
        "a human being. External gap: 'child' (s. 214 definition repealed). "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "the person causes injury to a child before or during its birth",
            "as a result of that injury, the child dies after becoming a human being",
        ],
        "A person commits homicide when he causes injury to a child before "
        "or during its birth as a result of which the child dies after "
        "becoming a human being.",
        defLinks=["CC-222-1", "CC-223-1"],
    ),
    # ---------------- ss. 224-226: Causation rules ----------------
    R(
        "CC-224",
        "224",
        "224",
        "definition",
        "the Act",
        "Where a person, by an act or omission, does anything that results in "
        "the death of a human being, the person causes that death "
        "notwithstanding that death from that cause might have been "
        "prevented by resorting to proper means. External gap: 'act or "
        "omission' (not defined in s. 2). Prose conditions marked debt (Design Plan v2).",
        [
            "the person, by an act or omission, does anything that results in "
            "the death of a human being"
        ],
        "Where a person, by an act or omission, does any thing that results "
        "in the death of a human being, he causes the death of that human "
        "being notwithstanding that death from that cause might have been "
        "prevented by resorting to proper means.",
        overrides=[
            E(
                "notwithstanding",
                "preventability of death by resorting to proper means",
                "notwithstanding that death from that cause might have been "
                "prevented by resorting to proper means",
                "Fact-based notwithstanding edge (not a provision override): "
                "preventability by proper means does not break legal causation.",
            )
        ],
        defLinks=["CC-223-1"],
    ),
    R(
        "CC-225",
        "225",
        "225",
        "definition",
        "the Act",
        "Where a person causes to a human being a bodily injury that is of "
        "itself of a dangerous nature and from which death results, the "
        "person causes that death notwithstanding that the immediate cause of "
        "death is proper or improper treatment applied in good faith. "
        "External gaps: 'bodily injury' (distinct from s. 2 'bodily harm') "
        "and case-law standards for 'dangerous nature' and 'good faith'. "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "the person causes to a human being a bodily injury that is of "
            "itself of a dangerous nature",
            "death results from that bodily injury",
        ],
        "Where a person causes to a human being a bodily injury that is of "
        "itself of a dangerous nature and from which death results, he "
        "causes the death of that human being notwithstanding that the "
        "immediate cause of death is proper or improper treatment that is "
        "applied in good faith.",
        overrides=[
            E(
                "notwithstanding",
                "proper or improper treatment applied in good faith as "
                "immediate cause of death",
                "notwithstanding that the immediate cause of death is proper "
                "or improper treatment that is applied in good faith",
                "Fact-based notwithstanding edge (not a provision override): "
                "good-faith proper or improper treatment as immediate cause "
                "does not break legal causation.",
            )
        ],
        defLinks=["CC-223-1"],
    ),
    R(
        "CC-226",
        "226",
        "226",
        "definition",
        "the Act",
        "Where a person causes to a human being a bodily injury that results "
        "in death, the person causes that death notwithstanding that the "
        "effect of the bodily injury is only to accelerate death from a "
        "disease or disorder arising from some other cause. External gaps: "
        "'bodily injury' and case-law causation threshold. "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "the person causes to a human being a bodily injury that results in death"
        ],
        "Where a person causes to a human being a bodily injury that results "
        "in death, he causes the death of that human being notwithstanding "
        "that the effect of the bodily injury is only to accelerate his "
        "death from a disease or disorder arising from some other cause.",
        overrides=[
            E(
                "notwithstanding",
                "acceleration of death from another disease or disorder",
                "notwithstanding that the effect of the bodily injury is only "
                "to accelerate his death from a disease or disorder arising "
                "from some other cause",
                "Fact-based notwithstanding edge (not a provision override): "
                "merely accelerating death from an independent disease or "
                "disorder does not break legal causation.",
            )
        ],
        defLinks=["CC-223-1"],
    ),
    # ---------------- s. 227: MAID exemptions and s. 14 gate ----------------
    R(
        "CC-227-1",
        "227(1)",
        "227",
        "exemption",
        "a medical practitioner or nurse practitioner",
        "No medical practitioner or nurse practitioner commits culpable "
        "homicide if they provide a person with medical assistance in dying "
        "in accordance with section 241.2. External gap: s. 241.2 eligibility "
        "and safeguards (proposed cc-maid-suicide-organs). "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "provides a person with medical assistance in dying in accordance "
            "with section 241.2"
        ],
        "No medical practitioner or nurse practitioner commits culpable "
        "homicide if they provide a person with medical assistance in dying "
        "in accordance with section 241.2.",
        defLinks=[
            "CC-222-4",
            "CC-222-5",
            "CC-227-5-MAID",
            "CC-227-5-MP",
            "CC-227-5-NP",
        ],
    ),
    R(
        "CC-227-2",
        "227(2)",
        "227",
        "exemption",
        "a person aiding a medical practitioner or nurse practitioner",
        "No person is a party to culpable homicide if they do anything for "
        "the purpose of aiding a medical practitioner or nurse practitioner "
        "to provide a person with medical assistance in dying in accordance "
        "with section 241.2. Uses 'party to' (s. 21, pilot-cc); external gap: "
        "s. 241.2 (proposed cc-maid-suicide-organs). "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "does anything for the purpose of aiding a medical practitioner or "
            "nurse practitioner to provide a person with medical assistance "
            "in dying in accordance with section 241.2"
        ],
        "No person is a party to culpable homicide if they do anything for "
        "the purpose of aiding a medical practitioner or nurse practitioner "
        "to provide a person with medical assistance in dying in accordance "
        "with section 241.2.",
        defLinks=[
            "CC-222-4",
            "CC-222-5",
            "CC-227-5-MAID",
            "CC-227-5-MP",
            "CC-227-5-NP",
        ],
    ),
    R(
        "CC-227-3",
        "227(3)",
        "227",
        "definition",
        "the Act",
        "For greater certainty, the exemption in subsection 227(1) or 227(2) "
        "applies even if the person invoking it has a reasonable but mistaken "
        "belief about any fact that is an element of the exemption. External "
        "gap: case-law standard for 'reasonable but mistaken belief'. "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "the subsection 227(1) or 227(2) exemption is invoked, even if the "
            "person invoking it has a reasonable but mistaken belief about any "
            "fact that is an element of the exemption"
        ],
        "For greater certainty, the exemption set out in subsection (1) or "
        "(2) applies even if the person invoking it has a reasonable but "
        "mistaken belief about any fact that is an element of the exemption.",
        overrides=[
            E(
                "forGreaterCertainty",
                "227(1)",
                "For greater certainty, the exemption set out in subsection "
                "(1) or (2) applies",
                "Clarifies that the s. 227(1) and s. 227(2) exemptions "
                "apply even under a reasonable but mistaken belief of fact.",
            ),
            E(
                "forGreaterCertainty",
                "227(2)",
                "For greater certainty, the exemption set out in subsection "
                "(1) or (2) applies",
            ),
        ],
    ),
    R(
        "CC-227-4",
        "227(4)",
        "227",
        "applicationGate",
        "the Act",
        "Section 14 (consent to death, outside this block in cc-foundations) "
        "does not apply with respect to a person who consents to have death "
        "inflicted on them by means of medical assistance in dying provided "
        "in accordance with section 241.2 (outside this block, proposed "
        "cc-maid-suicide-organs). Prose conditions marked debt (Design Plan v2).",
        [
            "the person consents to have death inflicted on them by means of "
            "medical assistance in dying provided in accordance with section 241.2"
        ],
        "Section 14 does not apply with respect to a person who consents to "
        "have death inflicted on them by means of medical assistance in dying "
        "provided in accordance with section 241.2.",
        overrides=[
            E(
                "exception",
                "14",
                "Section 14 does not apply",
                "Application gate disapplying s. 14's prohibition on consenting "
                "to death for MAID provided under s. 241.2; s. 14 is outside "
                "this slice (cc-foundations).",
            )
        ],
        defLinks=["CC-227-5-MAID"],
    ),
    R(
        "CC-227-5-MAID",
        "227(5)",
        "227",
        "definition",
        "the Act",
        "In section 227, 'medical assistance in dying' has the same meaning "
        "as in section 241.1 (outside this block, proposed "
        "cc-maid-suicide-organs).",
        [],
        "In this section, medical assistance in dying , medical practitioner "
        "and nurse practitioner have the same meanings as in section 241.1.",
    ),
    R(
        "CC-227-5-MP",
        "227(5)",
        "227",
        "definition",
        "the Act",
        "In section 227, 'medical practitioner' has the same meaning as in "
        "section 241.1 (outside this block, proposed cc-maid-suicide-organs).",
        [],
        "In this section, medical assistance in dying , medical practitioner "
        "and nurse practitioner have the same meanings as in section 241.1.",
    ),
    R(
        "CC-227-5-NP",
        "227(5)",
        "227",
        "definition",
        "the Act",
        "In section 227, 'nurse practitioner' has the same meaning as in "
        "section 241.1 (outside this block, proposed cc-maid-suicide-organs).",
        [],
        "In this section, medical assistance in dying , medical practitioner "
        "and nurse practitioner have the same meanings as in section 241.1.",
    ),
    # ---------------- s. 228: Killing by influence on the mind ----------------
    R(
        "CC-228",
        "228",
        "228",
        "exemption",
        "a person causing the death of a human being by influence on the mind "
        "alone or by a disorder or disease resulting from influence on the "
        "mind alone",
        "No person commits culpable homicide where causing the death of a "
        "human being (a) by any influence on the mind alone, or (b) by any "
        "disorder or disease resulting from influence on the mind alone, "
        "except that section 228 does not apply where a person causes the "
        "death of a child or sick person by wilfully frightening them "
        "(preserving s. 222(5)(d)). External gap: 'child' (s. 214 repealed). "
        "Prose conditions marked debt (Design Plan v2).",
        [
            "causes the death of a human being either (a) by any influence on "
            "the mind alone, or (b) by any disorder or disease resulting from "
            "influence on the mind alone",
            "unless the person causes the death of a child or sick person by "
            "wilfully frightening them",
        ],
        "No person commits culpable homicide where he causes the death of a "
        "human being (a) by any influence on the mind alone, or (b) by any "
        "disorder or disease resulting from influence on the mind alone, but "
        "this section does not apply where a person causes the death of a "
        "child or sick person by wilfully frightening him.",
        overrides=[
            E(
                "exception",
                "228",
                "but this section does not apply where a person causes the "
                "death of a child or sick person by wilfully frightening him",
                "One quoted proviso carries both exception edges: (1) internal "
                "carve-out disapplying s. 228's exemption when the death of a "
                "child or sick person is caused by wilfully frightening them; "
                "(2) saving (recorded as an exception edge per docs/rule-shape.md) "
                "preserving culpable homicide liability under s. 222(5)(d) "
                "(CC-222-5, provision '222(5)').",
            ),
            E(
                "exception",
                "222(5)",
                "but this section does not apply where a person causes the "
                "death of a child or sick person by wilfully frightening him",
            ),
        ],
        defLinks=["CC-222-4", "CC-222-5", "CC-223-1"],
    ),
]


KINDS = {
    "duty",
    "prohibition",
    "permission",
    "power",
    "definition",
    "penalty",
    "exemption",
    "applicationGate",
    "saving",
}
OKINDS = {
    "subjectTo",
    "notwithstanding",
    "forGreaterCertainty",
    "exception",
    "deeming",
}

# Edge-existence combination theorems (rule id, target, kind).
COMBOS = [
    ("CC-222-6", "222(1)", "notwithstanding"),
    ("CC-222-6", "222(5)", "notwithstanding"),
    ("CC-227-3", "227(1)", "forGreaterCertainty"),
    ("CC-227-3", "227(2)", "forGreaterCertainty"),
    ("CC-227-4", "14", "exception"),
    ("CC-228", "228", "exception"),
    ("CC-228", "222(5)", "exception"),
]

# Pre-drafting golden cases fixed from XML (no typed formulas in ss. 222-228).
GOLDEN = [
    (
        "golden_222_6_false_evidence_execution",
        '(rule_CC_222_6.kind == .definition && '
        'edgeExists rules "CC-222-6" "222(1)" .notwithstanding && '
        'edgeExists rules "CC-222-6" "222(5)" .notwithstanding) = true',
    ),
    (
        "golden_227_maid_exemptions_and_s14_gate",
        '(rule_CC_227_1.kind == .exemption && '
        'rule_CC_227_2.kind == .exemption && '
        'rule_CC_227_3.kind == .definition && '
        'rule_CC_227_4.kind == .applicationGate && '
        'edgeExists rules "CC-227-3" "227(1)" .forGreaterCertainty && '
        'edgeExists rules "CC-227-3" "227(2)" .forGreaterCertainty && '
        'edgeExists rules "CC-227-4" "14" .exception) = true',
    ),
    (
        "golden_228_mind_influence_carveout",
        '(rule_CC_228.kind == .exemption && '
        'edgeExists rules "CC-228" "228" .exception && '
        'edgeExists rules "CC-228" "222(5)" .exception && '
        'rule_CC_228.defLinks.contains "CC-222-5") = true',
    ),
    (
        "golden_223_to_226_causation_closure",
        '(rule_CC_223_2.defLinks.contains "CC-222-1" && '
        'rule_CC_223_2.defLinks.contains "CC-223-1" && '
        'rule_CC_224.kind == .definition && '
        'rule_CC_225.kind == .definition && '
        'rule_CC_226.kind == .definition) = true',
    ),
]


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
    """First Section element per label, in document order (the
    body section; schedules come later in the file)."""
    xml = open(path, encoding="utf-8").read()
    out = {}
    for m in re.finditer(r"<Section [^>]*>(.*?)</Section>", xml, re.S):
        body = m.group(1)
        lm = re.search(r"<Label>([^<]+)</Label>", body)
        if lm:
            label = lm.group(1).strip()
            if label not in out:
                out[label] = strip_tags(body)
    return out


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append(
        "-- Generated by tools/rules_cc-homicide-causation.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Criminal Code (C-46): rules block cc-homicide-causation "
        "(ss. 222 to 228)."
    )
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.HomicideCausation")
    lines.append("")
    lines.append("open CaLaw.Rules")
    lines.append("")
    lines.append(
        f"def sectionLabels : List String := "
        f"[{', '.join(lean_str(x) for x in labels)}]"
    )
    lines.append("")
    lines.append(
        f"def definitionIds : List String := "
        f"[{', '.join(lean_str(x) for x in definition_ids)}]"
    )
    lines.append("")
    names = []
    for r in rules:
        name = "rule_" + r["id"].replace("-", "_").replace(".", "_")
        names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['section'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        lines.append(f"    conditions := [{conds}],")
        if r["overrides"]:
            lines.append("    overrides := [")
            for o in r["overrides"]:
                lines.append(
                    f"      {{ kind := .{o['kind']}, "
                    f"target := {lean_str(o['target'])}, "
                    f"targetEncoded := "
                    f"{'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, "
                    f"note := {lean_str(o['note'])} }},"
                )
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append("    formula := none,")
        lines.append("    amounts := [],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append(
        "theorem sections_exist : sectionsExist sectionLabels rules = true "
        ":= by decide"
    )
    lines.append(
        "theorem provisions_match_sections : provisionsMatchSections rules "
        "= true := by decide"
    )
    lines.append(
        "theorem quotes_present : quotesPresent rules = true := by decide"
    )
    lines.append(
        "theorem overrides_resolve : overridesResolve rules = true "
        ":= by decide"
    )
    lines.append(
        "theorem def_links_resolve : defLinksResolve definitionIds rules "
        "= true := by decide"
    )
    for i, (rid, target, kind) in enumerate(COMBOS):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules "
            f"{lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )
    lines.append("")
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append("end CaLaw.Rules.HomicideCausation")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    return len(lines)


def main():
    cache = json.load(open(CACHE))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    lean_names = [
        "rule_" + r["id"].replace("-", "_").replace(".", "_") for r in rules
    ]
    if len(lean_names) != len(set(lean_names)):
        failures.append("duplicate generated Lean rule names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(
                f"{r['id']}: section {r['section']} not in the "
                f"structural layer for {CHAPTER}"
            )
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if r["quote"] not in text:
            failures.append(
                f"{r['id']}: quote is not a verbatim substring of "
                f"s. {r['section']} text"
            )
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(
                    f"{r['id']}: override words for target {o['target']} "
                    f"not a verbatim substring of s. {r['section']} text"
                )
            o["targetEncoded"] = (
                o["kind"] != "deeming" and o["target"] in provisions
            )
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(
                    f"{r['id']}: defLink {link} is not an encoded "
                    f"definition rule"
                )
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(
        1 for r in rules for o in r["overrides"] if o["targetEncoded"]
    )
    unencoded_edges = total_edges - encoded_edges
    print(
        f"{CHAPTER} cc-homicide-causation: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, "
        f"{unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"rendered HomicideCausation.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print(
        "all quote, override-words, section, and defLink checks pass"
    )


if __name__ == "__main__":
    main()
