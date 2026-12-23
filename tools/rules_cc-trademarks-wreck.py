#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6 (condition lift only)
# Reader: OpenAI Codex GPT-6 (same-family second reading of the lift)
"""Generate the Criminal Code Part X trademark and wreck block from pinned text.
Claim #1789, retained parent #1671, Ref #976, statement stmt-464bad8c.
"""
from pathlib import Path
import hashlib
import json
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent.parent
EN_XML = ROOT / "src-data/laws-lois-xml/eng/acts/C-46.xml"
FR_XML = ROOT / "src-data/laws-lois-xml/fra/lois/C-46.xml"
SECTION_LABELS = ["406", "407", "408", "409", "410", "411", "412", "413", "414", "415"]
root = ET.parse(EN_XML).getroot()
sections = {}
for sec in root.iter("Section"):
    label = sec.findtext("Label")
    if label in SECTION_LABELS and label not in sections:
        sections[label] = sec

def unit(provision):
    import re
    sec = provision.split("(")[0]
    node = sections[sec]
    for label in re.findall(r"\(([^)]+)\)", provision):
        children = [c for c in node if c.findtext("Label") == f"({label})"]
        if not children:
            raise ValueError(provision)
        node = children[0]
    return node

def quote(provision):
    node = unit(provision)
    return " ".join("".join(node.find("Text").itertext()).split())

PERSON = "CC-2-PERSON"
LOCAL = "CC-406-A"
RULES = []
def edge(kind, target, words, note, encoded=False):
    return dict(kind=kind, target=target, targetEncoded=encoded, words=words, note=note)

def add(id, provision, kind, actor, statement, conditions=(), links=(), amounts=(), overrides=(), q=None):
    RULES.append(dict(id="CC-"+id, provision=provision, section=provision.split("(")[0],
        kind=kind, actor=actor, statement=statement, conditions=list(conditions),
        defLinks=list(links), amounts=list(amounts), overrides=list(overrides),
        quote=q or quote(provision), formula=None))

add("406-A","406(a)","definition","the Act",
    "For Part X, a person forges a trademark by making or reproducing it or a mark so nearly resembling it as to be calculated to deceive, without the proprietor's consent.",
    ["The proprietor does not consent.","The person makes or reproduces the trademark or a mark so nearly resembling it as to be calculated to deceive."], [PERSON])
add("406-B","406(b)","definition","the Act",
    "For Part X, a person forges a trademark by falsifying a genuine trademark in any manner.",
    ["A genuine trademark is falsified."], [PERSON])
add("407","407","prohibition","every person",
    "A person commits an offence by forging a trademark with intent to deceive or defraud the public or any person, whether ascertained or not.",
    ["The person forges a trademark.","The person intends to deceive or defraud the public or any person, ascertained or not."], [PERSON,LOCAL,"CC-406-B"])
add("408-A","408(a)","prohibition","every person",
    "A person commits an offence by passing off other wares or services as those ordered or required, with intent to deceive or defraud the public or any person, ascertained or not.",
    ["Other wares or services are passed off as those ordered or required.","The person intends to deceive or defraud the public or any person, ascertained or not."], [PERSON])
add("408-B","408(b)","prohibition","every person",
    "A person commits an offence by using in association with wares or services a description materially false as to kind, quality, quantity, composition, geographical origin, or mode of manufacture, production or performance, with intent to deceive or defraud the public or any person, ascertained or not.",
    ["A description is used in association with wares or services.","It is materially false regarding a listed attribute, origin or mode.","The person intends to deceive or defraud the public or any person, ascertained or not."], [PERSON], q=" ".join(" ".join(unit("408(b)").itertext()).split()).removeprefix("(b) "))
add("409-1","409(1)","prohibition","every person",
    "A person commits an offence by making, possessing or disposing of a die, block, machine or other instrument designed or intended for forging a trademark.",
    ["The person makes, possesses or disposes of the instrument.","The instrument is designed or intended for forging a trademark."], [PERSON,LOCAL,"CC-406-B"])
