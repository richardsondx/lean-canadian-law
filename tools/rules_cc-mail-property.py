#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6
# Independent bilingual reviews recorded in verifications/cc-mail-property/.
"""Criminal Code ss. 345 and 356, claim #1822, parent #976.
Statement hash stmt-6f9f8b01. Both sections are in the approved supplemental
partition. The section 356 branches retain their shared offence chapeau.
The theft completion rule in s. 322(2) and person definition in s. 2 are
linked to their existing providers. The substantive theft rule in s. 322(1),
robbery in s. 343, and the meanings of mail and post under other enactments
remain referenced. The s. 2 terms “steal” and “indictment” have no encoded
providers. Fraudulently and intent are case-law terms. No typed
formula applies. Prose conditions are marked debt under Design Plan v2.
Run python3 tools/rules_cc-mail-property.py to render and check.
"""

import html
import hashlib
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcMailProperty.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-mail-property-rules.json")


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

DEBT = " Prose conditions marked debt (Design Plan v2)."
BREAK = ["CC-321-BREAK"]
PLACE = ["CC-348-3"]


LIFTED = {
    'CC-345': 'stopConveyance',
    'CC-356-1': 'section356Offence',
    'CC-356-1-A-I': 'stealPostalItem',
    'CC-356-1-A-II': 'stealMailContainer',
    'CC-356-1-A-III': 'stealCanadaPostKey',
    'CC-356-1-A1': 'keyWithIntent',
    'CC-356-1-B': 'knowingPossession',
    'CC-356-1-C': 'fraudulentRedirection',
    'CC-356-2': 'valueNeedNotBeProved',
    'CC-356-3-A': 'section356Offence',
    'CC-356-3-B': 'section356Offence',
}


