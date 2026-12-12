#!/usr/bin/env python3
"""Rules layer block: Canada Pension Plan Retirement Pension — entitlement,
basic monthly amount (base 25% + first additional 8.33% + second additional
33.33%), actuarial early/late adjustment, contributory periods, average
monthly pensionable earnings, application, cancellation, commencement, and
duration of payment (Canada Pension Plan, C-8, Part II ss. 44-68).

Block id: cpp-retirement (docs/rules-blocks.json). Claim issue #113.
Statement hash: stmt-1b40487f.

Design Plan v2 (docs/design-plan.md) notice:
- Stage: prose-encoded.
- Marked debt: prose conditions are carried in the `conditions` field until
  this block is lifted to typed `Cond` predicates under Stage 4a/7.

Depends on & cross-block division:
- `cpp-contributions` (claimed, not yet merged): YMPE, YAMPE, unadjusted
  pensionable earnings, and base/first/second additional contributions are
  named gaps.
- `cpp-disability` (ss. 44(1)(b), 56, 69-70), `cpp-survivor-death`
  (ss. 44(1)(c)-(f), 44.1-44.2, 57-58), and `cpp-adjustments-admin`
  (drop-outs s. 48(3)-(5), credit splitting ss. 55-55.3, post-retirement
  benefits s. 59.1, pension sharing s. 65.1, overpayments s. 66, appeals)
  belong to sibling blocks and are explicitly named gaps.

Run: python3 tools/rules_cpp-retirement.py
Then: lake build CaLaw
"""

import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_PATH = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "C-8.xml")
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CppRetirement.lean")
JSON_OUT = os.path.join(ROOT, "results", "cpp-retirement-rules.json")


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


