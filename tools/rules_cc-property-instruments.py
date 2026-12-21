#!/usr/bin/env python3
# Drafter: Grok Bot
# Independent bilingual reading recorded in verifications/cc-property-instruments/.
"""Criminal Code Part IX, ss. 351-353.1 (Property instruments).
Claim #1826, parent #976 (statement hash stmt-6f9f8b01).
Supplemental Part IX partition approved on #976 (first supplemental child #1817).

Covers four live sections:
- s. 351: Possession of break-in instrument (s. 351(1)) and disguise with intent
  (s. 351(2)), each a hybrid offence punishable by up to 10 years on indictment
  or on summary conviction.
- s. 352: Possession of instruments for breaking into coin-operated or currency
  exchange devices (hybrid, up to 2 years on indictment). Bilingual note: EN
  covers knowledge that the instrument "has been used or is or was intended to
  be used", whereas FR ("a été utilisé ou est destiné à être utilisé") omits
  past intention ("was intended").
- s. 353: Automobile master keys — unlicensed sale/offer/advertising (s. 353(1)(a))
  and purchase/possession (s. 353(1)(b)) (hybrid, up to 2 years on indictment);
  police officer exception (s. 353(1.1)); provincial Attorney General powers over
  licence terms/conditions (s. 353(2)) and fees (s. 353(2.1)); seller record-
  keeping and peace-officer inspection duties (s. 353(3)(a)-(b)); summary offence
  for non-compliance (s. 353(4)); local definitions of "automobile master key"
  and "licence" (s. 353(5)).
- s. 353.1: Tampering with vehicle identification number (s. 353.1(1)), local
  definition of "vehicle identification number" / "numéro d'identification"
  (s. 353.1(2)), maintenance/repair/legitimate-work exception (s. 353.1(3)),
  and hybrid punishment up to 5 years on indictment (s. 353.1(4)).

External encoded definitions linked:
- CC-2-PERSON (s. 2: every one / person)
- CC-2-AG (s. 2: Attorney General, cc-foundations-general)
- CC-2-PO (s. 2: peace officer, cc-assaults)
- CC-4-3 (s. 4(3): possession, cc-foundations-general)
- CC-321-BREAK (s. 321: break in Part IX, cc-theft-robbery)
- CC-348-3 (s. 348(3): place for ss. 348 and 351, cc-theft-robbery)

Named external definition gaps (not yet encoded in Criminal Code blocks):
- "motor vehicle" (Criminal Code s. 2)
- general summary conviction penalty ceiling (Criminal Code s. 787)

Prose conditions are marked debt under Design Plan v2. No typed formulas apply.
Run python3 tools/rules_cc-property-instruments.py to render and check.
"""

import hashlib
import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcPropertyInstruments.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-property-instruments-rules.json")
GOLDEN_OUT = os.path.join(ROOT, "results", "cc-property-instruments-golden.json")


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

NUMBER_WORDS = {2: "two", 5: "five", 6: "six", 7: "seven", 10: "ten"}

