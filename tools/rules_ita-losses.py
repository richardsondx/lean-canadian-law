#!/usr/bin/env python3
"""Rules layer block: Losses and carryovers (Income Tax Act, I-3.3:
ss. 111(1)-(5.5), 111(8), 111(9), 111(12), s. 111.1 Division C ordering,
s. 251.2(2)-(3) loss restriction events, and s. 256(7)-(8) deemed
acquisition / non-acquisition of control).

Block id: ita-losses (docs/rules-blocks.json). Claim issue #85.
Statement hash: stmt-0c79a26d.

Design Plan v2 (docs/design-plan.md) notice:
- Stage: logic-lifted (Lift claim issue #817).
- Typed predicates: all 19 conditional rules carry typed `LossCond`
  predicates over `LossCase` (0 conditional rules remaining as prose
  debt; the 8 unconditional definition rules carry `conditions: []` and
  `lossCond: none`).

Depends on: ita-capital-gains (ss. 38-55; PR #78 in review) and pilot-ita
(s. 38(a), s. 248(1)). Capital gains/losses and s. 38 inclusion fractions are
referenced as external dependencies/named gaps rather than duplicated here.

Named gaps (definitions and provisions outside this slice):
- ita-capital-gains / pilot-ita: s. 38 (inclusion rate, taxable capital gain,
  allowable capital loss, allowable business investment loss), ss. 39-55.
- External ITA provisions: s. 3(b)/(c), s. 13(24), s. 18.2(1) (EIFEL excess
  capacity / received capacity), s. 20(1)(a)/(l)/(p), s. 20(16), s. 26(2),
  s. 80 (debt forgiveness), s. 104(6)(a.4), ss. 110, 110.1, 110.2, 110.6,
  110.61, 110.62, 110.7, 112, 113(1), 114, 115(1), 138(6), 186(1)(c)/(d),
  248(1), 251(5)(b), 251.1, 257 (negative formula amounts deemed nil).
- Specialized sub-provisions of s. 111 and s. 251.2/256 not individually
  expanded: ss. 111(5.01), (5.2), (5.4), (6)-(7.5), (10)-(11), s. 111(8)
  definitions of restricted farm loss / limited partnership loss / pre-1986
  capital loss balance / restricted interest and financing expense,
  s. 251.2(1)/(4)-(7), and s. 256(7)(b)-(i) sub-rules (summarized in prose).

Run: python3 tools/rules_ita-losses.py
Then: lake build CaLaw
"""

import html
import json
import os
import re
import sys
from collections import Counter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_PATH = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "I-3.3.xml")
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "LossesCarryovers.lean")
JSON_OUT = os.path.join(ROOT, "results", "ita-losses-rules.json")


def E(kind, target, words, note=""):
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


def R(
    id,
    provision,
    section,
    kind,
    actor,
    statement,
    conditions,
    quote,
    overrides=(),
    formula=None,
    amounts=(),
    defLinks=(),
):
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
        "formula": formula,
        "amounts": [list(a) for a in amounts],
        "defLinks": list(defLinks),
    }


ITA_111_5_WORDS_A = (
    "no amount in respect of the taxpayer’s non-capital loss, "
    "restricted interest and financing expense or farm loss for a "
    "taxation year that ended before that time is deductible by "
    "the taxpayer for a taxation year that ends after that time"
)
ITA_111_5_WORDS_B = (
    "no amount in respect of the taxpayer’s non-capital loss or "
    "farm loss for a taxation year that ends after that time is "
    "deductible by the taxpayer for a taxation year that ended "
    "before that time"
)
ITA_111_5_EXPECTED_EXCEPTION_TARGETS = {
    ITA_111_5_WORDS_A: ["111(1)(a)", "111(1)(a.1)", "111(1)(d)"],
    ITA_111_5_WORDS_B: ["111(1)(a)", "111(1)(d)"],
}


