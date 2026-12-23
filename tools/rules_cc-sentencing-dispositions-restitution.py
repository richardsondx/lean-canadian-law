#!/usr/bin/env python3
# Drafter: OpenAI GPT-6
"""Encode Criminal Code ss. 738 through 741.2.

Steward-approved child claim #1311, statement hash stmt-64398ec1.
Source links and pre-draft expectations are in the verification packet.
"""

import html
import json
import os
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml")
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "Restitution.lean")
CHAPTER = "C-46"
BLOCK = "cc-sentencing-dispositions-restitution"
JSON_OUT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")
NAMESPACE = "CaLaw.Rules.Restitution"
KINDS = {"duty", "power", "permission", "prohibition", "definition", "applicationGate", "saving", "penalty"}
OKINDS = {"subjectTo", "exception", "deeming", "forGreaterCertainty"}
APPROVED_SECTIONS = ("738", "739", "739.1", "739.2", "739.3", "739.4", "740", "740.1", "741", "741.1", "741.2")
EXTERNAL_DEFINITIONS = {
    "cc-foundations-general": {
        "CC-2-AG": "CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG",
        "CC-2-PROP": "CaLaw.Rules.FoundationsGeneral.rule_CC_2_PROP",
    },
    "cc-sentencing-procedure-commencement": {
        "CC-716-COURT": "CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_COURT",
        "CC-716-FINE": "CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_FINE",
    },

}


def norm_text(s):
    return re.sub(
        r"\s+", " ",
        html.unescape(s)
        .replace("\u2019", "'").replace("\u2018", "'")
        .replace("\u201c", '"').replace("\u201d", '"')
        .replace("\u00a0", " "),
    ).strip()


def load_section_labels(root):
    if os.path.exists(CACHE):
        cache = json.load(open(CACHE, encoding="utf-8"))
        for a in cache.get("en-acts", []):
            if a.get("chapter") == CHAPTER:
                return [s["label"] for s in a["sections"] if s.get("ctx") == "body"]
    return [node.findtext("Label") for node in root.findall("Body/Section")]


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def lean_name(rid):
    return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", rid)


def R(rid, prov, sec, kind, actor, stmt, quote, conds=None, overrides=None, amounts=None, def_links=None):
    return {
        "id": rid,
        "provision": prov,
        "section": sec,
        "kind": kind,
        "actor": actor,
        "statement": stmt,
        "conditions": conds or [],
        "overrides": overrides or [],
        "quote": quote,
        "formula": None,
        "amounts": amounts or [],
        "defLinks": def_links or [],
    }


def O(kind, target, words, note=""):
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }




COURT = "CC-716-COURT"
FINE = "CC-716-FINE"
AG = "CC-2-AG"
PROPERTY = "CC-2-PROP"
CONVICTION = "The offender was convicted or discharged under s. 730 of an offence."
BASE = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them."
S738 = "The Attorney General applies or the court acts on its own motion."
ASCERTAINABLE = "The amount must be readily ascertainable."
CAUSATION = "The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest."
ORDER = "The court is making an order under s. 738 or 739."
POST_2015 = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)."
RETURNED = (
    "The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. "
    "English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. "
    "A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved."
)
OBTAINED = "The property was obtained as a result of the commission of the offence."
GOOD_FAITH = "The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin."
ORDERED_PUBLIC = "The court made the restitution order in favour of a designated public authority at the request of the person in whose favour the order would otherwise be made."
NEW_ORDER = "An order referred to in s. 732.1 or 742.3, as that section read on July 18, 2026, contains a payment requirement and terminates before all payments required under that requirement are made."
NEW_OFFENCE = "The order concerns an offence committed on or after July 18, 2026, as required by S.C. 2026, c. 19, s. 115."
DEFAULT = "For an order under s. 732.1, 738, 739 or 742.3, the offender fails to pay the full amount by the specified date or misses a required periodic payment."
DEDUCT_RETURN = {"sub": [{"var": "replacementValueAtOrder"}, {"var": "returnedPartValueAtReturn"}]}


def rule(prov, suffix, kind, actor, statement, quote, *, conditions=(),
         overrides=(), links=(), formula=None):
    provision_id = re.sub(r"[^0-9.a-zA-Z]+", "-", prov).strip("-").upper()
    rule_id = "CC-" + provision_id + (f"-{suffix}" if suffix else "")
    entry = R(rule_id, prov, prov.split("(", 1)[0], kind, actor, statement, quote,
              conds=list(conditions), overrides=list(overrides), def_links=list(links))
    if prov in {"739.1", "739.2", "739.3", "739.4(1)"}:
        entry["conditions"].append(POST_2015)
    entry["formula"] = formula
    return entry