DATA = [
    R('CC-345', '345', '345', 'penalty', 'the person',
      'A person who stops a mail conveyance with intent to rob or search it is guilty of an indictable offence and liable to imprisonment for life.',
      ['The person stops a mail conveyance with intent to rob or search it.'],
      'Every one who stops a mail conveyance with intent to rob or search it is guilty of an indictable offence and liable to imprisonment for life.',
      amounts=[], defLinks=['CC-2-PERSON']),
    R('CC-356-1', '356(1)', '356', 'prohibition', 'the person',
      'Subsection 356(1) creates offences for stealing specified mail-related items, making, possessing or using a copy of a key suited to a Canada Post Corporation lock or a key suited to obtaining access to a mail receptacle or device with intent to commit a paragraph (a) offence (French wording may attach “copy” to both key types), knowingly possessing items connected to an offence under paragraph (a) or (a.1), and fraudulent redirection of mail.',
      ['One of the acts in paragraphs (a), (a.1), (b) or (c) is committed.'],
      'Everyone commits an offence who',
      amounts=[], defLinks=['CC-2-PERSON']),
    R('CC-356-1-A-I', '356(1)(a)(i)', '356', 'prohibition', 'the person',
      'A person commits an offence by stealing anything sent by post after deposit at a post office and before delivery, or after delivery but before possession by the addressee or a person reasonably considered authorized by the addressee to receive mail.',
      ['The person steals the item.', 'The item was sent by post and is within either statutory period.'],
      'anything sent by post, after it is deposited at a post office and before it is delivered, or after it is delivered but before it is in the possession of the addressee or of a person who may reasonably be considered to be authorized by the addressee to receive mail,',
      amounts=[], defLinks=['CC-2-PERSON', 'CC-322-2']),
    R('CC-356-1-A-II', '356(1)(a)(ii)', '356', 'prohibition', 'the person',
      'A person commits an offence by stealing a bag, sack, other container or covering in which mail is conveyed, whether or not it contains mail.',
      ['The person steals the item.', 'The stolen item is a bag, sack, other container or covering in which mail is conveyed.'],
      'a bag, sack or other container or covering in which mail is conveyed, whether or not it contains mail, or',
      amounts=[], defLinks=['CC-2-PERSON', 'CC-322-2']),
    R('CC-356-1-A-III', '356(1)(a)(iii)', '356', 'prohibition', 'the person',
      'A person commits an offence by stealing a key suited to a lock adopted for use by the Canada Post Corporation.',
      ['The person steals the item.', 'The stolen key is suited to a lock adopted for use by the Canada Post Corporation.'],
      'a key suited to a lock adopted for use by the Canada Post Corporation;',
      amounts=[], defLinks=['CC-2-PERSON', 'CC-322-2']),
    R('CC-356-1-A1', '356(1)(a.1)', '356', 'prohibition', 'the person',
      'A person commits an offence by making, possessing or using a copy of a key suited to a lock adopted for use by the Canada Post Corporation or a key suited to obtaining access to a mail receptacle or device, with intent to commit a paragraph (a) offence. The French wording may attach “copy” to both key types.',
      ['The person makes, possesses or uses a copy of a key suited to a Canada Post Corporation lock or a key suited to obtaining access to a mail receptacle or device.', 'The person intends to commit an offence under paragraph (a).'],
      'with intent to commit an offence under paragraph (a), makes, possesses or uses a copy of a key suited to a lock adopted for use by the Canada Post Corporation, or a key suited to obtaining access to a receptacle or device provided for the receipt of mail;',
      amounts=[], defLinks=['CC-2-PERSON']),
    R('CC-356-1-B', '356(1)(b)', '356', 'prohibition', 'the person',
      'A person commits an offence by possessing anything they know was used to commit an offence under paragraph (a) or (a.1), or anything in respect of which they know such an offence was committed.',
      ['The person possesses the item.', 'The person knows it was used to commit an offence under paragraph (a) or (a.1), or knows such an offence was committed in respect of it.'],
      'has in their possession anything that they know has been used to commit an offence under paragraph (a) or (a.1) or anything in respect of which they know that such an offence has been committed; or',
      amounts=[], defLinks=['CC-2-PERSON']),
    R('CC-356-1-C', '356(1)(c)', '356', 'prohibition', 'the person',
      'A person commits an offence by fraudulently redirecting or causing the redirection of anything sent by post.',
      ['The item was sent by post.', 'The person fraudulently redirects it or causes it to be redirected.'],
      'fraudulently redirects, or causes to be redirected, anything sent by post.',
      amounts=[], defLinks=['CC-2-PERSON']),
    R('CC-356-2', '356(2)', '356', 'exemption', 'the prosecution',
      'In proceedings under section 356, the prosecution need not allege in the indictment or prove at trial that the item in respect of which the offence was committed had any value.',
      ['The proceedings are for an offence under section 356.'],
      'In proceedings for an offence under this section it is not necessary to allege in the indictment or to prove on the trial that anything in respect of which the offence was committed had any value.',
      amounts=[], defLinks=[]),
    R('CC-356-3-A', '356(3)(a)', '356', 'penalty', 'the convicted person',
      'A person committing an offence under subsection 356(1) is guilty of an indictable offence and liable to imprisonment for a term of at most 10 years.',
      ['The person commits an offence under subsection 356(1).'],
      'is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years; or',
      amounts=[('maximum imprisonment, years', 10, 1)], defLinks=['CC-2-PERSON']),
    R('CC-356-3-B', '356(3)(b)', '356', 'penalty', 'the convicted person',
      'A person committing an offence under subsection 356(1) is guilty of an offence punishable on summary conviction.',
      ['The person commits an offence under subsection 356(1).'],
      'is guilty of an offence punishable on summary conviction.',
      amounts=[], defLinks=['CC-2-PERSON']),
]
COMBOS = []
GOLDEN = [
    ('mail_conveyance', 'rule_CC_345.kind = .penalty'),
    ('mail_contents', 'rule_CC_356_1_A_II.kind = .prohibition'),
    ('knowing_possession', 'rule_CC_356_1_B.kind = .prohibition'),
    ('indictable', 'rule_CC_356_3_A.kind = .penalty'),
]