add("409-2","409(2)","saving","the court",
    "No person may be convicted under section 409 if the person proves good faith in the ordinary course of business or employment.",
    ["The person proves they acted in good faith in the ordinary course of business or employment."], [PERSON],
    overrides=[edge("exception","409(1)","No person shall be convicted","Express proof burden and bar to conviction under section 409.",True)])
add("410-A","410(a)","prohibition","every person",
    "A person commits an offence by defacing, concealing or removing from anything another person's trademark or name without that person's consent, with intent to deceive or defraud.",
    ["The person defaces, conceals or removes the mark or name.","The other person does not consent.","The person intends to deceive or defraud."], [PERSON])
add("410-B","410(b)","prohibition","a manufacturer, dealer, trader or bottler",
    "A manufacturer, dealer, trader or bottler commits an offence by filling a bottle or siphon bearing another person's trademark or name without that person's consent with a beverage, milk, milk by-product or other liquid commodity for sale or traffic, with intent to deceive or defraud.",
    ["The actor is a manufacturer, dealer, trader or bottler.","The marked bottle or siphon is filled with a listed liquid for sale or traffic.","The other person does not consent.","The actor intends to deceive or defraud."], [PERSON])
add("411","411","prohibition","every person",
    "A person commits an offence by selling, exposing or possessing for sale, or advertising for sale, used, reconditioned or remade goods bearing another person's trademark or trade-name without full disclosure of reconditioning, rebuilding or remaking for sale and of the change from original condition.",
    ["The goods have been used, reconditioned or remade and bear another person's trademark or trade-name.","The person sells, exposes, possesses or advertises them for sale.","Full disclosure of both required matters is absent."], [PERSON])
for letter, text, amounts in [
    ("A","On indictment the offence is punishable by imprisonment for up to two years.",[["maximum imprisonment on indictment, years",2,1]]),
    ("B","The offence is punishable on summary conviction.",[])]:
    add("412-1-"+letter,"412(1)("+letter.lower()+")","penalty","the Act",
        "For an offence under sections 407 to 411, "+text[0].lower()+text[1:],
        ["An offence under section 407, 408, 409, 410 or 411 is committed."], amounts=amounts)
add("412-2","412(2)","penalty","the Act",
    "On conviction under sections 407 to 411, anything by means of or in relation to which the offence was committed is forfeited unless the court otherwise orders.",
    ["The person is convicted of an offence under sections 407 to 411.","The thing was used in or related to the offence."], [PERSON],
    overrides=[edge("exception","forfeiture under 412(2)","unless the court otherwise orders","Court may otherwise order.")])
# Section 414 is a rebuttable proof rule. applicationGate is the closest
# available kind; the absence-of-contrary-evidence qualifier is a condition,
# not a statutory fiction or an override of another provision.
add("414","414","applicationGate","the court",
    "In Part X proceedings concerning an alleged offence relating to imported goods, evidence that the goods were shipped to Canada from outside Canada is, absent contrary evidence, proof that the goods were made or produced in the country of shipment.",
    ["The proceedings are under Part X and the alleged offence relates to imported goods.","There is evidence that the goods were shipped to Canada from outside Canada.","There is no evidence to the contrary."],
    )
add("415-A","415(a)","prohibition","every person",
    "A person commits an offence by secreting wreck, defacing or obliterating its marks, disguising or concealing that anything is wreck, or otherwise concealing its character from a person entitled to inquire into it.",
    ["The person engages in one of the listed acts of concealment.","The person from whom the character of wreck is concealed is entitled to inquire into the wreck."], [PERSON])
add("415-B","415(b)","prohibition","every person",
    "A person commits an offence by knowingly receiving wreck from someone other than its owner or a receiver of wreck and failing to inform the receiver of wreck within 48 hours thereafter.",
    ["The person receives wreck knowing it is wreck.","The source is neither its owner nor a receiver of wreck.","The person does not inform the receiver within 48 hours after receipt."], [PERSON], amounts=[["deadline to inform receiver of wreck, hours",48,1]])