def award(prov, statement, quote, *, conditions, links=(), formula=None):
    return rule(prov, "", "power", "the sentencing or discharging court", statement, quote,
                conditions=(BASE, S738, *conditions, ASCERTAINABLE),
                links=(COURT, AG, *links), formula=formula)


DATA = [
    rule("738(1)", "", "power", "the sentencing or discharging court",
         "On application of the Attorney General or on its own motion, the court may order the offender to make restitution to another person under the applicable paragraph in addition to any other measure.",
         "order that the offender make restitution to another person",
         conditions=(BASE, S738, "The requirements of an applicable paragraph of s. 738(1) are met."),
         links=(COURT, AG)),
    award("738(1)(a)",
          "For damage to, loss of or destruction of property, the court may order payment to its affected person up to the replacement value on the order date less the value, on the return date, of the part returned to them. The formula is the raw monetary ceiling, and a negative ceiling supplies no positive award.",
          "an amount not exceeding the replacement value of the property as of the date the order is imposed, less the value of any part of the property that is returned to that person as of the date it is returned",
          conditions=(CAUSATION, "The person's property was damaged, lost or destroyed.",
                      "Use zero returned value if there is no returned part; otherwise value that part on its return date."),
          links=(PROPERTY,), formula=DEDUCT_RETURN),
    award("738(1)(b)",
          "For bodily or psychological harm, the court may order payment to the harmed person up to all pecuniary damages incurred because of the harm. The English examples include loss of income or support; the French nonexclusive example is loss of income.",
          "an amount not exceeding all pecuniary damages incurred as a result of the harm",
          conditions=(CAUSATION, "A person sustained bodily or psychological harm and incurred pecuniary damage because of that harm.")),
    award("738(1)(c)",
          "The court may order payment to the affected household member independently of awards under paragraphs (a) and (b), up to actual and reasonable temporary housing, food, child care and transportation expenses incurred from moving out of the offender's household. French expressly attributes the harm or threat to the offender and describes expenses to live elsewhere temporarily.",
          "independently of any amount ordered to be paid under paragraphs (a) and (b)",
          conditions=("This rule carries the psychological- and bodily-harm wording in force from July 18, 2026.",
                      "Bodily or psychological harm, or a threat of such harm, affected the offender's intimate partner, child or another person.",
                      "The affected partner, child or other person was a member of the offender's household at the relevant time.",
                      CAUSATION, "The person incurred the listed actual and reasonable expenses as a result of moving out of the household.",
                      "French expressly attributes the harm or threat to the offender and refers to expenses incurred to live elsewhere temporarily.")),
    award("738(1)(d)",
          "For an offence under s. 402.2 or 403 the court may order payment to the person up to their reasonable expenses of re-establishing their identity, including replacing identity documents and correcting credit history and rating.",
          "expenses to re-establish their identity",
          conditions=("The offence was under s. 402.2 or 403.",
                      "As a result of the offence, the person incurred reasonable expenses to re-establish their identity.")),
    award("738(1)(e)",
          "For an offence under s. 162.1(1) the court may order payment to the person up to their reasonable expenses of removing the intimate image from the Internet or another digital network.",
          "expenses to remove the intimate image from the Internet or other digital network",
          conditions=("The offence was under s. 162.1(1).",
                      "As a result of the offence, the person incurred reasonable expenses of the specified removal.")),
    rule("738(2)", "", "power", "the lieutenant governor in council of a province",
         "The lieutenant governor in council may make regulations precluding inclusion of enforcement of a restitution order as an optional condition of probation or conditional sentence orders.",
         "may make regulations precluding the inclusion of provisions on enforcement of restitution orders",
         conditions=("The regulation concerns enforcement terms included as optional conditions of either kind of order.",)),
    rule("739", "", "power", "the court",
         "If offence property has been returned under the lawful-owner or lawful-possession criterion, the court may order the offender to pay restitution to the good-faith transferee or secured lender specified in paragraph (a) or (b), within that branch's limit.",
         "the court may, where that property has been returned to the lawful owner",
         conditions=(CONVICTION, OBTAINED, RETURNED, GOOD_FAITH, "Paragraph (a) or (b) governs the proposed recipient."),
         links=(COURT, PROPERTY)),
    rule("739(a)", "", "power", "the court",
         "The court may order the offender to pay a good-faith transferee without notice an amount no greater than consideration for the offence property. English says the property has been conveyed or transferred; French expressly identifies the offender as the transferor.",
         "has been conveyed or transferred for valuable consideration",
         conditions=(CONVICTION, OBTAINED, RETURNED, GOOD_FAITH, "The property was conveyed or transferred to the recipient for valuable consideration.",
                     "French expressly requires that the offender made the transfer."),
         links=(COURT, PROPERTY)),
    rule("739(b)", "", "power", "the court",
         "The court may order payment to a good-faith lender without notice up to the total loan balance outstanding.",
         "the offender has borrowed money on the security of that property",
         conditions=(CONVICTION, OBTAINED, RETURNED, GOOD_FAITH, "The offender borrowed money from the recipient on the security of the offence property."),
         links=(COURT, PROPERTY)),
    rule("739.1", "", "saving", "the court",
         "The court remains able to make a restitution order under s. 738 or 739 notwithstanding the offender's financial means or ability to pay. The respective restitution tests still govern.",
         "does not prevent the court from making an order",
         conditions=("A restitution order under s. 738 or 739 is under consideration.",),
         overrides=(O("exception", "738(1)", "does not prevent the court from making an order",
                      "Preserves the two restitution powers against a categorical financial-means bar."),
                    O("exception", "739", "does not prevent the court from making an order")),
         links=(COURT,)),
    rule("739.2", "FULL", "duty", "the court",
         "Require the offender to pay the full amount specified in the restitution order by the day the court specifies in that order, unless the court considers that the amount should be paid in instalments.",
         "require the offender to pay the full amount specified in the order by the day specified in the order",
         conditions=(ORDER, "The court does not consider instalments appropriate."), links=(COURT,)),
    rule("739.2", "PERIODIC", "duty", "the court",
         "When the court considers that instalments should be used, require the offender to pay in instalments under the periodic payment scheme the court sets out in the order.",
         "the court shall set out a periodic payment scheme in the order",
         conditions=(ORDER, "The court considers that the amount should be paid in instalments."), links=(COURT,)),
    rule("739.3", "MULTIPLE", "power", "the court",
         "A restitution order may be made for more than one person.",
         "may be made in respect of more than one person",
         conditions=(ORDER,), links=(COURT,)),
    rule("739.3", "AMOUNTS", "duty", "the court",
         "Specify the amount payable to each person.",
         "the order must specify the amount that is payable to each person",
         conditions=(ORDER, "The order is made in respect of more than one person."), links=(COURT,)),
    rule("739.3", "PRIORITY", "power", "the court",
         "The order may specify the order of priority in which the persons are to be paid.",
         "The order may also specify the order of priority",
         conditions=(ORDER, "The order is made in respect of more than one person."), links=(COURT,)),
    rule("739.4(1)", "ORDER", "power", "the court",
         "The court may make the restitution order in favour of a designated public authority rather than the person who could otherwise receive it, when that person requests this routing. Subsection (1) refers to designation by regulations; the designation power in subsection (2) is by order.",
         "the court may make the order in favour of a public authority, designated by the regulations",
         conditions=("The person in whose favour an order under s. 738 or 739 would be made requests public-authority routing.",
                     "The authority is designated for this purpose."), links=(COURT,)),
    rule("739.4(1)", "ENFORCE", "duty", "the designated public authority",
         "The public authority is responsible for enforcing the restitution order made in its favour.",
         "who is to be responsible for enforcing the order",
         conditions=(ORDERED_PUBLIC,)),
    rule("739.4(1)", "REMIT", "duty", "the designated public authority",
         "Remit every amount received under the order to the person who requested public-authority routing.",
         "remitting to the person making the request all amounts received under it",
         conditions=(ORDERED_PUBLIC, "The public authority has received amounts under the order.")),
    rule("739.4(2)", "", "power", "the lieutenant governor in council of a province",
         "Designate any person or body as a public authority for subsection (1) by order. The July 23, 2015 conduct cutoff under S.C. 2015, c. 13, s. 44 limits the use of the designation in a case; the designation itself is general.",
         "may, by order, designate any person or body as a public authority",
         conditions=("The designation is for the purposes of s. 739.4(1).",)),
    rule("740(a)", "FIRST", "duty", "the court",
         "Make the restitution order before considering whether and to what extent forfeiture of the same property is appropriate.",
         "an order of forfeiture under this or any other Act of Parliament may be made",
         conditions=("The court finds a restitution order under s. 738 or 739 applicable and appropriate.",
                     "Forfeiture under this or another Act of Parliament may be ordered for the same property."),
         links=(COURT, PROPERTY)),
    rule("740(b)", "FIRST", "duty", "the court",
         "In the English text's competing-orders case, make the restitution order before considering whether and to what extent a fine is appropriate. French also directs that restitution be made first and states ability to meet both in its provision for subsequent consideration of a fine.",
         "it appears to the court that the offender would not have the means or ability to comply with both",
         conditions=("Under both texts the court finds restitution under s. 738 or 739 applicable and appropriate.",
                     "English first-order requirement in the fine branch: the court is considering a fine and the offender appears unable to comply with both orders.",
                     "French first-order requirement: the court considers restitution applicable and appropriate; the French ability condition concerns the later fine inquiry, not the first order."),
         links=(COURT, FINE)),
    rule("740", "THEN", "duty", "the court",
         "After making a qualifying restitution order under this section, consider whether and to what extent the competing forfeiture or fine is appropriate. The judgment is whether and how far to make the other order.",
         "shall then consider whether and to what extent an order of forfeiture or an order to pay a fine is appropriate",
         conditions=("Restitution under s. 738 or 739 was found applicable and appropriate and was ordered first.",
                     "The route is forfeiture available for the same property under this or any other Act of Parliament, an English fine being considered with apparent inability to comply with both orders, or a French fine where the court considers the offender able both to comply with restitution and pay the fine."),
         links=(COURT, FINE)),
    rule("740.1", "DEEM", "definition", "the Act",
         "On termination of a qualifying order before full payment, deem its payment portion to continue as a restitution order under s. 738 or 739 as applicable.",
         "the portion of the order that relates to that requirement is deemed to continue as a restitution order",
         conditions=(NEW_ORDER, NEW_OFFENCE),
         overrides=(O("deeming", "restitution order under s. 738 or 739",
                      "is deemed to continue as a restitution order",
                      "Preserves only the payment portion on termination and treats it as the applicable restitution order."),)),
    rule("740.1", "DURATION", "definition", "the Act",
         "The resulting restitution order remains in force until all required payments are made.",
         "The restitution order remains in force until all the required payments are made",
         conditions=(NEW_ORDER, NEW_OFFENCE, "The payment portion has continued as the deemed restitution order.")),
    rule("741(1)", "DEFAULT", "definition", "the Act",
         "Failing to pay the full amount by the specified day, or missing a periodic payment, puts the offender in default of the listed order.",
         "fails to make a periodic payment required under the order is in default of the order",
         conditions=(DEFAULT,)),
    rule("741(1)", "REGISTER", "power", "the person to whom the amount or periodic payment was to be made",
         "By filing the order, enter any ordered amount remaining unpaid as a judgment in a Canadian civil court with jurisdiction to enter judgment for that amount.",
         "may, by filing the order, enter as a judgment any amount ordered to be paid that remains unpaid",
         conditions=(DEFAULT, "The civil court in Canada is competent to enter judgment for the amount.")),
    rule("741(1)", "EFFECT", "definition", "the Act",
         "A judgment entered by filing is enforceable against the offender as if rendered against the offender in that court in civil proceedings. French expressly identifies the civil judgment as being in the recipient's favour.",
         "that judgment is enforceable against the offender in the same manner",
         conditions=("A judgment has been entered by filing under s. 741(1).",)),
    rule("741(2)", "FUNDS", "power", "the court making the restitution order",
         "Direct all or part of the restitution amount to be taken out of money found in the offender's possession at the time of arrest.",
         "may be taken out of moneys found in the possession of the offender at the time of the arrest",
         conditions=("The court makes an order under s. 738 or 739.",
                     "Money was found in the offender's possession at the time of arrest.",
                     "English: the court is satisfied that no claimant other than the offender disputes ownership or the right to possession. French: the court is satisfied that nobody other than the offender claims ownership or possession."),
         links=(COURT,)),
    rule("741.1", "DIRECT", "duty", "the court making the restitution order",
         "Cause notice of the order's content, or a copy of the order, to be given to the person to whom restitution is ordered to be paid.",
         "cause notice of the content of the order, or a copy of the order, to be given to the person to whom the restitution is ordered to be paid",
         conditions=("A restitution order is made under s. 738 or 739.",), links=(COURT,)),
    rule("741.1", "PUBLIC", "duty", "the court making the restitution order",
         "When restitution is payable to the public authority designated under s. 739.4(2), cause notice of the content or a copy to be given to the authority and the person to whom it must remit the amounts. English expressly refers to designation by regulations made under subsection (2); French refers to designation under subsection (2).",
         "to the public authority and the person to whom the public authority is to remit amounts received under the order",
         conditions=("A restitution order under s. 738 or 739 directs payment to the designated public authority.",
                     "English describes designation by regulations made under s. 739.4(2); French describes designation under s. 739.4(2)."),
         links=(COURT,)),
    rule("741.2", "", "saving", "the existing civil remedy",
         "Making a restitution order under s. 738 or 739 for an act or omission does not in itself affect a civil remedy for that act or omission.",
         "A civil remedy for an act or omission is not affected by reason only",
         conditions=("There is a civil remedy and a restitution order under s. 738 or 739 in respect of the same act or omission.",),
         overrides=(O("exception", "civil remedy for the same act or omission",
                      "is not affected by reason only",
                      "Preserves the external civil remedy against displacement solely by a restitution order; civil procedure and accounting for payment remain external."),)),
]