DATA = [
    # =========================================================================
    # SECTION 111(1): LOSS CARRYOVER DEDUCTION PERMISSIONS
    # =========================================================================
    R(
        "ITA-111-1-A",
        "111(1)(a)",
        "111",
        "permission",
        "a taxpayer computing taxable income for a taxation year",
        "In computing taxable income for a taxation year, a taxpayer may "
        "deduct such portion as the taxpayer claims of non-capital losses "
        "for the 20 taxation years immediately preceding and the 3 taxation "
        "years immediately following the year (20-year carryforward, 3-year "
        "carryback).",
        [
            "Non-capital loss is from any of the 20 preceding or 3 following "
            "taxation years",
            "Subject to subsection 111(3) non-duplication and subsection "
            "111(5) loss restriction event limits",
        ],
        "non-capital losses for the 20 taxation years immediately preceding "
        "and the 3 taxation years immediately following the year;",
        amounts=[
            ["20 taxation years carryforward for non-capital losses", 20, 1],
            ["3 taxation years carryback for non-capital losses", 3, 1],
        ],
        defLinks=["ITA-111-8-NONCL"],
    ),
    R(
        "ITA-111-1-A-1",
        "111(1)(a.1)",
        "111",
        "permission",
        "a taxpayer claiming restricted interest and financing expenses",
        "In computing taxable income for a taxation year, a taxpayer may "
        "deduct restricted interest and financing expenses (EIFEL, s. 18.2 "
        "named gap) for preceding taxation years (indefinite carryforward), "
        "not exceeding the amount determined by the formula A + B, where A "
        "is excess capacity (reading s. 18.2(1) excess capacity with C = 0) "
        "and B is total received capacity for the year. The typed formula "
        "computes lesser(claim, excessCap + receivedCap).",
        [
            "Restricted interest and financing expenses are from preceding "
            "taxation years",
            "Deduction cannot exceed A + B (excess capacity + received "
            "capacity under s. 18.2(1))",
        ],
        "restricted interest and financing expenses for taxation years "
        "preceding the year, but no amount is deductible for the year in "
        "respect of restricted interest and financing expenses except to the "
        "extent of the amount determined by the formula A + B",
        formula={
            "lesser": [
                {"var": "claim"},
                {"add": [{"var": "excessCap"}, {"var": "receivedCap"}]},
            ]
        },
    ),
    R(
        "ITA-111-1-B",
        "111(1)(b)",
        "111",
        "permission",
        "a taxpayer claiming net capital losses",
        "In computing taxable income for a taxation year, a taxpayer may "
        "deduct net capital losses for taxation years preceding (indefinite "
        "carryforward) and the 3 taxation years immediately following the "
        "year (3-year carryback), subject to the subsection 111(1.1) "
        "deduction limit and subsection 111(4) loss restriction event bar.",
        [
            "Net capital loss is from any preceding taxation year or any of "
            "the 3 following taxation years",
            "Subject to subsection 111(1.1) limit and subsection 111(4) LRE "
            "bar",
        ],
        "net capital losses for taxation years preceding and the three "
        "taxation years immediately following the year;",
        amounts=[
            ["3 taxation years carryback for net capital losses", 3, 1]
        ],
        defLinks=["ITA-111-8-NCL"],
    ),
    R(
        "ITA-111-1-C",
        "111(1)(c)",
        "111",
        "permission",
        "a taxpayer claiming restricted farm losses",
        "In computing taxable income for a taxation year, a taxpayer may "
        "deduct restricted farm losses for the 20 preceding and 3 following "
        "taxation years, except that no amount is deductible in excess of "
        "the taxpayer's incomes for the year from all farming businesses "
        "carried on by the taxpayer. The typed formula computes "
        "lesser(claim, farmIncome).",
        [
            "Restricted farm loss is from any of the 20 preceding or 3 "
            "following taxation years",
            "Deduction is capped at the taxpayer's income for the year from "
            "all farming businesses",
        ],
        "restricted farm losses for the 20 taxation years immediately "
        "preceding and the 3 taxation years immediately following the year, "
        "but no amount is deductible for the year in respect of restricted "
        "farm losses except to the extent of the taxpayer’s incomes for the "
        "year from all farming businesses carried on by the taxpayer;",
        formula={"lesser": [{"var": "claim"}, {"var": "farmIncome"}]},
        amounts=[
            ["20 taxation years carryforward for restricted farm losses", 20, 1],
            ["3 taxation years carryback for restricted farm losses", 3, 1],
        ],
    ),
    R(
        "ITA-111-1-D",
        "111(1)(d)",
        "111",
        "permission",
        "a taxpayer claiming farm losses",
        "In computing taxable income for a taxation year, a taxpayer may "
        "deduct farm losses for the 20 taxation years immediately preceding "
        "and the 3 taxation years immediately following the year.",
        [
            "Farm loss is from any of the 20 preceding or 3 following "
            "taxation years",
            "Subject to subsection 111(3) non-duplication and subsection "
            "111(5) LRE limits",
        ],
        "farm losses for the 20 taxation years immediately preceding and the "
        "3 taxation years immediately following the year; and",
        amounts=[
            ["20 taxation years carryforward for farm losses", 20, 1],
            ["3 taxation years carryback for farm losses", 3, 1],
        ],
        defLinks=["ITA-111-8-FL"],
    ),
    R(
        "ITA-111-1-E",
        "111(1)(e)",
        "111",
        "permission",
        "a taxpayer claiming limited partnership losses",
        "In computing taxable income for a taxation year, a taxpayer may "
        "deduct limited partnership losses in respect of a partnership for "
        "preceding taxation years (indefinite carryforward), capped at the "
        "excess of the taxpayer's at-risk amount over specified deductions "
        "(carried in prose; at-risk amount under s. 96(2.2) is a named gap).",
        [
            "Limited partnership losses are from preceding taxation years",
            "Capped at net at-risk amount in respect of the partnership",
        ],
        "limited partnership losses in respect of a partnership for taxation "
        "years preceding the year, but no amount is deductible for the year",
    ),
    # =========================================================================
    # SECTION 111(1.1)-(3): NET CAPITAL LOSS CAP, DEATH, AND NON-DUPLICATION
    # =========================================================================
    R(
        "ITA-111-1-1",
        "111(1.1)",
        "111",
        "definition",
        "the Act",
        "Notwithstanding paragraph 111(1)(b), the amount deductible under "
        "paragraph 111(1)(b) for a taxation year is the total of: (a) the "
        "lesser of paragraph 3(b) net taxable capital gains and the "
        "inclusion-rate-adjusted claimed net capital losses (A x B/C using "
        "s. 38 fractions for claim year B and loss year C; variable "
        "denominator C carried in prose); (b) for an individual, the least "
        "of $2,000, the pre-1986 capital loss balance, and the amount, if "
        "any, by which the amount claimed under paragraph 111(1)(b) in "
        "respect of the taxpayer's net capital losses for the particular "
        "year exceeds the total of the amounts in respect of those losses "
        "that, using the formula in subparagraph 111(1.1)(a)(ii), would be "
        "required to be claimed under paragraph 111(1)(b) for that year "
        "to produce the amount determined under paragraph 111(1.1)(a); and "
        "(c) any reasonable Ministerial "
        "adjustment. Section 3(b) and s. 38 fractions are named gaps "
        "(ita-capital-gains / pilot-ita).",
        [],
        "Notwithstanding paragraph 111(1)(b), the amount that may be deducted "
        "under that paragraph in computing a taxpayer’s taxable income for a "
        "particular taxation year is the total of",
        overrides=[
            E(
                "notwithstanding",
                "111(1)(b)",
                "Notwithstanding paragraph 111(1)(b)",
                "Caps paragraph 111(1)(b) net capital loss deductions at "
                "s. 3(b) taxable capital gains plus the $2,000 pre-1986 "
                "individual allowance.",
            )
        ],
        amounts=[
            ["$2,000 individual pre-1986 capital loss cap in para (b)(i)", 2000, 1]
        ],
        defLinks=["ITA-111-8-NCL"],
    ),
    R(
        "ITA-111-2",
        "111(2)",
        "111",
        "definition",
        "the Act",
        "Where a taxpayer dies in a taxation year, for computing taxable "
        "income for the year of death and the immediately preceding taxation "
        "year: (a) paragraph 111(1)(b) is read to cover the taxpayer's net "
        "capital losses for all taxation years not claimed for computing "
        "taxable income for any other taxation year; and (b) paragraph "
        "111(1.1)(b) is read as the amount, if any, by which (i) the amount "
        "claimed under paragraph (1)(b) in respect of the taxpayer's net "
        "capital losses for the particular year exceeds the total of (ii) "
        "all amounts required to be claimed under paragraph (1)(b) using the "
        "subparagraph 111(1.1)(a)(ii) formula to produce the paragraph "
        "111(1.1)(a) amount for the particular year, and (iii) all amounts "
        "deducted under section 110.6, 110.61, or 110.62 in computing "
        "taxable income for a taxation year, except to the extent of the "
        "year-of-death carve-out (reducing subparagraph (iii), not below "
        "zero, where the particular year is the year of death by the amount, "
        "if any, by which the immediately preceding taxation year's "
        "subparagraph (i) amount exceeds its subparagraph (ii) amount). "
        "Computation stays in prose; ss. 110.6, 110.61, and 110.62 are not "
        "encoded; 2026-03-26 EN/FR text in (iii) omits a verb in EN and "
        "'sur' in FR, reconciled under R. v. Daoust as reducing (iii) by "
        "that excess.",
        [
            "The taxpayer dies in the taxation year",
            "Applies for computing the taxpayer's taxable income for the year "
            "of death and the immediately preceding taxation year",
            "Read-as paragraph 111(1)(b) is limited to net capital losses not "
            "claimed for computing the taxpayer's taxable income for any other "
            "taxation year",
            "Where the particular year is the year of death, read-as "
            "subparagraph 111(1.1)(b)(iii) reduces the total of section 110.6, "
            "110.61, or 110.62 deductions (not below zero) by the amount, if "
            "any, by which the amount determined under read-as subparagraph "
            "(1.1)(b)(i) for the immediately preceding taxation year exceeds "
            "the amount determined under read-as subparagraph (1.1)(b)(ii) for "
            "that preceding year",
        ],
        "Where a taxpayer dies in a taxation year, for the purpose of "
        "computing the taxpayer’s taxable income for that year and the "
        "immediately preceding taxation year, the following rules apply:",
        overrides=[
            E(
                "exception",
                "111(1)(b)",
                "paragraph 111(1)(b) shall be read as follows:",
                "Replaces paragraph 111(1)(b) for the year of death and the "
                "immediately preceding taxation year to cover net capital "
                "losses for all taxation years not claimed for computing "
                "taxable income for any other taxation year.",
            ),
            E(
                "exception",
                "111(1.1)",
                "paragraph (1.1)(b) is to be read as follows:",
                "Targets subsection 111(1.1) because the slice encodes 111(1.1) "
                "at subsection level; replaces only paragraph 111(1.1)(b) "
                "(leaving paragraph 111(1.1)(a) operative) for the year of "
                "death and the immediately preceding taxation year, defining "
                "the excess of read-as (i) over read-as (ii) plus (iii) "
                "(ss. 110.6, 110.61, 110.62 deductions, reduced in the year of "
                "death by any excess of the preceding year's (i) over (ii)).",
            ),
        ],
        defLinks=["ITA-111-8-NCL"],
    ),
    R(
        "ITA-111-3",
        "111(3)",
        "111",
        "prohibition",
        "a taxpayer claiming a loss carryover under subsection 111(1)",
        "For subsection 111(1): (a) a non-capital loss, RIFE, restricted "
        "farm loss, farm loss, limited partnership loss, or net capital loss "
        "for a taxation year is deductible/claimable only to the extent it "
        "exceeds amounts already deducted or claimed in preceding years or "
        "under paragraphs 186(1)(c)/(d) (named gap); and (b) losses must be "
        "claimed in chronological order (no deduction for a year's loss "
        "until earlier years' losses of the same type are deducted). The "
        "typed formula computes excess(loss, priorUsed).",
        [
            "Only the undeducted excess over prior claims is available",
            "Earlier-year losses of the same class must be claimed before "
            "later-year losses (paragraph (b))",
        ],
        "in computing the taxable income of a taxpayer for a particular "
        "taxation year only to the extent that it exceeds the total of",
        overrides=[
            E(
                "exception",
                "111(1)(a)",
                "no amount is deductible in respect of a non-capital loss, "
                "restricted interest and financing expense, net capital "
                "loss, restricted farm loss, farm loss or limited "
                "partnership loss, as the case may be, for a taxation year "
                "until",
                "Paragraph 111(3)(b) enforces chronological ordering across "
                "all six subsection 111(1) loss carryover deductions.",
            ),
            E(
                "exception",
                "111(1)(a.1)",
                "no amount is deductible in respect of a non-capital loss, "
                "restricted interest and financing expense, net capital "
                "loss, restricted farm loss, farm loss or limited "
                "partnership loss, as the case may be, for a taxation year "
                "until",
            ),
            E(
                "exception",
                "111(1)(b)",
                "no amount is deductible in respect of a non-capital loss, "
                "restricted interest and financing expense, net capital "
                "loss, restricted farm loss, farm loss or limited "
                "partnership loss, as the case may be, for a taxation year "
                "until",
            ),
            E(
                "exception",
                "111(1)(c)",
                "no amount is deductible in respect of a non-capital loss, "
                "restricted interest and financing expense, net capital "
                "loss, restricted farm loss, farm loss or limited "
                "partnership loss, as the case may be, for a taxation year "
                "until",
            ),
            E(
                "exception",
                "111(1)(d)",
                "no amount is deductible in respect of a non-capital loss, "
                "restricted interest and financing expense, net capital "
                "loss, restricted farm loss, farm loss or limited "
                "partnership loss, as the case may be, for a taxation year "
                "until",
            ),
            E(
                "exception",
                "111(1)(e)",
                "no amount is deductible in respect of a non-capital loss, "
                "restricted interest and financing expense, net capital "
                "loss, restricted farm loss, farm loss or limited "
                "partnership loss, as the case may be, for a taxation year "
                "until",
            ),
        ],
        formula={"excess": [{"var": "loss"}, {"var": "priorUsed"}]},
        defLinks=["ITA-111-8-NONCL", "ITA-111-8-NCL", "ITA-111-8-FL"],
    ),
    # =========================================================================
    # SECTION 111(4)-(5.5): LOSS RESTRICTION EVENT (CHANGE OF CONTROL) RULES
    # =========================================================================
    R(
        "ITA-111-4",
        "111(4)",
        "111",
        "prohibition",
        "a taxpayer subject to a loss restriction event",
        "Notwithstanding subsection 111(1) and subject to subsection "
        "111(5.5), on a loss restriction event (s. 251.2(2)): (a) pre-LRE "
        "net capital losses cannot be deducted after the LRE; (b) post-LRE "
        "net capital losses cannot be carried back before the LRE; (c) the "
        "ACB of each non-depreciable capital property with accrued loss is "
        "written down to FMV; (d) each write-down under (c) is deemed a "
        "capital loss in the taxation year ending immediately before the "
        "LRE; and (e)-(f) the taxpayer may designate capital property with "
        "accrued gain to trigger a deemed disposition and reacquisition to "
        "absorb expiring losses (carried in prose).",
        [
            "Taxpayer is subject to a loss restriction event under "
            "subsection 251.2(2)",
            "Subject to subsection 111(5.5) carve-outs",
        ],
        "Notwithstanding subsection (1), and subject to subsection (5.5), if "
        "at any time (in this subsection referred to as “that time”) a "
        "taxpayer is subject to a loss restriction event,",
        overrides=[
            E(
                "notwithstanding",
                "111(1)(b)",
                "Notwithstanding subsection (1)",
                "Overrides paragraph 111(1)(b) by streaming out net capital "
                "losses across a loss restriction event.",
            ),
            E(
                "subjectTo",
                "111(5.5)",
                "subject to subsection (5.5)",
                "Yields to the subsection 111(5.5) tax-exempt transition and "
                "anti-avoidance exceptions.",
            ),
            E(
                "deeming",
                "each paragraph 111(4)(c) ACB write-down, as a capital loss "
                "for the taxation year ending immediately before the LRE",
                "each amount required by paragraph (c) to be deducted in "
                "computing the adjusted cost base to the taxpayer of a "
                "property is deemed to be a capital loss of the taxpayer for "
                "the taxation year that ended immediately before that time "
                "from the disposition of the property",
                "Paragraph 111(4)(d) forces realization of accrued capital "
                "losses before the LRE.",
            ),
            E(
                "deeming",
                "designated capital property under paragraph 111(4)(e), as "
                "disposed of immediately before the LRE",
                "the taxpayer is deemed to have disposed of the property at "
                "the time that is immediately before the time that is "
                "immediately before that time for proceeds of disposition "
                "equal to the lesser of",
                "Paragraph 111(4)(e)(i) deemed disposition on gain bump.",
            ),
            E(
                "deeming",
                "designated capital property under paragraph 111(4)(e), as "
                "reacquired at the deemed proceeds",
                "subject to subparagraph (iii), the taxpayer is deemed to "
                "have reacquired the property at that time at a cost equal "
                "to those proceeds of disposition",
                "Paragraph 111(4)(e)(ii) deemed reacquisition.",
            ),
            E(
                "deeming",
                "capital cost of designated depreciable property under "
                "clause 111(4)(e)(iii)(A), as pre-disposition capital cost",
                "the capital cost of the property to the taxpayer at that "
                "time is deemed to be the amount that was its capital cost "
                "immediately before the disposition",
                "Clause 111(4)(e)(iii)(A) preserves historical capital cost.",
            ),
            E(
                "deeming",
                "excess of capital cost over deemed proceeds under clause "
                "111(4)(e)(iii)(B), as prior CCA allowed",
                "the excess is deemed to have been allowed to the taxpayer "
                "in respect of the property under regulations made for the "
                "purposes of paragraph 20(1)(a) in computing the taxpayer’s "
                "income for taxation years that ended before that time",
                "Clause 111(4)(e)(iii)(B) preserves recapture exposure.",
            ),
            E(
                "deeming",
                "timing of capital losses/gains under paragraphs 111(4)(d) "
                "and (e), as arising immediately before the LRE",
                "each amount that because of paragraph (d) or (e) is a "
                "capital loss or gain of the taxpayer from a disposition of "
                "a property for the taxation year that ended immediately "
                "before that time is deemed to be a capital loss or gain, as "
                "the case may be, of the taxpayer from the disposition of "
                "the property immediately before the time that a capital "
                "property of the taxpayer in respect of which paragraph (e) "
                "would be applicable would be deemed by that paragraph to "
                "have been disposed of by the taxpayer",
                "Paragraph 111(4)(f) fixes disposition timing.",
            ),
        ],
        amounts=[
            [
                "90 days after notice of assessment to file prescribed form "
                "under paragraph 111(4)(e)",
                90,
                1,
            ]
        ],
        defLinks=["ITA-111-8-NCL", "ITA-251.2-2"],
    ),
    R(
        "ITA-111-5",
        "111(5)",
        "111",
        "prohibition",
        "a taxpayer subject to a loss restriction event with non-capital, "
        "RIFE, or farm losses",
        "If a taxpayer is subject to a loss restriction event: (a) pre-LRE "
        "non-capital losses, RIFE, and farm losses are not deductible after "
        "the LRE, except that the portion reasonably regarded as from "
        "carrying on a business (plus para 110(1)(k) portion) is deductible "
        "(i) only if that business is carried on for profit or with a "
        "reasonable expectation of profit throughout the post-LRE year, and "
        "(ii) only up to income from that business or a business "
        "substantially all of whose income is from similar properties or "
        "services; and (b) symmetric carryback restrictions apply to "
        "post-LRE business losses carried back to pre-LRE years. 'Reasonable "
        "expectation of profit' and 'similar properties or services' are "
        "case-law judgment calls (named gaps).",
        [
            "Taxpayer is subject to a loss restriction event under "
            "subsection 251.2(2)",
            "Non-business losses expire completely; business losses survive "
            "only under the same-or-similar business continuity test",
        ],
        "If at any time a taxpayer is subject to a loss restriction event, "
        "(a) no amount in respect of the taxpayer’s non-capital loss, "
        "restricted interest and financing expense or farm loss for a "
        "taxation year that ended before that time is deductible by the "
        "taxpayer for a taxation year that ends after that time, except that",
        overrides=[
            E(
                "exception",
                "111(1)(a)",
                ITA_111_5_WORDS_A,
                "Paragraph 111(5)(a): restricts pre-LRE non-capital, RIFE, "
                "and farm loss carryforwards across a loss restriction event.",
            ),
            E(
                "exception",
                "111(1)(a.1)",
                ITA_111_5_WORDS_A,
            ),
            E(
                "exception",
                "111(1)(d)",
                ITA_111_5_WORDS_A,
            ),
            E(
                "exception",
                "111(1)(a)",
                ITA_111_5_WORDS_B,
                "Paragraph 111(5)(b): restricts post-LRE non-capital and farm "
                "loss carrybacks (excluding RIFE) to pre-LRE years.",
            ),
            E(
                "exception",
                "111(1)(d)",
                ITA_111_5_WORDS_B,
            ),
        ],
        defLinks=["ITA-111-8-NONCL", "ITA-111-8-FL", "ITA-251.2-2"],
    ),
    R(
        "ITA-111-5-1",
        "111(5.1)",
        "111",
        "definition",
        "a taxpayer subject to a loss restriction event with accrued "
        "depreciable property losses",
        "Subject to subsection 111(5.5), on a loss restriction event, if "
        "pre-LRE UCC of a prescribed class (without s. 13(24)) exceeds the "
        "total of (a) FMV of all class property immediately before the LRE "
        "and (b) CCA/terminal loss otherwise claimed for the pre-LRE year, "
        "the excess must be deducted in the pre-LRE year and is deemed "
        "allowed as CCA under paragraph 20(1)(a) regulations (realizing "
        "accrued terminal losses before the LRE). The typed formula computes "
        "excess(ucc, fmv + ccaAllowed).",
        [
            "Taxpayer is subject to a loss restriction event",
            "Subject to subsection 111(5.5)",
            "Pre-LRE UCC exceeds FMV of class property plus CCA/terminal "
            "loss otherwise claimed",
        ],
        "Subject to subsection (5.5), if at any time a taxpayer is subject to "
        "a loss restriction event and, if this Act were read without "
        "reference to subsection 13(24), the undepreciated capital cost to "
        "the taxpayer of depreciable property of a prescribed class "
        "immediately before that time would have exceeded the total of",
        overrides=[
            E(
                "subjectTo",
                "111(5.5)",
                "Subject to subsection (5.5)",
                "Yields to subsection 111(5.5) carve-outs.",
            ),
            E(
                "deeming",
                "excess of UCC over FMV plus CCA on LRE, as CCA allowed "
                "under paragraph 20(1)(a) regulations",
                "is deemed to have been allowed in respect of property of "
                "that class under regulations made under paragraph 20(1)(a)",
                "Writes down UCC to FMV by deeming mandatory pre-LRE CCA.",
            ),
        ],
        formula={
            "excess": [
                {"var": "ucc"},
                {"add": [{"var": "fmv"}, {"var": "ccaAllowed"}]},
            ]
        },
        defLinks=["ITA-251.2-2"],
    ),
    R(
        "ITA-111-5-3",
        "111(5.3)",
        "111",
        "definition",
        "a taxpayer subject to a loss restriction event with doubtful debts",
        "Subject to subsection 111(5.5), on a loss restriction event: (a) "
        "no amount may be deducted under paragraph 20(1)(l) "
        "for the pre-LRE year; and (b) in respect of each debt owing to the "
        "taxpayer immediately before the time of the loss restriction event, "
        "(i) the greatest amount that would, but for this subsection and "
        "subsection 26(2) of this Act and subsection 33(1) of the Income Tax "
        "Act, chapter 148 of the Revised Statutes of Canada, 1952, be "
        "deductible by the taxpayer for the taxation year that ended "
        "immediately before that time under paragraph 20(1)(l) in respect of "
        "the debt is deemed to be a separate debt and, notwithstanding any "
        "other provision of this Act, "
        "must be deducted by the taxpayer under paragraph 20(1)(p) in "
        "computing the taxpayer's income for that immediately preceding "
        "taxation year as a bad debt in respect of the debt, and (ii) the "
        "amount by which the debt exceeds that separate debt is deemed to be "
        "a separate debt incurred at the same time and in the same "
        "circumstances.",
        [
            "Taxpayer is subject to a loss restriction event",
            "Subject to subsection 111(5.5)",
            "Each debt is owing to the taxpayer immediately before the loss restriction event",
            "The paragraph 20(1)(l) amount is the greatest amount that would, but for this subsection and subsection 26(2) of this Act and subsection 33(1) of the Income Tax Act, chapter 148 of the Revised Statutes of Canada, 1952, be deductible by the taxpayer for the taxation year ending immediately before the loss restriction event in respect of the debt",
            "That amount is deemed a separate debt and must be deducted by the taxpayer under paragraph 20(1)(p) in computing income for that taxation year as a bad debt in respect of the debt",
            "The amount by which the debt exceeds that separate debt is deemed to be a separate debt incurred at the same time and in the same circumstances",
        ],
        "Subject to subsection (5.5), if at any time a taxpayer is subject to "
        "a loss restriction event, (a) no amount may be deducted under "
        "paragraph 20(1)(l) in computing the taxpayer’s income for the "
        "taxation year that ended immediately before that time;",
        overrides=[
            E(
                "subjectTo",
                "111(5.5)",
                "Subject to subsection (5.5)",
                "Yields to subsection 111(5.5) carve-outs.",
            ),
            E(
                "exception",
                "20(1)(l)",
                "no amount may be deducted under paragraph 20(1)(l)",
                "Disallows doubtful-debt reserve under paragraph 20(1)(l) "
                "(outside this block) in the pre-LRE year.",
            ),
            E(
                "deeming",
                "maximum doubtful-debt reserve portion, as a separate debt",
                "is deemed to be a separate debt",
                "Paragraph 111(5.3)(b)(i)(A) splits out the doubtful portion.",
            ),
            E(
                "notwithstanding",
                "any other provision of this Act",
                "notwithstanding any other provision of this Act",
                "Forces bad-debt deduction under paragraph 20(1)(p) in the "
                "pre-LRE year.",
            ),
            E(
                "deeming",
                "excess of debt over the separate bad debt, as a separate "
                "debt incurred at the same time and circumstances",
                "the amount by which the debt exceeds that separate debt is "
                "deemed to be a separate debt incurred at the same time and "
                "under the same circumstances as the debt was incurred",
                "Paragraph 111(5.3)(b)(ii) preserves the remaining debt.",
            ),
        ],
        defLinks=["ITA-251.2-2"],
    ),
    R(
        "ITA-111-5-5",
        "111(5.5)",
        "111",
        "applicationGate",
        "the Act",
        "Carve-outs from loss-streaming write-downs on an LRE: (a) "
        "paragraphs 111(4)(c)–(f) and subsections 111(5.1)–(5.3) do not "
        "apply if at the LRE the taxpayer becomes or ceases to be exempt "
        "from Part I tax on taxable income; and (b) if the main reason for "
        "the LRE is to trigger paragraph 111(4)(d) or subsections "
        "111(5.1)–(5.3) (anti-avoidance), that provision and paragraph "
        "111(4)(e) (and 111(4)(c) if (4)(d) was targeted) do not apply. "
        "'Main reason' is a judgment call (named gap).",
        [
            "Either the taxpayer becomes or ceases to be tax-exempt at the "
            "LRE, or the main reason for the LRE is to trigger a write-down "
            "provision"
        ],
        "If at any time a taxpayer is subject to a loss restriction event, "
        "(a) paragraphs (4)(c) to (f) and subsections (5.1) to (5.3) do not "
        "apply to the taxpayer in respect of the loss restriction event",
        overrides=[
            E(
                "exception",
                "111(4)",
                "paragraphs (4)(c) to (f) and subsections (5.1) to (5.3) do "
                "not apply to the taxpayer in respect of the loss restriction "
                "event",
                "Disapplies LRE write-down rules on tax-exempt transitions "
                "and tax-motivated write-down schemes.",
            ),
            E(
                "exception",
                "111(5.1)",
                "paragraphs (4)(c) to (f) and subsections (5.1) to (5.3) do "
                "not apply to the taxpayer in respect of the loss restriction "
                "event",
            ),
            E(
                "exception",
                "111(5.3)",
                "paragraphs (4)(c) to (f) and subsections (5.1) to (5.3) do "
                "not apply to the taxpayer in respect of the loss restriction "
                "event",
            ),
        ],
        defLinks=["ITA-251.2-2"],
    ),
    # =========================================================================
    # SECTION 111(8), (9), (12): DEFINITIONS, NON-RESIDENTS, FX DEBT ON LRE
    # =========================================================================
    R(
        "ITA-111-8-FL",
        "111(8)",
        "111",
        "definition",
        "the Act",
        "In section 111, 'farm loss' of a taxpayer for a taxation year means "
        "A − C (floored at nil by s. 257), where A is the lesser of (a) the "
        "amount, if any, by which farming/fishing business losses exceed "
        "farming/fishing business incomes and (b) what the taxpayer's "
        "non-capital loss would be with component D = 0, and C is total "
        "s. 80 debt-forgiveness reductions (named gap). The typed formula "
        "computes excess(lesser(excess(farmLossTotal, farmIncomeTotal), "
        "nclNoD), s80Reduction).",
        [],
        "farm loss of a taxpayer for a taxation year means the amount "
        "determined by the formula A - C",
        formula={
            "excess": [
                {
                    "lesser": [
                        {
                            "excess": [
                                {"var": "farmLossTotal"},
                                {"var": "farmIncomeTotal"},
                            ]
                        },
                        {"var": "nclNoD"},
                    ]
                },
                {"var": "s80Reduction"},
            ]
        },
        defLinks=["ITA-111-8-NONCL"],
    ),
    R(
        "ITA-111-8-NCL",
        "111(8)",
        "111",
        "definition",
        "the Act",
        "In section 111, 'net capital loss' of a taxpayer for a taxation "
        "year means A − B + C − D (floored at nil by s. 257), where A is "
        "subparagraph 3(b)(ii) allowable capital losses (ita-capital-gains), "
        "B is the lesser of subparagraph 3(b)(i) taxable capital gains and "
        "A, C is expired 10th-preceding-year ABILs converting to net capital "
        "loss, and D is s. 80 debt-forgiveness reductions. The typed formula "
        "computes excess((nclA − nclB) + nclC, nclD) (precondition nclB <= "
        "nclA since B = min(3(b)(i), A)).",
        [],
        "net capital loss of a taxpayer for a taxation year means the amount "
        "determined by the formula A - B + C - D",
        formula={
            "excess": [
                {
                    "add": [
                        {"sub": [{"var": "nclA"}, {"var": "nclB"}]},
                        {"var": "nclC"},
                    ]
                },
                {"var": "nclD"},
            ]
        },
        amounts=[
            ["10th preceding taxation year ABIL conversion window in component C", 10, 1]
        ],
        defLinks=["ITA-111-8-NONCL", "ITA-251.2-2"],
    ),
    R(
        "ITA-111-8-NONCL",
        "111(8)",
        "111",
        "definition",
        "the Act",
        "In section 111, 'non-capital loss' of a taxpayer for a taxation "
        "year at any time means (A + B) − (D + D.1 + D.2) (floored at nil by "
        "s. 257), where A = E − F (also floored at nil by s. 257; E is losses "
        "from office/employment/business/property, Division C deductions, and "
        "unexpired ABILs; F is s. 3(c) net income), B is additional "
        "inclusions/adjustments, and D, D.1, D.2 are farm loss, s. 80 "
        "reductions, and specified deductions. The typed formula computes "
        "excess(excess(nonclE, nonclF) + nonclB, nonclDed).",
        [],
        "non-capital loss of a taxpayer for a taxation year means, at any "
        "time, the amount determined by the formula (A + B) - (D + D.1 + D.2)",
        formula={
            "excess": [
                {
                    "add": [
                        {"excess": [{"var": "nonclE"}, {"var": "nonclF"}]},
                        {"var": "nonclB"},
                    ]
                },
                {"var": "nonclDed"},
            ]
        },
        amounts=[
            ["11th following taxation year ABIL inclusion cutoff in component E(c)", 11, 1]
        ],
        defLinks=["ITA-111-8-FL"],
    ),
    R(
        "ITA-111-8-FCD",
        "111(8)",
        "111",
        "definition",
        "the Act",
        "In section 111, 'foreign currency debt' means a debt obligation "
        "denominated in a currency of a country other than Canada.",
        [],
        "foreign currency debt means a debt obligation denominated in a "
        "currency of a country other than Canada;",
    ),
    R(
        "ITA-111-8-ER",
        "111(8)",
        "111",
        "definition",
        "the Act",
        "In section 111, 'exchange rate' at any time in respect of a "
        "currency of a country other than Canada means the rate of exchange "
        "between that currency and Canadian currency quoted by the Bank of "
        "Canada on the day that includes that time (or, if that day is not a "
        "business day, on the day that immediately precedes that day), or a "
        "rate of exchange acceptable to the Minister.",
        [],
        "exchange rate , at any time in respect of a currency of a country "
        "other than Canada, means the rate of exchange between that currency "
        "and Canadian currency quoted by the Bank of Canada on the day that "
        "includes that time or, if that day is not a business day, on the day "
        "that immediately precedes that day, or a rate of exchange acceptable "
        "to the Minister;",
    ),
    R(
        "ITA-111-9",
        "111(9)",
        "111",
        "definition",
        "a taxpayer who was non-resident in Canada during a taxation year",
        "In section 111, a non-resident taxpayer's non-capital loss, RIFE, "
        "net capital loss, restricted farm loss, farm loss, and limited "
        "partnership loss for a non-resident year (or non-resident part-year "
        "under s. 114) is determined as if the taxpayer had only Canadian-"
        "source income under subparagraphs 115(1)(a)(i)–(vi), gains/losses "
        "from taxable Canadian property (non-treaty-protected), and losses "
        "from Canadian employment/businesses (non-treaty-protected).",
        [
            "Taxpayer was not resident in Canada during the taxation year "
            "(or part of the year under s. 114)"
        ],
        "In this section, a taxpayer’s non-capital loss, restricted interest "
        "and financing expense, net capital loss, restricted farm loss, farm "
        "loss and limited partnership loss for a taxation year during which "
        "the taxpayer was not resident in Canada shall be determined as if",
        defLinks=["ITA-111-8-NONCL", "ITA-111-8-NCL", "ITA-111-8-FL"],
    ),
    R(
        "ITA-111-12",
        "111(12)",
        "111",
        "definition",
        "a taxpayer owing a foreign currency debt immediately before an LRE",
        "For subsection 111(4), if a taxpayer owes a foreign currency debt "
        "that would produce a capital gain or loss if repaid at the LRE, the "
        "taxpayer is deemed immediately before the LRE (measurement time) to "
        "own a property with (a) ACB equal to A + B − C (floored at nil by "
        "s. 257; principal at measurement-time exchange rate plus prior "
        "recognized FX gains minus prior recognized FX capital losses) and "
        "(b) FMV equal to principal at original-borrowing exchange rate. The "
        "typed formula computes excess(fxA + fxB, fxC).",
        [
            "Taxpayer owes a foreign currency debt that would yield a "
            "capital gain or loss if repaid at the LRE"
        ],
        "the taxpayer is deemed to own at the time (in this subsection "
        "referred to as the “measurement time”) that is immediately before "
        "that time a property (a) the adjusted cost base of which at the "
        "measurement time is the amount determined by the formula A + B – C",
        overrides=[
            E(
                "deeming",
                "a foreign currency debt on LRE, as a deemed property with "
                "ACB = A + B - C and FMV = original-rate principal",
                "the taxpayer is deemed to own at the time (in this "
                "subsection referred to as the “measurement time”) that is "
                "immediately before that time a property",
                "Brings accrued FX losses on foreign-currency debt into "
                "subsection 111(4) LRE write-downs.",
            ),
            E(
                "forGreaterCertainty",
                "measurement-time exchange rate calculation for principal A "
                "under paragraph 111(12)(a)",
                "calculated, for greater certainty, using the exchange rate "
                "applicable at the measurement time",
                "Clarifies that principal A uses the measurement-time FX rate.",
            ),
        ],
        formula={
            "excess": [{"add": [{"var": "fxA"}, {"var": "fxB"}]}, {"var": "fxC"}]
        },
        defLinks=["ITA-111-8-FCD", "ITA-111-8-ER"],
    ),
    # =========================================================================
    # SECTION 111.1: DIVISION C ORDERING RULES
    # =========================================================================
    R(
        "ITA-111.1-1-ORD",
        "111.1(1)",
        "111.1",
        "duty",
        "an individual computing taxable income under Division C",
        "In computing an individual's taxable income for a taxation year, "
        "Division C provisions must be applied in the mandatory order: "
        "sections 110, 110.2, 111, 110.61, 110.62, 110.6, and 110.7.",
        ["Taxpayer is an individual computing taxable income"],
        "In computing an individual’s taxable income for a taxation year, "
        "the provisions of this Division shall be applied in the following "
        "order: sections 110, 110.2, 111, 110.61, 110.62, 110.6 and 110.7.",
    ),
    R(
        "ITA-111.1-2-NODUP",
        "111.1(2)",
        "111.1",
        "prohibition",
        "an individual claiming a section 110.6 capital gains deduction",
        "No amount may be deducted for a taxation year of an individual "
        "under section 110.6 in respect of any portion of a taxable capital "
        "gain to the extent that portion has been deducted under section "
        "110.61 or 110.62 (preventing double capital gains exemption claims).",
        [
            "A portion of a taxable capital gain has already been deducted "
            "under section 110.61 or 110.62"
        ],
        "No amount may be deducted for a taxation year of an individual, "
        "under section 110.6, in respect of any portion of a taxable capital "
        "gain to the extent that the portion of the taxable capital gain has "
        "been deducted under section 110.61 or 110.62.",
        overrides=[
            E(
                "exception",
                "110.6",
                "No amount may be deducted for a taxation year of an "
                "individual, under section 110.6",
                "Disallows duplicate s. 110.6 deduction (outside this block) "
                "for gains deducted under s. 110.61 or 110.62.",
            )
        ],
    ),
    # =========================================================================
    # SECTION 251.2 & SECTION 256(7)-(8): LOSS RESTRICTION EVENT & CONTROL
    # =========================================================================
    R(
        "ITA-251.2-2",
        "251.2(2)",
        "251.2",
        "definition",
        "the Act",
        "For the purposes of the Act, a taxpayer is subject to a 'loss "
        "restriction event' at any time if (a) the taxpayer is a corporation "
        "and control of the corporation is acquired by a person or group of "
        "persons, or (b) the taxpayer is a trust and (after March 20, 2013 "
        "and after creation) a person becomes a majority-interest "
        "beneficiary or a group becomes a majority-interest group of "
        "beneficiaries of the trust.",
        [],
        "For the purposes of this Act, a taxpayer is at any time subject to "
        "a loss restriction event if (a) the taxpayer is a corporation and "
        "at that time control of the corporation is acquired by a person or "
        "group of persons; or (b) the taxpayer is a trust",
    ),
    R(
        "ITA-251.2-3",
        "251.2(3)",
        "251.2",
        "applicationGate",
        "the Act",
        "For paragraph 251.2(2)(b), a person is deemed not to become a "
        "majority-interest beneficiary (and a group not a majority-interest "
        "group) of a trust solely because of specified exempt equity "
        "acquisitions: affiliated transfers, acquisitions by/from a "
        "deceased individual's estate by related persons, and further "
        "reorganization/investment-fund safe harbours in paragraphs (a)–(f) "
        "(detailed sub-rules summarized in prose as named gaps).",
        ["Applies to exempt trust equity acquisitions under s. 251.2(3)"],
        "For the purposes of paragraph (2)(b), a person is deemed not to "
        "become a majority-interest beneficiary, and a group of persons is "
        "deemed not to become a majority-interest group of beneficiaries, as "
        "the case may be, of a particular trust solely because of",
        overrides=[
            E(
                "deeming",
                "acquisition of trust equity under s. 251.2(3) safe "
                "harbours, as not creating a majority-interest beneficiary",
                "a person is deemed not to become a majority-interest "
                "beneficiary",
                "First deeming: safe harbour for individual trust equity "
                "acquisitions.",
            ),
            E(
                "deeming",
                "group acquisition of trust equity under s. 251.2(3) safe "
                "harbours, as not creating a majority-interest group",
                "a group of persons is deemed not to become a majority-"
                "interest group of beneficiaries",
                "Second deeming: safe harbour for group trust equity "
                "acquisitions.",
            ),
            E(
                "exception",
                "251.2(2)",
                "For the purposes of paragraph (2)(b), a person is deemed "
                "not to become a majority-interest beneficiary",
                "Carves safe-harbour trust transfers out of paragraph "
                "251.2(2)(b) loss restriction events.",
            ),
        ],
    ),
    R(
        "ITA-256-7",
        "256(7)",
        "256",
        "definition",
        "the Act",
        "For paragraph 251.2(2)(a), subsection 111(5.4), section 55, and "
        "related corporate-control provisions: (a) control of a corporation "
        "is deemed NOT to have been acquired solely because of related-"
        "party, estate-on-death, butterfly, redemption/cancellation, or "
        "related-group share acquisitions; (b)–(h) set out specific deemed "
        "acquisition and non-acquisition of control rules for amalgamations "
        "((b)), reverse takeovers and share exchanges ((c)–(c.2), 50% FMV "
        "threshold), holding-company transfers ((d)–(e), 95% asset FMV "
        "threshold), trust/SIFT distributions ((f)–(g)), and trust LREs "
        "((h)); and (i)–(j) deem no acquisition of control solely on a "
        "change of trustee (including for an employee ownership trust "
        "controlling a qualifying business in (j)). Detailed sub-conditions "
        "of (b)–(j) are summarized in prose as named gaps.",
        [],
        "control of a particular corporation shall be deemed not to have "
        "been acquired solely because of",
        overrides=[
            E(
                "exception",
                "251.2(2)",
                "For the purposes of this subsection, of section 55, "
                "subsections 66(11), 66.5(3), 66.7(10) and (11), 85(1.2), "
                "88(1.1) and (1.2), 110.1(1.2) and 111(5.4) and paragraph "
                "251.2(2)(a)",
                "Governs whether control is deemed acquired or not acquired "
                "for paragraph 251.2(2)(a) loss restriction events.",
            ),
            E(
                "deeming",
                "related-party, estate, and butterfly share acquisitions "
                "(para (a)), as not constituting an acquisition of control",
                "control of a particular corporation shall be deemed not to "
                "have been acquired solely because of",
                "Paragraph 256(7)(a) safe harbour.",
            ),
            E(
                "deeming",
                "amalgamation (subpara (b)(i)), as not an acquisition of "
                "control unless (b)(ii) or (b)(iii) applies",
                "control of a corporation is deemed not to have been "
                "acquired by any person or group of persons solely because "
                "of the amalgamation",
            ),
            E(
                "deeming",
                "amalgamation where new controlling person did not control "
                "predecessor (subpara (b)(ii)), as acquisition of control",
                "is deemed to have acquired immediately before the "
                "amalgamation control of the predecessor corporation and of "
                "each corporation it controlled immediately before the "
                "amalgamation",
            ),
            E(
                "deeming",
                "amalgamation where predecessor shareholders lack control "
                "(subpara (b)(iii)), as acquisition of control",
                "control of a predecessor corporation and of each "
                "corporation it controlled immediately before the "
                "amalgamation is deemed to have been acquired immediately "
                "before the amalgamation by a person or group of persons",
            ),
            E(
                "deeming",
                "reverse takeover share exchange (para (c)), as acquisition "
                "of control of acquiring corporation",
                "control of the acquiring corporation and of each "
                "corporation controlled by it immediately before the "
                "exchange is deemed to have been acquired at the time of "
                "the exchange by a person or group of persons",
            ),
            E(
                "deeming",
                "reverse takeover under para (c.1), as acquisition of "
                "control of acquiring corporation",
                "control of the acquiring corporation and of each "
                "corporation controlled by it immediately before the "
                "particular time is deemed to have been acquired by a person "
                "or group of persons at the particular time",
            ),
            E(
                "deeming",
                "trust-to-corporation exchange under para (c.2), as "
                "acquisition of control of acquiring corporation",
                "control of the acquiring corporation and of each "
                "corporation controlled by it immediately before the "
                "particular time is deemed to have been acquired by a person "
                "or group of persons at the particular time",
            ),
            E(
                "deeming",
                "share-for-share transfer to related corporation (para (d)), "
                "as not an acquisition of control",
                "control of the particular corporation and of each "
                "corporation controlled by it immediately before that time "
                "is deemed not to have been acquired by the acquiring "
                "corporation solely because of the disposition",
            ),
            E(
                "deeming",
                "holding-company reorganization (para (e)), as not an "
                "acquisition of control",
                "control of a particular corporation and of each corporation "
                "controlled by it immediately before a particular time is "
                "deemed not to have been acquired at the particular time by "
                "a corporation",
            ),
            E(
                "deeming",
                "trust distribution (para (f)), as not an acquisition of "
                "control by the trust",
                "the particular trust is deemed not to acquire control of "
                "the corporation because of the distribution",
            ),
            E(
                "deeming",
                "SIFT trust wind-up event distribution (para (g)), as not an "
                "acquisition of control",
                "is deemed not to acquire control of the other corporation "
                "because of that acquisition",
            ),
            E(
                "deeming",
                "trust loss restriction event (para (h)), as acquisition of "
                "control of controlled corporation",
                "control of the corporation and of each corporation "
                "controlled by it immediately before that time is deemed to "
                "have been acquired at that time by a person or group of "
                "persons",
            ),
            E(
                "deeming",
                "change of trustee (para (i)), as not an acquisition of "
                "control of controlled corporation",
                "control of the corporation is deemed not to be acquired "
                "solely because of a change in the trustee or legal "
                "representative having ownership or control of the trust’s "
                "property",
            ),
            E(
                "deeming",
                "change of trustee of an employee ownership trust (para "
                "(j)), as not an acquisition of control of qualifying "
                "business",
                "control of the qualifying business is deemed not to be "
                "acquired solely because of a change in the trustee having "
                "ownership or control of the trust’s property",
            ),
        ],
        amounts=[
            ["50% FMV share threshold in paragraphs (c.1), (c.2), (g)", 50, 100],
            ["95% FMV asset threshold in paragraph (e)", 95, 100],
        ],
        defLinks=["ITA-251.2-2"],
    ),
    R(
        "ITA-256-8",
        "256(8)",
        "256",
        "definition",
        "a taxpayer acquiring a paragraph 251(5)(b) share right to avoid "
        "loss restrictions",
        "Where a taxpayer acquires a paragraph 251(5)(b) right (option, "
        "warrant, conversion right) in respect of a share and one of the "
        "main purposes can reasonably be concluded to be avoiding any loss-"
        "deductibility limit, LRE rule (ss. 111(4), (5.1), (5.3), "
        "251.2(2)), or listed anti-avoidance provision, the taxpayer is "
        "deemed to be in the same position as if the right were immediate "
        "and absolute and exercised at that time for determining whether "
        "control was acquired. 'One of the main purposes' is a judgment "
        "call (named gap).",
        [
            "Taxpayer acquires a paragraph 251(5)(b) right in respect of a "
            "share",
            "One of the main purposes is avoiding a loss-restriction or "
            "listed anti-avoidance provision",
        ],
        "the taxpayer is deemed to be in the same position in relation to "
        "the control of the corporation as if the right were immediate and "
        "absolute and as if the taxpayer had exercised the right at that "
        "time for the purpose of determining whether control of a "
        "corporation has been acquired",
        overrides=[
            E(
                "deeming",
                "holder of a tax-motivated paragraph 251(5)(b) share right, "
                "as having exercised the right for acquisition-of-control "
                "tests",
                "the taxpayer is deemed to be in the same position in "
                "relation to the control of the corporation as if the right "
                "were immediate and absolute and as if the taxpayer had "
                "exercised the right at that time",
                "Anti-avoidance rule preventing deferred options from "
                "postponing an acquisition of control under s. 251.2(2)(a).",
            )
        ],
        defLinks=["ITA-111-8-NONCL", "ITA-111-8-NCL", "ITA-111-8-FL"],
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
VARS = {
    "claim",
    "excessCap",
    "receivedCap",
    "farmIncome",
    "loss",
    "priorUsed",
    "ucc",
    "fmv",
    "ccaAllowed",
    "farmLossTotal",
    "farmIncomeTotal",
    "nclNoD",
    "s80Reduction",
    "nclA",
    "nclB",
    "nclC",
    "nclD",
    "nonclE",
    "nonclF",
    "nonclB",
    "nonclDed",
    "fxA",
    "fxB",
    "fxC",
}

COMBOS = [
    ("ITA-111-1-1", "111(1)(b)", "notwithstanding"),
    ("ITA-111-2", "111(1)(b)", "exception"),
    ("ITA-111-2", "111(1.1)", "exception"),
    ("ITA-111-4", "111(1)(b)", "notwithstanding"),
    ("ITA-111-4", "111(5.5)", "subjectTo"),
    ("ITA-111-5", "111(1)(a)", "exception"),
    ("ITA-111-5-1", "111(5.5)", "subjectTo"),
    ("ITA-111-5-3", "111(5.5)", "subjectTo"),
    ("ITA-111-5-5", "111(4)", "exception"),
    ("ITA-251.2-3", "251.2(2)", "exception"),
    ("ITA-111-5", "111(1)(d)", "exception"),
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
    ((k, v),) = e.items()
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
    ((k, v),) = e.items()
    if k == "lit":
        try:
            parse_lit(v)
        except Exception:
            failures.append(f"{rid}: bad lit {v!r}")
    elif k == "var":
        if v not in VARS:
            failures.append(f"{rid}: undeclared variable {v!r}")
    elif k == "rate":
        try:
            parse_rate(v[0])
        except Exception:
            failures.append(f"{rid}: bad rate {v[0]!r}")
        check_expr(v[1], rid, failures)
    elif k in ("add", "sub", "mul", "lesser", "greater", "excess"):
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")


EVALUATOR = r'''
/-- Whole dollars as an amount, for the golden cases. -/
def d (n : Int) : Amount := Amount.ofInt n

/-- A rule's formula, or zero where the rule does not compute. -/
def ruleFormula (r : Rule) : Expr := r.formula.getD (Expr.lit (d 0))

/-- s. 111(1)(a.1) RIFE deduction cap: lesser(claim, excessCap + receivedCap). -/
def rifeDeduction (claim excessCap receivedCap : Amount) : Amount :=
  evalExpr [("claim", claim), ("excessCap", excessCap),
            ("receivedCap", receivedCap)]
    (ruleFormula rule_ITA_111_1_A_1)

/-- s. 111(1)(c) restricted farm loss deduction cap: lesser(claim, farmIncome). -/
def rflDeduction (claim farmIncome : Amount) : Amount :=
  evalExpr [("claim", claim), ("farmIncome", farmIncome)]
    (ruleFormula rule_ITA_111_1_C)

/-- s. 111(3) available undeducted loss carryover: excess(loss, priorUsed). -/
def availableLoss (loss priorUsed : Amount) : Amount :=
  evalExpr [("loss", loss), ("priorUsed", priorUsed)]
    (ruleFormula rule_ITA_111_3)

/-- s. 111(5.1) mandatory LRE UCC write-down: excess(ucc, fmv + ccaAllowed). -/
def lreUccWriteDown (ucc fmv ccaAllowed : Amount) : Amount :=
  evalExpr [("ucc", ucc), ("fmv", fmv), ("ccaAllowed", ccaAllowed)]
    (ruleFormula rule_ITA_111_5_1)

/-- s. 111(8) farm loss: lesser(excess(farmLossTotal, farmIncomeTotal), nclNoD) - s80Reduction. -/
def farmLossDef (farmLossTotal farmIncomeTotal nclNoD s80Reduction : Amount) : Amount :=
  evalExpr [("farmLossTotal", farmLossTotal), ("farmIncomeTotal", farmIncomeTotal),
            ("nclNoD", nclNoD), ("s80Reduction", s80Reduction)]
    (ruleFormula rule_ITA_111_8_FL)

/-- s. 111(8) net capital loss: (A - B) + C - D. -/
def netCapitalLossDef (nclA nclB nclC nclD : Amount) : Amount :=
  evalExpr [("nclA", nclA), ("nclB", nclB), ("nclC", nclC), ("nclD", nclD)]
    (ruleFormula rule_ITA_111_8_NCL)

/-- s. 111(8) non-capital loss: ((E - F) + B) - ded. -/
def nonCapitalLossDef (nonclE nonclF nonclB nonclDed : Amount) : Amount :=
  evalExpr [("nonclE", nonclE), ("nonclF", nonclF),
            ("nonclB", nonclB), ("nonclDed", nonclDed)]
    (ruleFormula rule_ITA_111_8_NONCL)

/-- s. 111(12) deemed ACB of foreign currency debt on LRE: A + B - C. -/
def fxDebtAcb (fxA fxB fxC : Amount) : Amount :=
  evalExpr [("fxA", fxA), ("fxB", fxB), ("fxC", fxC)]
    (ruleFormula rule_ITA_111_12)
'''

GOLDEN = [
    ("golden_rife_cap_binds",
     "amountEq (rifeDeduction (d 50000) (d 20000) (d 10000)) (d 30000) = true"),
    ("golden_rife_claim_binds",
     "amountEq (rifeDeduction (d 15000) (d 20000) (d 10000)) (d 15000) = true"),
    ("golden_rfl_cap_binds",
     "amountEq (rflDeduction (d 12000) (d 7500)) (d 7500) = true"),
    ("golden_available_loss_remaining",
     "amountEq (availableLoss (d 100000) (d 35000)) (d 65000) = true"),
    ("golden_available_loss_exhausted",
     "amountEq (availableLoss (d 100000) (d 120000)) (d 0) = true"),
    ("golden_lre_ucc_writedown_positive",
     "amountEq (lreUccWriteDown (d 250000) (d 180000) (d 20000)) (d 50000) = true"),
    ("golden_lre_ucc_writedown_zero",
     "amountEq (lreUccWriteDown (d 150000) (d 180000) (d 20000)) (d 0) = true"),
    ("golden_farm_loss_basic",
     "amountEq (farmLossDef (d 90000) (d 30000) (d 50000) (d 10000)) (d 40000) = true"),
    ("golden_net_capital_loss_basic",
     "amountEq (netCapitalLossDef (d 80000) (d 30000) (d 10000) (d 5000)) (d 55000) = true"),
    ("golden_non_capital_loss_basic",
     "amountEq (nonCapitalLossDef (d 200000) (d 120000) (d 0) (d 10000)) (d 70000) = true"),
    ("golden_non_capital_loss_inner_floor",
     "amountEq (nonCapitalLossDef (d 0) (d 2) (d 3) (d 1)) (d 2) = true"),
    ("golden_fx_debt_acb_basic",
     "amountEq (fxDebtAcb (d 135000) (d 5000) (d 10000)) (d 130000) = true"),
]

INTERACTIONS = [
    # Worked Fact Pattern 1: Corporate non-capital loss carryover & partial use across years
    ("fp1_non_capital_loss_origin",
     "amountEq (nonCapitalLossDef (d 200000) (d 120000) (d 0) (d 0)) (d 80000) = true"),
    ("fp1_available_after_year1_claim",
     "amountEq (availableLoss (nonCapitalLossDef (d 200000) (d 120000) (d 0) (d 0)) (d 30000)) (d 50000) = true"),
    # Worked Fact Pattern 2: Acquisition of control (LRE) with UCC write-down & FX debt
    ("fp2_lre_ucc_writedown",
     "amountEq (lreUccWriteDown (d 250000) (d 180000) (d 20000)) (d 50000) = true"),
    ("fp2_fx_debt_acb",
     "amountEq (fxDebtAcb (d 135000) (d 5000) (d 10000)) (d 130000) = true"),
]


# ----------------------------------------------------------------
# Lift: ita-losses (Claim #817, Design Plan v2 Stage 4a / Stage 7)
# Typed LossCond AST for all 19 conditional rules in ita-losses
# (0 conditional rules remaining as prose debt; the 8 unconditional
# definition rules carry conditions: [] and lossCond: none).
# ----------------------------------------------------------------

def lf(name):
    return {"fact": name}

def lkind(k):
    return {"lossKindIs": k}

def lprec_any():
    return {"offsetPrecedingAny": True}

def lprec_le(y):
    return {"offsetPrecedingAtMost": y}

def lfoll_le(y):
    return {"offsetFollowingAtMost": y}

def land(*args):
    acc = args[0]
    for x in args[1:]:
        acc = {"and": [acc, x]}
    return acc

def lor(*args):
    acc = args[0]
    for x in args[1:]:
        acc = {"or": [acc, x]}
    return acc

def lnot(x):
    return {"not": x}


LOSS_CONDS = {
    # s. 111(1)(a): non-capital loss from 20 preceding or 3 following taxation years
    "ITA-111-1-A": land(
        lkind("nonCapitalLoss"),
        lor(lprec_le(20), lfoll_le(3)),
    ),
    # s. 111(1)(a.1): RIFE from preceding taxation years (indefinite carryforward only), capped at A + B
    "ITA-111-1-A-1": land(
        lkind("rife"),
        lprec_any(),
        lf("withinRifeExcessPlusReceivedCapacityCap"),
    ),
    # s. 111(1)(b): net capital loss from any preceding year or 3 following taxation years
    "ITA-111-1-B": land(
        lkind("netCapitalLoss"),
        lor(lprec_any(), lfoll_le(3)),
    ),
    # s. 111(1)(c): restricted farm loss from 20 preceding or 3 following years, capped at farming business income
    "ITA-111-1-C": land(
        lkind("restrictedFarmLoss"),
        lor(lprec_le(20), lfoll_le(3)),
        lf("withinFarmingBusinessIncomeCap"),
    ),
    # s. 111(1)(d): farm loss from 20 preceding or 3 following taxation years
    "ITA-111-1-D": land(
        lkind("farmLoss"),
        lor(lprec_le(20), lfoll_le(3)),
    ),
    # s. 111(1)(e): limited partnership loss from preceding taxation years (indefinite carryforward only), capped at net at-risk amount
    "ITA-111-1-E": land(
        lkind("limitedPartnershipLoss"),
        lprec_any(),
        lf("withinNetAtRiskAmountCap"),
    ),
    # s. 111(2): taxpayer dies in taxation year AND computing taxable income for year of death or immediately preceding year
    "ITA-111-2": land(
        lf("taxpayerDiedInTaxationYear"),
        lor(lf("computingYearOfDeath"), lf("computingImmediatelyPrecedingYearOfDeath")),
    ),
    # s. 111(3) prohibition: bars deduction if (a) claimed amount exceeds undeducted balance OR (b) earlier-year same-class losses remain undeducted
    "ITA-111-3": lor(
        lf("claimedAmountExceedsUndeductedBalance"),
        lf("earlierYearSameClassLossesRemainUndeducted"),
    ),
    # s. 111(4): taxpayer is subject to a loss restriction event (s. 111(5.5) partial carve-out for paras (c)-(f) carried on subjectTo override edge)
    "ITA-111-4": lf("subjectToLossRestrictionEvent"),
    # s. 111(5) prohibition: bars deduction across LRE for non-capital losses, RIFE, or farm losses unless business-loss portion AND business carried on for profit throughout AND within same/similar business income
    "ITA-111-5": land(
        lor(lkind("nonCapitalLoss"), lkind("rife"), lkind("farmLoss")),
        lf("subjectToLossRestrictionEvent"),
        lf("lossCrossesLreBoundary"),
        lnot(
            land(
                lf("isBusinessLossPortion"),
                lf("businessCarriedOnForProfitThroughout"),
                lf("withinSameOrSimilarBusinessIncome"),
            )
        ),
    ),
    # s. 111(5.1): LRE AND pre-LRE UCC exceeds FMV + CCA/terminal loss (s. 111(5.5) carried on subjectTo override edge)
    "ITA-111-5-1": land(
        lf("subjectToLossRestrictionEvent"),
        lf("preLreUccExceedsFmvPlusCcaOrTerminalLoss"),
    ),
    # s. 111(5.3): LRE doubtful/bad debt rules (s. 111(5.5) carried on subjectTo override edge)
    "ITA-111-5-3": lf("subjectToLossRestrictionEvent"),
    # s. 111(5.5): LRE AND ((a) becomes/ceases to be tax-exempt at LRE OR (b) main reason for LRE is to trigger write-down)
    "ITA-111-5-5": land(
        lf("subjectToLossRestrictionEvent"),
        lor(
            lf("becomesOrCeasesToBeTaxExemptAtLre"),
            lf("mainReasonForLreIsToTriggerWriteDown"),
        ),
    ),
    # s. 111(9): taxpayer was not resident in Canada during taxation year (or part under s. 114)
    "ITA-111-9": lf("notResidentInCanadaDuringYearOrPart"),
    # s. 111(12): taxpayer owes foreign currency debt AND repayment at measurement time would yield capital gain or loss
    "ITA-111-12": land(
        lf("owesForeignCurrencyDebt"),
        lf("repaymentWouldYieldCapitalGainOrLoss"),
    ),
    # s. 111.1(1): taxpayer is an individual computing taxable income
    "ITA-111.1-1-ORD": lf("taxpayerIsIndividual"),
    # s. 111.1(2) prohibition: individual AND portion of taxable capital gain already deducted under s. 110.61 OR s. 110.62
    "ITA-111.1-2-NODUP": land(
        lf("taxpayerIsIndividual"),
        lor(
            lf("gainPortionDeductedUnderS110_61"),
            lf("gainPortionDeductedUnderS110_62"),
        ),
    ),
    # s. 251.2(3): any of the 6 statutory exempt trust equity acquisition paragraphs (a)-(f)
    "ITA-251.2-3": lor(
        lf("trustExceptionParaA_AffiliatedOrDeath"),
        lf("trustExceptionParaB_VariationAffiliated"),
        lf("trustExceptionParaC_CleanAcquirerTransfer"),
        lf("trustExceptionParaD_SameControllerTransfer"),
        lf("trustExceptionParaE_PreMarch21_2013Agreement"),
        lf("trustExceptionParaF_InvestmentFund"),
    ),
    # s. 256(8): acquired para. 251(5)(b) share right AND one of the main purposes is any of paras. (a)-(e)
    "ITA-256-8": land(
        lf("acquiredPara251_5_bShareRight"),
        lor(
            lf("mainPurposeAvoidLossLimit_256_8_a"),
            lf("mainPurposeAvoidAntiAvoidance_256_8_b"),
            lf("mainPurposeAvoidItcDef_256_8_c"),
            lf("mainPurposeAvoidS251_1_256_8_d"),
            lf("mainPurposeAffectS80_256_8_e"),
        ),
    ),
}


def render_loss_cond(c):
    if "lossKindIs" in c:
        return f".lossKindIs .{c['lossKindIs']}"
    if "offsetPrecedingAny" in c:
        return ".offsetPrecedingAny"
    if "offsetPrecedingAtMost" in c:
        return f".offsetPrecedingAtMost {c['offsetPrecedingAtMost']}"
    if "offsetFollowingAtMost" in c:
        return f".offsetFollowingAtMost {c['offsetFollowingAtMost']}"
    if "fact" in c:
        return f".hasFact .{c['fact']}"
    if "and" in c:
        a, b = c["and"]
        return f".and ({render_loss_cond(a)}) ({render_loss_cond(b)})"
    if "or" in c:
        a, b = c["or"]
        return f".or ({render_loss_cond(a)}) ({render_loss_cond(b)})"
    if "not" in c:
        return f".not ({render_loss_cond(c['not'])})"
    raise ValueError(f"unknown LossCond: {c}")


LIFT_THEOREMS_LEAN = """/-! ## Lifted condition theorems (Lift claim #817, Stage 4a / Stage 7, kernel-checked by decide) -/

/-- Evaluate a rule's lifted `LossCond` against a concrete `LossCase`. -/
def lossCondHolds (r : Rule) (c : LossCase) : Bool :=
  match r.lossCond with
  | some cond => evalLossCond c cond
  | none => false

-- Structural guarantee: every conditional rule in ita-losses is lifted (0 prose debt)
theorem all_conditional_rules_lifted :
    rules.all (fun r => r.conditions.isEmpty || r.lossCond.isSome) = true := by
  decide

-- 1. ITA-111-1-A (s. 111(1)(a)): non-capital losses (20 preceding / 3 following)
theorem cond_loss_111_1_a_preceding_20 :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .preceding 20 } = true := by
  decide

theorem cond_loss_111_1_a_preceding_21_expired :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .preceding 21 } = false := by
  decide

theorem cond_loss_111_1_a_preceding_0_guarded :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .preceding 0 } = false := by
  decide

theorem cond_loss_111_1_a_following_3 :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .following 3 } = true := by
  decide

theorem cond_loss_111_1_a_following_4_barred :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .following 4 } = false := by
  decide

theorem cond_loss_111_1_a_following_0_guarded :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .following 0 } = false := by
  decide

theorem cond_loss_111_1_a_same_year_false :
    lossCondHolds rule_ITA_111_1_A { lossKind := .nonCapitalLoss, yearOffset := .sameYear } = false := by
  decide

theorem cond_loss_111_1_a_wrong_kind_false :
    lossCondHolds rule_ITA_111_1_A { lossKind := .netCapitalLoss, yearOffset := .preceding 1 } = false := by
  decide

-- 2. ITA-111-1-A-1 (s. 111(1)(a.1)): RIFE (indefinite preceding only, capped at A + B)
theorem cond_loss_111_1_a1_preceding_50_within_cap :
    lossCondHolds rule_ITA_111_1_A_1 { lossKind := .rife, yearOffset := .preceding 50, facts := [.withinRifeExcessPlusReceivedCapacityCap] } = true := by
  decide

theorem cond_loss_111_1_a1_indefinite_carryforward (y : Nat) (hy : 1 ≤ y) :
    lossCondHolds rule_ITA_111_1_A_1 { lossKind := .rife, yearOffset := .preceding y, facts := [.withinRifeExcessPlusReceivedCapacityCap] } = true := by
  simp [lossCondHolds, rule_ITA_111_1_A_1, evalLossCond, lossFactHolds, hy]

theorem cond_loss_111_1_a1_wrong_kind_fails :
    lossCondHolds rule_ITA_111_1_A_1 { lossKind := .nonCapitalLoss, yearOffset := .preceding 1, facts := [.withinRifeExcessPlusReceivedCapacityCap] } = false := by
  decide

theorem cond_loss_111_1_a1_following_1_no_carryback :
    lossCondHolds rule_ITA_111_1_A_1 { lossKind := .rife, yearOffset := .following 1, facts := [.withinRifeExcessPlusReceivedCapacityCap] } = false := by
  decide

theorem cond_loss_111_1_a1_preceding_0_guarded :
    lossCondHolds rule_ITA_111_1_A_1 { lossKind := .rife, yearOffset := .preceding 0, facts := [.withinRifeExcessPlusReceivedCapacityCap] } = false := by
  decide

theorem cond_loss_111_1_a1_exceeds_cap_fails :
    lossCondHolds rule_ITA_111_1_A_1 { lossKind := .rife, yearOffset := .preceding 1 } = false := by
  decide

-- 3. ITA-111-1-B (s. 111(1)(b)): net capital losses (indefinite preceding / 3 following)
theorem cond_loss_111_1_b_preceding_50 :
    lossCondHolds rule_ITA_111_1_B { lossKind := .netCapitalLoss, yearOffset := .preceding 50 } = true := by
  decide

theorem cond_loss_111_1_b_indefinite_carryforward (y : Nat) (hy : 1 ≤ y) :
    lossCondHolds rule_ITA_111_1_B { lossKind := .netCapitalLoss, yearOffset := .preceding y } = true := by
  simp [lossCondHolds, rule_ITA_111_1_B, evalLossCond, hy]

theorem cond_loss_111_1_b_following_3 :
    lossCondHolds rule_ITA_111_1_B { lossKind := .netCapitalLoss, yearOffset := .following 3 } = true := by
  decide

theorem cond_loss_111_1_b_following_4_barred :
    lossCondHolds rule_ITA_111_1_B { lossKind := .netCapitalLoss, yearOffset := .following 4 } = false := by
  decide

theorem cond_loss_111_1_b_same_year_false :
    lossCondHolds rule_ITA_111_1_B { lossKind := .netCapitalLoss, yearOffset := .sameYear } = false := by
  decide

theorem cond_loss_111_1_b_wrong_kind_false :
    lossCondHolds rule_ITA_111_1_B { lossKind := .nonCapitalLoss, yearOffset := .preceding 1 } = false := by
  decide

-- 4. ITA-111-1-C (s. 111(1)(c)): restricted farm losses (20 preceding / 3 following, capped at farming income)
theorem cond_loss_111_1_c_preceding_20_within_cap :
    lossCondHolds rule_ITA_111_1_C { lossKind := .restrictedFarmLoss, yearOffset := .preceding 20, facts := [.withinFarmingBusinessIncomeCap] } = true := by
  decide

theorem cond_loss_111_1_c_following_3_within_cap :
    lossCondHolds rule_ITA_111_1_C { lossKind := .restrictedFarmLoss, yearOffset := .following 3, facts := [.withinFarmingBusinessIncomeCap] } = true := by
  decide

theorem cond_loss_111_1_c_preceding_21_expired :
    lossCondHolds rule_ITA_111_1_C { lossKind := .restrictedFarmLoss, yearOffset := .preceding 21, facts := [.withinFarmingBusinessIncomeCap] } = false := by
  decide

theorem cond_loss_111_1_c_following_4_barred :
    lossCondHolds rule_ITA_111_1_C { lossKind := .restrictedFarmLoss, yearOffset := .following 4, facts := [.withinFarmingBusinessIncomeCap] } = false := by
  decide

theorem cond_loss_111_1_c_wrong_kind_fails :
    lossCondHolds rule_ITA_111_1_C { lossKind := .farmLoss, yearOffset := .preceding 1, facts := [.withinFarmingBusinessIncomeCap] } = false := by
  decide

theorem cond_loss_111_1_c_exceeds_farming_income_fails :
    lossCondHolds rule_ITA_111_1_C { lossKind := .restrictedFarmLoss, yearOffset := .preceding 1 } = false := by
  decide

-- 5. ITA-111-1-D (s. 111(1)(d)): farm losses (20 preceding / 3 following)
theorem cond_loss_111_1_d_preceding_20 :
    lossCondHolds rule_ITA_111_1_D { lossKind := .farmLoss, yearOffset := .preceding 20 } = true := by
  decide

theorem cond_loss_111_1_d_following_3 :
    lossCondHolds rule_ITA_111_1_D { lossKind := .farmLoss, yearOffset := .following 3 } = true := by
  decide

theorem cond_loss_111_1_d_preceding_21_expired :
    lossCondHolds rule_ITA_111_1_D { lossKind := .farmLoss, yearOffset := .preceding 21 } = false := by
  decide

theorem cond_loss_111_1_d_following_4_barred :
    lossCondHolds rule_ITA_111_1_D { lossKind := .farmLoss, yearOffset := .following 4 } = false := by
  decide

theorem cond_loss_111_1_d_wrong_kind_fails :
    lossCondHolds rule_ITA_111_1_D { lossKind := .restrictedFarmLoss, yearOffset := .preceding 1 } = false := by
  decide

-- 6. ITA-111-1-E (s. 111(1)(e)): limited partnership losses (indefinite preceding only, capped at net at-risk amount)
theorem cond_loss_111_1_e_preceding_50_within_cap :
    lossCondHolds rule_ITA_111_1_E { lossKind := .limitedPartnershipLoss, yearOffset := .preceding 50, facts := [.withinNetAtRiskAmountCap] } = true := by
  decide

theorem cond_loss_111_1_e_indefinite_carryforward (y : Nat) (hy : 1 ≤ y) :
    lossCondHolds rule_ITA_111_1_E { lossKind := .limitedPartnershipLoss, yearOffset := .preceding y, facts := [.withinNetAtRiskAmountCap] } = true := by
  simp [lossCondHolds, rule_ITA_111_1_E, evalLossCond, lossFactHolds, hy]

theorem cond_loss_111_1_e_wrong_kind_fails :
    lossCondHolds rule_ITA_111_1_E { lossKind := .nonCapitalLoss, yearOffset := .preceding 1, facts := [.withinNetAtRiskAmountCap] } = false := by
  decide

theorem cond_loss_111_1_e_following_1_no_carryback :
    lossCondHolds rule_ITA_111_1_E { lossKind := .limitedPartnershipLoss, yearOffset := .following 1, facts := [.withinNetAtRiskAmountCap] } = false := by
  decide

theorem cond_loss_111_1_e_exceeds_at_risk_cap_fails :
    lossCondHolds rule_ITA_111_1_E { lossKind := .limitedPartnershipLoss, yearOffset := .preceding 1 } = false := by
  decide

-- 7. ITA-111-2 (s. 111(2)): year of death net capital loss rules
theorem cond_loss_111_2_year_of_death :
    lossCondHolds rule_ITA_111_2 { facts := [.taxpayerDiedInTaxationYear, .computingYearOfDeath] } = true := by
  decide

theorem cond_loss_111_2_preceding_year :
    lossCondHolds rule_ITA_111_2 { facts := [.taxpayerDiedInTaxationYear, .computingImmediatelyPrecedingYearOfDeath] } = true := by
  decide

theorem cond_loss_111_2_no_death_fails :
    lossCondHolds rule_ITA_111_2 { facts := [.computingYearOfDeath] } = false := by
  decide

theorem cond_loss_111_2_other_year_fails :
    lossCondHolds rule_ITA_111_2 { facts := [.taxpayerDiedInTaxationYear] } = false := by
  decide

-- 8. ITA-111-3 (s. 111(3)): prohibition on double-claiming or out-of-order claiming
theorem cond_loss_111_3_exceeds_balance_barred :
    lossCondHolds rule_ITA_111_3 { facts := [.claimedAmountExceedsUndeductedBalance] } = true := by
  decide

theorem cond_loss_111_3_earlier_year_undeducted_barred :
    lossCondHolds rule_ITA_111_3 { facts := [.earlierYearSameClassLossesRemainUndeducted] } = true := by
  decide

theorem cond_loss_111_3_valid_fifo_claim_not_barred :
    lossCondHolds rule_ITA_111_3 {} = false := by
  decide

-- 9. ITA-111-4 (s. 111(4)): LRE capital loss restriction and write-down
theorem cond_loss_111_4_lre_applies :
    lossCondHolds rule_ITA_111_4 { facts := [.subjectToLossRestrictionEvent] } = true := by
  decide

theorem cond_loss_111_4_no_lre :
    lossCondHolds rule_ITA_111_4 {} = false := by
  decide

-- 10. ITA-111-5 (s. 111(5)): LRE business-loss streaming prohibition (non-capital / RIFE / farm losses only; same-or-similar continuity exception)
theorem cond_loss_111_5_non_business_loss_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .nonCapitalLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary, .businessCarriedOnForProfitThroughout, .withinSameOrSimilarBusinessIncome] } = true := by
  decide

theorem cond_loss_111_5_rife_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .rife, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary] } = true := by
  decide

theorem cond_loss_111_5_farm_loss_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .farmLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary] } = true := by
  decide

theorem cond_loss_111_5_restricted_farm_loss_not_in_scope :
    lossCondHolds rule_ITA_111_5 { lossKind := .restrictedFarmLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary] } = false := by
  decide

theorem cond_loss_111_5_limited_partnership_loss_not_in_scope :
    lossCondHolds rule_ITA_111_5 { lossKind := .limitedPartnershipLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary] } = false := by
  decide

theorem cond_loss_111_5_net_capital_loss_governed_by_111_4 :
    lossCondHolds rule_ITA_111_5 { lossKind := .netCapitalLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary] } = false := by
  decide

theorem cond_loss_111_5_discontinued_business_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .nonCapitalLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary, .isBusinessLossPortion, .withinSameOrSimilarBusinessIncome] } = true := by
  decide

theorem cond_loss_111_5_exceeds_similar_income_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .nonCapitalLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary, .isBusinessLossPortion, .businessCarriedOnForProfitThroughout] } = true := by
  decide

theorem cond_loss_111_5_continuity_exception_saves :
    lossCondHolds rule_ITA_111_5 { lossKind := .nonCapitalLoss, facts := [.subjectToLossRestrictionEvent, .lossCrossesLreBoundary, .isBusinessLossPortion, .businessCarriedOnForProfitThroughout, .withinSameOrSimilarBusinessIncome] } = false := by
  decide

theorem cond_loss_111_5_no_lre_not_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .nonCapitalLoss, facts := [.lossCrossesLreBoundary] } = false := by
  decide

theorem cond_loss_111_5_same_side_of_lre_not_barred :
    lossCondHolds rule_ITA_111_5 { lossKind := .nonCapitalLoss, facts := [.subjectToLossRestrictionEvent] } = false := by
  decide

-- 11. ITA-111-5-1 (s. 111(5.1)): LRE UCC write-down
theorem cond_loss_111_5_1_writedown_applies :
    lossCondHolds rule_ITA_111_5_1 { facts := [.subjectToLossRestrictionEvent, .preLreUccExceedsFmvPlusCcaOrTerminalLoss] } = true := by
  decide

theorem cond_loss_111_5_1_no_lre :
    lossCondHolds rule_ITA_111_5_1 { facts := [.preLreUccExceedsFmvPlusCcaOrTerminalLoss] } = false := by
  decide

theorem cond_loss_111_5_1_no_ucc_excess :
    lossCondHolds rule_ITA_111_5_1 { facts := [.subjectToLossRestrictionEvent] } = false := by
  decide

-- 12. ITA-111-5-3 (s. 111(5.3)): LRE doubtful debts and bad debts
theorem cond_loss_111_5_3_lre_applies :
    lossCondHolds rule_ITA_111_5_3 { facts := [.subjectToLossRestrictionEvent] } = true := by
  decide

theorem cond_loss_111_5_3_no_lre :
    lossCondHolds rule_ITA_111_5_3 {} = false := by
  decide

-- 13. ITA-111-5-5 (s. 111(5.5)): LRE write-down carve-outs
theorem cond_loss_111_5_5_tax_exempt_change :
    lossCondHolds rule_ITA_111_5_5 { facts := [.subjectToLossRestrictionEvent, .becomesOrCeasesToBeTaxExemptAtLre] } = true := by
  decide

theorem cond_loss_111_5_5_main_reason_writedown :
    lossCondHolds rule_ITA_111_5_5 { facts := [.subjectToLossRestrictionEvent, .mainReasonForLreIsToTriggerWriteDown] } = true := by
  decide

theorem cond_loss_111_5_5_no_lre_fails :
    lossCondHolds rule_ITA_111_5_5 { facts := [.becomesOrCeasesToBeTaxExemptAtLre] } = false := by
  decide

theorem cond_loss_111_5_5_neither_ground_fails :
    lossCondHolds rule_ITA_111_5_5 { facts := [.subjectToLossRestrictionEvent] } = false := by
  decide

-- 14. ITA-111-9 (s. 111(9)): non-resident loss determination
theorem cond_loss_111_9_non_resident :
    lossCondHolds rule_ITA_111_9 { facts := [.notResidentInCanadaDuringYearOrPart] } = true := by
  decide

theorem cond_loss_111_9_resident :
    lossCondHolds rule_ITA_111_9 {} = false := by
  decide

-- 15. ITA-111-12 (s. 111(12)): foreign currency debt on LRE
theorem cond_loss_111_12_fx_debt_with_gain_or_loss :
    lossCondHolds rule_ITA_111_12 { facts := [.owesForeignCurrencyDebt, .repaymentWouldYieldCapitalGainOrLoss] } = true := by
  decide

theorem cond_loss_111_12_no_fx_debt :
    lossCondHolds rule_ITA_111_12 { facts := [.repaymentWouldYieldCapitalGainOrLoss] } = false := by
  decide

theorem cond_loss_111_12_no_gain_or_loss :
    lossCondHolds rule_ITA_111_12 { facts := [.owesForeignCurrencyDebt] } = false := by
  decide

-- 16. ITA-111.1-1-ORD (s. 111.1(1)): Division C deduction ordering for individuals
theorem cond_loss_111_1_1_ord_individual :
    lossCondHolds rule_ITA_111_1_1_ORD { facts := [.taxpayerIsIndividual] } = true := by
  decide

theorem cond_loss_111_1_1_ord_non_individual :
    lossCondHolds rule_ITA_111_1_1_ORD {} = false := by
  decide

-- 17. ITA-111.1-2-NODUP (s. 111.1(2)): no double deduction under s. 110.6
theorem cond_loss_111_1_2_nodup_s110_61 :
    lossCondHolds rule_ITA_111_1_2_NODUP { facts := [.taxpayerIsIndividual, .gainPortionDeductedUnderS110_61] } = true := by
  decide

theorem cond_loss_111_1_2_nodup_s110_62 :
    lossCondHolds rule_ITA_111_1_2_NODUP { facts := [.taxpayerIsIndividual, .gainPortionDeductedUnderS110_62] } = true := by
  decide

theorem cond_loss_111_1_2_nodup_non_individual :
    lossCondHolds rule_ITA_111_1_2_NODUP { facts := [.gainPortionDeductedUnderS110_61] } = false := by
  decide

theorem cond_loss_111_1_2_nodup_not_previously_deducted :
    lossCondHolds rule_ITA_111_1_2_NODUP { facts := [.taxpayerIsIndividual] } = false := by
  decide

-- 18. ITA-251.2-3 (s. 251.2(3)): all 6 exempt trust equity acquisition paragraphs (a)-(f)
theorem cond_loss_251_2_3_para_a :
    lossCondHolds rule_ITA_251_2_3 { facts := [.trustExceptionParaA_AffiliatedOrDeath] } = true := by
  decide

theorem cond_loss_251_2_3_para_b :
    lossCondHolds rule_ITA_251_2_3 { facts := [.trustExceptionParaB_VariationAffiliated] } = true := by
  decide

theorem cond_loss_251_2_3_para_c :
    lossCondHolds rule_ITA_251_2_3 { facts := [.trustExceptionParaC_CleanAcquirerTransfer] } = true := by
  decide

theorem cond_loss_251_2_3_para_d :
    lossCondHolds rule_ITA_251_2_3 { facts := [.trustExceptionParaD_SameControllerTransfer] } = true := by
  decide

theorem cond_loss_251_2_3_para_e :
    lossCondHolds rule_ITA_251_2_3 { facts := [.trustExceptionParaE_PreMarch21_2013Agreement] } = true := by
  decide

theorem cond_loss_251_2_3_para_f :
    lossCondHolds rule_ITA_251_2_3 { facts := [.trustExceptionParaF_InvestmentFund] } = true := by
  decide

theorem cond_loss_251_2_3_none_apply :
    lossCondHolds rule_ITA_251_2_3 {} = false := by
  decide

-- 19. ITA-256-8 (s. 256(8)): anti-avoidance deemed exercise of para. 251(5)(b) right (all 5 purposes (a)-(e))
theorem cond_loss_256_8_purpose_a :
    lossCondHolds rule_ITA_256_8 { facts := [.acquiredPara251_5_bShareRight, .mainPurposeAvoidLossLimit_256_8_a] } = true := by
  decide

theorem cond_loss_256_8_purpose_b :
    lossCondHolds rule_ITA_256_8 { facts := [.acquiredPara251_5_bShareRight, .mainPurposeAvoidAntiAvoidance_256_8_b] } = true := by
  decide

theorem cond_loss_256_8_purpose_c :
    lossCondHolds rule_ITA_256_8 { facts := [.acquiredPara251_5_bShareRight, .mainPurposeAvoidItcDef_256_8_c] } = true := by
  decide

theorem cond_loss_256_8_purpose_d :
    lossCondHolds rule_ITA_256_8 { facts := [.acquiredPara251_5_bShareRight, .mainPurposeAvoidS251_1_256_8_d] } = true := by
  decide

theorem cond_loss_256_8_purpose_e :
    lossCondHolds rule_ITA_256_8 { facts := [.acquiredPara251_5_bShareRight, .mainPurposeAffectS80_256_8_e] } = true := by
  decide

theorem cond_loss_256_8_no_right_acquired :
    lossCondHolds rule_ITA_256_8 { facts := [.mainPurposeAvoidLossLimit_256_8_a] } = false := by
  decide

theorem cond_loss_256_8_no_avoidance_purpose :
    lossCondHolds rule_ITA_256_8 { facts := [.acquiredPara251_5_bShareRight] } = false := by
  decide
"""


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append("-- Generated by tools/rules_ita-losses.py from its encoded "
                 "rule data. Do not edit by hand.")
    lines.append("-- Income Tax Act (I-3.3): rules slice, losses and carryovers")
    lines.append("-- (ss. 111, 111.1, 251.2(2)-(3), and 256(7)-(8)).")
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("open CaLaw.Rules")
    lines.append("")
    lines.append("namespace CaLaw.Rules.LossesCarryovers")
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
        if r["formula"] is not None:
            lines.append(f"    formula := some ({render_expr(r['formula'])}),")
        else:
            lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"]
        )
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lc = LOSS_CONDS.get(r["id"])
        if lc is not None:
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    lossCond := some ({render_loss_cond(lc)}) }}")
        else:
            lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels "
                 "rules = true := by decide")
    lines.append("theorem provisions_match_sections : "
                 "provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true := by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules = true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve definitionIds "
                 "rules = true := by decide")
    for i, (rid, target, kind) in enumerate(COMBOS):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules "
            f"{lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )
    lines.append("")
    lines.append("private def encodedExceptionTargetsForWords (r : Rule) (w : String) : List String :=")
    lines.append("  (r.overrides.filter (fun o =>")
    lines.append("    o.targetEncoded && o.kind == .exception && o.words == w)).map (fun o => o.target)")
    lines.append("")
    expected_total = sum(len(ts) for ts in ITA_111_5_EXPECTED_EXCEPTION_TARGETS.values())
    group_checks = []
    for words, targets in ITA_111_5_EXPECTED_EXCEPTION_TARGETS.items():
        counts = " && ".join(
            f"ts.count {lean_str(t)} == {n}"
            for t, n in Counter(targets).items()
        )
        group_checks.append(
            f"(let ts := encodedExceptionTargetsForWords rule_ITA_111_5 {lean_str(words)}; "
            f"ts.length == {len(targets)} && {counts})"
        )
    lines.append("theorem ita_111_5_exception_edges_by_paragraph :")
    lines.append(
        "    ((rule_ITA_111_5.overrides.filter (fun o => "
        f"o.targetEncoded && o.kind == .exception)).length == {expected_total}) &&"
    )
    for idx, chk in enumerate(group_checks):
        suffix = " &&" if idx + 1 < len(group_checks) else " = true := by decide"
        lines.append(f"    {chk}{suffix}")
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    for name, stmt in INTERACTIONS:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append(LIFT_THEOREMS_LEAN)
    lines.append("end CaLaw.Rules.LossesCarryovers")
    lines.append("")
    lines.append("namespace CaLaw.Rules")
    lines.append(f"export CaLaw.Rules.LossesCarryovers ({' '.join(names)})")
    lines.append("end CaLaw.Rules")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    return len(lines)


