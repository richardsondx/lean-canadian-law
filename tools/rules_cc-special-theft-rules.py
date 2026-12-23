#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6 (condition lift only)
# Reader: OpenAI Codex GPT-6 (same-family second reading of the lift)
"""Criminal Code specialized theft and related offences (claim #1139).

Statement hash: stmt-6f9f8b01. Source: C-46.xml EN/FR. Section 329 is
repealed and subsection 326(2) is repealed. Conditional rules retain their prose and add
typed local gates. Section 325 states an applicability comparison,
rather than a formula that calculates the amount of a remedy.
"""
# Drafter: OpenAI Codex (GPT-6)
# Reader: separate OpenAI Codex (GPT-6), English and French.
import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcSpecialTheftRules.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-special-theft-rules-rules.json")


def E(kind, target, words, note=""):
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
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def T(suffix, provision, kind, actor, statement, quote, *conditions, overrides=(), amounts=(), links=()):
    return R("CC-" + suffix, provision, provision.split("(")[0], kind, actor,
             statement, conditions, quote, overrides=overrides, amounts=amounts, defLinks=links)

PERSON = "every person"
THEFT = "fraudulently, maliciously, or without colour of right"
DEVICE = "CC-327-4"
DATA = [
    T("323-1", "323(1)", "definition", "the Act",
      "The owner is deemed to have a special property or interest in the oysters and oyster brood.",
      "that person shall be deemed to have a special property or interest in them",
      "The oysters and brood are in oyster beds, layings or fisheries that belong to the person.",
      "The beds, layings or fisheries are sufficiently marked out or known as the person's property.",
      overrides=[E("deeming", "special property or interest in oysters and oyster brood", "shall be deemed to have a special property or interest in them")]),
    T("323-2", "323(2)", "applicationGate", "the court assessing the indictment",
      "An indictment is sufficient if it describes an oyster bed, laying or fishery by name or otherwise, without specifying a particular territorial division.",
      "An indictment is sufficient if it describes an oyster bed, laying or fishery by name or in any other way, without stating that it is situated in a particular territorial division",
      "The indictment describes the bed, laying or fishery by name or otherwise."),
    T("324", "324", "prohibition", "the bailee",
      "A bailee steals a lawfully seized thing by wilfully failing to produce and deliver it in accordance with the obligation.",
      "steals it if he does not produce and deliver it in accordance with his obligation",
      "At the time of the failure, the thing is under lawful seizure by a peace or public officer in the execution of official duties.",
      "Law or agreement requires the bailee to produce and deliver it to that officer or another person entitled to it at the specified time and place or on demand.",
      "The bailee fails to produce and deliver accordingly through a wilful act or omission.",
      ),
    T("324-EX", "324", "exemption", "the bailee",
      "The failure to produce and deliver is outside section 324 if it did not result from the bailee’s wilful act or omission.",
      "but he does not steal it if his failure to produce and deliver it is not the result of a wilful act or omission by him",
      "The failure to produce and deliver does not result from a wilful act or omission by the bailee.",
      overrides=[E("exception", "324", "but he does not steal it if his failure to produce and deliver it is not the result of a wilful act or omission by him")]),
    T("325", "325", "exemption", "a factor or agent",
      "The factor or agent commits no theft by pledging or giving a lien on the entrusted goods or title documents if the secured amount does not exceed the amount then due from the principal plus the amount of any bill of exchange accepted for or on behalf of the principal.",
      "if the pledge or lien is for an amount that does not exceed the sum of",
      "The goods or title documents are entrusted for sale or any other purpose.",
      "The pledge or lien amount is at most the amount due at the pledge or lien plus the amount of any qualifying bill of exchange."),
    T("326-1-A", "326(1)(a)", "prohibition", PERSON,
      "Abstracting, consuming or using electricity or gas, or causing it to be wasted or diverted, is theft when done fraudulently, maliciously or without colour of right.",
      "abstracts, consumes or uses electricity or gas or causes it to be wasted or diverted",
      THEFT, "The person abstracts, consumes or uses electricity or gas, or causes it to be wasted or diverted."),
    T("326-1-B", "326(1)(b)", "prohibition", PERSON,
      "Using a telecommunication facility or obtaining a telecommunication service is theft when done fraudulently, maliciously or without colour of right.",
      "uses any telecommunication facility or obtains any telecommunication service",
      THEFT, "The person uses a telecommunication facility or obtains a telecommunication service."),
    T("327-1", "327(1)", "prohibition", PERSON,
      "Without lawful excuse, dealing in a device by any listed act is a hybrid offence when the device is primarily designed or adapted for unpaid telecommunication use or service and the person knows it was used or is intended for that purpose.",
      "knowing that the device has been used or is intended to be used for that purpose",
      "No lawful excuse.",
      "The person makes, possesses, sells, offers for sale, imports, obtains for use, distributes or makes available the device.",
      "The device is designed or adapted primarily to use a telecommunication facility or obtain a telecommunication service without paying a lawful charge.",
      "The person knows that the device has been used or is intended for that purpose.", links=[DEVICE]),
    T("327-1-A", "327(1)(a)", "penalty", "the convicted person",
      "On the indictment route, imprisonment may be for up to two years.",
      "guilty of an indictable offence and liable to imprisonment for a term of not more than two years",
      "The subsection (1) offence is prosecuted by indictment.", amounts=[["years",2,1]]),
    T("327-1-B", "327(1)(b)", "penalty", "the convicted person",
      "The subsection (1) offence is also punishable on summary conviction.",
      "guilty of an offence punishable on summary conviction", "The subsection (1) offence is prosecuted summarily."),
    T("327-2-FORFEIT", "327(2)", "power", "the court",
      "A qualifying device may be ordered forfeited to the Crown in addition to any punishment imposed. For the commission limb, English connects the offence to the device, while French refers to the device by means of which it was committed. Both separately cover possession constituting the offence.",
      "may be ordered forfeited to Her Majesty",
      "Conviction under subsection 327(1) or paragraph 326(1)(b).",
      "The offence was committed in relation to the device or possession of it constituted the offence.",
      links=[DEVICE]),
    T("327-2-DISPOSE", "327(2)", "power", "the Attorney General",
      "The Attorney General may direct disposition of the forfeited device.",
      "may be disposed of as the Attorney General directs", "The device has been ordered forfeited.", links=[DEVICE]),
    T("327-3", "327(3)", "prohibition", "the court",
      "The court cannot order forfeiture of the facilities or equipment used to commit a subsection (1) offence if they are owned by a person providing telecommunications service to the public or form part of that provider’s service or system. In either case the provider must not be a party to the offence.",
      "No order for forfeiture is to be made",
      "The subsection (1) offence was committed by means of the facilities or equipment.",
      "A person providing a telecommunication service to the public owns them or they form part of that provider’s service or system.",
      "That provider was not a party to the offence.",
      overrides=[E("exception", "327(2)", "No order for forfeiture is to be made")]),
    T("327-4", "327(4)", "definition", "the Act",
      "For section 327, device includes a component and a computer program within subsection 342.1(2).",
      "computer program within the meaning of subsection 342.1(2)"),
    T("328", "328", "applicationGate", "the accused",
      "The listed relationships do not bar a theft conviction. The chapeau names circumstances rather than an overridden provision. The French text refers to an organizational agent in paragraph (e), where English refers to representatives.",
      "A person may be convicted of theft notwithstanding",
      "The alleged theft is by owner from a person with special property or interest, by a person with special property or interest from owner, by lessee from reversioner, by one joint owner, tenant in common or partner from other interested persons, or by organizational representatives from the organization."),
    T("330-1", "330(1)", "prohibition", PERSON,
      "A receiver commits theft by fraudulently failing to account for or pay the received thing, its proceeds or the relevant part as required by the terms of receipt.",
      "fraudulently fails to account for or pay it or the proceeds of it or the part of the proceeds of it accordingly",
      "The receiver took the thing on terms requiring accounting or payment to the source or another person.",
      "The receiver fraudulently fails to account or pay as required."),
    T("330-2", "330(2)", "definition", "the Act",
      "A proper debtor-creditor entry is sufficient accounting for the item entered and no fraudulent conversion of the item thereby accounted for is deemed to occur.",
      "a sufficient accounting therefor, and no fraudulent conversion",
      "Subsection (1) otherwise applies.",
      "The terms require the thing, proceeds or part to be entered in a debtor-creditor account between the receiver and the person entitled to accounting or payment, who must rely solely on the receiver's debtor liability.",
      "The receiver makes the proper entry for that thing, proceeds or part.",
      overrides=[E("exception", "330(1)", "is a sufficient accounting therefor"), E("deeming", "absence of fraudulent conversion for the accounted item", "no fraudulent conversion of the thing or the proceeds or part of the proceeds of it thereby accounted for shall be deemed to have taken place")]),
    T("331", "331", "prohibition", PERSON,
      "An entrusted attorney commits theft by fraudulently disposing of all or part of the property or fraudulently diverting all or part of the proceeds to a purpose outside the entrustment.",
      "to a purpose other than that for which he was entrusted by the power of attorney",
      "The person is entrusted alone or jointly with a power of attorney to sell, mortgage, pledge or otherwise dispose of real or personal property.",
      "The person fraudulently disposes of the property or a part, or fraudulently converts proceeds or a part to a purpose outside the entrustment."),
    T("332-1", "332(1)", "prohibition", PERSON,
      "A receiver commits theft by fraudulently applying the directed money or proceeds to another purpose or paying another person contrary to the direction.",
      "fraudulently and contrary to the direction applies to any other purpose or pays to any other person",
      "Alone or jointly, the person receives money, valuable security or a power of attorney to sell real or personal property.",
      "The direction governs all or part of the money, or all or part of the proceeds of the security or property, and specifies a purpose or payee.",
      "The person fraudulently departs from that purpose or payee and uses or pays the money, proceeds or a part."),
    T("332-2", "332(2)", "applicationGate", "the receiver",
      "Section 332 does not apply to the qualifying debtor-creditor arrangement unless the direction is in writing.",
      "unless the direction is in writing",
      "The receiver and transferor deal on terms under which all money paid to the receiver would, absent the direction, be properly accounted for in a debtor-creditor account between them.",
      "The direction is not in writing.",
      overrides=[E("exception", "332(1)", "This section does not apply", "The words this section reach the offence in subsection (1). A written direction displaces the exclusion.")]),
    T("333", "333", "exemption", PERSON,
      "Taking a specimen of ore or mineral for exploration or scientific investigation alone is not theft under these land conditions.",
      "No person commits theft by reason only that he takes",
      "The person takes a specimen of ore or mineral for exploration or scientific investigation.",
      "The land is unenclosed and is not occupied or worked as a mine, quarry or digging."),
]
# Each witness exercises the generated field, including the two sides of
# the applicable boundary. Positional arguments follow SpecialTheftCase.
GATES = {
    "323-1": ("oysterInterest", "oysters 101", "oysters 100"),
    "323-2": ("indictmentDescription", "indictment 01", "indictment 00"),
    "324": ("baileeTheft", "bailee 1111", "bailee 1110"),
    "324-EX": ("nonWilfulFailure", "bailee 1110", "bailee 1111"),
    "325": ("agentLimit", "agentSecurity 1 125 100 25", "agentSecurity 1 126 100 25"),
    "326-1-A": ("energy", "utility 0010100", "utility 0000100"),
    "326-1-B": ("telecom", "utility 0100001", "utility 0100100"),
    "327-1": ("deviceDealing", "device 01101", "device 11101"),
    "327-1-A": ("indictable", "prosecution327 1", "prosecution327 0"),
    "327-1-B": ("summary", "prosecution327 0", "prosecution327 1"),
    "327-2-FORFEIT": ("forfeiture", "forfeiture 01010000", "forfeiture 01000000"),
    "327-2-DISPOSE": ("disposition", "disposition 1", "disposition 0"),
    "327-3": ("providerProtection", "forfeiture 10101010", "forfeiture 10101011"),
    "328": ("relationshipNoBar", "relationship 00001", "relationship 00000"),
    "330-1": ("accountingFailure", "receipt 11000", "receipt 10000"),
    "330-2": ("sufficientAccounting", "receipt 11111", "receipt 11101"),
    "331": ("attorneyMisuse", "attorney 101", "attorney 001"),
    "332-1": ("directedFunds", "direction 1010110", "direction 1001010"),
    "332-2": ("unwrittenException", "direction 1010110", "direction 1010111"),
    "333": ("specimen", "mineral 101000", "mineral 101001"),
}