def provision_texts(root):
    sections = {
        node.findtext("Label"): node for node in root.findall("Body/Section")
        if node.findtext("Label") in APPROVED_SECTIONS
    }
    if set(sections) != set(APPROVED_SECTIONS):
        raise ValueError("Expected the eleven approved sections in pinned Criminal Code XML")

    texts = {}

    def visit(node, provision):
        if node.find("Text/Repealed") is not None:
            return
        if node.find("Text") is not None:
            passages = [child for child in node if child.tag == "Text"]
            passages.extend(node.findall("ContinuedSectionSubsection/Text"))
            texts[provision] = [norm_text("".join(passage.itertext())) for passage in passages]
        for child in node:
            if child.tag not in {"Subsection", "Paragraph", "Subparagraph"}:
                continue
            label = child.findtext("Label").strip().strip("()")
            visit(child, f"{provision}({label})")

    for section, node in sections.items():
        visit(node, section)
    return texts


COMBOS = [
    ("CC-739.1", "738(1)", "exception"),
    ("CC-739.1", "739", "exception"),
    ("CC-740.1-DEEM", "restitution order under s. 738 or 739", "deeming"),
    ("CC-741.2", "civil remedy for the same act or omission", "exception"),
]

GOLDEN = [
    ("golden_property_cap", 'evalExpr [("replacementValueAtOrder", ⟨900, 1⟩), '
     '("returnedPartValueAtReturn", ⟨250, 1⟩)] (rule_CC_738_1_A.formula.getD (.lit ⟨0, 1⟩)) = ⟨650, 1⟩'),
    ("golden_complete_return", 'evalExpr [("replacementValueAtOrder", ⟨900, 1⟩), '
     '("returnedPartValueAtReturn", ⟨900, 1⟩)] (rule_CC_738_1_A.formula.getD (.lit ⟨1, 1⟩)) = ⟨0, 1⟩'),
    ("golden_return_value_above_replacement", 'evalExpr [("replacementValueAtOrder", ⟨900, 1⟩), '
     '("returnedPartValueAtReturn", ⟨950, 1⟩)] (rule_CC_738_1_A.formula.getD (.lit ⟨0, 1⟩)) = ⟨-50, 1⟩'),
    ("golden_purchaser_and_lender",
     'rule_CC_739_A.kind = .power ∧ rule_CC_739_B.kind = .power ∧ rule_CC_739_A.quote ≠ rule_CC_739_B.quote'),
    ("golden_payment_of_multiple_beneficiaries",
     'rule_CC_739_2_FULL.kind = .duty ∧ rule_CC_739_2_PERIODIC.kind = .duty ∧ rule_CC_739_3_AMOUNTS.kind = .duty'),
    ("golden_priority_between_remedies",
     'rule_CC_740_A_FIRST.kind = .duty ∧ rule_CC_740_B_FIRST.kind = .duty ∧ rule_CC_740_THEN.kind = .duty'),
    ("golden_registration_and_continuation",
     'rule_CC_741_1_DEFAULT.kind = .definition ∧ rule_CC_741_1_REGISTER.kind = .power ∧ rule_CC_740_1_DEEM.kind = .definition'),
    ("golden_public_authority_receipt",
     'rule_CC_739_4_1_ORDER.kind = .power ∧ rule_CC_739_4_1_REMIT.kind = .duty ∧ rule_CC_741_1_PUBLIC.kind = .duty'),
]