NUMBER_WORDS = {2: "two", 5: "five", 6: "six", 7: "seven", 10: "ten"}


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
        "-- Generated by tools/rules_cc-mail-property.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Criminal Code (C-46): rules block cc-mail-property "
        "(ss. 345 and 356)."
    )
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.CcMailProperty")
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
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"]
        )
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}],")
        lines.append(f"    mailPropertyCond := some .{r['mailPropertyCond']} }}")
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
    lines.extend("""private def postalTheft : MailPropertyCase :=
  { stealsItem := true, itemSentByPost := true, custodyStage := .depositedBeforeDelivery }

example : MailPropertyCond.eval { stopsMailConveyance := true } .english .stopConveyance = false := by decide
example : MailPropertyCond.eval { stopsMailConveyance := true, intendsToSearchConveyance := true }
    .english .stopConveyance = true := by decide
example : MailPropertyCond.eval postalTheft .english .stealPostalItem = true := by decide
example : MailPropertyCond.eval { postalTheft with custodyStage := .deliveredBeforeReceipt }
    .english .stealPostalItem = true := by decide
example : MailPropertyCond.eval { postalTheft with custodyStage := .beforeDeposit }
    .english .stealPostalItem = false := by decide
example : MailPropertyCond.eval { postalTheft with custodyStage := .receivedByAddresseeOrAuthorizedPerson }
    .english .stealPostalItem = false := by decide
example : MailPropertyCond.eval { stealsItem := true, isMailConveyingContainerOrCovering := true }
    .english .stealMailContainer = true := by decide
example : MailPropertyCond.eval { isMailConveyingContainerOrCovering := true }
    .english .stealMailContainer = false := by decide
example : MailPropertyCond.eval { stealsItem := true, isKeySuitedToCanadaPostLock := true }
    .english .stealCanadaPostKey = true := by decide
example : MailPropertyCond.eval { stealsItem := true, isKeySuitedToMailReceptacleOrDevice := true }
    .english .stealCanadaPostKey = false := by decide

private def originalReceptacleKey : MailPropertyCase :=
  { makesPossessesOrUsesKey := true, intendsParagraphAOffence := true
    isKeySuitedToMailReceptacleOrDevice := true }

example : MailPropertyCond.eval originalReceptacleKey .english .keyWithIntent = true := by decide
example : MailPropertyCond.eval originalReceptacleKey .french .keyWithIntent = false := by decide
example : MailPropertyCond.eval { originalReceptacleKey with keyIsCopy := true }
    .french .keyWithIntent = true := by decide
example : MailPropertyCond.eval { originalReceptacleKey with intendsParagraphAOffence := false }
    .english .keyWithIntent = false := by decide
example : rule_CC_356_1.mailPropertyCond.any
    (MailPropertyCond.eval originalReceptacleKey .french) = false := by decide
example : rule_CC_356_3_A.mailPropertyCond.any
    (MailPropertyCond.eval originalReceptacleKey .english) = true := by decide
example : rule_CC_356_3_B.mailPropertyCond.any
    (MailPropertyCond.eval originalReceptacleKey .french) = false := by decide
example : MailPropertyCond.eval { possessesItem := true, knowsItemUsedInParagraphAOrA1Offence := true }
    .english .knowingPossession = true := by decide
example : MailPropertyCond.eval
    { possessesItem := true, knowsParagraphAOrA1OffenceCommittedInRespectOfItem := true }
    .english .knowingPossession = true := by decide
example : MailPropertyCond.eval { possessesItem := true } .english .knowingPossession = false := by decide
example : MailPropertyCond.eval { itemSentByPost := true, fraudulentlyCausesRedirectionOfItem := true }
    .english .fraudulentRedirection = true := by decide
example : MailPropertyCond.eval { fraudulentlyRedirectsItem := true }
    .english .fraudulentRedirection = false := by decide
example : MailPropertyCond.eval { proceedingsUnderSection356 := true }
    .english .valueNeedNotBeProved = true := by decide
example : MailPropertyCond.eval {} .english .valueNeedNotBeProved = false := by decide
""".splitlines())
    lines.append("")
    lines.append("end CaLaw.Rules.CcMailProperty")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    return len(lines)