def witness(case):
    ctor, flags, *amounts = case.split()
    return "(." + " ".join([ctor, *[{"1": "true", "0": "false"}[b] for b in flags], *amounts]) + ")"


COMBOS = [
    ("CC-327-3", "327(2)", "exception"),
    ("CC-330-2", "330(1)", "exception"),
    ("CC-332-2", "332(1)", "exception"),
]
GOLDEN = [
    ("forfeiture_limitation_is_prohibition", "rule_CC_327_3.kind = .prohibition"),
    ("direction_exception_targets_theft", 'edgeExists rules "CC-332-2" "332(1)" .exception = true'),
    ("device_definition_used_in_offence", 'rule_CC_327_1.defLinks = ["CC-327-4"]'),
]
NUMBER_WORDS = {2: "two"}


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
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
    lines = [
        "-- Generated by tools/rules_cc-special-theft-rules.py from its encoded rule data. Do not edit by hand.",
        "-- Criminal Code (C-46): specialized theft and related offences (ss. 323–333).",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        "namespace CaLaw.Rules.CcSpecialTheftRules",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in labels)}]",
        "",
        f"def definitionIds : List String := [{', '.join(lean_str(x) for x in definition_ids)}]",
        "",
    ]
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
                    f"      {{ kind := .{o['kind']}, target := {lean_str(o['target'])}, "
                    f"targetEncoded := {'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, note := {lean_str(o['note'])} }},"
                )
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append("    formula := none,")
        amts = ", ".join(f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        if gate := r.get("specialTheftCond"):
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    specialTheftCond := some .{gate} }}")
        else:
            lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels rules = true := by decide")
    lines.append("theorem provisions_match_sections : provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true := by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules = true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide")
    for i, (rid, target, kind) in enumerate(COMBOS):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules "
            f"{lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )
    lines.append("")
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.extend([
        "def applies (r : Rule) (c : SpecialTheftCase) : Bool :=",
        "  r.specialTheftCond.any (SpecialTheftCond.eval c)",
        "",
        "theorem conditional_coverage :",
        "    (rules.filter (fun r => r.specialTheftCond.isSome)).map Rule.id =",
        "    (rules.filter (fun r => !r.conditions.isEmpty)).map Rule.id := by decide",
        "",
    ])
    for suffix, (gate, yes, no) in GATES.items():
        rule = "rule_CC_" + suffix.replace("-", "_")
        lines.extend([
            f"theorem {gate}_boundary :",
            f"    applies {rule} {witness(yes)} = true ∧",
            f"    applies {rule} {witness(no)} = false := by decide",
            "",
        ])
    lines.append("end CaLaw.Rules.CcSpecialTheftRules")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    cache = json.load(open(CACHE))
    inst = {i["chapter"]: i for i in cache["en-acts"]}[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    rules = DATA
    if {"CC-" + key for key in GATES} != {r["id"] for r in rules if r["conditions"]}:
        raise ValueError("Expected one gate for each conditional rule")
    for r in rules:
        if r["conditions"]:
            r["specialTheftCond"] = GATES[r["id"][3:]][0]
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer")
        text = texts.get(r["section"], "")
        if r["quote"] not in text:
            failures.append(f"{r['id']}: quote not verbatim in s. {r['section']}")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words not verbatim in s. {r['section']}")
            o["targetEncoded"] = o["kind"] != "deeming" and o["target"] in provisions
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: bad defLink {link}")
        for a in r["amounts"]:
            unit = a[0].rsplit(", ", 1)[-1]
            forms = [f"{a[1]:,} {unit}"]
            if a[1] in NUMBER_WORDS:
                forms.append(NUMBER_WORDS[a[1]] + " " + unit)
            if a[2] != 1 or not any(f in r["quote"] for f in forms):
                failures.append(f"{r['id']}: amount {a} not in quote")
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    enc = sum(1 for r in rules for o in r["overrides"] if o["targetEncoded"])
    print(
        f"{CHAPTER} cc-special-theft-rules: {len(rules)} rules, {total_edges} override edges "
        f"({enc} encoded, {total_edges - enc} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, rendered CcSpecialTheftRules.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print("all quote, override-words, section, and defLink checks pass")


if __name__ == "__main__":
    main()