def main():
    cache = json.load(open(CACHE, encoding="utf-8"))
    inst = {i["chapter"]: i for i in cache["en-acts"]}["I-3.3"]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(XML_PATH)
    rules = DATA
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
            failures.append(f"{r['id']}: section {r['section']} not in I-3.3")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for s. {r['section']}")
            continue
        if r["quote"] not in text:
            failures.append(
                f"{r['id']}: quote not verbatim substring of s. {r['section']}"
            )
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(
                    f"{r['id']}: override words for {o['target']} not verbatim "
                    f"substring of s. {r['section']}"
                )
            o["targetEncoded"] = o["target"] in provisions
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} not an encoded definition")
        if r["formula"] is not None:
            check_expr(r["formula"], r["id"], failures)
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    ita_111_5 = next((r for r in rules if r["id"] == "ITA-111-5"), None)
    if ita_111_5 is None:
        failures.append("ITA-111-5 missing from rules")
    else:
        grouped = {}
        for o in ita_111_5["overrides"]:
            if o["targetEncoded"] and o["kind"] == "exception":
                grouped.setdefault(o["words"], []).append(o["target"])
        expected_groups = {
            w: sorted(ts)
            for w, ts in ITA_111_5_EXPECTED_EXCEPTION_TARGETS.items()
        }
        actual_groups = {w: sorted(ts) for w, ts in grouped.items()}
        if actual_groups != expected_groups:
            failures.append(
                "ITA-111-5 encoded exception edges grouped by words do not "
                f"match expected target multisets: got {actual_groups!r}, "
                f"expected {expected_groups!r}"
            )
    cond_ids = {r["id"] for r in rules if r["conditions"]}
    if set(LOSS_CONDS.keys()) != cond_ids:
        failures.append(
            f"LOSS_CONDS mismatch: missing={cond_ids - set(LOSS_CONDS)}, "
            f"extra={set(LOSS_CONDS) - cond_ids}"
        )
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    out_rules = []
    for r in rules:
        entry = dict(r)
        if r["id"] in LOSS_CONDS:
            entry["lossCond"] = LOSS_CONDS[r["id"]]
        out_rules.append(entry)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(out_rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(1 for r in rules for o in r["overrides"] if o["targetEncoded"])
    unencoded_edges = total_edges - encoded_edges
    print(
        f"I-3.3 losses and carryovers regime: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, {unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"rendered LossesCarryovers.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print("all quote, override-words, section, defLink and formula checks pass")


if __name__ == "__main__":
    main()