add("415-C","415(c)","prohibition","every person",
    "A person commits an offence by offering wreck for sale or otherwise dealing with it, knowing it is wreck and lacking lawful authority to sell or deal with it.",
    ["The person offers wreck for sale or otherwise deals with it.","The person knows it is wreck and lacks lawful authority to sell or deal with it."], [PERSON],
    overrides=[edge("exception","sale or dealing under 415(c)","not having a lawful authority","Lawful authority excludes this route.")])
add("415-D","415(d)","prohibition","every person",
    "A person commits an offence by knowingly keeping wreck without lawful authority for longer than reasonably necessary to deliver it to the receiver of wreck.",
    ["The person knowingly possesses wreck without lawful authority to keep it.","Possession exceeds the time reasonably necessary to deliver it to the receiver."], [PERSON],
    overrides=[edge("exception","keeping under 415(d)","without lawful authority to keep it","Lawful authority excludes this route.")])
add("415-E","415(e)","prohibition","every person",
    "A person commits an offence by boarding a wrecked, stranded or distressed vessel against the master's will unless the person is a receiver of wreck or acts under a receiver's orders.",
    ["The vessel is wrecked, stranded or in distress.","The person boards against the master's will.","The person is neither a receiver nor acting under a receiver's orders."], [PERSON],
    overrides=[edge("exception","boarding under 415(e)","unless he is a receiver of wreck or a person acting under orders of a receiver of wreck","Exception for the receiver and persons acting under the receiver's orders.")])
for letter, statement, amounts in [
    ("F","An offence under 415(a) to (e) is indictable and punishable by imprisonment for up to two years.",[["maximum imprisonment on indictment, years",2,1]]),
    ("G","An offence under 415(a) to (e) is punishable on summary conviction.",[])]:
    add("415-"+letter,"415("+letter.lower()+")","penalty","the Act",statement,
        ["An offence under paragraph 415(a), (b), (c), (d) or (e) is committed."], amounts=amounts)

# One group per required element, with spaces separating alternative facts.
intent = ["intendDeceivePublicOrPerson intendDefraudPublicOrPerson"]
marked = ["anotherTrademark anotherName", "withoutOtherConsent", "intendDeceive intendDefraud"]
GATES = {
    "reproduceMark": ["withoutProprietorConsent", "makeMark reproduceMark", "sameMark deceptivelySimilar"],
    "falsifyMark": ["falsifyGenuineMark"],
    "forgeMark": ["forgedUnder406"] + intent,
    "passOff": ["passOffOtherWaresAsRequested passOffOtherServicesAsRequested"] + intent,
    "falseDescription": [
        "descriptionWithWares descriptionWithServices", "materiallyFalse",
        "kind quality quantity composition geographicalOrigin manufactureMode productionMode performanceMode",
    ] + intent,
    "instrument": ["makeInstrument possessInstrument disposeInstrument", "designedForForgery intendedForForgery"],
    "goodFaith": ["provedGoodFaith", "provedOrdinaryBusiness provedOrdinaryEmployment"],
    "removeMark": marked + ["deface conceal removeMark"],
    "fillBottle": marked + [
        "manufacturer dealer trader bottler", "fillBottle fillSiphon",
        "beverage milk milkByProduct otherLiquidCommodity", "forSale forTraffic"],
    "usedGoods": ["used reconditioned remade", "anotherTrademark anotherTradeName",
                  "sell exposeForSale possessForSale advertiseForSale",
                  "incompleteDisclosureOfWork incompleteDisclosureOfChange"],
    "trademarkOffence": ["committed407 committed408 committed409 committed410 committed411"],
    "forfeiture": ["convicted407 convicted408 convicted409 convicted410 convicted411",
                   "usedForOffence relatedToOffence"],
    "importedGoods": ["partXProceeding", "allegationRelatesToImportedGoods",
                      "evidenceShippedToCanadaFromAbroad", "noContraryEvidence"],
    "conceal": ["secretWreck defaceMarks obliterateMarks disguiseCharacter concealCharacter otherConcealment",
                "concealedFromEntitledInquirer"],
    "receive": ["receivedWreck", "knowsWreck", "sourceNotOwner", "sourceNotReceiver", "lateNotice"],
    "deal": ["offerWreckForSale otherwiseDeal", "knowsWreck", "withoutAuthorityToDeal"],
    "retain": ["possessWreck", "knowsWreck", "withoutAuthorityToKeep", "beyondReasonableDeliveryTime"],
    "board": ["wrecked stranded inDistress", "boardAgainstMastersWill", "notReceiver", "notUnderReceiverOrders"],
    "wreckOffence": ["committed415a committed415b committed415c committed415d committed415e"],
}
BINDINGS = {
    "406-A": "reproduceMark", "406-B": "falsifyMark", "407": "forgeMark",
    "408-A": "passOff", "408-B": "falseDescription", "409-1": "instrument",
    "409-2": "goodFaith", "410-A": "removeMark", "410-B": "fillBottle",
    "411": "usedGoods", "412-1-A": "trademarkOffence", "412-1-B": "trademarkOffence",
    "412-2": "forfeiture", "414": "importedGoods", "415-A": "conceal",
    "415-B": "receive", "415-C": "deal", "415-D": "retain", "415-E": "board",
    "415-F": "wreckOffence", "415-G": "wreckOffence",
}
if {"CC-" + k for k in BINDINGS} != {r["id"] for r in RULES if r["conditions"]}:
    raise ValueError("Update trademarkWreck gates for changed rule ids")