def render_formula(formula):
    if formula is None:
        return "none"
    left, right = formula["sub"]
    return f"some (Expr.sub (Expr.var {lean_str(left['var'])}) (Expr.var {lean_str(right['var'])}))"


def render(rules, labels, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Criminal Code (C-46), ss. 738 through 741.2: restitution.",
        "import CaLaw.Rules.FoundationsGeneral",
        "import CaLaw.Rules.SentencingProcedureCommencement",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in labels)}]",
        "",
    ]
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
                    f"targetEncoded := {'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, "
                    f"note := {lean_str(o['note'])} }},")
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append(f"    formula := {render_formula(r['formula'])},")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    definitions = [f"{binding}.id" for block in EXTERNAL_DEFINITIONS.values() for binding in block.values()]
    definitions.extend(f"{lean_name(r['id'])}.id" for r in rules if r["kind"] == "definition")
    lines.extend(["def definitionIds : List String := [",
                  "  " + ",\n  ".join(definitions) + "]", ""])
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines += [
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ]
    for i, (rid, target, kind) in enumerate(combos):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide")
    for name, statement in GOLDEN:
        lines.append(f"theorem {name} : {statement} := by decide")
    lines += ["", f"end {NAMESPACE}", ""]
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    xml_path = os.path.join(XML_DIR, "eng", "acts", f"{CHAPTER}.xml")
    english_root = ET.parse(xml_path)
    structural_labels = set(load_section_labels(english_root))
    labels = list(APPROVED_SECTIONS)
    if not set(labels) <= structural_labels:
        sys.exit("A section in the approved scope is missing from the structural cache.")
    texts = provision_texts(english_root)
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(r["id"]) for r in rules]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    linked_definitions = set(definition_ids)
    for block, bindings in EXTERNAL_DEFINITIONS.items():
        required_ids = set(bindings)
        path = os.path.join(ROOT, "results", f"{block}-rules.json")
        with open(path, encoding="utf-8") as source:
            landed = json.load(source)
        present = {rule["id"] for rule in landed if rule["kind"] == "definition"}
        if not required_ids <= present:
            failures.append(f"{block}: missing definitions {sorted(required_ids - present)}")
        linked_definitions.update(required_ids & present)
    provisions = {r["provision"] for r in rules}
    expected = set(texts)
    french_xml = os.path.join(XML_DIR, "fra", "lois", f"{CHAPTER}.xml")
    french_expected = set(provision_texts(ET.parse(french_xml)))
    # French s. 739 embeds both English numbered pathways in one operative sentence.
    if french_expected != expected - {"739(a)", "739(b)"}:
        failures.append("unexpected bilingual operative provision structure")
    if provisions != expected:
        failures.append(f"approved scope mismatch: missing {sorted(expected - provisions)}, "
                        f"unexpected {sorted(provisions - expected)}")
    for r in rules:
        if r["formula"] is not None and r["formula"] != DEDUCT_RETURN:
            failures.append(f"{r['id']}: unsupported restitution formula")
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer for {CHAPTER}")
        if not (r["provision"] == r["section"]
                or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        passages = texts.get(r["provision"])
        if passages is None:
            failures.append(f"{r['id']}: no XML text for provision {r['provision']}")
            continue
        if not r["quote"] or not any(norm_text(r["quote"]) in text for text in passages):
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['provision']} text")
        governing_text = list(passages)
        parent = r["provision"]
        while "(" in parent:
            parent = parent.rsplit("(", 1)[0]
            governing_text.extend(texts.get(parent, ()))
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if not o["words"] or not any(norm_text(o["words"]) in text for text in governing_text):
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['provision']} text")
            o["targetEncoded"] = (o["kind"] != "deeming"
                                  and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in linked_definitions:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    for rid, target, kind in COMBOS:
        if not any(r["id"] == rid and any(
                o["target"] == target and o["kind"] == kind
                for o in r["overrides"]) for r in rules):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")
    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, COMBOS, SLICE)
    os.makedirs(os.path.dirname(JSON_OUT), exist_ok=True)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    n_conds = sum(len(r["conditions"]) for r in rules)
    kinds = Counter(r["kind"] for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules "
        f"({len(definition_ids)} definitions; kinds: "
        f"{dict(sorted(kinds.items()))}), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, "
        f"{n_conds} prose conditions, {len(COMBOS)} combination theorems, {len(GOLDEN)} golden theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