DATA = [
    # --- Section 351 ---
    R(
        "CC-351-1",
        "351(1)",
        "351",
        "prohibition",
        "every person",
        "Possessing, without lawful excuse, any instrument suitable for breaking into any place, motor vehicle, vault or safe while knowing that the instrument has been used or is intended to be used for that purpose is an offence.",
        [
            "The person has in their possession an instrument suitable for the purpose of breaking into any place, motor vehicle, vault or safe.",
            "The person knows that the instrument has been used or is intended to be used for that purpose.",
            "The person acts without lawful excuse.",
        ],
        "Every person who, without lawful excuse, has in their possession any instrument suitable for the purpose of breaking into any place, motor vehicle, vault or safe knowing that the instrument has been used or is intended to be used for that purpose,",
        defLinks=["CC-2-PERSON", "CC-4-3", "CC-321-BREAK", "CC-348-3"],
    ),
    R(
        "CC-351-1-a",
        "351(1)(a)",
        "351",
        "penalty",
        "the Act",
        "An offence under subsection 351(1) is an indictable offence carrying a maximum term of imprisonment not exceeding ten years.",
        [
            "An offence under subsection 351(1) is committed.",
            "The Crown proceeds by indictment.",
        ],
        "is guilty of an indictable offence and liable to imprisonment for a term not exceeding ten years; or",
        amounts=[("maximum imprisonment, years", 10, 1)],
    ),
    R(
        "CC-351-1-b",
        "351(1)(b)",
        "351",
        "penalty",
        "the Act",
        "An offence under subsection 351(1) is punishable on summary conviction.",
        [
            "An offence under subsection 351(1) is committed.",
            "The Crown proceeds by summary conviction.",
        ],
        "is guilty of an offence punishable on summary conviction.",
    ),
    R(
        "CC-351-2",
        "351(2)",
        "351",
        "prohibition",
        "every person",
        "Having one's face masked or coloured or being otherwise disguised with intent to commit an indictable offence is an offence.",
        [
            "The person has their face masked or coloured or is otherwise disguised.",
            "The person acts with intent to commit an indictable offence.",
        ],
        "Every person who, with intent to commit an indictable offence, has their face masked or coloured or is otherwise disguised is guilty of",
        defLinks=["CC-2-PERSON"],
    ),
    R(
        "CC-351-2-a",
        "351(2)(a)",
        "351",
        "penalty",
        "the Act",
        "An offence under subsection 351(2) is an indictable offence carrying a maximum term of imprisonment of not more than 10 years.",
        [
            "An offence under subsection 351(2) is committed.",
            "The Crown proceeds by indictment.",
        ],
        "an indictable offence and liable to imprisonment for a term of not more than 10 years; or",
        amounts=[("maximum imprisonment, years", 10, 1)],
    ),
    R(
        "CC-351-2-b",
        "351(2)(b)",
        "351",
        "penalty",
        "the Act",
        "An offence under subsection 351(2) is punishable on summary conviction.",
        [
            "An offence under subsection 351(2) is committed.",
            "The Crown proceeds by summary conviction.",
        ],
        "an offence punishable on summary conviction.",
    ),
    # --- Section 352 ---
    R(
        "CC-352",
        "352",
        "352",
        "prohibition",
        "every person",
        "Possessing, without lawful excuse, any instrument suitable for breaking into a coin-operated device or a currency exchange device while knowing that the instrument has been used or is or was intended to be used for that purpose is an offence (French: sachant que l’instrument a été utilisé ou est destiné à être utilisé à cette fin, omitting past intention).",
        [
            "The person has in their possession an instrument suitable for the purpose of breaking into a coin-operated device or a currency exchange device.",
            "The person knows that the instrument has been used or is or was intended to be used for that purpose (French: a été utilisé ou est destiné à être utilisé à cette fin).",
            "The person acts without lawful excuse.",
        ],
        "Every person who, without lawful excuse, has in their possession any instrument suitable for the purpose of breaking into a coin-operated device or a currency exchange device, knowing that the instrument has been used or is or was intended to be used for that purpose, is guilty of",
        defLinks=["CC-2-PERSON", "CC-4-3", "CC-321-BREAK"],
    ),
    R(
        "CC-352-a",
        "352(a)",
        "352",
        "penalty",
        "the Act",
        "An offence under section 352 is an indictable offence carrying a maximum term of imprisonment of not more than two years.",
        [
            "An offence under section 352 is committed.",
            "The Crown proceeds by indictment.",
        ],
        "an indictable offence and liable to imprisonment for a term of not more than two years; or",
        amounts=[("maximum imprisonment, years", 2, 1)],
    ),
    R(
        "CC-352-b",
        "352(b)",
        "352",
        "penalty",
        "the Act",
        "An offence under section 352 is punishable on summary conviction.",
        [
            "An offence under section 352 is committed.",
            "The Crown proceeds by summary conviction.",
        ],
        "an offence punishable on summary conviction.",
    ),
    # --- Section 353 ---
    R(
        "CC-353-1-a",
        "353(1)(a)",
        "353",
        "prohibition",
        "every person",
        "Selling, offering for sale or advertising an automobile master key in a province otherwise than under the authority of a licence issued by the Attorney General of that province is an offence.",
        [
            "The person sells, offers for sale or advertises an automobile master key in a province.",
            "The act is done otherwise than under the authority of a licence issued by the Attorney General of that province.",
        ],
        "sells, offers for sale or advertises in a province an automobile master key otherwise than under the authority of a licence issued by the Attorney General of that province, or",
        defLinks=["CC-2-PERSON", "CC-2-AG", "CC-353-5-KEY", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-1-b",
        "353(1)(b)",
        "353",
        "prohibition",
        "every person",
        "Purchasing or having in possession an automobile master key in a province otherwise than under the authority of a licence issued by the Attorney General of that province is an offence.",
        [
            "The person purchases or has in their possession an automobile master key in a province.",
            "The act is done otherwise than under the authority of a licence issued by the Attorney General of that province.",
        ],
        "purchases or has in his possession in a province an automobile master key otherwise than under the authority of a licence issued by the Attorney General of that province.",
        defLinks=["CC-2-PERSON", "CC-2-AG", "CC-4-3", "CC-353-5-KEY", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-1-IND",
        "353(1)",
        "353",
        "penalty",
        "the Act",
        "An offence under subsection 353(1) is an indictable offence carrying a maximum term of imprisonment of not more than two years.",
        [
            "An offence under paragraph 353(1)(a) or (b) is committed.",
            "The Crown proceeds by indictment.",
        ],
        "Every person is guilty of an indictable offence and liable to imprisonment for a term of not more than two years",
        amounts=[("maximum imprisonment, years", 2, 1)],
        defLinks=["CC-2-PERSON", "CC-353-5-KEY", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-1-SUM",
        "353(1)",
        "353",
        "penalty",
        "the Act",
        "An offence under subsection 353(1) is punishable on summary conviction.",
        [
            "An offence under paragraph 353(1)(a) or (b) is committed.",
            "The Crown proceeds by summary conviction.",
        ],
        "or is guilty of an offence punishable on summary conviction who",
        defLinks=["CC-2-PERSON", "CC-353-5-KEY", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-1.1",
        "353(1.1)",
        "353",
        "exemption",
        "a police officer",
        "A police officer specially authorized by the chief of the police force to possess an automobile master key is not guilty of an offence under subsection 353(1) by reason only of possessing an automobile master key for the purposes of executing the police officer's duties (French ties 'pour l’accomplissement de ses fonctions' to the chief's authorization to possess and omits 'by reason only').",
        [
            "The person is a police officer.",
            "The chief of the police force has specially authorized the police officer to possess an automobile master key.",
            "The police officer possesses the automobile master key for the purposes of the execution of the police officer's duties.",
        ],
        "A police officer specially authorized by the chief of the police force to possess an automobile master key is not guilty of an offence under subsection (1) by reason only that the police officer possesses an automobile master key for the purposes of the execution of the police officer’s duties.",
        overrides=[
            E(
                "exception",
                "353(1)",
                "not guilty of an offence under subsection (1)",
                "Exempts a specially authorized police officer from liability under subsection 353(1) for possession in the execution of duties.",
            )
        ],
        defLinks=["CC-4-3", "CC-353-5-KEY"],
    ),
    R(
        "CC-353-2",
        "353(2)",
        "353",
        "power",
        "the Attorney General of a province",
        "The Attorney General of a province may prescribe terms and conditions in a licence described in paragraph 353(1)(a) or (b) relating to selling, offering for sale, advertising, purchasing, having in possession or using an automobile master key.",
        [
            "The Attorney General of a province issues a licence described in paragraph 353(1)(a) or (b).",
        ],
        "A licence issued by the Attorney General of a province as described in paragraph (1)(a) or (b) may contain such terms and conditions relating to the sale, offering for sale, advertising, purchasing, having in possession or use of an automobile master key as the Attorney General of that province may prescribe.",
        defLinks=["CC-2-AG", "CC-4-3", "CC-353-5-KEY", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-2.1",
        "353(2.1)",
        "353",
        "power",
        "the Attorney General of a province",
        "The Attorney General of a province may prescribe fees for the issue or renewal of licences described in paragraph 353(1)(a) or (b) (French: pour la délivrance ou le renouvellement d’une licence au titre du présent article).",
        [
            "The fees are prescribed for the issue or renewal of licences described in paragraph 353(1)(a) or (b) (French: pour la délivrance ou le renouvellement d’une licence au titre du présent article).",
        ],
        "The Attorney General of a province may prescribe fees for the issue or renewal of licences as described in paragraph (1)(a) or (b).",
        defLinks=["CC-2-AG", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-3-a",
        "353(3)(a)",
        "353",
        "duty",
        "every one who sells an automobile master key",
        "Every one who sells an automobile master key must keep a record of the transaction showing the purchaser's name and address and particulars of the purchaser's paragraph 353(1)(b) licence.",
        [
            "The person sells an automobile master key.",
        ],
        "shall keep a record of the transaction showing the name and address of the purchaser and particulars of the licence issued to the purchaser as described in paragraph (1)(b); and",
        defLinks=["CC-2-PERSON", "CC-353-5-KEY", "CC-353-5-LICENCE"],
    ),
    R(
        "CC-353-3-b",
        "353(3)(b)",
        "353",
        "duty",
        "every one who sells an automobile master key",
        "Every one who sells an automobile master key must produce the transaction record for inspection at the request of a peace officer.",
        [
            "The person sells an automobile master key.",
            "A peace officer requests to inspect the transaction record required under paragraph 353(3)(a).",
        ],
        "shall produce the record for inspection at the request of a peace officer.",
        defLinks=["CC-2-PERSON", "CC-2-PO", "CC-353-5-KEY"],
    ),
    R(
        "CC-353-4",
        "353(4)",
        "353",
        "penalty",
        "every one",
        "Every one who fails to comply with subsection 353(3) is guilty of an offence punishable on summary conviction.",
        [
            "The person fails to comply with paragraph 353(3)(a) or (b).",
        ],
        "Every one who fails to comply with subsection (3) is guilty of an offence punishable on summary conviction.",
        defLinks=["CC-2-PERSON"],
    ),
    R(
        "CC-353-5-KEY",
        "353(5)",
        "353",
        "definition",
        "the Act",
        "In section 353, 'automobile master key' includes a key, pick, rocker key or other instrument designed or adapted to operate the ignition or other switches or locks of a series of motor vehicles.",
        [
            "The inclusive definition applies in section 353.",
        ],
        "automobile master key includes a key, pick, rocker key or other instrument designed or adapted to operate the ignition or other switches or locks of a series of motor vehicles.",
    ),
    R(
        "CC-353-5-LICENCE",
        "353(5)",
        "353",
        "definition",
        "the Act",
        "In section 353, 'licence' includes any authorization (French: toute autre forme d’autorisation).",
        [
            "The inclusive definition applies in section 353.",
        ],
        "licence includes any authorization.",
    ),
    # --- Section 353.1 ---
    R(
        "CC-353.1-1",
        "353.1(1)",
        "353.1",
        "prohibition",
        "every person",
        "Wholly or partially altering, removing or obliterating a vehicle identification number on a motor vehicle without lawful excuse is an offence.",
        [
            "The person wholly or partially alters, removes or obliterates a vehicle identification number on a motor vehicle.",
            "The person acts without lawful excuse.",
        ],
        "Every person commits an offence who, without lawful excuse, wholly or partially alters, removes or obliterates a vehicle identification number on a motor vehicle.",
        defLinks=["CC-2-PERSON", "CC-353.1-2"],
    ),
    R(
        "CC-353.1-2",
        "353.1(2)",
        "353.1",
        "definition",
        "the Act",
        "For the purpose of section 353.1, 'vehicle identification number' (French: numéro d’identification) means any number or other mark placed on a motor vehicle for the purpose of distinguishing it from other similar motor vehicles.",
        [
            "The exhaustive definition applies for the purpose of section 353.1.",
        ],
        "For the purpose of this section, vehicle identification number means any number or other mark placed on a motor vehicle for the purpose of distinguishing it from other similar motor vehicles.",
    ),
    R(
        "CC-353.1-3",
        "353.1(3)",
        "353.1",
        "exemption",
        "any person",
        "Despite subsection 353.1(1), wholly or partially altering, removing or obliterating a vehicle identification number on a motor vehicle is not an offence when done during regular maintenance or any repair or other work done on the vehicle for a legitimate purpose, including a modification of the vehicle.",
        [
            "A vehicle identification number on a motor vehicle is wholly or partially altered, removed or obliterated.",
            "The act is done during regular maintenance or during any repair or other work done on the vehicle for a legitimate purpose, including a modification of the vehicle.",
        ],
        "Despite subsection (1), it is not an offence to wholly or partially alter, remove or obliterate a vehicle identification number on a motor vehicle during regular maintenance or any repair or other work done on the vehicle for a legitimate purpose, including a modification of the vehicle.",
        overrides=[
            E(
                "notwithstanding",
                "353.1(1)",
                "Despite subsection (1)",
                "Carves out regular maintenance, repair, or other legitimate work (including modification) from the subsection 353.1(1) tampering offence.",
            )
        ],
        defLinks=["CC-353.1-2"],
    ),
    R(
        "CC-353.1-4-a",
        "353.1(4)(a)",
        "353.1",
        "penalty",
        "the Act",
        "An offence under subsection 353.1(1) is an indictable offence carrying a maximum term of imprisonment of not more than five years.",
        [
            "An offence under subsection 353.1(1) is committed.",
            "The Crown proceeds by indictment.",
        ],
        "is guilty of an indictable offence and liable to imprisonment for a term of not more than five years; or",
        amounts=[("maximum imprisonment, years", 5, 1)],
        defLinks=["CC-2-PERSON"],
    ),
    R(
        "CC-353.1-4-b",
        "353.1(4)(b)",
        "353.1",
        "penalty",
        "the Act",
        "An offence under subsection 353.1(1) is punishable on summary conviction.",
        [
            "An offence under subsection 353.1(1) is committed.",
            "The Crown proceeds by summary conviction.",
        ],
        "is guilty of an offence punishable on summary conviction.",
        defLinks=["CC-2-PERSON"],
    ),
]

COMBOS = [
    ("CC-353-1.1", "353(1)", "exception"),
    ("CC-353.1-3", "353.1(1)", "notwithstanding"),
]

GOLDEN = [
    ("break_in_instrument_offence", "rule_CC_351_1.kind = .prohibition"),
    ("break_in_instrument_indictable_cap", "rule_CC_351_1_a.amounts = [(\"maximum imprisonment, years\", ⟨10, 1⟩)]"),
    ("disguise_with_intent_offence", "rule_CC_351_2.kind = .prohibition"),
    ("coin_device_instrument_indictable_cap", "rule_CC_352_a.amounts = [(\"maximum imprisonment, years\", ⟨2, 1⟩)]"),
    ("automobile_master_key_police_exemption", "rule_CC_353_1p1.kind = .exemption"),
    ("automobile_master_key_seller_record_duty", "rule_CC_353_3_a.kind = .duty"),
    ("vin_tampering_maintenance_exemption", "rule_CC_353p1_3.kind = .exemption"),
    ("vin_tampering_indictable_cap", "rule_CC_353p1_4_a.amounts = [(\"maximum imprisonment, years\", ⟨5, 1⟩)]"),
]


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


def lean_name(rid):
    return "rule_" + rid.replace("-", "_").replace(".", "p")


LIFTED = {
    'CC-351-1': 'entryInstrument',
    'CC-351-1-a': 'penalty .entryInstrument .indictment',
    'CC-351-1-b': 'penalty .entryInstrument .summaryConviction',
    'CC-351-2': 'disguise',
    'CC-351-2-a': 'penalty .disguise .indictment',
    'CC-351-2-b': 'penalty .disguise .summaryConviction',
    'CC-352': 'deviceInstrument',
    'CC-352-a': 'penalty .deviceInstrument .indictment',
    'CC-352-b': 'penalty .deviceInstrument .summaryConviction',
    'CC-353-1-IND': 'penalty .masterKey .indictment',
    'CC-353-1-SUM': 'penalty .masterKey .summaryConviction',
    'CC-353-1-a': 'unlicensedMasterKeySale',
    'CC-353-1-b': 'unlicensedMasterKeyAcquisition',
    'CC-353-1.1': 'policeMasterKeyPossession',
    'CC-353-2': 'licenceIssue',
    'CC-353-2.1': 'prescribedLicenceFee',
    'CC-353-3-a': 'transactionRecord',
    'CC-353-3-b': 'inspection',
    'CC-353-4': 'sellerDutyFailure',
    'CC-353-5-KEY': 'section353Definition',
    'CC-353-5-LICENCE': 'section353Definition',
    'CC-353.1-1': 'vehicleIdentifierOffence',
    'CC-353.1-2': 'vehicleIdentifierDefinition',
    'CC-353.1-3': 'legitimateVehicleWork',
    'CC-353.1-4-a': 'penalty .vehicleIdentifier .indictment',
    'CC-353.1-4-b': 'penalty .vehicleIdentifier .summaryConviction',
}


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append(
        "-- Generated by tools/rules_cc-property-instruments.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Criminal Code (C-46): rules block cc-property-instruments "
        "(Part IX, ss. 351-353.1)."
    )
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.CcPropertyInstruments")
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
        name = lean_name(r["id"])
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
        lines.append(f"    propertyInstrumentCond := some (.{r['propertyInstrumentCond']}) }}")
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
    lines.extend("""private def pastDeviceIntention : PropertyInstrumentCase :=
  { possessesSuitableDeviceInstrument := true
    withoutLawfulExcuse := true
    knowsDeviceUseWasIntended := true }

example : PropertyInstrumentCond.eval pastDeviceIntention .english .deviceInstrument = true := by decide
example : PropertyInstrumentCond.eval pastDeviceIntention .french .deviceInstrument = false := by decide
example : PropertyInstrumentCond.eval
    { pastDeviceIntention with knowsDeviceUseOccurred := true } .french .deviceInstrument = true := by decide

private def policeKey : PropertyInstrumentCase :=
  { policeOfficer := true
    chiefSpeciallyAuthorizedMasterKeyPossession := true
    possessesMasterKeyForPoliceDuties := true
    possessesMasterKey := true }

example : PropertyInstrumentCond.eval policeKey .english .policeMasterKeyPossession = true := by decide
example : PropertyInstrumentCond.eval policeKey .french .policeMasterKeyPossession = false := by decide
example : PropertyInstrumentCond.eval
    { policeKey with chiefAuthorizationForPoliceDuties := true }
    .french .policeMasterKeyPossession = true := by decide

private def purposeLimitedAuthorization : PropertyInstrumentCase :=
  { policeKey with
    chiefAuthorizationForPoliceDuties := true
    possessesMasterKeyForPoliceDuties := false }

example : PropertyInstrumentCond.eval purposeLimitedAuthorization .french .policeMasterKeyPossession = true := by decide
example : PropertyInstrumentCond.eval purposeLimitedAuthorization .english .policeMasterKeyPossession = false := by decide
example : PropertyInstrumentCond.eval
    { possessesSuitableEntryInstrument := true
      knowsEntryUseOrIntendedUse := true
      withoutLawfulExcuse := true }
    .english .entryInstrument = true := by decide
example : PropertyInstrumentCond.eval
    { possessesSuitableEntryInstrument := true, withoutLawfulExcuse := true }
    .english .entryInstrument = false := by decide
example : PropertyInstrumentCond.eval
    { faceMaskedOrColouredOrOtherwiseDisguised := true, intendsIndictableOffence := true }
    .english .disguise = true := by decide
example : PropertyInstrumentCond.eval
    { faceMaskedOrColouredOrOtherwiseDisguised := true }
    .english .disguise = false := by decide

private def unlicensedSale : PropertyInstrumentCase :=
  { sellsOffersOrAdvertisesMasterKeyInProvince := true
    authorizedByLicenceOfThatProvince := some false }

example : PropertyInstrumentCond.eval unlicensedSale .english .unlicensedMasterKeySale = true := by decide
example : PropertyInstrumentCond.eval
    { unlicensedSale with authorizedByLicenceOfThatProvince := none }
    .english .unlicensedMasterKeySale = false := by decide
example : PropertyInstrumentCond.eval
    { unlicensedSale with authorizedByLicenceOfThatProvince := some true }
    .english .unlicensedMasterKeySale = false := by decide
example : PropertyInstrumentCond.eval unlicensedSale .english .unlicensedMasterKeyAcquisition = false := by decide
example : PropertyInstrumentCond.eval
    { purchasesOrPossessesMasterKeyInProvince := true
      authorizedByLicenceOfThatProvince := some false }
    .english .unlicensedMasterKeyAcquisition = true := by decide

example : PropertyInstrumentCond.eval
    { sellsMasterKey := true } .english .transactionRecord = true := by decide
example : PropertyInstrumentCond.eval
    { sellsMasterKey := true } .english .inspection = false := by decide
example : PropertyInstrumentCond.eval
    { sellsMasterKey := true, peaceOfficerRequestsTransactionRecord := true }
    .english .inspection = true := by decide
example : PropertyInstrumentCond.eval
    { failedInspectionDuty := true } .english .sellerDutyFailure = true := by decide
example : PropertyInstrumentCond.eval {} .english .sellerDutyFailure = false := by decide

example : PropertyInstrumentCond.eval
    { provincialAttorneyGeneralIssuesSection353Licence := true }
    .english .licenceIssue = true := by decide
example : PropertyInstrumentCond.eval {} .english .licenceIssue = false := by decide
example : PropertyInstrumentCond.eval
    { prescribedFeeForSection353LicenceIssueOrRenewal := true }
    .english .prescribedLicenceFee = true := by decide
example : PropertyInstrumentCond.eval {} .english .prescribedLicenceFee = false := by decide
example : PropertyInstrumentCond.eval { withinSection353 := true }
    .english .section353Definition = true := by decide
example : PropertyInstrumentCond.eval { withinSection353_1 := true }
    .english .section353Definition = false := by decide
example : PropertyInstrumentCond.eval { withinSection353_1 := true }
    .english .vehicleIdentifierDefinition = true := by decide
example : PropertyInstrumentCond.eval { withinSection353 := true }
    .english .vehicleIdentifierDefinition = false := by decide
example : PropertyInstrumentCond.eval
    { vehicleIdentifierAlteredRemovedOrObliterated := true, withoutLawfulExcuse := true }
    .english .vehicleIdentifierOffence = true := by decide
example : PropertyInstrumentCond.eval
    { vehicleIdentifierAlteredRemovedOrObliterated := true }
    .english .vehicleIdentifierOffence = false := by decide

private def vehicleMaintenance : PropertyInstrumentCase :=
  { vehicleIdentifierAlteredRemovedOrObliterated := true
    regularVehicleMaintenance := true }

example : PropertyInstrumentCond.eval vehicleMaintenance .english .legitimateVehicleWork = true := by decide
example : PropertyInstrumentCond.eval
    { vehicleMaintenance with regularVehicleMaintenance := false }
    .english .legitimateVehicleWork = false := by decide
example : PropertyInstrumentCond.eval
    { offenceEstablished := some .masterKey, prosecution := some .summaryConviction }
    .english (.penalty .masterKey .summaryConviction) = true := by decide
example : PropertyInstrumentCond.eval
    { offenceEstablished := some .masterKey, prosecution := some .summaryConviction }
    .english (.penalty .masterKey .indictment) = false := by decide
example : PropertyInstrumentCond.eval
    { offenceEstablished := some .deviceInstrument, prosecution := some .summaryConviction }
    .english (.penalty .masterKey .summaryConviction) = false := by decide
""".splitlines())
    lines.append("")
    lines.append("end CaLaw.Rules.CcPropertyInstruments")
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
        actual = hashlib.sha256(
            open(os.path.join(ROOT, "src-data", "laws-lois-xml", rel), "rb").read()
        ).hexdigest()
        if actual != expected:
            raise ValueError(f"source digest mismatch for {rel}: {actual}")

    cache = json.load(open(CACHE))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    scope_set = {"351", "352", "353", "353.1"}
    labels = [
        s["label"]
        for s in inst["sections"]
        if s["ctx"] == "body" and s["label"] in scope_set
    ]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    texts = {k: re.sub(r" +([,;:.])", r"\1", v) for k, v in texts.items()}

    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    lean_names = [lean_name(r["id"]) for r in rules]
    if len(lean_names) != len(set(lean_names)):
        failures.append("duplicate generated Lean rule names")

    definition_ids = [
        "CC-2-PERSON",
        "CC-2-AG",
        "CC-2-PO",
        "CC-4-3",
        "CC-321-BREAK",
        "CC-348-3",
        "CC-353-5-KEY",
        "CC-353-5-LICENCE",
        "CC-353.1-2",
    ]
    provisions = {r["provision"] for r in rules}
    if {r["section"] for r in rules} != scope_set:
        failures.append("incorrect scope")

    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: unknown section {r['section']}")
        text = texts.get(r["section"])
        if not text:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if r["quote"] not in text:
            failures.append(
                f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text"
            )
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(
                    f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text"
                )
            o["targetEncoded"] = o["kind"] != "deeming" and o["target"] in provisions
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} is not in definition_ids")
        for a in r["amounts"]:
            unit = a[0].rsplit(", ", 1)[-1]
            printed = f"{a[1]:,} " + unit
            forms = [printed]
            if a[1] in NUMBER_WORDS:
                forms.append(NUMBER_WORDS[a[1]] + " " + unit)
            if a[2] != 1 or not any(f in r["quote"] for f in forms):
                failures.append(
                    f"{r['id']}: amount {a[0]!r} ({a[1]}/{a[2]}) not printed in quote as {printed!r}"
                )

    if failures:
        for f in failures:
            print("FAIL:", f, file=sys.stderr)
        sys.exit(1)

    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    conditional_ids = {rule["id"] for rule in rules if rule["conditions"]}
    if LIFTED.keys() != conditional_ids:
        raise ValueError(f"Unexpected conditional IDs: {LIFTED.keys() ^ conditional_ids}")
    for rule in rules:
        rule["propertyInstrumentCond"] = LIFTED[rule["id"]]
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")

    golden_cases = [
        {
            "id": "break_in_instrument_possession",
            "facts": "A person possesses a pry bar suitable for breaking into a commercial warehouse, knowing it is intended to be used for that purpose, without lawful excuse.",
            "expected": "Subsection 351(1) prohibits the conduct; the Crown may proceed by indictment (max 10 years, s. 351(1)(a)) or summary conviction (s. 351(1)(b)).",
            "rules": ["CC-351-1", "CC-351-1-a", "CC-351-1-b"],
        },
        {
            "id": "disguise_with_intent_indictable",
            "facts": "A person wears a ski mask to conceal their face with intent to commit robbery.",
            "expected": "Subsection 351(2) prohibits the disguise with intent to commit an indictable offence; punishable by up to 10 years on indictment (s. 351(2)(a)) or on summary conviction (s. 351(2)(b)).",
            "rules": ["CC-351-2", "CC-351-2-a", "CC-351-2-b"],
        },
        {
            "id": "coin_operated_device_instrument",
            "facts": "A person without lawful excuse possesses a tubular pick suitable for breaking into a vending machine, knowing it has been used for that purpose.",
            "expected": "Section 352 prohibits the possession; punishable by up to 2 years on indictment (s. 352(a)) or on summary conviction (s. 352(b)).",
            "rules": ["CC-352", "CC-352-a", "CC-352-b"],
        },
        {
            "id": "master_key_police_exemption",
            "facts": "A municipal police officer specially authorized by the chief of police possesses an automobile master key for the purposes of executing police duties.",
            "expected": "Subsection 353(1.1) exempts the officer from liability under subsection 353(1) for possession in the execution of duties.",
            "rules": ["CC-353-1-b", "CC-353-1.1", "CC-353-5-KEY"],
        },
        {
            "id": "master_key_seller_record_breach",
            "facts": "A licensed seller sells an automobile master key, never keeps the required transaction record and cannot produce it when a peace officer requests it.",
            "expected": "Paragraph 353(3)(b) imposes the inspection duty and subsection 353(4) makes non-compliance a summary conviction offence.",
            "rules": ["CC-353-3-a", "CC-353-3-b", "CC-353-4"],
        },
        {
            "id": "vin_tampering_legitimate_repair",
            "facts": "An auto body mechanic partially obliterates a motor vehicle's VIN plate while performing a legitimate collision repair.",
            "expected": "Subsection 353.1(3) carves out regular maintenance, repair, or legitimate work from the subsection 353.1(1) tampering offence.",
            "rules": ["CC-353.1-1", "CC-353.1-2", "CC-353.1-3"],
        },
        {
            "id": "vin_tampering_unlawful",
            "facts": "A person grinds off a motor vehicle's VIN without lawful excuse and outside legitimate maintenance or repair.",
            "expected": "Subsection 353.1(1) prohibits the tampering; punishable by up to 5 years on indictment (s. 353.1(4)(a)) or on summary conviction (s. 353.1(4)(b)).",
            "rules": ["CC-353.1-1", "CC-353.1-2", "CC-353.1-4-a", "CC-353.1-4-b"],
        },
    ]
    with open(GOLDEN_OUT, "w", encoding="utf-8") as f:
        json.dump(golden_cases, f, indent=2, ensure_ascii=False)
        f.write("\n")

    digest = hashlib.sha256(open(JSON_OUT, "rb").read()).hexdigest()
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(1 for r in rules for o in r["overrides"] if o["targetEncoded"])
    print(
        f"{CHAPTER} cc-property-instruments: {len(rules)} rules, "
        f"{len(labels)} sections, {total_edges} override edges "
        f"({encoded_edges} encoded), {len(definition_ids)} definitions, "
        f"export SHA-256 {digest}"
    )


if __name__ == "__main__":
    main()
