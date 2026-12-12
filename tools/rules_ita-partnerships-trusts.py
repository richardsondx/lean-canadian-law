#!/usr/bin/env python3
"""Rules layer: Income Tax Act (I-3.3), block ita-partnerships-trusts:
Partnerships (ss. 96 to 103) and trusts (ss. 104 to 108, including the
21-year deemed disposition at s. 104(4)). Subsection 104(2) was encoded
in pilot-ita (Rules/IncomeTaxAct.lean) and is extended here, not redone.

Encoded by the house method: a drafted first pass against the full
official bilingual XML (English and French, I-3.3.xml), an independent
blind bilingual cross-family audit by Anthropic Claude Fable 5.2, a fix
cycle, and a clean post-fix re-judgment. Definition closure, golden
cases, and worked fact patterns were fixed before drafting.

Design Plan v2: Track A (new rules block), stage prose-encoded with
typed Expr formulas on computable provisions; prose conditions remain
in `conditions` as explicitly marked debt until lifted to typed `Cond`.

Run: python3 tools/rules_ita-partnerships-trusts.py
Then: lake build CaLaw (the slice is imported by CaLaw.lean)
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "I-3.3"
BLOCK = "ita-partnerships-trusts"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "PartnershipsTrusts.lean")
NAMESPACE = "CaLaw.Rules.PartnershipsTrusts"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def lit(x):
    return {"lit": str(x)}


def var(x):
    return {"var": x}


def add(a, b):
    return {"add": [a, b]}


def sub(a, b):
    return {"sub": [a, b]}


def mul(a, b):
    return {"mul": [a, b]}


def rate(r, e):
    return {"rate": [r, e]}


def excess(a, b):
    return {"excess": [a, b]}


def lesser(a, b):
    return {"lesser": [a, b]}


def greater(a, b):
    return {"greater": [a, b]}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def rule(rid, provision, section, kind, actor, statement, *,
         conditions=(), overrides=(), quote="",
         formula=None, amounts=(), def_links=()):
    return {
        "id": rid,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "formula": formula,
        "amounts": list(amounts),
        "defLinks": list(def_links),
    }


DATA = []

# ======================================================================
# PART 1: Partnerships — ss. 96, 97, 98, 98.1, 98.2
# ======================================================================

DATA += [
    # ------------------------------------------------------------------
    # s. 96: General rules for partnerships
    # ------------------------------------------------------------------
    rule("ITA-96-1", "96(1)", "96", "duty", "a taxpayer who is a member of a partnership",
         "Where a taxpayer is a member of a partnership, the taxpayer's income, non-capital loss, net capital loss, restricted farm loss and farm loss, if any, for a taxation year, or taxable income earned in Canada for a taxation year, shall be computed as if the partnership were a separate person resident in Canada whose taxation year were its fiscal period, carrying on each partnership activity and computing each taxable capital gain, allowable capital loss, income and loss per source (without reference to ss. 34.1, 34.2, 59(1), 59(3.2)(c.1), 66.1(1), 66.2(1), 66.4(1), and with no deduction under ITAR s. 29, 65(1), 66, 66.1, 66.2, 66.21, 66.4; farming land gains without reference to 53(1)(i); mandatory s. 37(1) SR&ED net deduction), with the taxpayer's share of partnership income and loss flowing through for the taxpayer's taxation year in which the partnership's taxation year ends (reducing a specified member's loss share by any s. 37 deduction).",
         conditions=[
             "Taxpayer is a member of a partnership",
             "Paragraph (a): partnership treated as a separate person resident in Canada",
             "Paragraph (b): taxation year of the partnership treated as its fiscal period",
             "Paragraph (c): each activity (including ownership of property) carried on as a separate person, computing (i) each taxable capital gain and allowable capital loss and (ii) each income and loss from each other source or sources in a particular place",
             "Paragraph (d): computed without reference to ss. 34.1, 34.2, 59(1), 59(3.2)(c.1), 66.1(1), 66.2(1) and 66.4(1), and with no deduction under ITAR s. 29, 65(1), 66, 66.1, 66.2, 66.21 and 66.4",
             "Paragraph (e): gain from disposition of land used in a farming business of the partnership computed without reference to paragraph 53(1)(i)",
             "Paragraph (e.1): the excess, if any, of total amounts under 37(1)(a)-(c.1) over total amounts under 37(1)(d)-(g) at year end is deducted under 37(1) by the partnership",
             "Paragraph (f): partnership income from any source flows through to the taxpayer's taxation year in which the partnership's taxation year ends, to the extent of the taxpayer's share",
             "Paragraph (g): partnership loss from any source, reduced for a specified member (s. 248(1) without para. (b)) by the partnership's s. 37 deduction for that source (and nil in any other case), flows through to the extent of the taxpayer's share",
         ],
         overrides=[
             edge("deeming", "partnership treated as a separate Canadian-resident person for income and loss computation",
                  "shall be computed as if (a) the partnership were a separate person resident in Canada",
                  "Flow-through computational fiction in paragraphs (a)-(g)."),
             edge("exception", "34.1",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  "Disapplied at partnership computation level (one edge per target)."),
             edge("exception", "34.2",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  ""),
             edge("exception", "59(1)",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  ""),
             edge("exception", "59(3.2)(c.1)",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  ""),
             edge("exception", "66.1(1)",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  ""),
             edge("exception", "66.2(1)",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  ""),
             edge("exception", "66.4(1)",
                  "as if (i) this Act were read without reference to sections 34.1 and 34.2, subsection 59(1), paragraph 59(3.2)(c.1) and subsections 66.1(1), 66.2(1) and 66.4(1)",
                  ""),
             edge("exception", "ITAR s. 29, 65(1), 66, 66.1, 66.2, 66.21 and 66.4",
                  "no deduction were permitted under any of section 29 of the Income Tax Application Rules , subsection 65(1) and sections 66, 66.1, 66.2, 66.21 and 66.4",
                  "Resource-expense deductions are taken at the partner level, not the partnership level."),
             edge("exception", "53(1)(i)",
                  "as if this Act were read without reference to paragraph 53(1)(i)",
                  "Farmland disposition gain computed without 53(1)(i) adjustment."),
             edge("exception", "paragraph (b) of definition specified member in 248(1)",
                  "if that definition were read without reference to paragraph (b) thereof",
                  "Reads specified member without para. (b) for para. (g)(ii) SR&ED loss carve-out."),
         ],
         quote="Where a taxpayer is a member of a partnership, the taxpayer’s income, non-capital loss, net capital loss, restricted farm loss and farm loss, if any, for a taxation year, or the taxpayer’s taxable income earned in Canada for a taxation year, as the case may be, shall be computed as if",
         def_links=["ITA-96-2.01", "ITA-102-2", "ITA-96-1.1"]),

    rule("ITA-96-1.01", "96(1.01)", "96", "definition", "the Act",
         "If a taxpayer ceases to be a member of a partnership at any time in a fiscal period, (a) for the purposes of s. 96(1), ss. 34.1, 101 and 103 and para. 249.1(1)(b), and notwithstanding para. 98.1(1)(d), the taxpayer is deemed to be a member of the partnership at the end of the fiscal period, and (b) for the purposes of para. 96(2.1)(b), s. 40(3.12) and subparas. 53(1)(e)(i), (viii) and 53(2)(c)(i), the partnership's fiscal period is deemed to end immediately before the s. 70(5) death disposition time (if cessation is because of death) or immediately before the time immediately before cessation (in any other case).",
         conditions=[
             "Taxpayer ceases to be a member of a partnership at any time in a fiscal period of the partnership",
             "Subparagraph (b)(i): where cessation is because of the taxpayer's death, fiscal period deemed to end immediately before the s. 70(5) deemed disposition time",
             "Subparagraph (b)(ii): in any other case, fiscal period deemed to end immediately before the time immediately before cessation",
         ],
         overrides=[
             edge("notwithstanding", "98.1(1)",
                  "and notwithstanding paragraph 98.1(1)(d)",
                  "Overrides the residual-interest non-member deeming in 98.1(1)(d)."),
             edge("deeming", "former partner deemed a member at fiscal period end for income allocation",
                  "the taxpayer is deemed to be a member of the partnership at the end of the fiscal period",
                  ""),
             edge("deeming", "partnership fiscal period deemed to end before death or cessation for ACB and at-risk rules",
                  "the fiscal period of the partnership is deemed to end",
                  ""),
         ],
         quote="If, at any time in a fiscal period of a partnership, a taxpayer ceases to be a member of the partnership",
         def_links=["ITA-96-2.01"]),

    rule("ITA-96-1.1", "96(1.1)", "96", "definition", "the Act",
         "For the purposes of s. 96(1) and ss. 34.1, 34.2, 101, 103 and 249.1, (a) where the principal activity of a partnership is carrying on a business in Canada and its members have entered into an agreement to allocate a share of the partnership's income or loss to a retiring partner (of that partnership, or of a ceased/s. 98(1)-continued predecessor partnership where the allocation agreement was made either by the predecessor's members or by members of a successor partnership joined immediately after by former members) or to the retiring partner's spouse, common-law partner, estate, heirs or a person referred to in s. 96(1.3), that person is deemed to be a member of the partnership, and (b) notwithstanding any other provision of the Act, all amounts equal to the allocated share of income or loss for a fiscal period shall be included in computing the taxpayer's income for the taxation year in which that fiscal period ends. (Bilingual note: in clause (a)(ii)(B), EN requires 'any of the members' of the predecessor to join the successor partnership whereas FR says 'les associés mentionnés à la division (A)'; also EN 'from any source or from sources in a particular place' vs FR 'provenant d'une ou de plusieurs sources en un endroit donné'.)",
         conditions=[
             "Principal activity of the partnership is carrying on a business in Canada",
             "Members have entered into an agreement to allocate a share of partnership income or loss to a taxpayer who ceased to be a member of (i) the partnership, or (ii) a predecessor partnership that ceased to exist (or would have but for s. 98(1)) where either (A) the members of that predecessor partnership or (B) the members of another partnership in which immediately after that time any of the members in (A) became members agreed to make the allocation",
             "Applies also to the retiring taxpayer's spouse, common-law partner, estate, heirs or a person referred to in s. 96(1.3)",
             "Allocated share included in income for the taxation year in which the fiscal period ends",
         ],
         overrides=[
             edge("deeming", "retiring partner or transferee deemed a member of the partnership",
                  "shall be deemed to be a member of the partnership",
                  ""),
             edge("notwithstanding", "any other provision of this Act",
                  "notwithstanding any other provision of this Act",
                  "Mandates income inclusion of allocated share in the taxation year the fiscal period ends."),
         ],
         quote="For the purposes of subsection 96(1) and sections 34.1, 34.2, 101, 103 and 249.1",
         def_links=["ITA-96-2.01"]),

    rule("ITA-96-1.11", "96(1.11)", "96", "definition", "the Act",
         "If a SIFT partnership is liable to tax for a taxation year under Part IX.1, (a) paragraph 96(1)(f) is read so that partnership income from each source is reduced by the portion of the partnership's taxable non-portfolio earnings applicable to that source (floored at nil), and (b) the partnership is deemed to have received a dividend in the taxation year from a taxable Canadian corporation equal to the amount by which its taxable non-portfolio earnings for the year exceed the Part IX.1 tax payable for the year.",
         conditions=[
             "The partnership is a SIFT partnership liable to tax for a taxation year under Part IX.1",
             "Paragraph (a) reduces each source's income under 96(1)(f) by the applicable portion of taxable non-portfolio earnings (floored at zero via 'amount, if any')",
             "Paragraph (b) deems receipt of a taxable Canadian corporation dividend equal to taxable non-portfolio earnings minus Part IX.1 tax payable",
         ],
         overrides=[
             edge("exception", "96(1)",
                  "paragraph (1)(f) is to be read as if",
                  "Modifies the source-income flow-through reading of 96(1)(f) for SIFT partnerships."),
             edge("deeming", "SIFT partnership deemed to receive a dividend from a taxable Canadian corporation",
                  "the partnership is deemed to have received a dividend in the taxation year from a taxable Canadian corporation",
                  ""),
         ],
         quote="If a SIFT partnership is liable to tax for a taxation year under Part IX.1",
         formula=excess(var("siftTaxableNonPortfolioEarnings"), var("siftPartIX1TaxPayable"))),

    rule("ITA-96-1.2", "96(1.2)", "96", "duty", "a taxpayer disposing of a s. 96(1.1) income-share right",
         "Where in a taxation year a taxpayer who has a right to a share of the income or loss of a partnership under a s. 96(1.1) agreement disposes of that right, (a) the proceeds of disposition shall be included in computing the taxpayer's income for the year, and (b) for greater certainty, the cost of each property received as consideration is its fair market value at the time of disposition.",
         conditions=[
             "Taxpayer has a right to a share of partnership income or loss under an agreement referred to in s. 96(1.1)",
             "Taxpayer disposes of that right in a taxation year",
         ],
         overrides=[
             edge("forGreaterCertainty", "cost of consideration property received on disposition of s. 96(1.1) right",
                  "for greater certainty, the cost to the taxpayer of each property received by the taxpayer as consideration for the disposition is the fair market value of the property at the time of the disposition",
                  ""),
         ],
         quote="Where in a taxation year a taxpayer who has a right to a share of the income or loss of a partnership under an agreement referred to in subsection 96(1.1) disposes of that right"),

    rule("ITA-96-1.3", "96(1.3)", "96", "permission", "a taxpayer with a s. 96(1.1) or (1.2) income inclusion",
         "Where an amount has been included in computing a taxpayer's income for a taxation year by virtue of s. 96(1.1) or 96(1.2), the taxpayer may deduct in computing income for the year the lesser of (a) the amount so included and (b) the amount, if any, by which the cost of the s. 96(1.1) right exceeds the total of all amounts in respect of that right that were deductible under s. 96(1.3) for previous taxation years (whether or not actually claimed).",
         conditions=[
             "An amount has been included in computing the taxpayer's income for the year by virtue of s. 96(1.1) or 96(1.2)",
             "Deduction is capped at the lesser of the included amount and the excess of the right's cost over all amounts that were deductible (FR 'qui étaient déductibles') in respect of that right under s. 96(1.3) for previous taxation years",
         ],
         quote="Where, by virtue of subsection 96(1.1) or 96(1.2), an amount has been included in computing a taxpayer’s income for a taxation year, there may be deducted in computing the taxpayer’s income for the year the lesser of",
         formula=lesser(var("includedRightAmount"), excess(var("costOfIncomeShareRight"), var("prior96_1_3DeductibleAmounts"))),
         def_links=["ITA-96-1.1"]),

    rule("ITA-96-1.4", "96(1.4)", "96", "definition", "the Act",
         "For the purposes of the Act, a right to a share of the income or loss of a partnership under a s. 96(1.1) agreement is deemed not to be capital property.",
         conditions=[
             "Right is a right to a share of partnership income or loss under an agreement referred to in s. 96(1.1)",
         ],
         overrides=[
             edge("deeming", "s. 96(1.1) right deemed not to be capital property",
                  "shall be deemed not to be capital property",
                  ""),
         ],
         quote="For the purposes of this Act, a right to a share of the income or loss of a partnership under an agreement referred to in subsection 96(1.1) shall be deemed not to be capital property."),

    rule("ITA-96-1.5", "96(1.5)", "96", "applicationGate", "the Act",
         "Where at the time of a taxpayer's death the taxpayer has a right to a share of the income or loss of a partnership under a s. 96(1.1) agreement, subsections 70(2) to 70(4) apply.",
         conditions=[
             "Taxpayer has a s. 96(1.1) right at the time of death",
         ],
         quote="Where, at the time of a taxpayer’s death, the taxpayer has a right to a share of the income or loss of a partnership under an agreement referred to in subsection 96(1.1), subsections 70(2) to 70(4) apply."),

    rule("ITA-96-1.6", "96(1.6)", "96", "definition", "the Act",
         "If a partnership carries on a business in Canada at any time, each taxpayer deemed by para. 96(1.1)(a) to be a member of the partnership at that time is deemed to carry on the business in Canada at that time for the purposes of s. 2(3), ss. 34.1 and 150 and (subject to s. 34.2(18)) s. 34.2.",
         conditions=[
             "Partnership carries on a business in Canada at that time",
             "Taxpayer is deemed by para. 96(1.1)(a) to be a member at that time",
         ],
         overrides=[
             edge("deeming", "deemed retiring partner deemed to carry on business in Canada",
                  "is deemed to carry on the business in Canada at that time",
                  ""),
             edge("subjectTo", "34.2(18)",
                  "subject to subsection 34.2(18)",
                  "Limits application for s. 34.2 purposes."),
         ],
         quote="If a partnership carries on a business in Canada at any time, each taxpayer who is deemed by paragraph (1.1)(a) to be a member of the partnership at that time is deemed to carry on the business in Canada at that time",
         def_links=["ITA-96-1.1"]),

    rule("ITA-96-1.7", "96(1.7)", "96", "definition", "the Act",
         "Notwithstanding s. 96(1) or s. 38, where in a particular taxation year a taxpayer is a member of a partnership with a fiscal period ending in that year, the taxpayer's taxable capital gain, allowable capital loss or allowable business investment loss determined in respect of the partnership is adjusted by the formula A × B/C (where A is the amount otherwise determined under s. 96, B is the taxpayer's relevant s. 38 inclusion fraction for the particular year, and C is the s. 38 fraction used for the partnership's fiscal period). Computation stays in prose because Expr has no variable-denominator division. (Bilingual note: EN describes A as the taxpayer's gain/loss/ABIL for the particular year otherwise determined under s. 96; FR describes A as 'la part du contribuable' of the partnership's gain/loss/ABIL.)",
         conditions=[
             "Taxpayer is a member of a partnership with a fiscal period ending in the taxpayer's particular taxation year",
             "A is the taxpayer's taxable capital gain, allowable capital loss or allowable business investment loss otherwise determined under s. 96",
             "B is the relevant fraction under para. 38(a), (a.1), (a.2), (b) or (c) for the particular year in respect of the taxpayer",
             "C is the fraction used under s. 38 for the partnership's fiscal period",
         ],
         overrides=[
             edge("notwithstanding", "96(1)",
                  "Notwithstanding subsection (1) or section 38",
                  "Adjusts partnership capital gain/loss inclusion rate to match the partner's year."),
             edge("notwithstanding", "38",
                  "Notwithstanding subsection (1) or section 38",
                  ""),
         ],
         quote="Notwithstanding subsection (1) or section 38, if in a particular taxation year of a taxpayer, the taxpayer is a member of a partnership with a fiscal period that ends in the particular year",
         def_links=["ITA-96-1.71", "ITA-96-2.01"]),

    rule("ITA-96-1.71", "96(1.71)", "96", "definition", "the Act",
         "Where the fraction C in s. 96(1.7) cannot be determined by a taxpayer for a partnership fiscal period ending before February 28, 2000 or including February 28, 2000 or October 17, 2000, C is deemed to be 3/4 (if the period ended before or began before February 28, 2000), 2/3 (if it began after February 27, 2000 and before October 18, 2000), or 1/2 (in any other case).",
         conditions=[
             "Fraction C in s. 96(1.7) cannot be determined by the taxpayer",
             "Fiscal period ended before February 28, 2000, or includes February 28, 2000 or October 17, 2000",
             "Paragraph (a): ended before or began before February 28, 2000 -> 3/4",
             "Paragraph (b): began after February 27, 2000 and before October 18, 2000 -> 2/3",
             "Paragraph (c): any other case -> 1/2",
         ],
         overrides=[
             edge("deeming", "undeterminable 2000-era partnership inclusion fraction C",
                  "the fraction is deemed to be",
                  ""),
         ],
         quote="Where the fraction referred to in the description of C in subsection (1.7) cannot be determined by a taxpayer in respect of a fiscal period of a partnership that ended before February 28, 2000, or includes February 28, 2000 or October 17, 2000",
         amounts=[
             ("deemed fraction if period ended or began before Feb 28, 2000", 3, 4),
             ("deemed fraction if period began after Feb 27, 2000 and before Oct 18, 2000", 2, 3),
             ("deemed fraction in any other case", 1, 2),
         ]),

    rule("ITA-96-1.8", "96(1.8)", "96", "definition", "the Act",
         "For the purposes of s. 56(4.1) and ss. 74.1 and 74.3, where an individual has transferred or lent property directly or indirectly (including via a trust) to a person and the property or substituted property is a partnership interest, the person's share of partnership income or loss for a fiscal period in which the person was a specified member of the partnership is deemed to be income or loss from the property or substituted property.",
         conditions=[
             "Individual transferred or lent property directly or indirectly, by means of a trust or any other means, to a person",
             "The property or substituted property is an interest in a partnership",
             "The person was a specified member of the partnership in the fiscal period",
         ],
         overrides=[
             edge("deeming", "specified member's partnership income or loss deemed income or loss from property for attribution rules",
                  "shall be deemed to be income or loss, as the case may be, from the property or substituted property",
                  ""),
         ],
         quote="For the purposes of subsection 56(4.1) and sections 74.1 and 74.3, where an individual has transferred or lent property, either directly or indirectly, by means of a trust or by any other means whatever, to a person"),

    rule("ITA-96-2", "96(2)", "96", "definition", "the Act",
         "The provisions of Subdivision J (ss. 96 to 103) shall be read and construed as if each of the assumptions in paragraphs 96(1)(a) to 96(1)(g) were made.",
         overrides=[
             edge("deeming", "Subdivision J construed on the s. 96(1)(a)-(g) partnership assumptions",
                  "shall be read and construed as if each of the assumptions in paragraphs 96(1)(a) to 96(1)(g) were made",
                  ""),
         ],
         quote="The provisions of this Subdivision shall be read and construed as if each of the assumptions in paragraphs 96(1)(a) to 96(1)(g) were made."),

    rule("ITA-96-2.01", "96(2.01)", "96", "definition", "the Act",
         "For the purposes of section 96, 'taxpayer' includes a partnership.",
         quote="For the purposes of this section, a taxpayer includes a partnership."),

    rule("ITA-96-2.1", "96(2.1)", "96", "prohibition", "a non-partnership limited partner",
         "Notwithstanding s. 96(1), where a taxpayer (other than a partnership) is at any time in a taxation year a limited partner of a partnership, the amount, if any, by which (a) the taxpayer's share of partnership non-farming business or property losses for fiscal periods ending in the year exceeds (b) the excess, if any, of (i) the taxpayer's at-risk amount at fiscal period end over the sum of (ii) investment and clean-economy tax credits added under ss. 127(8), 127.44(11), 127.45(8), 127.48(12), 127.49(8) or 127.491(12), (iii) farming business losses, and (iv) foreign resource, CEE, CDE and COGPE shares, shall (c) not be deducted in computing income for the year, (d) not be included in computing non-capital loss for the year, and (e) be deemed to be the taxpayer's limited partnership loss in respect of the partnership for the year.",
         conditions=[
             "Taxpayer is, at any time in a taxation year, a limited partner of a partnership",
             "Taxpayer is not a partnership (for tiered partnerships, para. (f) applies in ITA-96-2.1-F)",
             "Loss is from a business (other than a farming business) or from property for a fiscal period ending in the taxation year",
         ],
         overrides=[
             edge("notwithstanding", "96(1)",
                  "Notwithstanding subsection 96(1)",
                  "Caps deductible non-farming business/property losses of a limited partner at available at-risk room."),
             edge("deeming", "disallowed limited-partner loss deemed a limited partnership loss",
                  "be deemed to be the taxpayer’s limited partnership loss in respect of the partnership for the year",
                  ""),
         ],
         quote="Notwithstanding subsection 96(1), where a taxpayer is, at any time in a taxation year, a limited partner of a partnership, the amount, if any, by which",
         formula=excess(
             var("limitedPartnerLossShare"),
             excess(
                 var("atRiskAmount"),
                 add(
                     add(var("partnershipTaxCreditAdditions"), var("farmingLossShare")),
                     var("resourcePoolExpenseShare"),
                 ),
             ),
         ),
         def_links=["ITA-96-2.2", "ITA-96-2.4"]),

    rule("ITA-96-2.1-F", "96(2.1)", "96", "definition", "the Act",
         "Notwithstanding s. 96(1), where a taxpayer that is itself a partnership is at any time in a taxation year a limited partner of a partnership, the excess restricted loss amount computed under paras. 96(2.1)(a) and (b) is not deducted in computing income, is not included in computing non-capital loss, and, under para. 96(2.1)(f), reduces the tiered partnership's share of any loss of the lower-tier partnership for a fiscal period ending in the tiered partnership's taxation year from a business (other than a farming business) or from property.",
         conditions=[
             "Taxpayer is a partnership and is, at any time in a taxation year, a limited partner of a partnership",
             "Loss is from a business (other than a farming business) or from property for a fiscal period ending in the taxpayer partnership's taxation year",
         ],
         overrides=[
             edge("notwithstanding", "96(1)",
                  "Notwithstanding subsection 96(1)",
                  "Reduces tiered partnership's pass-through loss rather than creating a limited partnership loss carryforward."),
         ],
         quote="if the taxpayer is a partnership, reduce the taxpayer’s share of any loss of the partnership for a fiscal period of the partnership ending in the taxation year of the taxpayer from a business (other than a farming business) or from property.",
         formula=excess(
             var("limitedPartnerLossShare"),
             excess(
                 var("atRiskAmount"),
                 add(
                     add(var("partnershipTaxCreditAdditions"), var("farmingLossShare")),
                     var("resourcePoolExpenseShare"),
                 ),
             ),
         ),
         def_links=["ITA-96-2.01", "ITA-96-2.2", "ITA-96-2.4"]),

    rule("ITA-96-2.11", "96(2.11)", "96", "definition", "the Act",
         "For taxation years ending after February 26, 2018, (a) for applying s. 111, a taxpayer's non-capital loss or limited partnership loss for a preceding taxation year shall be determined as if s. 96(2.01) and para. 96(2.1)(f) had applied to taxation years ending before February 27, 2018, and (b) in computing the ACB of the taxpayer's partnership interest after February 26, 2018, there shall be added the portion of any non-capital loss reduction under para. (a) reasonably considered to relate to a loss deducted under subpara. 53(2)(c)(i).",
         conditions=[
             "Taxation year of the taxpayer ends after February 26, 2018",
             "Paragraph (a) applies for s. 111 carryforward calculations",
             "Paragraph (b) restores ACB after February 26, 2018 for loss reductions tied to 53(2)(c)(i) deductions",
         ],
         overrides=[
             edge("deeming", "pre-February 27, 2018 tiered-partnership losses recomputed as if 96(2.01) and 96(2.1)(f) applied",
                  "shall be determined as if subsection (2.01) and paragraph (2.1)(f) applied in respect of taxation years that end before February 27, 2018",
                  ""),
         ],
         quote="The following rules apply to taxation years of a taxpayer that end after February 26, 2018:",
         def_links=["ITA-96-2.01", "ITA-96-2.1-F"]),

    rule("ITA-96-2.2", "96(2.2)", "96", "definition", "the Act",
         "For the purposes of s. 96 and ss. 111, 127, 127.44, 127.45, 127.47, 127.48, 127.49 and 127.491, the at-risk amount of a limited partner at any particular time is the amount, if any, by which the total of (a) the ACB of the partnership interest (computed under s. 96(2.3) where applicable), (b) if at fiscal period end, the partner's income share under subpara. 53(1)(e)(i), and (b.1) if at fiscal period end, the subpara. 53(1)(e)(viii) amount, exceeds the total of (c) amounts owing to the partnership or a non-arm's-length person/partnership by the taxpayer or a non-arm's-length person/partnership (other than amounts deducted under 53(2)(c)(i.3) or s. 143.2), and (d) loss-reduction amounts or benefits (subject to enumerated exceptions for resource pools, arm's-length ordinary-course liability insurance, death, excluded amounts, and Reg. 6202.1(5) excluded obligations). Paragraphs (e) and (f) establish floor valuations for greater certainty (FMV of exchangeable property; total unpaid loan and outstanding amounts under a guarantee/indemnity). (Bilingual note: EN para. (f) lists 'guarantee, security or similar indemnity or covenant' whereas FR lists 'garantie, indemnité ou engagement semblable' without a separate term for 'security'.)",
         conditions=[
             "Taxpayer is a limited partner of the partnership at the particular time",
             "Paragraphs (b) and (b.1) apply only where the particular time is the end of the fiscal period of the partnership",
             "Paragraph (c) excludes amounts deducted under subpara. 53(2)(c)(i.3) or s. 143.2",
             "Paragraph (d) excludes amounts included in J of CCEE (66.1(6)), M of CCDE (66.2(5)), or I of CCOGPE (66.4(5)), and entitlements under (i) arm's-length ordinary-course liability insurance, (iii) death, (vi) amounts not otherwise in at-risk amount, or (vii) Reg. 6202.1(5) excluded obligations",
             "Paragraph (e): exchange right benefit is at least FMV of the other property (otherwise than on death)",
             "Paragraph (f): guarantee/indemnity benefit is at least unpaid loan/obligation plus all other outstanding amounts",
         ],
         overrides=[
             edge("forGreaterCertainty", "minimum valuation of exchange-right benefit under para. 96(2.2)(e)",
                  "for greater certainty the amount or benefit to which the taxpayer or the person is entitled under the agreement or arrangement is considered to be not less than the fair market value of the other property at that time",
                  ""),
             edge("forGreaterCertainty", "minimum valuation of guarantee or indemnity benefit under para. 96(2.2)(f)",
                  "for greater certainty the amount or benefit to which the taxpayer or the person is entitled under the guarantee or indemnity at any particular time is considered to be not less than the total of the unpaid amount of the loan or obligation at that time and all other amounts outstanding in respect of the loan or obligation at that time",
                  ""),
         ],
         quote="the at-risk amount of a taxpayer, in respect of a partnership of which the taxpayer is a limited partner, at any particular time is the amount, if any, by which the total of",
         formula=excess(
             add(
                 add(var("partnerInterestAcb"), var("fiscalPeriodIncomeShare")),
                 var("subpara53_1_e_viiiAmount"),
             ),
             add(
                 var("amountsOwingToPartnershipOrNonArmsLength"),
                 var("lossReductionBenefitAmount"),
             ),
         ),
         def_links=["ITA-96-2.3", "ITA-96-2.4", "ITA-96-2.6", "ITA-96-2.7"]),

    rule("ITA-96-2.3", "96(2.3)", "96", "definition", "the Act",
         "For the purposes of s. 96(2.2), where a taxpayer acquired a partnership interest from a transferor other than the partnership, the ACB of the interest is computed as if its cost were the lesser of (a) the taxpayer's cost otherwise determined and (b) the greater of (i) the transferor's ACB immediately before the transfer and (ii) nil; where the transferor's ACB cannot be determined, it is deemed equal to the total of paras. 96(2.2)(c) and (d) immediately after the transfer (the typed formula encodes the known-transferor-ACB branch; the undeterminable branch substitutes para. (c) + para. (d) for transferorAcb).",
         conditions=[
             "Taxpayer acquired the partnership interest from a transferor other than the partnership",
             "If transferor's ACB cannot be determined, transferor's ACB is deemed equal to the sum of paras. 96(2.2)(c) and (d) immediately after the acquisition",
         ],
         overrides=[
             edge("deeming", "secondary-market partnership interest cost capped for s. 96(2.2) at-risk amount",
                  "the adjusted cost base to the taxpayer of that interest shall be computed as if the cost to the taxpayer of the interest were the lesser of",
                  ""),
             edge("deeming", "undeterminable transferor ACB deemed equal to paras. 96(2.2)(c) and (d) total",
                  "it shall be deemed to be equal to the total of the amounts determined in respect of the taxpayer under paragraphs 96(2.2)(c) and 96(2.2)(d) immediately after that time",
                  ""),
         ],
         quote="For the purposes of subsection 96(2.2), where a taxpayer has acquired the taxpayer’s partnership interest at any time from a transferor other than the partnership",
         formula=lesser(var("taxpayerCostOtherwiseDetermined"), greater(var("transferorAcb"), lit(0))),
         def_links=["ITA-96-2.2"]),

    rule("ITA-96-2.4", "96(2.4)", "96", "definition", "the Act",
         "For the purposes of s. 96 and ss. 111, 127, 127.44, 127.45, 127.47, 127.48, 127.49 and 127.491, a partner at a particular time is a 'limited partner' if the interest is not an exempt interest (s. 96(2.5)) and, at that time or within three years after, (a) the member's liability is limited by law (carving out statutory limited liability partnerships protecting only against another member's or employee/agent/representative's negligence, misconduct or fault), (b) the member or a non-arm's-length person is entitled to a para. 96(2.2)(d) loss-reduction benefit (read without subparas. (ii) and (vi)), (c) a reason for the member's existence is to limit liability and not to carry on a non-investment business most effectively, or (d) there is a disposition agreement/arrangement with a main reason of avoiding s. 96(2.4). (Bilingual note: EN para. (a) LLP carve-out restricts the statutory shield to liability 'only' for 'negligent acts or omissions, from misconduct or from fault', whereas FR 'actes ou omissions négligents ou de fautes' omits 'uniquement' and a separate 'misconduct' term; the narrower EN reading is the shared meaning under R. v. Daoust.)",
         conditions=[
             "Member's partnership interest is not an exempt interest under s. 96(2.5) at that time",
             "Applies at the particular time or within 3 years after that time",
             "Paragraph (a): liability limited by governing law, excluding statutory LLP shields limited to negligence, misconduct or fault of another member, employee, agent or representative",
             "Paragraph (b): entitlement to a para. 96(2.2)(d) benefit read without subparas. (ii) and (vi)",
             "Paragraph (c): one reason for member's existence is limiting liability and not carrying on a business (other than an investment business) in the most effective manner",
             "Paragraph (d): agreement or arrangement to dispose of a partnership interest with one of the main reasons being avoidance of s. 96(2.4)",
         ],
         overrides=[
             edge("exception", "limited liability partnership statutory liability shield",
                  "except by operation of a provision of a statute of Canada or a province that limits the member’s liability only for debts, obligations and liabilities of the partnership, or any member of the partnership, arising from negligent acts or omissions, from misconduct or from fault",
                  "Carves out ordinary professional LLPs from para. (a)."),
         ],
         quote="a taxpayer who is a member of a partnership at a particular time is a limited partner of the partnership at that time if the member’s partnership interest is not an exempt interest (within the meaning assigned by subsection (2.5)) at that time and if, at that time or within three years after that time",
         amounts=[("look-forward window in years", 3, 1)],
         def_links=["ITA-96-2.2", "ITA-96-2.5"]),

    rule("ITA-96-2.5", "96(2.5)", "96", "definition", "the Act",
         "For the purposes of s. 96(2.4), an 'exempt interest' in a partnership means a prescribed partnership interest or an interest in a partnership continuously carrying on an active business or rental/leasing income activity since immediately before February 26, 1986 with no substantial post-February 25, 1986 capital contribution or indebtedness increase, subject to safe harbours in paras. (a)-(c) (pre-February 26, 1986 written agreements, pre-February 26, 1986 prospectuses/registration statements, or non-expansion use for February 25, 1986 activity) and deeming/exclusion rules in paras. (d)-(e).",
         conditions=[
             "Prescribed partnership interest, OR active business / rental-leasing activity continuously since immediately before February 26, 1986 without substantial capital contribution or indebtedness increase after February 25, 1986",
             "Safe harbours (a)-(c): pre-Feb 26, 1986 written-agreement expenditure/repayment, pre-Feb 26, 1986 filed prospectus/registration statement, or non-expansion use",
             "Paragraph (d): prospectus partnership treated as actively carrying on business until earlier of closing date and January 1, 1987",
             "Paragraph (e): tax-consequence-conditional expenditure not satisfied or waived before June 12, 1986 is not treated as required",
         ],
         overrides=[
             edge("deeming", "pre-1986 prospectus partnership treated as actively carrying on business until closing or Jan 1, 1987",
                  "shall be considered to have been actively carrying on a business on a regular and a continuous basis immediately before February 26, 1986 and continuously thereafter until the earlier of the closing date, if any, stipulated in the document referred to in that paragraph and January 1, 1987",
                  ""),
         ],
         quote="For the purposes of subsection 96(2.4), an exempt interest in a partnership at any time means a prescribed partnership interest or an interest in a partnership that was actively carrying on business on a regular and a continuous basis immediately before February 26, 1986"),

    rule("ITA-96-2.6", "96(2.6)", "96", "definition", "the Act",
         "For the purposes of para. 96(2.2)(c), where an amount owing by a taxpayer or a non-arm's-length person is repaid as part of a series of loans or other transactions and repayments, the amount owing is deemed not to have been repaid.",
         conditions=[
             "Amount owing by taxpayer or a non-arm's-length person is repaid",
             "Established by subsequent events or otherwise that repayment was part of a series of loans or other transactions and repayments",
         ],
         overrides=[
             edge("deeming", "repayment in a series of loans and repayments deemed not made for para. 96(2.2)(c)",
                  "the amount owing shall be deemed not to have been repaid",
                  ""),
         ],
         quote="For the purposes of paragraph 96(2.2)(c), where at any time an amount owing by a taxpayer or a person with whom the taxpayer does not deal at arm’s length is repaid"),

    rule("ITA-96-2.7", "96(2.7)", "96", "definition", "the Act",
         "For the purposes of para. 96(2.2)(a), where a taxpayer contributes capital to a partnership and the partnership or a non-arm's-length person/partnership makes a loan to the taxpayer or a non-arm's-length person or repays the capital contribution as part of a series of loans or other transactions and repayments, the contribution of capital is deemed not to have been made to the extent of the loan or repayment.",
         conditions=[
             "Taxpayer makes a contribution of capital to a partnership",
             "Partnership or non-arm's-length person/partnership makes a loan to taxpayer or non-arm's-length person, or repays the capital contribution",
             "Established by subsequent events or otherwise to be part of a series of loans or other transactions and repayments",
             "Extent limit: deemed not made to the extent of the loan or repayment",
         ],
         overrides=[
             edge("deeming", "artificial capital contribution deemed not made to the extent of back-to-back loan or repayment",
                  "the contribution of capital shall be deemed not to have been made to the extent of the loan or repayment, as the case may be",
                  ""),
         ],
         quote="For the purposes of paragraph 96(2.2)(a), where at any time a taxpayer makes a contribution of capital to a partnership"),

    rule("ITA-96-3", "96(3)", "96", "applicationGate", "the Act",
         "Where a member of a partnership makes or executes an agreement, designation or election under any of the listed provisions (including ss. 10.1(1), 13(4)/(4.2)/(16), 18.2(1) excluded interest, 20(9), 21(1)-(4), 22, 29(1), 34, 37(8)(a)(ii)(B), 44(1)/(6), 50(1), 80(5)/(9)-(11), 80.04, 86.1(2), 88(3.1)/(3.3)/(3.5), 90(3), 95(4) relevant cost base, 97(2), 139.1(16)/(17), 249.1(4)/(6)) that would otherwise be valid, (a) it is not valid unless made/executed on behalf of all members during the fiscal period by a taxpayer with authority to act for the partnership, (b) if valid, every other member during the fiscal period is deemed to have made or executed it, and (c) notwithstanding para. (a), any deemed agreement, designation or election under para. (b) is deemed valid for that other person.",
         conditions=[
             "Taxpayer was a member of the partnership at any time in the fiscal period",
             "Agreement, designation or election is under one of the enumerated provisions relevant to computing partnership income",
             "Subparagraph (a)(i): must be made or executed on behalf of the taxpayer and each other person who was a member during the fiscal period",
             "Subparagraph (a)(ii): taxpayer must have had authority to act for the partnership",
         ],
         overrides=[
             edge("deeming", "valid authorized partnership election deemed made by every other member",
                  "each other person who was a member of the partnership during the fiscal period shall be deemed to have made or executed the agreement, designation or election",
                  ""),
             edge("notwithstanding", "96(3)",
                  "notwithstanding paragraph 96(3)(a)",
                  "Paragraph (c) confirms validity of each other member's deemed election despite para. (a)."),
             edge("deeming", "other member's deemed election deemed valid",
                  "shall be deemed to be a valid agreement, designation or election made or executed by that person",
                  ""),
         ],
         quote="If a taxpayer who was a member of a partnership at any time in a fiscal period has, for any purpose relevant to the computation of the taxpayer’s income from the partnership for the fiscal period, made or executed an agreement, designation or election"),

    rule("ITA-96-4", "96(4)", "96", "duty", "taxpayers making an election under s. 97(2) or 98(3)",
         "Any election under s. 97(2) or s. 98(3) shall be made on or before the earliest filing-due day under s. 150 of any taxpayer making the election for the taxation year in which the transaction occurred.",
         conditions=[
             "Election is under s. 97(2) or s. 98(3)",
             "Deadline is the earliest day on or before which any electing taxpayer is required to file a return under s. 150 for the taxation year of the transaction",
         ],
         quote="Any election under subsection 97(2) or 98(3) shall be made on or before the day that is the earliest of the days on or before which any taxpayer making the election is required to file a return of income pursuant to section 150"),

    rule("ITA-96-5", "96(5)", "96", "permission", "taxpayers late-filing a s. 97(2) or 98(3) election within 3 years",
         "Where a s. 97(2) or s. 98(3) election was not made by the s. 96(4) deadline (after May 6, 1974), it is deemed to have been made on time if, on or before the day that is 3 years after that deadline, (a) the election is made in prescribed form and (b) an estimate of the late-filing penalty is paid when the election is made.",
         conditions=[
             "Election under s. 97(2) or 98(3) was not made on or before the s. 96(4) deadline",
             "The s. 96(4) deadline was after May 6, 1974",
             "Made in prescribed form on or before the day that is 3 years after the s. 96(4) deadline",
             "Estimate of the s. 96(6) penalty paid when the election is made",
         ],
         overrides=[
             edge("deeming", "late election filed within 3 years with penalty estimate deemed timely",
                  "the election shall be deemed to have been made on that day",
                  ""),
         ],
         quote="Where an election referred to in subsection 96(4) was not made on or before the day on or before which the election was required by that subsection to be made and that day was after May 6, 1974",
         amounts=[("late-filing window in years", 3, 1)]),

    rule("ITA-96-5.1", "96(5.1)", "96", "power", "the Minister",
         "Where in the Minister's opinion the circumstances are just and equitable to (a) permit a s. 97(2) or 98(3) election to be made more than 3 years after the s. 96(4) deadline or (b) permit a s. 97(2) election to be amended, the election or amended election is deemed made on the s. 96(4) deadline if (c) made in prescribed form and (d) an estimate of the penalty is paid when made; on an amendment, the prior election is deemed not to have been effective.",
         conditions=[
             "In the opinion of the Minister, circumstances are just and equitable",
             "Paragraph (a): s. 97(2) or 98(3) election after 3 years past s. 96(4) deadline; or Paragraph (b): amendment of a s. 97(2) election",
             "Paragraph (c): election or amended election made in prescribed form",
             "Paragraph (d): estimate of the penalty paid when made",
         ],
         overrides=[
             edge("deeming", "Minister-permitted late or amended election deemed timely",
                  "the election or amended election shall be deemed to have been made on the day on or before which the election was so required to be made",
                  ""),
             edge("deeming", "superseded original s. 97(2) election deemed not effective",
                  "that election shall be deemed not to have been effective",
                  ""),
         ],
         quote="Where, in the opinion of the Minister, the circumstances of a case are such that it would be just and equitable",
         amounts=[("threshold past due date in years", 3, 1)]),

    rule("ITA-96-6-A", "96(6)(a)", "96", "penalty", "the taxpayer making a late or amended s. 97(2) election",
         "For a late or amended election under s. 97(2) referred to in para. 96(5)(a) or 96(5.1)(c), the penalty is the lesser of (i) 1/4 of 1% per month (or part of a month) from the s. 96(4) deadline to the filing day of the excess of the property's FMV at disposition over the agreed amount, and (ii) $100 per month (or part of a month) during that period, not exceeding $8,000. (Bilingual note: EN period 'commencing with the day on or before which the election is required' vs FR 'commençant au plus tard le jour où le paragraphe (4) exigerait que ce choix soit fait'.)",
         conditions=[
             "Late or amended election is made under s. 97(2) pursuant to para. 96(5)(a) or 96(5.1)(c)",
             "Months counted include each month or part of a month from the s. 96(4) deadline to the filing day",
         ],
         quote="where the election or amended election is made under subsection 97(2), an amount equal to the lesser of",
         formula=lesser(
             mul(rate("1/400", excess(var("propertyFmvAtDisposition"), var("agreedElectionAmount"))), var("lateMonths")),
             lesser(lit(8000), mul(lit(100), var("lateMonths"))),
         ),
         amounts=[
             ("monthly percentage rate (1/4 of 1%)", 1, 400),
             ("per-month dollar rate", 100, 1),
             ("maximum dollar cap", 8000, 1),
         ]),

    rule("ITA-96-6-B", "96(6)(b)", "96", "penalty", "the persons making a late s. 98(3) election",
         "For a late election under s. 98(3) referred to in para. 96(5)(a) or 96(5.1)(c), the penalty is the lesser of (i) 1/4 of 1% per month (or part of a month) from the s. 96(4) deadline to the filing day of the excess of total money and FMV of partnership property received as consideration over total proceeds of disposition determined under para. 98(3)(a), and (ii) $100 per month (or part of a month) during that period, not exceeding $8,000. (Bilingual note: EN period 'commencing with the day' vs FR 'commençant au plus tard le jour'.)",
         conditions=[
             "Late election is made under s. 98(3) pursuant to para. 96(5)(a) or 96(5.1)(c)",
             "Months counted include each month or part of a month from the s. 96(4) deadline to the filing day",
         ],
         quote="where the election is made under subsection 98(3), an amount equal to the lesser of",
         formula=lesser(
             mul(rate("1/400", excess(var("totalConsiderationReceivedOnCessation"), var("totalProceedsUnder98_3_a"))), var("lateMonths")),
             lesser(lit(8000), mul(lit(100), var("lateMonths"))),
         ),
         amounts=[
             ("monthly percentage rate (1/4 of 1%)", 1, 400),
             ("per-month dollar rate", 100, 1),
             ("maximum dollar cap", 8000, 1),
         ]),

    rule("ITA-96-7-MIN", "96(7)", "96", "duty", "the Minister",
         "The Minister shall, with all due dispatch, examine each late or amended election referred to in para. 96(5)(a) or 96(5.1)(c), assess the penalty payable and send a notice of assessment to the taxpayer or persons.",
         conditions=[
             "Election or amended election referred to in para. 96(5)(a) or 96(5.1)(c)",
         ],
         quote="The Minister shall, with all due dispatch, examine each election and amended election referred to in paragraph 96(5)(a) or 96(5.1)(c), assess the penalty payable and send a notice of assessment to the taxpayer or persons, as the case may be"),

    rule("ITA-96-7-PAY", "96(7)", "96", "duty", "the taxpayer or electing persons",
         "The taxpayer or electing persons shall pay forthwith to the Receiver General the amount, if any, by which the penalty assessed under s. 96(7) exceeds the total of all amounts previously paid on account of that penalty.",
         conditions=[
             "Penalty has been assessed under s. 96(7)",
         ],
         quote="shall pay forthwith to the Receiver General the amount, if any, by which the penalty so assessed exceeds the total of all amounts previously paid on account of that penalty.",
         formula=excess(var("assessedElectionPenalty"), var("priorElectionPenaltyPayments"))),

    rule("ITA-96-8", "96(8)", "96", "definition", "the Act",
         "Where a Canadian resident becomes a member of a partnership, or a partner becomes resident in Canada, and immediately before that time no member was resident in Canada, then for computing partnership income for fiscal periods ending after that time: (a) for depreciable property (other than taxable Canadian property), no pre-entry amounts enter A, C, D or F–I of UCC (s. 13(21)), and property held at that time is deemed acquired immediately after at a capital cost equal to the lesser of FMV and capital cost otherwise determined; (b) for non-Canadian-business inventory or non-TCP non-depreciable capital property held at that time, cost is deemed immediately after to be the lesser of FMV and cost otherwise determined; and (c) any pre-entry disposition loss (other than Canadian-business inventory or TCP) is deemed nil.",
         conditions=[
             "A person resident in Canada becomes a member of a partnership, or an existing member becomes resident in Canada",
             "Immediately before that time, no member of the partnership is resident in Canada",
             "Applies for computing partnership income for fiscal periods ending after that time",
             "Paragraph (a) excludes taxable Canadian property; paragraph (b) excludes inventory of a business carried on in Canada and taxable Canadian property; paragraph (c) excludes inventory of a business carried on in Canada and taxable Canadian property",
         ],
         overrides=[
             edge("deeming", "foreign partnership depreciable property cost written down to lesser of FMV and capital cost",
                  "the property shall be deemed to have been acquired, immediately after the particular time, by the partnership at a capital cost equal to the lesser of its fair market value and its capital cost to the partnership otherwise determined",
                  ""),
             edge("deeming", "foreign partnership inventory and non-depreciable capital property cost written down to lesser of FMV and cost",
                  "its cost to the partnership shall be deemed to be, immediately after the particular time, equal to the lesser of its fair market value and its cost to the partnership otherwise determined",
                  ""),
             edge("deeming", "foreign partnership pre-entry disposition loss deemed nil",
                  "shall be deemed to be nil",
                  ""),
         ],
         quote="For the purposes of this Act, where at a particular time a person resident in Canada becomes a member of a partnership, or a person who is a member of a partnership becomes resident in Canada, and immediately before the particular time no member of the partnership is resident in Canada",
         formula=lesser(var("propertyFmv"), var("costOtherwiseDetermined"))),

    rule("ITA-96-9", "96(9)", "96", "definition", "the Act",
         "For applying s. 96(8) and s. 96(9), (a) where one of the main reasons a member of a partnership is resident in Canada is to avoid s. 96(8), that member is deemed not to be resident in Canada, and (b) for tiered partnerships, where a particular (upper-tier) partnership is a member of another (lower-tier) partnership, each person or partnership that is, becomes, or ceases to be a member of the particular (upper-tier) partnership is deemed to be, become, or cease to be a member of that other (lower-tier) partnership at the same time.",
         conditions=[
             "Paragraph (a): reasonably considered that one of the main reasons a partner is resident in Canada is to avoid s. 96(8)",
             "Paragraph (b): a particular partnership is a member of another partnership at that time",
         ],
         overrides=[
             edge("deeming", "avoidance resident partner deemed non-resident for s. 96(8)",
                  "the member is deemed not to be resident in Canada",
                  ""),
             edge("deeming", "look-through membership for tiered partnerships under s. 96(8)",
                  "each person or partnership that is, at that time, a member of the particular partnership is deemed to be a member of the other partnership at that time",
                  "Subparagraphs (b)(i)-(iii) also deem becoming and ceasing to be a member."),
         ],
         quote="For the purposes of applying subsection (8) and this subsection"),

    # ------------------------------------------------------------------
    # s. 97: Contribution of property to partnership
    # ------------------------------------------------------------------
    rule("ITA-97-1", "97(1)", "97", "definition", "the Act",
         "Where after 1971 a partnership acquires property from a taxpayer who was immediately after that time a member of the partnership, the partnership is deemed to have acquired the property at fair market value and the taxpayer is deemed to have disposed of it for proceeds equal to that fair market value.",
         conditions=[
             "Acquisition occurs after 1971",
             "Transferor taxpayer is, immediately after the acquisition, a member of the partnership",
         ],
         overrides=[
             edge("deeming", "partnership deemed to acquire contributed property at FMV and partner deemed to dispose at FMV",
                  "the partnership shall be deemed to have acquired the property at an amount equal to its fair market value at that time and the taxpayer shall be deemed to have disposed of the property for proceeds equal to that fair market value",
                  ""),
         ],
         quote="Where at any time after 1971 a partnership has acquired property from a taxpayer who was, immediately after that time, a member of the partnership"),

    rule("ITA-97-2", "97(2)", "97", "permission", "a taxpayer and all other members of a Canadian partnership",
         "Notwithstanding any other provision of the Act other than s. 97(3) and s. 13(21.2), where a taxpayer disposes of capital property, Canadian or foreign resource property, or inventory (excluding a s. 10.1(5) eligible derivative if s. 10.1(6) applies) to a partnership that is immediately after a Canadian partnership of which the taxpayer is a member, and all members jointly elect in prescribed form within the s. 96(4) deadline, (a) paras. 85(1)(a) to (f) apply with partnership terminology substitutions, (b) ACB adjustments apply under ITA-97-2-B1 and ITA-97-2-B2, and (c) if the transferred property was taxable Canadian property, the partnership interest received is deemed taxable Canadian property for 60 months after the disposition.",
         conditions=[
             "Property is capital property, Canadian resource property, foreign resource property or inventory (excluding an eligible derivative under s. 10.1(5) where s. 10.1(6) applies)",
             "Partnership is immediately after the disposition a Canadian partnership of which the taxpayer is a member",
             "Taxpayer and all other members of the partnership jointly elect in prescribed form within the s. 96(4) time",
             "Paragraph (c): 60-month taxable Canadian property taint if transferred property was taxable Canadian property",
         ],
         overrides=[
             edge("notwithstanding", "any other provision of this Act",
                  "Notwithstanding any other provision of this Act other than subsections (3) and 13(21.2)",
                  "Overrides s. 97(1) FMV disposition rule and general provisions, except s. 97(3) and s. 13(21.2)."),
             edge("subjectTo", "97(3)",
                  "other than subsections (3) and 13(21.2)",
                  ""),
             edge("subjectTo", "13(21.2)",
                  "other than subsections (3) and 13(21.2)",
                  ""),
             edge("deeming", "paras. 85(1)(a)-(f) adapted to partnership rollovers",
                  "the provisions of paragraphs 85(1)(a) to 85(1)(f) apply to the disposition as if",
                  ""),
             edge("deeming", "partnership interest received for TCP deemed TCP for 60 months",
                  "the interest in the partnership received by the taxpayer as consideration for the property is deemed to be, at any time that is within 60 months after the disposition, taxable Canadian property of the taxpayer",
                  ""),
         ],
         quote="Notwithstanding any other provision of this Act other than subsections (3) and 13(21.2), where a taxpayer at any time disposes of any property",
         amounts=[("taxable Canadian property taint period in months", 60, 1)],
         def_links=["ITA-102-1"]),

    rule("ITA-97-2-B1", "97(2)(b)(i)", "97", "duty", "the electing taxpayer",
         "On a valid s. 97(2) rollover, in computing at any time after the disposition the ACB of the taxpayer's partnership interest immediately after the disposition, there shall be added the amount, if any, by which the taxpayer's proceeds of disposition of the property exceed the FMV at disposition of non-partnership-interest consideration received.",
         conditions=[
             "Valid election under s. 97(2) applies to the disposition",
         ],
         quote="there shall be added the amount, if any, by which the taxpayer’s proceeds of disposition of the property exceed the fair market value, at the time of the disposition, of the consideration (other than an interest in the partnership) received by the taxpayer for the property",
         formula=excess(var("electedProceedsOfDisposition"), var("nonPartnershipConsiderationFmv"))),

    rule("ITA-97-2-B2", "97(2)(b)(ii)", "97", "duty", "the electing taxpayer",
         "On a valid s. 97(2) rollover, in computing at any time after the disposition the ACB of the taxpayer's partnership interest immediately after the disposition, there shall be deducted the amount, if any, by which the FMV at disposition of non-partnership-interest consideration received exceeds the FMV of the disposed property at disposition.",
         conditions=[
             "Valid election under s. 97(2) applies to the disposition",
         ],
         quote="there shall be deducted the amount, if any, by which the fair market value, at the time of the disposition, of the consideration (other than an interest in the partnership) received by the taxpayer for the property so disposed of by the taxpayer exceeds the fair market value of the property at the time of the disposition",
         formula=excess(var("nonPartnershipConsiderationFmv"), var("propertyFmvAtDisposition"))),

    rule("ITA-97-3", "97(3)", "97", "applicationGate", "the Act",
         "Subsection 97(2) does not apply to a disposition of property to a partnership if, as part of a series including an acquisition of control of a taxable Canadian corporation (subsidiary) by another (parent), a s. 88(1) wind-up or s. 87(11) vertical amalgamation, and a para. 88(1)(d) bump designation on a partnership interest, the disposition occurs after control acquisition, involves property described in clauses (A)-(C) of B in subpara. 88(1)(d)(ii.1) (or a partnership interest holding such property), and the subsidiary is or holds a direct or indirect interest in the taxpayer.",
         conditions=[
             "Paragraph (a): series includes control acquisition of subsidiary by parent, 88(1) wind-up or 87(11) amalgamation, and 88(1)(d) designation on a partnership interest",
             "Paragraph (b): disposition occurs after acquisition of control of the subsidiary",
             "Paragraph (c): property is in clauses (A)-(C) of B in 88(1)(d)(ii.1), or a partnership interest directly/indirectly holding such property",
             "Paragraph (d): subsidiary is the taxpayer or had a direct or indirect interest in the taxpayer before the disposition",
         ],
         overrides=[
             edge("exception", "97(2)",
                  "Subsection (2) does not apply to a disposition of a property by a taxpayer to a particular partnership",
                  "Denies s. 97(2) rollover to prevent post-acquisition-of-control s. 88(1)(d) bump stuffing."),
         ],
         quote="Subsection (2) does not apply to a disposition of a property by a taxpayer to a particular partnership if"),

    rule("ITA-97-4", "97(4)", "97", "definition", "the Act",
         "Where s. 97(2) applies to a partnership's acquisition of depreciable property from a partner and the partner's capital cost exceeds the proceeds of disposition, for ss. 13 and 20 and CCA regulations under para. 20(1)(a), (a) the partnership's capital cost is deemed equal to the partner's capital cost and (b) the excess is deemed previously allowed as CCA to the partnership.",
         conditions=[
             "Subsection 97(2) applied to acquisition of depreciable property by partnership from a taxpayer who was immediately after a member",
             "Capital cost to the taxpayer exceeds the taxpayer's proceeds of disposition",
         ],
         overrides=[
             edge("deeming", "partnership inherits partner's historical capital cost under para. 97(4)(a)",
                  "the capital cost to the partnership of the property shall be deemed to be the amount that was the capital cost thereof to the taxpayer",
                  ""),
             edge("deeming", "excess of capital cost over proceeds deemed prior CCA under para. 97(4)(b)",
                  "the excess shall be deemed to have been allowed to the partnership in respect of the property under regulations made under paragraph 20(1)(a)",
                  ""),
         ],
         quote="Where subsection 97(2) has been applicable in respect of the acquisition of any depreciable property by a partnership from a taxpayer who was, immediately after the taxpayer disposed of the property, a member of the partnership"),

    rule("ITA-97-5", "97(5)", "97", "definition", "the Act",
         "Where s. 97(2) applies to a partnership's acquisition of depreciable property from an individual whose cost was included in computing an apprentice/tradesperson tool deduction under para. 8(1)(r) or (s), and the individual's original cost (ignoring s. 8(7)) exceeds the individual's proceeds of disposition, (a) the partnership's capital cost is deemed equal to the individual's original cost and (b) the excess is deemed previously deducted by the partnership under para. 20(1)(a).",
         conditions=[
             "Subsection 97(2) applied to acquisition of depreciable property by partnership from an individual",
             "Cost of property to the individual was included in computing an amount under para. 8(1)(r) or (s)",
             "Individual's original cost (without reference to s. 8(7)) exceeds proceeds of disposition",
         ],
         overrides=[
             edge("deeming", "partnership inherits individual's original tool cost under para. 97(5)(a)",
                  "the capital cost to the partnership of the property is deemed to be equal to the individual’s original cost",
                  ""),
             edge("deeming", "excess over proceeds deemed prior CCA under para. 97(5)(b)",
                  "is deemed to have been deducted by the partnership under paragraph 20(1)(a) in respect of the property",
                  ""),
         ],
         quote="If subsection (2) has applied in respect of the acquisition at any particular time of any depreciable property by a partnership from an individual, the cost of the property to the individual was included in computing an amount under paragraph 8(1)(r) or (s)"),

    # ------------------------------------------------------------------
    # s. 98: Disposition of partnership property and wind-up rollovers
    # ------------------------------------------------------------------
    rule("ITA-98-1", "98(1)", "98", "definition", "the Act",
         "For the purposes of the Act, where but for s. 98(1) a partnership would after 1971 be regarded as having ceased to exist, (a) until all partnership property and substituted property has been distributed to the persons entitled by law, the partnership is deemed not to have ceased to exist and each former partner is deemed not to have ceased to be a partner, and (b) each person's right to share in that property is deemed to be an interest in the partnership.",
         conditions=[
             "Partnership would otherwise be regarded as having ceased to exist after 1971",
             "Applies until all partnership property and substituted property has been distributed to the persons entitled by law to receive it",
         ],
         overrides=[
             edge("deeming", "dissolved partnership deemed to continue until full property distribution",
                  "the partnership shall be deemed not to have ceased to exist, and each person who was a partner shall be deemed not to have ceased to be a partner",
                  ""),
             edge("deeming", "right to share in undistributed partnership property deemed a partnership interest",
                  "the right of each such person to share in that property shall be deemed to be an interest in the partnership",
                  ""),
         ],
         quote="For the purposes of this Act, where, but for this subsection, at any time after 1971 a partnership would be regarded as having ceased to exist, the following rules apply:"),

    rule("ITA-98-1-C", "98(1)(c)", "98", "definition", "the Act",
         "Notwithstanding s. 40(3), where a partnership is continued by s. 98(1) and at the end of a fiscal period the total s. 53(2) ACB deductions for a partnership interest exceed the sum of the interest's cost and total s. 53(1) ACB additions, the excess is deemed to be a gain of the taxpayer for the taxation year including that fiscal period end from a disposition of the interest at that time.",
         conditions=[
             "Partnership is continued under s. 98(1)",
             "Measured at the end of a fiscal period of the partnership",
             "Total s. 53(2) deductions exceed cost plus total s. 53(1) additions",
         ],
         overrides=[
             edge("notwithstanding", "40(3)",
                  "notwithstanding subsection 40(3)",
                  "Triggers negative-ACB gain recognition on a continuing s. 98(1) partnership interest."),
             edge("deeming", "negative ACB excess on s. 98(1) partnership interest deemed a capital gain",
                  "the amount of the excess shall be deemed to be a gain of the taxpayer for the taxpayer’s taxation year that includes that time from a disposition at that time of that interest",
                  ""),
         ],
         quote="notwithstanding subsection 40(3), where at the end of a fiscal period of the partnership, in respect of an interest in the partnership",
         formula=excess(var("subsection53_2Deductions"), add(var("interestCostForAcb"), var("subsection53_1Additions")))),

    rule("ITA-98-2", "98(2)", "98", "definition", "the Act",
         "Subject to ss. 98(3), 98(5) and 85(3), where after 1971 a partnership disposes of property to a taxpayer who was immediately before that time a member of the partnership, the partnership is deemed to have disposed of the property for FMV proceeds and the taxpayer is deemed to have acquired it at FMV.",
         conditions=[
             "Disposition occurs after 1971",
             "Acquiring taxpayer was immediately before the disposition a member of the partnership",
         ],
         overrides=[
             edge("subjectTo", "98(3)",
                  "Subject to subsections 98(3) and 98(5) and 85(3)",
                  "Yields to the s. 98(3) undivided-interest rollover, s. 98(5) sole-proprietor rollover, and s. 85(3) corporate rollover."),
             edge("subjectTo", "98(5)",
                  "Subject to subsections 98(3) and 98(5) and 85(3)",
                  ""),
             edge("subjectTo", "85(3)",
                  "Subject to subsections 98(3) and 98(5) and 85(3)",
                  ""),
             edge("deeming", "partnership distribution to partner deemed at FMV for both partnership and partner",
                  "the partnership shall be deemed to have disposed of the property for proceeds equal to its fair market value at that time and the taxpayer shall be deemed to have acquired the property at an amount equal to that fair market value",
                  ""),
         ],
         quote="Subject to subsections 98(3) and 98(5) and 85(3), where at any time after 1971 a partnership has disposed of property to a taxpayer who was, immediately before that time, a member of the partnership"),

    rule("ITA-98-3", "98(3)", "98", "permission", "all former members of a dissolved Canadian partnership",
         "Where after 1971 a Canadian partnership ceases to exist and distributes all its property to its former members so each holds an equal percentage undivided interest or civil-law undivided right in every distributed property, and all former members jointly elect in prescribed form within the s. 96(4) deadline, (a) each person's proceeds of disposition of the partnership interest are the greater of ACB immediately before cessation and money received plus the person's percentage of partnership cost amounts; (b) each person's cost of each undivided interest is the person's percentage of the partnership's cost amount plus any para. (c) bump; (e) depreciable property historical capital cost and deemed prior CCA carry over proportionately; and (f) the partnership is deemed to dispose of each property at its cost amount.",
         conditions=[
             "Canadian partnership ceases to exist after 1971",
             "All partnership property distributed to persons who were members immediately before cessation",
             "Each member receives an identical percentage undivided interest (or civil-law undivided right) in every distributed property",
             "Each member jointly elects in prescribed form within the s. 96(4) time",
             "Subject to s. 98(4) (does not apply where s. 98(5) or 85(3) applies)",
         ],
         overrides=[
             edge("deeming", "dissolving partner's deemed proceeds of disposition under para. 98(3)(a)",
                  "each such person’s proceeds of the disposition of the person’s interest in the partnership shall be deemed to be an amount equal to the greater of",
                  ""),
             edge("deeming", "partner's deemed cost of distributed undivided property interest under para. 98(3)(b)",
                  "the cost to each such person of that person’s undivided interest or right in each such property is deemed to be an amount equal to the total of",
                  ""),
             edge("deeming", "proportionate capital cost carryover under para. 98(3)(e)(i)",
                  "the capital cost to the person of the person’s undivided interest or right in the property is deemed to be the person’s percentage of the amount that was the capital cost to the partnership of the property",
                  ""),
             edge("deeming", "excess over deemed cost deemed prior CCA under para. 98(3)(e)(ii)",
                  "the excess is deemed to have been allowed to the person in respect of the property under regulations made under paragraph 20(1)(a)",
                  ""),
             edge("deeming", "partnership deemed to dispose of distributed property at cost amount under para. 98(3)(f)",
                  "the partnership shall be deemed to have disposed of each such property for proceeds equal to the cost amount to the partnership of the property immediately before its distribution",
                  ""),
         ],
         quote="If at any particular time after 1971 a Canadian partnership has ceased to exist and all the partnership property has been distributed to persons who were members of the partnership immediately before that time",
         formula=greater(var("partnerInterestAcb"), add(var("moneyReceivedOnCessation"), var("memberShareOfPropertyCostAmounts"))),
         def_links=["ITA-102-1"]),

    rule("ITA-98-3-C", "98(3)(c)", "98", "definition", "the Act",
         "Under a s. 98(3) dissolution rollover, where a partner's ACB exceeds money plus share of cost amounts (subpara. (b)(ii) excess), the partner may designate a bump on non-depreciable capital property not exceeding (i) the excess of the partner's percentage of FMV over percentage of cost amount and (ii) in total across all such properties, the subpara. (b)(ii) excess. Under subpara. (c)(i.1), if the distributed property is an interest in another partnership, the partner's percentage of FMV is deemed reduced by the formula A − B, where A is the unadjusted percentage of FMV and B is the portion of appreciation attributable to depreciable property, Canadian/foreign resource property, or non-capital/non-resource property held directly or indirectly by that other partnership. (By ITA s. 257, A − B is floored at zero when negative. Bilingual divergence in element B of s. 98(3)(c)(i.1): EN compares 'the person's percentage of the fair market value' against 'the person's percentage of the cost amount', whereas FR compares 'son pourcentage de la juste valeur marchande' against 'le coût indiqué' of the whole property without multiplying by the person's percentage.)",
         conditions=[
             "Property is capital property (other than depreciable property, including leasehold interests and options excluded by s. 98(7)) of the partnership",
             "Subparagraph (c)(i): designated bump per property cannot exceed excess of partner's percentage of FMV over percentage of cost amount",
             "Subparagraph (c)(i.1): where property is an interest in another partnership, percentage of FMV is deemed A − B to strip appreciation from underlying depreciable, resource, or non-capital property",
             "Subparagraph (c)(ii): aggregate designated bumps across all eligible capital properties cannot exceed the subpara. (b)(ii) excess",
         ],
         overrides=[
             edge("deeming", "deemed FMV ceiling A - B for distributed lower-tier partnership interest under 98(3)(c)(i.1)",
                  "the person’s percentage of the fair market value of the property immediately after its distribution to the person is deemed to be determined by the formula A − B",
                  ""),
         ],
         quote="if such property is a membership interest in a partnership (in this subparagraph referred to as the “other partnership”), the person’s percentage of the fair market value of the property immediately after its distribution to the person is deemed to be determined by the formula",
         formula=excess(var("memberPercentageFmv"), var("attributableNonCapitalAppreciation")),
         def_links=["ITA-98-7"]),

    rule("ITA-98-4", "98(4)", "98", "applicationGate", "the Act",
         "Subsection 98(3) is not applicable in any case in which subsection 98(5) or subsection 85(3) is applicable.",
         conditions=[
             "Subsection 98(5) or subsection 85(3) applies",
         ],
         overrides=[
             edge("exception", "98(3)",
                  "Subsection 98(3) is not applicable in any case in which subsection 98(5) or 85(3) is applicable.",
                  ""),
         ],
         quote="Subsection 98(3) is not applicable in any case in which subsection 98(5) or 85(3) is applicable."),

    rule("ITA-98-5", "98(5)", "98", "definition", "the Act",
         "Where after 1971 a Canadian partnership ceases to exist and within 3 months exactly one former member (the 'proprietor') carries on the partnership business alone and continues to use partnership property received as proceeds of disposition of the partnership interest, (a) the proprietor's proceeds of disposition are the greater of total ACB (own interest plus interests acquired under para. (g)) and total partnership cost amount of received property plus other proceeds, (b) the proprietor's cost of each property is its partnership cost amount plus any para. (c) bump, (e) depreciable property historical capital cost and deemed prior CCA carry over, (f) the partnership is deemed to dispose of each property at cost amount, and (g) where all other partners disposed of their interests to the proprietor, the proprietor is deemed to have acquired partnership interests rather than partnership property.",
         conditions=[
             "Canadian partnership ceases to exist after 1971",
             "Within 3 months after cessation, one (and not more than one) former member carries on the partnership business alone",
             "Proprietor continues to use partnership property received as proceeds of disposition of the partnership interest in the course of the business",
         ],
         overrides=[
             edge("deeming", "sole proprietor's deemed proceeds of disposition under para. 98(5)(a)",
                  "the proprietor’s proceeds of disposition of the proprietor’s interest in the partnership shall be deemed to be an amount equal to the greater of",
                  ""),
             edge("deeming", "sole proprietor's deemed cost of received property under para. 98(5)(b)",
                  "the cost to the proprietor of each such property shall be deemed to be an amount equal to the total of",
                  ""),
             edge("deeming", "capital cost carryover under para. 98(5)(e)(i)",
                  "the capital cost to the proprietor of the property shall be deemed to be the amount that was the capital cost to the partnership of the property",
                  ""),
             edge("deeming", "excess over deemed cost deemed prior CCA under para. 98(5)(e)(ii)",
                  "the excess shall be deemed to have been allowed to the proprietor in respect of the property under regulations made under paragraph 20(1)(a)",
                  ""),
             edge("deeming", "partnership deemed to dispose of property at cost amount under para. 98(5)(f)",
                  "the partnership shall be deemed to have disposed of each such property for proceeds equal to the cost amount to the partnership of the property immediately before the particular time",
                  ""),
             edge("deeming", "buyout of all other partners deemed acquisition of partnership interests under para. 98(5)(g)",
                  "the proprietor shall be deemed at that time to have acquired partnership interests from those other persons and not to have acquired any property that was property of the partnership",
                  ""),
         ],
         quote="Where at any particular time after 1971 a Canadian partnership has ceased to exist and within 3 months after the particular time one, but not more than one, of the persons who were, immediately before the particular time, members of the partnership",
         formula=greater(var("proprietorTotalInterestAcb"), add(var("partnershipPropertyCostAmounts"), var("otherProceedsOfDisposition"))),
         amounts=[("business continuation window in months", 3, 1)],
         def_links=["ITA-102-1"]),

    rule("ITA-98-5-C", "98(5)(c)", "98", "definition", "the Act",
         "Under a s. 98(5) sole-proprietorship continuation rollover, where the proprietor's total ACB exceeds cost amounts plus other proceeds (subpara. (b)(ii) excess), the proprietor may designate a bump on non-depreciable capital property capped per property at FMV minus partnership cost amount and in aggregate at the subpara. (b)(ii) excess. Under subpara. (c)(i.1), for a membership interest in another partnership, FMV is deemed determined by A − B stripping appreciation attributable to depreciable, resource, or non-capital/non-resource property held directly or indirectly by that other partnership. (By ITA s. 257, A − B is floored at zero when negative.)",
         conditions=[
             "Property received by the proprietor is capital property (other than depreciable property, including leasehold interests and options under s. 98(7))",
             "Subparagraph (c)(i): designated bump per property cannot exceed excess of FMV immediately after cessation over partnership cost amount immediately before",
             "Subparagraph (c)(i.1): for a lower-tier partnership interest, FMV is deemed A − B stripping appreciation from underlying depreciable, resource, or non-capital property",
             "Subparagraph (c)(ii): total designated bumps across all eligible capital properties cannot exceed subpara. (b)(ii) excess",
         ],
         overrides=[
             edge("deeming", "deemed FMV ceiling A - B for lower-tier partnership interest under 98(5)(c)(i.1)",
                  "the fair market value of the property immediately after the particular time is deemed to be determined by the formula A − B",
                  ""),
         ],
         quote="if such property is a membership interest in a partnership (in this subparagraph referred to as the “other partnership”), the fair market value of the property immediately after the particular time is deemed to be determined by the formula",
         formula=excess(var("propertyFmv"), var("attributableNonCapitalAppreciation")),
         def_links=["ITA-98-7"]),

    rule("ITA-98-6", "98(6)", "98", "definition", "the Act",
         "Where a Canadian partnership (predecessor) ceases to exist after 1971 and at or before that time all its property is transferred to another Canadian partnership (new partnership) whose only members were members of the predecessor partnership, the new partnership is deemed a continuation of the predecessor and each member's interest in the new partnership is deemed a continuation of the member's interest in the predecessor.",
         conditions=[
             "Predecessor is a Canadian partnership that ceases to exist after 1971",
             "All property of the predecessor partnership is transferred at or before cessation to another Canadian partnership",
             "The only members of the new partnership were members of the predecessor partnership",
         ],
         overrides=[
             edge("deeming", "new partnership and member interests deemed a continuation of predecessor partnership",
                  "the new partnership shall be deemed to be a continuation of the predecessor partnership and any member’s partnership interest in the new partnership shall be deemed to be a continuation of the member’s partnership interest in the predecessor partnership",
                  ""),
         ],
         quote="Where a Canadian partnership (in this subsection referred to as the “predecessor partnership”) has ceased to exist at any particular time after 1971",
         def_links=["ITA-102-1"]),

    rule("ITA-98-7", "98(7)", "98", "definition", "the Act",
         "For the purposes of paragraphs 98(3)(c) and 98(5)(c), a leasehold interest in a depreciable property and an option to acquire a depreciable property are depreciable properties.",
         quote="For the purposes of paragraphs (3)(c) and (5)(c), a leasehold interest in a depreciable property and an option to acquire a depreciable property are depreciable properties."),

    # ------------------------------------------------------------------
    # ss. 98.1 and 98.2: Residual interest in partnership & death
    # ------------------------------------------------------------------
    rule("ITA-98.1-1", "98.1(1)", "98.1", "definition", "the Act",
         "Where after 1971 a taxpayer ceases to be a member of a partnership, (a) until all rights to receive partnership property in satisfaction of the partnership interest (other than a s. 96(1.1) income-share right) are satisfied in full, the interest ('residual interest') is, subject to ss. 70, 110.6 and 128.1 and notwithstanding any other section, deemed not disposed of and to continue as a partnership interest; (b) if all rights are satisfied before fiscal period end, disposition is deferred until fiscal period end notwithstanding para. (a); and (d) the holder of a residual interest is deemed not to be a member of the partnership (except for ss. 110.1(4) and 118.1(8) under para. (b), or except for s. 85(3) in any other case).",
         conditions=[
             "Taxpayer ceased to be a member of a partnership after 1971",
             "Excludes rights under a s. 96(1.1) income-share agreement",
             "Paragraph (b): full satisfaction before end of fiscal period defers deemed disposition to end of fiscal period",
             "Paragraph (d)(i): if residual interest arises by para. (b), deemed non-member except for ss. 110.1(4) and 118.1(8); (d)(ii): in any other case, deemed non-member except for s. 85(3)",
         ],
         overrides=[
             edge("subjectTo", "70",
                  "subject to sections 70, 110.6 and 128.1 but notwithstanding any other section of this Act",
                  "Yields to ss. 70, 110.6, and 128.1 (one edge per target)."),
             edge("subjectTo", "110.6",
                  "subject to sections 70, 110.6 and 128.1 but notwithstanding any other section of this Act",
                  ""),
             edge("subjectTo", "128.1",
                  "subject to sections 70, 110.6 and 128.1 but notwithstanding any other section of this Act",
                  ""),
             edge("notwithstanding", "any other section of this Act",
                  "subject to sections 70, 110.6 and 128.1 but notwithstanding any other section of this Act",
                  ""),
             edge("deeming", "residual interest deemed not disposed of and continuing as a partnership interest",
                  "deemed not to have been disposed of by the taxpayer and to continue to be an interest in the partnership",
                  ""),
             edge("notwithstanding", "98.1(1)",
                  "notwithstanding paragraph 98.1(1)(a)",
                  "Paragraph (b) defers deemed disposition to end of fiscal period when satisfied before period end."),
             edge("deeming", "residual interest satisfied before fiscal period end deemed not disposed of until fiscal period end",
                  "be deemed not to have disposed of the taxpayer’s residual interest until the end of that fiscal period",
                  ""),
             edge("deeming", "holder of a residual interest deemed not to be a member of the partnership",
                  "be deemed not to be a member of the partnership",
                  ""),
         ],
         quote="Where, but for this subsection, at any time after 1971 a taxpayer has ceased to be a member of a partnership of which the taxpayer was a member immediately before that time"),

    rule("ITA-98.1-1-C", "98.1(1)(c)", "98.1", "definition", "the Act",
         "Notwithstanding s. 40(3), where at the end of a partnership fiscal period the total s. 53(2) ACB deductions in respect of a residual interest exceed the cost of the residual interest plus total s. 53(1) additions, the excess is deemed to be a gain of the taxpayer for the taxation year including that time from a disposition of the residual interest at that time.",
         conditions=[
             "Taxpayer holds a residual interest under s. 98.1(1)",
             "Measured at the end of a fiscal period of the partnership",
         ],
         overrides=[
             edge("notwithstanding", "40(3)",
                  "notwithstanding subsection 40(3)",
                  "Recognizes negative ACB on a residual interest as a capital gain."),
             edge("deeming", "negative ACB excess on residual interest deemed a capital gain",
                  "the amount of the excess shall be deemed to be a gain of the taxpayer, for the taxpayer’s taxation year that includes that time, from a disposition at that time of that residual interest",
                  ""),
         ],
         quote="notwithstanding subsection 40(3), where at the end of a fiscal period of the partnership, in respect of a residual interest in the partnership",
         formula=excess(var("subsection53_2Deductions"), add(var("interestCostForAcb"), var("subsection53_1Additions")))),

    rule("ITA-98.1-2", "98.1(2)", "98.1", "definition", "the Act",
         "Where an original partnership has ceased to exist (or would have ceased to exist but for s. 98(1)) while a taxpayer held para. 98.1(1)(a) residual rights and the members of another partnership agree to satisfy all or part of those rights, that other partnership is deemed to be a continuation of the original partnership for para. 98.1(1)(a).",
         conditions=[
             "Original partnership has ceased to exist or would have ceased to exist but for s. 98(1)",
             "Taxpayer held para. 98.1(1)(a) rights at that time",
             "Members of another partnership agree to satisfy all or part of those rights",
         ],
         overrides=[
             edge("deeming", "assuming partnership deemed a continuation of original partnership for para. 98.1(1)(a)",
                  "that other partnership shall, for the purposes of that paragraph, be deemed to be a continuation of the original partnership",
                  ""),
         ],
         quote="Where a partnership (in this subsection referred to as the “original partnership”) has or would but for subsection 98(1) have ceased to exist at a time when a taxpayer had rights described in paragraph 98.1(1)(a)",
         def_links=["ITA-98.1-1"]),

    rule("ITA-98.2-DEATH", "98.2", "98.2", "definition", "the Act",
         "Where by virtue of an individual's death a taxpayer acquires a partnership interest to which s. 98.1 applied immediately before death, (a) the taxpayer is deemed to have acquired a right to receive partnership property and not a partnership interest, (b) at a cost equal to the deceased's proceeds of disposition under para. 70(5)(a) or (6)(d), and (c) section 43 does not apply to the right.",
         conditions=[
             "Acquisition occurs by virtue of the death of an individual",
             "Section 98.1 applied to the partnership interest immediately before death",
         ],
         overrides=[
             edge("deeming", "inherited residual interest deemed a right to receive partnership property under para. 98.2(a)",
                  "the taxpayer shall be deemed to have acquired a right to receive partnership property and not to have acquired an interest in a partnership",
                  ""),
             edge("deeming", "cost of inherited right deemed equal to s. 70(5)(a)/(6)(d) proceeds under para. 98.2(b)",
                  "the taxpayer shall be deemed to have acquired the right referred to in paragraph 98.2(a) at a cost equal to the amount determined to be the proceeds of disposition",
                  ""),
             edge("exception", "43",
                  "section 43 is not applicable to the right",
                  "Disapplies partial-disposition ACB allocation under s. 43."),
         ],
         quote="Where by virtue of the death of an individual a taxpayer has acquired a property that was an interest in a partnership to which, immediately before the individual’s death, section 98.1 applied"),
]

# ======================================================================
# PART 2: Partnerships (cont.) — ss. 99, 100, 101, 102, 103
# ======================================================================

DATA += [
    # ------------------------------------------------------------------
    # s. 99: Fiscal period of terminated partnership
    # ------------------------------------------------------------------
    rule("ITA-99-1", "99(1)", "99", "definition", "the Act",
         "Subject to s. 99(2), if at any particular time in a partnership's fiscal period the partnership would, if the Act were read without reference to s. 98(1), have ceased to exist, the fiscal period is deemed to have ended immediately before the time that is immediately before that particular time.",
         conditions=[
             "Partnership would have ceased to exist at the particular time if the Act were read without reference to s. 98(1)",
         ],
         overrides=[
             edge("subjectTo", "99(2)",
                  "Subject to subsection (2)",
                  "Yields to individual partner's election under s. 99(2) to keep the original fiscal period end."),
             edge("deeming", "terminated partnership fiscal period deemed to end immediately before cessation",
                  "the fiscal period is deemed to have ended immediately before the time that is immediately before that particular time",
                  ""),
         ],
         quote="Subject to subsection (2), if, at any particular time in a fiscal period of a partnership, the partnership would, if this Act were read without reference to subsection 98(1), have ceased to exist"),

    rule("ITA-99-2", "99(2)", "99", "permission", "an individual who was a member of a terminated partnership",
         "Where an individual was a member of a partnership that has or would (but for s. 98(1)) have ceased to exist during a fiscal period, for computing the individual's income the individual may elect (if s. 249.1(4) does not apply to the partnership) that the fiscal period be deemed to have ended immediately before the time when it would have ended had the partnership not ceased to exist.",
         conditions=[
             "Member is an individual",
             "Partnership has ceased to exist or would have ceased to exist but for s. 98(1)",
             "Subsection 249.1(4) does not apply in respect of the partnership",
             "Election must satisfy validity gates in ss. 99(3) and 99(4)",
         ],
         overrides=[
             edge("deeming", "fiscal period deemed to end at normal scheduled end for electing individual",
                  "be deemed to have ended immediately before the time when the fiscal period of the partnership would have ended if the partnership had not so ceased to exist",
                  ""),
         ],
         quote="Where an individual was a member of a partnership that, at any time in a fiscal period of a partnership, has or would have, but for subsection 98(1), ceased to exist"),

    rule("ITA-99-3", "99(3)", "99", "applicationGate", "the Act",
         "An election under s. 99(2) is not valid unless the individual was resident in Canada at the time when the partnership's fiscal period would, if the election were valid, be deemed to have ended.",
         conditions=[
             "Individual must be resident in Canada at the deemed fiscal period end under s. 99(2)",
         ],
         overrides=[
             edge("subjectTo", "99(2)",
                  "An election under subsection 99(2) is not valid unless",
                  "Residence validity gate on s. 99(2)."),
         ],
         quote="An election under subsection 99(2) is not valid unless the individual was resident in Canada at the time when the fiscal period of the partnership would, if the election were valid, be deemed to have ended."),

    rule("ITA-99-4", "99(4)", "99", "applicationGate", "the Act",
         "An election under s. 99(2) is not valid if, for the individual's taxation year in which the fiscal period would otherwise have ended (but would not end if the s. 99(2) election were valid), the individual elects to apply the ITAR multi-fiscal-period rules.",
         conditions=[
             "Individual elects ITAR multi-fiscal-period rules for the taxation year in which the fiscal period would otherwise have ended",
         ],
         overrides=[
             edge("subjectTo", "99(2)",
                  "An election under subsection 99(2) is not valid if",
                  "Mutually exclusive with ITAR multi-fiscal-period relief."),
         ],
         quote="An election under subsection 99(2) is not valid if, for the individual’s taxation year in which a fiscal period of the partnership would not, if the election were valid, be deemed to have ended"),

    # ------------------------------------------------------------------
    # s. 100: Disposition of interest in partnership
    # ------------------------------------------------------------------
    rule("ITA-100-1", "100(1)", "100", "definition", "the Act",
         "If as part of a transaction, event or series a taxpayer disposes of a partnership interest and an interest in the partnership is acquired by a person or partnership described in any of paras. 100(1.1)(a) to (d), then notwithstanding para. 38(a), the taxpayer's taxable capital gain from the disposition is deemed to be the total of (a) 1/2 of the portion of the capital gain reasonably attributable to increases in value of partnership non-depreciable capital property held directly or indirectly through partnerships, and (b) the whole (100%) of the remaining portion of the capital gain.",
         conditions=[
             "Taxpayer disposes of an interest in a partnership as part of a transaction, event or series",
             "An interest in the partnership is acquired by a person or partnership described in paras. 100(1.1)(a)-(d)",
             "Subject to de minimis (s. 100(1.2)) and Canadian permanent establishment non-resident exception (s. 100(1.3))",
         ],
         overrides=[
             edge("notwithstanding", "38(a)",
                  "notwithstanding paragraph 38(a)",
                  "Raises inclusion rate from 1/2 to 100% on the non-capital-property appreciation portion of the gain."),
             edge("deeming", "taxable capital gain on disposition of partnership interest to tax-exempt or non-resident",
                  "the taxpayer’s taxable capital gain for a taxation year from the disposition of the interest is deemed to be the total of",
                  ""),
         ],
         quote="If, as part of a transaction or event or series of transactions or events, a taxpayer disposes of an interest in a partnership and an interest in the partnership is acquired by a person or partnership described in any of paragraphs (1.1)(a) to (d), then notwithstanding paragraph 38(a)",
         formula=add(rate("1/2", var("nonDepreciableCapitalPropertyGainPortion")), var("remainingCapitalGainPortion")),
         amounts=[("inclusion rate for non-depreciable capital property portion", 1, 2)],
         def_links=["ITA-100-1.5"]),

    rule("ITA-100-1.1", "100(1.1)", "100", "applicationGate", "the Act",
         "Subject to s. 100(1.2), s. 100(1) applies to a disposition of a partnership interest if acquired by (a) a s. 149 tax-exempt person, (b) a non-resident person, (c) another partnership to the extent the interest can reasonably be considered held at the time of its acquisition by the other partnership, indirectly through one or more partnerships, by a s. 149 tax-exempt, a non-resident, or a non-MFT Canadian-resident trust in which tax-exempts or non-MFT trusts hold (directly or indirectly through partnerships) >10% of total beneficiary interest FMV, or (d) a non-MFT Canadian-resident trust to the extent it has a s. 149 tax-exempt beneficiary, a partnership in which tax-exempts/non-MFT trusts hold (directly or indirectly through partnerships) >10% of total interest FMV, or another non-MFT trust in which tax-exempts/partnerships/non-MFT trusts hold >10% of total beneficiary interest FMV.",
         conditions=[
             "Paragraph (a): s. 149 tax-exempt person",
             "Paragraph (b): non-resident person",
             "Paragraph (c): another partnership (tested at the time of its acquisition by the other partnership; indirect look-through through one or more partnerships to tax-exempt, non-resident, or Canadian-resident non-MFT trust with >10% tax-exempt/non-MFT-trust beneficiary FMV)",
             "Paragraph (d): Canadian-resident non-MFT trust (look-through to tax-exempt, partnership with >10% direct/indirect tax-exempt/non-MFT-trust FMV, or non-MFT trust with >10% tax-exempt/partnership/non-MFT-trust FMV)",
             "In ss. 100(1.1) and (1.2), 'interest as a beneficiary' has the s. 108(1) meaning (beneficiary)",
         ],
         overrides=[
             edge("subjectTo", "100(1.2)",
                  "Subject to subsection (1.2), subsection (1) applies in respect of a disposition of a partnership interest by a taxpayer",
                  "Yields to 10% de minimis rule in s. 100(1.2)."),
             edge("subjectTo", "100(1)",
                  "subsection (1) applies in respect of a disposition of a partnership interest by a taxpayer if the interest is acquired by",
                  "Application gate fixing when s. 100(1) applies."),
         ],
         quote="Subject to subsection (1.2), subsection (1) applies in respect of a disposition of a partnership interest by a taxpayer if the interest is acquired by",
         amounts=[("look-through FMV threshold (> 10%)", 10, 100)],
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-100-1.2", "100(1.2)", "100", "applicationGate", "the Act",
         "Subsection 100(1) does not apply to a disposition of a partnership interest to a partnership or trust described in para. 100(1.1)(c) or (d) — other than a discretionary trust where income or capital distributions depend on the exercise or non-exercise of any discretionary power — if the extent to which s. 100(1) would otherwise apply under s. 100(1.1) does not exceed 10% of the taxpayer's interest.",
         conditions=[
             "Acquirer is a partnership or trust described in para. 100(1.1)(c) or (d)",
             "Acquirer is not a discretionary trust",
             "Extent to which s. 100(1) would otherwise apply does not exceed 10% of the taxpayer's interest",
         ],
         overrides=[
             edge("exception", "100(1)",
                  "Subsection (1) does not apply to a taxpayer’s disposition of a partnership interest to a partnership or trust described in paragraph (1.1)(c) or (d)",
                  "De minimis carve-out (<= 10%) for non-discretionary look-through partnerships and trusts."),
         ],
         quote="Subsection (1) does not apply to a taxpayer’s disposition of a partnership interest to a partnership or trust described in paragraph (1.1)(c) or (d)",
         amounts=[("de minimis cap (<= 10%)", 10, 100)],
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-100-1.3", "100(1.3)", "100", "applicationGate", "the Act",
         "Subsection 100(1) does not apply to a disposition of a partnership interest to a non-resident person (para. 100(1.1)(b)) if (a) partnership property is used immediately before and after acquisition in carrying on business through one or more permanent establishments in Canada and (b) the total FMV of that property is at least 90% of the total FMV of all partnership property.",
         conditions=[
             "Disposition is to a non-resident person under para. 100(1.1)(b)",
             "Partnership property used immediately before and immediately after acquisition in carrying on business through one or more Canadian permanent establishments",
             "FMV of such property is at least 90% of total FMV of all partnership property",
         ],
         overrides=[
             edge("exception", "100(1)",
                  "Subsection (1) does not apply in respect of a disposition of an interest in a partnership by a taxpayer to a person referred to in paragraph (1.1)(b)",
                  "Carves out active Canadian-PE partnerships (>= 90% FMV) on sales to non-residents."),
         ],
         quote="Subsection (1) does not apply in respect of a disposition of an interest in a partnership by a taxpayer to a person referred to in paragraph (1.1)(b) if",
         amounts=[("minimum Canadian PE property FMV share (>= 90%)", 90, 100)]),

    rule("ITA-100-1.4", "100(1.4)", "100", "applicationGate", "the Act",
         "Subsection 100(1.5) applies in respect of a taxpayer's partnership interest if (a) it is reasonable to conclude that one of the purposes of a dilution, reduction or alteration of the interest was to avoid s. 100(1) and (b) as part of the same transaction, event or series, a person or partnership described in paras. 100(1.1)(a)-(d) acquires, increases or alters an interest in the partnership.",
         conditions=[
             "Reasonable to conclude one of the purposes of a dilution, reduction or alteration was to avoid s. 100(1)",
             "Same transaction, event or series includes acquisition, increase or alteration of a partnership interest by a para. 100(1.1)(a)-(d) person or partnership",
         ],
         overrides=[
             edge("subjectTo", "100(1.5)",
                  "Subsection (1.5) applies in respect of a taxpayer’s interest in a partnership if",
                  "Triggers anti-avoidance deemed disposition under s. 100(1.5)."),
         ],
         quote="Subsection (1.5) applies in respect of a taxpayer’s interest in a partnership if"),

    rule("ITA-100-1.5", "100(1.5)", "100", "definition", "the Act",
         "Where s. 100(1.5) applies (via s. 100(1.4)), for s. 100(1) purposes: (a) the taxpayer is deemed to have disposed of a partnership interest at the time of dilution, reduction or alteration, (b) the taxpayer is deemed to have a capital gain equal to the excess of the interest's FMV immediately before over its FMV immediately after, and (c) the para. 100(1.4)(b) person or partnership is deemed to have acquired a partnership interest as part of the same series.",
         conditions=[
             "Triggered by s. 100(1.4)",
             "Applies for the purposes of s. 100(1)",
         ],
         overrides=[
             edge("deeming", "diluted partner deemed to dispose of partnership interest under para. 100(1.5)(a)",
                  "the taxpayer is deemed to have disposed of an interest in the partnership at the time of the dilution, reduction or alteration",
                  ""),
             edge("deeming", "diluted partner deemed to have capital gain equal to FMV drop under para. 100(1.5)(b)",
                  "the taxpayer is deemed to have a capital gain from the disposition equal to the amount by which the fair market value of the particular interest immediately before the dilution, reduction or alteration exceeds its fair market value immediately thereafter",
                  ""),
             edge("deeming", "acquiring person/partnership deemed to have acquired partnership interest in series under para. 100(1.5)(c)",
                  "is deemed to have acquired an interest in the partnership as part of the transaction or event or series of transactions or events",
                  ""),
         ],
         quote="If this subsection applies in respect of a particular interest in a partnership of a taxpayer, then for the purposes of subsection (1)",
         formula=excess(var("interestFmvBeforeDilution"), var("interestFmvAfterDilution"))),

    rule("ITA-100-2", "100(2)", "100", "definition", "the Act",
         "In computing a taxpayer's gain for a taxation year from the disposition of a partnership interest, there shall be included, in addition to the s. 40(1) gain, the amount, if any, by which (a) total s. 53(2) ACB deductions required immediately before disposition exceed (b) cost of the interest plus total s. 53(1) ACB additions (negative ACB inclusion). (Bilingual note: EN says amounts 'required by subsection 53(2) to be deducted' whereas FR says 'déductibles'.)",
         conditions=[
             "Taxpayer disposes of an interest in a partnership in a taxation year",
             "Added in addition to the gain determined under s. 40(1)",
         ],
         quote="In computing a taxpayer’s gain for a taxation year from the disposition of an interest in a partnership, there shall be included, in addition to the amount thereof determined under subsection 40(1), the amount, if any, by which",
         formula=excess(var("subsection53_2Deductions"), add(var("interestCostForAcb"), var("subsection53_1Additions")))),

    rule("ITA-100-2.1", "100(2.1)", "100", "definition", "the Act",
         "Where on an amalgamation or merger a partnership interest owned by a predecessor corporation becomes property of the new corporation and the predecessor was not related to the new corporation, the predecessor is deemed to have disposed of the interest to the new corporation immediately before amalgamation for proceeds equal to ACB, and the new corporation is deemed to have acquired it immediately after at a cost equal to those proceeds.",
         conditions=[
             "Partnership interest owned by a predecessor corporation becomes property of the new corporation on an amalgamation or merger",
             "Predecessor corporation was not related to the new corporation",
         ],
         overrides=[
             edge("deeming", "unrelated amalgamating predecessor deemed to dispose of partnership interest at ACB",
                  "the predecessor corporation shall be deemed to have disposed of the interest in the partnership to the new corporation immediately before the amalgamation or merger for proceeds of disposition equal to the adjusted cost base",
                  ""),
             edge("deeming", "new corporation deemed to acquire partnership interest at cost equal to predecessor's proceeds",
                  "the new corporation shall be deemed to have acquired the interest in the partnership from the predecessor corporation immediately after that time at a cost equal to the proceeds of disposition",
                  ""),
         ],
         quote="Where, as a result of an amalgamation or merger, an interest in a partnership owned by a predecessor corporation has become property of the new corporation formed as a result of the amalgamation or merger"),

    rule("ITA-100-3", "100(3)", "100", "definition", "the Act",
         "Where by virtue of an individual's death a taxpayer acquires property that was a partnership interest immediately before death (other than a s. 98.1 residual interest) and the taxpayer is not and does not become a member of the partnership, (a) the taxpayer is deemed to have acquired a right to receive partnership property and not a partnership interest, (b) at a cost equal to the deceased's proceeds of disposition under para. 70(5)(a) or 70(6)(d), and (c) section 43 does not apply to the right.",
         conditions=[
             "Acquisition occurs by virtue of an individual's death",
             "Property was a partnership interest immediately before death (excluding interests to which s. 98.1 applied)",
             "Taxpayer is not a member of the partnership and does not become a member by reason of the acquisition",
         ],
         overrides=[
             edge("deeming", "non-partner heir deemed to acquire a right to receive partnership property under para. 100(3)(a)",
                  "the taxpayer shall be deemed to have acquired a right to receive partnership property and not to have acquired an interest in a partnership",
                  ""),
             edge("deeming", "cost of right deemed equal to s. 70(5)(a)/(6)(d) proceeds under para. 100(3)(b)",
                  "the taxpayer shall be deemed to have acquired the right referred to in paragraph 100(3)(a) at a cost equal to the amount determined to be the proceeds of disposition",
                  ""),
             edge("exception", "43",
                  "section 43 is not applicable to the right",
                  ""),
         ],
         quote="Where by virtue of the death of an individual a taxpayer has acquired a property that was an interest in a partnership immediately before the individual’s death",
         def_links=["ITA-98.1-1"]),

    rule("ITA-100-4", "100(4)", "100", "definition", "the Act",
         "Notwithstanding para. 39(1)(b), a taxpayer's capital loss from the disposition of a partnership interest is deemed to be the loss otherwise determined minus the total of all amounts by which the taxpayer's share of a partnership's loss on a corporate share held by a partnership at that time would have been reduced under s. 112(3.1) had every partnership's fiscal period ended immediately before and had the share been disposed of at FMV. (Encoded as unfloored sub matching the prose 'minus', since s. 257 applies to algebraic formulas; non-negativity when reductions <= loss is proved in PartnershipsTrustsProperties.lean.)",
         conditions=[
             "Taxpayer disposes of an interest in a partnership",
             "Partnership (directly or through tiers) holds a share of a corporation at that time",
             "Hypothetical s. 112(3.1) dividend stop-loss reduction computed as if every partnership fiscal period ended immediately before and the share was sold at FMV",
         ],
         overrides=[
             edge("notwithstanding", "39(1)(b)",
                  "Notwithstanding paragraph 39(1)(b)",
                  "Applies corporate dividend stop-loss (s. 112(3.1)) through to partnership-interest capital losses."),
             edge("deeming", "capital loss on partnership interest reduced by look-through s. 112(3.1) stop-loss",
                  "the capital loss of a taxpayer from the disposition at any time of an interest in a partnership is deemed to be the amount of the loss otherwise determined minus the total of all amounts",
                  ""),
         ],
         quote="Notwithstanding paragraph 39(1)(b), the capital loss of a taxpayer from the disposition at any time of an interest in a partnership is deemed to be the amount of the loss otherwise determined minus",
         formula=sub(var("capitalLossOtherwiseDetermined"), var("totalSubsection112_3_1LossReductions"))),

    rule("ITA-100-5", "100(5)", "100", "definition", "the Act",
         "A taxpayer who pays an amount at any time in a taxation year is deemed to have a capital loss from a disposition of property for the year if (a) the taxpayer previously disposed of a partnership interest or acquired a right under s. 100(3), (b) payment is after that disposition or acquisition, (c) the amount would have been a subpara. 53(1)(e)(iv) capital contribution had the taxpayer been a partner, and (d) the amount is paid pursuant to a legal obligation.",
         conditions=[
             "Taxpayer previously disposed of a partnership interest or acquired a right under s. 100(3)",
             "Payment occurs after that disposition or acquisition",
             "Amount would have been described in subpara. 53(1)(e)(iv) had the taxpayer been a member at that time",
             "Paid pursuant to a legal obligation of the taxpayer",
         ],
         overrides=[
             edge("deeming", "post-exit legally obligated partnership capital replacement deemed a capital loss",
                  "is deemed to have a capital loss from a disposition of property for the year",
                  ""),
         ],
         quote="A taxpayer who pays an amount at any time in a taxation year is deemed to have a capital loss from a disposition of property for the year if",
         def_links=["ITA-100-3"]),

    # ------------------------------------------------------------------
    # ss. 101, 102, 103: Farmland disposition, Canadian partnership, income-sharing
    # ------------------------------------------------------------------
    rule("ITA-101", "101", "101", "permission", "a taxpayer who was a member of a partnership that disposed of farmland",
         "Where a taxpayer was a member of a partnership at the end of a partnership taxation year in which the partnership disposed of land used in a farming business of the partnership, the taxpayer may deduct in computing income for the taxpayer's taxation year in which the partnership year ended 1/2 of the total of eligible restricted farm losses (for that year and preceding post-1971 years) that (a) were not deductible under s. 31, (b) were not deducted in computing taxable income for that or any preceding year, (c) did not exceed the taxpayer's proportionate share of qualifying provincial/municipal property taxes and legal-obligation interest included in the partnership's farming loss, and (d) did not exceed twice the taxpayer's taxable capital gain from the farmland disposition minus prior years' losses already counted under s. 101. (The multi-year capped summation stays in prose; the 1/2 deduction factor over the aggregate eligible loss sum is carried as a typed formula.)",
         conditions=[
             "Taxpayer was a member of the partnership at the end of the partnership's taxation year in which farmland used in its farming business was disposed of",
             "Applies to that taxation year of the taxpayer or any preceding taxation year of the taxpayer ending after 1971",
             "Paragraph (a): loss was not deductible under s. 31",
             "Paragraph (b): loss was not deducted in computing taxable income for that year or any preceding year",
             "Paragraph (c): per-year loss did not exceed (taxpayer's farming loss / partnership's farming loss) × (i) taxes (other than income, profits, or transfer taxes) paid or payable by the partnership to a province or Canadian municipality in respect of the property plus (ii) interest paid or payable by the partnership pursuant to a legal obligation on borrowed money used to acquire the property or on consideration payable for the property, to the extent included in computing the partnership's farming loss",
             "Paragraph (d): did not exceed (2 × taxpayer's taxable capital gain from the land disposition) minus prior years' farming losses already included under s. 101",
         ],
         quote="Where a taxpayer was a member of a partnership at the end of a taxation year of the partnership in which the partnership disposed of land used in a farming business of the partnership, there may be deducted in computing the taxpayer’s income",
         formula=rate("1/2", var("totalEligibleRestrictedFarmLosses")),
         amounts=[("deduction fraction", 1, 2)]),

    rule("ITA-102-1", "102(1)", "102", "definition", "the Act",
         "In Subdivision J (ss. 96 to 103), 'Canadian partnership' means a partnership all of the members of which were, at any time in respect of which the expression is relevant, resident in Canada.",
         quote="In this Subdivision, Canadian partnership means a partnership all of the members of which were, at any time in respect of which the expression is relevant, resident in Canada."),

    rule("ITA-102-2", "102(2)", "102", "definition", "the Act",
         "In Subdivision J (ss. 96 to 103), a reference to a person or a taxpayer who is a member of a particular partnership includes a reference to another partnership that is a member of the particular partnership.",
         quote="In this Subdivision, a reference to a person or a taxpayer who is a member of a particular partnership shall include a reference to another partnership that is a member of the particular partnership."),

    rule("ITA-103-1", "103(1)", "103", "definition", "the Act",
         "Where members of a partnership agree to share any partnership income, loss or other tax-relevant amount in a specified proportion and the principal reason for the agreement may reasonably be considered to be the reduction or postponement of tax otherwise payable under the Act, each member's share is the amount that is reasonable having regard to all the circumstances, including the proportions agreed for profits and losses from other sources or places.",
         conditions=[
             "Members of a partnership have agreed to share income, loss or another tax-relevant amount in a specified proportion",
             "The principal reason for the agreement may reasonably be considered to be the reduction or postponement of tax that might otherwise have been or become payable under the Act",
         ],
         quote="Where the members of a partnership have agreed to share, in a specified proportion, any income or loss of the partnership from any source or from sources in a particular place, as the case may be, or any other amount in respect of any activity of the partnership",
         def_links=["ITA-103-2"]),

    rule("ITA-103-1.1", "103(1.1)", "103", "definition", "the Act",
         "Where two or more non-arm's-length members of a partnership agree to share partnership income, loss or another tax-relevant amount and any such member's share is not reasonable having regard to capital invested, work performed or other relevant factors, that share is, notwithstanding any agreement, deemed to be the amount reasonable in the circumstances. (Bilingual divergence: EN measures reasonableness having regard to capital invested or work performed 'by the members thereof' [plural, across the members], whereas FR measures against the particular member's own capital and work ['qu'il a investi', 'qu'il a accompli', singular].)",
         conditions=[
             "Two or more members of a partnership do not deal with each other at arm's length",
             "They agree to share partnership income, loss or another tax-relevant amount",
             "A member's agreed share is not reasonable having regard to capital invested, work performed, or other relevant factors",
         ],
         overrides=[
             edge("notwithstanding", "any partnership sharing agreement",
                  "notwithstanding any agreement, be deemed to be the amount that is reasonable in the circumstances",
                  ""),
             edge("deeming", "unreasonable non-arm's-length partner share deemed the reasonable amount",
                  "be deemed to be the amount that is reasonable in the circumstances",
                  ""),
         ],
         quote="Where two or more members of a partnership who are not dealing with each other at arm’s length agree to share any income or loss of the partnership or any other amount"),

    rule("ITA-103-2", "103(2)", "103", "definition", "the Act",
         "For the purposes of s. 103, the word 'losses' when used in the expression 'profits and losses' means losses determined without reference to other provisions of the Act.",
         quote="For the purposes of this section, the word losses when used in the expression “profits and losses” means losses determined without reference to other provisions of this Act."),
]

# ======================================================================
# PART 3: Trusts — s. 104 (extending pilot-ita s. 104(2))
# ======================================================================

DATA += [
    # ------------------------------------------------------------------
    # s. 104: Trusts and their beneficiaries (s. 104(2) is in pilot-ita)
    # ------------------------------------------------------------------
    rule("ITA-104-1", "104(1)", "104", "definition", "the Act",
         "In the Act, a reference to a trust or estate (referred to in Subdivision K as a 'trust') shall, unless the context otherwise requires, be read to include a reference to the trustee, executor, administrator, liquidator of a succession, heir or other legal representative having ownership or control of the trust property. However, except for ss. 104(1), 104(1.1), subpara. (b)(v) and para. (k) of the s. 248(1) definition 'disposition', a trust is deemed not to include a bare-trust arrangement under which the trust can reasonably be considered to act as agent for all beneficiaries with respect to all dealings with all of the trust's property, unless the trust is described in paras. (a) to (e.1) of the s. 108(1) definition 'trust'.",
         conditions=[
             "Reference to a trust or estate includes trustee, executor, administrator, liquidator of a succession, heir or other legal representative having ownership or control of the trust property, unless the context otherwise requires",
             "Bare-trust carve-out: deemed not to include an arrangement acting as agent for all beneficiaries in all dealings with all trust property (except for ss. 104(1), 104(1.1), and subpara. (b)(v) / para. (k) of s. 248(1) 'disposition')",
             "Carve-back: bare-trust exclusion does not apply if the trust is described in paras. (a) to (e.1) of s. 108(1) 'trust'",
         ],
         overrides=[
             edge("deeming", "reference to trust includes trustee or legal representative with ownership or control",
                  "be read to include a reference to the trustee, executor, administrator, liquidator of a succession, heir or other legal representative having ownership or control of the trust property",
                  ""),
             edge("deeming", "bare trust acting as agent for all beneficiaries excluded from 'trust'",
                  "a trust is deemed not to include an arrangement under which the trust can reasonably be considered to act as agent for all the beneficiaries under the trust with respect to all dealings with all of the trust’s property",
                  ""),
         ],
         quote="In this Act, a reference to a trust or estate (in this Subdivision referred to as a “trust”) shall, unless the context otherwise requires, be read to include a reference to the trustee",
         def_links=["ITA-108-1-TRUST", "ITA-108-1-BEN", "ITA-104-1.1"]),

    rule("ITA-104-1.1", "104(1.1)", "104", "definition", "the Act",
         "Notwithstanding s. 248(25), for the purposes of s. 104(1), para. 104(4)(a.4), subpara. 73(1.02)(b)(ii) and para. 107.4(1)(e), a person or partnership is deemed not to be a beneficiary under a trust at a particular time if beneficially interested solely because of (a) a right arising under a living beneficiary's will/testamentary instrument, (b) a right under intestacy law in respect of a living beneficiary, (c) a shareholder right in a corporate beneficiary, (d) a partner right in a partnership beneficiary, or (e) any combination of (a)-(d).",
         conditions=[
             "Person or partnership is beneficially interested solely because of one or more rights in paras. (a)-(e)",
             "Applies for s. 104(1), para. 104(4)(a.4), subpara. 73(1.02)(b)(ii) and para. 107.4(1)(e)",
         ],
         overrides=[
             edge("notwithstanding", "248(25)",
                  "Notwithstanding subsection 248(25)",
                  "Narrows the broad s. 248(25) 'beneficially interested' rule for specified anti-bare-trust and rollover provisions."),
             edge("deeming", "indirect future heir, shareholder or partner deemed not a beneficiary",
                  "a person or partnership is deemed not to be a beneficiary under a trust at a particular time",
                  ""),
         ],
         quote="Notwithstanding subsection 248(25), for the purposes of subsection (1), paragraph (4)(a.4), subparagraph 73(1.02)(b)(ii) and paragraph 107.4(1)(e)",
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-4-A", "104(4)(a)", "104", "definition", "the Act",
         "Every trust (excluding trusts carved out by s. 108(1) 'trust' paras. (a)-(h)) is deemed at the end of the day determined under para. 104(4)(a) or (a.1) to have disposed of each non-exempt capital property (other than depreciable property) or inventory land for proceeds equal to FMV (determined with reference to s. 70(5.3)) and reacquired it immediately after at that FMV: under para. (a), the day of death (or later death) for a post-1971 spousal or common-law partner trust, alter ego trust (created after 1999 by an individual aged >= 65, unless electing out in first return under cl. (iv)(A)), or joint spousal or common-law partner trust; and under para. (a.1), the later of the spouse/common-law partner's death and January 1, 1993 for a qualifying pre-1972 spousal trust (spouse alive Jan 1, 1976 if testamentary, or May 26, 1976 if inter vivos).",
         conditions=[
             "Trust is a 'trust' for s. 104(4) under s. 108(1) (excluding unit trusts, most indefeasibly vested trusts, EOTs, and registered/employee trusts)",
             "Property is capital property (other than depreciable property) or land included in business inventory, other than exempt property",
             "FMV determined with reference to s. 70(5.3)",
             "Paragraph (a): spousal/common-law partner trust created by will of a taxpayer who died after 1971 (subparas. (i), (i.1)) or created inter vivos after June 17, 1971 and qualifying at any time after 1971 (subpara. (ii), with (iii) income/capital terms), alter ego trust created after 1999 by a taxpayer aged >= 65 (subpara. (ii.1), cl. (iv)(A), unless electing out in first return), or joint spousal/common-law partner trust created after 1999 by a taxpayer aged >= 65 (subpara. (ii.1), cl. (iv)(B)-(C)) -> day of death or later death",
             "Paragraph (a.1): pre-1972 spousal trust on Jan 1, 1993 with spouse/CLP alive on Jan 1, 1976 (will) or May 26, 1976 (inter vivos) -> later of death day and January 1, 1993",
         ],
         overrides=[
             edge("deeming", "spousal, alter ego, and joint spousal trust deemed disposition and reacquisition at FMV on death",
                  "deemed to have disposed of each property of the trust (other than exempt property) that was capital property (other than depreciable property) or land included in the inventory of a business of the trust for proceeds equal to its fair market value",
                  "Also deems reacquisition immediately after that day for that FMV."),
         ],
         quote="Every trust is, at the end of each of the following days, deemed to have disposed of each property of the trust (other than exempt property) that was capital property (other than depreciable property) or land included in the inventory of a business of the trust",
         amounts=[("minimum settlor age for alter ego / joint spousal trust", 65, 1)],
         def_links=["ITA-108-1-TRUST", "ITA-108-1-EXEMPT", "ITA-108-1-PRE72"]),

    rule("ITA-104-4-AA", "104(4)(a.2)", "104", "definition", "the Act",
         "Every trust is also deemed to dispose of and reacquire non-exempt non-depreciable capital property and inventory land at FMV (with reference to s. 70(5.3)) at the end of the day determined under para. 104(4)(a.2), (a.3) or (a.4): under (a.2), the day of a capital-interest distribution reasonably concluded to be financed by a trust liability where one of the purposes of incurring the liability was to avoid Part I tax as a consequence of an individual's death (with a day deemed to end immediately after each distribution); under (a.3), the first day on which a transferor ceases to reside in Canada after transferring non-128.1(4)(b)(i)-(iii) property after December 17, 1999 under s. 73(1) where it is reasonable to conclude the transfer was made in anticipation of ceasing to reside in Canada (with a day deemed to end immediately after ceasing residence); and under (a.4), the day of death of an individual (other than a trust) who transferred property under s. 73 or s. 107.4(3) with no change in beneficial ownership and no other absolute or contingent beneficiary (determined with s. 104(1.1)).",
         conditions=[
             "Paragraph (a.2): capital distribution reasonably concluded to be financed by a trust liability where one of the purposes of incurring the liability was to avoid Part I tax as a consequence of the death of any individual -> distribution day",
             "Paragraph (a.3): post-Dec 17, 1999 s. 73(1) transfer (excluding subparas. 128.1(4)(b)(i)-(iii) property) where it is reasonable to conclude the property was transferred in anticipation that the taxpayer would subsequently cease to reside in Canada, and the taxpayer ceases to reside in Canada -> first day of ceasing residence",
             "Paragraph (a.4): transfer by a taxpayer who is an individual (other than a trust) under s. 73 or s. 107.4(3) with no change in beneficial ownership and no other person or partnership holding any absolute or contingent right as a beneficiary (per s. 104(1.1)) -> day of transferor's death",
         ],
         overrides=[
             edge("deeming", "day-end fiction immediately after each para. 104(4)(a.2) capital distribution",
                  "determined as if a day ends for the trust immediately after the time at which each distribution is made by the trust to a beneficiary in respect of the beneficiary’s capital interest in the trust",
                  ""),
             edge("deeming", "day-end fiction immediately after ceasing Canadian residence under para. 104(4)(a.3)",
                  "determined as if a day ends for the trust immediately after each time at which the taxpayer ceases to be resident in Canada",
                  ""),
         ],
         quote="where the trust makes a distribution to a beneficiary in respect of the beneficiary’s capital interest in the trust, it is reasonable to conclude that the distribution was financed by a liability of the trust",
         def_links=["ITA-108-1-TRUST", "ITA-108-1-EXEMPT", "ITA-108-1-CI", "ITA-104-1.1"]),

    rule("ITA-104-4-21YR", "104(4)(b)", "104", "definition", "the Act",
         "Under the 21-year deemed disposition rule, every trust (not excluded by s. 108(1) 'trust') is deemed to dispose of and reacquire non-exempt non-depreciable capital property and inventory land at FMV (with reference to s. 70(5.3)) at the end of: (b) the day that is 21 years after the latest of (i) January 1, 1972, (ii) the day the trust was created, and (iii) where applicable, the day determined under para. (a), (a.1) or (a.4); and (c) every subsequent day that is 21 years after any prior deemed disposition day under s. 104(4) (other than a day under paras. (a) to (a.4)).",
         conditions=[
             "Paragraph (b): 21 years after latest of Jan 1, 1972, trust creation day, and any para. (a), (a.1) or (a.4) day",
             "Paragraph (c): every 21 years after any prior s. 104(4) disposition day other than paras. (a)-(a.4)",
             "Subject to transfer anti-avoidance acceleration under s. 104(5.8)",
         ],
         overrides=[
             edge("deeming", "21-year periodic deemed disposition and reacquisition at FMV",
                  "the day that is 21 years after the latest of",
                  "Recurring every 21 years under paragraph (c)."),
         ],
         quote="the day that is 21 years after the latest of (i) January 1, 1972, (ii) the day on which the trust was created",
         amounts=[("periodic deemed disposition cycle in years", 21, 1)],
         def_links=["ITA-108-1-TRUST", "ITA-108-1-EXEMPT"]),

    rule("ITA-104-5", "104(5)", "104", "definition", "the Act",
         "At the end of each s. 104(4) day, every trust is deemed to dispose of each non-exempt depreciable property of a prescribed class for FMV proceeds and reacquire it immediately after at a deemed capital cost equal to FMV, except that (a) where actual capital cost exceeds deemed capital cost, actual capital cost carries over and the excess is deemed previously allowed as CCA under para. 20(1)(a), (b) s. 13(1) recapture is tested at the s. 104(5) disposition time, and (c) recapture included on that day is treated as prior-year s. 13 income when computing year-end s. 13(1) recapture.",
         conditions=[
             "Triggered at the end of each day determined under s. 104(4)",
             "Property is non-exempt depreciable property of a prescribed class of the trust",
             "Paragraph (a): preserves historical capital cost and deems prior CCA if actual capital cost > FMV",
             "Paragraphs (b)-(c): prevents double counting of recapture between the s. 104(5) time and year-end",
         ],
         overrides=[
             edge("deeming", "trust deemed to dispose of and reacquire depreciable property at FMV on s. 104(4) day",
                  "deemed to have disposed of each property of the trust (other than exempt property) that was a depreciable property of a prescribed class of the trust for proceeds equal to its fair market value at the end of that day",
                  ""),
             edge("deeming", "reacquisition capital cost deemed actual capital cost when actual exceeds FMV under 104(5)(a)(i)",
                  "the capital cost to the trust of the property on its reacquisition shall be deemed to be the amount that was the actual capital cost to the trust of the property",
                  ""),
             edge("deeming", "excess of actual capital cost over FMV deemed prior CCA under 104(5)(a)(ii)",
                  "the excess shall be deemed to have been allowed under paragraph 20(1)(a) to the trust in respect of the property",
                  ""),
             edge("deeming", "mid-year s. 13(1) recapture deemed prior-year s. 13 inclusion under 104(5)(c)",
                  "shall be deemed to be an amount included under section 13 in the trust’s income for a preceding taxation year",
                  ""),
         ],
         quote="Every trust is, at the end of each day determined under subsection (4) in respect of the trust, deemed to have disposed of each property of the trust (other than exempt property) that was a depreciable property of a prescribed class",
         def_links=["ITA-108-1-TRUST", "ITA-108-1-EXEMPT"]),

    rule("ITA-104-5.1", "104(5.1)", "104", "definition", "the Act",
         "Every trust holding an interest in a NISA Fund No. 2 transferred under para. 70(6.1)(b) is deemed, at the end of the day on which the spouse or common-law partner referred to in para. 70(6.1)(b) dies, to have been paid an amount out of the fund equal to the balance in the fund at the end of that day.",
         conditions=[
             "Trust holds an interest in a NISA Fund No. 2 transferred in circumstances to which para. 70(6.1)(b) applied",
             "Triggered at the end of the day of death of the spouse or common-law partner",
         ],
         overrides=[
             edge("deeming", "NISA Fund No. 2 balance deemed paid to spousal trust on spouse's death",
                  "is deemed, at the end of the day on which the spouse or common-law partner referred to in that paragraph dies, to have been paid an amount out of the fund equal to the balance at the end of that day in the fund so transferred",
                  ""),
         ],
         quote="Every trust that holds an interest in a NISA Fund No. 2 that was transferred to it in circumstances to which paragraph 70(6.1)(b) applied"),

    rule("ITA-104-5.2", "104(5.2)", "104", "definition", "the Act",
         "Where at the end of a s. 104(4) day a trust owns non-exempt Canadian or foreign resource property, (a) for specified resource provisions (ss. 59(1), 59(3.2)(c)/(c.1), 66(4), 66.2(1)/(5), 66.21(1), 66.4(1)/(5)), the trust is deemed to have an old taxation year ending at day-end and a new year beginning immediately after, disposing of each resource property at FMV and reacquiring it at FMV, and (b) for the actual taxation year including that day, the trust shall include the amount, if any, determined under para. 59(3.2)(c) and the amount, if any, under para. 59(3.2)(c.1), and deduct the amount, if any, determined under s. 66(4) for the old taxation year (each deemed included/deducted in a preceding taxation year for pool continuity).",
         conditions=[
             "Trust owns non-exempt Canadian resource property or foreign resource property at the end of a s. 104(4) day",
             "Paragraph (a) creates a notional old/new taxation year split for resource pool calculations",
             "Paragraph (b) requires income inclusion of para. 59(3.2)(c)/(c.1) amounts and deduction of s. 66(4) amount in the actual taxation year",
         ],
         overrides=[
             edge("deeming", "deemed taxation year split and FMV disposition/reacquisition of resource property on s. 104(4) day",
                  "the trust is deemed (i) to have a taxation year (in this subsection referred to as the “old taxation year”) that ended at the end of that day",
                  ""),
             edge("deeming", "para. 59(3.2)(c) inclusion deemed prior-year inclusion for CCDE under 104(5.2)(b)(i)",
                  "be deemed to have been included in computing its income for a preceding taxation year",
                  ""),
             edge("deeming", "para. 59(3.2)(c.1) inclusion deemed prior-year inclusion for CFRE under 104(5.2)(b)(i.1)",
                  "deemed to have been included in computing its income for a preceding taxation year",
                  ""),
             edge("deeming", "s. 66(4) deduction deemed prior-year deduction under 104(5.2)(b)(ii)",
                  "be deemed to have been deducted for a preceding taxation year",
                  ""),
         ],
         quote="Where at the end of a day determined under subsection (4) in respect of a trust, the trust owns a Canadian resource property (other than an exempt property) or a foreign resource property (other than an exempt property)",
         def_links=["ITA-108-1-TRUST", "ITA-108-1-EXEMPT"]),

    rule("ITA-104-5.8", "104(5.8)", "104", "definition", "the Act",
         "Anti-avoidance trust-to-trust transfer rule: where capital property, inventory land, or resource property is transferred by a transferor trust to a transferee trust under s. 107(2), s. 107.4(3), or para. (f) of s. 248(1) 'disposition', (a)(i) subject to paras. (b) to (b.3), the transferee trust's next s. 104(4)-(5.2) disposition day (ignoring paras. (4)(a.2) and (a.3)) is deemed to be the earliest of (A) the transferor's next s. 104(4) day, (B) the transferee's own next s. 104(4) day, (C)/(C.1) the transfer day if a spousal/alter-ego/joint-spousal/self-benefit trust transfers while the measuring individual is alive, and (D) the transfer day in former s. 104(5.3) deferral cases; (a)(ii) if accelerated, ss. 104(4)-(5.2) do not apply again on the transferee's later original day; (b)-(b.3) exempt matching-category transfers (spousal-to-spousal, alter-ego-to-alter-ego, joint-spousal-to-joint-spousal, and para. (4)(a.4)-to-(4)(a.4) while the measuring individual is alive); and (c) preserves characterization for former s. 104(5.3).",
         conditions=[
             "Capital property, land in inventory, Canadian resource property or foreign resource property transferred from transferor trust to transferee trust",
             "Transfer occurs under s. 107(2), s. 107.4(3), or para. (f) of s. 248(1) 'disposition'",
             "Exemptions (b)-(b.3): matching-type transfers (spousal to spousal, alter ego to alter ego, joint spousal to joint spousal, para. (4)(a.4) to para. (4)(a.4)) while the measuring individual/spouse is alive",
         ],
         overrides=[
             edge("subjectTo", "104(5.8)",
                  "subject to paragraphs (b) to (b.3)",
                  "Internal exception for matching-category trust-to-trust transfers."),
             edge("deeming", "transferee trust inherits earliest s. 104(4) disposition day across transferor and transferee",
                  "is deemed to be the earliest of",
                  "Prevents refreshing the 21-year clock by rolling property to a younger trust."),
             edge("exception", "104(4)(a)",
                  "subsections 104(4) to 104(5.2) do not apply to the transferee trust on the day referred to in clause 104(5.8)(a)(i)(B) in respect of the transferee trust",
                  "Avoids a duplicate deemed disposition under ss. 104(4) to (5.2) on the transferee's originally scheduled later day (one edge per target)."),
             edge("exception", "104(4)(a.2)",
                  "subsections 104(4) to 104(5.2) do not apply to the transferee trust on the day referred to in clause 104(5.8)(a)(i)(B) in respect of the transferee trust",
                  ""),
             edge("exception", "104(4)(b)",
                  "subsections 104(4) to 104(5.2) do not apply to the transferee trust on the day referred to in clause 104(5.8)(a)(i)(B) in respect of the transferee trust",
                  ""),
             edge("exception", "104(5)",
                  "subsections 104(4) to 104(5.2) do not apply to the transferee trust on the day referred to in clause 104(5.8)(a)(i)(B) in respect of the transferee trust",
                  ""),
             edge("exception", "104(5.1)",
                  "subsections 104(4) to 104(5.2) do not apply to the transferee trust on the day referred to in clause 104(5.8)(a)(i)(B) in respect of the transferee trust",
                  ""),
             edge("exception", "104(5.2)",
                  "subsections 104(4) to 104(5.2) do not apply to the transferee trust on the day referred to in clause 104(5.8)(a)(i)(B) in respect of the transferee trust",
                  ""),
             edge("deeming", "accelerated day deemed a para. 104(4)(a.1) or (b) day for former s. 104(5.3) under 104(5.8)(c)",
                  "shall be deemed to be a day determined under paragraph 104(4)(a.1) or 104(4)(b), as the case may be, in respect of the transferee trust",
                  ""),
         ],
         quote="Where capital property, land included in inventory, Canadian resource property or foreign resource property is transferred at a particular time by a trust (in this subsection referred to as the “transferor trust”) to another trust",
         def_links=["ITA-108-1-PRE72", "ITA-108-1-TRUST", "ITA-104-4-A", "ITA-104-4-AA", "ITA-104-4-21YR"]),

    rule("ITA-104-6-SPEC", "104(6)(a)", "104", "permission", "a specialized trust (employee trust, EBP trust, non-exempt RRSP/RRIF trust, communal organization trust, or ELHT)",
         "Subject to ss. 104(7) to (7.1), for Part I purposes, a specialized trust may deduct in computing its income for a taxation year: (a) employee trust — income before s. 104(6) exceeding net business income (business income minus business loss, floored at nil); (a.1) employee benefit plan trust — part of pre-104(6) income paid in the year to a beneficiary; (a.2) trust taxable under para. 146(4)(c) or s. 146.3(3.1) — part of pre-104(6) income paid in the year to a beneficiary; (a.3) s. 143(1) religious congregation trust — part of income payable in the year to a beneficiary; (a.4) employee life and health trust — amount payable in the year as a s. 144.1(1) designated employee benefit.",
         conditions=[
             "Paragraph (a): employee trust (deducts non-business income)",
             "Paragraph (a.1): trust governed by an employee benefit plan (paid in the year)",
             "Paragraph (a.2): RRSP/RRIF trust subject to Part I tax under para. 146(4)(c) or s. 146.3(3.1) (paid in the year)",
             "Paragraph (a.3): s. 143(1) religious congregation trust (became payable in the year)",
             "Paragraph (a.4): employee life and health trust (became payable as a designated employee benefit)",
         ],
         overrides=[
             edge("subjectTo", "104(7)",
                  "Subject to subsections (7) to (7.1)",
                  "Also subject to ss. 104(7.01), (7.02) and (7.1)."),
             edge("subjectTo", "104(7.01)",
                  "Subject to subsections (7) to (7.1)",
                  ""),
             edge("subjectTo", "104(7.02)",
                  "Subject to subsections (7) to (7.1)",
                  ""),
             edge("subjectTo", "104(7.1)",
                  "Subject to subsections (7) to (7.1)",
                  ""),
         ],
         quote="Subject to subsections (7) to (7.1), for the purposes of this Part, there may be deducted in computing the income of a trust for a taxation year (a) in the case of an employee trust",
         def_links=["ITA-104-24", "ITA-108-1-BEN"]),

    rule("ITA-104-6-B", "104(6)(b)", "104", "permission", "a trust (other than a specialized trust under paras. 104(6)(a)-(a.4))",
         "Subject to ss. 104(7) to (7.1), a trust not governed by paras. 104(6)(a)-(a.4) may deduct in computing its income for a taxation year the amount it claims not exceeding the amount, if any, determined by the formula A – B, where A is the part of its income (before ss. 104(6) and (12)) that became payable in the year to, or was included under s. 105(2) in the income of, a beneficiary, and B is (i) for a live spousal/alter-ego/joint-spousal/para. (4)(a.4) trust, income payable to beneficiaries other than the measuring individual plus death-year deemed disposition and s. 12(10.2) inclusions when para. 104(13.4)(b) does not apply, and (ii) for a SIFT trust, the non-deductible distributions amount A − excess(A, non-portfolio earnings).",
         conditions=[
             "Trust is not governed by paras. 104(6)(a) to (a.4)",
             "A is income (determined without ss. 104(6) and (12)) payable in the year to a beneficiary or included under s. 105(2)",
             "B is (i) disallowed income payable to beneficiaries other than the measuring individual plus death-year ss. 104(4)-(5.2)/12(10.2) inclusions for para. (4)(a)/(a.4) trusts when para. 104(13.4)(b) does not apply, or (ii) for a SIFT trust, A minus excess(A, non-portfolio earnings) (i.e., lesser of A and non-portfolio earnings)",
             "Claimed amount cannot exceed excess(A, B)",
         ],
         overrides=[
             edge("subjectTo", "104(7)",
                  "Subject to subsections (7) to (7.1)",
                  "Also subject to ss. 104(7.01), (7.02) and (7.1)."),
             edge("subjectTo", "104(7.01)",
                  "Subject to subsections (7) to (7.1)",
                  ""),
             edge("subjectTo", "104(7.02)",
                  "Subject to subsections (7) to (7.1)",
                  ""),
             edge("subjectTo", "104(7.1)",
                  "Subject to subsections (7) to (7.1)",
                  ""),
         ],
         quote="in any other case, the amount that the trust claims not exceeding the amount, if any, determined by the formula",
         formula=lesser(var("claimedTrustDeduction"), excess(var("payableOrUpkeepTrustIncome"), var("disallowedTrustDeductionB"))),
         def_links=["ITA-104-24", "ITA-108-1-BEN", "ITA-104-4-A", "ITA-104-4-AA", "ITA-104-13.4", "ITA-104-18"]),

    rule("ITA-104-7", "104(7)", "104", "prohibition", "a trust not resident in Canada throughout the year",
         "No deduction may be made under s. 104(6) in computing a trust's income for a taxation year in respect of income that became payable in the year to a beneficiary who was at any time in the year a designated beneficiary (for s. 210.3 purposes), unless throughout the year the trust was resident in Canada.",
         conditions=[
             "Beneficiary was at any time in the year a designated beneficiary of the trust (as applies for s. 210.3)",
             "Exception: deduction is permitted if the trust was resident in Canada throughout the year",
         ],
         overrides=[
             edge("exception", "104(6)(b)",
                  "No deduction may be made under subsection 104(6) in computing the income for a taxation year of a trust",
                  "Also bars deductions under 104(6)(a)-(a.4)."),
             edge("exception", "104(6)(a)",
                  "No deduction may be made under subsection 104(6) in computing the income for a taxation year of a trust",
                  ""),
         ],
         quote="No deduction may be made under subsection 104(6) in computing the income for a taxation year of a trust in respect of such part of an amount that would otherwise be its income for the year as became payable in the year to a beneficiary who was, at any time in the year, a designated beneficiary",
         def_links=["ITA-104-24"]),

    rule("ITA-104-7.01", "104(7.01)", "104", "definition", "the Act",
         "Where a trust is deemed resident in Canada for a taxation year under s. 94(3), its maximum s. 104(6) deduction is capped at the amount, if any, by which (a) the maximum otherwise deductible under s. 104(6) exceeds (b) the sum of (i) designated income (s. 210) payable in the year to a non-resident beneficiary and (ii) the total of all Part XIII A × B adjustment amounts (encoded per-item in ITA-104-7.01-TREATY at B = 0.35 and ITA-104-7.01-OTHER at B = 0.6).",
         conditions=[
             "Trust is deemed resident in Canada for the taxation year by s. 94(3)",
             "Reduces maximum s. 104(6) deduction by non-resident designated income plus sum of A × B Part XIII adjustments",
         ],
         overrides=[
             edge("exception", "104(6)(b)",
                  "the maximum amount deductible under subsection (6) in computing its income for the year is the amount, if any, by which",
                  "Caps the trust's s. 104(6) deduction."),
         ],
         quote="If a trust is deemed by subsection 94(3) to be resident in Canada for a taxation year for the purpose of computing the trust’s income for the year, the maximum amount deductible under subsection (6)",
         formula=excess(var("baseMax104_6Deduction"), add(var("nonResidentDesignatedIncome"), var("totalPartXIIIAdjustments"))),
         def_links=["ITA-104-24"]),

    rule("ITA-104-7.01-TREATY", "104(7.01)(b)(ii)", "104", "definition", "the Act",
         "In computing the s. 104(7.01)(b)(ii) reduction for a s. 94(3) deemed-resident trust, each Part XIII amount A paid or credited to the trust and payable in the year to a non-resident beneficiary is multiplied by B = 0.35 where the trust establishes to the Minister's satisfaction that the non-resident beneficiary resides in a tax-treaty country limiting Canadian income tax on that amount.",
         conditions=[
             "A is an amount (other than subpara. (i) designated income) paid or credited to the trust, otherwise subject to Part XIII tax (ignoring subpara. 94(3)(a)(viii), para. 212(2)(b), ss. 216 and 217), and payable in the year to a non-resident beneficiary",
             "Trust establishes to the satisfaction of the Minister that the non-resident beneficiary resides in a country with a Canadian tax treaty limiting Canadian tax on the amount",
         ],
         quote="0.35, if the trust can establish to the satisfaction of the Minister that the non-resident beneficiary to whom the amount described in the description of A is payable is resident in a country with which Canada has a tax treaty",
         formula=rate("35/100", var("partXIIIAmountA")),
         amounts=[("treaty beneficiary factor B", 35, 100)],
         def_links=["ITA-104-24"]),

    rule("ITA-104-7.01-OTHER", "104(7.01)(b)(ii)", "104", "definition", "the Act",
         "In computing the s. 104(7.01)(b)(ii) reduction for a s. 94(3) deemed-resident trust, each Part XIII amount A paid or credited to the trust and payable in the year to a non-resident beneficiary is multiplied by B = 0.6 in any case where the treaty condition in clause (A) is not established.",
         conditions=[
             "A is a Part XIII amount described in subpara. 104(7.01)(b)(ii) payable to a non-resident beneficiary",
             "Clause (A) treaty limitation is not established to the satisfaction of the Minister",
         ],
         quote="0.6, in any other case.",
         formula=rate("6/10", var("partXIIIAmountA")),
         amounts=[("non-treaty beneficiary factor B", 6, 10)],
         def_links=["ITA-104-24"]),

    rule("ITA-104-7.02", "104(7.02)", "104", "prohibition", "an estate arising on an individual's death",
         "No deduction may be made under s. 104(6) in computing the income of an estate that arose on and as a consequence of an individual's death in respect of a payment to the extent that the payment is a gift for which an amount is deducted under s. 118.1 for any taxation year in computing the individual's Part I tax payable. (Bilingual divergence: EN narrows the bar to 'an estate that arose on and as a consequence of an individual's death', whereas FR says 'une fiducie ... établie le jour du décès ... et par suite de ce décès', which is broader on its face; under R. v. Daoust the narrower EN class — the estate — is the shared meaning.)",
         conditions=[
             "Trust is an estate arising on and as a consequence of an individual's death",
             "Payment is a gift for which an amount is deducted under s. 118.1 for any taxation year in computing the individual's Part I tax",
         ],
         overrides=[
             edge("exception", "104(6)(b)",
                  "No deduction may be made under subsection (6) in computing the income for a taxation year of an estate",
                  "Prevents double relief (s. 104(6) deduction + s. 118.1 donation credit on the deceased's return)."),
         ],
         quote="No deduction may be made under subsection (6) in computing the income for a taxation year of an estate that arose on and as a consequence of an individual’s death in respect of a payment to the extent that the payment is a gift"),

    rule("ITA-104-7.1", "104(7.1)", "104", "prohibition", "a non-personal trust with mismatched capital and income percentages",
         "Where it is reasonable to consider that one of the main purposes of any term, condition, right or attribute of an interest in a trust (other than a personal trust) is to give a beneficiary a percentage interest in trust property greater than the beneficiary's percentage interest in trust income, no amount may be deducted under para. 104(6)(b) in computing the trust's income.",
         conditions=[
             "Trust is not a personal trust",
             "Reasonable to consider one of the main purposes of any term, condition, right or other attribute of an interest is to give a beneficiary a percentage interest in property > percentage interest in income",
         ],
         overrides=[
             edge("exception", "104(6)(b)",
                  "no amount may be deducted under paragraph 104(6)(b) in computing the income of the trust",
                  "Anti-avoidance bar on s. 104(6)(b) deductions for commercial trusts splitting capital and income rights."),
         ],
         quote="Where it is reasonable to consider that one of the main purposes for the existence of any term, condition, right or other attribute of an interest in a trust (other than a personal trust) is to give a beneficiary a percentage interest in the property of the trust that is greater than the beneficiary’s percentage interest in the income of the trust"),

    rule("ITA-104-7.2", "104(7.2)", "104", "duty", "a taxpayer avoiding s. 104(7.1)",
         "Notwithstanding any other provision of the Act, where (a) a taxpayer acquired a right to or to acquire a trust interest or trust property and (b) one of the main purposes of the acquisition was to avoid s. 104(7.1), then on a disposition of the right (other than pursuant to its exercise), the interest, or the property, there shall be included in computing income for the year of disposition the excess, if any, of proceeds of disposition over cost amount.",
         conditions=[
             "Taxpayer acquired a right to or to acquire an interest in a trust, or a right to or to acquire a property of a trust",
             "It is reasonable to consider that one of the main purposes of the acquisition was to avoid the application of s. 104(7.1) in respect of the trust",
             "Disposition of the right (other than pursuant to exercising the right), the interest, or the property",
         ],
         overrides=[
             edge("notwithstanding", "any other provision of this Act",
                  "Notwithstanding any other provision of this Act",
                  "Forces full income inclusion (not capital gain) on disposition."),
         ],
         quote="Notwithstanding any other provision of this Act, where (a) a taxpayer has acquired a right to or to acquire an interest in a trust, or a right to or to acquire a property of a trust",
         formula=excess(var("dispositionProceeds"), var("propertyCostAmount"))),

    rule("ITA-104-12", "104(12)", "104", "permission", "a trust with a preferred beneficiary election",
         "A trust may deduct in computing its income for a taxation year the lesser of (a) the total of all amounts designated under s. 104(14) by the trust in respect of the year and (b) the accumulating income of the trust for the year.",
         conditions=[
             "Amounts designated under joint preferred-beneficiary elections under s. 104(14)",
         ],
         quote="There may be deducted in computing the income of a trust for a taxation year the lesser of (a) the total of all amounts designated under subsection 104(14) by the trust in respect of the year, and (b) the accumulating income of the trust for the year.",
         formula=lesser(var("designatedPreferredBeneficiaryAmounts"), var("accumulatingIncome")),
         def_links=["ITA-108-1-ACCINC"]),

    rule("ITA-104-13", "104(13)", "104", "duty", "a beneficiary under a trust",
         "A beneficiary under a trust shall include in computing income for a particular taxation year: (a) for a trust other than a para. (a) s. 108(1) excluded trust, the portion of the trust's pre-104(6)/(12) income for its taxation year ending in the beneficiary's year that became payable in the trust's year to the beneficiary; and (b) for an employee benefit plan trust to which the beneficiary contributed as an employer, the portion of pre-104(6)/(12) income paid in the trust's year to the beneficiary.",
         conditions=[
             "Paragraph (a): trust not referred to in para. (a) of s. 108(1) 'trust'; amount became payable in the trust's taxation year ending in the beneficiary's year",
             "Paragraph (b): trust governed by an employee benefit plan to which the beneficiary contributed as an employer; amount was paid in the trust's year to the beneficiary",
             "Subject to designations under ss. 104(13.1) and (13.2) and SIFT deemed dividend exclusion under s. 104(16)(c)",
         ],
         quote="There shall be included in computing the income for a particular taxation year of a beneficiary under a trust such of the following amounts as are applicable:",
         def_links=["ITA-104-24", "ITA-108-1-BEN", "ITA-108-1-TRUST"]),

    rule("ITA-104-13.1", "104(13.1)", "104", "permission", "a Canadian-resident non-exempt trust",
         "Where a trust resident in Canada and not Part I exempt under s. 149(1) throughout a taxation year designates in its return an amount in respect of a beneficiary not exceeding A/B × (C - D - E) (where A is the beneficiary's trust-law income share, B is total beneficiaries' trust-law income shares, C is total income otherwise included for beneficiaries under ss. 104(13) or 105(2) ignoring ss. (13.1)/(13.2), D is the trust's s. 104(6) deduction, and E is C used in s. 104(13.2) or nil), the designated amount is deemed for ss. 104(13) and 105(2) not to have been paid or become payable to or for the beneficiary or out of trust income. (Formula stays in prose because Expr lacks variable-denominator division A/B.)",
         conditions=[
             "Trust resident in Canada and not exempt under s. 149(1) throughout the taxation year",
             "Designation made in the trust's Part I return for the year",
             "Designated amount <= A/B × (C - D - E)",
             "Subject to s. 104(13.3): invalid if the trust's taxable income (determined without s. 104(13.3)) is > nil",
         ],
         overrides=[
             edge("deeming", "s. 104(13.1) designated amount deemed not paid or payable to beneficiary",
                  "the amount so designated shall be deemed, for the purposes of subsections 104(13) and 105(2), not to have been paid or to have become payable in the year to or for the benefit of the beneficiary or out of income of the trust",
                  ""),
         ],
         quote="Where a trust, in its return of income under this Part for a taxation year throughout which it was resident in Canada and not exempt from tax under Part I by reason of subsection 149(1), designates an amount in respect of a beneficiary under the trust, not exceeding the amount determined by the formula"),

    rule("ITA-104-13.2", "104(13.2)", "104", "permission", "a Canadian-resident non-exempt trust",
         "Where a trust resident in Canada and not exempt under s. 149(1) throughout a taxation year designates in its return an amount in respect of a beneficiary not exceeding A/B × C (where A is the beneficiary's s. 104(21) capital gains designation, B is total s. 104(21) designations, and C is chosen by the trust up to total beneficiary inclusions under ss. 104(13)/105(2) minus the trust's s. 104(6) deduction), the designated amount (a) is deemed not paid or payable for ss. 104(13) and 105(2) (except applying s. 104(13) for s. 104(21)), and (b) reduces the beneficiary's s. 104(21) taxable capital gains (except for s. 104(21) as applied to ss. 104(21.1)/(21.2)). (Formula stays in prose because Expr lacks variable-denominator division A/B.)",
         conditions=[
             "Trust resident in Canada and not exempt under s. 149(1) throughout the taxation year",
             "Designation made in the trust's Part I return for the year",
             "Designated amount <= A/B × C, with C <= excess(total ss. 104(13)/105(2) inclusions, s. 104(6) deduction)",
             "Subject to s. 104(13.3): invalid if the trust's taxable income (determined without s. 104(13.3)) is > nil",
         ],
         overrides=[
             edge("deeming", "s. 104(13.2) designated capital gains amount deemed not paid or payable to beneficiary",
                  "be deemed not to have been paid or to have become payable in the year to or for the benefit of the beneficiary or out of income of the trust",
                  ""),
             edge("exception", "104(21)",
                  "reduce the amount of the taxable capital gains of the beneficiary otherwise included in computing the beneficiary’s income for the year by reason of subsection 104(21)",
                  "Paragraph (b) reduces the beneficiary's s. 104(21) taxable capital gain (except as 104(21) applies for ss. 104(21.1) and (21.2))."),
         ],
         quote="not exceeding the amount determined by the formula A/B × C where A is the amount designated by the trust for the year in respect of the beneficiary under subsection 104(21)",
         def_links=["ITA-108-1-BEN", "ITA-104-24", "ITA-108-1-TRUST"]),

    rule("ITA-104-13.3", "104(13.3)", "104", "applicationGate", "the Act",
         "Any designation made under s. 104(13.1) or s. 104(13.2) by a trust in its Part I return for a taxation year is invalid if the trust's taxable income for the year, determined without reference to s. 104(13.3), is greater than nil.",
         conditions=[
             "Trust's taxable income for the year (determined without s. 104(13.3)) > nil",
         ],
         overrides=[
             edge("exception", "104(13.1)",
                  "Any designation made under subsection (13.1) or (13.2) by a trust in its return of income under this Part for a taxation year is invalid if the trust’s taxable income for the year, determined without reference to this subsection, is greater than nil.",
                  "Restricts ss. 104(13.1)/(13.2) designations to trusts utilizing loss carryforwards to zero out taxable income."),
             edge("exception", "104(13.2)",
                  "Any designation made under subsection (13.1) or (13.2) by a trust in its return of income under this Part for a taxation year is invalid if the trust’s taxable income for the year, determined without reference to this subsection, is greater than nil.",
                  ""),
         ],
         quote="Any designation made under subsection (13.1) or (13.2) by a trust in its return of income under this Part for a taxation year is invalid if the trust’s taxable income for the year, determined without reference to this subsection, is greater than nil."),

    rule("ITA-104-13.4", "104(13.4)", "104", "definition", "the Act",
         "Where an individual's death on a day in a trust's taxation year is the measuring death under para. 104(4)(a), (a.1) or (a.4), (a) the trust's taxation year is deemed to end at day-end, a new taxation year begins immediately after, and the trust is deemed not to have established a prior fiscal period; (b) subject to para. (b.1), notwithstanding s. 104(24), the trust's pre-104(6)/(12) income for that year is deemed payable to the deceased individual (and not to another beneficiary or under s. 105(2)); (b.1) para. (b) applies ONLY if the individual was resident in Canada immediately before death, the trust was a post-1971 testamentary spousal/CLP trust created by will of a taxpayer who died before 2017, and the trust and the legal representative of the individual's graduated rate estate jointly elect in prescribed form with both returns; and (c) filing and balance-due dates under para. 150(1)(c), s. 248(1) and Reg. 204(2) track the calendar year end.",
         conditions=[
             "Individual's death is the death or later death referred to in para. 104(4)(a), (a.1) or (a.4)",
             "Paragraph (b.1) gate for para. (b): (i) individual resident in Canada immediately before death, (ii) trust is a testamentary post-1971 spousal/CLP trust created by will of a taxpayer who died before 2017, and (iii) joint election filed by trust and legal representative of individual's graduated rate estate with both returns",
         ],
         overrides=[
             edge("deeming", "trust taxation year deemed to end on measuring beneficiary's death day under 104(13.4)(a)",
                  "the particular year is deemed to end at the end of that day, a new taxation year of the trust is deemed to begin immediately after that day",
                  ""),
             edge("deeming", "trust deemed not to have established a prior fiscal period under 104(13.4)(a)",
                  "the trust is deemed not to have established a fiscal period before the new taxation year began",
                  ""),
             edge("subjectTo", "104(13.4)",
                  "subject to paragraph (b.1)",
                  "Paragraph (b) applies only if the joint-election conditions in para. (b.1) are met."),
             edge("notwithstanding", "104(24)",
                  "notwithstanding subsection (24), deemed (i) to have become payable in the year to the individual",
                  "Deems trust income payable to deceased beneficiary when para. (b.1) joint election is made."),
             edge("deeming", "death-year spousal trust income deemed payable to deceased individual under joint election",
                  "deemed (i) to have become payable in the year to the individual",
                  ""),
             edge("deeming", "filing and balance-due date references in 150(1)(c), 248(1) and Reg. 204(2) read as calendar year end under 104(13.4)(c)",
                  "are to be read as “calendar year in which the taxation year ends”",
                  "Subparagraph (c)(ii) similarly reads Reg. 204(2) as end of the calendar year."),
         ],
         quote="If an individual’s death occurs on a day in a particular taxation year of a trust and the death is the death or later death, as the case may be, referred to in paragraph (4)(a), (a.1) or (a.4) in respect of the trust",
         def_links=["ITA-104-4-A", "ITA-104-4-AA", "ITA-104-24", "ITA-108-1-BEN"]),

    rule("ITA-104-14", "104(14)", "104", "permission", "a trust and a preferred beneficiary under the trust",
         "Where a trust and a preferred beneficiary jointly elect in prescribed manner for a taxation year of the trust, the designated portion of the trust's accumulating income — not exceeding the preferred beneficiary's allocable amount under s. 104(15) — shall be included in the preferred beneficiary's income for the beneficiary's taxation year in which the trust's year ended and shall not be included in any beneficiary's income for a subsequent taxation year.",
         conditions=[
             "Trust and a preferred beneficiary jointly elect in prescribed manner",
             "Designated portion of accumulating income does not exceed the beneficiary's s. 104(15) allocable amount",
         ],
         quote="Where a trust and a preferred beneficiary under the trust for a particular taxation year of the trust jointly so elect in respect of the particular year in prescribed manner",
         formula=lesser(var("electedPreferredBeneficiaryAmount"), var("preferredBeneficiaryAllocableAmount")),
         def_links=["ITA-108-1-PBEN", "ITA-108-1-ACCINC", "ITA-104-15", "ITA-108-1-TRUST"]),

    rule("ITA-104-15", "104(15)", "104", "definition", "the Act",
         "For s. 104(14), a preferred beneficiary's allocable amount for a taxation year is: (a) for an alter ego, joint spousal/CLP, post-1971 spousal/CLP, or pre-1972 spousal trust while a measuring beneficiary is alive at year-end — the trust's accumulating income if the preferred beneficiary is that measuring beneficiary, otherwise nil; (b) otherwise, if the preferred beneficiary's interest is not solely contingent on the death of another beneficiary who has a capital interest and no income interest — the trust's accumulating income; and (c) in any other case, nil.",
         conditions=[
             "Paragraph (a): spousal/alter-ego/joint-spousal trust with measuring beneficiary alive at year-end -> full accumulating income for that beneficiary, nil for others",
             "Paragraph (b): other trusts where preferred beneficiary's interest is not solely contingent on death of a capital-only beneficiary -> full accumulating income",
             "Paragraph (c): any other case -> nil",
         ],
         quote="For the purpose of subsection 104(14), the allocable amount for a preferred beneficiary under a trust in respect of the trust for a taxation year is",
         def_links=["ITA-108-1-PBEN", "ITA-108-1-ACCINC", "ITA-108-1-PRE72", "ITA-108-1-CI", "ITA-108-1-II"]),

    rule("ITA-104-16", "104(16)", "104", "definition", "the Act",
         "If a SIFT trust has a non-deductible distributions amount under subpara. (ii) of B in para. 104(6)(b) for a taxation year, (a) each beneficiary to whom an amount became payable is deemed to have received a taxable dividend from a taxable Canadian corporation at that time, (b) in the amount A/B × C (where A is the amount payable to the beneficiary at that time, B is total amounts payable to all beneficiaries in the year, and C is the non-deductible distributions amount), (c) that dividend amount is deemed not an amount payable to the beneficiary for s. 104(13), and (d) for Part XIII the SIFT trust is deemed a Canadian-resident corporation paying the dividend. (Formula stays in prose because Expr lacks variable-denominator division A/B.)",
         conditions=[
             "Non-deductible distributions amount C is determined under subpara. (ii) of B in para. 104(6)(b) for a SIFT trust",
             "An amount became payable by the SIFT trust to a beneficiary in the taxation year",
         ],
         overrides=[
             edge("deeming", "SIFT trust non-deductible distribution deemed a taxable dividend from a taxable Canadian corporation",
                  "is deemed to have received at that time a taxable dividend that was paid at that time by a taxable Canadian corporation",
                  ""),
             edge("exception", "104(13)",
                  "is deemed for the purpose of subsection (13) not to be an amount payable to the beneficiary",
                  ""),
             edge("deeming", "SIFT trust deemed a Canadian-resident corporation paying the dividend for Part XIII under 104(16)(d)",
                  "the SIFT trust is deemed to be a corporation resident in Canada that paid the dividend",
                  ""),
         ],
         quote="If an amount (in this subsection and section 122 referred to as the trust’s “non-deductible distributions amount” for the taxation year) is determined under subparagraph (ii) of the description of B in paragraph (6)(b)",
         def_links=["ITA-104-24"]),

    rule("ITA-104-18", "104(18)", "104", "definition", "the Act",
         "Notwithstanding s. 104(24), where part of the pre-104(6)/(12) income of a trust resident in Canada throughout the taxation year (a) has not become payable in the year, (b) was held in trust for an individual who did not attain age 21 before year-end, (c) the right to which vested at or before year-end otherwise than by exercise or non-exercise of any discretionary power, and (d) is not subject to any future condition other than surviving to an age not exceeding 40 years, that part is deemed for ss. 104(6) and 104(13) to have become payable to the individual in the year.",
         conditions=[
             "Trust resident in Canada throughout the taxation year",
             "Income has not become payable in the year",
             "Held in trust for an individual under age 21 before year-end",
             "Right vested at or before year-end otherwise than through a discretionary power",
             "No future condition other than surviving to an age <= 40 years",
         ],
         overrides=[
             edge("notwithstanding", "104(24)",
                  "notwithstanding subsection 104(24), that part of the amount is, for the purposes of subsections 104(6) and 104(13), deemed to have become payable to the individual in the year",
                  ""),
             edge("deeming", "vested minor's undistributed trust income deemed payable for ss. 104(6) and 104(13)",
                  "deemed to have become payable to the individual in the year",
                  ""),
         ],
         quote="Where any part of the amount that, but for subsections 104(6) and 104(12), would be the income of a trust for a taxation year throughout which it was resident in Canada",
         amounts=[
             ("maximum beneficiary age (< 21 before year-end)", 21, 1),
             ("maximum permitted survival-age condition (<= 40)", 40, 1),
         ]),

    rule("ITA-104-19", "104(19)", "104", "permission", "a Canadian-resident trust designating taxable dividends",
         "A portion of a taxable dividend received by a trust resident in Canada throughout the taxation year on a share of a taxable Canadian corporation is deemed (for the Act other than Part XIII) to be a taxable dividend received by a beneficiary in the beneficiary's year in which the trust's year ends — and deemed not received by the trust for para. 82(1)(b), paras. 107(1)(c)-(d) and s. 112 — if (a) designated in the trust's return and reasonably considered part of the beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105, (b) the taxpayer is a beneficiary in the trust's year, (c) the trust is resident in Canada throughout the year, and (d) total s. 104(19) designations do not exceed total taxable dividends received by the trust from taxable Canadian corporations in the year.",
         conditions=[
             "Trust resident in Canada throughout the particular taxation year",
             "Taxpayer is a beneficiary in the particular taxation year",
             "Amount designated in trust's Part I return and reasonably considered part of beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105",
             "Total designations under s. 104(19) <= total taxable dividends received by the trust on shares of taxable Canadian corporations in the year",
         ],
         overrides=[
             edge("deeming", "designated taxable dividend deemed received by beneficiary and not by trust",
                  "deemed to be a taxable dividend on the share received by a taxpayer, in the taxpayer’s taxation year in which the particular taxation year ends, and is, for the purposes of paragraphs 82(1)(b) and 107(1)(c) and (d) and section 112, deemed not to have been received by the trust",
                  "Excludes Part XIII."),
         ],
         quote="A portion of a taxable dividend received by a trust, in a particular taxation year of the trust, on a share of the capital stock of a taxable Canadian corporation is, for the purposes of this Act other than Part XIII",
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-20", "104(20)", "104", "duty", "a Canadian-resident trust receiving non-taxable dividends",
         "The portion of total non-taxable dividends (e.g., capital dividends) paid on shares of a Canadian-resident corporation to a trust resident in Canada throughout the taxation year that can reasonably be considered part of an amount that became payable in the year to a particular beneficiary shall be designated by the trust in its return for the year for subclause 53(2)(h)(i.1)(B)(II), paras. 107(1)(c)-(d), and ss. 112(3.1), (3.2), (3.31) and (4.2).",
         conditions=[
             "Dividend (other than a taxable dividend) paid on a share of a corporation resident in Canada",
             "Trust resident in Canada throughout the taxation year",
             "Reasonably considered part of an amount that became payable in the year to the particular beneficiary",
         ],
         quote="The portion of the total of all amounts, each of which is the amount of a dividend (other than a taxable dividend) paid on a share of the capital stock of a corporation resident in Canada to a trust",
         def_links=["ITA-104-24", "ITA-108-1-BEN"]),

    rule("ITA-104-21", "104(21)", "104", "permission", "a Canadian-resident trust designating net taxable capital gains",
         "For ss. 3 and 111 (except as they apply for s. 110.6) and subject to para. 132(5.1)(b), an amount in respect of a trust's net taxable capital gains (s. 104(21.3)) is deemed a taxable capital gain of a beneficiary from disposing of capital property if (a) designated in the trust's return and reasonably considered part of the beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105, (b) the taxpayer is a beneficiary resident in Canada (unless the trust is a mutual fund trust throughout the year), (c) the trust is resident in Canada throughout the year, and (d) total s. 104(21) designations do not exceed the trust's net taxable capital gains for the year.",
         conditions=[
             "Trust resident in Canada throughout the particular taxation year",
             "Taxpayer is a beneficiary and resident in Canada (unless trust is a mutual fund trust throughout the year)",
             "Designated in the trust's Part I return and reasonably considered part of beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105",
             "Total s. 104(21) designations <= trust's net taxable capital gains (s. 104(21.3))",
         ],
         overrides=[
             edge("subjectTo", "132(5.1)(b)",
                  "subject to paragraph 132(5.1)(b)",
                  "Excludes s. 110.6 lifetime capital gains exemption (which requires s. 104(21.2))."),
             edge("deeming", "designated net taxable capital gains deemed taxable capital gain of beneficiary",
                  "is deemed to be a taxable capital gain, for the taxation year of a taxpayer in which the particular taxation year ends, from the disposition by the taxpayer of capital property",
                  ""),
         ],
         quote="For the purposes of sections 3 and 111, except as they apply for the purposes of section 110.6, and subject to paragraph 132(5.1)(b), an amount in respect of a trust’s net taxable capital gains",
         def_links=["ITA-104-21.3", "ITA-108-1-BEN"]),

    rule("ITA-104-21.01", "104(21.01)", "104", "permission", "a trust for its taxation year including February 22, 1994",
         "A trust that filed its return for its taxation year including February 22, 1994 may subsequently designate, amend, or revoke a s. 104(21) designation where (a) done solely because of a change in net taxable capital gains resulting from a s. 110.6(25), (26) or (27) election or revocation and (b) filed with an amended return when that election or revocation is filed.",
         conditions=[
             "Trust filed its return for the taxation year including February 22, 1994",
             "Made solely because of a net taxable capital gains change from a s. 110.6(25), (26) or (27) election or revocation",
             "Filed with the Minister with an amended return when the s. 110.6 election or revocation is filed",
         ],
         quote="A trust that has filed its return of income for its taxation year that includes February 22, 1994 may subsequently designate an amount under subsection 104(21), or amend or revoke a designation made under that subsection",
         def_links=["ITA-104-21.3"]),

    rule("ITA-104-21.02", "104(21.02)", "104", "applicationGate", "the Act",
         "A designation, amendment or revocation under s. 104(21.01) that affects a beneficiary's s. 104(21.2) amount may be made only where the trust makes and files a corresponding s. 104(21.2) designation, amendment or revocation with the Minister at the same time required by para. 104(21.01)(b).",
         conditions=[
             "Section 104(21.01) action affects a beneficiary's s. 104(21.2) amount",
             "Trust makes a matching s. 104(21.2) designation, amendment or revocation and files it under para. 104(21.01)(b)",
         ],
         overrides=[
             edge("subjectTo", "104(21.01)",
                  "A designation, amendment or revocation under subsection 104(21.01) that affects an amount determined in respect of a beneficiary under subsection 104(21.2) may be made only where",
                  ""),
         ],
         quote="A designation, amendment or revocation under subsection 104(21.01) that affects an amount determined in respect of a beneficiary under subsection 104(21.2) may be made only where the trust"),

    rule("ITA-104-21.03", "104(21.03)", "104", "definition", "the Act",
         "Where a trust designates, amends or revokes under s. 104(21) or (21.2) in accordance with s. 104(21.01), (a) the designation or amended designation is deemed made in the trust's return for its taxation year including February 22, 1994, and (b) a revoked designation is deemed (except for ss. 104(21.01)-(21.03)) never to have been made.",
         conditions=[
             "Action taken under s. 104(21) or (21.2) in accordance with s. 104(21.01)",
         ],
         overrides=[
             edge("deeming", "post-1994 amended designation deemed filed in 1994 return under 104(21.03)(a)",
                  "the designation or amended designation, as the case may be, is deemed to have been made in the trust’s return of income for the trust’s taxation year that includes February 22, 1994",
                  ""),
             edge("deeming", "revoked designation deemed never made under 104(21.03)(b)",
                  "the designation that was revoked is deemed, other than for the purposes of this subsection and subsections 104(21.01) and 104(21.02), never to have been made",
                  ""),
         ],
         quote="Where a trust designates an amount, or amends or revokes a designation, under subsection 104(21) or 104(21.2) in accordance with subsection 104(21.01)"),

    rule("ITA-104-21.2-A", "104(21.2)(a)", "104", "duty", "a personal trust or s. 7(2) trust designating under s. 104(21)",
         "Where a personal trust or a s. 7(2) trust designates an amount under s. 104(21) in respect of a beneficiary for a designation year, the trust shall designate in its Part I return for the designation year an amount in respect of its eligible taxable capital gains equal to the beneficiary's amounts determined under subparas. 104(21.2)(b)(i) and (ii).",
         conditions=[
             "Trust is a personal trust or a s. 7(2) trust",
             "Trust designates an amount in respect of a beneficiary under s. 104(21)",
         ],
         quote="the trust shall in its return of income under this Part for the designation year designate an amount in respect of its eligible taxable capital gains, if any, for the designation year in respect of the beneficiary",
         def_links=["ITA-108-1-ETCG", "ITA-104-21.3", "ITA-104-21.2-B"]),

    rule("ITA-104-21.2-B", "104(21.2)(b)", "104", "definition", "the Act",
         "Where a personal trust or s. 7(2) trust designates under s. 104(21), for s. 120.4 and for ss. 3, 74.3 and 111 as they apply for s. 110.6, the beneficiary is deemed (i) to have disposed of QFFP or QSBC capital property in the beneficiary's taxation year in which the designation year ends, and (ii) to have a taxable capital gain from QFFP equal to (A × B × C)/(D × E) and from QSBC shares equal to (A × B × F)/(D × E), where A = lesser(G - H, eligible taxable capital gains) with G = total s. 104(21) designations and H = total s. 104(13.2) designations (floored at zero by s. 257), B = excess(beneficiary's 104(21) designation, beneficiary's 104(13.2) designation), C = trust's para. 3(b) QFFP net gain, F = trust's para. 3(b) QSBC net gain (non-QFFP), D = sum of B over all beneficiaries, and E = C + F. (The outer ratio formulas stay in prose because Expr lacks variable-denominator division; the typed formula encodes the statutory pool cap A = lesser(excess(G, H), eligibleTaxableCapitalGains).)",
         conditions=[
             "Personal trust or s. 7(2) trust designates under s. 104(21)",
             "Subparagraph (b)(i) deemed disposition applies if a taxable capital gain is determined for the beneficiary under clause (ii)(A), (B) or (C)",
             "QFFP gain = (A × B × C)/(D × E); QSBC gain = (A × B × F)/(D × E)",
             "G - H is floored at zero by ITA s. 257",
             "Capital properties deemed disposed of by the beneficiary in that taxation year for s. 110.6",
         ],
         overrides=[
             edge("deeming", "beneficiary deemed to have disposed of QFFP or QSBC capital property under 104(21.2)(b)(i)",
                  "deemed to have disposed of the capital property referred to in clause (ii)(A), (B) or (C)",
                  ""),
             edge("deeming", "beneficiary deemed to realize proportionate QFFP and QSBC taxable capital gains under 104(21.2)(b)(ii)",
                  "deemed to have a taxable capital gain for the beneficiary’s taxation year in which the designation year ends",
                  ""),
             edge("deeming", "capital properties deemed disposed of in beneficiary's taxation year for s. 110.6",
                  "those capital properties shall be deemed to have been disposed of by the beneficiary in that taxation year of the beneficiary",
                  ""),
         ],
         quote="Where, for the purposes of subsection (21), a personal trust or a trust referred to in subsection 7(2) designates an amount in respect of a beneficiary in respect of its net taxable capital gains for a taxation year",
         formula=lesser(excess(var("total104_21DesignationsG"), var("total104_13_2DesignationsH")), var("trustEligibleTaxableCapitalGains")),
         def_links=["ITA-108-1-ETCG", "ITA-104-21.3"]),

    rule("ITA-104-21.21", "104(21.21)", "104", "definition", "the Act",
         "For 2024 LCGE transition (s. 110.6(2.2)): if clause 104(21.2)(b)(ii)(A) deems a beneficiary to have a QFFP taxable capital gain for a beneficiary's taxation year ending on or after June 25, 2024 and before 2025, and the trust complies with s. 104(21.22), the beneficiary is deemed to have a post-June 24, 2024 QFFP taxable capital gain equal to A × B/C (where A is the QFFP taxable capital gain, B is the trust's para. 3(b) QFFP net gain on dispositions on or after June 25, 2024 and before 2025, and C is total trust para. 3(b) QFFP net gain for the designation year). (Formula stays in prose because Expr lacks variable-denominator division B/C. Bilingual note: FR element A reads 'le montant de gain en capital (BAPA)' omitting 'imposable', although the French defined term in the subsection is 'gain en capital imposable (BAPA)'; shared meaning is the taxable capital gain.)",
         conditions=[
             "Clause 104(21.2)(b)(ii)(A) deems a QFFP taxable capital gain",
             "Beneficiary's taxation year and trust's designation year end on or after June 25, 2024 and before 2025",
             "Trust complies with s. 104(21.22)",
         ],
         overrides=[
             edge("deeming", "beneficiary's post-June 24, 2024 QFFP taxable capital gain for s. 110.6(2.2)",
                  "deemed to have a taxable capital gain from the disposition of qualified farm or fishing property of the beneficiary on or after June 25, 2024, equal to the amount determined by the formula",
                  ""),
         ],
         quote="If clause (21.2)(b)(ii)(A) applies to deem, for the purposes of section 110.6, the beneficiary under a trust to have a taxable capital gain (referred to in this subsection as the “QFFP taxable capital gain”)",
         def_links=["ITA-104-21.2-B"]),

    rule("ITA-104-21.22", "104(21.22)", "104", "duty", "a trust for a 2024 designation year",
         "A trust shall determine and designate, in its Part I return for a designation year, the amount determined under s. 104(21.21) as the beneficiary's taxable capital gain from post-June 24, 2024 (and pre-2025) QFFP dispositions.",
         quote="A trust shall determine and designate, in its return of income under this Part for a designation year of the trust, the amount that is determined under subsection (21.21)",
         def_links=["ITA-104-21.21"]),

    rule("ITA-104-21.23", "104(21.23)", "104", "definition", "the Act",
         "For 2024 LCGE transition (s. 110.6(2.2)): if clause 104(21.2)(b)(ii)(B) deems a beneficiary to have a QSBC taxable capital gain for a beneficiary's taxation year ending on or after June 25, 2024 and before 2025, and the trust complies with s. 104(21.24), the beneficiary is deemed to have a post-June 24, 2024 (and pre-2025) QSBC taxable capital gain equal to A × B/C (excluding amounts already designated under s. 104(21.21)). (Formula stays in prose because Expr lacks variable-denominator division B/C. Bilingual note: FR element C specifies 'de la fiducie' where EN element C omits 'of the trust', without changing the substantive result.)",
         conditions=[
             "Clause 104(21.2)(b)(ii)(B) deems a QSBC taxable capital gain",
             "Beneficiary's taxation year and trust's designation year end on or after June 25, 2024 and before 2025",
             "Trust complies with s. 104(21.24)",
             "Excludes amounts already included in computing the s. 104(21.21) QFFP designation",
         ],
         overrides=[
             edge("deeming", "beneficiary's post-June 24, 2024 QSBC taxable capital gain for s. 110.6(2.2)",
                  "deemed to have a taxable capital gain from the disposition of a qualified small business corporation share of the beneficiary on or after June 25, 2024 and before 2025, equal to the amount determined by the formula",
                  ""),
         ],
         quote="If clause (21.2)(b)(ii)(B) applies to deem, for the purposes of section 110.6, the beneficiary under a trust to have a taxable capital gain (referred to in this subsection as the “QSBC taxable capital gain”)",
         def_links=["ITA-104-21.2-B", "ITA-104-21.21"]),

    rule("ITA-104-21.24", "104(21.24)", "104", "duty", "a trust for a 2024 designation year",
         "A trust shall determine and designate, in its Part I return for a designation year, the amount determined under s. 104(21.23) as the beneficiary's taxable capital gain from post-June 24, 2024 (and pre-2025) QSBC share dispositions (excluding amounts already included under s. 104(21.21)).",
         quote="A trust shall determine and designate, in its return of income under this Part for a designation year of the trust, the amount that is determined under subsection (21.23)",
         def_links=["ITA-104-21.23"]),

    rule("ITA-104-21.3", "104(21.3)", "104", "definition", "the Act",
         "For the purposes of s. 104, the 'net taxable capital gains' of a trust for a taxation year is the amount, if any, determined by the formula A + B – C – D, where A is total taxable capital gains from dispositions of capital property held immediately before disposition, B is total amounts deemed by s. 104(21) to be taxable capital gains of the trust, C is total allowable capital losses (other than ABILs) of the trust for the year, and D is the net capital loss deduction under para. 111(1)(b) for the year.",
         conditions=[
             "A: direct taxable capital gains from capital property held by the trust immediately before disposition",
             "B: taxable capital gains flowed into the trust under s. 104(21)",
             "C: allowable capital losses (excluding allowable business investment losses)",
             "D: net capital loss deducted under para. 111(1)(b) for the year",
         ],
         quote="For the purposes of this section, the net taxable capital gains of a trust for a taxation year is the amount, if any, determined by the formula",
         formula=excess(
             add(var("directTaxableCapitalGains"), var("designatedTaxableCapitalGains")),
             add(var("allowableCapitalLosses"), var("netCapitalLossDeduction")),
         )),

    rule("ITA-104-22", "104(22)", "104", "permission", "a Canadian-resident trust designating foreign source income",
         "For ss. 104(22), 104(22.1) and s. 126, an amount in respect of a trust's foreign-source income is deemed to be foreign-source income of a beneficiary for the beneficiary's taxation year in which the trust's year ends if (a) designated in the trust's Part I return and reasonably considered part of the beneficiary's income under para. 104(13)(a) or s. 104(14), (b) the taxpayer is a beneficiary in the trust's year, (c) the trust is resident in Canada throughout the year, and (d) total s. 104(22) designations for that source do not exceed the trust's income from that source.",
         conditions=[
             "Trust resident in Canada throughout the particular taxation year",
             "Taxpayer is a beneficiary in the particular taxation year",
             "Designated in trust's Part I return and reasonably considered part of beneficiary's income under para. 104(13)(a) or s. 104(14)",
             "Total designations for the source <= trust's income from that source",
         ],
         overrides=[
             edge("deeming", "designated foreign-source trust income deemed foreign-source income of beneficiary for s. 126",
                  "is deemed to be income of a taxpayer, for the taxation year of the taxpayer in which the particular taxation year ends, from that source",
                  ""),
         ],
         quote="For the purposes of this subsection, subsection (22.1) and section 126, an amount in respect of a trust’s income for a particular taxation year of the trust from a source in a country other than Canada",
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-22.1", "104(22.1)", "104", "definition", "the Act",
         "For s. 104(22.1) and s. 126, a beneficiary under a trust is deemed to have paid as business-income tax or non-business-income tax for a taxation year in respect of a foreign source the amount A × B/C, where A is the foreign business-income or non-business-income tax paid by the trust for the source (before s. 104(22.3)), B is the beneficiary's s. 104(22) designated foreign-source income, and C is the trust's income from that source. (Formula stays in prose because Expr lacks variable-denominator division B/C.)",
         conditions=[
             "Taxpayer is a beneficiary under a trust with a s. 104(22) designation for a foreign source",
         ],
         overrides=[
             edge("deeming", "proportionate foreign income tax deemed paid by beneficiary for foreign tax credit",
                  "the taxpayer shall be deemed to have paid as business-income tax or non-business-income tax, as the case may be, for a particular taxation year in respect of a source the amount determined by the formula",
                  ""),
         ],
         quote="Where a taxpayer is a beneficiary under a trust, for the purposes of this subsection and section 126, the taxpayer shall be deemed to have paid as business-income tax or non-business-income tax",
         def_links=["ITA-104-22.4", "ITA-108-1-BEN"]),

    rule("ITA-104-22.2", "104(22.2)", "104", "duty", "a trust making s. 104(22) foreign-income designations",
         "For s. 126, there shall be deducted in computing a trust's income from a foreign source for a taxation year the total of all amounts deemed by s. 104(22) designations for the year to be foreign-source income of beneficiaries.",
         quote="For the purpose of section 126, there shall be deducted in computing a trust’s income from a source for a taxation year the total of all amounts deemed, because of designations under subsection 104(22)"),

    rule("ITA-104-22.3", "104(22.3)", "104", "duty", "a trust making s. 104(22) foreign-income designations",
         "For s. 126, there shall be deducted in computing the business-income tax or non-business-income tax paid by a trust for a taxation year in respect of a source the total of all amounts deemed (because of s. 104(22) designations, via s. 104(22.1)) to be paid by beneficiaries in respect of that source.",
         quote="For the purpose of section 126, there shall be deducted in computing the business-income tax or non-business-income tax paid by a trust for a taxation year in respect of a source",
         def_links=["ITA-104-22.4"]),

    rule("ITA-104-22.4", "104(22.4)", "104", "definition", "the Act",
         "For the purposes of ss. 104(22) to 104(22.3), 'business-income tax' and 'non-business-income tax' have the meanings assigned by subsection 126(7).",
         quote="For the purposes of subsections 104(22) to 104(22.3), the expressions business-income tax and non-business-income tax have the meanings assigned by subsection 126(7)."),

    rule("ITA-104-23", "104(23)", "104", "definition", "the Act",
         "For a graduated rate estate, (c) a person's income for a taxation year from the trust is deemed to be the person's benefits from or under the trust for the trust's taxation year(s) ending in the year under ss. 104 and 105, and (d) where an individual having income from the trust died after the end of a trust taxation year and before calendar year-end, stub-period income from trust year-end to death is included in the deceased's terminal return unless the legal representative elects to file a separate return for the stub period and pay tax as if the individual were another person whose only income were that stub-period trust income (with personal credits under ss. 110, 118-118.7 and 118.9, subject to ss. 114.2 and 118.93).",
         conditions=[
             "Trust is a graduated rate estate",
             "Paragraph (d): individual beneficiary died after end of a trust taxation year and before end of the calendar year in which that trust year ended",
             "Legal representative may elect to file a separate return for the stub period",
         ],
         overrides=[
             edge("deeming", "beneficiary's income from graduated rate estate deemed equal to s. 104/105 benefits",
                  "the income of a person for a taxation year from the trust shall be deemed to be the person’s benefits from or under the trust",
                  ""),
             edge("deeming", "stub-period graduated rate estate return taxed as a separate person",
                  "pay the tax for the period under this Part as if (i) the individual were another person",
                  ""),
             edge("subjectTo", "114.2",
                  "subject to sections 114.2 and 118.93",
                  "Yields to ss. 114.2 and 118.93 (one edge per target)."),
             edge("subjectTo", "118.93",
                  "subject to sections 114.2 and 118.93",
                  ""),
         ],
         quote="In the case of a trust that is a graduated rate estate"),

    rule("ITA-104-24", "104(24)", "104", "definition", "the Act",
         "For ss. 104(6), (7), (7.01), (13), (16) and (20), subpara. 53(2)(h)(i.1) and ss. 94(5.2) and (8), an amount is deemed not to have become payable to a beneficiary in a taxation year unless it was paid in the year to the beneficiary or the beneficiary was entitled in the year to enforce payment of it.",
         conditions=[
             "Paid in the year to the beneficiary, OR beneficiary was entitled in the year to enforce payment of it",
         ],
         overrides=[
             edge("deeming", "unpaid and unenforceable amount deemed not to have become payable to beneficiary",
                  "an amount is deemed not to have become payable to a beneficiary in a taxation year unless it was paid in the year to the beneficiary or the beneficiary was entitled in the year to enforce payment of it",
                  ""),
         ],
         quote="For the purposes of subsections (6), (7), (7.01), (13), (16) and (20), subparagraph 53(2)(h)(i.1) and subsections 94(5.2) and (8), an amount is deemed not to have become payable to a beneficiary in a taxation year unless it was paid in the year to the beneficiary or the beneficiary was entitled in the year to enforce payment of it.",
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-27", "104(27)", "104", "definition", "the Act",
         "Where a trust resident in Canada that is an individual's graduated rate estate receives a superannuation/pension benefit or foreign retirement arrangement benefit and designates a beneficiary's share in its return (part of the beneficiary's s. 104(13) income, not designated to any other beneficiary): (c) if the benefit is subpara. (a)(i) s. 118(7) pension income and the beneficiary is the individual's spouse or common-law partner, it is deemed qualifying pension income for ss. 118(3) and (7); (d) if a single RPP death lump sum (excluding actuarial surplus) for a spouse/CLP or a para. 60(j)-eligible amount, it is an eligible amount for para. 60(j); and (e) if a single RPP death lump sum (excluding actuarial surplus) for a child or grandchild who was (i) financially dependent due to mental/physical infirmity (cl. 60(l)(v)(B.01)) or (ii) under age 18 at death (subcl. 60(l)(v)(B.1)(II)), it is deemed a para. 60(l) RPP rollover payment. (Bilingual notes: French folds EN (a)-(b) into the chapeau so EN (c)-(e) correspond to FR (a)-(c); in subpara. (d)(ii) [FR (b)(ii)], EN is counterfactual 'would be ... if the benefit had been received by the beneficiary' whereas FR phrases it as a condition 'à la condition que le bénéficiaire ait reçu celle-ci au même moment que la fiducie' — shared meaning is the EN hypothetical.)",
         conditions=[
             "Trust is resident in Canada and is the graduated rate estate of the individual in the taxation year",
             "Receives a superannuation or pension benefit or a benefit out of or under a foreign retirement arrangement",
             "Designated in trust's Part I return, reasonably part of beneficiary's s. 104(13) income, and not designated to another beneficiary",
             "Paragraph (c): spouse/CLP pension income credit (ss. 118(3)/(7))",
             "Paragraph (d): spouse/CLP RPP death single amount (excl. actuarial surplus) or para. 60(j) transfer",
             "Paragraph (e): infirm dependent child/grandchild (cl. 60(l)(v)(B.01)) or child/grandchild under age 18 at death (subcl. 60(l)(v)(B.1)(II))",
         ],
         overrides=[
             edge("deeming", "designated GRE pension benefit deemed qualifying pension income for ss. 118(3)/(7) under 104(27)(c)",
                  "the beneficiary’s share of the benefit shall be deemed, for the purposes of subsections 118(3) and 118(7), to be a payment described in subparagraph (a)(i) of the definition pension income in subsection 118(7)",
                  ""),
             edge("deeming", "infirm dependent child/grandchild RPP death payment deemed para. 60(l) payment under 104(27)(e)(i)",
                  "is deemed, for the purposes of paragraph 60(l), to be an amount from a registered pension plan included in computing the beneficiary’s income for the particular year as a payment described in clause 60(l)(v)(B.01)",
                  ""),
             edge("deeming", "under-18 child/grandchild RPP death payment deemed para. 60(l) payment under 104(27)(e)(ii)",
                  "is deemed, for the purposes of paragraph 60(l), to be an amount from a registered pension plan included in computing the beneficiary’s income for the particular year as a payment described in subclause 60(l)(v)(B.1)(II)",
                  ""),
         ],
         quote="If a trust, in a taxation year in which it is resident in Canada and is the graduated rate estate of an individual, receives a superannuation or pension benefit or a benefit out of or under a foreign retirement arrangement",
         amounts=[("child/grandchild age limit under 104(27)(e)(ii) (< 18)", 18, 1)],
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-27.1", "104(27.1)", "104", "definition", "the Act",
         "Where a trust resident in Canada that is an individual's graduated rate estate receives a non-periodic lump-sum amount from a deferred profit sharing plan (DPSP) as a consequence of the death of an employee-participant, the portion included in trust income under s. 147(10), reasonably part of the surviving spouse or common-law partner's s. 104(13) income, and designated in the trust's return is an eligible amount for the spouse/CLP under para. 60(j).",
         conditions=[
             "Trust is resident in Canada and is the graduated rate estate of the individual in the trust year",
             "Receives a DPSP amount as a consequence of the individual's death, not part of a series of periodic payments",
             "Individual was an employee of a participating employer",
             "Portion is included in trust income under s. 147(10), reasonably part of surviving spouse/CLP's s. 104(13) income, and designated in trust's Part I return",
         ],
         quote="Where (a) a trust, in a taxation year (in this subsection referred to as the “trust year”) in which it is resident in Canada and is the graduated rate estate of an individual, receives an amount from a deferred profit sharing plan",
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-28", "104(28)", "104", "definition", "the Act",
         "If an individual's graduated rate estate receives a death benefit amount on or after the individual's death in recognition of service in an office or employment, the portion reasonably considered paid or payable to a beneficiary under the estate is deemed (a) received by the beneficiary at that time in recognition of the individual's service, and (b) except for s. 104(28), not received by the estate.",
         conditions=[
             "Graduated rate estate receives an amount on or after the individual's death in recognition of service in an office or employment",
             "Portion reasonably considered paid or payable to a beneficiary under the estate",
         ],
         overrides=[
             edge("deeming", "estate death benefit flowed through to beneficiary deemed received directly by beneficiary and not by estate",
                  "to be an amount received by the beneficiary at that time on or after the death in recognition of the individual’s service in an office or employment; and (b) except for purposes of this subsection, not to have been received by the estate",
                  ""),
         ],
         quote="If the graduated rate estate of an individual receives an amount on or after the individual’s death in recognition of the individual’s service in an office or employment",
         def_links=["ITA-108-1-BEN"]),

    rule("ITA-104-30", "104(30)", "104", "duty", "a trust paying Part XII.2 tax",
         "For Part I purposes, there shall be deducted in computing the income of a trust for a taxation year the tax paid by the trust for the year under Part XII.2.",
         quote="For the purposes of this Part, there shall be deducted in computing the income of a trust for a taxation year the tax paid by the trust for the year under Part XII.2."),

    rule("ITA-104-31", "104(31)", "104", "definition", "the Act",
         "The amount in respect of a trust's taxation year deemed under s. 210.2(3) to have been paid by a beneficiary on account of Part I tax (refundable Part XII.2 tax credit) is deemed, for s. 104(13), to be an amount in respect of trust income for the year that became payable by the trust to the beneficiary at year-end.",
         conditions=[
             "Amount deemed paid by beneficiary under s. 210.2(3) for the trust's taxation year",
         ],
         overrides=[
             edge("deeming", "beneficiary's Part XII.2 refundable tax credit grossed up as trust income payable under s. 104(13)",
                  "shall, for the purposes of subsection 104(13), be deemed to be an amount in respect of the income of the trust for the year that has become payable by the trust to the beneficiary at the end of the year",
                  ""),
         ],
         quote="The amount in respect of a taxation year of a trust that is deemed under subsection 210.2(3) to have been paid by a beneficiary under the trust on account of the beneficiary’s tax under this Part",
         def_links=["ITA-108-1-BEN"]),
]

# ======================================================================
# PART 4: Trusts (cont.) — ss. 105, 106, 107, 107.1, 107.2, 107.3, 107.4, 108
# ======================================================================

DATA += [
    # ------------------------------------------------------------------
    # s. 105: Benefits under trust
    # ------------------------------------------------------------------
    rule("ITA-105-1", "105(1)", "105", "duty", "a taxpayer receiving benefits from or under a trust",
         "Subject to s. 105(2), the value of all benefits to a taxpayer during a taxation year from or under a trust (irrespective of when created) shall be included in computing the taxpayer's income for the year, except to the extent that the value (a) is otherwise required to be included in computing the taxpayer's income for a taxation year, or (b) has been deducted under para. 53(2)(h) in computing the ACB of the taxpayer's trust interest (or would be so deducted if para. 53(2)(h) applied and were read without clause 53(2)(h)(i.1)(B)).",
         conditions=[
             "Benefit to taxpayer during a taxation year from or under a trust, irrespective of when created",
             "Carve-out (a): value otherwise required to be included in income for a taxation year",
             "Carve-out (b): value deducted (or that would be deducted without clause 53(2)(h)(i.1)(B)) under para. 53(2)(h) in computing ACB",
         ],
         overrides=[
             edge("subjectTo", "105(2)",
                  "subject to subsection 105(2)",
                  "Upkeep/maintenance/taxes paid out of trust income governed specifically by s. 105(2)."),
         ],
         quote="The value of all benefits to a taxpayer during a taxation year from or under a trust, irrespective of when created, shall, subject to subsection 105(2), be included in computing the taxpayer’s income for the year",
         def_links=["ITA-108-1-TRUST"]),

    rule("ITA-105-2", "105(2)", "105", "duty", "a tenant for life or other beneficiary",
         "Such part of an amount paid by a trust out of income of the trust for the upkeep, maintenance or taxes of or in respect of property that, under the terms of the trust arrangement, is required to be maintained for the use of a tenant for life or a beneficiary as is reasonable in the circumstances shall be included in computing the income of the tenant for life or other beneficiary from the trust for the taxation year for which it was paid.",
         conditions=[
             "Paid by a trust out of income of the trust for upkeep, maintenance or taxes of or in respect of property",
             "Property is required under the terms of the trust arrangement to be maintained for the use of a tenant for life or a beneficiary",
             "Extent limit: such part as is reasonable in the circumstances",
         ],
         quote="Such part of an amount paid by a trust out of income of the trust for the upkeep, maintenance or taxes of or in respect of property that, under the terms of the trust arrangement, is required to be maintained for the use of a tenant for life or a beneficiary",
         def_links=["ITA-108-1-TRUST", "ITA-108-1-BEN"]),

    # ------------------------------------------------------------------
    # s. 106: Income interest in trust
    # ------------------------------------------------------------------
    rule("ITA-106-1", "106(1)", "106", "permission", "a taxpayer with income from an income interest in a trust",
         "Where an amount in respect of a taxpayer's income interest in a trust has been included in computing income for a taxation year by reason of s. 106(2) or s. 104(13) (except to the extent deducted in computing taxable income under s. 112(1) or s. 138(6)), the taxpayer may deduct in computing income for the year the lesser of (a) the amount so included and (b) the excess, if any, of the cost of the income interest over all amounts in respect of the interest that were deductible under s. 106(1) for previous taxation years (whether or not actually claimed). (Bilingual divergence: EN measures 'the cost to the taxpayer of the income interest' whereas FR says 'prix que le contribuable a payé en contrepartie' — narrower on its face.)",
         conditions=[
             "Amount in respect of taxpayer's income interest included in income under s. 106(2) or s. 104(13)",
             "Excludes amounts deducted in computing taxable income under s. 112(1) or s. 138(6)",
             "Reduced by amounts that were deductible (FR 'qui étaient déductibles') under s. 106(1) for previous taxation years",
         ],
         quote="Where an amount in respect of a taxpayer’s income interest in a trust has been included in computing the taxpayer’s income for a taxation year by reason of subsection 106(2) or 104(13)",
         formula=lesser(var("includedIncomeInterestAmount"), excess(var("costOfIncomeInterest"), var("prior106_1DeductibleAmounts"))),
         def_links=["ITA-108-1-II", "ITA-106-1.1", "ITA-108-1-TRUST"]),

    rule("ITA-106-1.1", "106(1.1)", "106", "definition", "the Act",
         "The cost to a taxpayer of an income interest in a trust is deemed to be nil unless (a) any part of the interest was acquired from a person who was the beneficiary in respect of the interest immediately before that acquisition, or (b) the cost of any part would otherwise be determined not to be nil under para. 128.1(1)(c) or (4)(c).",
         conditions=[
             "Default deemed cost is nil",
             "Carve-out (a): acquired from the immediate prior beneficiary",
             "Carve-out (b): non-nil cost under para. 128.1(1)(c) or (4)(c) immigration/emigration rules",
         ],
         overrides=[
             edge("deeming", "cost of an income interest in a trust deemed nil unless acquired from prior beneficiary or under s. 128.1",
                  "The cost to a taxpayer of an income interest of the taxpayer in a trust is deemed to be nil unless",
                  ""),
         ],
         quote="The cost to a taxpayer of an income interest of the taxpayer in a trust is deemed to be nil unless",
         def_links=["ITA-108-1-II", "ITA-108-1-BEN"]),

    rule("ITA-106-2", "106(2)", "106", "duty", "a taxpayer disposing of an income interest in a trust",
         "Where in a taxation year a taxpayer disposes of an income interest in a trust, (a) except where s. 106(3) applies, there shall be included in computing income for the year the amount, if any, by which proceeds of disposition exceed any enforceable-payment right amount already included under s. 104(13); (b) any taxable capital gain or allowable capital loss from the disposition is deemed nil; and (c) for greater certainty, the cost of each property received as consideration is its fair market value at disposition.",
         conditions=[
             "Taxpayer disposes of an income interest in a trust in a taxation year",
             "Paragraph (a) does not apply where s. 106(3) applies (trust distribution of property in satisfaction of income interest)",
         ],
         overrides=[
             edge("exception", "106(3)",
                  "except where subsection (3) applies to the disposition",
                  "Trust property distributions in satisfaction of an income interest are governed by s. 106(3)."),
             edge("deeming", "taxable capital gain or allowable capital loss on disposition of income interest deemed nil",
                  "any taxable capital gain or allowable capital loss of the taxpayer from the disposition shall be deemed to be nil",
                  ""),
             edge("forGreaterCertainty", "cost of consideration property received on disposition of income interest is FMV",
                  "for greater certainty, the cost to the taxpayer of each property received by the taxpayer as consideration for the disposition is the fair market value of the property at the time of the disposition",
                  ""),
         ],
         quote="Where in a taxation year a taxpayer disposes of an income interest in a trust",
         formula=excess(var("dispositionProceeds"), var("priorIncludedEnforceableRight")),
         def_links=["ITA-108-1-II", "ITA-108-1-TRUST"]),

    rule("ITA-106-3", "106(3)", "106", "definition", "the Act",
         "For greater certainty, where at any time property of a trust is distributed by the trust to a beneficiary in satisfaction of all or any part of the beneficiary's income interest in the trust, the trust is deemed to have disposed of the property for proceeds of disposition equal to its fair market value at that time.",
         conditions=[
             "Property of a trust distributed by the trust to a beneficiary",
             "Distribution is in satisfaction of all or any part of the taxpayer's income interest in the trust",
         ],
         overrides=[
             edge("forGreaterCertainty", "trust distribution in satisfaction of income interest deemed FMV disposition",
                  "For greater certainty, where at any time any property of a trust has been distributed by the trust to a taxpayer who was a beneficiary under the trust in satisfaction of all or any part of the taxpayer’s income interest in the trust",
                  ""),
             edge("deeming", "trust deemed to dispose of property distributed for income interest at FMV",
                  "the trust shall be deemed to have disposed of the property for proceeds of disposition equal to the fair market value of the property at that time",
                  ""),
         ],
         quote="For greater certainty, where at any time any property of a trust has been distributed by the trust to a taxpayer who was a beneficiary under the trust in satisfaction of all or any part of the taxpayer’s income interest in the trust",
         def_links=["ITA-108-1-II", "ITA-108-1-BEN"]),

    # ------------------------------------------------------------------
    # s. 107: Disposition of capital interest & trust distributions
    # ------------------------------------------------------------------
    rule("ITA-107-1-A", "107(1)(a)", "107", "definition", "the Act",
         "Where a taxpayer disposes of all or part of a capital interest in a personal trust or prescribed trust, for computing the taxpayer's capital gain (if any) from the disposition, the ACB immediately before disposition is — unless any part of the interest was ever acquired for consideration and the trust is non-resident at disposition — deemed to be the greater of (i) ACB otherwise determined and (ii) the excess, if any, of cost amount immediately before disposition over total para. 53(2)(g.1) deductions.",
         conditions=[
             "Trust is a personal trust or a prescribed trust",
             "Applies only for computing the taxpayer's capital gain, if any, from the disposition (not a capital loss)",
             "Carve-out: does not apply if any part of the interest has ever been acquired for consideration and the trust is non-resident at disposition",
         ],
         overrides=[
             edge("deeming", "ACB floor for computing capital gain on disposition of capital interest in personal/prescribed trust",
                  "deemed to be the greater of (i) its adjusted cost base, otherwise determined, to the taxpayer immediately before the disposition, and (ii) the amount, if any, by which",
                  ""),
         ],
         quote="where the trust is a personal trust or a prescribed trust, for the purpose of computing the taxpayer’s capital gain, if any, from the disposition, the adjusted cost base to the taxpayer of the interest",
         formula=greater(var("capitalInterestAcbOtherwise"), excess(var("capitalInterestCostAmount"), var("para53_2_g1Deductions"))),
         def_links=["ITA-108-1-CI", "ITA-108-1-CA"]),

    rule("ITA-107-1-C", "107(1)(c)", "107", "definition", "the Act",
         "Where a taxpayer (other than a mutual fund trust) disposes of all or part of a capital interest in a trust, the taxpayer's loss from the disposition is deemed reduced (floored at zero) by the excess of relevant prior corporate dividends designated under s. 104(19) or s. 104(20) (post-1987 if the trust is a unit trust) — namely deductible s. 104(19) and all s. 104(20) for corporations, both s. 104(19) and (20) for trusts, and s. 104(20) for other non-partnership taxpayers — over the portion that previously reduced a loss under para. 107(1)(c).",
         conditions=[
             "Taxpayer is not a mutual fund trust",
             "Dividends received by trust before disposition (after 1987 if unit trust) and designated under s. 104(19) or (20): (A) for a corporation, s. 104(19) taxable dividends to the extent deductible under s. 112 or s. 115(1) or s. 138(6) in computing taxable income or taxable income earned in Canada for any taxation year, plus s. 104(20) non-taxable dividends; (B) for another trust, s. 104(19) and (20) dividends; (C) for any other non-partnership taxpayer, s. 104(20) dividends",
         ],
         overrides=[
             edge("deeming", "dividend stop-loss reduction on disposition of capital interest in a trust",
                  "the taxpayer’s loss from the disposition is deemed to be the amount, if any, by which the amount of that loss otherwise determined exceeds the amount, if any, by which",
                  ""),
         ],
         quote="where the taxpayer is not a mutual fund trust, the taxpayer’s loss from the disposition is deemed to be the amount, if any, by which the amount of that loss otherwise determined exceeds",
         formula=excess(var("capitalInterestLossOtherwise"), excess(var("totalDesignatedTrustDividends"), var("prior107_1_cLossReductions"))),
         def_links=["ITA-108-1-CI", "ITA-108-2", "ITA-108-1-TRUST"]),

    rule("ITA-107-1-D", "107(1)(d)", "107", "definition", "the Act",
         "Where a partnership disposes of all or part of a capital interest in a trust, the share of a partner (other than another partnership or a mutual fund trust) in the partnership's loss is deemed reduced (floored at zero) by the excess of relevant prior s. 104(19)/(20) dividends flowed through to the partner (deductible s. 104(19) and s. 104(20) for corporations; s. 104(20) for non-trust individuals; both for trusts; post-1987 if unit trust) over the portion that previously reduced a loss under para. 107(1)(d).",
         conditions=[
             "Disposing taxpayer is a partnership; applies to a partner other than another partnership or a mutual fund trust",
             "Dividends received by trust before disposition (after 1987 if unit trust) and designated to the partnership: (A) for a corporate partner, s. 104(19) taxable dividends to the extent deductible under s. 112 or s. 115(1) or s. 138(6) in computing taxable income or taxable income earned in Canada for any taxation year, plus s. 104(20) dividends received; (B) for a non-trust individual, s. 104(20) dividends received; (C) for another trust, s. 104(19) and (20) dividends received (or that would have been received without s. 104(19))",
         ],
         overrides=[
             edge("deeming", "partnership look-through dividend stop-loss on disposition of trust capital interest",
                  "the share of a person (other than another partnership or a mutual fund trust) of any loss of the partnership from the disposition is deemed to be the amount, if any, by which that loss otherwise determined exceeds",
                  ""),
         ],
         quote="where the taxpayer is a partnership, the share of a person (other than another partnership or a mutual fund trust) of any loss of the partnership from the disposition is deemed to be the amount, if any, by which",
         formula=excess(var("partnerShareOfLossOtherwise"), excess(var("partnerDesignatedTrustDividends"), var("prior107_1_dLossReductions"))),
         def_links=["ITA-108-1-CI", "ITA-108-2", "ITA-108-1-TRUST"]),

    rule("ITA-107-1-E", "107(1)(e)", "107", "definition", "the Act",
         "If a capital interest in a trust is not capital property of the taxpayer, notwithstanding the s. 108(1) definition 'cost amount', its cost amount is deemed to be the excess, if any, of its cost amount otherwise determined (without para. 107(1)(e) and s. 108(1) 'cost amount') over total prior non-income capital distributions payable before disposition described in subpara. 53(2)(h)(i.1) (read without subclause (B)(I)).",
         conditions=[
             "Capital interest is not capital property of the taxpayer (e.g., held on income account)",
         ],
         overrides=[
             edge("notwithstanding", "108(1)",
                  "notwithstanding the definition cost amount in subsection 108(1), its cost amount is deemed to be the amount, if any, by which",
                  ""),
             edge("deeming", "cost amount of non-capital trust interest reduced by prior return-of-capital distributions",
                  "its cost amount is deemed to be the amount, if any, by which",
                  ""),
         ],
         quote="if the capital interest is not a capital property of the taxpayer, notwithstanding the definition cost amount in subsection 108(1), its cost amount is deemed to be the amount, if any, by which",
         formula=excess(var("nonCapitalInterestCostAmount"), var("priorSubpara53_2_h_i1Distributions")),
         def_links=["ITA-108-1-CI", "ITA-108-1-CA", "ITA-108-1-TRUST"]),

    rule("ITA-107-1.1", "107(1.1)", "107", "definition", "the Act",
         "The cost to a taxpayer of a capital interest in a personal trust or prescribed trust is deemed to be (a) the para. 110.6(19)(a) elected cost where the taxpayer elected under s. 110.6(19) on the interest and the trust did not elect on any trust property, and (b) in any other case, nil, unless (i) any part was acquired from the immediate prior beneficiary or (ii) cost would otherwise be non-nil under pre-1993 s. 48 or para. 111(4)(e) or 128.1(1)(c)/(4)(c).",
         conditions=[
             "Trust is a personal trust or a prescribed trust",
             "Paragraph (a): taxpayer made 1994 s. 110.6(19) election on interest and trust did not",
             "Paragraph (b): nil unless acquired from prior beneficiary or non-nil under pre-1993 s. 48, 111(4)(e), or 128.1(1)(c)/(4)(c)",
         ],
         overrides=[
             edge("deeming", "cost of capital interest in personal or prescribed trust deemed nil unless carved out",
                  "The cost to a taxpayer of a capital interest of the taxpayer in a personal trust or a prescribed trust is deemed to be",
                  ""),
         ],
         quote="The cost to a taxpayer of a capital interest of the taxpayer in a personal trust or a prescribed trust is deemed to be",
         def_links=["ITA-108-1-CI", "ITA-108-1-BEN"]),

    rule("ITA-107-1.2", "107(1.2)", "107", "definition", "the Act",
         "For the purpose of s. 10 (inventory valuation), the FMV at any time of a capital interest in a trust is deemed to be the total of (a) its FMV otherwise determined and (b) all prior subpara. 53(2)(h)(i.1) (without subclause (B)(I)) amounts that became payable to the taxpayer before that time.",
         conditions=[
             "Applies for s. 10 inventory valuation of a capital interest in a trust",
         ],
         overrides=[
             edge("deeming", "inventory FMV of trust capital interest increased by prior return-of-capital distributions",
                  "the fair market value at any time of a capital interest in a trust is deemed to be equal to the amount that is the total of",
                  ""),
         ],
         quote="For the purpose of section 10, the fair market value at any time of a capital interest in a trust is deemed to be equal to the amount that is the total of",
         formula=add(var("propertyFmv"), var("priorSubpara53_2_h_i1Distributions")),
         def_links=["ITA-108-1-CI"]),

    rule("ITA-107-2", "107(2)", "107", "definition", "the Act",
         "Subject to ss. 107(2.001), (2.002) and (4) to (5), where property of a personal trust or prescribed trust is distributed (otherwise than as a SIFT trust wind-up event) to a beneficiary in resulting disposition of all or part of the beneficiary's capital interest, (a) the trust is deemed to dispose of the property at its cost amount immediately before distribution, (b)/(b.1) beneficiary acquires at trust cost amount plus 100% (non-depreciable capital property) or 50% (other property) of any ACB-over-cost-amount excess (encoded in ITA-107-2-B-CAP and ITA-107-2-B-OTH), (c) beneficiary proceeds of disposition of capital interest encoded in ITA-107-2-C, and (d) for depreciable property where trust capital cost exceeds beneficiary's deemed cost, trust capital cost and deemed prior CCA carry over. (Bilingual note: in subpara. (d)(ii), EN says 'deemed to have been allowed' whereas FR says 'réputé avoir été déductible'.)",
         conditions=[
             "Property of a personal trust or prescribed trust distributed (not a SIFT trust wind-up event) to a beneficiary",
             "Resulting disposition of all or any part of the beneficiary's capital interest in the trust",
             "Paragraph (d): depreciable property capital cost and deemed prior CCA carryover when trust capital cost > beneficiary deemed cost",
         ],
         overrides=[
             edge("subjectTo", "107(2.001)",
                  "Subject to subsections (2.001), (2.002) and (4) to (5)",
                  "Also subject to ss. 107(2.002), (4), (4.1), (4.2) and (5)."),
             edge("subjectTo", "107(2.002)",
                  "Subject to subsections (2.001), (2.002) and (4) to (5)",
                  ""),
             edge("subjectTo", "107(4)",
                  "Subject to subsections (2.001), (2.002) and (4) to (5)",
                  ""),
             edge("subjectTo", "107(4.1)",
                  "Subject to subsections (2.001), (2.002) and (4) to (5)",
                  ""),
             edge("subjectTo", "107(4.2)",
                  "Subject to subsections (2.001), (2.002) and (4) to (5)",
                  ""),
             edge("subjectTo", "107(5)",
                  "Subject to subsections (2.001), (2.002) and (4) to (5)",
                  ""),
             edge("deeming", "personal trust rollover: trust deemed to dispose of distributed property at cost amount",
                  "the trust shall be deemed to have disposed of the property for proceeds of disposition equal to its cost amount to the trust immediately before that time",
                  ""),
             edge("deeming", "depreciable property capital cost carryover under 107(2)(d)(i)",
                  "the capital cost to the taxpayer of the property shall be deemed to be the amount that was the capital cost of the property to the trust",
                  ""),
             edge("deeming", "excess of trust capital cost over beneficiary cost deemed prior CCA under 107(2)(d)(ii)",
                  "the excess shall be deemed to have been allowed to the taxpayer in respect of the property under regulations made under paragraph 20(1)(a)",
                  ""),
         ],
         quote="Subject to subsections (2.001), (2.002) and (4) to (5), if at any time a property of a personal trust or a prescribed trust is distributed",
         def_links=["ITA-108-1-CI", "ITA-108-1-BEN", "ITA-108-1-TRUST"]),

    rule("ITA-107-2-B-CAP", "107(2)(b)", "107", "definition", "the Act",
         "Under a s. 107(2) rollover distribution of non-depreciable capital property (where para. 107(2)(b.1)(i) sets the specified percentage to 100%), subject to s. 107(2.2), the beneficiary is deemed to acquire the property at a cost equal to the trust's cost amount immediately before distribution plus 100% of the excess, if any, of the beneficiary's ACB of the capital interest (without para. 107(1)(a)) over its cost amount to the beneficiary.",
         conditions=[
             "Subsection 107(2) applies to the distribution",
             "Distributed property is capital property (other than depreciable property), so para. (b.1)(i) specified percentage is 100%",
         ],
         overrides=[
             edge("subjectTo", "107(2.2)",
                  "subject to subsection (2.2), the taxpayer is deemed to have acquired the property at a cost equal to",
                  ""),
             edge("deeming", "beneficiary's deemed cost of non-depreciable capital property on s. 107(2) rollover",
                  "the taxpayer is deemed to have acquired the property at a cost equal to the total of its cost amount to the trust immediately before that time and the specified percentage of the amount, if any, by which",
                  ""),
         ],
         quote="subject to subsection (2.2), the taxpayer is deemed to have acquired the property at a cost equal to the total of its cost amount to the trust immediately before that time and the specified percentage",
         formula=add(var("trustPropertyCostAmount"), excess(var("beneficiaryCapitalInterestAcb"), var("beneficiaryCapitalInterestCostAmount"))),
         amounts=[("specified percentage for non-depreciable capital property", 100, 100)],
         def_links=["ITA-108-1-CI", "ITA-108-1-CA"]),

    rule("ITA-107-2-B-OTH", "107(2)(b.1)", "107", "definition", "the Act",
         "Under a s. 107(2) rollover distribution of property other than non-depreciable capital property (e.g., depreciable property or inventory, where subpara. 107(2)(b.1)(iii) sets the specified percentage to 50%), subject to s. 107(2.2), the beneficiary is deemed to acquire the property at a cost equal to the trust's cost amount immediately before distribution plus 50% of the excess, if any, of the beneficiary's ACB of the capital interest (without para. 107(1)(a)) over its cost amount to the beneficiary.",
         conditions=[
             "Subsection 107(2) applies to the distribution",
             "Distributed property is not non-depreciable capital property, so subpara. (b.1)(iii) specified percentage is 50%",
         ],
         overrides=[
             edge("subjectTo", "107(2.2)",
                  "subject to subsection (2.2), the taxpayer is deemed to have acquired the property at a cost equal to",
                  ""),
             edge("deeming", "beneficiary's deemed cost of non-capital or depreciable property on s. 107(2) rollover (50% bump)",
                  "the taxpayer is deemed to have acquired the property at a cost equal to the total of its cost amount to the trust immediately before that time and the specified percentage",
                  ""),
         ],
         quote="in any other case, 50%",
         formula=add(var("trustPropertyCostAmount"), rate("1/2", excess(var("beneficiaryCapitalInterestAcb"), var("beneficiaryCapitalInterestCostAmount")))),
         amounts=[("specified percentage for other property", 50, 100)],
         def_links=["ITA-108-1-CI", "ITA-108-1-CA", "ITA-108-1-TRUST"]),

    rule("ITA-107-2-C", "107(2)(c)", "107", "definition", "the Act",
         "Under a s. 107(2) rollover distribution, the beneficiary's proceeds of disposition of the capital interest (or part of it) disposed of on the distribution are deemed to be the amount, if any, by which (i) the deemed cost of the distributed property under para. 107(2)(b) computed as if the specified percentage were 100% exceeds (ii) total eligible offsets (assumed debt) of the beneficiary in respect of that interest.",
         conditions=[
             "Subsection 107(2) applies to the distribution",
         ],
         overrides=[
             edge("deeming", "beneficiary's deemed proceeds of disposition of capital interest under s. 107(2)(c)",
                  "the taxpayer’s proceeds of disposition of the capital interest in the trust (or of the part of it) disposed of by the taxpayer on the distribution are deemed to be equal to the amount, if any, by which",
                  ""),
         ],
         quote="the taxpayer’s proceeds of disposition of the capital interest in the trust (or of the part of it) disposed of by the taxpayer on the distribution are deemed to be equal to the amount, if any, by which",
         formula=excess(
             add(var("trustPropertyCostAmount"), excess(var("beneficiaryCapitalInterestAcb"), var("beneficiaryCapitalInterestCostAmount"))),
             var("eligibleOffsetsTotal"),
         ),
         def_links=["ITA-108-1-CI", "ITA-108-1-CA", "ITA-108-1-EO", "ITA-108-1-TRUST"]),

    rule("ITA-107-2.001", "107(2.001)", "107", "permission", "a trust electing out of the s. 107(2) rollover",
         "Where a trust distributes property to a beneficiary in full or partial satisfaction of a capital interest and elects in prescribed form filed with its return for the distribution year, s. 107(2) does not apply if (a) the trust is resident in Canada at distribution, (b) the property is taxable Canadian property, or (c) the property is capital property or inventory used in a business carried on by the trust through a Canadian permanent establishment immediately before distribution.",
         conditions=[
             "Distribution in full or partial satisfaction of beneficiary's capital interest",
             "Election in prescribed form filed with the trust's return for the distribution year",
             "At least one of (a) trust resident in Canada, (b) taxable Canadian property, or (c) Canadian PE business capital property or inventory",
         ],
         overrides=[
             edge("exception", "107(2)",
                  "subsection (2) does not apply to the distribution if",
                  "Elects out of s. 107(2) rollover into s. 107(2.1) FMV distribution."),
         ],
         quote="Where a trust makes a distribution of a property to a beneficiary of the trust in full or partial satisfaction of the beneficiary’s capital interest in the trust and so elects in prescribed form",
         def_links=["ITA-108-1-CI"]),

    rule("ITA-107-2.002", "107(2.002)", "107", "permission", "a beneficiary of a non-resident trust electing out of s. 107(2)",
         "Where a non-resident trust distributes non-para. 107(2.001)(b)/(c) property in satisfaction of a capital interest and the beneficiary elects in prescribed form filed with the beneficiary's return for the distribution year, (a) s. 107(2) does not apply and (b) for subpara. 107(1)(a)(ii), the beneficiary's cost amount of the interest is deemed nil.",
         conditions=[
             "Trust is non-resident",
             "Property is not described in para. 107(2.001)(b) or (c)",
             "Beneficiary elects in prescribed form filed with the beneficiary's return for the distribution year",
         ],
         overrides=[
             edge("exception", "107(2)",
                  "subsection (2) does not apply to the distribution",
                  ""),
             edge("deeming", "beneficiary cost amount deemed nil for subpara. 107(1)(a)(ii) on s. 107(2.002) opt-out",
                  "for the purpose of subparagraph (1)(a)(ii), the cost amount of the interest to the beneficiary is deemed to be nil",
                  ""),
         ],
         quote="Where a non-resident trust makes a distribution of a property (other than a property described in paragraph (2.001)(b) or (c)) to a beneficiary of the trust",
         def_links=["ITA-108-1-CI", "ITA-108-1-CA"]),

    rule("ITA-107-2.01", "107(2.01)", "107", "permission", "a personal trust distributing a principal residence under s. 107(2)",
         "Where property that would be a principal residence of a personal trust (if designated under para. (c.1) of s. 54 'principal residence') is distributed to a taxpayer under s. 107(2) and the trust elects in its return for that year, (a) the trust is deemed to have disposed of the property immediately before distribution for FMV proceeds and (b) reacquired it at that time at FMV cost (allowing the trust to claim the principal residence exemption before rolling out).",
         conditions=[
             "Property qualifies as principal residence of a personal trust if designated under para. (c.1) of s. 54",
             "Distributed under s. 107(2)",
             "Trust elects in its return of income for the taxation year",
         ],
         overrides=[
             edge("deeming", "deemed FMV disposition immediately before s. 107(2) principal residence rollout under 107(2.01)(a)",
                  "the trust shall be deemed to have disposed of the property immediately before the particular time that is immediately before that time for proceeds of disposition equal to the fair market value of the property at that time",
                  ""),
             edge("deeming", "deemed FMV reacquisition immediately before rollout under 107(2.01)(b)",
                  "the trust shall be deemed to have reacquired the property at the particular time at a cost equal to that fair market value",
                  ""),
         ],
         quote="Where property that would, if a personal trust had designated the property under paragraph (c.1) of the definition principal residence in section 54, be a principal residence"),

    rule("ITA-107-2.1", "107(2.1)", "107", "definition", "the Act",
         "Where trust property is distributed to a beneficiary resulting in disposition of all or part of a capital interest (ignoring paras. (h)-(i) of s. 248(1) 'disposition') and ss. 107(2), 107(3.1), 88.1 and 132.2 do not apply: (a) trust is deemed to dispose of the property at FMV; (b) beneficiary acquires at FMV; (c) unless the trust is a mutual fund trust, beneficiary's proceeds of disposition of the capital interest equal the amount, if any, by which FMV (excluding para. (h)/(i) payments) exceeds the trust's accrued gain on non-resource property (the amount, if any, by which FMV exceeds cost amount plus para. (h)/(i) share) plus eligible offsets; (d) notwithstanding (a)-(c), for a non-resident trust distributing non-107(2.001)(b)/(c) property where s. 75(2) prevents any gain/loss, trust disposes at cost amount, beneficiary acquires at FMV, and beneficiary proceeds equal the amount, if any, by which FMV exceeds para. (h)/(i) payments and eligible offsets; and (e) pre-2003 mutual fund trust election to set beneficiary proceeds equal to FMV.",
         conditions=[
             "Distribution results in disposition of all or part of beneficiary's capital interest (reading s. 248(1) 'disposition' without paras. (h) and (i))",
             "Subsections 107(2) and (3.1) and sections 88.1 and 132.2 do not apply",
             "Paragraph (c) applies unless trust is a mutual fund trust",
             "Paragraph (d) overrides (a)-(c) for non-resident trust s. 75(2) non-taxable cases",
             "Paragraph (e) applies to pre-2003 mutual fund trust distributions where the trust elected under s. 107(2.11) for the year AND elects in prescribed form in respect of the distribution with its return for the year",
         ],
         overrides=[
             edge("deeming", "taxable trust distribution deemed at FMV for trust under 107(2.1)(a)",
                  "the trust is deemed to have disposed of the property for proceeds equal to its fair market value at that time",
                  ""),
             edge("deeming", "beneficiary deemed to acquire distributed property at FMV under 107(2.1)(b)",
                  "the beneficiary is deemed to have acquired the property at a cost equal to the proceeds determined under paragraph (a)",
                  ""),
             edge("deeming", "beneficiary proceeds of disposition of capital interest under 107(2.1)(c)",
                  "the beneficiary’s proceeds of disposition of the portion of the former interest disposed of by the beneficiary on the distribution are deemed to be equal to the amount, if any, by which",
                  ""),
             edge("notwithstanding", "107(2.1)",
                  "notwithstanding paragraphs (a) to (c)",
                  "Paragraph (d) overrides (a)-(c) for non-resident trusts where s. 75(2) eliminates gain/loss."),
             edge("deeming", "non-resident s. 75(2) trust deemed to dispose of property at cost amount under 107(2.1)(d)(i)",
                  "the trust is deemed to have disposed of the property for proceeds equal to the cost amount of the property",
                  ""),
             edge("deeming", "beneficiary of non-resident s. 75(2) trust deemed to acquire property at FMV under 107(2.1)(d)(ii)",
                  "the beneficiary is deemed to have acquired the property at a cost equal to the fair market value of the property",
                  ""),
             edge("deeming", "beneficiary proceeds on non-resident s. 75(2) distribution under 107(2.1)(d)(iii)",
                  "the beneficiary’s proceeds of disposition of the portion of the former interest disposed of by the beneficiary on the distribution are deemed to be equal to the amount, if any, by which (A) the fair market value of the property exceeds",
                  ""),
             edge("deeming", "pre-2003 electing mutual fund trust beneficiary proceeds deemed equal to para. (a) FMV under 107(2.1)(e)(ii)",
                  "the beneficiary’s proceeds of disposition of the portion of the former interest disposed of by the beneficiary on the distribution are deemed to be equal to the amount determined under paragraph (a)",
                  ""),
         ],
         quote="Where at any time a property of a trust is distributed by the trust to a beneficiary under the trust, there would, if this Act were read without reference to paragraphs (h) and (i) of the definition disposition",
         def_links=["ITA-108-1-CI", "ITA-108-1-EO", "ITA-108-1-BEN", "ITA-108-1-TRUST"]),

    rule("ITA-107-2.11", "107(2.11)", "107", "permission", "a Canadian-resident trust making s. 107(2.1) distributions",
         "If a trust resident in Canada makes one or more s. 107(2.1) distributions in a taxation year and elects in prescribed form filed with its return for that year or a preceding year, its pre-104(6) income for ss. 104(6) and (13) shall be computed without regard to (a) all non-CAD-cash s. 107(2.1) distributions to non-residents (including non-Canadian partnerships), or (b) all non-CAD-cash s. 107(2.1) distributions (keeping distribution gains taxed in the trust).",
         conditions=[
             "Trust is resident in Canada for the taxation year",
             "Makes one or more distributions to which s. 107(2.1) applies",
             "Elects in prescribed form filed with return for the year or a preceding year to apply para. (a) or para. (b)",
             "Excludes distributions of cash denominated in Canadian dollars",
         ],
         quote="If a trust that is resident in Canada for a taxation year makes in the taxation year one or more distributions to which subsection (2.1) applies and the trust elects in prescribed form",
         def_links=["ITA-102-1"]),

    rule("ITA-107-2.12", "107(2.12)", "107", "definition", "the Act",
         "An election under s. 107(2.11) by a mutual fund trust is deemed not made for its 2003 and subsequent taxation years if (a) made after December 20, 2000 for a taxation year ending before 2003 and (b) beneficiary proceeds of disposition were determined under para. 107(2.1)(e).",
         conditions=[
             "Trust is a mutual fund trust",
             "Election under s. 107(2.11) was made after December 20, 2000 for a year ending before 2003",
             "Beneficiary proceeds were determined under para. 107(2.1)(e)",
         ],
         overrides=[
             edge("deeming", "pre-2003 MFT s. 107(2.11) election deemed not made from 2003 onward",
                  "An election made under subsection (2.11) by a mutual fund trust is deemed, for the trust’s 2003 and subsequent taxation years, not to have been made if",
                  ""),
         ],
         quote="An election made under subsection (2.11) by a mutual fund trust is deemed, for the trust’s 2003 and subsequent taxation years, not to have been made if"),

    rule("ITA-107-2.2", "107(2.2)", "107", "permission", "a pre-2005 beneficiary of a flow-through entity trust",
         "Where before 2005 a beneficiary of a trust described in para. (h), (i) or (j) of s. 39.1(1) 'flow-through entity' received a distribution of non-money property in satisfaction of a trust interest and timely elects in prescribed form, there shall be added to the beneficiary's cost of that property the least of (a) unused exempt capital gains balance (s. 39.1(1) balance minus s. 39.1 capital gain reductions, twice s. 39.1 taxable capital gain reductions, and prior s. 107(2.2) bumps), (b) excess of property FMV over trust ACB, and (c) the designated amount.",
         conditions=[
             "Distribution occurred before 2005 from a para. (h), (i) or (j) s. 39.1(1) flow-through entity trust",
             "Property is not money",
             "Election filed in prescribed form on or before filing-due date for the taxation year",
         ],
         quote="Where at any time before 2005 a beneficiary under a trust described in paragraph (h), (i) or (j) of the definition flow-through entity in subsection 39.1(1) received a distribution of property",
         formula=lesser(
             excess(
                 var("exemptCapitalGainsBalance"),
                 add(
                     add(var("priorCapitalGainReductions39_1"), rate("2/1", var("priorTaxableCapitalGainReductions39_1"))),
                     var("prior107_2_2CostAdditions"),
                 ),
             ),
             lesser(excess(var("propertyFmv"), var("trustPropertyAcb")), var("designatedBumpAmount")),
         )),

    rule("ITA-107-3", "107(3)", "107", "applicationGate", "the Act",
         "Subsection 107(3.1) applies to a trust's distribution of property to a taxpayer if (a) it is a SIFT trust wind-up event to which s. 88.1 does not apply, (b) the property is a share and all shares distributed on any SIFT trust wind-up event of the trust are of a single class of a taxable Canadian corporation, and (c) where the trust is a SIFT wind-up entity, the distribution occurs <= 60 days after the earlier of the trust's first SIFT wind-up event and the first SIFT wind-up distribution to the trust by another trust.",
         conditions=[
             "Distribution is a SIFT trust wind-up event to which s. 88.1 does not apply",
             "Property is a share and only a single class of shares of a taxable Canadian corporation is distributed",
             "If trust is a SIFT wind-up entity, distribution occurs <= 60 days after the earlier of the two triggering wind-up events",
         ],
         overrides=[
             edge("subjectTo", "107(3.1)",
                  "Subsection (3.1) applies to a trust’s distribution of property to a taxpayer if",
                  ""),
         ],
         quote="Subsection (3.1) applies to a trust’s distribution of property to a taxpayer if",
         amounts=[("SIFT wind-up distribution window in days (<= 60)", 60, 1)]),

    rule("ITA-107-3.1", "107(3.1)", "107", "definition", "the Act",
         "Where s. 107(3.1) applies to a SIFT trust wind-up distribution: (a) trust disposes of shares at ACB; (b) taxpayer disposes of trust interest at cost amount; (c) taxpayer acquires shares at trust ACB (if taxpayer is sole beneficiary and is a SIFT wind-up entity or taxable Canadian corporation) or at taxpayer's trust-interest cost amount (in any other case); (d) 60-month taxable Canadian property taint if the trust interest was TCP; and (e) qualifying trust liabilities assumed by the corporation with unchanged maturity payout are deemed incurred by the corporation ab initio and never transferred or incurred by the trust.",
         conditions=[
             "Triggered by s. 107(3)",
             "Paragraph (c)(i): at all times at which the trust makes a distribution that is a SIFT trust wind-up event, taxpayer is the only beneficiary under the trust and is a SIFT wind-up entity or taxable Canadian corporation -> trust ACB; (c)(ii): other cases -> interest cost amount",
             "Paragraph (d): 60-month TCP taint if trust interest was TCP",
             "Paragraph (e): liability assumption rollover where maturity amount payable is unchanged",
         ],
         overrides=[
             edge("deeming", "SIFT trust wind-up: trust disposes of shares at ACB under 107(3.1)(a)",
                  "the trust is deemed to have disposed of the property for proceeds of disposition equal to the adjusted cost base to the trust of the property immediately before the distribution",
                  ""),
             edge("deeming", "SIFT trust wind-up: taxpayer disposes of trust interest at cost amount under 107(3.1)(b)",
                  "the taxpayer is deemed to have disposed of the taxpayer’s interest as a beneficiary under the trust for proceeds of disposition equal to the cost amount to the taxpayer of the interest immediately before the distribution",
                  ""),
             edge("deeming", "SIFT trust wind-up: taxpayer acquires shares at ACB or interest cost amount under 107(3.1)(c)",
                  "the taxpayer is deemed to have acquired the property at a cost equal to",
                  ""),
             edge("deeming", "SIFT trust wind-up: 60-month taxable Canadian property taint under 107(3.1)(d)",
                  "the property is deemed to be, at any time that is within 60 months after the distribution, taxable Canadian property of the taxpayer",
                  ""),
             edge("deeming", "SIFT trust wind-up: liability transfer deemed not to have occurred and incurred ab initio by corporation under 107(3.1)(e)",
                  "the transfer of the liability by the trust to the corporation is deemed not to have occurred, and (ii) the liability is deemed",
                  ""),
         ],
         quote="If this subsection applies to a trust’s distribution of property, the following rules apply:",
         amounts=[("taxable Canadian property taint period in months", 60, 1)],
         def_links=["ITA-108-1-TRUST"]),

    rule("ITA-107-4", "107(4)", "107", "applicationGate", "the Act",
         "Subsection 107(2.1) applies (and s. 107(2) does not apply) to property distributed by a para. 104(4)(a) trust (post-1971 spousal/CLP trust, alter ego trust, or joint spousal/CLP trust) where (a) the recipient beneficiary is not the measuring spouse/CLP, settlor taxpayer, or joint pair, and (b) distribution occurs on or before the earlier of reacquisition immediately after the para. 104(4)(a) death day and the trust's cessation of existence.",
         conditions=[
             "Trust is described in para. 104(4)(a)",
             "Recipient beneficiary is not the measuring spouse/CLP (spousal trust), settlor (alter ego trust), or settlor/spouse/CLP (joint spousal trust)",
             "Distribution occurs on or before the earlier of reacquisition immediately after the para. 104(4)(a) day and cessation of trust existence",
         ],
         overrides=[
             edge("exception", "107(2)",
                  "Subsection (2.1) applies (and subsection (2) does not apply) at any time to property distributed to a beneficiary by a trust described in paragraph 104(4)(a)",
                  "Denies rollover when spousal/alter-ego/joint-spousal trust distributes to a third party before measuring death."),
         ],
         quote="Subsection (2.1) applies (and subsection (2) does not apply) at any time to property distributed to a beneficiary by a trust described in paragraph 104(4)(a) where",
         def_links=["ITA-104-4-A", "ITA-108-1-TRUST"]),

    rule("ITA-107-4.1", "107(4.1)", "107", "applicationGate", "the Act",
         "Subsection 107(2.1) applies (and s. 107(2) does not apply) to a capital-interest distribution of non-excluded property by a personal or prescribed trust where (b) s. 75(2) (ignoring Canadian residence and pre-March 21, 2013 para. 75(3)(c.2)) or s. 94(8.2) (ignoring para. 94(8.1)(a)) applied at a particular time to any property of the trust (or a predecessor trust in a s. 107.4(3) chain) with no intervening FMV disposition, (c) recipient is neither the contributor nor an individual eligible for a s. 73(1) transfer from the contributor, and (d) the contributor is alive/in existence at distribution.",
         conditions=[
             "Distribution of non-excluded property of a personal or prescribed trust in satisfaction of a capital interest",
             "Section 75(2) or s. 94(8.2) attribution rule applied to trust property (or s. 107.4(3) predecessor property) without subsequent FMV disposition",
             "Recipient beneficiary is neither the contributor (other than a predecessor trust) nor an individual in respect of whom s. 73(1) would be applicable on the transfer of capital property from the contributor",
             "Contributor is in existence at the time of distribution",
         ],
         overrides=[
             edge("exception", "107(2)",
                  "Subsection (2.1) applies (and subsection (2) does not apply) in respect of a distribution of any property of a particular personal trust or prescribed trust",
                  "Anti-avoidance s. 75(2) reversionary-trust rollover bar."),
         ],
         quote="Subsection (2.1) applies (and subsection (2) does not apply) in respect of a distribution of any property of a particular personal trust or prescribed trust (other than an excluded property of the particular trust)",
         def_links=["ITA-108-1-EXCL", "ITA-108-1-CI"]),

    rule("ITA-107-4.2", "107(4.2)", "107", "applicationGate", "the Act",
         "Subsection 107(2.1) applies (and s. 107(2) does not apply) to property distributed after December 20, 2002 by a personal or prescribed trust if (a) before December 21, 2002 there was a s. 107.4(1) qualifying disposition of the property (or predecessor property) by a partnership or corporation to a trust, and (b) the recipient beneficiary is neither that partnership nor that corporation.",
         conditions=[
             "Distribution occurs after December 20, 2002 by a personal trust or prescribed trust",
             "Pre-December 21, 2002 qualifying disposition under s. 107.4(1) by a partnership or corporation",
             "Beneficiary is neither that partnership nor that corporation",
         ],
         overrides=[
             edge("exception", "107(2)",
                  "Subsection (2.1) applies (and subsection (2) does not apply) at any time to property distributed after December 20, 2002",
                  ""),
         ],
         quote="Subsection (2.1) applies (and subsection (2) does not apply) at any time to property distributed after December 20, 2002 to a beneficiary by a personal trust or a trust prescribed for the purpose of subsection (2)",
         def_links=["ITA-107.4-QD-1"]),

    rule("ITA-107-5", "107(5)", "107", "applicationGate", "the Act",
         "Subsection 107(2.1) applies (and s. 107(2) does not apply) to a distribution of property — other than shares of an NRO investment corporation or property in subparas. 128.1(4)(b)(i) to (iii) (primarily Canadian real property, Canadian business property, and excluded rights) — by a trust to a non-resident taxpayer (including a partnership other than a Canadian partnership) in satisfaction of all or part of a capital interest.",
         conditions=[
             "Recipient is a non-resident taxpayer (including a non-Canadian partnership)",
             "Distribution is in satisfaction of all or part of a capital interest",
             "Carve-out: NRO shares and subparas. 128.1(4)(b)(i)-(iii) property remain eligible for s. 107(2)",
         ],
         overrides=[
             edge("exception", "107(2)",
                  "Subsection (2.1) applies (and subsection (2) does not apply) in respect of a distribution of a property",
                  "Denies s. 107(2) rollover on distributions of non-TCP / non-128.1(4)(b) property to non-residents."),
         ],
         quote="Subsection (2.1) applies (and subsection (2) does not apply) in respect of a distribution of a property (other than a share of the capital stock of a non-resident-owned investment corporation",
         def_links=["ITA-102-1", "ITA-108-1-CI"]),

    rule("ITA-107-5.1", "107(5.1)", "107", "definition", "the Act",
         "Where solely because of s. 107(5) paras. 107(2)(a)-(c) do not apply to a distribution of taxable Canadian property by a trust, for instalment interest provisions (ss. 155, 156, 156.1(1)-(3), 161(2)/(4)/(4.01) and regulations), the trust's Part I tax payable for the year is deemed to be the lesser of (a) its Part I tax payable before specified future tax consequences and (b) what that tax would be if s. 107(5) did not apply to those TCP distributions.",
         conditions=[
             "Paras. 107(2)(a)-(c) do not apply to a distribution of taxable Canadian property solely because of s. 107(5)",
             "Applies for instalment-interest provisions ss. 155, 156, 156.1(1)-(3), 161(2), (4), (4.01)",
         ],
         overrides=[
             edge("deeming", "trust Part I tax payable capped for instalment-interest purposes when s. 107(5) triggers tax on TCP distribution",
                  "the trust’s tax payable under this Part for the year is deemed to be the lesser of",
                  ""),
         ],
         quote="If, solely because of the application of subsection (5), paragraphs (2)(a) to (c) do not apply to a distribution in a taxation year of taxable Canadian property by a trust",
         formula=lesser(var("taxPayableBeforeFutureConsequences"), var("taxPayableWithoutSubsection107_5"))),

    rule("ITA-107-6", "107(6)", "107", "definition", "the Act",
         "Notwithstanding any other provision of the Act, where a vendor (person or partnership) disposes of property at a loss, the loss otherwise determined shall be reduced by the portion reasonably considered to have accrued while (a) the property (or predecessor substituted property) was held by a trust and (b) either (i) the trust was non-resident and the property was not taxable Canadian property of the trust, or (ii) neither the vendor nor any affiliated person (ignoring s. 251.1(3) 'controlled') had a capital interest in the trust. (Encoded as unfloored sub matching the prose 'reduced by'; bounded non-negativity when trust-accrued loss <= vendor loss is proved in PartnershipsTrustsProperties.lean.)",
         conditions=[
             "Vendor would otherwise have a loss on disposition of property",
             "Loss accrued while property or substituted property was held by a trust",
             "Either non-resident trust holding non-TCP, OR neither vendor nor any affiliated person held a capital interest in the trust",
         ],
         overrides=[
             edge("notwithstanding", "any other provision of this Act",
                  "Notwithstanding any other provision of this Act",
                  "Strips imported/non-affiliated trust-accrued losses."),
         ],
         quote="Notwithstanding any other provision of this Act, where a person or partnership (in this subsection referred to as the “vendor”) has disposed of property and would, but for this subsection, have had a loss",
         formula=sub(var("vendorLossOtherwiseDetermined"), var("trustAccruedLossPortion")),
         def_links=["ITA-108-1-CI"]),

    # ------------------------------------------------------------------
    # ss. 107.1, 107.2, 107.3, 107.4: Special trust distributions & qualifying dispositions
    # ------------------------------------------------------------------
    rule("ITA-107.1-DIST", "107.1", "107.1", "definition", "the Act",
         "Where property of an ELHT, employee trust, employee benefit plan trust, or para. (a.1) s. 108(1) employment-benefit trust is distributed to a beneficiary in satisfaction of a trust interest: (a) for ELHT, employee trust, or para. (a.1) trust, trust disposes immediately before at FMV and beneficiary acquires at FMV; (b) for an EBP trust, trust disposes at cost amount and beneficiary acquires at greater of FMV and ACB of the interest; (c) beneficiary disposes of the trust interest at ACB; and (d) depreciable property historical capital cost and deemed prior CCA carry over if trust capital cost > beneficiary deemed cost. (Bilingual note: in subpara. (d)(ii), EN says 'deemed to have been allowed' whereas FR says 'réputé avoir été déductible'.)",
         conditions=[
             "Distribution by ELHT, employee trust, EBP trust, or para. (a.1) s. 108(1) trust in satisfaction of all or part of beneficiary's interest",
             "Paragraph (a): FMV/FMV for ELHT, employee trust, or para. (a.1) trust",
             "Paragraph (b): cost amount for EBP trust; greater(FMV, interest ACB) for beneficiary",
             "Paragraph (c): beneficiary disposes of interest at ACB (no capital gain/loss on interest)",
             "Paragraph (d): depreciable property capital cost and deemed prior CCA carryover",
         ],
         overrides=[
             edge("deeming", "ELHT, employee trust or para. (a.1) trust disposes at FMV under 107.1(a)(i)",
                  "the trust shall be deemed to have disposed of the property immediately before that time for proceeds of disposition equal to its fair market value at that time",
                  ""),
             edge("deeming", "beneficiary of ELHT, employee trust or para. (a.1) trust acquires at FMV under 107.1(a)(ii)",
                  "the taxpayer shall be deemed to have acquired the property at a cost equal to its fair market value at that time",
                  ""),
             edge("deeming", "EBP trust disposes at cost amount under 107.1(b)(i)",
                  "the trust shall be deemed to have disposed of the property for proceeds of disposition equal to its cost amount to the trust immediately before that time",
                  ""),
             edge("deeming", "EBP beneficiary acquires property at greater of FMV and interest ACB under 107.1(b)(ii)",
                  "the taxpayer shall be deemed to have acquired the property at a cost equal to the greater of",
                  ""),
             edge("deeming", "beneficiary disposes of trust interest at ACB under 107.1(c)",
                  "the taxpayer shall be deemed to have disposed of the taxpayer’s interest or part thereof, as the case may be, for proceeds of disposition equal to the adjusted cost base",
                  ""),
             edge("deeming", "depreciable property capital cost carryover under 107.1(d)(i)",
                  "the capital cost to the taxpayer of the property shall be deemed to be the amount that was the capital cost of the property to the trust",
                  ""),
             edge("deeming", "excess of trust capital cost over deemed cost deemed prior CCA under 107.1(d)(ii)",
                  "the excess shall be deemed to have been allowed to the taxpayer in respect of the property under regulations made under paragraph 20(1)(a)",
                  ""),
         ],
         quote="If at any time any property of an employee life and health trust, an employee trust, a trust governed by an employee benefit plan or a trust described in paragraph (a.1) of the definition trust in subsection 108(1)",
         formula=greater(var("propertyFmv"), var("beneficiaryInterestAcb")),
         def_links=["ITA-108-1-TRUST", "ITA-108-1-BEN"]),

    rule("ITA-107.2-RCA", "107.2", "107.2", "definition", "the Act",
         "Where property of a trust governed by a retirement compensation arrangement (RCA) is distributed to a beneficiary in satisfaction of a trust interest, for Part I and Part XI.3: (a) trust disposes at FMV; (b) trust deemed to pay a distribution equal to FMV; (c) beneficiary acquires at FMV; (d) beneficiary disposes of trust interest at ACB; and (e) depreciable property historical capital cost and deemed prior CCA carry over if trust capital cost > beneficiary deemed cost.",
         conditions=[
             "Property of a trust governed by a retirement compensation arrangement distributed to a beneficiary in satisfaction of all or part of the beneficiary's interest",
             "Applies for Part I and Part XI.3",
         ],
         overrides=[
             edge("deeming", "RCA trust disposes of distributed property at FMV under 107.2(a)",
                  "the trust shall be deemed to have disposed of the property for proceeds of disposition equal to its fair market value at that time",
                  ""),
             edge("deeming", "RCA trust deemed to pay distribution equal to FMV under 107.2(b)",
                  "the trust shall be deemed to have paid to the taxpayer as a distribution an amount equal to that fair market value",
                  ""),
             edge("deeming", "RCA beneficiary acquires distributed property at FMV under 107.2(c)",
                  "the taxpayer shall be deemed to have acquired the property at a cost equal to that fair market value",
                  ""),
             edge("deeming", "RCA beneficiary disposes of trust interest at ACB under 107.2(d)",
                  "the taxpayer shall be deemed to have disposed of the taxpayer’s interest or part thereof, as the case may be, for proceeds of disposition equal to the adjusted cost base",
                  ""),
             edge("deeming", "RCA depreciable property capital cost carryover under 107.2(e)(i)",
                  "the capital cost to the taxpayer of the property shall be deemed to be the amount that was the capital cost of the property to the trust",
                  ""),
             edge("deeming", "RCA excess of capital cost over deemed cost deemed prior CCA under 107.2(e)(ii)",
                  "the excess shall be deemed to have been allowed to the taxpayer in respect of the property under regulations made under paragraph 20(1)(a)",
                  ""),
         ],
         quote="Where, at any time, any property of a trust governed by a retirement compensation arrangement has been distributed by the trust to a taxpayer who was a beneficiary under the trust"),

    rule("ITA-107.3-QET-1", "107.3(1)", "107.3", "duty", "a beneficiary under a qualifying environmental trust",
         "Where a taxpayer is a beneficiary under a qualifying environmental trust (QET) in a trust year ending in the taxpayer's year, (a) subject to para. (b), the taxpayer's income, non-capital loss and net capital loss are computed as if the taxpayer's reasonable share of the QET's income or loss from each source were the taxpayer's income or loss from that source, and (b) if the taxpayer is non-resident at any time in the year and such income/loss or a para. 12(1)(z.1)/(z.2) amount would not otherwise be included in taxable income or taxable income earned in Canada, notwithstanding any other provision it is attributed to carrying on business in Canada through a fixed place of business in the province where the QET site is located.",
         conditions=[
             "Taxpayer is a beneficiary under a qualifying environmental trust",
             "Paragraph (b): non-resident beneficiary attribution to a fixed place of business in the site's province",
         ],
         overrides=[
             edge("subjectTo", "107.3(1)",
                  "subject to paragraph 107.3(1)(b)",
                  ""),
             edge("deeming", "QET income or loss flows through directly to beneficiary by source",
                  "shall be computed as if the amount of the income or loss of the trust for the trust’s year from any source or from sources in a particular place were the income or loss of the taxpayer",
                  ""),
             edge("notwithstanding", "any other provision of this Act",
                  "notwithstanding any other provision of this Act, the income, the loss or the amount shall be attributed to the carrying on of business in Canada",
                  ""),
         ],
         quote="Where a taxpayer is a beneficiary under a qualifying environmental trust in a taxation year of the trust (in this subsection referred to as the “trust’s year”)"),

    rule("ITA-107.3-QET-2", "107.3(2)", "107.3", "definition", "the Act",
         "Where property of a qualifying environmental trust is transferred to a beneficiary in satisfaction of all or part of the beneficiary's interest, (a) the trust is deemed to dispose of the property at FMV and (b) the beneficiary is deemed to acquire it at FMV.",
         conditions=[
             "Property of a QET transferred to a beneficiary in satisfaction of all or part of the beneficiary's interest",
         ],
         overrides=[
             edge("deeming", "QET property transfer to beneficiary deemed FMV disposition under 107.3(2)(a)",
                  "the trust shall be deemed to have disposed of the property at that time for proceeds of disposition equal to its fair market value at that time",
                  ""),
             edge("deeming", "beneficiary deemed to acquire transferred QET property at FMV under 107.3(2)(b)",
                  "the beneficiary shall be deemed to have acquired the property at that time at a cost equal to its fair market value at that time",
                  ""),
         ],
         quote="Where property of a qualifying environmental trust is transferred at any time to a beneficiary under the trust in satisfaction of all or any part of the beneficiary’s interest"),

    rule("ITA-107.3-QET-3", "107.3(3)", "107.3", "definition", "the Act",
         "If a trust ceases to be a qualifying environmental trust, (a) for ss. 111(5.5) and 149(10), the trust is deemed to cease being exempt from Part I tax at that time, (b) each beneficiary immediately before is deemed to receive an amount equal to the beneficiary's reasonable percentage of the FMV of all trust properties immediately after, and (c) each beneficiary is deemed to acquire immediately after an interest in the trust at a cost equal to the para. (b) amount.",
         conditions=[
             "Trust ceases to be a qualifying environmental trust",
         ],
         overrides=[
             edge("deeming", "QET cessation deemed loss of Part I tax-exempt status under 107.3(3)(a)",
                  "the trust is deemed to cease at that time to be exempt from tax under this Part on its taxable income",
                  ""),
             edge("deeming", "beneficiary deemed to receive proportionate FMV of trust property under 107.3(3)(b)",
                  "each beneficiary under the trust immediately before that time is deemed to receive at that time from the trust an amount equal to the percentage of the fair market value",
                  ""),
             edge("deeming", "beneficiary deemed to acquire new trust interest at para. (b) cost under 107.3(3)(c)",
                  "each beneficiary under the trust is deemed to acquire immediately after that time an interest in the trust at a cost equal to the amount deemed by paragraph (b)",
                  ""),
         ],
         quote="If at any time a trust ceases to be a qualifying environmental trust"),

    rule("ITA-107.3-QET-4", "107.3(4)", "107.3", "applicationGate", "the Act",
         "Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust.",
         conditions=[
             "Taxation year during which the trust is a qualifying environmental trust",
         ],
         overrides=[
             edge("exception", "104(13)",
                  "Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust.",
                  "Also disapplies ss. 105, 106, and 107 for QET years."),
             edge("exception", "105(1)",
                  "Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust.",
                  ""),
             edge("exception", "106(1)",
                  "Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust.",
                  ""),
             edge("exception", "107(2)",
                  "Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust.",
                  ""),
         ],
         quote="Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust."),

    rule("ITA-107.4-QD-1", "107.4(1)", "107.4", "definition", "the Act",
         "In s. 107.4, a 'qualifying disposition' of property means a transfer of property to a trust (before Dec 21, 2002 by any person/partnership; after Dec 20, 2002 by an individual) where: (a) no change in beneficial ownership; (b) proceeds would not otherwise be determined under any provision (ignoring ss. 107.4, 69 and 73); (c) transferee trust is resident in Canada; (e) unless contributor is a trust, no other person/partnership has any absolute or contingent beneficiary right (per s. 104(1.1)) immediately after (except co-owners); (f) contributor is not a non-para.-(a)-(e.1)-trust individual if transferee is a para. (a)-(e.1) trust; (g) not part of prohibited post-Dec 17, 1999 / June 5, 2000 acquisition/disposition/funding series; (h) no post-Dec 17, 1999 consideration other than a beneficiary interest or assumed debt secured by the property; (i) s. 73(1) does not and would not apply (ignoring elections and s. 73(1.02)); and (j) listed special trusts (AAT, CCT, ELHT, employee trust, s. 143(1), segregated fund, 149(1)(o.4), EFA, EPSP, RDSP, RESP, SUBP, TFSA) must transfer to the same type of trust.",
         conditions=[
             "Transfer before Dec 21, 2002 by a person/partnership, or after Dec 20, 2002 by an individual",
             "All conditions in paragraphs (a)-(c) and (e)-(j) must be satisfied (para. (d) repealed)",
         ],
         quote="In this section, a qualifying disposition of a property means a disposition of the property before December 21, 2002 by a person or partnership, and a disposition of property after December 20, 2002 by an individual",
         def_links=["ITA-104-1.1", "ITA-108-1-TRUST", "ITA-108-1-CI", "ITA-108-1-II"]),

    rule("ITA-107.4-QD-2", "107.4(2)", "107.4", "definition", "the Act",
         "For para. 107.4(1)(a) (no change in beneficial ownership): (a) except where para. (b) applies, a transferor trust transferring properties within <= 1 day to one or more other trusts for no consideration is deemed not to change beneficial ownership if each beneficiary's beneficial ownership value in each property (or group of identical properties) at the start of the period equals its total value across transferor and transferee trusts at the end of the period; and (b) a transfer between trusts governed by an FHSA, RRSP or RRIF with the same annuitant or holder is deemed not to change beneficial ownership.",
         conditions=[
             "Paragraph (a): transfer period <= 1 day, no consideration, identical beneficiary value per property/identical-property group (subject to s. 107.4(2.1) fractional-share rule)",
             "Paragraph (b): FHSA, RRSP or RRIF trust-to-trust transfer with the same annuitant or holder",
         ],
         overrides=[
             edge("deeming", "same-value trust split deemed no change in beneficial ownership under 107.4(2)(a)",
                  "there is deemed to be no resulting change in the beneficial ownership of those properties if",
                  ""),
             edge("deeming", "same-annuitant FHSA/RRSP/RRIF transfer deemed no change in beneficial ownership under 107.4(2)(b)",
                  "the transfer is deemed not to result in a change in the beneficial ownership of the property if",
                  ""),
         ],
         quote="For the purpose of paragraph (1)(a), (a) except where paragraph (b) applies, where a trust (in this paragraph and subsection (2.1) referred to as the “transferor trust”), in a period that does not exceed one day",
         amounts=[("maximum transfer period in days (<= 1)", 1, 1)],
         def_links=["ITA-107.4-QD-1"]),

    rule("ITA-107.4-QD-2.1", "107.4(2.1)", "107.4", "permission", "a transferee trust in a para. 107.4(2)(a) trust transfer",
         "For applying para. 107.4(2)(a) to a transfer of property including a share and money, the transferee trust(s) may receive, in lieu of a fractional interest in a share, a disproportionate amount of money or share interest whose value does not exceed the lesser of $200 and the FMV of the fractional interest.",
         conditions=[
             "Transfer under para. 107.4(2)(a) includes a share and money",
             "Disproportionate money or share interest substitutes for a fractional interest in a share",
             "Value does not exceed lesser($200, FMV of fractional interest)",
         ],
         quote="For the purpose of applying paragraph (2)(a) in respect of a transfer by a transferor trust of property that includes a share and money, the other trust or trusts referred to in that paragraph may receive, in lieu of a transfer of a fractional interest in a share",
         formula=lesser(lit(200), var("fractionalShareFmv")),
         amounts=[("maximum fractional-share cash-in-lieu tolerance", 200, 1)],
         def_links=["ITA-107.4-QD-2"]),

    rule("ITA-107.4-QD-3-A", "107.4(3)(a)", "107.4", "definition", "the Act",
         "On a qualifying disposition to a transferee trust, the transferor's proceeds of disposition of the property are deemed to be (i) where the transferor elects in writing (filed on or before filing-due date or any later time acceptable to the Minister), the specified amount between cost amount immediately before transfer and FMV at transfer, and (ii) in any other case, cost amount to the transferor immediately before transfer.",
         conditions=[
             "Qualifying disposition under s. 107.4(1)",
             "Optional written election specifies proceeds >= cost amount and <= FMV; default is cost amount",
         ],
         overrides=[
             edge("deeming", "qualifying disposition transferor proceeds of disposition under 107.4(3)(a)",
                  "the transferor’s proceeds of disposition of the property are deemed to be",
                  ""),
         ],
         quote="Where at a particular time there is a qualifying disposition of a property by a person or partnership (in this subsection referred to as the “transferor”) to a trust (in this subsection referred to as the “transferee trust”)",
         def_links=["ITA-107.4-QD-1"]),

    rule("ITA-107.4-QD-3-B", "107.4(3)(b)", "107.4", "definition", "the Act",
         "On a qualifying disposition to a transferee trust, the transferee trust's cost of the property is deemed to be the amount, if any, by which (i) the transferor's proceeds under para. 107.4(3)(a) exceed (ii) the hypothetical stop-loss reduction under s. 100(4), para. 107(1)(c) or (d), or ss. 112(3) to (4.2) had proceeds under para. (a) been equal to FMV at transfer.",
         conditions=[
             "Qualifying disposition under s. 107.4(1)",
             "Hypothetical stop-loss reduction evaluated at FMV proceeds under s. 100(4), para. 107(1)(c)/(d), or ss. 112(3)-(4.2)",
         ],
         overrides=[
             edge("deeming", "stop-loss-adjusted transferee trust cost on qualifying disposition under 107.4(3)(b)",
                  "the transferee trust’s cost of the property is deemed to be the amount, if any, by which",
                  ""),
         ],
         quote="the transferee trust’s cost of the property is deemed to be the amount, if any, by which",
         formula=excess(var("qualifyingDispositionProceeds"), var("hypotheticalStopLossReduction")),
         def_links=["ITA-107.4-QD-1", "ITA-107.4-QD-3-A", "ITA-100-4", "ITA-107-1-C", "ITA-107-1-D"]),

    rule("ITA-107.4-QD-3-ATTR", "107.4(3)(d)", "107.4", "definition", "the Act",
         "Attribute carryovers on a s. 107.4(3) qualifying disposition: (d) depreciable property historical capital cost and deemed prior CCA carry over when transferor capital cost > transferee deemed cost; (f) 60-month taxable Canadian property taint carries over if transferor held deemed TCP under enumerated rollover rules (note: FR cites alinéa 51(1)d), which is substantively identical to EN para. 51(1)(f) because French folds EN (a)-(b) into the s. 51(1) chapeau); (g) segregated fund trust continuity (disapplying para. 138.1(1)(i) and carrying over s. 138.1(6) acquisition fees); (h) pre-emigration s. 73(1) transfer taint (for para. 104(4)(a.3)) and s. 128.1(10) excluded-right status carry over to transferee trust; and (i) if transferor trust was neither a personal trust nor a s. 107(2) prescribed trust, transferee trust is deemed neither.",
         conditions=[
             "Qualifying disposition under s. 107.4(1)",
             "Paragraph (d): depreciable property of a prescribed class whose capital cost to transferor exceeds transferee's deemed cost",
             "Paragraph (f): property deemed TCP of transferor under para. 107.4(3)(f) or paras. 44.1(2)(c), 51(1)(f), 85(1)(i), 85.1(1)(a)/(5)/(8)(b), 87(4)/(5), 97(2)(c), or 107(3.1)(d)",
             "Paragraph (g): transferor is a related segregated fund trust (s. 138.1)",
             "Paragraph (h): transferor is a trust to which an individual (other than a trust) transferred property; (h)(i) s. 73(1) applied and reasonable to consider transferred in anticipation of ceasing Canadian residence; (h)(ii) transferred in circumstances where s. 107.4(3) would apply reading s. 107.4(1) without paras. (1)(h) and (i)",
             "Paragraph (i): transferor is a trust other than a personal trust or s. 107(2) prescribed trust",
         ],
         overrides=[
             edge("deeming", "depreciable property capital cost carryover under 107.4(3)(d)(i)",
                  "the capital cost of the property to the transferee trust is deemed to be the amount that was the capital cost of the property to the transferor",
                  ""),
             edge("deeming", "excess of capital cost over deemed cost deemed prior CCA under 107.4(3)(d)(ii)",
                  "the excess is deemed to have been allowed to the transferee trust in respect of the property under regulations made for the purpose of paragraph 20(1)(a)",
                  ""),
             edge("deeming", "60-month taxable Canadian property taint carryover under 107.4(3)(f)",
                  "the property is also deemed to be, at any time that is within 60 months after the transaction or event, taxable Canadian property of the transferee trust",
                  ""),
             edge("exception", "138.1(1)(i)",
                  "paragraph 138.1(1)(i) does not apply in respect of a disposition of an interest in the transferor that occurs in connection with the qualifying disposition",
                  ""),
             edge("deeming", "pre-emigration s. 73(1) transfer taint carried over to transferee trust under 107.4(3)(h)(i)",
                  "the transferee trust is deemed after the particular time to be a trust to which the individual had transferred property in anticipation of the individual ceasing to reside in Canada",
                  ""),
             edge("deeming", "s. 128.1(10) excluded-right status carried over to transferee trust under 107.4(3)(h)(ii)",
                  "the transferee trust is deemed after the particular time to be a trust an interest in which was acquired by the individual as a consequence of a qualifying disposition",
                  ""),
             edge("deeming", "non-personal / non-prescribed trust status carried over under 107.4(3)(i)",
                  "the transferee trust is deemed to be neither a personal trust nor a trust prescribed for the purposes of subsection 107(2)",
                  ""),
         ],
         quote="if the property was depreciable property of a prescribed class of the transferor and its capital cost to the transferor exceeds the cost at which the transferee trust is deemed by this subsection to have acquired the property",
         amounts=[("taxable Canadian property carryover window in months", 60, 1)],
         def_links=["ITA-107.4-QD-1", "ITA-107.4-QD-3-B", "ITA-107-3.1", "ITA-107-2"]),

    rule("ITA-107.4-QD-3-INT", "107.4(3)(j)", "107.4", "definition", "the Act",
         "Beneficiary and transferor interest rules on a s. 107.4(3) qualifying disposition: (j) if a beneficiary disposes of a capital interest in a transferor trust and acquires one in the transferee trust, proceeds equal cost amount and new cost equals the amount, if any, by which cost amount exceeds hypothetical para. 107(1)(c)/(d) stop-loss; (k)-(l) if beneficial ownership shifts without disposing of the transferor capital interest, A × [(B - C)/B] - D (floored at zero by ITA s. 257) is added to transferee interest cost and A × [(B - C)/B] is deducted from transferor interest cost — where A is the cost amount of the taxpayer's capital interest in the transferor immediately before transfer, B is its FMV immediately before transfer, C is its FMV at transfer determined as if the only property disposed of were the particular property, and D is lesser(excess(cost amount, FMV), max para. 107(1)(c)/(d) stop-loss) (stays in prose because Expr lacks variable-denominator division /B); (m) if neither (j) nor (k) applies, transferor acquires transferee capital interest at nil (personal trust) or para. (b) cost (other trust); and (n) rollover of an income interest between trusts is deemed not a disposition for s. 106(2).",
         conditions=[
             "Qualifying disposition under s. 107.4(1)",
             "Paragraph (j): capital interest exchange -> cost-amount proceeds and stop-loss-adjusted cost",
             "Paragraphs (k)-(l): non-disposition beneficial shift -> A × [(B - C)/B] - D added to transferee cost (A = transferor interest cost amount, B = pre-transfer FMV, C = FMV assuming only particular property disposed of, D = lesser(excess(costAmount, FMV), max 107(1)(c)/(d) stop-loss)), A × [(B - C)/B] deducted from transferor cost",
             "Paragraph (m): residual rule -> nil cost if personal trust, else para. (b) cost",
             "Paragraph (n): income interest exchange deemed no disposition for s. 106(2)",
         ],
         overrides=[
             edge("deeming", "beneficiary deemed to dispose of transferor capital interest at cost amount under 107.4(3)(j)(i)",
                  "the taxpayer is deemed to dispose of the capital interest or part of it in the transferor for proceeds equal to the cost amount to the taxpayer of that interest or part of it immediately before the particular time",
                  ""),
             edge("deeming", "beneficiary deemed to acquire transferee capital interest at stop-loss-adjusted cost under 107.4(3)(j)(ii)",
                  "the taxpayer is deemed to acquire the capital interest or part of it in the transferee trust at a cost equal to the amount, if any, by which",
                  ""),
             edge("deeming", "transferor deemed to acquire transferee capital interest at nil or para. (b) cost under 107.4(3)(m)",
                  "the transferor is deemed to acquire the capital interest or part of it in the transferee trust that is acquired as a consequence of the qualifying disposition",
                  ""),
             edge("deeming", "income interest exchange deemed no disposition for s. 106(2) under 107.4(3)(n)",
                  "for the purpose of subsection 106(2), the taxpayer is deemed not to dispose of any part of the income interest in the transferor at the particular time",
                  ""),
         ],
         quote="if the transferor is a trust and a taxpayer disposes of all or part of a capital interest in the transferor because of the qualifying disposition",
         def_links=["ITA-107.4-QD-1", "ITA-107.4-QD-3-B", "ITA-107-1-C", "ITA-107-1-D", "ITA-108-1-CI", "ITA-108-1-II"]),

    rule("ITA-107.4-QD-4", "107.4(4)", "107.4", "definition", "the Act",
         "Where (a) a beneficiary holds a capital interest in a trust, (b) it is vested indefeasibly, (c) the trust is not described in paras. (a)-(e.1) of s. 108(1) 'trust', and (d) interests under the trust are not ordinarily disposed of for consideration reflecting net asset FMV, the FMV of the capital interest is deemed not less than (A - B) × (C/D) (floored at zero by ITA s. 257), where A is total FMV of trust properties, B is total trust debts/obligations, C is unadjusted FMV of the interest, and D is total unadjusted FMV of all beneficiary interests. (Formula stays in prose because Expr lacks variable-denominator division C/D.)",
         conditions=[
             "Capital interest held by a beneficiary and vested indefeasibly",
             "Trust not described in paras. (a)-(e.1) of s. 108(1) 'trust'",
             "Interests not ordinarily disposed of for consideration reflecting net asset FMV",
         ],
         overrides=[
             edge("deeming", "minimum net-asset-value FMV floor (A - B) × (C/D) for indefeasibly vested capital interest",
                  "the fair market value of the particular interest at that time is deemed to be not less than the amount determined by the formula",
                  ""),
         ],
         quote="Where (a) a particular capital interest in a trust is held by a beneficiary at any time, (b) the particular interest is vested indefeasibly at that time",
         def_links=["ITA-108-1-CI", "ITA-108-1-TRUST", "ITA-108-1-BEN"]),
]

    # ------------------------------------------------------------------
    # s. 108: Definitions & trust rules
    # ------------------------------------------------------------------
DATA += [
    rule("ITA-108-1-ACCINC", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'accumulating income' of a trust for a taxation year means the amount that would be the trust's income for the year if computed (a) without reference to paras. 104(4)(a) and (a.1) and ss. 104(5.1), (5.2), (12) and 107(4), (b) as if the greatest amount the trust was entitled to claim under s. 104(6) were so claimed, and (c) without reference to s. 12(10.2) except for amounts paid to a para. 70(6.1)(b) trust before the spouse or common-law partner's death.",
         conditions=[
             "Computed without reference to paras. 104(4)(a), (a.1) and ss. 104(5.1), (5.2), (12), 107(4)",
             "Computed as if the maximum allowable s. 104(6) deduction were claimed",
             "Computed without reference to s. 12(10.2) except pre-death payments to a para. 70(6.1)(b) trust",
         ],
         overrides=[
             edge("deeming", "accumulating income computed assuming maximum s. 104(6) claim and ignoring specified deemed dispositions",
                  "as if the greatest amount that the trust was entitled to claim under subsection 104(6) in computing its income for the year were so claimed",
                  ""),
         ],
         quote="accumulating income of a trust for a taxation year means the amount that would be the income of the trust for the year if that amount were computed"),

    rule("ITA-108-1-BEN", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'beneficiary' under a trust includes a person beneficially interested therein.",
         quote="beneficiary under a trust includes a person beneficially interested therein;"),

    rule("ITA-108-1-CI", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'capital interest' of a taxpayer in a trust means all rights of the taxpayer as a beneficiary under the trust, and after 1999 includes a right (other than a right acquired before 2000 and disposed of before March 2000) to enforce payment of an amount by the trust arising as a consequence of any such right, but does not include an income interest in the trust.",
         conditions=[
             "Post-1999: includes right to enforce payment arising from beneficiary rights (excluding rights acquired before 2000 and disposed of before March 2000)",
             "Excludes an income interest in the trust",
         ],
         quote="capital interest of a taxpayer in a trust means all rights of the taxpayer as a beneficiary under the trust, and after 1999 includes a right",
         def_links=["ITA-108-1-BEN", "ITA-108-1-II"]),

    rule("ITA-108-1-CA", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'cost amount' to a taxpayer at any time of a capital interest (or part of it) in a trust means — notwithstanding s. 248(1) and except for s. 107(3.1), s. 107.4, and a foreign-affiliate trust capital interest — (a) on a distribution of money or property in satisfaction of all or part of the interest, money distributed plus trust cost amounts of distributed properties immediately before distribution; (a.1) immediately before death where s. 104(4) or (5) deems a trust disposition at day-end, the para. (b) amount computed as if death ended the preceding day; and (b) in any other case, (A - B) × C/D (floored at zero by ITA s. 257) where A is trust money plus cost amounts of trust properties, B is trust debts/obligations, C is FMV of the capital interest, and D is FMV of all capital interests. (The para. (b) ratio stays in prose because Expr lacks variable-denominator division C/D.)",
         conditions=[
             "Applies notwithstanding s. 248(1)",
             "Carve-outs: does not apply for s. 107(3.1), s. 107.4, or a capital interest in a foreign-affiliate trust",
             "Paragraph (a): distribution case = money distributed + cost amounts of other distributed properties",
             "Paragraph (a.1): death coinciding with s. 104(4)/(5) day",
             "Paragraph (b): general case = (A - B) × C/D",
         ],
         overrides=[
             edge("notwithstanding", "248(1)",
                  "notwithstanding subsection 248(1) and except for the purposes of subsection 107(3.1) and section 107.4",
                  "Replaces general s. 248(1) 'cost amount' for capital interests in trusts."),
             edge("exception", "107(3.1)",
                  "except for the purposes of subsection 107(3.1) and section 107.4 and except in respect of a capital interest in a trust that is at that time a foreign affiliate of the taxpayer",
                  "Carve-out for s. 107(3.1), s. 107.4, and foreign-affiliate trusts (one edge per target)."),
             edge("exception", "107.4(1)",
                  "except for the purposes of subsection 107(3.1) and section 107.4 and except in respect of a capital interest in a trust that is at that time a foreign affiliate of the taxpayer",
                  ""),
             edge("exception", "107.4(3)(j)",
                  "except for the purposes of subsection 107(3.1) and section 107.4 and except in respect of a capital interest in a trust that is at that time a foreign affiliate of the taxpayer",
                  ""),
             edge("exception", "capital interest in a trust that is a foreign affiliate of the taxpayer",
                  "except for the purposes of subsection 107(3.1) and section 107.4 and except in respect of a capital interest in a trust that is at that time a foreign affiliate of the taxpayer",
                  ""),
         ],
         quote="cost amount to a taxpayer at any time of a capital interest or part of it, as the case may be, in a trust, means (notwithstanding subsection 248(1)",
         def_links=["ITA-108-1-CI"]),

    rule("ITA-108-1-EO", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'eligible offset' at any time of a taxpayer in respect of all or part of a capital interest in a trust is the portion of any debt or obligation assumed by the taxpayer that can reasonably be considered applicable to property distributed at that time in satisfaction of the interest (or part), if the distribution is conditional upon the assumption by the taxpayer of that portion of the debt or obligation.",
         conditions=[
             "Portion of debt or obligation assumed by the taxpayer",
             "Reasonably considered applicable to property distributed in satisfaction of the capital interest or part",
             "Distribution is conditional upon the taxpayer's assumption of that portion of the debt or obligation",
         ],
         quote="eligible offset at any time of a taxpayer in respect of all or part of the taxpayer’s capital interest in a trust is the portion of any debt or obligation that is assumed by the taxpayer",
         def_links=["ITA-108-1-CI"]),

    rule("ITA-108-1-ETCG", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'eligible taxable capital gains' of a trust for a taxation year means the lesser of (a) its annual gains limit (s. 110.6(1)) for the year and (b) the amount determined by the formula A - B, where A is its cumulative gains limit (s. 110.6(1)) at year-end and B is the total of all amounts designated under s. 104(21.2) by the trust for preceding taxation years. (By ITA s. 257, A - B is floored at zero when negative.)",
         conditions=[
             "Paragraph (a): annual gains limit under s. 110.6(1) for the year",
             "Paragraph (b): A - B where A is cumulative gains limit (s. 110.6(1)) at year-end and B is prior-year s. 104(21.2) designations (floored at zero by ITA s. 257)",
         ],
         quote="eligible taxable capital gains, of a trust for a taxation year, means the lesser of (a) its annual gains limit (within the meaning assigned by subsection 110.6(1)) for the year, and (b) the amount determined by the formula",
         formula=lesser(var("trustAnnualGainsLimit"), excess(var("trustCumulativeGainsLimit"), var("prior104_21_2Designations")))),

    rule("ITA-108-1-EXCL", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'excluded property' of a trust means property owned by the trust at, and distributed by the trust after, the end of 2016 if (a) in its first taxation year beginning after 2016 the trust is not a trust described in subpara. (c.1)(iii.1) of s. 54 'principal residence' and (b) the property would be the trust's principal residence for the distribution year if s. 54 were read without subpara. (c.1)(iii.1) and the trust designated it. (Bilingual note: in para. (b), EN tests the year 'in which the distribution occurs' using hypothetical 'would be / designated', whereas FR says 'au cours de laquelle la disposition est effectuée' using indicative 'était / a désigné'.)",
         conditions=[
             "Owned by the trust at the end of 2016 and distributed after the end of 2016",
             "Trust is not an eligible principal-residence trust under subpara. (c.1)(iii.1) of s. 54 in its first post-2016 year",
             "Property would qualify as principal residence ignoring subpara. (c.1)(iii.1) if designated",
         ],
         quote="excluded property , of a trust, means property owned by the trust at, and distributed by the trust after, the end of 2016"),

    rule("ITA-108-1-EXEMPT", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'exempt property' of a taxpayer at any time means property any income or gain from the disposition of which by the taxpayer at that time would, because the taxpayer is non-resident or because of a provision contained in a tax treaty, not cause an increase in the taxpayer's tax payable under Part I.",
         quote="exempt property of a taxpayer at any time means property any income or gain from the disposition of which by the taxpayer at that time would, because the taxpayer is non-resident or because of a provision contained in a tax treaty, not cause an increase in the taxpayer’s tax payable under this Part;"),

    rule("ITA-108-1-II", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'income interest' of a taxpayer in a trust means a right (whether immediate or future and whether absolute or contingent) of the taxpayer as a beneficiary under a personal trust to, or to receive, all or any part of the income of the trust and, after 1999, includes a right (other than one acquired before 2000 and disposed of before March 2000) to enforce payment of an amount by the trust arising as a consequence of any such right.",
         conditions=[
             "Must be a right as a beneficiary under a personal trust",
             "Includes immediate or future, absolute or contingent rights",
             "Post-1999: includes right to enforce payment arising from such right (excluding pre-2000 acquired / pre-March 2000 disposed)",
         ],
         quote="income interest of a taxpayer in a trust means a right (whether immediate or future and whether absolute or contingent) of the taxpayer as a beneficiary under a personal trust to, or to receive, all or any part of the income of the trust",
         def_links=["ITA-108-1-BEN", "ITA-108-3"]),

    rule("ITA-108-1-IVT", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'inter vivos trust' means a trust other than a testamentary trust.",
         quote="inter vivos trust means a trust other than a testamentary trust;",
         def_links=["ITA-108-1-TT"]),

    rule("ITA-108-1-PRE72", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'pre-1972 spousal trust' at a particular time means a trust (a) created by the will of a taxpayer who died before 1972 or (b) created before June 18, 1971 during the taxpayer's lifetime, under which throughout the period from creation to the earliest of January 1, 1993, the spouse or common-law partner's death, and the particular time, the spouse/CLP was entitled to receive all trust income arising before death and no other person received or obtained the use of any income or capital before the end of that period.",
         conditions=[
             "Created by will of a taxpayer who died before 1972, OR created before June 18, 1971 inter vivos",
             "Throughout the testing period (creation to earliest of Jan 1, 1993, spouse/CLP death, and particular time), spouse/CLP entitled to all trust income and no other person received or obtained use of income or capital",
         ],
         quote="pre-1972 spousal trust at a particular time means a trust that was (a) created by the will of a taxpayer who died before 1972, or (b) created before June 18, 1971 by a taxpayer during the taxpayer’s lifetime",
         def_links=["ITA-108-3", "ITA-108-4"]),

    rule("ITA-108-1-PBEN", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'preferred beneficiary' under a trust for a taxation year means a beneficiary under the trust at year-end who is resident in Canada at that time if (a) the beneficiary is (i) an individual eligible for the disability tax credit under paras. 118.3(1)(a)-(b) for the beneficiary's year, or (ii) an individual aged >= 18 before end of the beneficiary's year, a s. 118(6) dependant dependent due to mental or physical infirmity, with income (ignoring s. 104(14)) <= F in s. 118(1.1); and (b) the beneficiary is the settlor, the settlor's spouse/CLP or former spouse/CLP, or a child, grandchild or great grandchild of the settlor (or spouse/CLP of any such person).",
         conditions=[
             "Beneficiary under the trust at trust year-end and resident in Canada at that time",
             "Paragraph (a)(i): DTC-eligible under paras. 118.3(1)(a)-(b), OR (a)(ii): attained age 18 before end of beneficiary's year, s. 118(6) dependant due to mental/physical infirmity, with pre-104(14) income <= s. 118(1.1) F",
             "Paragraph (b): settlor, spouse/CLP or former spouse/CLP of settlor, or child/grandchild/great-grandchild of settlor (or spouse/CLP thereof)",
         ],
         quote="preferred beneficiary under a trust for a particular taxation year of the trust means a beneficiary under the trust at the end of the particular year who is resident in Canada at that time if",
         amounts=[("minimum age for infirm dependant limb (a)(ii)", 18, 1)],
         def_links=["ITA-108-1-BEN", "ITA-108-1-SET"]),

    rule("ITA-108-1-SET", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'settlor' means: (a) for a testamentary trust, the deceased individual referred to in the definition 'testamentary trust'; and (b) for an inter vivos trust, (i) if created by the contribution of property by not more than one individual (and FMV of property contributed by that individual at creation or subsequently exceeds FMV contributed by all other persons subsequently, valued at contribution), that individual, or (ii) if created by the joint contribution of property by an individual and spouse/CLP and no other person (and FMV contributed by them exceeds FMV contributed by all other persons subsequently, valued at contribution), that individual and spouse/CLP.",
         conditions=[
             "Paragraph (a): deceased individual for a testamentary trust",
             "Paragraph (b)(i): sole creator whose total contributed FMV > all other contributors' FMV",
             "Paragraph (b)(ii): joint spouse/CLP creators whose combined contributed FMV > all other contributors' FMV",
         ],
         quote="settlor , (a) in relation to a testamentary trust, means the individual referred to in the definition testamentary trust in this subsection, and (b) in relation to an inter vivos trust",
         def_links=["ITA-108-1-TT", "ITA-108-1-IVT"]),

    rule("ITA-108-1-TT", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'testamentary trust' in a taxation year means a trust arising on and as a consequence of an individual's death (including a s. 248(9.1) trust), excluding: (a) a trust created by a person other than the individual; (b) a post-Nov 12, 1981 trust receiving any non-death contribution before year-end; (c) a pre-Nov 13, 1981 trust receiving a post-June 28, 1982 non-death contribution or whose non-death contributed/substituted property FMV exceeds death-contributed/substituted property FMV; and (d) a trust incurring after Dec 20, 2002 a debt/obligation owed to or guaranteed by a beneficiary or non-arm's-length specified party (subject to exceptions (i)-(iv) for beneficiary distribution rights, rendered services, arm's-length/first-12-month estate payments settled with >= principal FMV property within 12 months or Minister-extended period, and pre-Oct 24, 2012 debts settled within 12 months of TTA 2012 royal assent).",
         conditions=[
             "Arose on and as a consequence of an individual's death (including s. 248(9.1))",
             "Subject to disqualification exclusions (a)-(d) and s. 108(1.1) contribution carve-outs",
         ],
         quote="testamentary trust , in a taxation year, means a trust that arose on and as a consequence of the death of an individual (including a trust referred to in subsection 248(9.1)), other than",
         amounts=[("settlement / estate-payment window in months (para. (d)(iii)-(iv))", 12, 1)],
         def_links=["ITA-108-1.1"]),

    rule("ITA-108-1-TRUST", "108(1)", "108", "definition", "the Act",
         "In Subdivision K (ss. 104 to 108), 'trust' includes an inter vivos trust and a testamentary trust, EXCEPT: (1) in ss. 104(4), (5), (5.2), (12), (13.1), (13.2), (14), (15) and ss. 105 to 107, excludes (a) AAT, ELHT, employee trust, para. 149(1)(o.4) trust, DPSP, EBP, EPSP, FHSA, FRA, PRPP, RDSP, RESP, RPP, RRIF, RRSP, SUBP, and TFSA trusts, (a.1) other employment-benefit trusts (subject to carve-backs), (b) s. 138.1 related segregated fund trusts, (c) s. 143(1) religious congregation trusts, (d) s. 207.5(1) RCA trusts, (e) trusts whose beneficiaries are exclusively para. (a)/(b)/(d) trusts or their beneficiaries, and (e.1) cemetery care and EFA trusts; AND (2) in ss. 104(4), (5), (5.2), (12), (14) and (15), further excludes (f) unit trusts, (g) trusts all interests in which have vested indefeasibly (with 5 carve-backs: spousal/alter-ego/joint-spousal/para. (4)(a.4) trusts, electing trusts, Canadian trusts with >20% non-resident beneficiary FMV, time-limited interests not commensurate with FMV, and post-Dec 17, 1999 liability-financed death-tax-avoidance distributions), and (h) employee ownership trusts.",
         conditions=[
             "Exclusions (a)-(e.1) apply across ss. 104(4), (5), (5.2), (12), (13.1), (13.2), (14), (15) and ss. 105-107",
             "Exclusions (f)-(h) (unit trusts, indefeasibly vested trusts with subpara. (i)/(iii)-(vi) carve-backs, and employee ownership trusts) apply to ss. 104(4), (5), (5.2), (12), (14) and (15)",
         ],
         quote="trust includes an inter vivos trust and a testamentary trust but in subsections 104(4), (5), (5.2), (12), (13.1), (13.2), (14) and (15) and sections 105 to 107 does not include",
         amounts=[("non-resident beneficiary FMV threshold disqualifying indefeasibly vested trust (> 20%)", 20, 100)],
         def_links=["ITA-108-1-IVT", "ITA-108-1-TT", "ITA-108-2"]),

    rule("ITA-108-1.1", "108(1.1)", "108", "definition", "the Act",
         "For the s. 108(1) definition 'testamentary trust', a contribution to a trust does not include (a) a beneficiary's qualifying home-accessibility/multigenerational-renovation expenditure under s. 118.04, 118.041 or 122.92, or (b) a payment made to or on behalf of an individual's graduated rate estate by another trust to which para. 104(13.4)(b) applies by joint election under subpara. 104(13.4)(b.1)(iii), on account of the individual's federal or provincial death-year tax, up to the incremental tax attributable to para. 104(13.4)(b). (Bilingual note: FR subpara. (b)(ii) contains a clerical typo citing 'sous-alinéa 104(134)b.1)(iii)' instead of '104(13.4)b.1)(iii)', cured by context.)",
         conditions=[
             "Paragraph (a): qualifying expenditure under s. 118.04, 118.041 or 122.92 of a beneficiary",
             "Paragraph (b): death-year tax payment by another trust to which para. 104(13.4)(b) applies by joint election under subpara. 104(13.4)(b.1)(iii) to the deceased's GRE, not exceeding the incremental federal/provincial tax caused by para. 104(13.4)(b)",
         ],
         quote="For the purpose of the definition testamentary trust in subsection (1), a contribution to a particular trust does not include",
         def_links=["ITA-108-1-TT"]),

    rule("ITA-108-2", "108(2)", "108", "definition", "the Act",
         "For the purposes of the Act, a trust is a 'unit trust' at any particular time if it is an inter vivos trust whose beneficiaries' interests are described by reference to units AND it meets one of three tests: (a) open-end test — units redeemable on holder demand (or under prescribed redemption conditions) represent >= 95% of total issued unit FMV (ignoring voting rights); (b) closed-end test — resident in Canada throughout the current year, undertaking throughout non-(a) relevant periods limited to passive investing or capital-property real estate/immovables, >= 80% of property in qualifying investments/real property/resource royalties, >= 95% of income (ignoring ss. 39(2), 49(2.1), 104(6)) from such investments (annually or per relevant period), <= 10% of property in any single non-government issuer, and (if relying on Canadian real property) units listed on a Canadian designated stock exchange; or (c) pre-1994 grandfathered real-estate unit trust test.",
         conditions=[
             "Must be an inter vivos trust with beneficiary interests described by reference to units",
             "Paragraph (a): open-end redeemable units >= 95% of issued unit FMV (ignoring voting rights)",
             "Paragraph (b): closed-end Canadian-resident passive/real-estate trust with >= 80% qualifying property, >= 95% qualifying income, <= 10% single-issuer concentration, and Canadian designated stock exchange listing where required",
             "Paragraph (c): pre-1994 grandfathered real-estate unit trust",
         ],
         quote="For the purposes of this Act, a trust is a unit trust at any particular time if, at that time, it was an inter vivos trust the interest of each beneficiary under which was described by reference to units of the trust",
         amounts=[
             ("open-end redeemable unit FMV minimum (>= 95%)", 95, 100),
             ("closed-end qualifying property minimum (>= 80%)", 80, 100),
             ("closed-end qualifying income minimum (>= 95%)", 95, 100),
             ("closed-end single-issuer concentration cap (<= 10%)", 10, 100),
         ],
         def_links=["ITA-108-1-IVT"]),

    rule("ITA-108-2.1", "108(2.1)", "108", "definition", "the Act",
         "For subpara. 108(2)(b)(iv) (95% qualifying income test for a closed-end unit trust), income derived from or from disposing of an interest-rate hedging agreement made to reduce interest-rate risk on debt incurred to acquire or refinance subpara. 108(2)(b)(iii) property is deemed derived from that property.",
         conditions=[
             "Agreement reasonably considered made by the trust to reduce risk from interest rate fluctuations on debt incurred to acquire or refinance subpara. 108(2)(b)(iii) property",
         ],
         overrides=[
             edge("deeming", "interest-rate hedging income deemed derived from hedged unit-trust qualifying property",
                  "the amount is deemed to be derived from that property",
                  ""),
         ],
         quote="For the purposes of subparagraph (2)(b)(iv), if an amount included in computing the income of a trust is derived from, or from the disposition of, an agreement that can reasonably be considered to have been made by the trust to reduce its risk from fluctuations in interest rates",
         def_links=["ITA-108-2"]),

    rule("ITA-108-3", "108(3)", "108", "definition", "the Act",
         "For s. 108(1) 'income interest', subclause (c.1)(iii.1)(D)(II) of s. 54 'principal residence', s. 60.011(1) 'lifetime benefit trust', and s. 94(1) 'exempt foreign trust', the 'income of a trust' is its trust-law income computed without reference to the Act; and for s. 108(1) 'pre-1972 spousal trust' and paras. 70(6)(b), 70(6.1)(b), 73(1.01)(c) and 104(4)(a), the 'income of a trust' is its trust-law income computed without reference to the Act minus any dividends included therein that are (a) excluded by s. 83 (capital dividends), (b) described in s. 131(1) (capital gains dividends of mutual fund corporations), or (c) governed by s. 131(1) via s. 130(2). (The typed formula models the spousal-trust branch; the first branch is simply trustLawIncome with excludedDividends = 0.)",
         conditions=[
             "Branch 1 (income interest, s. 54 principal residence, lifetime benefit trust, exempt foreign trust): trust-law income without reference to the Act",
             "Branch 2 (pre-1972 spousal trust, paras. 70(6)(b), 70(6.1)(b), 73(1.01)(c), 104(4)(a)): trust-law income minus s. 83 / s. 131(1) / s. 130(2) dividends",
         ],
         quote="For the purposes of the definition income interest in subsection (1), subclause (c.1)(iii.1)(D)(II) of the definition principal residence in section 54 and the definitions lifetime benefit trust in subsection 60.011(1) and exempt foreign trust in subsection 94(1), the income of a trust is its income computed without reference to the provisions of this Act",
         formula=sub(var("trustLawIncome"), var("excludedNonTaxableDividends")),
         def_links=["ITA-108-1-II", "ITA-108-1-PRE72"]),

    rule("ITA-108-4", "108(4)", "108", "definition", "the Act",
         "For s. 108(1) 'pre-1972 spousal trust', subparas. 70(6)(b)(ii) and 70(6.1)(b)(ii), and paras. 73(1.01)(c) and 104(4)(a), no person is deemed to have received, obtained, or be entitled to receive/obtain the use of trust income or capital solely because of (a) trust payment/provision for estate, legacy, succession or inheritance duties payable on death of the taxpayer or beneficiary spouse/CLP, or income/profits tax payable by the trust on trust income, or (b) inhabiting of a trust-owned principal residence housing unit by the taxpayer or the taxpayer's spouse/CLP, former spouse/CLP, or child.",
         conditions=[
             "Trust created by a taxpayer by will or otherwise",
             "Safe harbour (a): payment/provision for death duties or trust income/profits taxes",
             "Safe harbour (b): occupation of a s. 54 principal-residence housing unit owned by the trust by the taxpayer, spouse/CLP, former spouse/CLP, or child",
         ],
         overrides=[
             edge("deeming", "death duties, trust taxes, and family housing occupation do not taint a spousal or alter ego trust",
                  "no person is deemed to have received or otherwise obtained or to be entitled to receive or otherwise obtain the use of any income or capital of the trust solely because of",
                  ""),
         ],
         quote="For the purposes of the definition pre-1972 spousal trust in subsection (1), subparagraphs 70(6)(b)(ii) and (6.1)(b)(ii) and paragraphs 73(1.01)(c) and 104(4)(a)",
         def_links=["ITA-108-1-PRE72"]),

    rule("ITA-108-5", "108(5)", "108", "definition", "the Act",
         "Except as otherwise provided in Part I, (a) an amount included in a beneficiary's income under s. 104(13), s. 104(14) or s. 105 is deemed income from a property that is an interest in the trust and not from any other source, and (b) an amount deductible in computing pre-104(6)/(12) trust income shall not be deducted by a beneficiary in computing the beneficiary's income; for greater certainty, nothing in s. 108(5) affects s. 56(4.1), ss. 74.1-75, s. 120.4, s. 160(1.2), or ITA 1952 s. 74.",
         conditions=[
             "Paragraph (a): default property-income conduit characterization (yields to specific conduit rules such as ss. 104(19), (21), (22), (27))",
             "Paragraph (b): losses and deductions of a trust do not flow out to beneficiaries",
         ],
         overrides=[
             edge("subjectTo", "Part I",
                  "Except as otherwise provided in this Part",
                  "Yields to Part I flow-through designations such as ss. 104(19), (21), (22), (27), (28)."),
             edge("deeming", "trust income included under ss. 104(13), 104(14) or 105 deemed income from trust-interest property",
                  "shall be deemed to be income of the beneficiary for the year from a property that is an interest in the trust and not from any other source",
                  ""),
             edge("forGreaterCertainty", "attribution and TOSI rules unaffected by s. 108(5)",
                  "for greater certainty, nothing in this subsection shall affect the application of subsection 56(4.1), sections 74.1 to 75 and 120.4 and subsection 160(1.2)",
                  ""),
         ],
         quote="Except as otherwise provided in this Part, (a) an amount included in computing the income for a taxation year of a beneficiary of a trust under subsection 104(13) or (14) or section 105"),

    rule("ITA-108-6", "108(6)", "108", "definition", "the Act",
         "Where the terms of a trust are varied, (a) for ss. 104(4), (5) and (5.2) and subject to para. (b), the trust is deemed at and after variation to be the same trust and a continuation of the trust immediately before variation (so variation does not reset the 21-year clock), (b) for greater certainty, para. (a) does not affect para. 104(4)(a.1), and (c) for para. 53(2)(h), s. 107(1), para. (j) of s. 128.1(10) 'excluded right or interest', and s. 248(1) 'personal trust', no pre-variation beneficiary interest is considered consideration for the interest in the varied trust.",
         conditions=[
             "Terms of a trust are varied at any time",
         ],
         overrides=[
             edge("subjectTo", "108(6)(b)",
                  "subject to paragraph (b)",
                  "Internal subordination to s. 108(6)(b), which clarifies that para. (a) does not affect para. 104(4)(a.1) pre-1972 spousal trust rules."),
             edge("deeming", "varied trust deemed continuation of prior trust for 21-year deemed disposition rules",
                  "the trust is, at and after that time, deemed to be the same trust as, and a continuation of, the trust immediately before that time",
                  ""),
             edge("forGreaterCertainty", "para. 104(4)(a.1) unaffected by trust variation continuation rule",
                  "for greater certainty, paragraph (a) does not affect the application of paragraph 104(4)(a.1)",
                  ""),
         ],
         quote="Where at any time the terms of a trust are varied"),

    rule("ITA-108-7", "108(7)", "108", "definition", "the Act",
         "For para. 53(2)(h), subpara. (c)(i) of s. 94(1) 'exempt amount', s. 107(1), para. (j) of s. 128.1(10) 'excluded right or interest', and para. (b) of s. 248(1) 'personal trust': (a) a trust interest is deemed not acquired for consideration solely because acquired in satisfaction of a beneficiary right to enforce payment; and (b) if all beneficial interests acquired by transferring property to a trust were acquired by one person, or by two or more persons who would be related to each other (treating trusts as related to beneficiaries/related persons and trusts with related beneficiaries as related), every such beneficial interest acquired by such a transfer is deemed acquired for no consideration (preserving personal-trust status). (Bilingual note: EN para. (b) says 'any beneficial interest ... acquired by such a person' whereas FR says 'tout droit de bénéficiaire ... ainsi acquis' — narrower on its face, limiting the deeming to interests acquired by the transfer; shared meaning is the narrower FR reading.)",
         conditions=[
             "Paragraph (a): acquisition solely in satisfaction of a right to enforce payment",
             "Paragraph (b): all property-transfer beneficial interests acquired by one person or mutually related persons (with expanded trust-relatedness deemings)",
         ],
         overrides=[
             edge("deeming", "enforceable-right satisfaction deemed not acquired for consideration under 108(7)(a)",
                  "an interest in a trust is deemed not to be acquired for consideration solely because it was acquired in satisfaction of any right as a beneficiary under the trust to enforce payment of an amount by the trust",
                  ""),
             edge("deeming", "single-person or related-party contribution interests deemed acquired for no consideration under 108(7)(b)",
                  "any beneficial interest in the particular trust acquired by such a person is deemed to have been acquired for no consideration",
                  ""),
         ],
         quote="For the purposes of paragraph 53(2)(h), subparagraph (c)(i) of the definition exempt amount in subsection 94(1), subsection 107(1)"),
]

VARS = {
    "siftTaxableNonPortfolioEarnings", "siftPartIX1TaxPayable",
    "includedRightAmount", "costOfIncomeShareRight", "prior96_1_3DeductibleAmounts",
    "limitedPartnerLossShare", "atRiskAmount", "partnershipTaxCreditAdditions",
    "farmingLossShare", "resourcePoolExpenseShare",
    "partnerInterestAcb", "fiscalPeriodIncomeShare", "subpara53_1_e_viiiAmount",
    "amountsOwingToPartnershipOrNonArmsLength", "lossReductionBenefitAmount",
    "taxpayerCostOtherwiseDetermined", "transferorAcb",
    "propertyFmvAtDisposition", "agreedElectionAmount", "lateMonths",
    "totalConsiderationReceivedOnCessation", "totalProceedsUnder98_3_a",
    "assessedElectionPenalty", "priorElectionPenaltyPayments",
    "propertyFmv", "costOtherwiseDetermined",
    "electedProceedsOfDisposition", "nonPartnershipConsiderationFmv",
    "subsection53_2Deductions", "interestCostForAcb", "subsection53_1Additions",
    "moneyReceivedOnCessation", "memberShareOfPropertyCostAmounts",
    "memberPercentageFmv", "attributableNonCapitalAppreciation",
    "proprietorTotalInterestAcb", "partnershipPropertyCostAmounts", "otherProceedsOfDisposition",
    "nonDepreciableCapitalPropertyGainPortion", "remainingCapitalGainPortion",
    "interestFmvBeforeDilution", "interestFmvAfterDilution",
    "capitalLossOtherwiseDetermined", "totalSubsection112_3_1LossReductions",
    "totalEligibleRestrictedFarmLosses",
    "claimedTrustDeduction", "payableOrUpkeepTrustIncome", "disallowedTrustDeductionB",
    "baseMax104_6Deduction", "nonResidentDesignatedIncome", "totalPartXIIIAdjustments",
    "partXIIIAmountA",
    "dispositionProceeds", "propertyCostAmount",
    "designatedPreferredBeneficiaryAmounts", "accumulatingIncome",
    "electedPreferredBeneficiaryAmount", "preferredBeneficiaryAllocableAmount",
    "total104_21DesignationsG", "total104_13_2DesignationsH", "trustEligibleTaxableCapitalGains",
    "directTaxableCapitalGains", "designatedTaxableCapitalGains",
    "allowableCapitalLosses", "netCapitalLossDeduction",
    "includedIncomeInterestAmount", "costOfIncomeInterest", "prior106_1DeductibleAmounts",
    "priorIncludedEnforceableRight",
    "capitalInterestAcbOtherwise", "capitalInterestCostAmount", "para53_2_g1Deductions",
    "capitalInterestLossOtherwise", "totalDesignatedTrustDividends", "prior107_1_cLossReductions",
    "partnerShareOfLossOtherwise", "partnerDesignatedTrustDividends", "prior107_1_dLossReductions",
    "nonCapitalInterestCostAmount", "priorSubpara53_2_h_i1Distributions",
    "trustPropertyCostAmount", "beneficiaryCapitalInterestAcb", "beneficiaryCapitalInterestCostAmount",
    "eligibleOffsetsTotal",
    "exemptCapitalGainsBalance", "priorCapitalGainReductions39_1",
    "priorTaxableCapitalGainReductions39_1", "prior107_2_2CostAdditions",
    "trustPropertyAcb", "designatedBumpAmount",
    "taxPayableBeforeFutureConsequences", "taxPayableWithoutSubsection107_5",
    "vendorLossOtherwiseDetermined", "trustAccruedLossPortion",
    "beneficiaryInterestAcb",
    "fractionalShareFmv",
    "qualifyingDispositionProceeds", "hypotheticalStopLossReduction",
    "trustAnnualGainsLimit", "trustCumulativeGainsLimit", "prior104_21_2Designations",
    "trustLawIncome", "excludedNonTaxableDividends",
}

COMBOS = [
    ("ITA-96-2.1", "96(1)", "notwithstanding"),
    ("ITA-97-3", "97(2)", "exception"),
    ("ITA-98-2", "98(3)", "subjectTo"),
    ("ITA-98-2", "98(5)", "subjectTo"),
    ("ITA-98-4", "98(3)", "exception"),
    ("ITA-100-1.2", "100(1)", "exception"),
    ("ITA-100-1.3", "100(1)", "exception"),
    ("ITA-104-6-B", "104(7)", "subjectTo"),
    ("ITA-104-7.1", "104(6)(b)", "exception"),
    ("ITA-104-13.3", "104(13.1)", "exception"),
    ("ITA-104-13.3", "104(13.2)", "exception"),
    ("ITA-104-18", "104(24)", "notwithstanding"),
    ("ITA-107-2", "107(4)", "subjectTo"),
    ("ITA-107-2", "107(5)", "subjectTo"),
    ("ITA-107-4", "107(2)", "exception"),
    ("ITA-107-5", "107(2)", "exception"),
]

EVALUATOR = r"""
/-- Whole dollars as an amount, for golden cases. -/
def d (n : Int) : Amount := Amount.ofInt n

/-- A rule's formula, or zero where the rule does not compute. -/
def ruleFormula (r : Rule) : Expr := r.formula.getD (Expr.lit (d 0))

/-- Limited partner at-risk amount (s. 96(2.2)). -/
def atRiskAmt (acb inc share53 owing benefit : Amount) : Amount :=
  evalExpr [("partnerInterestAcb", acb),
            ("fiscalPeriodIncomeShare", inc),
            ("subpara53_1_e_viiiAmount", share53),
            ("amountsOwingToPartnershipOrNonArmsLength", owing),
            ("lossReductionBenefitAmount", benefit)] (ruleFormula rule_ITA_96_2_2)

/-- Disallowed limited partnership loss (s. 96(2.1)). -/
def limitedPartnershipLoss (lossShare ara credits farmLoss resourceExp : Amount) : Amount :=
  evalExpr [("limitedPartnerLossShare", lossShare),
            ("atRiskAmount", ara),
            ("partnershipTaxCreditAdditions", credits),
            ("farmingLossShare", farmLoss),
            ("resourcePoolExpenseShare", resourceExp)] (ruleFormula rule_ITA_96_2_1)

/-- Late-filed s. 97(2) election penalty (s. 96(6)(a)). -/
def late97_2Penalty (fmv agreed months : Amount) : Amount :=
  evalExpr [("propertyFmvAtDisposition", fmv),
            ("agreedElectionAmount", agreed),
            ("lateMonths", months)] (ruleFormula rule_ITA_96_6_A)

/-- Taxable capital gain on sale of partnership interest to tax-exempt/non-resident (s. 100(1)). -/
def s100TaxableCapitalGain (nonDepCapGain remainingGain : Amount) : Amount :=
  evalExpr [("nonDepreciableCapitalPropertyGainPortion", nonDepCapGain),
            ("remainingCapitalGainPortion", remainingGain)] (ruleFormula rule_ITA_100_1)

/-- General trust income deduction under s. 104(6)(b). -/
def trustDeduction104_6b (claimed payable disallowedB : Amount) : Amount :=
  evalExpr [("claimedTrustDeduction", claimed),
            ("payableOrUpkeepTrustIncome", payable),
            ("disallowedTrustDeductionB", disallowedB)] (ruleFormula rule_ITA_104_6_B)

/-- Trust net taxable capital gains under s. 104(21.3). -/
def trustNetTaxableCapitalGains (directTcg desigTcg acl nclDed : Amount) : Amount :=
  evalExpr [("directTaxableCapitalGains", directTcg),
            ("designatedTaxableCapitalGains", desigTcg),
            ("allowableCapitalLosses", acl),
            ("netCapitalLossDeduction", nclDed)] (ruleFormula rule_ITA_104_21_3)

/-- Beneficiary cost on personal trust rollout of non-depreciable capital property (s. 107(2)(b), 100%). -/
def trustRolloutCostCap (trustCost benAcb benCostAmt : Amount) : Amount :=
  evalExpr [("trustPropertyCostAmount", trustCost),
            ("beneficiaryCapitalInterestAcb", benAcb),
            ("beneficiaryCapitalInterestCostAmount", benCostAmt)] (ruleFormula rule_ITA_107_2_B_CAP)

/-- Beneficiary cost on personal trust rollout of other property (s. 107(2)(b.1), 50%). -/
def trustRolloutCostOther (trustCost benAcb benCostAmt : Amount) : Amount :=
  evalExpr [("trustPropertyCostAmount", trustCost),
            ("beneficiaryCapitalInterestAcb", benAcb),
            ("beneficiaryCapitalInterestCostAmount", benCostAmt)] (ruleFormula rule_ITA_107_2_B_OTH)

/-- Beneficiary proceeds of disposition of capital interest on s. 107(2)(c) rollout. -/
def trustRolloutInterestProceeds (trustCost benAcb benCostAmt offsets : Amount) : Amount :=
  evalExpr [("trustPropertyCostAmount", trustCost),
            ("beneficiaryCapitalInterestAcb", benAcb),
            ("beneficiaryCapitalInterestCostAmount", benCostAmt),
            ("eligibleOffsetsTotal", offsets)] (ruleFormula rule_ITA_107_2_C)
"""

GOLDEN = [
    ("golden_fp1_at_risk_amount_30000",
     "amountEq (atRiskAmt (d 40000) (d 5000) (d 0) (d 10000) (d 5000)) (d 30000) = true"),
    ("golden_fp1_limited_partnership_loss_30000",
     "amountEq (limitedPartnershipLoss (d 50000) (atRiskAmt (d 40000) (d 5000) (d 0) (d 10000) (d 5000)) (d 2000) (d 3000) (d 5000)) (d 30000) = true"),
    ("golden_fp1_limited_partnership_loss_nil_within_room",
     "amountEq (limitedPartnershipLoss (d 15000) (d 30000) (d 2000) (d 3000) (d 5000)) (d 0) = true"),
    ("golden_fp2_late_97_2_penalty_100_per_month_wins",
     "amountEq (late97_2Penalty (d 500000) (d 300000) (d 10)) (d 1000) = true"),
    ("golden_fp2_late_97_2_penalty_pct_wins",
     "amountEq (late97_2Penalty (d 110000) (d 100000) (d 10)) (d 250) = true"),
    ("golden_fp2_late_97_2_penalty_8000_cap_binds",
     "amountEq (late97_2Penalty (d 1000000) (d 0) (d 90)) (d 8000) = true"),
    ("golden_fp3_s100_taxable_capital_gain_70000",
     "amountEq (s100TaxableCapitalGain (d 60000) (d 40000)) (d 70000) = true"),
    ("golden_fp4_trust_deduction_claimed_50000",
     "amountEq (trustDeduction104_6b (d 50000) (d 80000) (d 20000)) (d 50000) = true"),
    ("golden_fp4_trust_deduction_capped_60000",
     "amountEq (trustDeduction104_6b (d 70000) (d 80000) (d 20000)) (d 60000) = true"),
    ("golden_fp4_net_taxable_capital_gains_30000",
     "amountEq (trustNetTaxableCapitalGains (d 40000) (d 10000) (d 15000) (d 5000)) (d 30000) = true"),
    ("golden_fp4_net_taxable_capital_gains_floored_zero",
     "amountEq (trustNetTaxableCapitalGains (d 10000) (d 0) (d 25000) (d 5000)) (d 0) = true"),
    ("golden_fp5_deemed_resident_treaty_3500",
     "amountEq (evalExpr [(\"partXIIIAmountA\", d 10000)] (ruleFormula rule_ITA_104_7_01_TREATY)) (d 3500) = true"),
    ("golden_fp5_deemed_resident_other_6000",
     "amountEq (evalExpr [(\"partXIIIAmountA\", d 10000)] (ruleFormula rule_ITA_104_7_01_OTHER)) (d 6000) = true"),
    ("golden_fp6_rollout_cost_cap_70000",
     "amountEq (trustRolloutCostCap (d 50000) (d 80000) (d 60000)) (d 70000) = true"),
    ("golden_fp6_rollout_cost_other_60000",
     "amountEq (trustRolloutCostOther (d 50000) (d 80000) (d 60000)) (d 60000) = true"),
    ("golden_fp6_rollout_interest_proceeds_60000",
     "amountEq (trustRolloutInterestProceeds (d 50000) (d 80000) (d 60000) (d 10000)) (d 60000) = true"),
]

INTERACTIONS = [
    ("combo_at_risk_floored_at_zero_when_debt_exceeds_acb",
     "amountEq (atRiskAmt (d 10000) (d 0) (d 0) (d 25000) (d 0)) (d 0) = true"),
    ("combo_late_97_2_penalty_exact_cap_at_80_months",
     "amountEq (late97_2Penalty (d 500000) (d 0) (d 80)) (d 8000) = true"),
    ("combo_eligible_taxable_capital_gains_floored_by_s257",
     "amountEq (evalExpr [(\"trustAnnualGainsLimit\", d 50000), (\"trustCumulativeGainsLimit\", d 20000), (\"prior104_21_2Designations\", d 30000)] (ruleFormula rule_ITA_108_1_ETCG)) (d 0) = true"),
    ("combo_fractional_share_cap_200",
     "amountEq (evalExpr [(\"fractionalShareFmv\", d 350)] (ruleFormula rule_ITA_107_4_QD_2_1)) (d 200) = true"),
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
    return "rule_" + rid.replace("-", "_").replace(".", "_")


def parse_rate(s):
    a, b = s.split("/")
    if "." in a:
        ip, fp = a.split(".")
        scale = 10 ** len(fp)
        return (int(ip) * scale + int(fp), int(b) * scale)
    return (int(a), int(b))


def parse_lit(s):
    if "/" in s:
        return parse_rate(s)
    return (int(s), 1)


def render_expr(e):
    (k, v), = e.items()
    if k == "lit":
        n, d = parse_lit(v)
        return f"Expr.lit ⟨{n}, {d}⟩"
    if k == "var":
        return f"Expr.var {lean_str(v)}"
    if k == "rate":
        n, d = parse_rate(v[0])
        return f"Expr.rate ⟨{n}, {d}⟩ ({render_expr(v[1])})"
    a, b = v
    return f"Expr.{k} ({render_expr(a)}) ({render_expr(b)})"


def check_expr(e, rid, failures):
    if not isinstance(e, dict) or len(e) != 1:
        failures.append(f"{rid}: malformed formula node {e!r}")
        return
    (k, v), = e.items()
    if k == "lit":
        try:
            parse_lit(v)
        except Exception:
            failures.append(f"{rid}: bad lit {v!r}")
    elif k == "var":
        if v not in VARS:
            failures.append(f"{rid}: undeclared variable {v!r}")
    elif k == "rate":
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed rate {v!r}")
            return
        try:
            parse_rate(v[0])
        except Exception:
            failures.append(f"{rid}: bad rate {v[0]!r}")
        check_expr(v[1], rid, failures)
    elif k in ("add", "sub", "mul", "excess", "lesser", "greater"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed {k} {v!r}")
            return
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")



# =====================================================================
# Track B Lift: typed ItaPtCond predicates for all 181 conditional rules
# =====================================================================

ITA_PT_COND = {'ITA-96-1': ('fact', 'taxpayerIsPartner'), 'ITA-96-1.01': ('fact', 'taxpayerCeasedToBePartnerInFiscalPeriod'), 'ITA-96-1.1': ('and', ('and', ('and', ('fact', 'principalActivityBusinessInCanada'), ('fact', 'membersAgreedToAllocateShare')), ('or', ('fact', 'retiringPartnerOfThisPartnership'), ('fact', 'retiringPartnerOfPredecessorWithAllocationAgreement'))), ('fact', 'recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person')), 'ITA-96-1.11': ('fact', 'isSiftPartnershipLiableUnderPartIX1'), 'ITA-96-1.2': ('and', ('fact', 'hasS96_1_1IncomeShareRight'), ('fact', 'disposesOfRightInTaxationYear')), 'ITA-96-1.3': ('fact', 'amountIncludedUnderS96_1_1OrS96_1_2'), 'ITA-96-1.4': ('fact', 'hasS96_1_1IncomeShareRight'), 'ITA-96-1.5': ('fact', 'hasS96_1_1RightAtDeath'), 'ITA-96-1.6': ('and', ('fact', 'partnershipCarriesOnBusinessInCanada'), ('fact', 'deemedMemberUnderS96_1_1a')), 'ITA-96-1.7': ('and', ('fact', 'taxpayerIsPartner'), ('fact', 'fiscalPeriodEndsInTaxationYear')), 'ITA-96-1.71': ('and', ('and', ('fact', 'fractionCCannotBeDetermined'), ('fact', 'fiscalPeriodEndedBeforeOrIncludes2000TransitionDates')), ('or', ('or', ('and', ('fact', 'periodEndedOrBeganBefore20000228'), ('fact', 'deemedFractionIsThreeFourths')), ('and', ('and', ('not', ('fact', 'periodEndedOrBeganBefore20000228')), ('fact', 'periodBeganIn20000228To20001017')), ('fact', 'deemedFractionIsTwoThirds'))), ('and', ('and', ('not', ('fact', 'periodEndedOrBeganBefore20000228')), ('not', ('fact', 'periodBeganIn20000228To20001017'))), ('fact', 'deemedFractionIsOneHalf')))), 'ITA-96-1.8': ('and', ('and', ('fact', 'individualTransferredOrLentPropertyToPerson'), ('fact', 'propertyOrSubstitutedPropertyIsPartnershipInterest')), ('fact', 'personWasSpecifiedMemberInFiscalPeriod')), 'ITA-96-2.1': ('and', ('and', ('fact', 'isLimitedPartnerInYear'), ('not', ('fact', 'taxpayerIsPartnership'))), ('fact', 'lossFromNonFarmingBusinessOrProperty')), 'ITA-96-2.1-F': ('and', ('and', ('fact', 'isLimitedPartnerInYear'), ('fact', 'taxpayerIsPartnership')), ('fact', 'lossFromNonFarmingBusinessOrProperty')), 'ITA-96-2.11': ('dateGt', 20180226), 'ITA-96-2.2': ('fact', 'isLimitedPartnerAtParticularTime'), 'ITA-96-2.3': ('fact', 'acquiredInterestFromNonPartnershipTransferor'), 'ITA-96-2.4': ('and', ('and', ('not', ('fact', 'isExemptPartnershipInterestS96_2_5')), ('fact', 'appliesAtTimeOrWithin3YearsAfter')), ('or', ('or', ('or', ('and', ('fact', 'liabilityLimitedByGoverningLaw'), ('not', ('fact', 'llpShieldOnlyForOthersFault'))), ('fact', 'entitledToS96_2_2dBenefit')), ('fact', 'existenceReasonLimitingLiabilityNotEffectiveBusiness')), ('fact', 'dispositionArrangementToAvoidS96_2_4'))), 'ITA-96-2.5': ('or', ('fact', 'isPrescribedPartnershipInterest'), ('and', ('fact', 'activeBusinessOrRentalSinceBefore19860226'), ('or', ('not', ('fact', 'substantialPost19860225CapitalOrDebtIncrease')), ('fact', 'meetsS96_2_5SafeHarbourAToC')))), 'ITA-96-2.6': ('and', ('fact', 'amountOwingRepaid'), ('fact', 'partOfSeriesOfLoansAndRepayments')), 'ITA-96-2.7': ('and', ('and', ('fact', 'taxpayerContributedCapitalToPartnership'), ('fact', 'partnershipOrNonArmsLengthMakesLoanOrRepaysCapital')), ('fact', 'partOfSeriesOfLoansAndRepayments')), 'ITA-96-3': ('and', ('and', ('and', ('fact', 'taxpayerIsPartner'), ('fact', 'isEnumeratedPartnershipElectionS96_3')), ('fact', 'executedOnBehalfOfAllFiscalPeriodMembers')), ('fact', 'taxpayerHasAuthorityToActForPartnership')), 'ITA-96-4': ('fact', 'isS97_2OrS98_3Election'), 'ITA-96-5': ('and', ('and', ('and', ('and', ('and', ('fact', 'isS97_2OrS98_3Election'), ('not', ('fact', 'madeByS96_4Deadline'))), ('dateGt', 19740506)), ('monthsLe', 36)), ('fact', 'madeInPrescribedForm')), ('fact', 'penaltyEstimatePaidWhenMade')), 'ITA-96-5.1': ('and', ('and', ('and', ('fact', 'ministerConsidersJustAndEquitable'), ('or', ('and', ('fact', 'isS97_2OrS98_3Election'), ('not', ('monthsLe', 36))), ('fact', 'isAmendmentOfS97_2Election'))), ('fact', 'madeInPrescribedForm')), ('fact', 'penaltyEstimatePaidWhenMade')), 'ITA-96-6-A': ('fact', 'isLateOrAmendedS97_2ElectionUnderS96_5Or5_1'), 'ITA-96-6-B': ('fact', 'isLateS98_3ElectionUnderS96_5Or5_1'), 'ITA-96-7-MIN': ('or', ('fact', 'isLateOrAmendedS97_2ElectionUnderS96_5Or5_1'), ('fact', 'isLateS98_3ElectionUnderS96_5Or5_1')), 'ITA-96-7-PAY': ('fact', 'penaltyAssessedUnderS96_7'), 'ITA-96-8': ('and', ('fact', 'canadianResidentBecomesPartnerOrMemberBecomesResident'), ('fact', 'noMemberResidentInCanadaImmediatelyBefore')), 'ITA-96-9': ('or', ('fact', 'mainReasonPartnerResidentInCanadaIsAvoidS96_8'), ('fact', 'upperTierPartnershipIsMemberOfLowerTierPartnership')), 'ITA-97-1': ('and', ('yearGt', 1971), ('fact', 'transferorIsPartnerImmediatelyAfter')), 'ITA-97-2': ('and', ('and', ('and', ('and', ('fact', 'isCapitalOrResourcePropertyOrInventory'), ('not', ('fact', 'isExcludedS10_1EligibleDerivative'))), ('fact', 'isCanadianPartnershipImmediatelyAfter')), ('fact', 'transferorIsPartnerImmediatelyAfter')), ('fact', 'allMembersJointlyElectTimelyS96_4')), 'ITA-97-2-B1': ('fact', 'validS97_2ElectionApplies'), 'ITA-97-2-B2': ('fact', 'validS97_2ElectionApplies'), 'ITA-97-3': ('and', ('and', ('and', ('fact', 'seriesIncludesControlAcqWindUpAnd88_1dBump'), ('fact', 'dispositionAfterSubsidiaryControlAcquisition')), ('fact', 'propertyIs88_1dClauseAToCOrHoldingPartnership')), ('fact', 'subsidiaryIsOrHoldsInterestInTaxpayer')), 'ITA-97-4': ('and', ('and', ('fact', 'validS97_2ElectionApplies'), ('fact', 'isDepreciableProperty')), ('fact', 'capitalCostExceedsProceedsOfDisposition')), 'ITA-97-5': ('and', ('and', ('and', ('and', ('fact', 'validS97_2ElectionApplies'), ('fact', 'isDepreciableProperty')), ('fact', 'transferorIsIndividual')), ('fact', 'costIncludedInS8_1rOrSToolDeduction')), ('fact', 'capitalCostExceedsProceedsOfDisposition')), 'ITA-98-1': ('and', ('and', ('yearGt', 1971), ('fact', 'partnershipWouldCeaseToExist')), ('fact', 'allPropertyNotYetDistributed')), 'ITA-98-1-C': ('and', ('and', ('fact', 'partnershipContinuedUnderS98_1'), ('fact', 'atEndOfPartnershipFiscalPeriod')), ('fact', 's53_2DeductionsExceedCostPlusS53_1Additions')), 'ITA-98-2': ('and', ('yearGt', 1971), ('fact', 'acquiringTaxpayerWasPartnerImmediatelyBefore')), 'ITA-98-3': ('and', ('and', ('and', ('and', ('and', ('yearGt', 1971), ('fact', 'canadianPartnershipCeasesToExist')), ('fact', 'allPropertyDistributedToFormerMembersEqually')), ('fact', 'allMembersJointlyElectTimelyS96_4')), ('not', ('fact', 's98_5Applies'))), ('not', ('fact', 's85_3Applies'))), 'ITA-98-3-C': ('and', ('fact', 's98_3RolloverApplies'), ('fact', 'isNonDepreciableCapitalProperty')), 'ITA-98-4': ('or', ('fact', 's98_5Applies'), ('fact', 's85_3Applies')), 'ITA-98-5': ('and', ('and', ('and', ('and', ('yearGt', 1971), ('fact', 'canadianPartnershipCeasesToExist')), ('monthsLe', 3)), ('fact', 'singleFormerMemberCarriesOnBusinessAlone')), ('fact', 'proprietorContinuesUsingReceivedPartnershipProperty')), 'ITA-98-5-C': ('and', ('fact', 's98_5RolloverApplies'), ('fact', 'isNonDepreciableCapitalProperty')), 'ITA-98-6': ('and', ('and', ('and', ('yearGt', 1971), ('fact', 'canadianPartnershipCeasesToExist')), ('fact', 'allPropertyTransferredToSuccessorCanadianPartnership')), ('fact', 'newPartnershipOnlyHasPredecessorMembers')), 'ITA-98.1-1': ('and', ('and', ('yearGt', 1971), ('fact', 'taxpayerCeasedToBePartnerInFiscalPeriod')), ('fact', 'isRightOtherThanS96_1_1IncomeShare')), 'ITA-98.1-1-C': ('and', ('fact', 'holdsResidualInterestUnderS98_1'), ('fact', 'atEndOfPartnershipFiscalPeriod')), 'ITA-98.1-2': ('and', ('and', ('fact', 'originalPartnershipCeasedOrWouldHaveButForS98_1'), ('fact', 'taxpayerHeldS98_1_1aRightsAtTime')), ('fact', 'otherPartnershipMembersAgreeToSatisfyRights')), 'ITA-98.2-DEATH': ('and', ('fact', 'acquisitionByVirtueOfIndividualDeath'), ('fact', 's98_1AppliedImmediatelyBeforeDeath')), 'ITA-99-1': ('fact', 'partnershipWouldCeaseToExist'), 'ITA-99-2': ('and', ('and', ('fact', 'taxpayerIsIndividual'), ('fact', 'originalPartnershipCeasedOrWouldHaveButForS98_1')), ('not', ('fact', 's249_1_4AppliesToPartnership'))), 'ITA-99-3': ('and', ('fact', 'isS99_2Election'), ('not', ('fact', 'individualResidentInCanadaAtDeemedEnd'))), 'ITA-99-4': ('and', ('fact', 'isS99_2Election'), ('fact', 'individualElectsItarMultiFiscalPeriod')), 'ITA-100-1': ('and', ('and', ('and', ('fact', 'taxpayerDisposesOfPartnershipInterest'), ('fact', 'interestAcquiredByS100_1_1aToD')), ('not', ('fact', 's100_1_2DeMinimisApplies'))), ('not', ('fact', 's100_1_3CanadianPeExceptionApplies'))), 'ITA-100-1.1': ('or', ('or', ('or', ('fact', 'acquirerIsS149TaxExempt'), ('fact', 'acquirerIsNonResident')), ('fact', 'acquirerIsS100_1_1cLookThroughPartnership')), ('fact', 'acquirerIsS100_1_1dLookThroughNonMftTrust')), 'ITA-100-1.2': ('and', ('and', ('or', ('fact', 'acquirerIsS100_1_1cLookThroughPartnership'), ('fact', 'acquirerIsS100_1_1dLookThroughNonMftTrust')), ('not', ('fact', 'acquirerIsDiscretionaryTrust'))), ('pctLe', 10)), 'ITA-100-1.3': ('and', ('and', ('fact', 'acquirerIsNonResident'), ('fact', 'propertyUsedInCanadianPeBeforeAndAfter')), ('pctGe', 90)), 'ITA-100-1.4': ('and', ('fact', 'purposeOfDilutionOrAlterationIsAvoidS100_1'), ('fact', 'sameSeriesIncludesS100_1_1aToDAcquisitionOrAlteration')), 'ITA-100-1.5': ('fact', 'triggeredByS100_1_4'), 'ITA-100-2': ('fact', 'taxpayerDisposesOfPartnershipInterest'), 'ITA-100-2.1': ('and', ('fact', 'interestPassesToNewCorpOnAmalgamationOrMerger'), ('not', ('fact', 'predecessorRelatedToNewCorp'))), 'ITA-100-3': ('and', ('and', ('and', ('fact', 'acquisitionByVirtueOfIndividualDeath'), ('fact', 'propertyWasPartnershipInterestBeforeDeath')), ('not', ('fact', 's98_1AppliedImmediatelyBeforeDeath'))), ('not', ('fact', 'taxpayerIsOrBecomesPartner'))), 'ITA-100-4': ('and', ('fact', 'taxpayerDisposesOfPartnershipInterest'), ('fact', 'partnershipHoldsCorporateShareDirectlyOrIndirectly')), 'ITA-100-5': ('and', ('and', ('and', ('fact', 'previouslyDisposedInterestOrAcquiredS100_3Right'), ('fact', 'paymentMadeAfterPriorDispositionOrAcquisition')), ('fact', 'amountWouldBeS53_1eIvContribution')), ('fact', 'paidPursuantToLegalObligation')), 'ITA-101': ('and', ('and', ('and', ('and', ('yearGt', 1971), ('fact', 'partnerAtEndOfFarmlandDispositionYear')), ('fact', 'lossNotDeductibleUnderS31')), ('fact', 'lossNotDeductedInThatOrPrecedingYear')), ('fact', 'withinS101cAndDCaps')), 'ITA-103-1': ('and', ('fact', 'membersAgreedToShareInSpecifiedProportion'), ('fact', 'principalReasonIsTaxReductionOrPostponement')), 'ITA-103-1.1': ('and', ('fact', 'nonArmsLengthPartnersAgreedToShare'), ('fact', 'agreedShareIsNotReasonable')), 'ITA-104-1': ('and', ('fact', 'trustOrEstateReferenceApplies'), ('not', ('and', ('and', ('fact', 'isBareTrustAgentForAllBeneficiaries'), ('not', ('fact', 'isExceptionProvisionForBareTrust'))), ('not', ('fact', 'isS108_1ParaAToE1Trust'))))), 'ITA-104-1.1': ('fact', 'beneficiallyInterestedSolelyViaS104_1_1aToE'), 'ITA-104-4-A': ('and', ('and', ('fact', 'isTrustForS104_4'), ('fact', 'isNonExemptNonDepreciableCapPropOrInventoryLand')), ('or', ('or', ('or', ('fact', 'isPost1971SpousalOrClpTrust'), ('and', ('and', ('fact', 'isAlterEgoTrustPost1999'), ('ageGe', 65)), ('not', ('fact', 'electedOutOfAlterEgoInFirstReturn')))), ('and', ('fact', 'isJointSpousalOrClpTrustPost1999'), ('ageGe', 65))), ('fact', 'isQualifyingPre1972SpousalTrust'))), 'ITA-104-4-AA': ('and', ('and', ('fact', 'isTrustForS104_4'), ('fact', 'isNonExemptNonDepreciableCapPropOrInventoryLand')), ('or', ('or', ('fact', 'isLiabilityFinancedCapitalDistToAvoidDeathTax'), ('and', ('fact', 'isPreEmigrationS73_1TransferAndCeasedResidence'), ('dateGt', 19991217))), ('fact', 'isS73Or107_4IndividualNoChangeBeneficialTransfer'))), 'ITA-104-4-21YR': ('and', ('and', ('fact', 'isTrustForS104_4'), ('fact', 'isNonExemptNonDepreciableCapPropOrInventoryLand')), ('fact', 'is21YearDeemedDispositionDay')), 'ITA-104-5': ('and', ('fact', 'isS104_4DeemedDispositionDay'), ('fact', 'isNonExemptDepreciablePropertyOfTrust')), 'ITA-104-5.1': ('and', ('fact', 'trustHoldsNisaFundNo2UnderS70_6_1b'), ('fact', 'spouseOrClpDiesOnDay')), 'ITA-104-5.2': ('and', ('fact', 'isS104_4DeemedDispositionDay'), ('fact', 'trustOwnsNonExemptResourceProperty')), 'ITA-104-5.8': ('and', ('fact', 'qualifyingPropertyTransferredTrustToTrustUnder107_2Or107_4Or248_1f'), ('not', ('fact', 'isExemptMatchingCategoryTrustTransferWhileAlive'))), 'ITA-104-6-SPEC': ('fact', 'isSpecializedTrustS104_6aToA4'), 'ITA-104-6-B': ('not', ('fact', 'isSpecializedTrustS104_6aToA4')), 'ITA-104-7': ('and', ('fact', 'beneficiaryIsDesignatedBeneficiaryS210_3'), ('not', ('fact', 'trustResidentInCanadaThroughoutYear'))), 'ITA-104-7.01': ('fact', 'trustDeemedResidentUnderS94_3'), 'ITA-104-7.01-TREATY': ('and', ('and', ('fact', 'trustDeemedResidentUnderS94_3'), ('fact', 'isPartXIIIAmountPayableToNonResidentBeneficiary')), ('fact', 'treatyLimitationEstablishedToMinister')), 'ITA-104-7.01-OTHER': ('and', ('and', ('fact', 'trustDeemedResidentUnderS94_3'), ('fact', 'isPartXIIIAmountPayableToNonResidentBeneficiary')), ('not', ('fact', 'treatyLimitationEstablishedToMinister'))), 'ITA-104-7.02': ('and', ('fact', 'isEstateArisingOnIndividualDeath'), ('fact', 'paymentIsGiftDeductedUnderS118_1')), 'ITA-104-7.1': ('and', ('not', ('fact', 'isPersonalTrust')), ('fact', 'mainPurposePropertyPctExceedsIncomePct')), 'ITA-104-7.2': ('and', ('and', ('fact', 'acquiredRightToTrustInterestOrProperty'), ('fact', 'mainPurposeOfAcquisitionAvoidS104_7_1')), ('fact', 'disposesRightNotByExerciseOrDisposesInterestOrProp')), 'ITA-104-12': ('fact', 'hasS104_14PreferredBeneficiaryDesignations'), 'ITA-104-13': ('or', ('fact', 'isNonParaAS108_1TrustWithAmountPayable'), ('fact', 'isEbpTrustEmployerBeneficiaryPaidInYear')), 'ITA-104-13.1': ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'trustNotExemptUnderS149_1ThroughoutYear')), ('fact', 'designatedInTrustPartIReturn')), ('fact', 'withinS104_13_1Limit')), ('not', ('amountCentsGt', 0))), 'ITA-104-13.2': ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'trustNotExemptUnderS149_1ThroughoutYear')), ('fact', 'designatedInTrustPartIReturn')), ('fact', 'withinS104_13_2Limit')), ('not', ('amountCentsGt', 0))), 'ITA-104-13.3': ('and', ('fact', 'isS104_13_1Or13_2Designation'), ('amountCentsGt', 0)), 'ITA-104-13.4': ('fact', 'deathIsMeasuringDeathUnderS104_4aA1OrA4'), 'ITA-104-14': ('and', ('fact', 'trustAndPreferredBeneficiaryJointlyElect'), ('fact', 'withinS104_15AllocableAmount')), 'ITA-104-15': ('or', ('and', ('fact', 'isSpousalOrAlterEgoOrJointTrustWithMeasuringAlive'), ('fact', 'preferredBeneficiaryIsMeasuringBeneficiary')), ('and', ('not', ('fact', 'isSpousalOrAlterEgoOrJointTrustWithMeasuringAlive')), ('not', ('fact', 'interestSolelyContingentOnCapitalBeneficiaryDeath')))), 'ITA-104-16': ('and', ('fact', 'siftTrustHasNonDeductibleDistributionsAmount'), ('fact', 'amountBecamePayableToBeneficiaryInYear')), 'ITA-104-18': ('and', ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'incomeNotPayableInYear')), ('ageLt', 21)), ('fact', 'rightVestedNonDiscretionarily')), ('not', ('fact', 'hasFutureConditionOtherThanSurvivalToMaxAge'))), ('survivalAgeLe', 40)), 'ITA-104-19': ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'taxpayerIsBeneficiaryInTrustYear')), ('fact', 'designatedInTrustPartIReturn')), ('fact', 'reasonablyPartOfBeneficiaryTrustIncome')), ('fact', 'withinTotalTaxableCanadianDividendsReceived')), 'ITA-104-20': ('and', ('and', ('fact', 'nonTaxableDividendFromCanadianCorp'), ('fact', 'trustResidentInCanadaThroughoutYear')), ('fact', 'amountBecamePayableToBeneficiaryInYear')), 'ITA-104-21': ('and', ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'taxpayerIsBeneficiaryInTrustYear')), ('or', ('fact', 'beneficiaryResidentInCanada'), ('fact', 'trustIsMutualFundTrustThroughoutYear'))), ('fact', 'designatedInTrustPartIReturn')), ('fact', 'reasonablyPartOfBeneficiaryTrustIncome')), ('fact', 'withinNetTaxableCapitalGains')), 'ITA-104-21.01': ('and', ('and', ('fact', 'filedReturnFor19940222Year'), ('fact', 'solelyDueToS110_6_25To27ElectionOrRevocation')), ('fact', 'filedWithAmendedReturnAtSameTime')), 'ITA-104-21.02': ('and', ('fact', 's104_21_01ActionAffectsS104_21_2'), ('fact', 'makesAndFilesMatchingS104_21_2Action')), 'ITA-104-21.03': ('fact', 'actionUnderS104_21Or21_2PerS104_21_01'), 'ITA-104-21.2-A': ('and', ('fact', 'isPersonalOrS7_2Trust'), ('fact', 'trustDesignatesUnderS104_21')), 'ITA-104-21.2-B': ('and', ('fact', 'isPersonalOrS7_2Trust'), ('fact', 'trustDesignatesUnderS104_21')), 'ITA-104-21.21': ('and', ('and', ('and', ('fact', 'deemedQffpGainUnderS104_21_2bIiA'), ('dateGe', 20240625)), ('yearLt', 2025)), ('fact', 'trustCompliesWithS104_21_22')), 'ITA-104-21.23': ('and', ('and', ('and', ('and', ('fact', 'deemedQsbcGainUnderS104_21_2bIiB'), ('dateGe', 20240625)), ('yearLt', 2025)), ('fact', 'trustCompliesWithS104_21_24')), ('not', ('fact', 'excludedAlreadyInS104_21_21Qffp'))), 'ITA-104-21.3': ('fact', 'trustComputesNetTaxableCapitalGains'), 'ITA-104-22': ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'taxpayerIsBeneficiaryInTrustYear')), ('fact', 'designatedInTrustPartIReturn')), ('fact', 'reasonablyPartOfBeneficiaryTrustIncome')), ('fact', 'withinTrustForeignSourceIncome')), 'ITA-104-22.1': ('fact', 'beneficiaryHasS104_22ForeignSourceDesignation'), 'ITA-104-23': ('fact', 'trustIsGraduatedRateEstate'), 'ITA-104-24': ('or', ('fact', 'amountPaidInYearToBeneficiary'), ('fact', 'beneficiaryEntitledToEnforcePaymentInYear')), 'ITA-104-27': ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanada'), ('fact', 'trustIsGraduatedRateEstate')), ('fact', 'greReceivesPensionOrForeignRetirementBenefit')), ('fact', 'designatedSolelyToThisBeneficiaryInReturn')), ('or', ('or', ('or', ('fact', 'beneficiaryIsSpouseOrClp'), ('fact', 'benefitWouldBeS60jAmountForBeneficiary')), ('fact', 'beneficiaryIsInfirmDependantChildOrGrandchild')), ('and', ('fact', 'beneficiaryIsChildOrGrandchild'), ('ageLt', 18)))), 'ITA-104-27.1': ('and', ('and', ('and', ('and', ('fact', 'trustResidentInCanada'), ('fact', 'trustIsGraduatedRateEstate')), ('fact', 'greReceivesNonPeriodicDpspDeathLumpSum')), ('fact', 'deceasedWasParticipatingEmployerEmployee')), ('fact', 'includedInTrustIncomeUnderS147_10AndDesignated')), 'ITA-104-28': ('and', ('fact', 'trustIsGraduatedRateEstate'), ('fact', 'greReceivesDeathBenefitInRecognitionOfService')), 'ITA-104-31': ('fact', 'amountDeemedPaidUnderS210_2_3'), 'ITA-105-1': ('and', ('and', ('fact', 'receivedBenefitFromOrUnderTrust'), ('not', ('fact', 'valueOtherwiseRequiredInIncome'))), ('not', ('fact', 'valueDeductedUnderS53_2h'))), 'ITA-105-2': ('and', ('fact', 'trustPaidOutOfIncomeForPropertyUpkeepOrTaxes'), ('fact', 'propertyRequiredMaintainedForBeneficiaryUse')), 'ITA-106-1': ('and', ('fact', 'incomeInterestAmountIncludedUnderS106_2Or104_13'), ('not', ('fact', 'deductedUnderS112_1Or138_6'))), 'ITA-106-1.1': ('and', ('not', ('fact', 'acquiredFromImmediatePriorBeneficiary')), ('not', ('fact', 'nonNilCostUnderS128_1_1cOr4c'))), 'ITA-106-2': ('fact', 'taxpayerDisposesOfIncomeInterest'), 'ITA-106-3': ('and', ('fact', 'trustDistributesPropertyToBeneficiary'), ('fact', 'inSatisfactionOfIncomeInterest')), 'ITA-107-1-A': ('and', ('and', ('fact', 'isPersonalOrPrescribedTrust'), ('fact', 'disposesOfCapitalInterestForGain')), ('not', ('and', ('fact', 'interestEverAcquiredForConsideration'), ('fact', 'trustIsNonResidentAtDisposition')))), 'ITA-107-1-C': ('and', ('and', ('not', ('fact', 'taxpayerIsMutualFundTrust')), ('fact', 'disposesOfCapitalInterest')), ('fact', 'hasRelevantPriorS104_19Or20Dividends')), 'ITA-107-1-D': ('and', ('and', ('and', ('fact', 'taxpayerIsPartnership'), ('not', ('fact', 'partnerIsPartnershipOrMft'))), ('fact', 'disposesOfCapitalInterest')), ('fact', 'hasRelevantPriorS104_19Or20Dividends')), 'ITA-107-1-E': ('not', ('fact', 'capitalInterestIsCapitalProperty')), 'ITA-107-1.1': ('and', ('fact', 'isPersonalOrPrescribedTrust'), ('or', ('fact', 'elected1994S110_6_19OnInterestAndTrustDidNot'), ('and', ('not', ('fact', 'acquiredFromImmediatePriorBeneficiary')), ('not', ('fact', 'nonNilCostUnderPre1993S48Or111_4eOr128_1'))))), 'ITA-107-1.2': ('fact', 's10InventoryValuationOfCapitalInterest'), 'ITA-107-2': ('and', ('and', ('and', ('fact', 'isPersonalOrPrescribedTrust'), ('fact', 'trustDistributesPropertyToBeneficiary')), ('not', ('fact', 'isSiftTrustWindUpEvent'))), ('fact', 'distributionInSatisfactionOfCapitalInterest')), 'ITA-107-2-B-CAP': ('and', ('fact', 's107_2RolloverApplies'), ('fact', 'isNonDepreciableCapitalProperty')), 'ITA-107-2-B-OTH': ('and', ('fact', 's107_2RolloverApplies'), ('not', ('fact', 'isNonDepreciableCapitalProperty'))), 'ITA-107-2-C': ('fact', 's107_2RolloverApplies'), 'ITA-107-2.001': ('and', ('and', ('fact', 'distributionInSatisfactionOfCapitalInterest'), ('fact', 'trustElectsInPrescribedFormS107_2_001')), ('or', ('or', ('fact', 'trustResidentInCanada'), ('fact', 'propertyIsTaxableCanadianProperty')), ('fact', 'propertyIsCanadianPeBusinessCapPropOrInventory'))), 'ITA-107-2.002': ('and', ('and', ('and', ('fact', 'trustIsNonResidentAtDisposition'), ('not', ('fact', 'propertyIsTaxableCanadianProperty'))), ('not', ('fact', 'propertyIsCanadianPeBusinessCapPropOrInventory'))), ('fact', 'beneficiaryElectsInPrescribedFormS107_2_002')), 'ITA-107-2.01': ('and', ('and', ('fact', 'qualifiesAsPersonalTrustPrincipalResidence'), ('fact', 's107_2RolloverApplies')), ('fact', 'trustElectsInReturnS107_2_01')), 'ITA-107-2.1': ('and', ('and', ('fact', 'distributionInSatisfactionOfCapitalInterest'), ('not', ('fact', 's107_2RolloverApplies'))), ('not', ('fact', 's107_3_1Or88_1Or132_2Applies'))), 'ITA-107-2.11': ('and', ('and', ('and', ('fact', 'trustResidentInCanada'), ('fact', 'makesS107_2_1DistributionsInYear')), ('fact', 'electsInPrescribedFormS107_2_11')), ('not', ('fact', 'isCanadianDollarCashDistribution'))), 'ITA-107-2.12': ('and', ('and', ('fact', 'trustIsMutualFundTrustThroughoutYear'), ('fact', 's107_2_11ElectionMadePost20001220Pre2003')), ('fact', 'beneficiaryProceedsDeterminedUnderS107_2_1e')), 'ITA-107-2.2': ('and', ('and', ('and', ('yearLt', 2005), ('fact', 'fromS39_1FlowThroughEntityTrust')), ('not', ('fact', 'propertyIsMoney'))), ('fact', 'timelyPrescribedElectionS107_2_2')), 'ITA-107-3': ('and', ('and', ('and', ('fact', 'isSiftTrustWindUpEvent'), ('not', ('fact', 's88_1Applies'))), ('fact', 'isSingleClassShareOfTaxableCanadianCorp')), ('or', ('not', ('fact', 'trustIsSiftWindUpEntity')), ('daysLe', 60))), 'ITA-107-3.1': ('fact', 'triggeredByS107_3'), 'ITA-107-4': ('and', ('and', ('fact', 'isPara104_4aTrust'), ('not', ('fact', 'recipientIsMeasuringBeneficiary'))), ('fact', 'distributionOnOrBeforeDeathReacquisitionOrCessation')), 'ITA-107-4.1': ('and', ('and', ('and', ('and', ('and', ('fact', 'isPersonalOrPrescribedTrust'), ('fact', 'distributionInSatisfactionOfCapitalInterest')), ('not', ('fact', 'propertyIsExcludedProperty'))), ('fact', 's75_2Or94_8_2AttributionAppliedWithoutFmvDisp')), ('not', ('fact', 'recipientIsContributorOrS73_1Eligible'))), ('fact', 'contributorInExistenceAtDistribution')), 'ITA-107-4.2': ('and', ('and', ('and', ('fact', 'isPersonalOrPrescribedTrust'), ('dateGt', 20021220)), ('fact', 'pre20021221S107_4QualifyingDispByCorpOrPartnership')), ('not', ('fact', 'beneficiaryIsThatCorpOrPartnership'))), 'ITA-107-5': ('and', ('and', ('fact', 'recipientIsNonResidentOrNonCanadianPartnership'), ('fact', 'distributionInSatisfactionOfCapitalInterest')), ('not', ('fact', 'isNroSharesOrS128_1_4bProperty'))), 'ITA-107-5.1': ('fact', 's107_2DisappliedSolelyByS107_5OnTcp'), 'ITA-107-6': ('and', ('and', ('fact', 'vendorWouldOtherwiseHaveLoss'), ('fact', 'lossAccruedWhileHeldByTrust')), ('or', ('and', ('fact', 'trustIsNonResidentAtDisposition'), ('not', ('fact', 'propertyIsTaxableCanadianProperty'))), ('fact', 'neitherVendorNorAffiliatedHeldCapitalInterest'))), 'ITA-107.1-DIST': ('and', ('fact', 'isElhtEmployeeEbpOrParaA1Trust'), ('fact', 'trustDistributesPropertyToBeneficiary')), 'ITA-107.2-RCA': ('and', ('fact', 'isRcaTrust'), ('fact', 'trustDistributesPropertyToBeneficiary')), 'ITA-107.3-QET-1': ('fact', 'isBeneficiaryUnderQet'), 'ITA-107.3-QET-2': ('fact', 'propertyOfQetTransferredForInterest'), 'ITA-107.3-QET-3': ('fact', 'trustCeasesToBeQet'), 'ITA-107.3-QET-4': ('fact', 'trustIsQetDuringTaxationYear'), 'ITA-107.4-QD-1': ('and', ('and', ('and', ('and', ('and', ('and', ('and', ('and', ('and', ('or', ('and', ('not', ('dateGt', 20021220)), ('fact', 'transferorIsPersonOrPartnership')), ('and', ('dateGt', 20021220), ('fact', 'transferorIsIndividual'))), ('fact', 'noChangeInBeneficialOwnership')), ('fact', 'proceedsNotOtherwiseDetermined')), ('fact', 'transfereeTrustResidentInCanada')), ('or', ('fact', 'transferorIsTrust'), ('fact', 'noOtherBeneficiaryRightS104_1_1'))), ('not', ('fact', 'prohibitedNonParaAE1ToParaAE1Transfer'))), ('not', ('fact', 'partOfProhibitedS107_4_1gSeries'))), ('not', ('fact', 'prohibitedPost19991217Consideration'))), ('not', ('fact', 's73_1AppliesOrWouldApply'))), ('fact', 'sameSpecialTrustTypeIfListedS107_4_1j')), 'ITA-107.4-QD-2': ('or', ('and', ('and', ('daysLe', 1), ('fact', 'noConsiderationForTrustSplit')), ('fact', 'identicalBeneficiaryValuePerProperty')), ('fact', 'isSameAnnuitantFhsaRrspRrifTransfer')), 'ITA-107.4-QD-2.1': ('and', ('and', ('and', ('fact', 'isPara107_4_2aTransferWithShareAndMoney'), ('fact', 'substitutesForFractionalShareInterest')), ('amountCentsLe', 20000)), ('fact', 'valueNotExceedingFractionalShareFmv')), 'ITA-107.4-QD-3-A': ('fact', 'isQualifyingDispositionS107_4_1'), 'ITA-107.4-QD-3-B': ('fact', 'isQualifyingDispositionS107_4_1'), 'ITA-107.4-QD-3-ATTR': ('fact', 'isQualifyingDispositionS107_4_1'), 'ITA-107.4-QD-3-INT': ('fact', 'isQualifyingDispositionS107_4_1'), 'ITA-107.4-QD-4': ('and', ('and', ('fact', 'capitalInterestVestedIndefeasibly'), ('not', ('fact', 'isS108_1ParaAToE1Trust'))), ('not', ('fact', 'interestsOrdinarilyDisposedAtNetAssetFmv'))), 'ITA-108-1-ACCINC': ('fact', 'computingTrustAccumulatingIncome'), 'ITA-108-1-CI': ('and', ('or', ('fact', 'isBeneficiaryRightUnderTrust'), ('and', ('and', ('yearGt', 1999), ('fact', 'isRightToEnforcePayment')), ('not', ('fact', 'acquiredPre2000AndDisposedPre200003')))), ('not', ('fact', 'isIncomeInterestInTrust'))), 'ITA-108-1-CA': ('not', ('fact', 'forS107_3_1Or107_4OrForeignAffiliateTrust')), 'ITA-108-1-EO': ('and', ('fact', 'assumedDebtApplicableToDistributedProperty'), ('fact', 'distributionConditionalOnDebtAssumption')), 'ITA-108-1-ETCG': ('fact', 'computingEligibleTaxableCapitalGains'), 'ITA-108-1-EXCL': ('and', ('and', ('fact', 'ownedByTrustAtEndOf2016AndDistributedAfter2016'), ('not', ('fact', 'isEligiblePrTrustUnderS54c1Iii1Post2016'))), ('fact', 'wouldQualifyAsPrincipalResidenceIgnoringIii1')), 'ITA-108-1-II': ('and', ('fact', 'isPersonalTrust'), ('or', ('fact', 'isBeneficiaryRightToIncomeUnderPersonalTrust'), ('and', ('and', ('yearGt', 1999), ('fact', 'isRightToEnforcePayment')), ('not', ('fact', 'acquiredPre2000AndDisposedPre200003'))))), 'ITA-108-1-PRE72': ('and', ('or', ('fact', 'createdByWillOfPre1972Decedent'), ('fact', 'createdInterVivosPre19710618')), ('fact', 'spouseExclusiveIncomeAndNoOtherUseThroughoutPeriod')), 'ITA-108-1-PBEN': ('and', ('and', ('fact', 'beneficiaryAtTrustYearEndResidentInCanada'), ('or', ('fact', 'isDtcEligibleS118_3'), ('and', ('and', ('ageGe', 18), ('fact', 'isInfirmDependantS118_6')), ('fact', 'pre104_14IncomeLeS118_1_1F')))), ('fact', 'isSettlorOrQualifyingFamilyMember')), 'ITA-108-1-SET': ('or', ('or', ('fact', 'isTestamentaryTrust'), ('fact', 'soleCreatorContributedMajorityFmv')), ('fact', 'jointSpouseClpCreatorsContributedMajorityFmv')), 'ITA-108-1-TT': ('and', ('fact', 'aroseOnAndAsConsequenceOfIndividualDeath'), ('not', ('fact', 'disqualifiedUnderS108_1TestamentaryTrustAToD'))), 'ITA-108-1-TRUST': ('and', ('and', ('fact', 'isInterVivosOrTestamentaryTrust'), ('not', ('and', ('fact', 'forS104_4To15Or105To107Context'), ('fact', 'isS108_1ParaAToE1Trust')))), ('not', ('and', ('fact', 'forS104_4To15OnlyContext'), ('fact', 'isS108_1ParaFToHTrust')))), 'ITA-108-1.1': ('or', ('fact', 'isQualifyingRenovationExpenditureS118_04Or041Or122_92'), ('fact', 'isDeathYearTaxPaymentUnderS104_13_4bJointElection')), 'ITA-108-2': ('and', ('fact', 'isInterVivosUnitTrust'), ('or', ('or', ('pctGe', 95), ('and', ('fact', 'trustResidentInCanadaThroughoutYear'), ('fact', 'passiveOrRealEstateUndertakingWithClosedEndTests'))), ('fact', 'isPre1994GrandfatheredRealEstateUnitTrust'))), 'ITA-108-2.1': ('fact', 'isInterestRateHedgeOnS108_2bIiiDebt'), 'ITA-108-3': ('fact', 'isTrustLawIncomeContext'), 'ITA-108-4': ('and', ('fact', 'trustCreatedByTaxpayer'), ('or', ('fact', 'safeHarbourDeathDutiesOrTrustTaxes'), ('fact', 'safeHarbourPrincipalResidenceOccupation'))), 'ITA-108-5': ('fact', 'beneficiaryIncomeInclusionOrTrustDeductionUnderPartI'), 'ITA-108-6': ('fact', 'termsOfTrustVaried'), 'ITA-108-7': ('or', ('fact', 'acquiredSolelyInSatisfactionOfEnforcePaymentRight'), ('fact', 'allPropertyTransferInterestsAcquiredByOneOrRelatedPersons'))}


def render_ita_pt_cond(e):
    k = e[0]
    if k == "fact":
        return f"ItaPtCond.fact .{e[1]}"
    if k == "and":
        return f"ItaPtCond.and ({render_ita_pt_cond(e[1])}) ({render_ita_pt_cond(e[2])})"
    if k == "or":
        return f"ItaPtCond.or ({render_ita_pt_cond(e[1])}) ({render_ita_pt_cond(e[2])})"
    if k == "not":
        return f"ItaPtCond.not ({render_ita_pt_cond(e[1])})"
    return f"ItaPtCond.{k} {e[1]}"


ITA_PT_COND_THEOREMS = [
    ('cond_pt_96_1_pos_1', 'evalRuleItaPtCond rule_ITA_96_1 { facts := [.taxpayerIsPartner] } = true'),
    ('cond_pt_96_1_neg_1', 'evalRuleItaPtCond rule_ITA_96_1 {} = false'),
    ('cond_pt_96_1_01_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_01 { facts := [.taxpayerCeasedToBePartnerInFiscalPeriod] } = true'),
    ('cond_pt_96_1_01_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_01 {} = false'),
    ('cond_pt_96_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_1 { facts := [.membersAgreedToAllocateShare, .principalActivityBusinessInCanada, .recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person, .retiringPartnerOfPredecessorWithAllocationAgreement] } = true'),
    ('cond_pt_96_1_1_pos_2', 'evalRuleItaPtCond rule_ITA_96_1_1 { facts := [.membersAgreedToAllocateShare, .principalActivityBusinessInCanada, .recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person, .retiringPartnerOfThisPartnership] } = true'),
    ('cond_pt_96_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_1 { facts := [.membersAgreedToAllocateShare, .principalActivityBusinessInCanada, .recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person] } = false'),
    ('cond_pt_96_1_1_neg_2', 'evalRuleItaPtCond rule_ITA_96_1_1 { facts := [.membersAgreedToAllocateShare, .principalActivityBusinessInCanada, .retiringPartnerOfPredecessorWithAllocationAgreement] } = false'),
    ('cond_pt_96_1_1_neg_3', 'evalRuleItaPtCond rule_ITA_96_1_1 { facts := [.membersAgreedToAllocateShare, .recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person, .retiringPartnerOfPredecessorWithAllocationAgreement] } = false'),
    ('cond_pt_96_1_1_neg_4', 'evalRuleItaPtCond rule_ITA_96_1_1 { facts := [.principalActivityBusinessInCanada, .recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person, .retiringPartnerOfPredecessorWithAllocationAgreement] } = false'),
    ('cond_pt_96_1_11_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_11 { facts := [.isSiftPartnershipLiableUnderPartIX1] } = true'),
    ('cond_pt_96_1_11_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_11 {} = false'),
    ('cond_pt_96_1_2_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_2 { facts := [.disposesOfRightInTaxationYear, .hasS96_1_1IncomeShareRight] } = true'),
    ('cond_pt_96_1_2_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_2 { facts := [.disposesOfRightInTaxationYear] } = false'),
    ('cond_pt_96_1_2_neg_2', 'evalRuleItaPtCond rule_ITA_96_1_2 { facts := [.hasS96_1_1IncomeShareRight] } = false'),
    ('cond_pt_96_1_3_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_3 { facts := [.amountIncludedUnderS96_1_1OrS96_1_2] } = true'),
    ('cond_pt_96_1_3_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_3 {} = false'),
    ('cond_pt_96_1_4_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_4 { facts := [.hasS96_1_1IncomeShareRight] } = true'),
    ('cond_pt_96_1_4_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_4 {} = false'),
    ('cond_pt_96_1_5_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_5 { facts := [.hasS96_1_1RightAtDeath] } = true'),
    ('cond_pt_96_1_5_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_5 {} = false'),
    ('cond_pt_96_1_6_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_6 { facts := [.deemedMemberUnderS96_1_1a, .partnershipCarriesOnBusinessInCanada] } = true'),
    ('cond_pt_96_1_6_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_6 { facts := [.deemedMemberUnderS96_1_1a] } = false'),
    ('cond_pt_96_1_6_neg_2', 'evalRuleItaPtCond rule_ITA_96_1_6 { facts := [.partnershipCarriesOnBusinessInCanada] } = false'),
    ('cond_pt_96_1_7_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_7 { facts := [.fiscalPeriodEndsInTaxationYear, .taxpayerIsPartner] } = true'),
    ('cond_pt_96_1_7_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_7 { facts := [.fiscalPeriodEndsInTaxationYear] } = false'),
    ('cond_pt_96_1_7_neg_2', 'evalRuleItaPtCond rule_ITA_96_1_7 { facts := [.taxpayerIsPartner] } = false'),
    ('cond_pt_96_1_71_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsOneHalf, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined] } = true'),
    ('cond_pt_96_1_71_pos_2', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsThreeFourths, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined, .periodEndedOrBeganBefore20000228] } = true'),
    ('cond_pt_96_1_71_pos_3', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsTwoThirds, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined, .periodBeganIn20000228To20001017] } = true'),
    ('cond_pt_96_1_71_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsOneHalf, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates] } = false'),
    ('cond_pt_96_1_71_neg_2', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsOneHalf, .fractionCCannotBeDetermined] } = false'),
    ('cond_pt_96_1_71_neg_3', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsOneHalf, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined, .periodBeganIn20000228To20001017] } = false'),
    ('cond_pt_96_1_71_neg_4', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsOneHalf, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined, .periodEndedOrBeganBefore20000228] } = false'),
    ('cond_pt_96_1_71_neg_5', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsThreeFourths, .deemedFractionIsTwoThirds, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined] } = false'),
    ('cond_pt_96_1_71_neg_6', 'evalRuleItaPtCond rule_ITA_96_1_71 { facts := [.deemedFractionIsTwoThirds, .fiscalPeriodEndedBeforeOrIncludes2000TransitionDates, .fractionCCannotBeDetermined, .periodBeganIn20000228To20001017, .periodEndedOrBeganBefore20000228] } = false'),
    ('cond_pt_96_1_8_pos_1', 'evalRuleItaPtCond rule_ITA_96_1_8 { facts := [.individualTransferredOrLentPropertyToPerson, .personWasSpecifiedMemberInFiscalPeriod, .propertyOrSubstitutedPropertyIsPartnershipInterest] } = true'),
    ('cond_pt_96_1_8_neg_1', 'evalRuleItaPtCond rule_ITA_96_1_8 { facts := [.individualTransferredOrLentPropertyToPerson, .personWasSpecifiedMemberInFiscalPeriod] } = false'),
    ('cond_pt_96_1_8_neg_2', 'evalRuleItaPtCond rule_ITA_96_1_8 { facts := [.individualTransferredOrLentPropertyToPerson, .propertyOrSubstitutedPropertyIsPartnershipInterest] } = false'),
    ('cond_pt_96_1_8_neg_3', 'evalRuleItaPtCond rule_ITA_96_1_8 { facts := [.personWasSpecifiedMemberInFiscalPeriod, .propertyOrSubstitutedPropertyIsPartnershipInterest] } = false'),
    ('cond_pt_96_2_1_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_1 { facts := [.isLimitedPartnerInYear, .lossFromNonFarmingBusinessOrProperty] } = true'),
    ('cond_pt_96_2_1_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_1 { facts := [.isLimitedPartnerInYear] } = false'),
    ('cond_pt_96_2_1_neg_2', 'evalRuleItaPtCond rule_ITA_96_2_1 { facts := [.lossFromNonFarmingBusinessOrProperty] } = false'),
    ('cond_pt_96_2_1_neg_3', 'evalRuleItaPtCond rule_ITA_96_2_1 { facts := [.isLimitedPartnerInYear, .lossFromNonFarmingBusinessOrProperty, .taxpayerIsPartnership] } = false'),
    ('cond_pt_96_2_1_f_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_1_F { facts := [.isLimitedPartnerInYear, .lossFromNonFarmingBusinessOrProperty, .taxpayerIsPartnership] } = true'),
    ('cond_pt_96_2_1_f_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_1_F { facts := [.isLimitedPartnerInYear, .lossFromNonFarmingBusinessOrProperty] } = false'),
    ('cond_pt_96_2_1_f_neg_2', 'evalRuleItaPtCond rule_ITA_96_2_1_F { facts := [.isLimitedPartnerInYear, .taxpayerIsPartnership] } = false'),
    ('cond_pt_96_2_1_f_neg_3', 'evalRuleItaPtCond rule_ITA_96_2_1_F { facts := [.lossFromNonFarmingBusinessOrProperty, .taxpayerIsPartnership] } = false'),
    ('cond_pt_96_2_11_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_11 { dateYmd := 20180227 } = true'),
    ('cond_pt_96_2_11_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_11 { dateYmd := 20180226 } = false'),
    ('cond_pt_96_2_2_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_2 { facts := [.isLimitedPartnerAtParticularTime] } = true'),
    ('cond_pt_96_2_2_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_2 {} = false'),
    ('cond_pt_96_2_3_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_3 { facts := [.acquiredInterestFromNonPartnershipTransferor] } = true'),
    ('cond_pt_96_2_3_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_3 {} = false'),
    ('cond_pt_96_2_4_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter, .dispositionArrangementToAvoidS96_2_4] } = true'),
    ('cond_pt_96_2_4_pos_2', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter, .entitledToS96_2_2dBenefit] } = true'),
    ('cond_pt_96_2_4_pos_3', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter, .existenceReasonLimitingLiabilityNotEffectiveBusiness] } = true'),
    ('cond_pt_96_2_4_pos_4', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter, .liabilityLimitedByGoverningLaw] } = true'),
    ('cond_pt_96_2_4_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter] } = false'),
    ('cond_pt_96_2_4_neg_2', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.dispositionArrangementToAvoidS96_2_4] } = false'),
    ('cond_pt_96_2_4_neg_3', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter, .isExemptPartnershipInterestS96_2_5, .liabilityLimitedByGoverningLaw] } = false'),
    ('cond_pt_96_2_4_neg_4', 'evalRuleItaPtCond rule_ITA_96_2_4 { facts := [.appliesAtTimeOrWithin3YearsAfter, .liabilityLimitedByGoverningLaw, .llpShieldOnlyForOthersFault] } = false'),
    ('cond_pt_96_2_5_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_5 { facts := [.activeBusinessOrRentalSinceBefore19860226] } = true'),
    ('cond_pt_96_2_5_pos_2', 'evalRuleItaPtCond rule_ITA_96_2_5 { facts := [.isPrescribedPartnershipInterest] } = true'),
    ('cond_pt_96_2_5_pos_3', 'evalRuleItaPtCond rule_ITA_96_2_5 { facts := [.activeBusinessOrRentalSinceBefore19860226, .meetsS96_2_5SafeHarbourAToC, .substantialPost19860225CapitalOrDebtIncrease] } = true'),
    ('cond_pt_96_2_5_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_5 {} = false'),
    ('cond_pt_96_2_5_neg_2', 'evalRuleItaPtCond rule_ITA_96_2_5 { facts := [.activeBusinessOrRentalSinceBefore19860226, .substantialPost19860225CapitalOrDebtIncrease] } = false'),
    ('cond_pt_96_2_6_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_6 { facts := [.amountOwingRepaid, .partOfSeriesOfLoansAndRepayments] } = true'),
    ('cond_pt_96_2_6_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_6 { facts := [.amountOwingRepaid] } = false'),
    ('cond_pt_96_2_6_neg_2', 'evalRuleItaPtCond rule_ITA_96_2_6 { facts := [.partOfSeriesOfLoansAndRepayments] } = false'),
    ('cond_pt_96_2_7_pos_1', 'evalRuleItaPtCond rule_ITA_96_2_7 { facts := [.partOfSeriesOfLoansAndRepayments, .partnershipOrNonArmsLengthMakesLoanOrRepaysCapital, .taxpayerContributedCapitalToPartnership] } = true'),
    ('cond_pt_96_2_7_neg_1', 'evalRuleItaPtCond rule_ITA_96_2_7 { facts := [.partOfSeriesOfLoansAndRepayments, .partnershipOrNonArmsLengthMakesLoanOrRepaysCapital] } = false'),
    ('cond_pt_96_2_7_neg_2', 'evalRuleItaPtCond rule_ITA_96_2_7 { facts := [.partOfSeriesOfLoansAndRepayments, .taxpayerContributedCapitalToPartnership] } = false'),
    ('cond_pt_96_2_7_neg_3', 'evalRuleItaPtCond rule_ITA_96_2_7 { facts := [.partnershipOrNonArmsLengthMakesLoanOrRepaysCapital, .taxpayerContributedCapitalToPartnership] } = false'),
    ('cond_pt_96_3_pos_1', 'evalRuleItaPtCond rule_ITA_96_3 { facts := [.executedOnBehalfOfAllFiscalPeriodMembers, .isEnumeratedPartnershipElectionS96_3, .taxpayerHasAuthorityToActForPartnership, .taxpayerIsPartner] } = true'),
    ('cond_pt_96_3_neg_1', 'evalRuleItaPtCond rule_ITA_96_3 { facts := [.executedOnBehalfOfAllFiscalPeriodMembers, .isEnumeratedPartnershipElectionS96_3, .taxpayerHasAuthorityToActForPartnership] } = false'),
    ('cond_pt_96_3_neg_2', 'evalRuleItaPtCond rule_ITA_96_3 { facts := [.executedOnBehalfOfAllFiscalPeriodMembers, .isEnumeratedPartnershipElectionS96_3, .taxpayerIsPartner] } = false'),
    ('cond_pt_96_3_neg_3', 'evalRuleItaPtCond rule_ITA_96_3 { facts := [.executedOnBehalfOfAllFiscalPeriodMembers, .taxpayerHasAuthorityToActForPartnership, .taxpayerIsPartner] } = false'),
    ('cond_pt_96_3_neg_4', 'evalRuleItaPtCond rule_ITA_96_3 { facts := [.isEnumeratedPartnershipElectionS96_3, .taxpayerHasAuthorityToActForPartnership, .taxpayerIsPartner] } = false'),
    ('cond_pt_96_4_pos_1', 'evalRuleItaPtCond rule_ITA_96_4 { facts := [.isS97_2OrS98_3Election] } = true'),
    ('cond_pt_96_4_neg_1', 'evalRuleItaPtCond rule_ITA_96_4 {} = false'),
    ('cond_pt_96_5_pos_1', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.isS97_2OrS98_3Election, .madeInPrescribedForm, .penaltyEstimatePaidWhenMade], dateYmd := 19740507, months := 36 } = true'),
    ('cond_pt_96_5_neg_1', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.isS97_2OrS98_3Election, .madeInPrescribedForm], dateYmd := 19740507, months := 36 } = false'),
    ('cond_pt_96_5_neg_2', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.isS97_2OrS98_3Election, .penaltyEstimatePaidWhenMade], dateYmd := 19740507, months := 36 } = false'),
    ('cond_pt_96_5_neg_3', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.madeInPrescribedForm, .penaltyEstimatePaidWhenMade], dateYmd := 19740507, months := 36 } = false'),
    ('cond_pt_96_5_neg_4', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.isS97_2OrS98_3Election, .madeInPrescribedForm, .penaltyEstimatePaidWhenMade], dateYmd := 19740506, months := 36 } = false'),
    ('cond_pt_96_5_neg_5', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.isS97_2OrS98_3Election, .madeInPrescribedForm, .penaltyEstimatePaidWhenMade], dateYmd := 19740507, months := 37 } = false'),
    ('cond_pt_96_5_neg_6', 'evalRuleItaPtCond rule_ITA_96_5 { facts := [.isS97_2OrS98_3Election, .madeByS96_4Deadline, .madeInPrescribedForm, .penaltyEstimatePaidWhenMade], dateYmd := 19740507, months := 36 } = false'),
    ('cond_pt_96_5_1_pos_1', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.isAmendmentOfS97_2Election, .madeInPrescribedForm, .ministerConsidersJustAndEquitable, .penaltyEstimatePaidWhenMade], months := 37 } = true'),
    ('cond_pt_96_5_1_pos_2', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.isS97_2OrS98_3Election, .madeInPrescribedForm, .ministerConsidersJustAndEquitable, .penaltyEstimatePaidWhenMade], months := 37 } = true'),
    ('cond_pt_96_5_1_neg_1', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.isAmendmentOfS97_2Election, .madeInPrescribedForm, .ministerConsidersJustAndEquitable], months := 37 } = false'),
    ('cond_pt_96_5_1_neg_2', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.isAmendmentOfS97_2Election, .madeInPrescribedForm, .penaltyEstimatePaidWhenMade], months := 37 } = false'),
    ('cond_pt_96_5_1_neg_3', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.isAmendmentOfS97_2Election, .ministerConsidersJustAndEquitable, .penaltyEstimatePaidWhenMade], months := 37 } = false'),
    ('cond_pt_96_5_1_neg_4', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.madeInPrescribedForm, .ministerConsidersJustAndEquitable, .penaltyEstimatePaidWhenMade], months := 37 } = false'),
    ('cond_pt_96_5_1_neg_5', 'evalRuleItaPtCond rule_ITA_96_5_1 { facts := [.isS97_2OrS98_3Election, .madeInPrescribedForm, .ministerConsidersJustAndEquitable, .penaltyEstimatePaidWhenMade], months := 36 } = false'),
    ('cond_pt_96_6_a_pos_1', 'evalRuleItaPtCond rule_ITA_96_6_A { facts := [.isLateOrAmendedS97_2ElectionUnderS96_5Or5_1] } = true'),
    ('cond_pt_96_6_a_neg_1', 'evalRuleItaPtCond rule_ITA_96_6_A {} = false'),
    ('cond_pt_96_6_b_pos_1', 'evalRuleItaPtCond rule_ITA_96_6_B { facts := [.isLateS98_3ElectionUnderS96_5Or5_1] } = true'),
    ('cond_pt_96_6_b_neg_1', 'evalRuleItaPtCond rule_ITA_96_6_B {} = false'),
    ('cond_pt_96_7_min_pos_1', 'evalRuleItaPtCond rule_ITA_96_7_MIN { facts := [.isLateOrAmendedS97_2ElectionUnderS96_5Or5_1] } = true'),
    ('cond_pt_96_7_min_pos_2', 'evalRuleItaPtCond rule_ITA_96_7_MIN { facts := [.isLateS98_3ElectionUnderS96_5Or5_1] } = true'),
    ('cond_pt_96_7_min_neg_1', 'evalRuleItaPtCond rule_ITA_96_7_MIN {} = false'),
    ('cond_pt_96_7_pay_pos_1', 'evalRuleItaPtCond rule_ITA_96_7_PAY { facts := [.penaltyAssessedUnderS96_7] } = true'),
    ('cond_pt_96_7_pay_neg_1', 'evalRuleItaPtCond rule_ITA_96_7_PAY {} = false'),
    ('cond_pt_96_8_pos_1', 'evalRuleItaPtCond rule_ITA_96_8 { facts := [.canadianResidentBecomesPartnerOrMemberBecomesResident, .noMemberResidentInCanadaImmediatelyBefore] } = true'),
    ('cond_pt_96_8_neg_1', 'evalRuleItaPtCond rule_ITA_96_8 { facts := [.canadianResidentBecomesPartnerOrMemberBecomesResident] } = false'),
    ('cond_pt_96_8_neg_2', 'evalRuleItaPtCond rule_ITA_96_8 { facts := [.noMemberResidentInCanadaImmediatelyBefore] } = false'),
    ('cond_pt_96_9_pos_1', 'evalRuleItaPtCond rule_ITA_96_9 { facts := [.mainReasonPartnerResidentInCanadaIsAvoidS96_8] } = true'),
    ('cond_pt_96_9_pos_2', 'evalRuleItaPtCond rule_ITA_96_9 { facts := [.upperTierPartnershipIsMemberOfLowerTierPartnership] } = true'),
    ('cond_pt_96_9_neg_1', 'evalRuleItaPtCond rule_ITA_96_9 {} = false'),
    ('cond_pt_97_1_pos_1', 'evalRuleItaPtCond rule_ITA_97_1 { facts := [.transferorIsPartnerImmediatelyAfter], year := 1972 } = true'),
    ('cond_pt_97_1_neg_1', 'evalRuleItaPtCond rule_ITA_97_1 { year := 1972 } = false'),
    ('cond_pt_97_1_neg_2', 'evalRuleItaPtCond rule_ITA_97_1 { facts := [.transferorIsPartnerImmediatelyAfter], year := 1971 } = false'),
    ('cond_pt_97_2_pos_1', 'evalRuleItaPtCond rule_ITA_97_2 { facts := [.allMembersJointlyElectTimelyS96_4, .isCanadianPartnershipImmediatelyAfter, .isCapitalOrResourcePropertyOrInventory, .transferorIsPartnerImmediatelyAfter] } = true'),
    ('cond_pt_97_2_neg_1', 'evalRuleItaPtCond rule_ITA_97_2 { facts := [.allMembersJointlyElectTimelyS96_4, .isCanadianPartnershipImmediatelyAfter, .isCapitalOrResourcePropertyOrInventory] } = false'),
    ('cond_pt_97_2_neg_2', 'evalRuleItaPtCond rule_ITA_97_2 { facts := [.allMembersJointlyElectTimelyS96_4, .isCanadianPartnershipImmediatelyAfter, .transferorIsPartnerImmediatelyAfter] } = false'),
    ('cond_pt_97_2_neg_3', 'evalRuleItaPtCond rule_ITA_97_2 { facts := [.allMembersJointlyElectTimelyS96_4, .isCapitalOrResourcePropertyOrInventory, .transferorIsPartnerImmediatelyAfter] } = false'),
    ('cond_pt_97_2_neg_4', 'evalRuleItaPtCond rule_ITA_97_2 { facts := [.isCanadianPartnershipImmediatelyAfter, .isCapitalOrResourcePropertyOrInventory, .transferorIsPartnerImmediatelyAfter] } = false'),
    ('cond_pt_97_2_neg_5', 'evalRuleItaPtCond rule_ITA_97_2 { facts := [.allMembersJointlyElectTimelyS96_4, .isCanadianPartnershipImmediatelyAfter, .isCapitalOrResourcePropertyOrInventory, .isExcludedS10_1EligibleDerivative, .transferorIsPartnerImmediatelyAfter] } = false'),
    ('cond_pt_97_2_b1_pos_1', 'evalRuleItaPtCond rule_ITA_97_2_B1 { facts := [.validS97_2ElectionApplies] } = true'),
    ('cond_pt_97_2_b1_neg_1', 'evalRuleItaPtCond rule_ITA_97_2_B1 {} = false'),
    ('cond_pt_97_2_b2_pos_1', 'evalRuleItaPtCond rule_ITA_97_2_B2 { facts := [.validS97_2ElectionApplies] } = true'),
    ('cond_pt_97_2_b2_neg_1', 'evalRuleItaPtCond rule_ITA_97_2_B2 {} = false'),
    ('cond_pt_97_3_pos_1', 'evalRuleItaPtCond rule_ITA_97_3 { facts := [.dispositionAfterSubsidiaryControlAcquisition, .propertyIs88_1dClauseAToCOrHoldingPartnership, .seriesIncludesControlAcqWindUpAnd88_1dBump, .subsidiaryIsOrHoldsInterestInTaxpayer] } = true'),
    ('cond_pt_97_3_neg_1', 'evalRuleItaPtCond rule_ITA_97_3 { facts := [.dispositionAfterSubsidiaryControlAcquisition, .propertyIs88_1dClauseAToCOrHoldingPartnership, .seriesIncludesControlAcqWindUpAnd88_1dBump] } = false'),
    ('cond_pt_97_3_neg_2', 'evalRuleItaPtCond rule_ITA_97_3 { facts := [.dispositionAfterSubsidiaryControlAcquisition, .propertyIs88_1dClauseAToCOrHoldingPartnership, .subsidiaryIsOrHoldsInterestInTaxpayer] } = false'),
    ('cond_pt_97_3_neg_3', 'evalRuleItaPtCond rule_ITA_97_3 { facts := [.dispositionAfterSubsidiaryControlAcquisition, .seriesIncludesControlAcqWindUpAnd88_1dBump, .subsidiaryIsOrHoldsInterestInTaxpayer] } = false'),
    ('cond_pt_97_3_neg_4', 'evalRuleItaPtCond rule_ITA_97_3 { facts := [.propertyIs88_1dClauseAToCOrHoldingPartnership, .seriesIncludesControlAcqWindUpAnd88_1dBump, .subsidiaryIsOrHoldsInterestInTaxpayer] } = false'),
    ('cond_pt_97_4_pos_1', 'evalRuleItaPtCond rule_ITA_97_4 { facts := [.capitalCostExceedsProceedsOfDisposition, .isDepreciableProperty, .validS97_2ElectionApplies] } = true'),
    ('cond_pt_97_4_neg_1', 'evalRuleItaPtCond rule_ITA_97_4 { facts := [.capitalCostExceedsProceedsOfDisposition, .isDepreciableProperty] } = false'),
    ('cond_pt_97_4_neg_2', 'evalRuleItaPtCond rule_ITA_97_4 { facts := [.capitalCostExceedsProceedsOfDisposition, .validS97_2ElectionApplies] } = false'),
    ('cond_pt_97_4_neg_3', 'evalRuleItaPtCond rule_ITA_97_4 { facts := [.isDepreciableProperty, .validS97_2ElectionApplies] } = false'),
    ('cond_pt_97_5_pos_1', 'evalRuleItaPtCond rule_ITA_97_5 { facts := [.capitalCostExceedsProceedsOfDisposition, .costIncludedInS8_1rOrSToolDeduction, .isDepreciableProperty, .transferorIsIndividual, .validS97_2ElectionApplies] } = true'),
    ('cond_pt_97_5_neg_1', 'evalRuleItaPtCond rule_ITA_97_5 { facts := [.capitalCostExceedsProceedsOfDisposition, .costIncludedInS8_1rOrSToolDeduction, .isDepreciableProperty, .transferorIsIndividual] } = false'),
    ('cond_pt_97_5_neg_2', 'evalRuleItaPtCond rule_ITA_97_5 { facts := [.capitalCostExceedsProceedsOfDisposition, .costIncludedInS8_1rOrSToolDeduction, .isDepreciableProperty, .validS97_2ElectionApplies] } = false'),
    ('cond_pt_97_5_neg_3', 'evalRuleItaPtCond rule_ITA_97_5 { facts := [.capitalCostExceedsProceedsOfDisposition, .costIncludedInS8_1rOrSToolDeduction, .transferorIsIndividual, .validS97_2ElectionApplies] } = false'),
    ('cond_pt_97_5_neg_4', 'evalRuleItaPtCond rule_ITA_97_5 { facts := [.capitalCostExceedsProceedsOfDisposition, .isDepreciableProperty, .transferorIsIndividual, .validS97_2ElectionApplies] } = false'),
    ('cond_pt_97_5_neg_5', 'evalRuleItaPtCond rule_ITA_97_5 { facts := [.costIncludedInS8_1rOrSToolDeduction, .isDepreciableProperty, .transferorIsIndividual, .validS97_2ElectionApplies] } = false'),
    ('cond_pt_98_1_pos_1', 'evalRuleItaPtCond rule_ITA_98_1 { facts := [.allPropertyNotYetDistributed, .partnershipWouldCeaseToExist], year := 1972 } = true'),
    ('cond_pt_98_1_neg_1', 'evalRuleItaPtCond rule_ITA_98_1 { facts := [.allPropertyNotYetDistributed], year := 1972 } = false'),
    ('cond_pt_98_1_neg_2', 'evalRuleItaPtCond rule_ITA_98_1 { facts := [.partnershipWouldCeaseToExist], year := 1972 } = false'),
    ('cond_pt_98_1_neg_3', 'evalRuleItaPtCond rule_ITA_98_1 { facts := [.allPropertyNotYetDistributed, .partnershipWouldCeaseToExist], year := 1971 } = false'),
    ('cond_pt_98_1_c_pos_1', 'evalRuleItaPtCond rule_ITA_98_1_C { facts := [.atEndOfPartnershipFiscalPeriod, .partnershipContinuedUnderS98_1, .s53_2DeductionsExceedCostPlusS53_1Additions] } = true'),
    ('cond_pt_98_1_c_neg_1', 'evalRuleItaPtCond rule_ITA_98_1_C { facts := [.atEndOfPartnershipFiscalPeriod, .partnershipContinuedUnderS98_1] } = false'),
    ('cond_pt_98_1_c_neg_2', 'evalRuleItaPtCond rule_ITA_98_1_C { facts := [.atEndOfPartnershipFiscalPeriod, .s53_2DeductionsExceedCostPlusS53_1Additions] } = false'),
    ('cond_pt_98_1_c_neg_3', 'evalRuleItaPtCond rule_ITA_98_1_C { facts := [.partnershipContinuedUnderS98_1, .s53_2DeductionsExceedCostPlusS53_1Additions] } = false'),
    ('cond_pt_98_2_pos_1', 'evalRuleItaPtCond rule_ITA_98_2 { facts := [.acquiringTaxpayerWasPartnerImmediatelyBefore], year := 1972 } = true'),
    ('cond_pt_98_2_neg_1', 'evalRuleItaPtCond rule_ITA_98_2 { year := 1972 } = false'),
    ('cond_pt_98_2_neg_2', 'evalRuleItaPtCond rule_ITA_98_2 { facts := [.acquiringTaxpayerWasPartnerImmediatelyBefore], year := 1971 } = false'),
    ('cond_pt_98_3_pos_1', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allMembersJointlyElectTimelyS96_4, .allPropertyDistributedToFormerMembersEqually, .canadianPartnershipCeasesToExist], year := 1972 } = true'),
    ('cond_pt_98_3_neg_1', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allMembersJointlyElectTimelyS96_4, .allPropertyDistributedToFormerMembersEqually], year := 1972 } = false'),
    ('cond_pt_98_3_neg_2', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allMembersJointlyElectTimelyS96_4, .canadianPartnershipCeasesToExist], year := 1972 } = false'),
    ('cond_pt_98_3_neg_3', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allPropertyDistributedToFormerMembersEqually, .canadianPartnershipCeasesToExist], year := 1972 } = false'),
    ('cond_pt_98_3_neg_4', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allMembersJointlyElectTimelyS96_4, .allPropertyDistributedToFormerMembersEqually, .canadianPartnershipCeasesToExist], year := 1971 } = false'),
    ('cond_pt_98_3_neg_5', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allMembersJointlyElectTimelyS96_4, .allPropertyDistributedToFormerMembersEqually, .canadianPartnershipCeasesToExist, .s85_3Applies], year := 1972 } = false'),
    ('cond_pt_98_3_neg_6', 'evalRuleItaPtCond rule_ITA_98_3 { facts := [.allMembersJointlyElectTimelyS96_4, .allPropertyDistributedToFormerMembersEqually, .canadianPartnershipCeasesToExist, .s98_5Applies], year := 1972 } = false'),
    ('cond_pt_98_3_c_pos_1', 'evalRuleItaPtCond rule_ITA_98_3_C { facts := [.isNonDepreciableCapitalProperty, .s98_3RolloverApplies] } = true'),
    ('cond_pt_98_3_c_neg_1', 'evalRuleItaPtCond rule_ITA_98_3_C { facts := [.isNonDepreciableCapitalProperty] } = false'),
    ('cond_pt_98_3_c_neg_2', 'evalRuleItaPtCond rule_ITA_98_3_C { facts := [.s98_3RolloverApplies] } = false'),
    ('cond_pt_98_4_pos_1', 'evalRuleItaPtCond rule_ITA_98_4 { facts := [.s85_3Applies] } = true'),
    ('cond_pt_98_4_pos_2', 'evalRuleItaPtCond rule_ITA_98_4 { facts := [.s98_5Applies] } = true'),
    ('cond_pt_98_4_neg_1', 'evalRuleItaPtCond rule_ITA_98_4 {} = false'),
    ('cond_pt_98_5_pos_1', 'evalRuleItaPtCond rule_ITA_98_5 { facts := [.canadianPartnershipCeasesToExist, .proprietorContinuesUsingReceivedPartnershipProperty, .singleFormerMemberCarriesOnBusinessAlone], months := 3, year := 1972 } = true'),
    ('cond_pt_98_5_neg_1', 'evalRuleItaPtCond rule_ITA_98_5 { facts := [.canadianPartnershipCeasesToExist, .proprietorContinuesUsingReceivedPartnershipProperty], months := 3, year := 1972 } = false'),
    ('cond_pt_98_5_neg_2', 'evalRuleItaPtCond rule_ITA_98_5 { facts := [.canadianPartnershipCeasesToExist, .singleFormerMemberCarriesOnBusinessAlone], months := 3, year := 1972 } = false'),
    ('cond_pt_98_5_neg_3', 'evalRuleItaPtCond rule_ITA_98_5 { facts := [.proprietorContinuesUsingReceivedPartnershipProperty, .singleFormerMemberCarriesOnBusinessAlone], months := 3, year := 1972 } = false'),
    ('cond_pt_98_5_neg_4', 'evalRuleItaPtCond rule_ITA_98_5 { facts := [.canadianPartnershipCeasesToExist, .proprietorContinuesUsingReceivedPartnershipProperty, .singleFormerMemberCarriesOnBusinessAlone], months := 3, year := 1971 } = false'),
    ('cond_pt_98_5_neg_5', 'evalRuleItaPtCond rule_ITA_98_5 { facts := [.canadianPartnershipCeasesToExist, .proprietorContinuesUsingReceivedPartnershipProperty, .singleFormerMemberCarriesOnBusinessAlone], months := 4, year := 1972 } = false'),
    ('cond_pt_98_5_c_pos_1', 'evalRuleItaPtCond rule_ITA_98_5_C { facts := [.isNonDepreciableCapitalProperty, .s98_5RolloverApplies] } = true'),
    ('cond_pt_98_5_c_neg_1', 'evalRuleItaPtCond rule_ITA_98_5_C { facts := [.isNonDepreciableCapitalProperty] } = false'),
    ('cond_pt_98_5_c_neg_2', 'evalRuleItaPtCond rule_ITA_98_5_C { facts := [.s98_5RolloverApplies] } = false'),
    ('cond_pt_98_6_pos_1', 'evalRuleItaPtCond rule_ITA_98_6 { facts := [.allPropertyTransferredToSuccessorCanadianPartnership, .canadianPartnershipCeasesToExist, .newPartnershipOnlyHasPredecessorMembers], year := 1972 } = true'),
    ('cond_pt_98_6_neg_1', 'evalRuleItaPtCond rule_ITA_98_6 { facts := [.allPropertyTransferredToSuccessorCanadianPartnership, .canadianPartnershipCeasesToExist], year := 1972 } = false'),
    ('cond_pt_98_6_neg_2', 'evalRuleItaPtCond rule_ITA_98_6 { facts := [.allPropertyTransferredToSuccessorCanadianPartnership, .newPartnershipOnlyHasPredecessorMembers], year := 1972 } = false'),
    ('cond_pt_98_6_neg_3', 'evalRuleItaPtCond rule_ITA_98_6 { facts := [.canadianPartnershipCeasesToExist, .newPartnershipOnlyHasPredecessorMembers], year := 1972 } = false'),
    ('cond_pt_98_6_neg_4', 'evalRuleItaPtCond rule_ITA_98_6 { facts := [.allPropertyTransferredToSuccessorCanadianPartnership, .canadianPartnershipCeasesToExist, .newPartnershipOnlyHasPredecessorMembers], year := 1971 } = false'),
    ('cond_pt_98_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_98_1_1 { facts := [.isRightOtherThanS96_1_1IncomeShare, .taxpayerCeasedToBePartnerInFiscalPeriod], year := 1972 } = true'),
    ('cond_pt_98_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_98_1_1 { facts := [.isRightOtherThanS96_1_1IncomeShare], year := 1972 } = false'),
    ('cond_pt_98_1_1_neg_2', 'evalRuleItaPtCond rule_ITA_98_1_1 { facts := [.taxpayerCeasedToBePartnerInFiscalPeriod], year := 1972 } = false'),
    ('cond_pt_98_1_1_neg_3', 'evalRuleItaPtCond rule_ITA_98_1_1 { facts := [.isRightOtherThanS96_1_1IncomeShare, .taxpayerCeasedToBePartnerInFiscalPeriod], year := 1971 } = false'),
    ('cond_pt_98_1_1_c_pos_1', 'evalRuleItaPtCond rule_ITA_98_1_1_C { facts := [.atEndOfPartnershipFiscalPeriod, .holdsResidualInterestUnderS98_1] } = true'),
    ('cond_pt_98_1_1_c_neg_1', 'evalRuleItaPtCond rule_ITA_98_1_1_C { facts := [.atEndOfPartnershipFiscalPeriod] } = false'),
    ('cond_pt_98_1_1_c_neg_2', 'evalRuleItaPtCond rule_ITA_98_1_1_C { facts := [.holdsResidualInterestUnderS98_1] } = false'),
    ('cond_pt_98_1_2_pos_1', 'evalRuleItaPtCond rule_ITA_98_1_2 { facts := [.originalPartnershipCeasedOrWouldHaveButForS98_1, .otherPartnershipMembersAgreeToSatisfyRights, .taxpayerHeldS98_1_1aRightsAtTime] } = true'),
    ('cond_pt_98_1_2_neg_1', 'evalRuleItaPtCond rule_ITA_98_1_2 { facts := [.originalPartnershipCeasedOrWouldHaveButForS98_1, .otherPartnershipMembersAgreeToSatisfyRights] } = false'),
    ('cond_pt_98_1_2_neg_2', 'evalRuleItaPtCond rule_ITA_98_1_2 { facts := [.originalPartnershipCeasedOrWouldHaveButForS98_1, .taxpayerHeldS98_1_1aRightsAtTime] } = false'),
    ('cond_pt_98_1_2_neg_3', 'evalRuleItaPtCond rule_ITA_98_1_2 { facts := [.otherPartnershipMembersAgreeToSatisfyRights, .taxpayerHeldS98_1_1aRightsAtTime] } = false'),
    ('cond_pt_98_2_death_pos_1', 'evalRuleItaPtCond rule_ITA_98_2_DEATH { facts := [.acquisitionByVirtueOfIndividualDeath, .s98_1AppliedImmediatelyBeforeDeath] } = true'),
    ('cond_pt_98_2_death_neg_1', 'evalRuleItaPtCond rule_ITA_98_2_DEATH { facts := [.acquisitionByVirtueOfIndividualDeath] } = false'),
    ('cond_pt_98_2_death_neg_2', 'evalRuleItaPtCond rule_ITA_98_2_DEATH { facts := [.s98_1AppliedImmediatelyBeforeDeath] } = false'),
    ('cond_pt_99_1_pos_1', 'evalRuleItaPtCond rule_ITA_99_1 { facts := [.partnershipWouldCeaseToExist] } = true'),
    ('cond_pt_99_1_neg_1', 'evalRuleItaPtCond rule_ITA_99_1 {} = false'),
    ('cond_pt_99_2_pos_1', 'evalRuleItaPtCond rule_ITA_99_2 { facts := [.originalPartnershipCeasedOrWouldHaveButForS98_1, .taxpayerIsIndividual] } = true'),
    ('cond_pt_99_2_neg_1', 'evalRuleItaPtCond rule_ITA_99_2 { facts := [.originalPartnershipCeasedOrWouldHaveButForS98_1] } = false'),
    ('cond_pt_99_2_neg_2', 'evalRuleItaPtCond rule_ITA_99_2 { facts := [.taxpayerIsIndividual] } = false'),
    ('cond_pt_99_2_neg_3', 'evalRuleItaPtCond rule_ITA_99_2 { facts := [.originalPartnershipCeasedOrWouldHaveButForS98_1, .s249_1_4AppliesToPartnership, .taxpayerIsIndividual] } = false'),
    ('cond_pt_99_3_pos_1', 'evalRuleItaPtCond rule_ITA_99_3 { facts := [.isS99_2Election] } = true'),
    ('cond_pt_99_3_neg_1', 'evalRuleItaPtCond rule_ITA_99_3 {} = false'),
    ('cond_pt_99_3_neg_2', 'evalRuleItaPtCond rule_ITA_99_3 { facts := [.individualResidentInCanadaAtDeemedEnd, .isS99_2Election] } = false'),
    ('cond_pt_99_4_pos_1', 'evalRuleItaPtCond rule_ITA_99_4 { facts := [.individualElectsItarMultiFiscalPeriod, .isS99_2Election] } = true'),
    ('cond_pt_99_4_neg_1', 'evalRuleItaPtCond rule_ITA_99_4 { facts := [.individualElectsItarMultiFiscalPeriod] } = false'),
    ('cond_pt_99_4_neg_2', 'evalRuleItaPtCond rule_ITA_99_4 { facts := [.isS99_2Election] } = false'),
    ('cond_pt_100_1_pos_1', 'evalRuleItaPtCond rule_ITA_100_1 { facts := [.interestAcquiredByS100_1_1aToD, .taxpayerDisposesOfPartnershipInterest] } = true'),
    ('cond_pt_100_1_neg_1', 'evalRuleItaPtCond rule_ITA_100_1 { facts := [.interestAcquiredByS100_1_1aToD] } = false'),
    ('cond_pt_100_1_neg_2', 'evalRuleItaPtCond rule_ITA_100_1 { facts := [.taxpayerDisposesOfPartnershipInterest] } = false'),
    ('cond_pt_100_1_neg_3', 'evalRuleItaPtCond rule_ITA_100_1 { facts := [.interestAcquiredByS100_1_1aToD, .s100_1_2DeMinimisApplies, .taxpayerDisposesOfPartnershipInterest] } = false'),
    ('cond_pt_100_1_neg_4', 'evalRuleItaPtCond rule_ITA_100_1 { facts := [.interestAcquiredByS100_1_1aToD, .s100_1_3CanadianPeExceptionApplies, .taxpayerDisposesOfPartnershipInterest] } = false'),
    ('cond_pt_100_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_100_1_1 { facts := [.acquirerIsNonResident] } = true'),
    ('cond_pt_100_1_1_pos_2', 'evalRuleItaPtCond rule_ITA_100_1_1 { facts := [.acquirerIsS100_1_1cLookThroughPartnership] } = true'),
    ('cond_pt_100_1_1_pos_3', 'evalRuleItaPtCond rule_ITA_100_1_1 { facts := [.acquirerIsS100_1_1dLookThroughNonMftTrust] } = true'),
    ('cond_pt_100_1_1_pos_4', 'evalRuleItaPtCond rule_ITA_100_1_1 { facts := [.acquirerIsS149TaxExempt] } = true'),
    ('cond_pt_100_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_100_1_1 {} = false'),
    ('cond_pt_100_1_2_pos_1', 'evalRuleItaPtCond rule_ITA_100_1_2 { facts := [.acquirerIsS100_1_1cLookThroughPartnership], pct := 10 } = true'),
    ('cond_pt_100_1_2_pos_2', 'evalRuleItaPtCond rule_ITA_100_1_2 { facts := [.acquirerIsS100_1_1dLookThroughNonMftTrust], pct := 10 } = true'),
    ('cond_pt_100_1_2_neg_1', 'evalRuleItaPtCond rule_ITA_100_1_2 { pct := 10 } = false'),
    ('cond_pt_100_1_2_neg_2', 'evalRuleItaPtCond rule_ITA_100_1_2 { facts := [.acquirerIsS100_1_1dLookThroughNonMftTrust], pct := 11 } = false'),
    ('cond_pt_100_1_2_neg_3', 'evalRuleItaPtCond rule_ITA_100_1_2 { facts := [.acquirerIsDiscretionaryTrust, .acquirerIsS100_1_1dLookThroughNonMftTrust], pct := 10 } = false'),
    ('cond_pt_100_1_3_pos_1', 'evalRuleItaPtCond rule_ITA_100_1_3 { facts := [.acquirerIsNonResident, .propertyUsedInCanadianPeBeforeAndAfter], pct := 90 } = true'),
    ('cond_pt_100_1_3_neg_1', 'evalRuleItaPtCond rule_ITA_100_1_3 { facts := [.acquirerIsNonResident], pct := 90 } = false'),
    ('cond_pt_100_1_3_neg_2', 'evalRuleItaPtCond rule_ITA_100_1_3 { facts := [.propertyUsedInCanadianPeBeforeAndAfter], pct := 90 } = false'),
    ('cond_pt_100_1_3_neg_3', 'evalRuleItaPtCond rule_ITA_100_1_3 { facts := [.acquirerIsNonResident, .propertyUsedInCanadianPeBeforeAndAfter], pct := 89 } = false'),
    ('cond_pt_100_1_4_pos_1', 'evalRuleItaPtCond rule_ITA_100_1_4 { facts := [.purposeOfDilutionOrAlterationIsAvoidS100_1, .sameSeriesIncludesS100_1_1aToDAcquisitionOrAlteration] } = true'),
    ('cond_pt_100_1_4_neg_1', 'evalRuleItaPtCond rule_ITA_100_1_4 { facts := [.purposeOfDilutionOrAlterationIsAvoidS100_1] } = false'),
    ('cond_pt_100_1_4_neg_2', 'evalRuleItaPtCond rule_ITA_100_1_4 { facts := [.sameSeriesIncludesS100_1_1aToDAcquisitionOrAlteration] } = false'),
    ('cond_pt_100_1_5_pos_1', 'evalRuleItaPtCond rule_ITA_100_1_5 { facts := [.triggeredByS100_1_4] } = true'),
    ('cond_pt_100_1_5_neg_1', 'evalRuleItaPtCond rule_ITA_100_1_5 {} = false'),
    ('cond_pt_100_2_pos_1', 'evalRuleItaPtCond rule_ITA_100_2 { facts := [.taxpayerDisposesOfPartnershipInterest] } = true'),
    ('cond_pt_100_2_neg_1', 'evalRuleItaPtCond rule_ITA_100_2 {} = false'),
    ('cond_pt_100_2_1_pos_1', 'evalRuleItaPtCond rule_ITA_100_2_1 { facts := [.interestPassesToNewCorpOnAmalgamationOrMerger] } = true'),
    ('cond_pt_100_2_1_neg_1', 'evalRuleItaPtCond rule_ITA_100_2_1 {} = false'),
    ('cond_pt_100_2_1_neg_2', 'evalRuleItaPtCond rule_ITA_100_2_1 { facts := [.interestPassesToNewCorpOnAmalgamationOrMerger, .predecessorRelatedToNewCorp] } = false'),
    ('cond_pt_100_3_pos_1', 'evalRuleItaPtCond rule_ITA_100_3 { facts := [.acquisitionByVirtueOfIndividualDeath, .propertyWasPartnershipInterestBeforeDeath] } = true'),
    ('cond_pt_100_3_neg_1', 'evalRuleItaPtCond rule_ITA_100_3 { facts := [.acquisitionByVirtueOfIndividualDeath] } = false'),
    ('cond_pt_100_3_neg_2', 'evalRuleItaPtCond rule_ITA_100_3 { facts := [.propertyWasPartnershipInterestBeforeDeath] } = false'),
    ('cond_pt_100_3_neg_3', 'evalRuleItaPtCond rule_ITA_100_3 { facts := [.acquisitionByVirtueOfIndividualDeath, .propertyWasPartnershipInterestBeforeDeath, .s98_1AppliedImmediatelyBeforeDeath] } = false'),
    ('cond_pt_100_3_neg_4', 'evalRuleItaPtCond rule_ITA_100_3 { facts := [.acquisitionByVirtueOfIndividualDeath, .propertyWasPartnershipInterestBeforeDeath, .taxpayerIsOrBecomesPartner] } = false'),
    ('cond_pt_100_4_pos_1', 'evalRuleItaPtCond rule_ITA_100_4 { facts := [.partnershipHoldsCorporateShareDirectlyOrIndirectly, .taxpayerDisposesOfPartnershipInterest] } = true'),
    ('cond_pt_100_4_neg_1', 'evalRuleItaPtCond rule_ITA_100_4 { facts := [.partnershipHoldsCorporateShareDirectlyOrIndirectly] } = false'),
    ('cond_pt_100_4_neg_2', 'evalRuleItaPtCond rule_ITA_100_4 { facts := [.taxpayerDisposesOfPartnershipInterest] } = false'),
    ('cond_pt_100_5_pos_1', 'evalRuleItaPtCond rule_ITA_100_5 { facts := [.amountWouldBeS53_1eIvContribution, .paidPursuantToLegalObligation, .paymentMadeAfterPriorDispositionOrAcquisition, .previouslyDisposedInterestOrAcquiredS100_3Right] } = true'),
    ('cond_pt_100_5_neg_1', 'evalRuleItaPtCond rule_ITA_100_5 { facts := [.amountWouldBeS53_1eIvContribution, .paidPursuantToLegalObligation, .paymentMadeAfterPriorDispositionOrAcquisition] } = false'),
    ('cond_pt_100_5_neg_2', 'evalRuleItaPtCond rule_ITA_100_5 { facts := [.amountWouldBeS53_1eIvContribution, .paidPursuantToLegalObligation, .previouslyDisposedInterestOrAcquiredS100_3Right] } = false'),
    ('cond_pt_100_5_neg_3', 'evalRuleItaPtCond rule_ITA_100_5 { facts := [.amountWouldBeS53_1eIvContribution, .paymentMadeAfterPriorDispositionOrAcquisition, .previouslyDisposedInterestOrAcquiredS100_3Right] } = false'),
    ('cond_pt_100_5_neg_4', 'evalRuleItaPtCond rule_ITA_100_5 { facts := [.paidPursuantToLegalObligation, .paymentMadeAfterPriorDispositionOrAcquisition, .previouslyDisposedInterestOrAcquiredS100_3Right] } = false'),
    ('cond_pt_101_pos_1', 'evalRuleItaPtCond rule_ITA_101 { facts := [.lossNotDeductedInThatOrPrecedingYear, .lossNotDeductibleUnderS31, .partnerAtEndOfFarmlandDispositionYear, .withinS101cAndDCaps], year := 1972 } = true'),
    ('cond_pt_101_neg_1', 'evalRuleItaPtCond rule_ITA_101 { facts := [.lossNotDeductedInThatOrPrecedingYear, .lossNotDeductibleUnderS31, .partnerAtEndOfFarmlandDispositionYear], year := 1972 } = false'),
    ('cond_pt_101_neg_2', 'evalRuleItaPtCond rule_ITA_101 { facts := [.lossNotDeductedInThatOrPrecedingYear, .lossNotDeductibleUnderS31, .withinS101cAndDCaps], year := 1972 } = false'),
    ('cond_pt_101_neg_3', 'evalRuleItaPtCond rule_ITA_101 { facts := [.lossNotDeductedInThatOrPrecedingYear, .partnerAtEndOfFarmlandDispositionYear, .withinS101cAndDCaps], year := 1972 } = false'),
    ('cond_pt_101_neg_4', 'evalRuleItaPtCond rule_ITA_101 { facts := [.lossNotDeductibleUnderS31, .partnerAtEndOfFarmlandDispositionYear, .withinS101cAndDCaps], year := 1972 } = false'),
    ('cond_pt_101_neg_5', 'evalRuleItaPtCond rule_ITA_101 { facts := [.lossNotDeductedInThatOrPrecedingYear, .lossNotDeductibleUnderS31, .partnerAtEndOfFarmlandDispositionYear, .withinS101cAndDCaps], year := 1971 } = false'),
    ('cond_pt_103_1_pos_1', 'evalRuleItaPtCond rule_ITA_103_1 { facts := [.membersAgreedToShareInSpecifiedProportion, .principalReasonIsTaxReductionOrPostponement] } = true'),
    ('cond_pt_103_1_neg_1', 'evalRuleItaPtCond rule_ITA_103_1 { facts := [.membersAgreedToShareInSpecifiedProportion] } = false'),
    ('cond_pt_103_1_neg_2', 'evalRuleItaPtCond rule_ITA_103_1 { facts := [.principalReasonIsTaxReductionOrPostponement] } = false'),
    ('cond_pt_103_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_103_1_1 { facts := [.agreedShareIsNotReasonable, .nonArmsLengthPartnersAgreedToShare] } = true'),
    ('cond_pt_103_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_103_1_1 { facts := [.agreedShareIsNotReasonable] } = false'),
    ('cond_pt_103_1_1_neg_2', 'evalRuleItaPtCond rule_ITA_103_1_1 { facts := [.nonArmsLengthPartnersAgreedToShare] } = false'),
    ('cond_pt_104_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_1 { facts := [.trustOrEstateReferenceApplies] } = true'),
    ('cond_pt_104_1_pos_2', 'evalRuleItaPtCond rule_ITA_104_1 { facts := [.isBareTrustAgentForAllBeneficiaries, .isExceptionProvisionForBareTrust, .trustOrEstateReferenceApplies] } = true'),
    ('cond_pt_104_1_pos_3', 'evalRuleItaPtCond rule_ITA_104_1 { facts := [.isBareTrustAgentForAllBeneficiaries, .isS108_1ParaAToE1Trust, .trustOrEstateReferenceApplies] } = true'),
    ('cond_pt_104_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_1 {} = false'),
    ('cond_pt_104_1_neg_2', 'evalRuleItaPtCond rule_ITA_104_1 { facts := [.isBareTrustAgentForAllBeneficiaries, .trustOrEstateReferenceApplies] } = false'),
    ('cond_pt_104_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_1_1 { facts := [.beneficiallyInterestedSolelyViaS104_1_1aToE] } = true'),
    ('cond_pt_104_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_1_1 {} = false'),
    ('cond_pt_104_4_a_pos_1', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isAlterEgoTrustPost1999, .isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], ageYears := 65 } = true'),
    ('cond_pt_104_4_a_pos_2', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isJointSpousalOrClpTrustPost1999, .isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], ageYears := 65 } = true'),
    ('cond_pt_104_4_a_pos_3', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isPost1971SpousalOrClpTrust, .isTrustForS104_4], ageYears := 64 } = true'),
    ('cond_pt_104_4_a_pos_4', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isQualifyingPre1972SpousalTrust, .isTrustForS104_4], ageYears := 64 } = true'),
    ('cond_pt_104_4_a_neg_1', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isQualifyingPre1972SpousalTrust], ageYears := 64 } = false'),
    ('cond_pt_104_4_a_neg_2', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], ageYears := 65 } = false'),
    ('cond_pt_104_4_a_neg_3', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isQualifyingPre1972SpousalTrust, .isTrustForS104_4], ageYears := 64 } = false'),
    ('cond_pt_104_4_a_neg_4', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.electedOutOfAlterEgoInFirstReturn, .isAlterEgoTrustPost1999, .isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], ageYears := 65 } = false'),
    ('cond_pt_104_4_a_neg_5', 'evalRuleItaPtCond rule_ITA_104_4_A { facts := [.isAlterEgoTrustPost1999, .isJointSpousalOrClpTrustPost1999, .isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], ageYears := 64 } = false'),
    ('cond_pt_104_4_aa_pos_1', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isLiabilityFinancedCapitalDistToAvoidDeathTax, .isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], dateYmd := 19991217 } = true'),
    ('cond_pt_104_4_aa_pos_2', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isPreEmigrationS73_1TransferAndCeasedResidence, .isTrustForS104_4], dateYmd := 19991218 } = true'),
    ('cond_pt_104_4_aa_pos_3', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isS73Or107_4IndividualNoChangeBeneficialTransfer, .isTrustForS104_4], dateYmd := 19991217 } = true'),
    ('cond_pt_104_4_aa_neg_1', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isPreEmigrationS73_1TransferAndCeasedResidence], dateYmd := 19991218 } = false'),
    ('cond_pt_104_4_aa_neg_2', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4], dateYmd := 19991218 } = false'),
    ('cond_pt_104_4_aa_neg_3', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isS73Or107_4IndividualNoChangeBeneficialTransfer, .isTrustForS104_4], dateYmd := 19991217 } = false'),
    ('cond_pt_104_4_aa_neg_4', 'evalRuleItaPtCond rule_ITA_104_4_AA { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isPreEmigrationS73_1TransferAndCeasedResidence, .isTrustForS104_4], dateYmd := 19991217 } = false'),
    ('cond_pt_104_4_21yr_pos_1', 'evalRuleItaPtCond rule_ITA_104_4_21YR { facts := [.is21YearDeemedDispositionDay, .isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4] } = true'),
    ('cond_pt_104_4_21yr_neg_1', 'evalRuleItaPtCond rule_ITA_104_4_21YR { facts := [.is21YearDeemedDispositionDay, .isNonExemptNonDepreciableCapPropOrInventoryLand] } = false'),
    ('cond_pt_104_4_21yr_neg_2', 'evalRuleItaPtCond rule_ITA_104_4_21YR { facts := [.is21YearDeemedDispositionDay, .isTrustForS104_4] } = false'),
    ('cond_pt_104_4_21yr_neg_3', 'evalRuleItaPtCond rule_ITA_104_4_21YR { facts := [.isNonExemptNonDepreciableCapPropOrInventoryLand, .isTrustForS104_4] } = false'),
    ('cond_pt_104_5_pos_1', 'evalRuleItaPtCond rule_ITA_104_5 { facts := [.isNonExemptDepreciablePropertyOfTrust, .isS104_4DeemedDispositionDay] } = true'),
    ('cond_pt_104_5_neg_1', 'evalRuleItaPtCond rule_ITA_104_5 { facts := [.isNonExemptDepreciablePropertyOfTrust] } = false'),
    ('cond_pt_104_5_neg_2', 'evalRuleItaPtCond rule_ITA_104_5 { facts := [.isS104_4DeemedDispositionDay] } = false'),
    ('cond_pt_104_5_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_5_1 { facts := [.spouseOrClpDiesOnDay, .trustHoldsNisaFundNo2UnderS70_6_1b] } = true'),
    ('cond_pt_104_5_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_5_1 { facts := [.spouseOrClpDiesOnDay] } = false'),
    ('cond_pt_104_5_1_neg_2', 'evalRuleItaPtCond rule_ITA_104_5_1 { facts := [.trustHoldsNisaFundNo2UnderS70_6_1b] } = false'),
    ('cond_pt_104_5_2_pos_1', 'evalRuleItaPtCond rule_ITA_104_5_2 { facts := [.isS104_4DeemedDispositionDay, .trustOwnsNonExemptResourceProperty] } = true'),
    ('cond_pt_104_5_2_neg_1', 'evalRuleItaPtCond rule_ITA_104_5_2 { facts := [.isS104_4DeemedDispositionDay] } = false'),
    ('cond_pt_104_5_2_neg_2', 'evalRuleItaPtCond rule_ITA_104_5_2 { facts := [.trustOwnsNonExemptResourceProperty] } = false'),
    ('cond_pt_104_5_8_pos_1', 'evalRuleItaPtCond rule_ITA_104_5_8 { facts := [.qualifyingPropertyTransferredTrustToTrustUnder107_2Or107_4Or248_1f] } = true'),
    ('cond_pt_104_5_8_neg_1', 'evalRuleItaPtCond rule_ITA_104_5_8 {} = false'),
    ('cond_pt_104_5_8_neg_2', 'evalRuleItaPtCond rule_ITA_104_5_8 { facts := [.isExemptMatchingCategoryTrustTransferWhileAlive, .qualifyingPropertyTransferredTrustToTrustUnder107_2Or107_4Or248_1f] } = false'),
    ('cond_pt_104_6_spec_pos_1', 'evalRuleItaPtCond rule_ITA_104_6_SPEC { facts := [.isSpecializedTrustS104_6aToA4] } = true'),
    ('cond_pt_104_6_spec_neg_1', 'evalRuleItaPtCond rule_ITA_104_6_SPEC {} = false'),
    ('cond_pt_104_6_b_pos_1', 'evalRuleItaPtCond rule_ITA_104_6_B {} = true'),
    ('cond_pt_104_6_b_neg_1', 'evalRuleItaPtCond rule_ITA_104_6_B { facts := [.isSpecializedTrustS104_6aToA4] } = false'),
    ('cond_pt_104_7_pos_1', 'evalRuleItaPtCond rule_ITA_104_7 { facts := [.beneficiaryIsDesignatedBeneficiaryS210_3] } = true'),
    ('cond_pt_104_7_neg_1', 'evalRuleItaPtCond rule_ITA_104_7 {} = false'),
    ('cond_pt_104_7_neg_2', 'evalRuleItaPtCond rule_ITA_104_7 { facts := [.beneficiaryIsDesignatedBeneficiaryS210_3, .trustResidentInCanadaThroughoutYear] } = false'),
    ('cond_pt_104_7_01_pos_1', 'evalRuleItaPtCond rule_ITA_104_7_01 { facts := [.trustDeemedResidentUnderS94_3] } = true'),
    ('cond_pt_104_7_01_neg_1', 'evalRuleItaPtCond rule_ITA_104_7_01 {} = false'),
    ('cond_pt_104_7_01_treaty_pos_1', 'evalRuleItaPtCond rule_ITA_104_7_01_TREATY { facts := [.isPartXIIIAmountPayableToNonResidentBeneficiary, .treatyLimitationEstablishedToMinister, .trustDeemedResidentUnderS94_3] } = true'),
    ('cond_pt_104_7_01_treaty_neg_1', 'evalRuleItaPtCond rule_ITA_104_7_01_TREATY { facts := [.isPartXIIIAmountPayableToNonResidentBeneficiary, .treatyLimitationEstablishedToMinister] } = false'),
    ('cond_pt_104_7_01_treaty_neg_2', 'evalRuleItaPtCond rule_ITA_104_7_01_TREATY { facts := [.isPartXIIIAmountPayableToNonResidentBeneficiary, .trustDeemedResidentUnderS94_3] } = false'),
    ('cond_pt_104_7_01_treaty_neg_3', 'evalRuleItaPtCond rule_ITA_104_7_01_TREATY { facts := [.treatyLimitationEstablishedToMinister, .trustDeemedResidentUnderS94_3] } = false'),
    ('cond_pt_104_7_01_other_pos_1', 'evalRuleItaPtCond rule_ITA_104_7_01_OTHER { facts := [.isPartXIIIAmountPayableToNonResidentBeneficiary, .trustDeemedResidentUnderS94_3] } = true'),
    ('cond_pt_104_7_01_other_neg_1', 'evalRuleItaPtCond rule_ITA_104_7_01_OTHER { facts := [.isPartXIIIAmountPayableToNonResidentBeneficiary] } = false'),
    ('cond_pt_104_7_01_other_neg_2', 'evalRuleItaPtCond rule_ITA_104_7_01_OTHER { facts := [.trustDeemedResidentUnderS94_3] } = false'),
    ('cond_pt_104_7_01_other_neg_3', 'evalRuleItaPtCond rule_ITA_104_7_01_OTHER { facts := [.isPartXIIIAmountPayableToNonResidentBeneficiary, .treatyLimitationEstablishedToMinister, .trustDeemedResidentUnderS94_3] } = false'),
    ('cond_pt_104_7_02_pos_1', 'evalRuleItaPtCond rule_ITA_104_7_02 { facts := [.isEstateArisingOnIndividualDeath, .paymentIsGiftDeductedUnderS118_1] } = true'),
    ('cond_pt_104_7_02_neg_1', 'evalRuleItaPtCond rule_ITA_104_7_02 { facts := [.isEstateArisingOnIndividualDeath] } = false'),
    ('cond_pt_104_7_02_neg_2', 'evalRuleItaPtCond rule_ITA_104_7_02 { facts := [.paymentIsGiftDeductedUnderS118_1] } = false'),
    ('cond_pt_104_7_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_7_1 { facts := [.mainPurposePropertyPctExceedsIncomePct] } = true'),
    ('cond_pt_104_7_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_7_1 {} = false'),
    ('cond_pt_104_7_1_neg_2', 'evalRuleItaPtCond rule_ITA_104_7_1 { facts := [.isPersonalTrust, .mainPurposePropertyPctExceedsIncomePct] } = false'),
    ('cond_pt_104_7_2_pos_1', 'evalRuleItaPtCond rule_ITA_104_7_2 { facts := [.acquiredRightToTrustInterestOrProperty, .disposesRightNotByExerciseOrDisposesInterestOrProp, .mainPurposeOfAcquisitionAvoidS104_7_1] } = true'),
    ('cond_pt_104_7_2_neg_1', 'evalRuleItaPtCond rule_ITA_104_7_2 { facts := [.acquiredRightToTrustInterestOrProperty, .disposesRightNotByExerciseOrDisposesInterestOrProp] } = false'),
    ('cond_pt_104_7_2_neg_2', 'evalRuleItaPtCond rule_ITA_104_7_2 { facts := [.acquiredRightToTrustInterestOrProperty, .mainPurposeOfAcquisitionAvoidS104_7_1] } = false'),
    ('cond_pt_104_7_2_neg_3', 'evalRuleItaPtCond rule_ITA_104_7_2 { facts := [.disposesRightNotByExerciseOrDisposesInterestOrProp, .mainPurposeOfAcquisitionAvoidS104_7_1] } = false'),
    ('cond_pt_104_12_pos_1', 'evalRuleItaPtCond rule_ITA_104_12 { facts := [.hasS104_14PreferredBeneficiaryDesignations] } = true'),
    ('cond_pt_104_12_neg_1', 'evalRuleItaPtCond rule_ITA_104_12 {} = false'),
    ('cond_pt_104_13_pos_1', 'evalRuleItaPtCond rule_ITA_104_13 { facts := [.isEbpTrustEmployerBeneficiaryPaidInYear] } = true'),
    ('cond_pt_104_13_pos_2', 'evalRuleItaPtCond rule_ITA_104_13 { facts := [.isNonParaAS108_1TrustWithAmountPayable] } = true'),
    ('cond_pt_104_13_neg_1', 'evalRuleItaPtCond rule_ITA_104_13 {} = false'),
    ('cond_pt_104_13_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_13_1 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinS104_13_1Limit], amountCents := 0 } = true'),
    ('cond_pt_104_13_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_13_1 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear], amountCents := 0 } = false'),
    ('cond_pt_104_13_1_neg_2', 'evalRuleItaPtCond rule_ITA_104_13_1 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .withinS104_13_1Limit], amountCents := 0 } = false'),
    ('cond_pt_104_13_1_neg_3', 'evalRuleItaPtCond rule_ITA_104_13_1 { facts := [.designatedInTrustPartIReturn, .trustResidentInCanadaThroughoutYear, .withinS104_13_1Limit], amountCents := 0 } = false'),
    ('cond_pt_104_13_1_neg_4', 'evalRuleItaPtCond rule_ITA_104_13_1 { facts := [.trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinS104_13_1Limit], amountCents := 0 } = false'),
    ('cond_pt_104_13_1_neg_5', 'evalRuleItaPtCond rule_ITA_104_13_1 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinS104_13_1Limit], amountCents := 1 } = false'),
    ('cond_pt_104_13_2_pos_1', 'evalRuleItaPtCond rule_ITA_104_13_2 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinS104_13_2Limit], amountCents := 0 } = true'),
    ('cond_pt_104_13_2_neg_1', 'evalRuleItaPtCond rule_ITA_104_13_2 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear], amountCents := 0 } = false'),
    ('cond_pt_104_13_2_neg_2', 'evalRuleItaPtCond rule_ITA_104_13_2 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .withinS104_13_2Limit], amountCents := 0 } = false'),
    ('cond_pt_104_13_2_neg_3', 'evalRuleItaPtCond rule_ITA_104_13_2 { facts := [.designatedInTrustPartIReturn, .trustResidentInCanadaThroughoutYear, .withinS104_13_2Limit], amountCents := 0 } = false'),
    ('cond_pt_104_13_2_neg_4', 'evalRuleItaPtCond rule_ITA_104_13_2 { facts := [.trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinS104_13_2Limit], amountCents := 0 } = false'),
    ('cond_pt_104_13_2_neg_5', 'evalRuleItaPtCond rule_ITA_104_13_2 { facts := [.designatedInTrustPartIReturn, .trustNotExemptUnderS149_1ThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinS104_13_2Limit], amountCents := 1 } = false'),
    ('cond_pt_104_13_3_pos_1', 'evalRuleItaPtCond rule_ITA_104_13_3 { facts := [.isS104_13_1Or13_2Designation], amountCents := 1 } = true'),
    ('cond_pt_104_13_3_neg_1', 'evalRuleItaPtCond rule_ITA_104_13_3 { amountCents := 1 } = false'),
    ('cond_pt_104_13_3_neg_2', 'evalRuleItaPtCond rule_ITA_104_13_3 { facts := [.isS104_13_1Or13_2Designation], amountCents := 0 } = false'),
    ('cond_pt_104_13_4_pos_1', 'evalRuleItaPtCond rule_ITA_104_13_4 { facts := [.deathIsMeasuringDeathUnderS104_4aA1OrA4] } = true'),
    ('cond_pt_104_13_4_neg_1', 'evalRuleItaPtCond rule_ITA_104_13_4 {} = false'),
    ('cond_pt_104_14_pos_1', 'evalRuleItaPtCond rule_ITA_104_14 { facts := [.trustAndPreferredBeneficiaryJointlyElect, .withinS104_15AllocableAmount] } = true'),
    ('cond_pt_104_14_neg_1', 'evalRuleItaPtCond rule_ITA_104_14 { facts := [.trustAndPreferredBeneficiaryJointlyElect] } = false'),
    ('cond_pt_104_14_neg_2', 'evalRuleItaPtCond rule_ITA_104_14 { facts := [.withinS104_15AllocableAmount] } = false'),
    ('cond_pt_104_15_pos_1', 'evalRuleItaPtCond rule_ITA_104_15 { facts := [.preferredBeneficiaryIsMeasuringBeneficiary] } = true'),
    ('cond_pt_104_15_pos_2', 'evalRuleItaPtCond rule_ITA_104_15 { facts := [.isSpousalOrAlterEgoOrJointTrustWithMeasuringAlive, .preferredBeneficiaryIsMeasuringBeneficiary] } = true'),
    ('cond_pt_104_15_neg_1', 'evalRuleItaPtCond rule_ITA_104_15 { facts := [.isSpousalOrAlterEgoOrJointTrustWithMeasuringAlive] } = false'),
    ('cond_pt_104_15_neg_2', 'evalRuleItaPtCond rule_ITA_104_15 { facts := [.interestSolelyContingentOnCapitalBeneficiaryDeath, .preferredBeneficiaryIsMeasuringBeneficiary] } = false'),
    ('cond_pt_104_16_pos_1', 'evalRuleItaPtCond rule_ITA_104_16 { facts := [.amountBecamePayableToBeneficiaryInYear, .siftTrustHasNonDeductibleDistributionsAmount] } = true'),
    ('cond_pt_104_16_neg_1', 'evalRuleItaPtCond rule_ITA_104_16 { facts := [.amountBecamePayableToBeneficiaryInYear] } = false'),
    ('cond_pt_104_16_neg_2', 'evalRuleItaPtCond rule_ITA_104_16 { facts := [.siftTrustHasNonDeductibleDistributionsAmount] } = false'),
    ('cond_pt_104_18_pos_1', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.incomeNotPayableInYear, .rightVestedNonDiscretionarily, .trustResidentInCanadaThroughoutYear], ageYears := 20, survivalAgeYears := 40 } = true'),
    ('cond_pt_104_18_neg_1', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.incomeNotPayableInYear, .rightVestedNonDiscretionarily], ageYears := 20, survivalAgeYears := 40 } = false'),
    ('cond_pt_104_18_neg_2', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.incomeNotPayableInYear, .trustResidentInCanadaThroughoutYear], ageYears := 20, survivalAgeYears := 40 } = false'),
    ('cond_pt_104_18_neg_3', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.rightVestedNonDiscretionarily, .trustResidentInCanadaThroughoutYear], ageYears := 20, survivalAgeYears := 40 } = false'),
    ('cond_pt_104_18_neg_4', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.incomeNotPayableInYear, .rightVestedNonDiscretionarily, .trustResidentInCanadaThroughoutYear], ageYears := 21, survivalAgeYears := 40 } = false'),
    ('cond_pt_104_18_neg_5', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.incomeNotPayableInYear, .rightVestedNonDiscretionarily, .trustResidentInCanadaThroughoutYear], ageYears := 20, survivalAgeYears := 41 } = false'),
    ('cond_pt_104_18_neg_6', 'evalRuleItaPtCond rule_ITA_104_18 { facts := [.hasFutureConditionOtherThanSurvivalToMaxAge, .incomeNotPayableInYear, .rightVestedNonDiscretionarily, .trustResidentInCanadaThroughoutYear], ageYears := 20, survivalAgeYears := 40 } = false'),
    ('cond_pt_104_19_pos_1', 'evalRuleItaPtCond rule_ITA_104_19 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinTotalTaxableCanadianDividendsReceived] } = true'),
    ('cond_pt_104_19_neg_1', 'evalRuleItaPtCond rule_ITA_104_19 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear] } = false'),
    ('cond_pt_104_19_neg_2', 'evalRuleItaPtCond rule_ITA_104_19 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .withinTotalTaxableCanadianDividendsReceived] } = false'),
    ('cond_pt_104_19_neg_3', 'evalRuleItaPtCond rule_ITA_104_19 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .trustResidentInCanadaThroughoutYear, .withinTotalTaxableCanadianDividendsReceived] } = false'),
    ('cond_pt_104_19_neg_4', 'evalRuleItaPtCond rule_ITA_104_19 { facts := [.designatedInTrustPartIReturn, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinTotalTaxableCanadianDividendsReceived] } = false'),
    ('cond_pt_104_19_neg_5', 'evalRuleItaPtCond rule_ITA_104_19 { facts := [.reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinTotalTaxableCanadianDividendsReceived] } = false'),
    ('cond_pt_104_20_pos_1', 'evalRuleItaPtCond rule_ITA_104_20 { facts := [.amountBecamePayableToBeneficiaryInYear, .nonTaxableDividendFromCanadianCorp, .trustResidentInCanadaThroughoutYear] } = true'),
    ('cond_pt_104_20_neg_1', 'evalRuleItaPtCond rule_ITA_104_20 { facts := [.amountBecamePayableToBeneficiaryInYear, .nonTaxableDividendFromCanadianCorp] } = false'),
    ('cond_pt_104_20_neg_2', 'evalRuleItaPtCond rule_ITA_104_20 { facts := [.amountBecamePayableToBeneficiaryInYear, .trustResidentInCanadaThroughoutYear] } = false'),
    ('cond_pt_104_20_neg_3', 'evalRuleItaPtCond rule_ITA_104_20 { facts := [.nonTaxableDividendFromCanadianCorp, .trustResidentInCanadaThroughoutYear] } = false'),
    ('cond_pt_104_21_pos_1', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.beneficiaryResidentInCanada, .designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinNetTaxableCapitalGains] } = true'),
    ('cond_pt_104_21_pos_2', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustIsMutualFundTrustThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinNetTaxableCapitalGains] } = true'),
    ('cond_pt_104_21_neg_1', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustIsMutualFundTrustThroughoutYear, .trustResidentInCanadaThroughoutYear] } = false'),
    ('cond_pt_104_21_neg_2', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustIsMutualFundTrustThroughoutYear, .withinNetTaxableCapitalGains] } = false'),
    ('cond_pt_104_21_neg_3', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinNetTaxableCapitalGains] } = false'),
    ('cond_pt_104_21_neg_4', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .trustIsMutualFundTrustThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinNetTaxableCapitalGains] } = false'),
    ('cond_pt_104_21_neg_5', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.designatedInTrustPartIReturn, .taxpayerIsBeneficiaryInTrustYear, .trustIsMutualFundTrustThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinNetTaxableCapitalGains] } = false'),
    ('cond_pt_104_21_neg_6', 'evalRuleItaPtCond rule_ITA_104_21 { facts := [.reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustIsMutualFundTrustThroughoutYear, .trustResidentInCanadaThroughoutYear, .withinNetTaxableCapitalGains] } = false'),
    ('cond_pt_104_21_01_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_01 { facts := [.filedReturnFor19940222Year, .filedWithAmendedReturnAtSameTime, .solelyDueToS110_6_25To27ElectionOrRevocation] } = true'),
    ('cond_pt_104_21_01_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_01 { facts := [.filedReturnFor19940222Year, .filedWithAmendedReturnAtSameTime] } = false'),
    ('cond_pt_104_21_01_neg_2', 'evalRuleItaPtCond rule_ITA_104_21_01 { facts := [.filedReturnFor19940222Year, .solelyDueToS110_6_25To27ElectionOrRevocation] } = false'),
    ('cond_pt_104_21_01_neg_3', 'evalRuleItaPtCond rule_ITA_104_21_01 { facts := [.filedWithAmendedReturnAtSameTime, .solelyDueToS110_6_25To27ElectionOrRevocation] } = false'),
    ('cond_pt_104_21_02_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_02 { facts := [.makesAndFilesMatchingS104_21_2Action, .s104_21_01ActionAffectsS104_21_2] } = true'),
    ('cond_pt_104_21_02_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_02 { facts := [.makesAndFilesMatchingS104_21_2Action] } = false'),
    ('cond_pt_104_21_02_neg_2', 'evalRuleItaPtCond rule_ITA_104_21_02 { facts := [.s104_21_01ActionAffectsS104_21_2] } = false'),
    ('cond_pt_104_21_03_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_03 { facts := [.actionUnderS104_21Or21_2PerS104_21_01] } = true'),
    ('cond_pt_104_21_03_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_03 {} = false'),
    ('cond_pt_104_21_2_a_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_2_A { facts := [.isPersonalOrS7_2Trust, .trustDesignatesUnderS104_21] } = true'),
    ('cond_pt_104_21_2_a_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_2_A { facts := [.isPersonalOrS7_2Trust] } = false'),
    ('cond_pt_104_21_2_a_neg_2', 'evalRuleItaPtCond rule_ITA_104_21_2_A { facts := [.trustDesignatesUnderS104_21] } = false'),
    ('cond_pt_104_21_2_b_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_2_B { facts := [.isPersonalOrS7_2Trust, .trustDesignatesUnderS104_21] } = true'),
    ('cond_pt_104_21_2_b_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_2_B { facts := [.isPersonalOrS7_2Trust] } = false'),
    ('cond_pt_104_21_2_b_neg_2', 'evalRuleItaPtCond rule_ITA_104_21_2_B { facts := [.trustDesignatesUnderS104_21] } = false'),
    ('cond_pt_104_21_21_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_21 { facts := [.deemedQffpGainUnderS104_21_2bIiA, .trustCompliesWithS104_21_22], dateYmd := 20240625, year := 2024 } = true'),
    ('cond_pt_104_21_21_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_21 { facts := [.deemedQffpGainUnderS104_21_2bIiA], dateYmd := 20240625, year := 2024 } = false'),
    ('cond_pt_104_21_21_neg_2', 'evalRuleItaPtCond rule_ITA_104_21_21 { facts := [.trustCompliesWithS104_21_22], dateYmd := 20240625, year := 2024 } = false'),
    ('cond_pt_104_21_21_neg_3', 'evalRuleItaPtCond rule_ITA_104_21_21 { facts := [.deemedQffpGainUnderS104_21_2bIiA, .trustCompliesWithS104_21_22], dateYmd := 20240624, year := 2024 } = false'),
    ('cond_pt_104_21_21_neg_4', 'evalRuleItaPtCond rule_ITA_104_21_21 { facts := [.deemedQffpGainUnderS104_21_2bIiA, .trustCompliesWithS104_21_22], dateYmd := 20240625, year := 2025 } = false'),
    ('cond_pt_104_21_23_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_23 { facts := [.deemedQsbcGainUnderS104_21_2bIiB, .trustCompliesWithS104_21_24], dateYmd := 20240625, year := 2024 } = true'),
    ('cond_pt_104_21_23_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_23 { facts := [.deemedQsbcGainUnderS104_21_2bIiB], dateYmd := 20240625, year := 2024 } = false'),
    ('cond_pt_104_21_23_neg_2', 'evalRuleItaPtCond rule_ITA_104_21_23 { facts := [.trustCompliesWithS104_21_24], dateYmd := 20240625, year := 2024 } = false'),
    ('cond_pt_104_21_23_neg_3', 'evalRuleItaPtCond rule_ITA_104_21_23 { facts := [.deemedQsbcGainUnderS104_21_2bIiB, .trustCompliesWithS104_21_24], dateYmd := 20240624, year := 2024 } = false'),
    ('cond_pt_104_21_23_neg_4', 'evalRuleItaPtCond rule_ITA_104_21_23 { facts := [.deemedQsbcGainUnderS104_21_2bIiB, .trustCompliesWithS104_21_24], dateYmd := 20240625, year := 2025 } = false'),
    ('cond_pt_104_21_23_neg_5', 'evalRuleItaPtCond rule_ITA_104_21_23 { facts := [.deemedQsbcGainUnderS104_21_2bIiB, .excludedAlreadyInS104_21_21Qffp, .trustCompliesWithS104_21_24], dateYmd := 20240625, year := 2024 } = false'),
    ('cond_pt_104_21_3_pos_1', 'evalRuleItaPtCond rule_ITA_104_21_3 { facts := [.trustComputesNetTaxableCapitalGains] } = true'),
    ('cond_pt_104_21_3_neg_1', 'evalRuleItaPtCond rule_ITA_104_21_3 {} = false'),
    ('cond_pt_104_22_pos_1', 'evalRuleItaPtCond rule_ITA_104_22 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinTrustForeignSourceIncome] } = true'),
    ('cond_pt_104_22_neg_1', 'evalRuleItaPtCond rule_ITA_104_22 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear] } = false'),
    ('cond_pt_104_22_neg_2', 'evalRuleItaPtCond rule_ITA_104_22 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .withinTrustForeignSourceIncome] } = false'),
    ('cond_pt_104_22_neg_3', 'evalRuleItaPtCond rule_ITA_104_22 { facts := [.designatedInTrustPartIReturn, .reasonablyPartOfBeneficiaryTrustIncome, .trustResidentInCanadaThroughoutYear, .withinTrustForeignSourceIncome] } = false'),
    ('cond_pt_104_22_neg_4', 'evalRuleItaPtCond rule_ITA_104_22 { facts := [.designatedInTrustPartIReturn, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinTrustForeignSourceIncome] } = false'),
    ('cond_pt_104_22_neg_5', 'evalRuleItaPtCond rule_ITA_104_22 { facts := [.reasonablyPartOfBeneficiaryTrustIncome, .taxpayerIsBeneficiaryInTrustYear, .trustResidentInCanadaThroughoutYear, .withinTrustForeignSourceIncome] } = false'),
    ('cond_pt_104_22_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_22_1 { facts := [.beneficiaryHasS104_22ForeignSourceDesignation] } = true'),
    ('cond_pt_104_22_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_22_1 {} = false'),
    ('cond_pt_104_23_pos_1', 'evalRuleItaPtCond rule_ITA_104_23 { facts := [.trustIsGraduatedRateEstate] } = true'),
    ('cond_pt_104_23_neg_1', 'evalRuleItaPtCond rule_ITA_104_23 {} = false'),
    ('cond_pt_104_24_pos_1', 'evalRuleItaPtCond rule_ITA_104_24 { facts := [.amountPaidInYearToBeneficiary] } = true'),
    ('cond_pt_104_24_pos_2', 'evalRuleItaPtCond rule_ITA_104_24 { facts := [.beneficiaryEntitledToEnforcePaymentInYear] } = true'),
    ('cond_pt_104_24_neg_1', 'evalRuleItaPtCond rule_ITA_104_24 {} = false'),
    ('cond_pt_104_27_pos_1', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsChildOrGrandchild, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 17 } = true'),
    ('cond_pt_104_27_pos_2', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsInfirmDependantChildOrGrandchild, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 18 } = true'),
    ('cond_pt_104_27_pos_3', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsSpouseOrClp, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 18 } = true'),
    ('cond_pt_104_27_pos_4', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.benefitWouldBeS60jAmountForBeneficiary, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 18 } = true'),
    ('cond_pt_104_27_neg_1', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsChildOrGrandchild, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate], ageYears := 17 } = false'),
    ('cond_pt_104_27_neg_2', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsChildOrGrandchild, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustResidentInCanada], ageYears := 17 } = false'),
    ('cond_pt_104_27_neg_3', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsChildOrGrandchild, .designatedSolelyToThisBeneficiaryInReturn, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 17 } = false'),
    ('cond_pt_104_27_neg_4', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsChildOrGrandchild, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 17 } = false'),
    ('cond_pt_104_27_neg_5', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 17 } = false'),
    ('cond_pt_104_27_neg_6', 'evalRuleItaPtCond rule_ITA_104_27 { facts := [.beneficiaryIsChildOrGrandchild, .designatedSolelyToThisBeneficiaryInReturn, .greReceivesPensionOrForeignRetirementBenefit, .trustIsGraduatedRateEstate, .trustResidentInCanada], ageYears := 18 } = false'),
    ('cond_pt_104_27_1_pos_1', 'evalRuleItaPtCond rule_ITA_104_27_1 { facts := [.deceasedWasParticipatingEmployerEmployee, .greReceivesNonPeriodicDpspDeathLumpSum, .includedInTrustIncomeUnderS147_10AndDesignated, .trustIsGraduatedRateEstate, .trustResidentInCanada] } = true'),
    ('cond_pt_104_27_1_neg_1', 'evalRuleItaPtCond rule_ITA_104_27_1 { facts := [.deceasedWasParticipatingEmployerEmployee, .greReceivesNonPeriodicDpspDeathLumpSum, .includedInTrustIncomeUnderS147_10AndDesignated, .trustIsGraduatedRateEstate] } = false'),
    ('cond_pt_104_27_1_neg_2', 'evalRuleItaPtCond rule_ITA_104_27_1 { facts := [.deceasedWasParticipatingEmployerEmployee, .greReceivesNonPeriodicDpspDeathLumpSum, .includedInTrustIncomeUnderS147_10AndDesignated, .trustResidentInCanada] } = false'),
    ('cond_pt_104_27_1_neg_3', 'evalRuleItaPtCond rule_ITA_104_27_1 { facts := [.deceasedWasParticipatingEmployerEmployee, .greReceivesNonPeriodicDpspDeathLumpSum, .trustIsGraduatedRateEstate, .trustResidentInCanada] } = false'),
    ('cond_pt_104_27_1_neg_4', 'evalRuleItaPtCond rule_ITA_104_27_1 { facts := [.deceasedWasParticipatingEmployerEmployee, .includedInTrustIncomeUnderS147_10AndDesignated, .trustIsGraduatedRateEstate, .trustResidentInCanada] } = false'),
    ('cond_pt_104_27_1_neg_5', 'evalRuleItaPtCond rule_ITA_104_27_1 { facts := [.greReceivesNonPeriodicDpspDeathLumpSum, .includedInTrustIncomeUnderS147_10AndDesignated, .trustIsGraduatedRateEstate, .trustResidentInCanada] } = false'),
    ('cond_pt_104_28_pos_1', 'evalRuleItaPtCond rule_ITA_104_28 { facts := [.greReceivesDeathBenefitInRecognitionOfService, .trustIsGraduatedRateEstate] } = true'),
    ('cond_pt_104_28_neg_1', 'evalRuleItaPtCond rule_ITA_104_28 { facts := [.greReceivesDeathBenefitInRecognitionOfService] } = false'),
    ('cond_pt_104_28_neg_2', 'evalRuleItaPtCond rule_ITA_104_28 { facts := [.trustIsGraduatedRateEstate] } = false'),
    ('cond_pt_104_31_pos_1', 'evalRuleItaPtCond rule_ITA_104_31 { facts := [.amountDeemedPaidUnderS210_2_3] } = true'),
    ('cond_pt_104_31_neg_1', 'evalRuleItaPtCond rule_ITA_104_31 {} = false'),
    ('cond_pt_105_1_pos_1', 'evalRuleItaPtCond rule_ITA_105_1 { facts := [.receivedBenefitFromOrUnderTrust] } = true'),
    ('cond_pt_105_1_neg_1', 'evalRuleItaPtCond rule_ITA_105_1 {} = false'),
    ('cond_pt_105_1_neg_2', 'evalRuleItaPtCond rule_ITA_105_1 { facts := [.receivedBenefitFromOrUnderTrust, .valueDeductedUnderS53_2h] } = false'),
    ('cond_pt_105_1_neg_3', 'evalRuleItaPtCond rule_ITA_105_1 { facts := [.receivedBenefitFromOrUnderTrust, .valueOtherwiseRequiredInIncome] } = false'),
    ('cond_pt_105_2_pos_1', 'evalRuleItaPtCond rule_ITA_105_2 { facts := [.propertyRequiredMaintainedForBeneficiaryUse, .trustPaidOutOfIncomeForPropertyUpkeepOrTaxes] } = true'),
    ('cond_pt_105_2_neg_1', 'evalRuleItaPtCond rule_ITA_105_2 { facts := [.propertyRequiredMaintainedForBeneficiaryUse] } = false'),
    ('cond_pt_105_2_neg_2', 'evalRuleItaPtCond rule_ITA_105_2 { facts := [.trustPaidOutOfIncomeForPropertyUpkeepOrTaxes] } = false'),
    ('cond_pt_106_1_pos_1', 'evalRuleItaPtCond rule_ITA_106_1 { facts := [.incomeInterestAmountIncludedUnderS106_2Or104_13] } = true'),
    ('cond_pt_106_1_neg_1', 'evalRuleItaPtCond rule_ITA_106_1 {} = false'),
    ('cond_pt_106_1_neg_2', 'evalRuleItaPtCond rule_ITA_106_1 { facts := [.deductedUnderS112_1Or138_6, .incomeInterestAmountIncludedUnderS106_2Or104_13] } = false'),
    ('cond_pt_106_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_106_1_1 {} = true'),
    ('cond_pt_106_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_106_1_1 { facts := [.acquiredFromImmediatePriorBeneficiary] } = false'),
    ('cond_pt_106_1_1_neg_2', 'evalRuleItaPtCond rule_ITA_106_1_1 { facts := [.nonNilCostUnderS128_1_1cOr4c] } = false'),
    ('cond_pt_106_2_pos_1', 'evalRuleItaPtCond rule_ITA_106_2 { facts := [.taxpayerDisposesOfIncomeInterest] } = true'),
    ('cond_pt_106_2_neg_1', 'evalRuleItaPtCond rule_ITA_106_2 {} = false'),
    ('cond_pt_106_3_pos_1', 'evalRuleItaPtCond rule_ITA_106_3 { facts := [.inSatisfactionOfIncomeInterest, .trustDistributesPropertyToBeneficiary] } = true'),
    ('cond_pt_106_3_neg_1', 'evalRuleItaPtCond rule_ITA_106_3 { facts := [.inSatisfactionOfIncomeInterest] } = false'),
    ('cond_pt_106_3_neg_2', 'evalRuleItaPtCond rule_ITA_106_3 { facts := [.trustDistributesPropertyToBeneficiary] } = false'),
    ('cond_pt_107_1_a_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_A { facts := [.disposesOfCapitalInterestForGain, .interestEverAcquiredForConsideration, .isPersonalOrPrescribedTrust] } = true'),
    ('cond_pt_107_1_a_pos_2', 'evalRuleItaPtCond rule_ITA_107_1_A { facts := [.disposesOfCapitalInterestForGain, .isPersonalOrPrescribedTrust, .trustIsNonResidentAtDisposition] } = true'),
    ('cond_pt_107_1_a_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_A { facts := [.disposesOfCapitalInterestForGain] } = false'),
    ('cond_pt_107_1_a_neg_2', 'evalRuleItaPtCond rule_ITA_107_1_A { facts := [.isPersonalOrPrescribedTrust] } = false'),
    ('cond_pt_107_1_a_neg_3', 'evalRuleItaPtCond rule_ITA_107_1_A { facts := [.disposesOfCapitalInterestForGain, .interestEverAcquiredForConsideration, .isPersonalOrPrescribedTrust, .trustIsNonResidentAtDisposition] } = false'),
    ('cond_pt_107_1_c_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_C { facts := [.disposesOfCapitalInterest, .hasRelevantPriorS104_19Or20Dividends] } = true'),
    ('cond_pt_107_1_c_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_C { facts := [.disposesOfCapitalInterest] } = false'),
    ('cond_pt_107_1_c_neg_2', 'evalRuleItaPtCond rule_ITA_107_1_C { facts := [.hasRelevantPriorS104_19Or20Dividends] } = false'),
    ('cond_pt_107_1_c_neg_3', 'evalRuleItaPtCond rule_ITA_107_1_C { facts := [.disposesOfCapitalInterest, .hasRelevantPriorS104_19Or20Dividends, .taxpayerIsMutualFundTrust] } = false'),
    ('cond_pt_107_1_d_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_D { facts := [.disposesOfCapitalInterest, .hasRelevantPriorS104_19Or20Dividends, .taxpayerIsPartnership] } = true'),
    ('cond_pt_107_1_d_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_D { facts := [.disposesOfCapitalInterest, .hasRelevantPriorS104_19Or20Dividends] } = false'),
    ('cond_pt_107_1_d_neg_2', 'evalRuleItaPtCond rule_ITA_107_1_D { facts := [.disposesOfCapitalInterest, .taxpayerIsPartnership] } = false'),
    ('cond_pt_107_1_d_neg_3', 'evalRuleItaPtCond rule_ITA_107_1_D { facts := [.hasRelevantPriorS104_19Or20Dividends, .taxpayerIsPartnership] } = false'),
    ('cond_pt_107_1_d_neg_4', 'evalRuleItaPtCond rule_ITA_107_1_D { facts := [.disposesOfCapitalInterest, .hasRelevantPriorS104_19Or20Dividends, .partnerIsPartnershipOrMft, .taxpayerIsPartnership] } = false'),
    ('cond_pt_107_1_e_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_E {} = true'),
    ('cond_pt_107_1_e_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_E { facts := [.capitalInterestIsCapitalProperty] } = false'),
    ('cond_pt_107_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_1 { facts := [.isPersonalOrPrescribedTrust] } = true'),
    ('cond_pt_107_1_1_pos_2', 'evalRuleItaPtCond rule_ITA_107_1_1 { facts := [.elected1994S110_6_19OnInterestAndTrustDidNot, .isPersonalOrPrescribedTrust, .nonNilCostUnderPre1993S48Or111_4eOr128_1] } = true'),
    ('cond_pt_107_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_1 {} = false'),
    ('cond_pt_107_1_1_neg_2', 'evalRuleItaPtCond rule_ITA_107_1_1 { facts := [.acquiredFromImmediatePriorBeneficiary, .isPersonalOrPrescribedTrust] } = false'),
    ('cond_pt_107_1_1_neg_3', 'evalRuleItaPtCond rule_ITA_107_1_1 { facts := [.isPersonalOrPrescribedTrust, .nonNilCostUnderPre1993S48Or111_4eOr128_1] } = false'),
    ('cond_pt_107_1_2_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_2 { facts := [.s10InventoryValuationOfCapitalInterest] } = true'),
    ('cond_pt_107_1_2_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_2 {} = false'),
    ('cond_pt_107_2_pos_1', 'evalRuleItaPtCond rule_ITA_107_2 { facts := [.distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust, .trustDistributesPropertyToBeneficiary] } = true'),
    ('cond_pt_107_2_neg_1', 'evalRuleItaPtCond rule_ITA_107_2 { facts := [.distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust] } = false'),
    ('cond_pt_107_2_neg_2', 'evalRuleItaPtCond rule_ITA_107_2 { facts := [.distributionInSatisfactionOfCapitalInterest, .trustDistributesPropertyToBeneficiary] } = false'),
    ('cond_pt_107_2_neg_3', 'evalRuleItaPtCond rule_ITA_107_2 { facts := [.isPersonalOrPrescribedTrust, .trustDistributesPropertyToBeneficiary] } = false'),
    ('cond_pt_107_2_neg_4', 'evalRuleItaPtCond rule_ITA_107_2 { facts := [.distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust, .isSiftTrustWindUpEvent, .trustDistributesPropertyToBeneficiary] } = false'),
    ('cond_pt_107_2_b_cap_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_B_CAP { facts := [.isNonDepreciableCapitalProperty, .s107_2RolloverApplies] } = true'),
    ('cond_pt_107_2_b_cap_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_B_CAP { facts := [.isNonDepreciableCapitalProperty] } = false'),
    ('cond_pt_107_2_b_cap_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_B_CAP { facts := [.s107_2RolloverApplies] } = false'),
    ('cond_pt_107_2_b_oth_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_B_OTH { facts := [.s107_2RolloverApplies] } = true'),
    ('cond_pt_107_2_b_oth_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_B_OTH {} = false'),
    ('cond_pt_107_2_b_oth_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_B_OTH { facts := [.isNonDepreciableCapitalProperty, .s107_2RolloverApplies] } = false'),
    ('cond_pt_107_2_c_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_C { facts := [.s107_2RolloverApplies] } = true'),
    ('cond_pt_107_2_c_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_C {} = false'),
    ('cond_pt_107_2_001_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_001 { facts := [.distributionInSatisfactionOfCapitalInterest, .propertyIsCanadianPeBusinessCapPropOrInventory, .trustElectsInPrescribedFormS107_2_001] } = true'),
    ('cond_pt_107_2_001_pos_2', 'evalRuleItaPtCond rule_ITA_107_2_001 { facts := [.distributionInSatisfactionOfCapitalInterest, .propertyIsTaxableCanadianProperty, .trustElectsInPrescribedFormS107_2_001] } = true'),
    ('cond_pt_107_2_001_pos_3', 'evalRuleItaPtCond rule_ITA_107_2_001 { facts := [.distributionInSatisfactionOfCapitalInterest, .trustElectsInPrescribedFormS107_2_001, .trustResidentInCanada] } = true'),
    ('cond_pt_107_2_001_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_001 { facts := [.distributionInSatisfactionOfCapitalInterest, .propertyIsCanadianPeBusinessCapPropOrInventory] } = false'),
    ('cond_pt_107_2_001_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_001 { facts := [.distributionInSatisfactionOfCapitalInterest, .trustElectsInPrescribedFormS107_2_001] } = false'),
    ('cond_pt_107_2_001_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_001 { facts := [.propertyIsCanadianPeBusinessCapPropOrInventory, .trustElectsInPrescribedFormS107_2_001] } = false'),
    ('cond_pt_107_2_002_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_002 { facts := [.beneficiaryElectsInPrescribedFormS107_2_002, .trustIsNonResidentAtDisposition] } = true'),
    ('cond_pt_107_2_002_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_002 { facts := [.beneficiaryElectsInPrescribedFormS107_2_002] } = false'),
    ('cond_pt_107_2_002_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_002 { facts := [.trustIsNonResidentAtDisposition] } = false'),
    ('cond_pt_107_2_002_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_002 { facts := [.beneficiaryElectsInPrescribedFormS107_2_002, .propertyIsCanadianPeBusinessCapPropOrInventory, .trustIsNonResidentAtDisposition] } = false'),
    ('cond_pt_107_2_002_neg_4', 'evalRuleItaPtCond rule_ITA_107_2_002 { facts := [.beneficiaryElectsInPrescribedFormS107_2_002, .propertyIsTaxableCanadianProperty, .trustIsNonResidentAtDisposition] } = false'),
    ('cond_pt_107_2_01_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_01 { facts := [.qualifiesAsPersonalTrustPrincipalResidence, .s107_2RolloverApplies, .trustElectsInReturnS107_2_01] } = true'),
    ('cond_pt_107_2_01_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_01 { facts := [.qualifiesAsPersonalTrustPrincipalResidence, .s107_2RolloverApplies] } = false'),
    ('cond_pt_107_2_01_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_01 { facts := [.qualifiesAsPersonalTrustPrincipalResidence, .trustElectsInReturnS107_2_01] } = false'),
    ('cond_pt_107_2_01_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_01 { facts := [.s107_2RolloverApplies, .trustElectsInReturnS107_2_01] } = false'),
    ('cond_pt_107_2_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_1 { facts := [.distributionInSatisfactionOfCapitalInterest] } = true'),
    ('cond_pt_107_2_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_1 {} = false'),
    ('cond_pt_107_2_1_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_1 { facts := [.distributionInSatisfactionOfCapitalInterest, .s107_2RolloverApplies] } = false'),
    ('cond_pt_107_2_1_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_1 { facts := [.distributionInSatisfactionOfCapitalInterest, .s107_3_1Or88_1Or132_2Applies] } = false'),
    ('cond_pt_107_2_11_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_11 { facts := [.electsInPrescribedFormS107_2_11, .makesS107_2_1DistributionsInYear, .trustResidentInCanada] } = true'),
    ('cond_pt_107_2_11_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_11 { facts := [.electsInPrescribedFormS107_2_11, .makesS107_2_1DistributionsInYear] } = false'),
    ('cond_pt_107_2_11_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_11 { facts := [.electsInPrescribedFormS107_2_11, .trustResidentInCanada] } = false'),
    ('cond_pt_107_2_11_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_11 { facts := [.makesS107_2_1DistributionsInYear, .trustResidentInCanada] } = false'),
    ('cond_pt_107_2_11_neg_4', 'evalRuleItaPtCond rule_ITA_107_2_11 { facts := [.electsInPrescribedFormS107_2_11, .isCanadianDollarCashDistribution, .makesS107_2_1DistributionsInYear, .trustResidentInCanada] } = false'),
    ('cond_pt_107_2_12_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_12 { facts := [.beneficiaryProceedsDeterminedUnderS107_2_1e, .s107_2_11ElectionMadePost20001220Pre2003, .trustIsMutualFundTrustThroughoutYear] } = true'),
    ('cond_pt_107_2_12_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_12 { facts := [.beneficiaryProceedsDeterminedUnderS107_2_1e, .s107_2_11ElectionMadePost20001220Pre2003] } = false'),
    ('cond_pt_107_2_12_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_12 { facts := [.beneficiaryProceedsDeterminedUnderS107_2_1e, .trustIsMutualFundTrustThroughoutYear] } = false'),
    ('cond_pt_107_2_12_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_12 { facts := [.s107_2_11ElectionMadePost20001220Pre2003, .trustIsMutualFundTrustThroughoutYear] } = false'),
    ('cond_pt_107_2_2_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_2 { facts := [.fromS39_1FlowThroughEntityTrust, .timelyPrescribedElectionS107_2_2], year := 2004 } = true'),
    ('cond_pt_107_2_2_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_2 { facts := [.fromS39_1FlowThroughEntityTrust], year := 2004 } = false'),
    ('cond_pt_107_2_2_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_2 { facts := [.timelyPrescribedElectionS107_2_2], year := 2004 } = false'),
    ('cond_pt_107_2_2_neg_3', 'evalRuleItaPtCond rule_ITA_107_2_2 { facts := [.fromS39_1FlowThroughEntityTrust, .timelyPrescribedElectionS107_2_2], year := 2005 } = false'),
    ('cond_pt_107_2_2_neg_4', 'evalRuleItaPtCond rule_ITA_107_2_2 { facts := [.fromS39_1FlowThroughEntityTrust, .propertyIsMoney, .timelyPrescribedElectionS107_2_2], year := 2004 } = false'),
    ('cond_pt_107_3_pos_1', 'evalRuleItaPtCond rule_ITA_107_3 { facts := [.isSiftTrustWindUpEvent, .isSingleClassShareOfTaxableCanadianCorp], days := 61 } = true'),
    ('cond_pt_107_3_pos_2', 'evalRuleItaPtCond rule_ITA_107_3 { facts := [.isSiftTrustWindUpEvent, .isSingleClassShareOfTaxableCanadianCorp, .trustIsSiftWindUpEntity], days := 60 } = true'),
    ('cond_pt_107_3_neg_1', 'evalRuleItaPtCond rule_ITA_107_3 { facts := [.isSiftTrustWindUpEvent], days := 61 } = false'),
    ('cond_pt_107_3_neg_2', 'evalRuleItaPtCond rule_ITA_107_3 { facts := [.isSingleClassShareOfTaxableCanadianCorp], days := 61 } = false'),
    ('cond_pt_107_3_neg_3', 'evalRuleItaPtCond rule_ITA_107_3 { facts := [.isSiftTrustWindUpEvent, .isSingleClassShareOfTaxableCanadianCorp, .s88_1Applies], days := 61 } = false'),
    ('cond_pt_107_3_neg_4', 'evalRuleItaPtCond rule_ITA_107_3 { facts := [.isSiftTrustWindUpEvent, .isSingleClassShareOfTaxableCanadianCorp, .trustIsSiftWindUpEntity], days := 61 } = false'),
    ('cond_pt_107_3_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_3_1 { facts := [.triggeredByS107_3] } = true'),
    ('cond_pt_107_3_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_3_1 {} = false'),
    ('cond_pt_107_4_pos_1', 'evalRuleItaPtCond rule_ITA_107_4 { facts := [.distributionOnOrBeforeDeathReacquisitionOrCessation, .isPara104_4aTrust] } = true'),
    ('cond_pt_107_4_neg_1', 'evalRuleItaPtCond rule_ITA_107_4 { facts := [.distributionOnOrBeforeDeathReacquisitionOrCessation] } = false'),
    ('cond_pt_107_4_neg_2', 'evalRuleItaPtCond rule_ITA_107_4 { facts := [.isPara104_4aTrust] } = false'),
    ('cond_pt_107_4_neg_3', 'evalRuleItaPtCond rule_ITA_107_4 { facts := [.distributionOnOrBeforeDeathReacquisitionOrCessation, .isPara104_4aTrust, .recipientIsMeasuringBeneficiary] } = false'),
    ('cond_pt_107_4_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.contributorInExistenceAtDistribution, .distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust, .s75_2Or94_8_2AttributionAppliedWithoutFmvDisp] } = true'),
    ('cond_pt_107_4_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.contributorInExistenceAtDistribution, .distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust] } = false'),
    ('cond_pt_107_4_1_neg_2', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.contributorInExistenceAtDistribution, .distributionInSatisfactionOfCapitalInterest, .s75_2Or94_8_2AttributionAppliedWithoutFmvDisp] } = false'),
    ('cond_pt_107_4_1_neg_3', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.contributorInExistenceAtDistribution, .isPersonalOrPrescribedTrust, .s75_2Or94_8_2AttributionAppliedWithoutFmvDisp] } = false'),
    ('cond_pt_107_4_1_neg_4', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust, .s75_2Or94_8_2AttributionAppliedWithoutFmvDisp] } = false'),
    ('cond_pt_107_4_1_neg_5', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.contributorInExistenceAtDistribution, .distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust, .propertyIsExcludedProperty, .s75_2Or94_8_2AttributionAppliedWithoutFmvDisp] } = false'),
    ('cond_pt_107_4_1_neg_6', 'evalRuleItaPtCond rule_ITA_107_4_1 { facts := [.contributorInExistenceAtDistribution, .distributionInSatisfactionOfCapitalInterest, .isPersonalOrPrescribedTrust, .recipientIsContributorOrS73_1Eligible, .s75_2Or94_8_2AttributionAppliedWithoutFmvDisp] } = false'),
    ('cond_pt_107_4_2_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_2 { facts := [.isPersonalOrPrescribedTrust, .pre20021221S107_4QualifyingDispByCorpOrPartnership], dateYmd := 20021221 } = true'),
    ('cond_pt_107_4_2_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_2 { facts := [.isPersonalOrPrescribedTrust], dateYmd := 20021221 } = false'),
    ('cond_pt_107_4_2_neg_2', 'evalRuleItaPtCond rule_ITA_107_4_2 { facts := [.pre20021221S107_4QualifyingDispByCorpOrPartnership], dateYmd := 20021221 } = false'),
    ('cond_pt_107_4_2_neg_3', 'evalRuleItaPtCond rule_ITA_107_4_2 { facts := [.isPersonalOrPrescribedTrust, .pre20021221S107_4QualifyingDispByCorpOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_2_neg_4', 'evalRuleItaPtCond rule_ITA_107_4_2 { facts := [.beneficiaryIsThatCorpOrPartnership, .isPersonalOrPrescribedTrust, .pre20021221S107_4QualifyingDispByCorpOrPartnership], dateYmd := 20021221 } = false'),
    ('cond_pt_107_5_pos_1', 'evalRuleItaPtCond rule_ITA_107_5 { facts := [.distributionInSatisfactionOfCapitalInterest, .recipientIsNonResidentOrNonCanadianPartnership] } = true'),
    ('cond_pt_107_5_neg_1', 'evalRuleItaPtCond rule_ITA_107_5 { facts := [.distributionInSatisfactionOfCapitalInterest] } = false'),
    ('cond_pt_107_5_neg_2', 'evalRuleItaPtCond rule_ITA_107_5 { facts := [.recipientIsNonResidentOrNonCanadianPartnership] } = false'),
    ('cond_pt_107_5_neg_3', 'evalRuleItaPtCond rule_ITA_107_5 { facts := [.distributionInSatisfactionOfCapitalInterest, .isNroSharesOrS128_1_4bProperty, .recipientIsNonResidentOrNonCanadianPartnership] } = false'),
    ('cond_pt_107_5_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_5_1 { facts := [.s107_2DisappliedSolelyByS107_5OnTcp] } = true'),
    ('cond_pt_107_5_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_5_1 {} = false'),
    ('cond_pt_107_6_pos_1', 'evalRuleItaPtCond rule_ITA_107_6 { facts := [.lossAccruedWhileHeldByTrust, .neitherVendorNorAffiliatedHeldCapitalInterest, .vendorWouldOtherwiseHaveLoss] } = true'),
    ('cond_pt_107_6_pos_2', 'evalRuleItaPtCond rule_ITA_107_6 { facts := [.lossAccruedWhileHeldByTrust, .trustIsNonResidentAtDisposition, .vendorWouldOtherwiseHaveLoss] } = true'),
    ('cond_pt_107_6_neg_1', 'evalRuleItaPtCond rule_ITA_107_6 { facts := [.lossAccruedWhileHeldByTrust, .trustIsNonResidentAtDisposition] } = false'),
    ('cond_pt_107_6_neg_2', 'evalRuleItaPtCond rule_ITA_107_6 { facts := [.lossAccruedWhileHeldByTrust, .vendorWouldOtherwiseHaveLoss] } = false'),
    ('cond_pt_107_6_neg_3', 'evalRuleItaPtCond rule_ITA_107_6 { facts := [.trustIsNonResidentAtDisposition, .vendorWouldOtherwiseHaveLoss] } = false'),
    ('cond_pt_107_6_neg_4', 'evalRuleItaPtCond rule_ITA_107_6 { facts := [.lossAccruedWhileHeldByTrust, .propertyIsTaxableCanadianProperty, .trustIsNonResidentAtDisposition, .vendorWouldOtherwiseHaveLoss] } = false'),
    ('cond_pt_107_1_dist_pos_1', 'evalRuleItaPtCond rule_ITA_107_1_DIST { facts := [.isElhtEmployeeEbpOrParaA1Trust, .trustDistributesPropertyToBeneficiary] } = true'),
    ('cond_pt_107_1_dist_neg_1', 'evalRuleItaPtCond rule_ITA_107_1_DIST { facts := [.isElhtEmployeeEbpOrParaA1Trust] } = false'),
    ('cond_pt_107_1_dist_neg_2', 'evalRuleItaPtCond rule_ITA_107_1_DIST { facts := [.trustDistributesPropertyToBeneficiary] } = false'),
    ('cond_pt_107_2_rca_pos_1', 'evalRuleItaPtCond rule_ITA_107_2_RCA { facts := [.isRcaTrust, .trustDistributesPropertyToBeneficiary] } = true'),
    ('cond_pt_107_2_rca_neg_1', 'evalRuleItaPtCond rule_ITA_107_2_RCA { facts := [.isRcaTrust] } = false'),
    ('cond_pt_107_2_rca_neg_2', 'evalRuleItaPtCond rule_ITA_107_2_RCA { facts := [.trustDistributesPropertyToBeneficiary] } = false'),
    ('cond_pt_107_3_qet_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_1 { facts := [.isBeneficiaryUnderQet] } = true'),
    ('cond_pt_107_3_qet_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_1 {} = false'),
    ('cond_pt_107_3_qet_2_pos_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_2 { facts := [.propertyOfQetTransferredForInterest] } = true'),
    ('cond_pt_107_3_qet_2_neg_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_2 {} = false'),
    ('cond_pt_107_3_qet_3_pos_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_3 { facts := [.trustCeasesToBeQet] } = true'),
    ('cond_pt_107_3_qet_3_neg_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_3 {} = false'),
    ('cond_pt_107_3_qet_4_pos_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_4 { facts := [.trustIsQetDuringTaxationYear] } = true'),
    ('cond_pt_107_3_qet_4_neg_1', 'evalRuleItaPtCond rule_ITA_107_3_QET_4 {} = false'),
    ('cond_pt_107_4_qd_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = true'),
    ('cond_pt_107_4_qd_1_pos_2', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsIndividual, .transferorIsTrust], dateYmd := 20021221 } = true'),
    ('cond_pt_107_4_qd_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_2', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_3', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_4', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_5', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsIndividual], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_6', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsIndividual, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_7', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership, .transferorIsTrust], dateYmd := 20021221 } = false'),
    ('cond_pt_107_4_qd_1_neg_8', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .partOfProhibitedS107_4_1gSeries, .proceedsNotOtherwiseDetermined, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_9', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .prohibitedNonParaAE1ToParaAE1Transfer, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_10', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .prohibitedPost19991217Consideration, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_1_neg_11', 'evalRuleItaPtCond rule_ITA_107_4_QD_1 { facts := [.noChangeInBeneficialOwnership, .noOtherBeneficiaryRightS104_1_1, .proceedsNotOtherwiseDetermined, .s73_1AppliesOrWouldApply, .sameSpecialTrustTypeIfListedS107_4_1j, .transfereeTrustResidentInCanada, .transferorIsPersonOrPartnership], dateYmd := 20021220 } = false'),
    ('cond_pt_107_4_qd_2_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_2 { facts := [.isSameAnnuitantFhsaRrspRrifTransfer], days := 2 } = true'),
    ('cond_pt_107_4_qd_2_pos_2', 'evalRuleItaPtCond rule_ITA_107_4_QD_2 { facts := [.identicalBeneficiaryValuePerProperty, .noConsiderationForTrustSplit], days := 1 } = true'),
    ('cond_pt_107_4_qd_2_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_2 { facts := [.identicalBeneficiaryValuePerProperty], days := 1 } = false'),
    ('cond_pt_107_4_qd_2_neg_2', 'evalRuleItaPtCond rule_ITA_107_4_QD_2 { facts := [.noConsiderationForTrustSplit], days := 1 } = false'),
    ('cond_pt_107_4_qd_2_neg_3', 'evalRuleItaPtCond rule_ITA_107_4_QD_2 { facts := [.identicalBeneficiaryValuePerProperty, .noConsiderationForTrustSplit], days := 2 } = false'),
    ('cond_pt_107_4_qd_2_1_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_2_1 { facts := [.isPara107_4_2aTransferWithShareAndMoney, .substitutesForFractionalShareInterest, .valueNotExceedingFractionalShareFmv], amountCents := 20000 } = true'),
    ('cond_pt_107_4_qd_2_1_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_2_1 { facts := [.isPara107_4_2aTransferWithShareAndMoney, .substitutesForFractionalShareInterest], amountCents := 20000 } = false'),
    ('cond_pt_107_4_qd_2_1_neg_2', 'evalRuleItaPtCond rule_ITA_107_4_QD_2_1 { facts := [.isPara107_4_2aTransferWithShareAndMoney, .valueNotExceedingFractionalShareFmv], amountCents := 20000 } = false'),
    ('cond_pt_107_4_qd_2_1_neg_3', 'evalRuleItaPtCond rule_ITA_107_4_QD_2_1 { facts := [.substitutesForFractionalShareInterest, .valueNotExceedingFractionalShareFmv], amountCents := 20000 } = false'),
    ('cond_pt_107_4_qd_2_1_neg_4', 'evalRuleItaPtCond rule_ITA_107_4_QD_2_1 { facts := [.isPara107_4_2aTransferWithShareAndMoney, .substitutesForFractionalShareInterest, .valueNotExceedingFractionalShareFmv], amountCents := 20001 } = false'),
    ('cond_pt_107_4_qd_3_a_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_A { facts := [.isQualifyingDispositionS107_4_1] } = true'),
    ('cond_pt_107_4_qd_3_a_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_A {} = false'),
    ('cond_pt_107_4_qd_3_b_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_B { facts := [.isQualifyingDispositionS107_4_1] } = true'),
    ('cond_pt_107_4_qd_3_b_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_B {} = false'),
    ('cond_pt_107_4_qd_3_attr_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_ATTR { facts := [.isQualifyingDispositionS107_4_1] } = true'),
    ('cond_pt_107_4_qd_3_attr_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_ATTR {} = false'),
    ('cond_pt_107_4_qd_3_int_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_INT { facts := [.isQualifyingDispositionS107_4_1] } = true'),
    ('cond_pt_107_4_qd_3_int_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_3_INT {} = false'),
    ('cond_pt_107_4_qd_4_pos_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_4 { facts := [.capitalInterestVestedIndefeasibly] } = true'),
    ('cond_pt_107_4_qd_4_neg_1', 'evalRuleItaPtCond rule_ITA_107_4_QD_4 {} = false'),
    ('cond_pt_107_4_qd_4_neg_2', 'evalRuleItaPtCond rule_ITA_107_4_QD_4 { facts := [.capitalInterestVestedIndefeasibly, .interestsOrdinarilyDisposedAtNetAssetFmv] } = false'),
    ('cond_pt_107_4_qd_4_neg_3', 'evalRuleItaPtCond rule_ITA_107_4_QD_4 { facts := [.capitalInterestVestedIndefeasibly, .isS108_1ParaAToE1Trust] } = false'),
    ('cond_pt_108_1_accinc_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_ACCINC { facts := [.computingTrustAccumulatingIncome] } = true'),
    ('cond_pt_108_1_accinc_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_ACCINC {} = false'),
    ('cond_pt_108_1_ci_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_CI { facts := [.isBeneficiaryRightUnderTrust], year := 1999 } = true'),
    ('cond_pt_108_1_ci_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_CI { facts := [.isRightToEnforcePayment], year := 2000 } = true'),
    ('cond_pt_108_1_ci_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_CI { year := 2000 } = false'),
    ('cond_pt_108_1_ci_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_CI { facts := [.isRightToEnforcePayment], year := 1999 } = false'),
    ('cond_pt_108_1_ci_neg_3', 'evalRuleItaPtCond rule_ITA_108_1_CI { facts := [.acquiredPre2000AndDisposedPre200003, .isRightToEnforcePayment], year := 2000 } = false'),
    ('cond_pt_108_1_ci_neg_4', 'evalRuleItaPtCond rule_ITA_108_1_CI { facts := [.isIncomeInterestInTrust, .isRightToEnforcePayment], year := 2000 } = false'),
    ('cond_pt_108_1_ca_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_CA {} = true'),
    ('cond_pt_108_1_ca_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_CA { facts := [.forS107_3_1Or107_4OrForeignAffiliateTrust] } = false'),
    ('cond_pt_108_1_eo_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_EO { facts := [.assumedDebtApplicableToDistributedProperty, .distributionConditionalOnDebtAssumption] } = true'),
    ('cond_pt_108_1_eo_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_EO { facts := [.assumedDebtApplicableToDistributedProperty] } = false'),
    ('cond_pt_108_1_eo_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_EO { facts := [.distributionConditionalOnDebtAssumption] } = false'),
    ('cond_pt_108_1_etcg_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_ETCG { facts := [.computingEligibleTaxableCapitalGains] } = true'),
    ('cond_pt_108_1_etcg_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_ETCG {} = false'),
    ('cond_pt_108_1_excl_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_EXCL { facts := [.ownedByTrustAtEndOf2016AndDistributedAfter2016, .wouldQualifyAsPrincipalResidenceIgnoringIii1] } = true'),
    ('cond_pt_108_1_excl_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_EXCL { facts := [.ownedByTrustAtEndOf2016AndDistributedAfter2016] } = false'),
    ('cond_pt_108_1_excl_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_EXCL { facts := [.wouldQualifyAsPrincipalResidenceIgnoringIii1] } = false'),
    ('cond_pt_108_1_excl_neg_3', 'evalRuleItaPtCond rule_ITA_108_1_EXCL { facts := [.isEligiblePrTrustUnderS54c1Iii1Post2016, .ownedByTrustAtEndOf2016AndDistributedAfter2016, .wouldQualifyAsPrincipalResidenceIgnoringIii1] } = false'),
    ('cond_pt_108_1_ii_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_II { facts := [.isBeneficiaryRightToIncomeUnderPersonalTrust, .isPersonalTrust], year := 1999 } = true'),
    ('cond_pt_108_1_ii_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_II { facts := [.isPersonalTrust, .isRightToEnforcePayment], year := 2000 } = true'),
    ('cond_pt_108_1_ii_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_II { facts := [.isPersonalTrust], year := 2000 } = false'),
    ('cond_pt_108_1_ii_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_II { facts := [.isRightToEnforcePayment], year := 2000 } = false'),
    ('cond_pt_108_1_ii_neg_3', 'evalRuleItaPtCond rule_ITA_108_1_II { facts := [.isPersonalTrust, .isRightToEnforcePayment], year := 1999 } = false'),
    ('cond_pt_108_1_ii_neg_4', 'evalRuleItaPtCond rule_ITA_108_1_II { facts := [.acquiredPre2000AndDisposedPre200003, .isPersonalTrust, .isRightToEnforcePayment], year := 2000 } = false'),
    ('cond_pt_108_1_pre72_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_PRE72 { facts := [.createdByWillOfPre1972Decedent, .spouseExclusiveIncomeAndNoOtherUseThroughoutPeriod] } = true'),
    ('cond_pt_108_1_pre72_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_PRE72 { facts := [.createdInterVivosPre19710618, .spouseExclusiveIncomeAndNoOtherUseThroughoutPeriod] } = true'),
    ('cond_pt_108_1_pre72_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_PRE72 { facts := [.createdInterVivosPre19710618] } = false'),
    ('cond_pt_108_1_pre72_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_PRE72 { facts := [.spouseExclusiveIncomeAndNoOtherUseThroughoutPeriod] } = false'),
    ('cond_pt_108_1_pben_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.beneficiaryAtTrustYearEndResidentInCanada, .isDtcEligibleS118_3, .isSettlorOrQualifyingFamilyMember], ageYears := 17 } = true'),
    ('cond_pt_108_1_pben_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.beneficiaryAtTrustYearEndResidentInCanada, .isInfirmDependantS118_6, .isSettlorOrQualifyingFamilyMember, .pre104_14IncomeLeS118_1_1F], ageYears := 18 } = true'),
    ('cond_pt_108_1_pben_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.beneficiaryAtTrustYearEndResidentInCanada, .isDtcEligibleS118_3], ageYears := 17 } = false'),
    ('cond_pt_108_1_pben_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.isDtcEligibleS118_3, .isSettlorOrQualifyingFamilyMember], ageYears := 17 } = false'),
    ('cond_pt_108_1_pben_neg_3', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.beneficiaryAtTrustYearEndResidentInCanada, .isInfirmDependantS118_6, .isSettlorOrQualifyingFamilyMember], ageYears := 18 } = false'),
    ('cond_pt_108_1_pben_neg_4', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.beneficiaryAtTrustYearEndResidentInCanada, .isSettlorOrQualifyingFamilyMember, .pre104_14IncomeLeS118_1_1F], ageYears := 18 } = false'),
    ('cond_pt_108_1_pben_neg_5', 'evalRuleItaPtCond rule_ITA_108_1_PBEN { facts := [.beneficiaryAtTrustYearEndResidentInCanada, .isInfirmDependantS118_6, .isSettlorOrQualifyingFamilyMember, .pre104_14IncomeLeS118_1_1F], ageYears := 17 } = false'),
    ('cond_pt_108_1_set_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_SET { facts := [.isTestamentaryTrust] } = true'),
    ('cond_pt_108_1_set_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_SET { facts := [.jointSpouseClpCreatorsContributedMajorityFmv] } = true'),
    ('cond_pt_108_1_set_pos_3', 'evalRuleItaPtCond rule_ITA_108_1_SET { facts := [.soleCreatorContributedMajorityFmv] } = true'),
    ('cond_pt_108_1_set_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_SET {} = false'),
    ('cond_pt_108_1_tt_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_TT { facts := [.aroseOnAndAsConsequenceOfIndividualDeath] } = true'),
    ('cond_pt_108_1_tt_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_TT {} = false'),
    ('cond_pt_108_1_tt_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_TT { facts := [.aroseOnAndAsConsequenceOfIndividualDeath, .disqualifiedUnderS108_1TestamentaryTrustAToD] } = false'),
    ('cond_pt_108_1_trust_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_TRUST { facts := [.forS104_4To15OnlyContext, .forS104_4To15Or105To107Context, .isInterVivosOrTestamentaryTrust] } = true'),
    ('cond_pt_108_1_trust_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_TRUST { facts := [.isInterVivosOrTestamentaryTrust, .isS108_1ParaAToE1Trust, .isS108_1ParaFToHTrust] } = true'),
    ('cond_pt_108_1_trust_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_TRUST {} = false'),
    ('cond_pt_108_1_trust_neg_2', 'evalRuleItaPtCond rule_ITA_108_1_TRUST { facts := [.forS104_4To15OnlyContext, .isInterVivosOrTestamentaryTrust, .isS108_1ParaFToHTrust] } = false'),
    ('cond_pt_108_1_trust_neg_3', 'evalRuleItaPtCond rule_ITA_108_1_TRUST { facts := [.forS104_4To15Or105To107Context, .isInterVivosOrTestamentaryTrust, .isS108_1ParaAToE1Trust] } = false'),
    ('cond_pt_108_1_1_pos_1', 'evalRuleItaPtCond rule_ITA_108_1_1 { facts := [.isDeathYearTaxPaymentUnderS104_13_4bJointElection] } = true'),
    ('cond_pt_108_1_1_pos_2', 'evalRuleItaPtCond rule_ITA_108_1_1 { facts := [.isQualifyingRenovationExpenditureS118_04Or041Or122_92] } = true'),
    ('cond_pt_108_1_1_neg_1', 'evalRuleItaPtCond rule_ITA_108_1_1 {} = false'),
    ('cond_pt_108_2_pos_1', 'evalRuleItaPtCond rule_ITA_108_2 { facts := [.isInterVivosUnitTrust], pct := 95 } = true'),
    ('cond_pt_108_2_pos_2', 'evalRuleItaPtCond rule_ITA_108_2 { facts := [.isInterVivosUnitTrust, .isPre1994GrandfatheredRealEstateUnitTrust], pct := 94 } = true'),
    ('cond_pt_108_2_pos_3', 'evalRuleItaPtCond rule_ITA_108_2 { facts := [.isInterVivosUnitTrust, .passiveOrRealEstateUndertakingWithClosedEndTests, .trustResidentInCanadaThroughoutYear], pct := 94 } = true'),
    ('cond_pt_108_2_neg_1', 'evalRuleItaPtCond rule_ITA_108_2 { pct := 95 } = false'),
    ('cond_pt_108_2_neg_2', 'evalRuleItaPtCond rule_ITA_108_2 { facts := [.isInterVivosUnitTrust, .passiveOrRealEstateUndertakingWithClosedEndTests], pct := 94 } = false'),
    ('cond_pt_108_2_neg_3', 'evalRuleItaPtCond rule_ITA_108_2 { facts := [.isInterVivosUnitTrust, .trustResidentInCanadaThroughoutYear], pct := 94 } = false'),
    ('cond_pt_108_2_1_pos_1', 'evalRuleItaPtCond rule_ITA_108_2_1 { facts := [.isInterestRateHedgeOnS108_2bIiiDebt] } = true'),
    ('cond_pt_108_2_1_neg_1', 'evalRuleItaPtCond rule_ITA_108_2_1 {} = false'),
    ('cond_pt_108_3_pos_1', 'evalRuleItaPtCond rule_ITA_108_3 { facts := [.isTrustLawIncomeContext] } = true'),
    ('cond_pt_108_3_neg_1', 'evalRuleItaPtCond rule_ITA_108_3 {} = false'),
    ('cond_pt_108_4_pos_1', 'evalRuleItaPtCond rule_ITA_108_4 { facts := [.safeHarbourDeathDutiesOrTrustTaxes, .trustCreatedByTaxpayer] } = true'),
    ('cond_pt_108_4_pos_2', 'evalRuleItaPtCond rule_ITA_108_4 { facts := [.safeHarbourPrincipalResidenceOccupation, .trustCreatedByTaxpayer] } = true'),
    ('cond_pt_108_4_neg_1', 'evalRuleItaPtCond rule_ITA_108_4 { facts := [.safeHarbourPrincipalResidenceOccupation] } = false'),
    ('cond_pt_108_4_neg_2', 'evalRuleItaPtCond rule_ITA_108_4 { facts := [.trustCreatedByTaxpayer] } = false'),
    ('cond_pt_108_5_pos_1', 'evalRuleItaPtCond rule_ITA_108_5 { facts := [.beneficiaryIncomeInclusionOrTrustDeductionUnderPartI] } = true'),
    ('cond_pt_108_5_neg_1', 'evalRuleItaPtCond rule_ITA_108_5 {} = false'),
    ('cond_pt_108_6_pos_1', 'evalRuleItaPtCond rule_ITA_108_6 { facts := [.termsOfTrustVaried] } = true'),
    ('cond_pt_108_6_neg_1', 'evalRuleItaPtCond rule_ITA_108_6 {} = false'),
    ('cond_pt_108_7_pos_1', 'evalRuleItaPtCond rule_ITA_108_7 { facts := [.acquiredSolelyInSatisfactionOfEnforcePaymentRight] } = true'),
    ('cond_pt_108_7_pos_2', 'evalRuleItaPtCond rule_ITA_108_7 { facts := [.allPropertyTransferInterestsAcquiredByOneOrRelatedPersons] } = true'),
    ('cond_pt_108_7_neg_1', 'evalRuleItaPtCond rule_ITA_108_7 {} = false'),
]


def render(rules, labels, definition_ids, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Income Tax Act (I-3.3): rules block ita-partnerships-trusts, partnerships and trusts",
        "-- (ss. 96 to 103 and ss. 104 to 108; s. 104(2) is encoded in pilot-ita and extended here).",
        "-- Design Plan v2: prose conditions are kept in `conditions` as marked debt until lifted.",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 8192",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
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
        if r["formula"] is not None:
            lines.append(f"    formula := some ({render_expr(r['formula'])}),")
        else:
            lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        if r["id"] in ITA_PT_COND:
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    itaPtCond := some ({render_ita_pt_cond(ITA_PT_COND[r['id']])}) }}")
        else:
            lines.append(f"    defLinks := [{links}] }}")
        lines.append("")

    # Partition into four disjoint prefix groups so idsUnique checks stay fast
    # and well within CI runner memory limits.
    def part(rule_obj):
        rid = rule_obj["id"]
        if rid.startswith(("ITA-96-", "ITA-97-", "ITA-98-", "ITA-98.")):
            return 1
        if rid.startswith(("ITA-99-", "ITA-100-", "ITA-101", "ITA-102-", "ITA-103-")):
            return 2
        if rid.startswith("ITA-104-"):
            return 3
        assert rid.startswith(("ITA-105-", "ITA-106-", "ITA-107-", "ITA-107.", "ITA-108-")), rid
        return 4

    parts = [part(r) for r in rules]
    assert parts == sorted(parts), "rule order must follow the four parts"
    for n in (1, 2, 3, 4):
        members = [nm for nm, pn in zip(names, parts) if pn == n]
        lines.append(f"def rulesPart{n} : List Rule := [{', '.join(members)}]")
        lines.append("")
    lines.append("def rules : List Rule := rulesPart1 ++ rulesPart2 ++ rulesPart3 ++ rulesPart4")
    lines.append("")
    lines += [
        "def idHasPrefix (p : String) (r : Rule) : Bool := charsPrefixOf p.toList r.id.toList",
        "",
        "theorem ids_unique_part_1 : idsUnique rulesPart1 = true := by decide",
        "theorem ids_unique_part_2 : idsUnique rulesPart2 = true := by decide",
        "theorem ids_unique_part_3 : idsUnique rulesPart3 = true := by decide",
        "theorem ids_unique_part_4 : idsUnique rulesPart4 = true := by decide",
        "theorem ids_part_1_prefix : rulesPart1.all (fun r => idHasPrefix \"ITA-96-\" r || idHasPrefix \"ITA-97-\" r || idHasPrefix \"ITA-98-\" r || idHasPrefix \"ITA-98.\" r) = true := by decide",
        "theorem ids_part_2_prefix : rulesPart2.all (fun r => idHasPrefix \"ITA-99-\" r || idHasPrefix \"ITA-100-\" r || idHasPrefix \"ITA-101\" r || idHasPrefix \"ITA-102-\" r || idHasPrefix \"ITA-103-\" r) = true := by decide",
        "theorem ids_part_3_prefix : rulesPart3.all (fun r => idHasPrefix \"ITA-104-\" r) = true := by decide",
        "theorem ids_part_4_prefix : rulesPart4.all (fun r => idHasPrefix \"ITA-105-\" r || idHasPrefix \"ITA-106-\" r || idHasPrefix \"ITA-107-\" r || idHasPrefix \"ITA-107.\" r || idHasPrefix \"ITA-108-\" r) = true := by decide",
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
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    for name, stmt in INTERACTIONS:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append("theorem all_conditional_rules_lifted : rules.all (fun r => r.conditions.isEmpty || r.itaPtCond.isSome) = true := by decide")
    for name, stmt in ITA_PT_COND_THEOREMS:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines += ["", f"end {NAMESPACE}", ""]
    formula_names = [lean_name(r["id"]) for r in rules if r["formula"] is not None]
    if formula_names:
        lines.append("namespace CaLaw.Rules")
        lines.append(f"export {NAMESPACE} ({' '.join(formula_names)})")
        lines.append("end CaLaw.Rules")
        lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    cache = json.load(open(CACHE, encoding="utf-8"))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(r["id"]) for r in rules]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer for {CHAPTER}")
        if not (r["provision"] == r["section"] or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or r["quote"] not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            o["targetEncoded"] = (o["kind"] != "deeming" and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        if r["formula"] is not None:
            check_expr(r["formula"], r["id"], failures)
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    for rid, target, kind in COMBOS:
        if not any(r["id"] == rid and any(o["target"] == target and o["kind"] == kind for o in r["overrides"]) for r in rules):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")
    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, COMBOS, SLICE)
    for r in rules:
        if r["id"] in ITA_PT_COND:
            r["itaPtCond"] = ITA_PT_COND[r["id"]]
    with open(EXPORT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    typed = sum(1 for r in rules if r["formula"] is not None)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions, {typed} typed formulas), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {len(COMBOS)} combination theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