for rule in RULES:
    rule["trademarkWreckCond"] = BINDINGS[rule["id"][3:]]


def typed_logic():
    lines = [
        "/-- Established facts about a single incident. Offence findings are independent",
        "    inputs for penalties. Section 409(2) is a saving from conviction. -/",
        "inductive TrademarkWreckFact where",
    ]
    facts = dict.fromkeys(f for groups in GATES.values() for g in groups for f in g.split())
    lines.extend("  | " + f for f in facts if f != "lateNotice")
    lines += ["  | unreportedFor (seconds : Nat)"]
    lines += ["  deriving BEq, Repr", "",
        "/-- Duration up to the first report, or elapsed time if still unreported. -/",
        "def missedDeadline (facts : List TrademarkWreckFact) : Bool :=",
        "  facts.any fun f => match f with",
        "    | .unreportedFor seconds => decide (seconds > 48 * 3600)",
        "    | _ => false", "",
        "def matchesTrademarkWreck (facts : List TrademarkWreckFact) : TrademarkWreckCond → Bool"]
    for name, groups in GATES.items():
        lines.append(f"  | .{name} =>")
        lines.append("      " + " &&\n      ".join(
            "(" + " || ".join(("missedDeadline facts" if f == "lateNotice" else "facts.contains ." + f) for f in g.split()) + ")" for g in groups))
    lines += ["", "def evalTrademarkWreck (r : Rule) (facts : List TrademarkWreckFact) : Bool :=",
              "  r.trademarkWreckCond.any (matchesTrademarkWreck facts)", "",
              "theorem all_conditions_lifted : rules.all (fun r => r.trademarkWreckCond.isSome) = true := by decide", ""]
    for r in RULES:
        name = lean_name(r["id"])
        groups = GATES[r["trademarkWreckCond"]]
        witness = [".unreportedFor 172801" if group == "lateNotice" else "." + group.split()[0] for group in groups]
        lines += [f"theorem {name}_applies :",
                  f"    evalTrademarkWreck {name} [{', '.join(witness)}] = true := by decide",
                  f"theorem {name}_missing_element :",
                  f"    evalTrademarkWreck {name} [{', '.join(witness[:-1])}] = false := by decide", ""]
    lines.extend("""
theorem timely_at_48_hours :
    evalTrademarkWreck rule_CC_415_B [.receivedWreck, .knowsWreck, .sourceNotOwner,
      .sourceNotReceiver, .unreportedFor 172800] = false := by decide

def instrumentWithoutSaving (facts : List TrademarkWreckFact) : Bool :=
  evalTrademarkWreck rule_CC_409_1 facts && !evalTrademarkWreck rule_CC_409_2 facts

theorem ordinary_business_saving :
    instrumentWithoutSaving [.possessInstrument, .intendedForForgery, .provedGoodFaith,
      .provedOrdinaryBusiness] = false := by decide

def defaultForfeiture (facts : List TrademarkWreckFact) (courtOrdersOtherwise : Bool) : Bool :=
  evalTrademarkWreck rule_CC_412_2 facts && !courtOrdersOtherwise

theorem court_can_displace_forfeiture :
    defaultForfeiture [.convicted411, .relatedToOffence] true = false := by decide
""".splitlines())
    return lines