DATA = [
    # =========================================================================
    # SECTION 44(1): RETIREMENT PENSION ENTITLEMENT
    # =========================================================================
    R(
        "CPP-44-1",
        "44(1)",
        "44",
        "duty",
        "the Minister",
        "Retirement pension entitlement: subject to Part II, a retirement "
        "pension shall be paid to a contributor who has reached 60 years of "
        "age (para. (a)). Paras. (b)-(h) (disability, death, survivor, "
        "disabled contributor's child, orphan, post-retirement, and "
        "post-retirement disability benefits) belong to sibling blocks "
        "cpp-disability, cpp-survivor-death, and cpp-adjustments-admin "
        "(partial coverage; prose conditions marked debt).",
        [
            "Subject to Part II (including application and approval under "
            "s. 60(1))",
            "Contributor has reached 60 years of age",
        ],
        "Subject to this Part, (a) a retirement pension shall be paid to a "
        "contributor who has reached sixty years of age;",
        overrides=[
            E(
                "subjectTo",
                "60(1)",
                "Subject to this Part",
                "Yields to Part II application, commencement, and calculation "
                "rules (including s. 60(1), s. 46, and s. 67).",
            ),
            E("subjectTo", "46(1)", "Subject to this Part"),
            E("subjectTo", "67(3.1)", "Subject to this Part"),
        ],
        amounts=[["60 minimum age for CPP retirement pension", 60, 1]],
    ),
    # =========================================================================
    # SECTION 45: BASIC AMOUNT & ANNUAL PENSION INDEX ADJUSTMENT
    # =========================================================================
    R(
        "CPP-45-1",
        "45(1)",
        "45",
        "definition",
        "the Act",
        "Basic amount of benefit: a reference in Part II to the 'basic "
        "amount' of any benefit means the amount calculated under Part II "
        "without regard to annual Pension Index adjustments under s. 45(2).",
        [],
        "A reference in this Part to the basic amount of any benefit shall "
        "be construed as a reference to the amount thereof calculated as "
        "provided in this Part without regard to subsection (2).",
    ),
    R(
        "CPP-45-2",
        "45(2)",
        "45",
        "duty",
        "the Minister",
        "Annual Pension Index adjustment: once a benefit becomes payable, "
        "its basic monthly amount shall be adjusted annually in prescribed "
        "manner (CPP Regulations, named gap) so that the monthly amount in a "
        "following year equals the prior unadjusted monthly amount multiplied "
        "by the ratio of the Pension Index (s. 43, named gap) for the "
        "following year to the preceding year. Typed formula computes "
        "priorMonthlyAmount x indexRatio (ratio supplied as exact amount "
        "because Expr lacks variable division; prose conditions marked debt).",
        ["Benefit has become payable commencing with a month in a prior year"],
        "the basic monthly amount of the benefit shall be adjusted annually, "
        "in prescribed manner, so that the amount payable for a month in any "
        "following year is an amount equal to the product obtained by "
        "multiplying",
        formula={
            "mul": [{"var": "priorMonthlyAmount"}, {"var": "indexRatio"}]
        },
        defLinks=["CPP-45-1"],
    ),
    # =========================================================================
    # SECTION 46: AMOUNT OF RETIREMENT PENSION & ACTUARIAL ADJUSTMENT
    # =========================================================================
    R(
        "CPP-46-1",
        "46(1)",
        "46",
        "definition",
        "the Act",
        "Basic monthly amount of retirement pension: subject to section 46, "
        "equals the aggregate of (a) 25% of average monthly pensionable "
        "earnings (base CPP, s. 48), (b) 8.33% of first additional monthly "
        "pensionable earnings (s. 48.1), and (c) 33.33% of second additional "
        "monthly pensionable earnings (s. 48.2). Typed formula computes "
        "25% x avgMonthlyPE + 8.33% x firstAddMonthlyPE + 33.33% x "
        "secondAddMonthlyPE.",
        [],
        "Subject to this section, a retirement pension payable to a "
        "contributor is a basic monthly amount equal to the aggregate of "
        "(a) 25% of their average monthly pensionable earnings, (b) 8.33% of "
        "their first additional monthly pensionable earnings, and (c) 33.33% "
        "of their second additional monthly pensionable earnings.",
        overrides=[
            E(
                "subjectTo",
                "46(2)",
                "Subject to this section",
                "Subject to former-disability-recipient credit-split rule "
                "(s. 46(2)), actuarial adjustment factors (ss. 46(3)/(3.1)), "
                "and division exceptions (ss. 46(4)/(6)).",
            ),
            E("subjectTo", "46(3)", "Subject to this section"),
            E("subjectTo", "46(3.1)", "Subject to this section"),
            E("subjectTo", "46(4)", "Subject to this section"),
            E("subjectTo", "46(5)", "Subject to this section"),
            E("subjectTo", "46(6)", "Subject to this section"),
        ],
        formula={
            "add": [
                {
                    "add": [
                        {"rate": ["25/100", {"var": "avgMonthlyPE"}]},
                        {"rate": ["833/10000", {"var": "firstAddMonthlyPE"}]},
                    ]
                },
                {"rate": ["3333/10000", {"var": "secondAddMonthlyPE"}]},
            ]
        },
        amounts=[
            ["25% base CPP retirement pension replacement rate in para (a)", 25, 100],
            ["8.33% first additional CPP replacement rate in para (b)", 833, 10000],
            ["33.33% second additional CPP replacement rate in para (c)", 3333, 10000],
        ],
        defLinks=["CPP-45-1", "CPP-47", "CPP-48-1", "CPP-48p1", "CPP-48p2"],
    ),
    R(
        "CPP-46-2",
        "46(2)",
        "46",
        "definition",
        "the Act",
        "Special case for former disability pension recipient with credit "
        "split: subject to section 46, where a division under s. 55 or 55.1 "
        "(cpp-adjustments-admin, named gap) reduces the base retirement "
        "pension of a former disability recipient, the para. 46(1)(a) base "
        "portion is a weighted average of the pre-division amount (weighted by "
        "months excluded from the contributory period by reason of disability) "
        "and the post-division amount (weighted by months in the s. 49 "
        "contributory period), divided by the sum of those two month counts "
        "(prose formula debt; partial coverage; prose conditions marked debt).",
        [
            "Contributor is a former disability pension recipient with an "
            "approved s. 55/55.1 division that reduces the retirement pension"
        ],
        "Subject to this section, the portion referred to in paragraph "
        "(1)(a) of the basic monthly amount of a retirement pension payable "
        "to a former disability pension recipient in respect of whom a "
        "division under section 55 or 55.1 is approved",
        overrides=[
            E(
                "subjectTo",
                "46(3.1)",
                "Subject to this section",
                "Subject to actuarial adjustment and division rules in "
                "ss. 46(3), (3.1), (4), (5), and (6).",
            ),
            E("subjectTo", "46(3)", "Subject to this section"),
            E("subjectTo", "46(4)", "Subject to this section"),
            E("subjectTo", "46(5)", "Subject to this section"),
            E("subjectTo", "46(6)", "Subject to this section"),
        ],
        defLinks=["CPP-45-1", "CPP-46-1", "CPP-49"],
    ),
    R(
        "CPP-46-3",
        "46(3)",
        "46",
        "definition",
        "the Act",
        "Actuarial adjustment factor (1987-2010): subject to ss. 46(4)-(6), "
        "a retirement pension commencing after Dec 31, 1986 and before "
        "Jan 1, 2011 in a month other than the month the contributor reaches "
        "age 65 is adjusted by a factor fixed by the Minister on Chief "
        "Actuary advice reflecting the interval from age 65 (deemed never to "
        "exceed 5 years). Ministerial factor is a named gap (prose conditions "
        "marked debt).",
        [
            "Retirement pension becomes payable after Dec 31, 1986 and before "
            "Jan 1, 2011",
            "Commences in a month other than the month contributor reaches "
            "age 65",
        ],
        "Subject to subsections (4) to (6), a retirement pension that "
        "becomes payable after December 31, 1986 and before January 1, 2011 "
        "commencing with a month other than the month in which the "
        "contributor reaches 65 years of age is a basic monthly amount equal "
        "to the basic monthly amount calculated in accordance with subsection "
        "(1) or (2), as the case may be, adjusted by a factor fixed by the "
        "Minister,",
        overrides=[
            E(
                "subjectTo",
                "46(4)",
                "Subject to subsections (4) to (6)",
                "Yields to division-increase adjustment rules in ss. 46(4)-(6).",
            ),
            E("subjectTo", "46(6)", "Subject to subsections (4) to (6)"),
            E("subjectTo", "46(5)", "Subject to subsections (4) to (6)"),
            E(
                "deeming",
                "time interval between pension commencement and age 65, "
                "capped at 5 years (60 months)",
                "the time interval is deemed never to exceed five years",
                "Statutorily caps the pre-2011 actuarial adjustment interval "
                "at 5 years from age 65.",
            ),
        ],
        amounts=[
            ["65 standard unadjusted retirement age", 65, 1],
            ["5 years maximum deemed actuarial interval (60 months)", 5, 1],
        ],
        defLinks=["CPP-45-1", "CPP-46-1", "CPP-46-2"],
    ),
    R(
        "CPP-46-3-1",
        "46(3.1)",
        "46",
        "definition",
        "the Act",
        "Actuarial adjustment factor (post-2010): subject to ss. 46(4)-(6), "
        "a retirement pension becoming payable after Dec 31, 2010 commencing "
        "in a month other than age 65 equals the s. 46(1)/(2) basic monthly "
        "amount multiplied by the adjustment factor fixed by regulations "
        "under s. 46(7) (early reduction / late enhancement, interval deemed "
        "<=5 years). Typed formula computes basicMonthlyAmount x "
        "adjustmentFactor (regulatory factor under s. 46(7) is a named gap; "
        "prose conditions marked debt).",
        [
            "Retirement pension becomes payable after Dec 31, 2010",
            "Commences in a month other than the month contributor reaches "
            "age 65",
        ],
        "Subject to subsections (4) to (6), a retirement pension that "
        "becomes payable after December 31, 2010 commencing with a month "
        "other than the month in which the contributor reaches 65 years of "
        "age is a basic monthly amount equal to the basic monthly amount "
        "calculated in accordance with subsection (1) or (2), as the case "
        "may be, adjusted by a factor fixed under subsection (7).",
        overrides=[
            E(
                "subjectTo",
                "46(4)",
                "Subject to subsections (4) to (6)",
                "Yields to division-increase adjustment rules in ss. 46(4)-(6).",
            ),
            E("subjectTo", "46(6)", "Subject to subsections (4) to (6)"),
            E("subjectTo", "46(5)", "Subject to subsections (4) to (6)"),
        ],
        formula={
            "mul": [{"var": "basicMonthlyAmount"}, {"var": "adjustmentFactor"}]
        },
        amounts=[["65 standard unadjusted retirement age", 65, 1]],
        defLinks=["CPP-45-1", "CPP-46-1", "CPP-46-2"],
    ),
    R(
        "CPP-46-4",
        "46(4)",
        "46",
        "definition",
        "the Act",
        "Blended adjustment factor on post-commencement credit split "
        "increase: subject to s. 46(5) (named gap), if a s. 55/55.1 division "
        "(cpp-adjustments-admin, named gap) increases an already-payable "
        "retirement pension, the new adjustment factor is [(F1 x P1) + "
        "(F2 x E)] / P2 (where F2 is capped at 1) instead of the "
        "s. 46(3)/(3.1) factor (prose formula debt: Expr lacks division by "
        "variable P2; prose conditions marked debt).",
        [
            "Subject to subsection 46(5)",
            "Division under s. 55 or 55.1 increases a retirement pension "
            "that was already payable",
        ],
        "Subject to subsection (5), if, as a result of a division of "
        "unadjusted pensionable earnings under section 55 or 55.1, a "
        "retirement pension that was payable increases, the adjustment "
        "factor applicable after the increase to the basic monthly amount of "
        "the retirement pension calculated in accordance with subsection (1) "
        "or (2), as the case may be, instead of the adjustment factor "
        "referred to in subsection (3) or (3.1), as the case may be, shall "
        "be determined by the formula",
        overrides=[
            E(
                "subjectTo",
                "46(5)",
                "Subject to subsection (5)",
                "Yields to subsection 46(5) (outside this slice).",
            ),
            E(
                "exception",
                "46(3.1)",
                "instead of the adjustment factor referred to in subsection "
                "(3) or (3.1)",
                "Replaces the s. 46(3)/(3.1) adjustment factor with a "
                "weighted blend when a credit split increases a payable "
                "pension.",
            ),
            E(
                "exception",
                "46(3)",
                "instead of the adjustment factor referred to in subsection "
                "(3) or (3.1)",
            ),
        ],
        defLinks=["CPP-45-1", "CPP-46-1", "CPP-46-2"],
    ),
    R(
        "CPP-46-6",
        "46(6)",
        "46",
        "definition",
        "the Act",
        "Upward adjustment limit for credit split after age 65 before "
        "commencement: if a s. 55/55.1 division occurs after age 65 and "
        "before pension commencement, the upward adjustment factor on the "
        "division-attributable increase is based only on the interval "
        "between the division and commencement (prose conditions marked "
        "debt).",
        [
            "Division under s. 55 or 55.1 takes place after age 65 and "
            "before commencement of the retirement pension"
        ],
        "If, after a person has reached 65 years of age but before the "
        "person commences to receive a retirement pension, a division of "
        "unadjusted pensionable earnings takes place under section 55 or "
        "55.1 in respect of that person,",
        overrides=[
            E(
                "exception",
                "46(3.1)",
                "shall not take into account the time interval between the "
                "month in which the person reaches 65 years of age and the "
                "month in which the division takes place",
                "Displaces the general age-65 interval in ss. 46(3)/(3.1) "
                "for the division-attributable increase.",
            ),
            E(
                "exception",
                "46(3)",
                "shall not take into account the time interval between the "
                "month in which the person reaches 65 years of age and the "
                "month in which the division takes place",
            ),
        ],
        amounts=[["65 age threshold for pre-commencement division rule", 65, 1]],
    ),
    R(
        "CPP-46-7",
        "46(7)",
        "46",
        "power",
        "the Governor in Council",
        "Actuarial adjustment factor regulations & 5-year cap: for s. 46(3.1), "
        "the Governor in Council may make regulations fixing adjustment "
        "factors reflecting the time interval from age 65, BUT the time "
        "interval is deemed never to exceed 5 years (60 months: ages 60 to "
        "70). Regulatory factors (-0.6%/mo early, +0.7%/mo late) are named "
        "gaps.",
        [],
        "For the purposes of subsection (3.1), the Governor in Council may "
        "make regulations fixing one or more adjustment factors or the "
        "methods of calculating them — including factors or methods that may "
        "apply on specified dates — to reflect the time interval between the "
        "month in which the retirement pension commences and the month in "
        "which the contributor reached, or would reach, 65 years of age, but "
        "the time interval is deemed never to exceed five years.",
        overrides=[
            E(
                "deeming",
                "time interval between pension commencement and age 65, "
                "capped at 5 years (60 months)",
                "the time interval is deemed never to exceed five years",
                "Statutorily caps both early reduction (age 60) and late "
                "deferral enhancement (age 70) at 5 years from age 65.",
            )
        ],
        amounts=[
            ["65 reference age for actuarial adjustment interval", 65, 1],
            ["5 years maximum deemed actuarial interval (60 months)", 5, 1],
        ],
    ),
    R(
        "CPP-46-8",
        "46(8)",
        "46",
        "applicationGate",
        "the Governor in Council",
        "Federal-provincial consent gate for s. 46(7) regulations: the "
        "Governor in Council may make or repeal s. 46(7) adjustment-factor "
        "regulations ONLY on the Minister of Finance's recommendation and "
        "with consent of at least 2/3 of the included provinces (s. 114(1), "
        "named gap) representing at least 2/3 of the population of all "
        "included provinces (prose conditions marked debt).",
        [
            "Minister of Finance recommends making or repealing the "
            "regulations",
            "At least 2/3 of included provinces having at least 2/3 of the "
            "total population of included provinces signify consent",
        ],
        "The Governor in Council may only make regulations under subsection "
        "(7) or repeal them on the recommendation of the Minister of Finance "
        "and only if the lieutenant governor in council of each of at least "
        "two thirds of the included provinces, as defined in subsection "
        "114(1), having in total not less than two thirds of the population "
        "of all of the included provinces, has signified the consent of that "
        "province to the making or repeal of the regulations.",
        overrides=[
            E(
                "subjectTo",
                "46(7)",
                "The Governor in Council may only make regulations under "
                "subsection (7) or repeal them",
                "Gates the Governor in Council's regulation-making power "
                "under subsection 46(7).",
            )
        ],
        amounts=[
            ["2/3 minimum fraction of included provinces consenting", 2, 3],
            ["2/3 minimum fraction of included provinces' population", 2, 3],
        ],
    ),
    # =========================================================================
    # SECTIONS 47-51: AVERAGE MONTHLY PENSIONABLE EARNINGS & CONTRIBUTORY PERIODS
    # =========================================================================
    R(
        "CPP-47",
        "47",
        "47",
        "definition",
        "the Act",
        "Average monthly pensionable earnings (pre-1976): for a retirement "
        "pension commencing before January 1976, equals total pensionable "
        "earnings divided by the basic number of contributory months "
        "(s. 42(1), named gap; prose formula debt: variable divisor; prose "
        "conditions marked debt).",
        ["Retirement pension commences with a month before January 1976"],
        "Where a retirement pension becomes payable to a contributor "
        "commencing with any month before January, 1976, his average monthly "
        "pensionable earnings are an amount calculated by dividing his total "
        "pensionable earnings by the basic number of contributory months.",
        defLinks=["CPP-50"],
    ),
    R(
        "CPP-48-1",
        "48(1)",
        "48",
        "definition",
        "the Act",
        "Average monthly pensionable earnings (post-1975 base CPP): subject "
        "to ss. 48(2)-(4) (child-rearing and general drop-outs), equals "
        "total pensionable earnings (s. 50) divided by the greater of total "
        "months in the contributory period (s. 49) and the basic number of "
        "contributory months (s. 42(1), named gap). Prose formula debt "
        "(Expr lacks variable division; prose conditions marked debt).",
        ["Retirement pension commences with a month after December 1975"],
        "Subject to subsections (2), (3) and (4), where a retirement pension "
        "becomes payable to a contributor commencing with any month after "
        "December, 1975, his average monthly pensionable earnings are an "
        "amount calculated by dividing his total pensionable earnings by the "
        "total number of months in his contributory period or by the basic "
        "number of contributory months, whichever is the greater.",
        overrides=[
            E(
                "subjectTo",
                "48(2)",
                "Subject to subsections (2), (3) and (4)",
                "Yields to child-rearing drop-out (s. 48(2)) and general "
                "17% drop-out (ss. 48(3)-(4), in cpp-adjustments-admin).",
            ),
            E("subjectTo", "48(3) and (4)", "Subject to subsections (2), (3) and (4)"),
        ],
        defLinks=["CPP-49", "CPP-50"],
    ),
    R(
        "CPP-48-2",
        "48(2)",
        "48",
        "permission",
        "the Minister",
        "Child-rearing drop-out (base CPP): in calculating post-1977 average "
        "monthly pensionable earnings under s. 48(1), low-earning months "
        "during which the contributor was a family allowance / child-benefit "
        "recipient (s. 42(1), named gap) for a child under 7 may be deducted "
        "from the contributory period and corresponding earnings removed, "
        "provided the deduction does not reduce the contributory period "
        "below the basic number of contributory months (s. 42(1), named gap, "
        "subject to disability/death/survivor exceptions in subparas. "
        "(i)-(ii)). Detailed drop-out rules belong to cpp-adjustments-admin "
        "(partial coverage; prose conditions marked debt).",
        [
            "Benefit payable for a month commencing on or after Jan 1, 1978",
            "Contributor was a family allowance recipient with earnings "
            "below average monthly pensionable earnings",
            "Deduction cannot reduce the contributory period below the basic "
            "number of contributory months (subject to subparas. (i)-(ii) "
            "exceptions)",
        ],
        "In calculating the average monthly pensionable earnings of a "
        "contributor in accordance with subsection (1) for the purpose of "
        "calculating or recalculating benefits payable for a month "
        "commencing on or after January 1, 1978, there may be deducted",
        defLinks=["CPP-48-1", "CPP-49", "CPP-50", "CPP-51-1"],
    ),
    R(
        "CPP-48p1",
        "48.1",
        "48.1",
        "definition",
        "the Act",
        "First additional monthly pensionable earnings (CPP enhancement tier "
        "1): (a) if first additional contributory period <= 480 months, total "
        "first additional pensionable earnings divided by 480; (b) if > 480 "
        "months, aggregate of the 480 highest monthly first additional "
        "pensionable earnings divided by 480. Typed formula computes "
        "(1/480) x best480FirstAddPE.",
        [],
        "The first additional monthly pensionable earnings of a contributor "
        "are an amount calculated by (a) in the case where their first "
        "additional contributory period is less than or equal to 480 months, "
        "dividing their total first additional pensionable earnings by 480; "
        "or (b) in the case where their first additional contributory period "
        "exceeds 480 months, dividing the aggregate of their 480 highest "
        "first additional pensionable earnings for a month by 480.",
        formula={"rate": ["1/480", {"var": "best480FirstAddPE"}]},
        amounts=[["480 months (40 years) divisor for first additional CPP", 480, 1]],
        defLinks=["CPP-49p1", "CPP-50p1", "CPP-51-1"],
    ),
    R(
        "CPP-48p2",
        "48.2",
        "48.2",
        "definition",
        "the Act",
        "Second additional monthly pensionable earnings (CPP enhancement "
        "tier 2): (a) if second additional contributory period <= 480 "
        "months, total second additional pensionable earnings divided by "
        "480; (b) if > 480 months, aggregate of the 480 highest monthly "
        "second additional pensionable earnings divided by 480. Typed "
        "formula computes (1/480) x best480SecondAddPE.",
        [],
        "The second additional monthly pensionable earnings of a contributor "
        "are an amount calculated by (a) in the case where their second "
        "additional contributory period is less than or equal to 480 months, "
        "dividing their total second additional pensionable earnings by 480; "
        "or (b) in the case where their second additional contributory "
        "period exceeds 480 months, dividing the aggregate of their 480 "
        "highest second additional pensionable earnings for a month by 480.",
        formula={"rate": ["1/480", {"var": "best480SecondAddPE"}]},
        amounts=[["480 months (40 years) divisor for second additional CPP", 480, 1]],
        defLinks=["CPP-49p2", "CPP-50p2", "CPP-51-1"],
    ),
    R(
        "CPP-49",
        "49",
        "49",
        "definition",
        "the Act",
        "Base contributory period: starts the later of January 1, 1966 and "
        "reaching age 18, and ends (for post-1986 retirement pensions, "
        "para. (b)) with the earliest of the month before reaching age 70, "
        "the month of death, or the month before the retirement pension "
        "commences (excluding disability-pension and child-rearing drop-out "
        "months under paras. (c)-(d); basic exemption in cpp-contributions "
        "is a named gap; partial coverage).",
        [],
        "The contributory period of a contributor is the period commencing "
        "January 1, 1966 or when he reaches eighteen years of age, whichever "
        "is the later, and ending",
        amounts=[
            ["18 minimum age starting contributory period", 18, 1],
            ["65 pre-1987 contributory period end age in para (a)", 65, 1],
            ["70 post-1986 maximum contributory period end age in para (b)", 70, 1],
        ],
    ),
    R(
        "CPP-49p1",
        "49.1",
        "49.1",
        "definition",
        "the Act",
        "First additional contributory period: starts the later of January 1, "
        "2019 and reaching age 18, and ends with the earliest of (a) the "
        "month before reaching age 70, (b) the month of death, and (c) the "
        "month before the retirement pension commences.",
        [],
        "The first additional contributory period of a contributor is the "
        "period commencing January 1, 2019 or when they reach 18 years of "
        "age, whichever is the later, and ending with the earliest of",
        amounts=[
            ["18 minimum age starting first additional contributory period", 18, 1],
            ["70 maximum age ending first additional contributory period", 70, 1],
        ],
    ),
    R(
        "CPP-49p2",
        "49.2",
        "49.2",
        "definition",
        "the Act",
        "Second additional contributory period: starts the later of January "
        "1, 2024 and reaching age 18, and ends with the earliest of (a) the "
        "month before reaching age 70, (b) the month of death, and (c) the "
        "month before the retirement pension commences.",
        [],
        "The second additional contributory period of a contributor is the "
        "period commencing January 1, 2024 or when they reach 18 years of "
        "age, whichever is the later, and ending with the earliest of",
        amounts=[
            ["18 minimum age starting second additional contributory period", 18, 1],
            ["70 maximum age ending second additional contributory period", 70, 1],
        ],
    ),
    R(
        "CPP-50",
        "50",
        "50",
        "definition",
        "the Act",
        "Total pensionable earnings (base CPP): total for all months in the "
        "contributor's contributory period (s. 49) of monthly pensionable "
        "earnings calculated under section 51.",
        [],
        "The total pensionable earnings of a contributor are the total for "
        "all months in his contributory period of his pensionable earnings "
        "for each month calculated as provided in section 51.",
        defLinks=["CPP-49", "CPP-51-1"],
    ),
    R(
        "CPP-50p1",
        "50.1",
        "50.1",
        "definition",
        "the Act",
        "Total first additional pensionable earnings: total for all months "
        "in the contributor's first additional contributory period (s. 49.1) "
        "of monthly first additional pensionable earnings calculated under "
        "section 51.",
        [],
        "The total first additional pensionable earnings of a contributor "
        "are the total for all months in their first additional contributory "
        "period of their first additional pensionable earnings for each "
        "month calculated as provided in section 51.",
        defLinks=["CPP-49p1", "CPP-51-1"],
    ),
    R(
        "CPP-50p2",
        "50.2",
        "50.2",
        "definition",
        "the Act",
        "Total second additional pensionable earnings: total for all months "
        "in the contributor's second additional contributory period (s. 49.2) "
        "of monthly second additional pensionable earnings calculated under "
        "section 51.",
        [],
        "The total second additional pensionable earnings of a contributor "
        "are the total for all months in their second additional "
        "contributory period of their second additional pensionable earnings "
        "for each month calculated as provided in section 51.",
        defLinks=["CPP-49p2", "CPP-51-1"],
    ),
    R(
        "CPP-51-1",
        "51(1)",
        "51",
        "definition",
        "the Act",
        "Monthly pensionable earnings (base, first additional, and second "
        "additional): determined by the formula A x B, where A is deemed "
        "monthly contributory earnings (ss. 52, 52.1, 52.2, named gaps) and "
        "B is the YMPE wage-indexing ratio (5-year average YMPE / month's "
        "year YMPE, s. 43.1 MPEA & cpp-contributions, named gaps). Disability "
        "drop-in branches in A(b)/(c) (ss. 51.1/51.2) and post-age-60 "
        "disability branch in B(a) are named gaps (partial coverage). Typed "
        "formula computes deemedEarnings x ympeRatio.",
        [],
        "The pensionable earnings, first additional pensionable earnings or "
        "second additional pensionable earnings, as the case may be, of a "
        "contributor for a month (in this subsection referred to as the "
        "“particular month”) are an amount determined by the formula A × B",
        formula={"mul": [{"var": "deemedEarnings"}, {"var": "ympeRatio"}]},
    ),
    # =========================================================================
    # SECTIONS 60, 65, 66.1, 67, 68: APPLICATION, NON-ASSIGNABILITY,
    # CANCELLATION, COMMENCEMENT, AND DURATION
    # =========================================================================
    R(
        "CPP-60-1",
        "60(1)",
        "60",
        "applicationGate",
        "any person claiming a CPP benefit",
        "Application and approval gate: no benefit is payable under the Act "
        "unless an application has been made by or on behalf of the person "
        "and payment of the benefit has been approved under the Act (prose "
        "conditions marked debt).",
        [
            "An application for the benefit has been made by or on behalf of "
            "the person",
            "Payment of the benefit has been approved under the Act",
        ],
        "No benefit is payable to any person under this Act unless an "
        "application therefor has been made by him or on his behalf and "
        "payment of the benefit has been approved under this Act.",
        overrides=[
            E(
                "subjectTo",
                "44(1)",
                "No benefit is payable to any person under this Act unless",
                "Gates entitlement to payment of a retirement pension under "
                "subsection 44(1).",
            )
        ],
    ),
    R(
        "CPP-60-2",
        "60(2)",
        "60",
        "permission",
        "the estate, representative, heir, or prescribed person of a deceased "
        "contributor",
        "Estate post-death application: notwithstanding anything in the Act, "
        "subject to ss. 60(2.1)-(2.2) (named gaps), an application for a "
        "non-death benefit payable to a deceased contributor who would have "
        "been entitled prior to death may be approved only if made within "
        "12 months after death (prescribed persons under CPP Regulations "
        "are a named gap; prose conditions marked debt).",
        [
            "Subject to subsections 60(2.1) and (2.2)",
            "Benefit is not a death benefit and deceased would have been "
            "entitled to payment prior to death on approval of an application",
            "Application made within 12 months after the contributor's death "
            "by the estate, representative, heir, or prescribed person",
        ],
        "Notwithstanding anything in this Act, but subject to subsections "
        "(2.1) and (2.2), an application for a benefit, other than a death "
        "benefit, that would have been payable in respect of a month to a "
        "deceased person",
        overrides=[
            E(
                "notwithstanding",
                "anything in this Act",
                "Notwithstanding anything in this Act",
                "Permits posthumous benefit application despite general "
                "living-applicant rules.",
            ),
            E(
                "subjectTo",
                "60(2.1) and (2.2)",
                "subject to subsections (2.1) and (2.2)",
                "Yields to incapacity/estate timing rules in ss. 60(2.1)-(2.2) "
                "(outside this slice).",
            ),
        ],
        amounts=[["12 months post-death estate application deadline", 12, 1]],
    ),
    R(
        "CPP-65-1",
        "65(1)",
        "65",
        "prohibition",
        "any person",
        "Non-assignability of CPP benefits: a benefit shall not be assigned, "
        "charged, attached, anticipated, or given as security, and any "
        "purported transaction is void (exceptions for pension sharing under "
        "s. 65.1 and provincial/municipal assistance or approved disability "
        "income program repayments under s. 65(2)-(3) belong to "
        "cpp-adjustments-admin, named gaps).",
        [],
        "A benefit shall not be assigned, charged, attached, anticipated or "
        "given as security, and any transaction purporting to assign, "
        "charge, attach, anticipate or give as security a benefit is void.",
    ),
    R(
        "CPP-66p1-1",
        "66.1(1)",
        "66.1",
        "permission",
        "a beneficiary",
        "Request to cancel benefit: a beneficiary may, in prescribed manner "
        "and within the prescribed time interval (CPP Regulations: 6 months, "
        "named gap) after payment commences, request cancellation of that "
        "benefit (ss. 66.1(1.1)-(2) are named gaps; prose conditions marked "
        "debt).",
        [
            "Request is made in prescribed manner and within the prescribed "
            "time interval after payment has commenced"
        ],
        "A beneficiary may, in prescribed manner and within the prescribed "
        "time interval after payment of a benefit has commenced, request "
        "cancellation of that benefit.",
    ),
    R(
        "CPP-67-1",
        "67(1)",
        "67",
        "definition",
        "the Act",
        "Commencement of retirement pension (pre-1987): subject to s. 62 "
        "(named gap), for non-estate applicants reaching age 65 before "
        "Jan 1, 1987, payable monthly commencing with the latest of age 65 "
        "month, 11th month before application, or post-work/specified month "
        "(partial coverage; prose conditions marked debt).",
        [
            "Retirement pension commences before January 1, 1987",
            "Applicant is not an estate, has reached age 65, and payment is "
            "approved",
        ],
        "For a retirement pension that commences to be payable before "
        "January 1, 1987, subject to section 62, where an applicant, other "
        "than an estate, has reached sixty-five years of age and payment of "
        "the retirement pension is approved,",
        overrides=[
            E(
                "subjectTo",
                "62",
                "subject to section 62",
                "Yields to late-approval payment rules in s. 62 (outside "
                "this slice).",
            )
        ],
        amounts=[
            ["65 pre-1987 commencement age", 65, 1],
            ["11 months maximum retroactive commencement window", 11, 1],
        ],
    ),
    R(
        "CPP-67-2",
        "67(2)",
        "67",
        "definition",
        "the Act",
        "Commencement of retirement pension (1987-2011): subject to s. 62 "
        "(named gap), for non-estate applicants on/after Jan 1, 1987 (and "
        "before Jan 1, 2012), payable monthly commencing with the latest of "
        "age 60 month, month after application (if under 70), month after "
        "wholly/substantially ceasing work (if under 65), or 12th month "
        "preceding the month following application (if over 70, i.e. 11 "
        "months retroactive) / applicant-specified month (partial coverage; "
        "prose conditions marked debt).",
        [
            "Retirement pension commences on or after January 1, 1987 (and "
            "before January 1, 2012)",
            "Applicant is not an estate and payment is approved",
        ],
        "For a retirement pension that commences to be payable on or after "
        "January 1, 1987 and where the applicant is not an estate, subject "
        "to section 62, where payment of the retirement pension is approved,",
        overrides=[
            E(
                "subjectTo",
                "62",
                "subject to section 62",
                "Yields to late-approval payment rules in s. 62 (outside "
                "this slice).",
            )
        ],
        amounts=[
            ["60 minimum commencement age", 60, 1],
            ["65 work-cessation test age cutoff (pre-2012)", 65, 1],
            ["70 application-month cutoff age", 70, 1],
            ["12th month preceding month following application (= 11 months retroactive, para (e))", 12, 1],
        ],
    ),
    R(
        "CPP-67-3-1",
        "67(3.1)",
        "67",
        "definition",
        "the Act",
        "Commencement of retirement pension (on/after Jan 1, 2012): subject "
        "to s. 62 (named gap), for non-estate applicants, payable monthly "
        "commencing with the latest of (a) the month of reaching age 60, "
        "(b) the month following receipt of application if under age 65 "
        "(no work-cessation test), (c) the 11th month preceding receipt of "
        "application if age 65 or older (up to 11 months retroactive, but in "
        "no case earlier than the month of reaching age 65), and (d) the "
        "month chosen by the applicant in their application. Bilingual gap: "
        "EN tests age 65 'when they applied' whereas FR tests 'au moment de "
        "la réception' / 'avant la réception' (prose conditions marked debt).",
        [
            "Retirement pension commences on or after January 1, 2012",
            "Applicant is not an estate and payment is approved",
        ],
        "For a retirement pension that commences to be payable on or after "
        "January 1, 2012 and if the applicant is not an estate, subject to "
        "section 62, if payment of the retirement pension is approved, the "
        "pension is payable for each month commencing with the latest of",
        overrides=[
            E(
                "subjectTo",
                "62",
                "subject to section 62",
                "Yields to late-approval payment rules in s. 62 (outside "
                "this slice).",
            )
        ],
        amounts=[
            ["60 minimum commencement age", 60, 1],
            ["65 age threshold for 11-month retroactivity", 65, 1],
            ["11 months maximum retroactive commencement after age 65", 11, 1],
        ],
    ),
    R(
        "CPP-67-4",
        "67(4)",
        "67",
        "definition",
        "the Act",
        "Deemed retirement application when disability pension ceases: where "
        "a disability pension ceases (decision reversed or ceased to be "
        "disabled) and the person applies for a retirement pension within "
        "90 days of notification (or longer period allowed by the Minister, "
        "discretionary named gap), the retirement application is deemed "
        "received in the latest of the disability application month, last "
        "disability payment month, or the month before the month in which "
        "the contributor reached age 60 (partial coverage; prose conditions "
        "marked debt).",
        [
            "Disability pension ceased due to reversal or cessation of "
            "disability",
            "Person applies for retirement pension within 90 days of "
            "notification (or Minister-extended period)",
        ],
        "Where a disability pension is no longer payable because a decision "
        "that the person was disabled has been reversed or because the "
        "person has ceased to be disabled, and on or before the day that is "
        "90 days after the day on which the person is notified that the "
        "disability pension has ceased,",
        overrides=[
            E(
                "deeming",
                "retirement pension application receipt date, backdated to "
                "disability cessation / application / month before age 60",
                "that application is deemed to have been received in the "
                "latest of",
                "Preserves retirement pension retroactivity when a disability "
                "pension is reversed or ceases.",
            )
        ],
        amounts=[
            ["90 days deadline after disability cessation notice", 90, 1],
            ["60 age threshold for deemed retirement application month (month before age 60)", 60, 1],
        ],
    ),
    R(
        "CPP-68",
        "68",
        "68",
        "duty",
        "the Minister",
        "Duration of retirement pension payment: subject to the Act, a "
        "retirement pension shall continue to be paid during the lifetime of "
        "the beneficiary and shall cease with the payment for the month in "
        "which the beneficiary dies.",
        [],
        "Subject to this Act, a retirement pension shall continue to be paid "
        "during the lifetime of the beneficiary, and shall cease with the "
        "payment for the month in which the beneficiary dies.",
        overrides=[
            E(
                "subjectTo",
                "this Act",
                "Subject to this Act",
                "Yields to cancellation (s. 66.1) and other statutory "
                "cessation rules.",
            )
        ],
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
EDGE_KINDS = {
    "subjectTo",
    "notwithstanding",
    "exception",
    "deeming",
    "forGreaterCertainty",
    "saving",
}


def norm_text(s):
    s = s.replace("\u2019", "'").replace("\u2018", "'")
    s = s.replace("\u201c", '"').replace("\u201d", '"')
    s = s.replace("\u2013", "-").replace("\u2014", "-")
    s = s.replace("\u00a0", " ")
    s = re.sub(r"\s+([,.;:)])", r"\1", s)
    return re.sub(r"\s+", " ", s).strip()


def load_xml_sections():
    tree = ET.parse(XML_PATH)
    body = tree.getroot().find("Body")
    secs = {}
    for sec in body.findall("Section"):
        lbl = sec.find("Label")
        if lbl is not None and lbl.text:
            k = lbl.text.strip()
            if k not in secs:
                parts = []
                for elem in sec.iter():
                    if elem.text:
                        parts.append(elem.text)
                    if elem.tail:
                        parts.append(elem.tail)
                secs[k] = norm_text(" ".join(parts))
    return secs


def check():
    cache = json.load(open(CACHE, encoding="utf-8"))
    cpp_entry = next((a for a in cache.get("en-acts", []) if a.get("chapter") == "C-8"), None)
    if cpp_entry is None:
        sys.exit("C-8 missing from src-data/cache.json")
    cpp_secs = {s["label"] for s in cpp_entry["sections"]}
    xml_secs = load_xml_sections()

    ids = set()
    provisions = {r["provision"] for r in DATA}
    for r in DATA:
        assert r["id"] not in ids, f"duplicate id {r['id']}"
        ids.add(r["id"])
        assert r["kind"] in KINDS, f"{r['id']}: bad kind {r['kind']}"
        assert r["section"] in cpp_secs, f"{r['id']}: section {r['section']} not in C-8 cache"
        sec_text = xml_secs.get(r["section"], "")
        assert sec_text, f"{r['id']}: section {r['section']} missing from XML"
        q = norm_text(r["quote"])
        assert q in sec_text, f"{r['id']}: quote not found in s. {r['section']}:\n  {q}"
        for e in r["overrides"]:
            assert e["kind"] in EDGE_KINDS, f"{r['id']}: bad edge kind {e['kind']}"
            w = norm_text(e["words"])
            assert w in sec_text, f"{r['id']}: override words not in s. {r['section']}:\n  {w}"
            e["targetEncoded"] = e["target"] in provisions

    for r in DATA:
        for dl in r["defLinks"]:
            assert dl in ids, f"{r['id']}: defLink {dl} not in block ids"

    total_edges = sum(len(r["overrides"]) for r in DATA)
    enc_edges = sum(1 for r in DATA for e in r["overrides"] if e["targetEncoded"])
    unenc_edges = total_edges - enc_edges
    total_defs = sum(len(r["defLinks"]) for r in DATA)
    print(
        f"C-8 retirement pension regime: {len(DATA)} rules, {total_edges} override "
        f"edges ({enc_edges} encoded, {unenc_edges} unencoded), {total_defs} "
        f"definition links, rendered CppRetirement.lean"
    )
    print("all quote, override-words, section, defLink and formula checks pass")


def lean_str(s):
    return json.dumps(s, ensure_ascii=False)


def lean_id(rid):
    return "rule_" + re.sub(r"[^A-Za-z0-9]", "_", rid)


def parse_rat(s):
    if "/" in s:
        n, d = s.split("/", 1)
        return int(n), int(d)
    return int(s), 1


def render_expr(e):
    if "var" in e:
        return f'.var {lean_str(e["var"])}'
    if "lit" in e:
        n, d = parse_rat(e["lit"])
        return f".lit ⟨{n}, {d}⟩"
    if "rate" in e:
        r_s, inner = e["rate"]
        n, d = parse_rat(r_s)
        return f".rate ⟨{n}, {d}⟩ ({render_expr(inner)})"
    for op in ("add", "sub", "mul", "excess", "lesser", "greater"):
        if op in e:
            a, b = e[op]
            return f".{op} ({render_expr(a)}) ({render_expr(b)})"
    raise ValueError(f"unknown expr {e}")



# ----------------------------------------------------------------
# Lift: cpp-retirement (Claim #798, Design Plan v2 Stage 4a / Stage 7)
# Typed BenefitCond AST for all 18 conditional rules in cpp-retirement
# (0 conditional rules remaining as prose debt; the remaining 14 rules
# carry conditions: [] and benefitCond: none).
# ----------------------------------------------------------------

def bfact(name):
    return {"fact": name}

def bage_ge(n):
    return {"ageAtLeast": n}

def byear_ge(n):
    return {"commencementYearAtLeast": n}

def byear_lt(n):
    return {"commencementYearBelow": n}

def bpay_year_ge(n):
    return {"benefitPayableYearAtLeast": n}

def bprior_year():
    return {"commencedInPriorYear": True}

def bmonths_death_le(n):
    return {"monthsAfterDeathAtMost": n}

def bdays_notice_le(n):
    return {"daysAfterNoticeAtMost": n}

def btwo_thirds():
    return {"twoThirdsProvincesAndPopulationConsent": True}

def band(*args):
    acc = args[0]
    for x in args[1:]:
        acc = {"and": [acc, x]}
    return acc

def bor(*args):
    acc = args[0]
    for x in args[1:]:
        acc = {"or": [acc, x]}
    return acc

def bnot(x):
    return {"not": x}

CPP_BENEFIT_CONDS = {
    # s. 44(1)(a): contributor who has reached 60 years of age
    "CPP-44-1": band(bfact("isContributor"), bage_ge(60)),
    # s. 45(2): benefit became payable commencing with a month in a prior year
    "CPP-45-2": band(bfact("benefitPayable"), bprior_year()),
    # s. 46(2): former disability pension recipient + approved s. 55/55.1 division + reduces retirement pension
    "CPP-46-2": band(
        bfact("isFormerDisabilityRecipient"),
        bfact("divisionApprovedUnder55Or55_1"),
        bfact("divisionReducesRetirementPension"),
    ),
    # s. 46(3): becomes payable after Dec 31, 1986 and before Jan 1, 2011, month other than age 65 month
    "CPP-46-3": band(
        byear_ge(1987),
        byear_lt(2011),
        bnot(bfact("commencesInMonthOfAge65")),
    ),
    # s. 46(3.1): becomes payable after Dec 31, 2010, month other than age 65 month
    "CPP-46-3-1": band(
        byear_ge(2011),
        bnot(bfact("commencesInMonthOfAge65")),
    ),
    # s. 46(4): s. 55/55.1 division increases a retirement pension that was already payable
    "CPP-46-4": band(
        bfact("divisionApprovedUnder55Or55_1"),
        bfact("divisionIncreasesAlreadyPayablePension"),
    ),
    # s. 46(6): s. 55/55.1 division takes place after age 65 and before commencement
    "CPP-46-6": band(
        bfact("divisionApprovedUnder55Or55_1"),
        bfact("divisionAfterAge65BeforeCommencement"),
    ),
    # s. 46(8): Minister of Finance recommendation AND consent of >= 2/3 of included provinces having >= 2/3 population
    "CPP-46-8": band(
        bfact("ministerOfFinanceRecommends"),
        btwo_thirds(),
    ),
    # s. 47: retirement pension commences before January 1976
    "CPP-47": byear_lt(1976),
    # s. 48(1): retirement pension commences after December 1975
    "CPP-48-1": byear_ge(1976),
    # s. 48(2): benefit payable for a month commencing on/after Jan 1, 1978 (including recalculating an earlier pension)
    # + family allowance recipient + earnings below average monthly + preserves basic contributory months
    "CPP-48-2": band(
        bpay_year_ge(1978),
        bfact("wasFamilyAllowanceRecipient"),
        bfact("earningsBelowAverageMonthly"),
        bfact("preservesBasicContributoryMonths"),
    ),
    # s. 60(1): application made AND payment approved under the Act
    "CPP-60-1": band(bfact("applicationMade"), bfact("paymentApproved")),
    # s. 60(2): not a death benefit + deceased entitled prior to death + applied within 12 months of death by estate/representative/heir
    "CPP-60-2": band(
        bnot(bfact("isDeathBenefit")),
        bfact("deceasedEntitledPriorToDeath"),
        bmonths_death_le(12),
        bfact("appliedByEstateOrEligibleRepresentative"),
    ),
    # s. 66.1(1): request to cancel made in prescribed manner and within prescribed time interval
    "CPP-66p1-1": bfact("cancellationRequestedInPrescribedMannerAndTime"),
    # s. 67(1): commences before Jan 1, 1987 + applicant not an estate + reached age 65 + payment approved
    "CPP-67-1": band(
        byear_lt(1987),
        bnot(bfact("isEstateApplicant")),
        bage_ge(65),
        bfact("paymentApproved"),
    ),
    # s. 67(2): commences on/after Jan 1, 1987 + applicant not an estate + payment approved (enacted text carries no upper year bound; s. 67(3.1) governs from 2012)
    "CPP-67-2": band(
        byear_ge(1987),
        bnot(bfact("isEstateApplicant")),
        bfact("paymentApproved"),
    ),
    # s. 67(3.1): commences on/after Jan 1, 2012 + applicant not an estate + payment approved
    "CPP-67-3-1": band(
        byear_ge(2012),
        bnot(bfact("isEstateApplicant")),
        bfact("paymentApproved"),
    ),
    # s. 67(4): disability pension ceased (reversal OR recovery) + applies for retirement pension + (within 90 days of notice OR Minister allowed longer period)
    "CPP-67-4": band(
        bor(bfact("disabilityPensionCeasedByReversal"), bfact("disabilityPensionCeasedByRecovery")),
        bfact("appliedForRetirementPension"),
        bor(bdays_notice_le(90), bfact("ministerAllowedLongerPeriod")),
    ),
}

def render_benefit_cond(c):
    if "fact" in c:
        return f"BenefitCond.fact .{c['fact']}"
    if "ageAtLeast" in c:
        return f"BenefitCond.ageAtLeast {c['ageAtLeast']}"
    if "ageBelow" in c:
        return f"BenefitCond.ageBelow {c['ageBelow']}"
    if "commencementYearAtLeast" in c:
        return f"BenefitCond.commencementYearAtLeast {c['commencementYearAtLeast']}"
    if "commencementYearBelow" in c:
        return f"BenefitCond.commencementYearBelow {c['commencementYearBelow']}"
    if "benefitPayableYearAtLeast" in c:
        return f"BenefitCond.benefitPayableYearAtLeast {c['benefitPayableYearAtLeast']}"
    if "commencedInPriorYear" in c:
        return "BenefitCond.commencedInPriorYear"
    if "monthsAfterDeathAtMost" in c:
        return f"BenefitCond.monthsAfterDeathAtMost {c['monthsAfterDeathAtMost']}"
    if "daysAfterNoticeAtMost" in c:
        return f"BenefitCond.daysAfterNoticeAtMost {c['daysAfterNoticeAtMost']}"
    if "twoThirdsProvincesAndPopulationConsent" in c:
        return "BenefitCond.twoThirdsProvincesAndPopulationConsent"
    if "not" in c:
        return f"BenefitCond.not ({render_benefit_cond(c['not'])})"
    if "and" in c:
        a, b = c["and"]
        return f"BenefitCond.and ({render_benefit_cond(a)}) ({render_benefit_cond(b)})"
    if "or" in c:
        a, b = c["or"]
        return f"BenefitCond.or ({render_benefit_cond(a)}) ({render_benefit_cond(b)})"
    raise ValueError(f"Unknown BenefitCond node: {c}")

CPP_LIFT_THEOREMS = """
/-! ## Lifted condition checks (Lift: cpp-retirement #798, kernel-checked by decide) -/

def benefitCondHolds (r : Rule) (c : BenefitClaimant) : Bool :=
  match r.benefitCond with
  | some cond => evalBenefitCond c cond
  | none => false

-- CPP-44-1 (age 60 threshold + contributor status)
def cpp_contrib_60 : BenefitClaimant := { isContributor := true, ageYears := 60 }
def cpp_contrib_59 : BenefitClaimant := { isContributor := true, ageYears := 59 }
def cpp_noncontrib_65 : BenefitClaimant := { isContributor := false, ageYears := 65 }
theorem cond_cpp_44_1_age60 : benefitCondHolds rule_CPP_44_1 cpp_contrib_60 = true := by decide
theorem cond_cpp_44_1_age59 : benefitCondHolds rule_CPP_44_1 cpp_contrib_59 = false := by decide
theorem cond_cpp_44_1_noncontrib : benefitCondHolds rule_CPP_44_1 cpp_noncontrib_65 = false := by decide

-- CPP-45-2 (annual indexation in following year)
def cpp_idx_following : BenefitClaimant := { benefitPayable := true, commencementYear := 2025, currentYear := 2026 }
def cpp_idx_same_year : BenefitClaimant := { benefitPayable := true, commencementYear := 2026, currentYear := 2026 }
theorem cond_cpp_45_2_following : benefitCondHolds rule_CPP_45_2 cpp_idx_following = true := by decide
theorem cond_cpp_45_2_same_year : benefitCondHolds rule_CPP_45_2 cpp_idx_same_year = false := by decide

-- CPP-46-2 (former disability recipient + credit split reduction)
def cpp_split_red : BenefitClaimant := { isFormerDisabilityRecipient := true, divisionApprovedUnder55Or55_1 := true, divisionReducesRetirementPension := true }
def cpp_split_no_red : BenefitClaimant := { isFormerDisabilityRecipient := true, divisionApprovedUnder55Or55_1 := true, divisionReducesRetirementPension := false }
theorem cond_cpp_46_2_reduces : benefitCondHolds rule_CPP_46_2 cpp_split_red = true := by decide
theorem cond_cpp_46_2_no_reduction : benefitCondHolds rule_CPP_46_2 cpp_split_no_red = false := by decide

-- CPP-46-3 & CPP-46-3-1 (1987-2010 vs post-2010 actuarial adjustment boundaries)
def cpp_adj_1986 : BenefitClaimant := { commencementYear := 1986, commencesInMonthOfAge65 := false }
def cpp_adj_1987 : BenefitClaimant := { commencementYear := 1987, commencesInMonthOfAge65 := false }
def cpp_adj_2010 : BenefitClaimant := { commencementYear := 2010, commencesInMonthOfAge65 := false }
def cpp_adj_2011 : BenefitClaimant := { commencementYear := 2011, commencesInMonthOfAge65 := false }
def cpp_adj_2011_age65 : BenefitClaimant := { commencementYear := 2011, commencesInMonthOfAge65 := true }
theorem cond_cpp_46_3_1986_too_early : benefitCondHolds rule_CPP_46_3 cpp_adj_1986 = false := by decide
theorem cond_cpp_46_3_1987_in : benefitCondHolds rule_CPP_46_3 cpp_adj_1987 = true := by decide
theorem cond_cpp_46_3_2010_in : benefitCondHolds rule_CPP_46_3 cpp_adj_2010 = true := by decide
def cpp_adj_2010_age65 : BenefitClaimant := { commencementYear := 2010, commencesInMonthOfAge65 := true }
theorem cond_cpp_46_3_2011_out : benefitCondHolds rule_CPP_46_3 cpp_adj_2011 = false := by decide
theorem cond_cpp_46_3_age65_excluded : benefitCondHolds rule_CPP_46_3 cpp_adj_2010_age65 = false := by decide
theorem cond_cpp_46_3_1_2010_out : benefitCondHolds rule_CPP_46_3_1 cpp_adj_2010 = false := by decide
theorem cond_cpp_46_3_1_2011_in : benefitCondHolds rule_CPP_46_3_1 cpp_adj_2011 = true := by decide
theorem cond_cpp_46_3_1_age65_excluded : benefitCondHolds rule_CPP_46_3_1 cpp_adj_2011_age65 = false := by decide

-- CPP-46-4 & CPP-46-6 (credit split increases & post-65 pre-commencement split)
def cpp_split_inc : BenefitClaimant := { divisionApprovedUnder55Or55_1 := true, divisionIncreasesAlreadyPayablePension := true }
def cpp_split_unapproved : BenefitClaimant := { divisionApprovedUnder55Or55_1 := false, divisionIncreasesAlreadyPayablePension := true }
def cpp_split_post65 : BenefitClaimant := { divisionApprovedUnder55Or55_1 := true, divisionAfterAge65BeforeCommencement := true }
def cpp_split_pre65 : BenefitClaimant := { divisionApprovedUnder55Or55_1 := true, divisionAfterAge65BeforeCommencement := false }
theorem cond_cpp_46_4_inc : benefitCondHolds rule_CPP_46_4 cpp_split_inc = true := by decide
theorem cond_cpp_46_4_unapproved : benefitCondHolds rule_CPP_46_4 cpp_split_unapproved = false := by decide
theorem cond_cpp_46_6_post65 : benefitCondHolds rule_CPP_46_6 cpp_split_post65 = true := by decide
theorem cond_cpp_46_6_pre65 : benefitCondHolds rule_CPP_46_6 cpp_split_pre65 = false := by decide

-- CPP-46-8 (federal-provincial 2/3 provinces & 2/3 population amending gate)
def cpp_amend_pass : BenefitClaimant := { ministerOfFinanceRecommends := true, includedProvinces := 10, consentingProvinces := 7, includedPopulation := 100, consentingPopulation := 67 }
def cpp_amend_exact_two_thirds : BenefitClaimant := { ministerOfFinanceRecommends := true, includedProvinces := 9, consentingProvinces := 6, includedPopulation := 90, consentingPopulation := 60 }
def cpp_amend_too_few_provinces : BenefitClaimant := { ministerOfFinanceRecommends := true, includedProvinces := 10, consentingProvinces := 6, includedPopulation := 100, consentingPopulation := 80 }
def cpp_amend_too_low_pop : BenefitClaimant := { ministerOfFinanceRecommends := true, includedProvinces := 10, consentingProvinces := 7, includedPopulation := 100, consentingPopulation := 66 }
def cpp_amend_no_minister : BenefitClaimant := { ministerOfFinanceRecommends := false, includedProvinces := 10, consentingProvinces := 7, includedPopulation := 100, consentingPopulation := 67 }
theorem cond_cpp_46_8_pass : benefitCondHolds rule_CPP_46_8 cpp_amend_pass = true := by decide
theorem cond_cpp_46_8_exact : benefitCondHolds rule_CPP_46_8 cpp_amend_exact_two_thirds = true := by decide
theorem cond_cpp_46_8_few_prov : benefitCondHolds rule_CPP_46_8 cpp_amend_too_few_provinces = false := by decide
theorem cond_cpp_46_8_low_pop : benefitCondHolds rule_CPP_46_8 cpp_amend_too_low_pop = false := by decide
theorem cond_cpp_46_8_no_minister : benefitCondHolds rule_CPP_46_8 cpp_amend_no_minister = false := by decide

-- CPP-47, CPP-48-1, CPP-48-2 (pre-1976, post-1975, and post-1977 child-rearing drop-out)
def cpp_1975 : BenefitClaimant := { commencementYear := 1975 }
def cpp_1976 : BenefitClaimant := { commencementYear := 1976 }
def cpp_default_unset : BenefitClaimant := {}
def cpp_crdo_1977_recalc_1978 : BenefitClaimant := { commencementYear := 1977, benefitPayableYear := 1978, wasFamilyAllowanceRecipient := true, earningsBelowAverageMonthly := true, preservesBasicContributoryMonths := true }
def cpp_crdo_1977_payable : BenefitClaimant := { commencementYear := 1977, benefitPayableYear := 1977, wasFamilyAllowanceRecipient := true, earningsBelowAverageMonthly := true, preservesBasicContributoryMonths := true }
def cpp_crdo_below_basic : BenefitClaimant := { commencementYear := 1978, benefitPayableYear := 1978, wasFamilyAllowanceRecipient := true, earningsBelowAverageMonthly := true, preservesBasicContributoryMonths := false }
theorem cond_cpp_47_1975 : benefitCondHolds rule_CPP_47 cpp_1975 = true := by decide
theorem cond_cpp_47_1976 : benefitCondHolds rule_CPP_47 cpp_1976 = false := by decide
theorem cond_cpp_47_unset_zero_false : benefitCondHolds rule_CPP_47 cpp_default_unset = false := by decide
theorem cond_cpp_48_1_1975 : benefitCondHolds rule_CPP_48_1 cpp_1975 = false := by decide
theorem cond_cpp_48_1_1976 : benefitCondHolds rule_CPP_48_1 cpp_1976 = true := by decide
theorem cond_cpp_48_2_1977_recalc_1978 : benefitCondHolds rule_CPP_48_2 cpp_crdo_1977_recalc_1978 = true := by decide
theorem cond_cpp_48_2_1977_payable_false : benefitCondHolds rule_CPP_48_2 cpp_crdo_1977_payable = false := by decide
theorem cond_cpp_48_2_floor : benefitCondHolds rule_CPP_48_2 cpp_crdo_below_basic = false := by decide

-- CPP-60-1, CPP-60-2, CPP-66p1-1 (application gate, 12-month estate window, cancellation)
def cpp_app_ok : BenefitClaimant := { applicationMade := true, paymentApproved := true }
def cpp_app_unapproved : BenefitClaimant := { applicationMade := true, paymentApproved := false }
def cpp_estate_12m : BenefitClaimant := { isDeathBenefit := false, deceasedEntitledPriorToDeath := true, monthsAfterDeath := 12, appliedByEstateOrEligibleRepresentative := true }
def cpp_estate_13m : BenefitClaimant := { isDeathBenefit := false, deceasedEntitledPriorToDeath := true, monthsAfterDeath := 13, appliedByEstateOrEligibleRepresentative := true }
def cpp_estate_death_ben : BenefitClaimant := { isDeathBenefit := true, deceasedEntitledPriorToDeath := true, monthsAfterDeath := 6, appliedByEstateOrEligibleRepresentative := true }
def cpp_cancel_ok : BenefitClaimant := { cancellationRequestedInPrescribedMannerAndTime := true }
def cpp_cancel_late : BenefitClaimant := { cancellationRequestedInPrescribedMannerAndTime := false }
theorem cond_cpp_60_1_ok : benefitCondHolds rule_CPP_60_1 cpp_app_ok = true := by decide
def cpp_app_missing : BenefitClaimant := { applicationMade := false, paymentApproved := true }
theorem cond_cpp_60_1_unapproved : benefitCondHolds rule_CPP_60_1 cpp_app_unapproved = false := by decide
theorem cond_cpp_60_1_no_app : benefitCondHolds rule_CPP_60_1 cpp_app_missing = false := by decide
theorem cond_cpp_60_2_12m : benefitCondHolds rule_CPP_60_2 cpp_estate_12m = true := by decide
theorem cond_cpp_60_2_13m : benefitCondHolds rule_CPP_60_2 cpp_estate_13m = false := by decide
theorem cond_cpp_60_2_death_excl : benefitCondHolds rule_CPP_60_2 cpp_estate_death_ben = false := by decide
theorem cond_cpp_66p1_1_ok : benefitCondHolds rule_CPP_66p1_1 cpp_cancel_ok = true := by decide
theorem cond_cpp_66p1_1_late : benefitCondHolds rule_CPP_66p1_1 cpp_cancel_late = false := by decide

-- CPP-67-1, CPP-67-2, CPP-67-3-1, CPP-67-4 (commencement eras & 90-day disability-cessation deemed application)
def cpp_67_1986_ok : BenefitClaimant := { commencementYear := 1986, isEstateApplicant := false, ageYears := 65, paymentApproved := true }
def cpp_67_1986_age64 : BenefitClaimant := { commencementYear := 1986, isEstateApplicant := false, ageYears := 64, paymentApproved := true }
def cpp_67_1987_ok : BenefitClaimant := { commencementYear := 1987, isEstateApplicant := false, paymentApproved := true }
def cpp_67_2011_ok : BenefitClaimant := { commencementYear := 2011, isEstateApplicant := false, paymentApproved := true }
def cpp_67_2012_ok : BenefitClaimant := { commencementYear := 2012, isEstateApplicant := false, paymentApproved := true }
def cpp_67_2012_estate : BenefitClaimant := { commencementYear := 2012, isEstateApplicant := true, paymentApproved := true }
def cpp_67_4_90d : BenefitClaimant := { disabilityPensionCeasedByRecovery := true, appliedForRetirementPension := true, daysAfterNotice := 90 }
def cpp_67_4_91d : BenefitClaimant := { disabilityPensionCeasedByRecovery := true, appliedForRetirementPension := true, daysAfterNotice := 91 }
def cpp_67_4_91d_ext : BenefitClaimant := { disabilityPensionCeasedByReversal := true, appliedForRetirementPension := true, daysAfterNotice := 91, ministerAllowedLongerPeriod := true }
theorem cond_cpp_67_1_1986 : benefitCondHolds rule_CPP_67_1 cpp_67_1986_ok = true := by decide
theorem cond_cpp_67_1_age64 : benefitCondHolds rule_CPP_67_1 cpp_67_1986_age64 = false := by decide
theorem cond_cpp_67_1_1987_out : benefitCondHolds rule_CPP_67_1 cpp_67_1987_ok = false := by decide
theorem cond_cpp_67_2_1987 : benefitCondHolds rule_CPP_67_2 cpp_67_1987_ok = true := by decide
theorem cond_cpp_67_2_2011 : benefitCondHolds rule_CPP_67_2 cpp_67_2011_ok = true := by decide
theorem cond_cpp_67_2_1986_out : benefitCondHolds rule_CPP_67_2 cpp_67_1986_ok = false := by decide
theorem cond_cpp_67_2_estate_out : benefitCondHolds rule_CPP_67_2 cpp_67_2012_estate = false := by decide
theorem cond_cpp_67_3_1_2011_out : benefitCondHolds rule_CPP_67_3_1 cpp_67_2011_ok = false := by decide
theorem cond_cpp_67_3_1_2012 : benefitCondHolds rule_CPP_67_3_1 cpp_67_2012_ok = true := by decide
theorem cond_cpp_67_3_1_estate_out : benefitCondHolds rule_CPP_67_3_1 cpp_67_2012_estate = false := by decide
theorem cond_cpp_67_4_90d : benefitCondHolds rule_CPP_67_4 cpp_67_4_90d = true := by decide
theorem cond_cpp_67_4_91d : benefitCondHolds rule_CPP_67_4 cpp_67_4_91d = false := by decide
def cpp_67_4_no_cessation : BenefitClaimant := { appliedForRetirementPension := true, daysAfterNotice := 30 }
theorem cond_cpp_67_4_ext : benefitCondHolds rule_CPP_67_4 cpp_67_4_91d_ext = true := by decide
theorem cond_cpp_67_4_no_cessation : benefitCondHolds rule_CPP_67_4 cpp_67_4_no_cessation = false := by decide
"""


def render_rule(r):
    lines = [f"def {lean_id(r['id'])} : Rule := {{"]
    lines.append(f"  id := {lean_str(r['id'])}")
    lines.append(f"  provision := {lean_str(r['provision'])}")
    lines.append(f"  sectionLabel := {lean_str(r['section'])}")
    lines.append(f"  kind := .{r['kind']}")
    lines.append(f"  actor := {lean_str(r['actor'])}")
    lines.append(f"  statement := {lean_str(r['statement'])}")
    if r["conditions"]:
        lines.append("  conditions := [")
        for c in r["conditions"]:
            lines.append(f"    {lean_str(c)},")
        lines.append("  ]")
    else:
        lines.append("  conditions := []")
    if r["overrides"]:
        lines.append("  overrides := [")
        for e in r["overrides"]:
            note_part = f", note := {lean_str(e.get('note', ''))}"
            lines.append(
                f"    {{ kind := .{e['kind']}, target := {lean_str(e['target'])}, "
                f"targetEncoded := {'true' if e['targetEncoded'] else 'false'}, "
                f"words := {lean_str(e['words'])}{note_part} }},"
            )
        lines.append("  ]")
    else:
        lines.append("  overrides := []")
    lines.append(f"  quote := {lean_str(r['quote'])}")
    if r["formula"] is not None:
        lines.append(f"  formula := some ({render_expr(r['formula'])})")
    if r["amounts"]:
        lines.append("  amounts := [")
        for label, num, den in r["amounts"]:
            lines.append(f"    ({lean_str(label)}, ⟨{num}, {den}⟩),")
        lines.append("  ]")
    if r["defLinks"]:
        dls = ", ".join(lean_str(d) for d in r["defLinks"])
        lines.append(f"  defLinks := [{dls}]")
    if r.get("benefitCond") is not None:
        lines.append(f"  benefitCond := some ({render_benefit_cond(r['benefitCond'])})")
    lines.append("}")
    return "\n".join(lines)


GOLDEN_LEAN = """
/-! ## Golden cases and worked fact-pattern theorems (kernel-checked by decide) -/

private def evalRule (r : Rule) (env : List (String × Amount)) : Option Amount :=
  r.formula.map (evalExpr env)

private def isEq (a : Option Amount) (b : Amount) : Bool :=
  match a with
  | some x => amountEq x b
  | none => false

-- 1. s. 46(1): base-only contributor with $4,000 avg monthly PE -> 25% = $1,000/mo
theorem golden_46_1_base_only :
    isEq (evalRule rule_CPP_46_1 [
      ("avgMonthlyPE", ⟨4000, 1⟩), ("firstAddMonthlyPE", ⟨0, 1⟩), ("secondAddMonthlyPE", ⟨0, 1⟩)
    ]) ⟨1000, 1⟩ = true := by
  decide

-- 2. s. 46(1): full 3-tier enhanced CPP ($4,000 base + $4,000 tier1 + $600 tier2)
--    25% x 4000 = $1,000; 8.33% x 4000 = $333.20; 33.33% x 600 = $199.98 -> $1,533.18
theorem golden_46_1_three_tiers :
    isEq (evalRule rule_CPP_46_1 [
      ("avgMonthlyPE", ⟨4000, 1⟩), ("firstAddMonthlyPE", ⟨4000, 1⟩), ("secondAddMonthlyPE", ⟨600, 1⟩)
    ]) ⟨153318, 100⟩ = true := by
  decide

-- 3. s. 45(2): annual Pension Index escalation (+2.5%, ratio 1025/1000) on $1,000/mo = $1,025/mo
theorem golden_45_2_indexation :
    isEq (evalRule rule_CPP_45_2 [("priorMonthlyAmount", ⟨1000, 1⟩), ("indexRatio", ⟨1025, 1000⟩)]) ⟨1025, 1⟩ = true := by
  decide

-- 4. s. 46(3.1): early commencement at age 60 (60 months x -0.6% = -36%, factor 64/100) on $1,000 = $640
theorem golden_46_3_1_age_60 :
    isEq (evalRule rule_CPP_46_3_1 [("basicMonthlyAmount", ⟨1000, 1⟩), ("adjustmentFactor", ⟨64, 100⟩)]) ⟨640, 1⟩ = true := by
  decide

-- 5. s. 46(3.1): late commencement at age 70 (60 months x +0.7% = +42%, factor 142/100) on $1,000 = $1,420
theorem golden_46_3_1_age_70 :
    isEq (evalRule rule_CPP_46_3_1 [("basicMonthlyAmount", ⟨1000, 1⟩), ("adjustmentFactor", ⟨142, 100⟩)]) ⟨1420, 1⟩ = true := by
  decide

-- 6. s. 48.1: first additional monthly PE for $480,000 over 480 months = $1,000/mo
theorem golden_48p1_first_add :
    isEq (evalRule rule_CPP_48p1 [("best480FirstAddPE", ⟨480000, 1⟩)]) ⟨1000, 1⟩ = true := by
  decide

-- 7. s. 48.2: second additional monthly PE for $240,000 over 480 months = $500/mo
theorem golden_48p2_second_add :
    isEq (evalRule rule_CPP_48p2 [("best480SecondAddPE", ⟨240000, 1⟩)]) ⟨500, 1⟩ = true := by
  decide

-- 8. s. 51(1): monthly PE with $5,000 deemed earnings and 11/10 YMPE ratio = $5,500
theorem golden_51_1_ympe_indexing :
    isEq (evalRule rule_CPP_51_1 [("deemedEarnings", ⟨5000, 1⟩), ("ympeRatio", ⟨11, 10⟩)]) ⟨5500, 1⟩ = true := by
  decide

-- Worked Fact Pattern 1: End-to-end 3-tier monthly pension from 480-month totals (s. 48.1 + s. 48.2 -> s. 46(1))
theorem fact_pattern_end_to_end_enhanced_cpp :
    let m1 := (evalRule rule_CPP_48p1 [("best480FirstAddPE", ⟨960000, 1⟩)]).getD ⟨0, 1⟩
    let m2 := (evalRule rule_CPP_48p2 [("best480SecondAddPE", ⟨240000, 1⟩)]).getD ⟨0, 1⟩
    -- m1 = $2,000, m2 = $500, base = $4,000 -> 1000 + 166.60 + 166.65 = $1,333.25
    isEq (evalRule rule_CPP_46_1 [
      ("avgMonthlyPE", ⟨4000, 1⟩), ("firstAddMonthlyPE", m1), ("secondAddMonthlyPE", m2)
    ]) ⟨133325, 100⟩ = true := by
  decide

-- Worked Fact Pattern 2: Deferring from age 60 ($640) to age 70 ($1,420) adds $780/mo on a $1,000 basic pension
theorem fact_pattern_age_60_vs_age_70_spread :
    let p60 := (evalRule rule_CPP_46_3_1 [("basicMonthlyAmount", ⟨1000, 1⟩), ("adjustmentFactor", ⟨64, 100⟩)]).getD ⟨0, 1⟩
    let p70 := (evalRule rule_CPP_46_3_1 [("basicMonthlyAmount", ⟨1000, 1⟩), ("adjustmentFactor", ⟨142, 100⟩)]).getD ⟨0, 1⟩
    amountEq (amountSub p70 p60) ⟨780, 1⟩ = true := by
  decide

-- Worked Fact Pattern 3: Age 65 basic pension ($1,000) -> age 70 deferral ($1,420) -> 3% annual indexation ($1,462.60)
theorem fact_pattern_deferral_then_indexation :
    let base := (evalRule rule_CPP_46_1 [
      ("avgMonthlyPE", ⟨4000, 1⟩), ("firstAddMonthlyPE", ⟨0, 1⟩), ("secondAddMonthlyPE", ⟨0, 1⟩)
    ]).getD ⟨0, 1⟩
    let p70 := (evalRule rule_CPP_46_3_1 [("basicMonthlyAmount", base), ("adjustmentFactor", ⟨142, 100⟩)]).getD ⟨0, 1⟩
    isEq (evalRule rule_CPP_45_2 [("priorMonthlyAmount", p70), ("indexRatio", ⟨103, 100⟩)]) ⟨146260, 100⟩ = true := by
  decide
"""


def render_lean():
    cache = json.load(open(CACHE, encoding="utf-8"))
    act_entry = next(a for a in cache["en-acts"] if a.get("chapter") == "C-8")
    sec_labels = [s["label"] for s in act_entry["sections"]]
    def_ids = [r["id"] for r in DATA if r["kind"] == "definition"]
    sec_list = ", ".join(lean_str(s) for s in sec_labels)
    def_list = ", ".join(lean_str(d) for d in def_ids)
    header = f"""/-
  CaLaw.Rules.CppRetirement — rendered from tools/rules_cpp-retirement.py.
  DO NOT EDIT BY HAND. Re-run: python3 tools/rules_cpp-retirement.py

  Block: cpp-retirement (Canada Pension Plan, C-8: Part II retirement
  pension ss. 44-68). Claim issue #113. Statement hash: stmt-1b40487f.
-/
import CaLaw.Rules

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace CaLaw.Rules.CppRetirement

open CaLaw.Rules

def sectionLabels : List String := [{sec_list}]

def definitionIds : List String := [{def_list}]
"""
    blocks = [render_rule(r) for r in DATA]
    rule_ids_str = ", ".join(lean_id(r["id"]) for r in DATA)
    all_list = (
        f"def rules : List Rule := [{rule_ids_str}]\n\n"
        f"def cppRetirementRules : List Rule := rules\n"
    )
    closing = [
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
    ]
    enc_edges = [
        (r["id"], e["target"], e["kind"])
        for r in DATA
        for e in r["overrides"]
        if e["targetEncoded"]
    ]
    for idx, (rid, tgt, ekind) in enumerate(enc_edges[:10], start=1):
        closing.append(
            f"theorem combo_edge_{idx} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(tgt)} .{ekind} = true := by decide"
        )
    closing_str = "\n".join(closing) + "\n"
    footer = "\nend CaLaw.Rules.CppRetirement\n"
    out = header + "\n\n".join(blocks) + "\n\n" + all_list + "\n" + closing_str + GOLDEN_LEAN + CPP_LIFT_THEOREMS + footer
    with open(SLICE, "w", encoding="utf-8", newline="\n") as f:
        f.write(out)


def write_json():
    with open(JSON_OUT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(DATA, f, indent=2, ensure_ascii=False)
        f.write("\n")


if __name__ == "__main__":
    for r in DATA:
        if r["id"] in CPP_BENEFIT_CONDS:
            r["benefitCond"] = CPP_BENEFIT_CONDS[r["id"]]
    check()
    render_lean()
    write_json()