def main():
    source_hashes = {
        "eng/acts/C-46.xml": "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
        "fra/lois/C-46.xml": "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
    }
    for rel, expected in source_hashes.items():
        actual = hashlib.sha256(open(os.path.join(ROOT, "src-data", "laws-lois-xml", rel), "rb").read()).hexdigest()
        if actual != expected:
            raise ValueError(f"source digest mismatch for {rel}: {actual}")
    cache = json.load(open(CACHE))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body" and s["label"] in {"345", "356"}]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    texts = {k: re.sub(r" +([,;:.])", r"\1", v) for k, v in texts.items()}
    rules = [dict(rule, mailPropertyCond=LIFTED[rule["id"]]) for rule in DATA]
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    lean_names = [
        "rule_" + r["id"].replace("-", "_").replace(".", "_") for r in rules
    ]
    if len(lean_names) != len(set(lean_names)):
        failures.append("duplicate generated Lean rule names")
    definition_ids = ["CC-2-PERSON", "CC-322-2"]
    provisions = {r["provision"] for r in rules}
    if {r["section"] for r in rules} != {"345", "356"}:
        failures.append("incorrect scope")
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
        for a in r["amounts"]:
            # Every recorded amount is a whole number. Its label ends with the
            # unit as the statute prints it, after the last comma (for
            # example "..., years"), and the number followed by that unit
            # must appear verbatim in the rule's quote, in figures or, where
            # the statute spells it out ("five years"), in words.
            unit = a[0].rsplit(", ", 1)[-1]
            printed = f"{a[1]:,} " + unit
            forms = [printed]
            if a[1] in NUMBER_WORDS:
                forms.append(NUMBER_WORDS[a[1]] + " " + unit)
            if a[2] != 1 or not any(f in r["quote"] for f in forms):
                failures.append(
                    f"{r['id']}: amount {a[0]!r} ({a[1]}/{a[2]}) is not "
                    f"printed in the quote as {printed!r}"
                )
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    golden_cases = [
        {"id": "mail_stop", "facts": "A person stops a mail conveyance with intent to search it.", "expected": "Section 345 makes the offence indictable with life imprisonment.", "rules": ["CC-345"]},
        {"id": "mail_in_transit", "facts": "An item is stolen after delivery but before it reaches the addressee or an authorized recipient.", "expected": "Subparagraph 356(1)(a)(i) includes this period.", "rules": ["CC-356-1-A-I"]},
        {"id": "empty_container", "facts": "A mail container is stolen while empty.", "expected": "Subparagraph 356(1)(a)(ii) does not require it to contain mail.", "rules": ["CC-356-1-A-II"]},
        {"id": "known_used_item", "facts": "A person possesses an item knowing it was used to commit an offence under paragraph (a).", "expected": "Paragraph 356(1)(b) applies.", "rules": ["CC-356-1-B"]},
        {"id": "value_proof", "facts": "The prosecution under section 356 has no proof of value.", "expected": "Subsection 356(2) does not require allegation or proof of value.", "rules": ["CC-356-2"]},
    ]
    with open(os.path.join(ROOT, "results", "cc-mail-property-golden.json"), "w", encoding="utf-8") as f:
        json.dump(golden_cases, f, indent=2, ensure_ascii=False)
        f.write("\n")
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(
        1 for r in rules for o in r["overrides"] if o["targetEncoded"]
    )
    unencoded_edges = total_edges - encoded_edges
    print(
        f"{CHAPTER} cc-mail-property: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, "
        f"{unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"rendered CcMailProperty.lean"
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