EXPECTED_EN_SHA256 = "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"
EXPECTED_FR_SHA256 = "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"

def verify_source_pins():
    for path, expected in [(EN_XML,EXPECTED_EN_SHA256),(FR_XML,EXPECTED_FR_SHA256)]:
        raw = path.read_bytes().replace(b"\r\n", b"\n")
        assert hashlib.sha256(raw).hexdigest() == expected, path
    bodies = {s: " ".join(" ".join(" ".join(c.itertext()).split()) for c in node
        if c.tag not in ("HistoricalNote","MarginalNote","Label")) for s,node in sections.items()}
    for rule in RULES:
        body = bodies[rule["section"]]
        assert rule["quote"] in body, (rule["id"],rule["quote"])
        for ov in rule["overrides"]:
            assert ov["words"] in body, (rule["id"],ov["words"])


DEFINITION_PROVIDER_REFS = ["CcAppealsSupremeCourt.rule_CC_2_PERSON.id", "rule_CC_406_A.id", "rule_CC_406_B.id"]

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
        "-- Generated by tools/rules_cc-trademarks-wreck.py. Do not edit by hand.",
        "-- Criminal Code Part X, ss. 406-415 (pinned XML 2026-07-18 / current-date 2026-07-21;",
        "-- EN LF sha256:acfbc183b0281f0e; FR LF sha256:b55a7f16c667b5fb).",
        "-- Claim #1789 (Ref #1671, Ref #976), statement hash stmt-464bad8c.",
        "import CaLaw.Rules",
        "import CaLaw.Rules.CcAppealsSupremeCourt",
        "",
        "set_option maxRecDepth 16384",
        "",
        "namespace CaLaw.Rules.CcTrademarksWreck",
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
        lines.append(f"    trademarkWreckCond := some .{r['trademarkWreckCond']},")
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

    lines.append("theorem good_faith_saving :")
    lines.append('  edgeExists rules "CC-409-2" "409(1)" .exception = true := by decide')
    lines.append("theorem wreck_boarding_exception :")
    lines.append('  edgeExists rules "CC-415-E" "boarding under 415(e)" .exception = true := by decide')
    lines.append("theorem trademark_definition_linked :")
    lines.append('  rule_CC_407.defLinks.contains rule_CC_406_A.id = true := by decide')
    lines.extend(typed_logic())
    lines.append("end CaLaw.Rules.CcTrademarksWreck")
    lines.append("")
    return "\n".join(lines)

def main():
    verify_source_pins()
    out = ROOT / "CaLaw/Rules/CcTrademarksWreck.lean"
    out.write_text(build_lean(), encoding="utf-8", newline="\n")
    keys = ["id","provision","section","kind","actor","statement","conditions","overrides","quote","defLinks","amounts","formula","trademarkWreckCond"]
    dest = ROOT / "results/cc-trademarks-wreck-rules.json"
    dest.write_text(json.dumps([{k:r[k] for k in keys} for r in RULES],indent=2,ensure_ascii=False)+"\n",encoding="utf-8",newline="\n")
    print(f"cc-trademarks-wreck: {len(RULES)} rules; pinned sources and quotes verified")

if __name__ == "__main__":
    main()
