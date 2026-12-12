#!/usr/bin/env python3
"""Rules layer: Old Age Security Act (O-9), block oas-pension-eligibility-amount:
The pension: eligibility, residence, amount and deferral — Part I in part
(ss. 3, 4, 4.1, 5, 5.1, 6, 7, 7.1), closed over the live definitions in
s. 2 (14 terms) and s. 2.1(1) that they use (s. 2.2 is repealed).

Split from the former block oas-pension (Part I, ss. 3-9.3) per Steward's
decision on claim issue #756 (Statement hash: stmt-cbe338fd) and
docs/block-sizing.md; ss. 8-9.3 are registered as unclaimed sibling
sub-block oas-pension-payment.

Design Plan v2 status (stage: prose-encoded):
- All 48 rules carry cond := none (default); OAS domain structures
  (calendar-day age attainment, aggregate post-18 residence, payment
  quarters, incarceration/waiver lifecycle) do not yet exist in
  CaLaw/Rules.lean, and block PRs do not modify the core or invent string
  atoms.
- 92 prose conditions across 36 rules are explicitly carried as marked
  prose-condition debt, ready for a future Lift claim.

This tool is the checker and renderer, in the pattern of
tools/rules_oas-gis.py and tools/rules_ita-capital-gains-acb.py:

- verifies every rule's section exists in the structural layer
  (the parse cache's body section labels for O-9);
- verifies every quote and every override's quoted words is a
  verbatim substring of the provision's section text in the
  official XML (strip_tags normalisation);
- verifies every defLink names an encoded definition rule and
  every typed formula uses only declared variables;
- computes each override edge's targetEncoded flag (false for
  deeming edges, whose target is a subject matter);
- renders CaLaw/Rules/OasPensionEligibilityAmount.lean, whose theorems
  kernel-prove the internal checks of CaLaw/Rules.lean, combination edges,
  and pre-drafting golden/interaction fact patterns;
- writes results/oas-pension-eligibility-amount-rules.json.

Run: python3 tools/rules_oas-pension-eligibility-amount.py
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
CHAPTER = "O-9"
BLOCK = "oas-pension-eligibility-amount"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "OasPensionEligibilityAmount.lean")
NAMESPACE = "CaLaw.Rules.OasPensionEligibilityAmount"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = {
    "approvalPartial",
    "cpiRatio",
    "deferralMonths",
    "deferredFull",
    "deferredPartial",
    "fullMonthlyPension",
    "fullPensionBase",
    "indexedFullPension",
    "partialPensionAtQual",
    "prevFullPension",
    "yearsResidedRounded",
}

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


def lesser(a, b):
    return {"lesser": [a, b]}


def greater(a, b):
    return {"greater": [a, b]}


def excess(a, b):
    return {"excess": [a, b]}


def edge(kind, target, words, note=""):
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


def rule(rid, provision, section, kind, actor, statement,
         conditions=None, overrides=None, quote="",
         formula=None, amounts=None, def_links=None):
    return {
        "id": rid,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": conditions or [],
        "overrides": overrides or [],
        "quote": quote,
        "formula": formula,
        "amounts": amounts or [],
        "defLinks": def_links or [],
    }


DATA = [

    # =====================================================================
    # Section 2: live definitions used in Part I ss. 3-7.1 (14 terms)
    # =====================================================================
    rule(
        'OASP-2-ALLOWANCE', '2', '2', 'definition', 'the Act',
        '“allowance” means the allowance authorized to be paid under Part III. Part III itself (ss. 19–26, block oas-allowance) is not encoded in this block.',
        quote='allowance means the allowance authorized to be paid under Part III;',
    ),
    rule(
        'OASP-2-APPLICANT', '2', '2', 'definition', 'the Act',
        "“applicant” means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived. Bilingual note (R. v. Daoust): EN refers to a person who 'is deemed to have applied', whereas FR ('dont la demande de prestation est réputée reçue') refers to a person whose application is deemed received; both capture persons covered by statutory application-deeming provisions such as ss. 5(2) and 26.1.",
        quote='applicant means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived;',
        def_links=['OASP-2-BENEFIT', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-2-APPLICATION', '2', '2', 'definition', 'the Act',
        "“application” means an application for a benefit. Bilingual note: English-only defined term ('Version anglaise seulement'); the French text expresses 'demande de pension' or 'demande de prestation' in context without a separate s. 2 entry.",
        quote='application means an application for a benefit;',
        def_links=['OASP-2-BENEFIT'],
    ),
    rule(
        'OASP-2-BENEFIT', '2', '2', 'definition', 'the Act',
        '“benefit” means a pension, supplement or allowance.',
        quote='benefit means a pension, supplement or allowance;',
        def_links=['OASP-2-PENSION', 'OASP-2-SUPPLEMENT', 'OASP-2-ALLOWANCE'],
    ),
    rule(
        'OASP-2-CPI', '2', '2', 'definition', 'the Act',
        '“Consumer Price Index”, with respect to any adjustment quarter, means the average for that adjustment quarter of the Consumer Price Index for Canada, as published by Statistics Canada under the authority of the Statistics Act, for each month in that adjustment quarter. The Statistics Act publication machinery and s. 34(b) averaging/rounding regulations are outside this block.',
        quote='Consumer Price Index , with respect to any adjustment quarter, means the average for that adjustment quarter of the Consumer Price Index for Canada, as published by Statistics Canada under the authority of the Statistics Act , for each month in that adjustment quarter;',
    ),
    rule(
        'OASP-2-FIRST-ADJ-Q', '2', '2', 'definition', 'the Act',
        '“first adjustment quarter”, in relation to a payment quarter commencing on April 1, July 1, October 1, or January 1, means the three-month period commencing on the immediately preceding November 1, February 1, May 1, or August 1 respectively.',
        conditions=[
            '(a) if the payment quarter commences on April 1 in a payment period, the 3-month period commencing on the immediately preceding November 1',
            '(b) if the payment quarter commences on July 1 in a payment period, the 3-month period commencing on the immediately preceding February 1',
            '(c) if the payment quarter commences on October 1 in a payment period, the 3-month period commencing on the immediately preceding May 1',
            '(d) if the payment quarter commences on January 1 in a payment period, the 3-month period commencing on the immediately preceding August 1',
        ],
        quote='first adjustment quarter , in relation to a payment quarter, means, (a) if the payment quarter commences on the first day of April in a payment period, the period of three months commencing on the first day of November immediately before that first day of April,',
        amounts=[('adjustment_quarter_months', 3, 1)],
        def_links=['OASP-2-PAYMENT-QUARTER', 'OASP-2-PAYMENT-PERIOD'],
    ),
    rule(
        'OASP-2-MINISTER', '2', '2', 'definition', 'the Act',
        '“Minister” means the Minister of Employment and Social Development.',
        quote='Minister means the Minister of Employment and Social Development;',
    ),
    rule(
        'OASP-2-PAYMENT-PERIOD', '2', '2', 'definition', 'the Act',
        "“payment period”, in relation to a month, means (a) the fiscal year including the month if before April 1998, (b) April 1, 1998 to June 30, 1999 if that period includes the month, and (c) after June 30, 1999, the 12-month period from July 1 of one year to June 30 of the next year including the month. The meaning of 'fiscal year' in the Interpretation Act (I-21, s. 35(1)) is outside this block.",
        conditions=[
            '(a) where the month is before April 1998: the fiscal year that includes the month',
            '(b) where the month falls in April 1, 1998 to June 30, 1999: that 15-month transitional period',
            '(c) where the month is after June 30, 1999: the July 1 to June 30 period that includes the month',
        ],
        quote='payment period , in relation to a month, means (a) the fiscal year that includes the month, where the month is before April, 1998, (b) the period that begins on April 1, 1998 and ends on June 30, 1999, where that period includes the month, and (c) the period after June 30, 1999 that begins on July 1 of one year and ends on June 30 of the next year, where that period includes the month;',
    ),
    rule(
        'OASP-2-PAYMENT-QUARTER', '2', '2', 'definition', 'the Act',
        '“payment quarter” means a period of three months commencing on April 1, July 1, October 1, or January 1 in a payment period.',
        quote='payment quarter means a period of three months commencing on the first day of April, July, October or January in a payment period;',
        amounts=[('payment_quarter_months', 3, 1)],
        def_links=['OASP-2-PAYMENT-PERIOD'],
    ),
    rule(
        'OASP-2-PENSION', '2', '2', 'definition', 'the Act',
        '“pension” means a monthly pension authorized to be paid under Part I. Part I comprises ss. 3–9.3: ss. 3–7.1 are encoded in this block (oas-pension-eligibility-amount), while ss. 8–9.3 (commencement, suspension, cessation, resumption, cancellation) belong to sibling sub-block oas-pension-payment (not encoded here).',
        quote='pension means a monthly pension authorized to be paid under Part I;',
    ),
    rule(
        'OASP-2-PENSIONER', '2', '2', 'definition', 'the Act',
        '“pensioner” means a person whose application for a pension has been approved.',
        quote='pensioner means a person whose application for a pension has been approved;',
        def_links=['OASP-2-APPLICATION', 'OASP-2-PENSION'],
    ),
    rule(
        'OASP-2-PRESCRIBED', '2', '2', 'definition', 'the Act',
        "“prescribed” means prescribed by the regulations. Bilingual note: English-only defined term ('Version anglaise seulement'); the French text expresses 'prévus par règlement' or 'réglementaires' directly. The Old Age Security Regulations (C.R.C., c. 1246) are outside this block.",
        quote='prescribed means prescribed by the regulations;',
    ),
    rule(
        'OASP-2-SECOND-ADJ-Q', '2', '2', 'definition', 'the Act',
        '“second adjustment quarter”, in relation to a payment quarter commencing on April 1, July 1, October 1, or January 1, means the three-month period commencing on the immediately preceding August 1, November 1, February 1, or May 1 respectively.',
        conditions=[
            '(a) if the payment quarter commences on April 1 in a payment period, the 3-month period commencing on the immediately preceding August 1',
            '(b) if the payment quarter commences on July 1 in a payment period, the 3-month period commencing on the immediately preceding November 1',
            '(c) if the payment quarter commences on October 1 in a payment period, the 3-month period commencing on the immediately preceding February 1',
            '(d) if the payment quarter commences on January 1 in a payment period, the 3-month period commencing on the immediately preceding May 1',
        ],
        quote='second adjustment quarter , in relation to a payment quarter, means, (a) if the payment quarter commences on the first day of April in a payment period, the period of three months commencing on the first day of August immediately before that first day of April,',
        amounts=[('adjustment_quarter_months', 3, 1)],
        def_links=['OASP-2-PAYMENT-QUARTER', 'OASP-2-PAYMENT-PERIOD'],
    ),
    rule(
        'OASP-2-SUPPLEMENT', '2', '2', 'definition', 'the Act',
        '“supplement” means a monthly guaranteed income supplement authorized to be paid under Part II. Part II itself (ss. 10–18.2, block oas-gis) is not encoded in this block.',
        quote='supplement means a monthly guaranteed income supplement authorized to be paid under Part II;',
    ),
    # =====================================================================
    # Section 2.1(1): meaning of 'amount of a full monthly pension' (s. 2.2 is repealed)
    # =====================================================================
    rule(
        'OASP-2.1-1', '2.1(1)', '2.1', 'definition', 'the Act',
        'In this Act, a reference to the “amount of a full monthly pension” means the amount of a full monthly pension as calculated in accordance with section 7 (including the s. 7(5) age-75 10% enhancement where applicable) that has not been increased under subsection 7.1(1) or (2).',
        conditions=[
            'calculated in accordance with section 7',
            'excludes any voluntary deferral increase under subsection 7.1(1) or (2)',
        ],
        quote='In this Act, a reference to the amount of a full monthly pension means the amount of a full monthly pension, as it is calculated in accordance with section 7, that has not been increased under subsection 7.1(1) or (2).',
        def_links=['OASP-2-PENSION', 'OASP-7-1', 'OASP-7-2', 'OASP-7-3', 'OASP-7-5'],
    ),
    # =====================================================================
    # Section 3: eligibility and amount of full and partial monthly pension
    # =====================================================================
    rule(
        'OASP-3-1A', '3(1)(a)', '3', 'permission', 'the Crown',
        "Subject to the Act and the regulations, a full monthly pension may be paid to every person who was a pensioner on July 1, 1977. Bilingual note (R. v. Daoust): EN uses permissive phrasing ('may be paid'), whereas FR uses entitlement phrasing ('la pleine pension est payable ... Sous réserve des autres dispositions de la présente loi'); shared meaning confers full-pension eligibility subject to the rest of the Act and regulations. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the person was a pensioner on July 1, 1977',
        ],
        overrides=[
            edge(
                'subjectTo',
                'this Act',
                'Subject to this Act and the regulations',
                'Subordinates full-pension payment under s. 3(1)(a) to the rest of the Act (e.g., s. 5(3) incarceration bar, Part I ss. 8–9.3 in oas-pension-payment, and Part IV) and to the Old Age Security Regulations.',
            ),
            edge(
                'subjectTo',
                'the regulations',
                'Subject to this Act and the regulations',
            ),
        ],
        quote='Subject to this Act and the regulations, a full monthly pension may be paid to (a) every person who was a pensioner on July 1, 1977;',
        def_links=['OASP-2-PENSION', 'OASP-2-PENSIONER'],
    ),
    rule(
        'OASP-3-1B', '3(1)(b)', '3', 'permission', 'the Crown',
        "Subject to the Act and the regulations, a full monthly pension may be paid to every person who (i) on July 1, 1977 was not a pensioner, had attained age 25, and either resided in Canada, had previously resided in Canada for any period after age 18, or possessed a valid immigration visa; (ii) has attained age 65; and (iii) has resided in Canada for the 10 years immediately preceding approval, OR has been present in Canada after age 18 prior to those 10 years for an aggregate period at least 3 times the aggregate periods of absence during those 10 years and has resided in Canada for at least 1 year immediately preceding approval. Bilingual note (R. v. Daoust): EN 'may be paid' vs FR 'est payable' (same entitlement shared meaning as s. 3(1)(a)). 'Resided in Canada', 'present in Canada' (OAS Regs s. 21 under s. 34(h)), and 'valid immigration visa' (immigration legislation) are outside this block. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            '(i) on July 1, 1977, the person was not a pensioner and had attained 25 years of age',
            '(i) on July 1, 1977, the person either resided in Canada, or (if not residing in Canada) had resided in Canada for any period after attaining 18 years of age or possessed a valid immigration visa',
            '(ii) the person has attained 65 years of age',
            '(iii) the person either: (A) resided in Canada for the 10 years immediately preceding the day on which their application is approved; OR (B) after attaining 18 years of age, was present in Canada prior to those 10 years for an aggregate period at least equal to 3 times the aggregate periods of absence from Canada during those 10 years AND resided in Canada for at least 1 year immediately preceding the day on which their application is approved',
        ],
        overrides=[
            edge(
                'subjectTo',
                'this Act',
                'Subject to this Act and the regulations',
                'Subordinates pre-July 1, 1977 age-25+ cohort full-pension payment under s. 3(1)(b) to the rest of the Act (including s. 4(1) legal residence, s. 5(1) application/approval, s. 5(3) incarceration bar, ss. 8–9.3, and Part IV) and to the regulations.',
            ),
            edge(
                'subjectTo',
                'the regulations',
                'Subject to this Act and the regulations',
            ),
        ],
        quote='(b) every person who (i) on July 1, 1977 was not a pensioner but had attained twenty-five years of age and resided in Canada or, if that person did not reside in Canada, had resided in Canada for any period after attaining eighteen years of age or possessed a valid immigration visa, (ii) has attained sixty-five years of age, and (iii) has resided in Canada for the ten years immediately preceding the day on which that person’s application is approved or, if that person has not so resided, has, after attaining eighteen years of age, been present in Canada prior to those ten years for an aggregate period at least equal to three times the aggregate periods of absence from Canada during those ten years, and has resided in Canada for at least one year immediately preceding the day on which that person’s application is approved;',
        amounts=[('qualifying_age_1977_years', 25, 1), ('min_residence_age_years', 18, 1), ('pension_age_years', 65, 1), ('preceding_residence_years', 10, 1), ('presence_to_absence_multiplier', 3, 1), ('min_final_residence_years', 1, 1)],
        def_links=['OASP-2-PENSION', 'OASP-2-PENSIONER', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-3-1C', '3(1)(c)', '3', 'permission', 'the Crown',
        "Subject to the Act and the regulations, a full monthly pension may be paid to every person who (i) was not a pensioner on July 1, 1977, (ii) has attained age 65, and (iii) has resided in Canada after attaining age 18 and prior to the day on which their application is approved for an aggregate period of at least 40 years. Bilingual note (R. v. Daoust): EN 'may be paid' vs FR 'est payable' (chapeau). 'Resided in Canada' (OAS Regs s. 21 under s. 34(h)) is outside this block. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            '(i) the person was not a pensioner on July 1, 1977',
            '(ii) the person has attained 65 years of age',
            '(iii) the person has resided in Canada after attaining 18 years of age and prior to the day on which their application is approved for an aggregate period of at least 40 years',
        ],
        overrides=[
            edge(
                'subjectTo',
                'this Act',
                'Subject to this Act and the regulations',
                'Subordinates 40-year full-pension payment under s. 3(1)(c) to the rest of the Act (including s. 4(1) legal residence, s. 5(1) application/approval, s. 5(3) incarceration bar, ss. 8–9.3, and Part IV) and to the regulations.',
            ),
            edge(
                'subjectTo',
                'the regulations',
                'Subject to this Act and the regulations',
            ),
        ],
        quote='(c) every person who (i) was not a pensioner on July 1, 1977, (ii) has attained sixty-five years of age, and (iii) has resided in Canada after attaining eighteen years of age and prior to the day on which that person’s application is approved for an aggregate period of at least forty years.',
        amounts=[('pension_age_years', 65, 1), ('min_residence_age_years', 18, 1), ('full_pension_residence_years', 40, 1)],
        def_links=['OASP-2-PENSION', 'OASP-2-PENSIONER', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-3-2', '3(2)', '3', 'permission', 'the Crown',
        "Subject to the Act and the regulations, a partial monthly pension may be paid for any month in a payment quarter to every person who is not eligible for a full monthly pension under subsection 3(1), has attained age 65, and has resided in Canada after age 18 and prior to approval for an aggregate period of at least 10 years but less than 40 years, provided that if the aggregate period is less than 20 years the person was resident in Canada on the day preceding approval. Bilingual note (R. v. Daoust): EN uses 'may be paid for any month in a payment quarter' and cites 'under subsection (1)', whereas FR uses 'une pension partielle est payable' without repeating 'for any month in a payment quarter' or the subsection citation; shared meaning covers monthly partial pension entitlement in any payment quarter for persons ineligible for a full pension. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the person is not eligible for a full monthly pension under subsection 3(1)',
            '(a) the person has attained 65 years of age',
            '(b) the person has resided in Canada after attaining 18 years of age and prior to the day on which their application is approved for an aggregate period of at least 10 years and strictly less than 40 years',
            '(b) if that aggregate period of residence is strictly less than 20 years, the person was resident in Canada on the day preceding the day on which their application is approved (if 20 or more years, residence in Canada on the day preceding approval is not required under s. 3(2)(b))',
        ],
        overrides=[
            edge(
                'subjectTo',
                'this Act',
                'Subject to this Act and the regulations',
                'Subordinates partial-pension payment under s. 3(2) to the rest of the Act (including s. 4(1) legal residence, s. 5(1) application/approval, s. 5(3) incarceration bar, ss. 8–9.3, and Part IV) and to the regulations.',
            ),
            edge(
                'subjectTo',
                'the regulations',
                'Subject to this Act and the regulations',
            ),
        ],
        quote='Subject to this Act and the regulations, a partial monthly pension may be paid for any month in a payment quarter to every person who is not eligible for a full monthly pension under subsection (1) and (a) has attained sixty-five years of age; and (b) has resided in Canada after attaining eighteen years of age and prior to the day on which that person’s application is approved for an aggregate period of at least ten years but less than forty years and, where that aggregate period is less than twenty years, was resident in Canada on the day preceding the day on which that person’s application is approved.',
        amounts=[('pension_age_years', 65, 1), ('min_residence_age_years', 18, 1), ('min_partial_residence_years', 10, 1), ('portable_residence_years', 20, 1), ('max_partial_residence_exclusive_years', 40, 1)],
        def_links=['OASP-2-PENSION', 'OASP-2-PAYMENT-QUARTER', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-3-3', '3(3)', '3', 'definition', 'the Act',
        "Subject to subsection 7.1(3), the monthly amount of a partial monthly pension equals (n / 40) multiplied by the amount of the full monthly pension for that month (per s. 2.1(1), calculated under s. 7 including s. 7(5) for age 75+ and excluding s. 7.1(1)/(2) deferrals), where n is the applicant's aggregate years of residence in Canada after attaining age 18 and before the day the application is approved, rounded down to the next lower whole year under s. 3(4). Bilingual note (R. v. Daoust): EN expresses the formula verbally as a proportion and states 'before the day on which the application is approved', whereas FR states the explicit algebraic ratio 'n/40' and writes 'jusqu’à la date d’agrément de la demande'; read with s. 3(2)(b) (where both EN 'prior to' and FR 'avant' exclude the approval day), the shared meaning excludes the approval day. Because Expr has no integer-floor operator, yearsResidedRounded supplies the s. 3(4) rounded whole years.",
        conditions=[
            "yearsResidedRounded is the applicant's aggregate period of residence in Canada after attaining 18 years of age and before the day on which the application is approved, rounded down to the lower multiple of a year under subsection 3(4)",
            'fullMonthlyPension is the amount of the full monthly pension for that month under section 7 (per s. 2.1(1), excluding s. 7.1(1)/(2) deferral increases)',
        ],
        overrides=[
            edge(
                'subjectTo',
                '7.1(3)',
                'Subject to subsection 7.1(3)',
                'Yields to s. 7.1(3) greatest-of selection when voluntary deferral under s. 7.1(1) or 7.1(2) yields a greater monthly pension.',
            ),
        ],
        quote='Subject to subsection 7.1(3), the amount of a partial monthly pension, for any month, shall bear the same relation to the amount of the full monthly pension for that month as the aggregate period that the applicant has resided in Canada after attaining 18 years of age and before the day on which the application is approved, determined in accordance with subsection (4), bears to 40 years.',
        formula=mul(rate('1/40', var('yearsResidedRounded')), var('fullMonthlyPension')),
        amounts=[('min_residence_age_years', 18, 1), ('partial_pension_denominator_years', 40, 1), ('partial_pension_unit_fraction', 1, 40)],
        def_links=['OASP-2-PENSION', 'OASP-2.1-1', 'OASP-2-APPLICANT', 'OASP-2-APPLICATION', 'OASP-3-4'],
    ),
    rule(
        'OASP-3-4', '3(4)', '3', 'definition', 'the Act',
        "For calculating a partial monthly pension under subsection 3(3), the aggregate period of Canadian residence is rounded down to the next lower whole multiple of a year whenever it is not already a whole multiple of a year (integer floor). Bilingual note (R. v. Daoust): EN specifies 'to the lower multiple of a year when it is not a multiple of a year', whereas FR states concisely 'est arrondi au chiffre inférieur'; shared meaning is the integer floor function (an exact integer year count is unchanged). Floor truncation is not expressible in CaLaw.Rules.Expr and stays in prose.",
        conditions=[
            'applies for the purpose of calculating a partial monthly pension under subsection 3(3)',
            'applies when the aggregate period of residence is not an exact multiple of a year (exact whole-year periods are unchanged)',
        ],
        quote='For the purpose of calculating the amount of a partial monthly pension under subsection (3), the aggregate period described in that subsection shall be rounded to the lower multiple of a year when it is not a multiple of a year.',
        def_links=['OASP-2-PENSION'],
    ),
    rule(
        'OASP-3-5', '3(5)', '3', 'prohibition', 'the Crown',
        "Once a person's application for a partial monthly pension has been approved, the monthly pension payable to that person under Part I may not be increased on the basis of subsequent periods of residence in Canada. Bilingual note (R. v. Daoust): EN bars increases 'on the basis of subsequent periods of residence in Canada', whereas FR states 'Les années de résidence postérieures à l’agrément ... ne peuvent influer sur le montant de celle-ci' (omitting 'under this Part' and using 'années' / 'influer'); shared meaning prohibits post-approval Canadian residence from increasing an approved partial pension. Note: 'pensioner' appears only in the EN marginal note (not enacted text per Interpretation Act s. 14) and is intentionally excluded from defLinks. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            "the person's application for a partial monthly pension has been approved",
            'the proposed increase in monthly pension payable under Part I is on the basis of periods of residence in Canada subsequent to that approval',
        ],
        quote='Once a person’s application for a partial monthly pension has been approved, the amount of monthly pension payable to that person under this Part may not be increased on the basis of subsequent periods of residence in Canada.',
        def_links=['OASP-2-APPLICATION', 'OASP-2-PENSION'],
    ),
    # =====================================================================
    # Section 4: legal residence gate and regulatory power
    # =====================================================================
    rule(
        'OASP-4-1', '4(1)', '4', 'applicationGate', 'a person who was not a pensioner on July 1, 1977 claiming a pension under Part I',
        "A person who was not a pensioner on July 1, 1977 is eligible for a pension under Part I only if they are a Canadian citizen or legally resident in Canada on the day preceding approval (paragraph (a)), or were a Canadian citizen or legally resident in Canada on the day preceding the day they ceased to reside in Canada (paragraph (b)). Carried as an application gate on ss. 3(1)(b), 3(1)(c), and 3(2); July 1, 1977 pensioners under s. 3(1)(a) are carved out. Bilingual note: EN embeds the July 1, 1977 carve-out in the subject ('A person who was not a pensioner on July 1, 1977...'), while FR opens with an explicit exception ('Sauf en ce qui concerne les personnes qui avaient la qualité de pensionné au 1er juillet 1977'); substantive effect is identical. 'Canadian citizen' (Citizenship Act, C-29) and 'legal residence' (OAS Regs s. 22 under s. 4(2)) are outside this block. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the person was not a pensioner on July 1, 1977 (persons who were pensioners on July 1, 1977 are exempt from this gate)',
            "(a) on the day preceding the day on which the person's application is approved, the person is a Canadian citizen or, if not, is legally resident in Canada; OR",
            '(b) on the day preceding the day on which the person ceased to reside in Canada, the person was a Canadian citizen or, if not, was legally resident in Canada',
        ],
        overrides=[
            edge(
                'subjectTo',
                '3(1)(b)',
                'A person who was not a pensioner on July 1, 1977 is eligible for a pension under this Part only if',
                'Gate edge (rule-shape convention): citizenship or legal residence gates Part I pension eligibility under ss. 3(1)(b), 3(1)(c), and 3(2) for persons who were not pensioners on July 1, 1977 (July 1, 1977 pensioners under s. 3(1)(a) are carved out).',
            ),
            edge(
                'subjectTo',
                '3(1)(c)',
                'A person who was not a pensioner on July 1, 1977 is eligible for a pension under this Part only if',
            ),
            edge(
                'subjectTo',
                '3(2)',
                'A person who was not a pensioner on July 1, 1977 is eligible for a pension under this Part only if',
            ),
        ],
        quote='A person who was not a pensioner on July 1, 1977 is eligible for a pension under this Part only if (a) on the day preceding the day on which that person’s application is approved that person is a Canadian citizen or, if not, is legally resident in Canada; or (b) on the day preceding the day that person ceased to reside in Canada that person was a Canadian citizen or, if not, was legally resident in Canada.',
        def_links=['OASP-2-PENSIONER', 'OASP-2-PENSION', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-4-2', '4(2)', '4', 'power', 'the Governor in Council',
        "The Governor in Council may make regulations respecting the meaning of legal residence for the purposes of subsection 4(1). Bilingual note: EN refers to 'the meaning of legal residence' whereas FR says 'définir par règlement résident légal' (matching FR s. 4(1)); substantive regulatory power is identical. The resulting regulation (OAS Regulations s. 22) is outside this block.",
        conditions=[
            'regulations are made for the purposes of subsection 4(1)',
        ],
        quote='The Governor in Council may make regulations respecting the meaning of legal residence for the purposes of subsection (1).',
    ),
    # =====================================================================
    # Section 4.1: automatic-enrolment eligibility presumptions
    # =====================================================================
    rule(
        'OASP-4.1', '4.1', '4.1', 'definition', 'the Act',
        'Where the Minister intends to waive the application requirement in respect of a person under subsection 5(4) and information available to the Minister under the Act with respect to that person includes the prescribed information, the person is presumed, in the absence of evidence to the contrary, to have met (a) the requirements of subparagraph 3(1)(b)(iii) or (c)(iii) or paragraph 3(2)(b) (the residence requirements in subsection 3(1) or (2), including s. 3(1)(b)(iii) 3-for-1 presence/prior-year limbs and s. 3(2)(b) day-before-approval residence for 10–19 year residents), or (b) the citizenship or legal-residence requirements of paragraph 4(1)(a) or (b). The prescribed information rules in the OAS Regulations are outside this block. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'the Minister intends to waive the requirement for an application in respect of the person under subsection 5(4)',
            'the information available to the Minister under the Act with respect to that person includes the prescribed information',
            'there is no evidence to the contrary (rebuttable presumption)',
        ],
        overrides=[
            edge(
                'deeming',
                'the person having met the residence requirements of subparagraph 3(1)(b)(iii) or (c)(iii) or paragraph 3(2)(b)',
                'the person is presumed, in the absence of evidence to the contrary, to have met the requirements of',
                'Rebuttable statutory presumption for automatic-enrolment waivers under s. 5(4) when the Minister holds prescribed information with respect to the person; paragraph (a) covers the residence requirements of subparagraph 3(1)(b)(iii) or (c)(iii) or paragraph 3(2)(b) and paragraph (b) covers the citizenship or legal-residence requirements of paragraph 4(1)(a) or (b).',
            ),
            edge(
                'deeming',
                'the person having met the citizenship or legal residence requirements of paragraph 4(1)(a) or (b)',
                'the person is presumed, in the absence of evidence to the contrary, to have met the requirements of',
            ),
        ],
        quote='If the Minister intends to waive the requirement for an application in respect of a person under subsection 5(4) and the information available to the Minister under this Act with respect to that person includes the prescribed information, the person is presumed, in the absence of evidence to the contrary, to have met the requirements of (a) subparagraph 3(1)(b)(iii) or (c)(iii) or paragraph 3(2)(b); or (b) paragraph 4(1)(a) or (b).',
        def_links=['OASP-2-MINISTER', 'OASP-2-APPLICATION', 'OASP-2-PRESCRIBED'],
    ),
    # =====================================================================
    # Section 5: application limitations, allowance deeming, incarceration bar, and age-65 waiver lifecycle
    # =====================================================================
    rule(
        'OASP-5-1A', '5(1)', '5', 'prohibition', 'the Crown',
        "No pension may be paid to any person unless the person is qualified under subsection 3(1) or (2), an application for a pension has been made by or on behalf of the person (or deemed made under s. 5(2) or waived under s. 5(4)), and the application has been approved. Bilingual note (R. v. Daoust): EN states a payment prohibition ('No pension may be paid to any person unless...'), whereas FR states an affirmative prerequisite for the recipient ('Pour toucher la pension, la personne qui y a droit ... doit faire agréer la demande...'); both impose the same three cumulative prerequisites before pension payment. Encoded as prohibition (actor: the Crown) with negation-polarity trigger conditions. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'prohibition triggers whenever any of the three cumulative statutory prerequisites is NOT met: (i) the person is not qualified under subsection 3(1) or (2), OR (ii) no application for a pension has been made by or on behalf of the person (and not deemed made under s. 5(2) or waived under s. 5(4)), OR (iii) the application has not been approved',
        ],
        quote='No pension may be paid to any person unless that person is qualified under subsection 3(1) or (2), an application therefor has been made by or on behalf of that person and the application has been approved,',
        def_links=['OASP-2-PENSION', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-5-1B', '5(1)', '5', 'prohibition', 'the Crown',
        "Except as provided in the Act (such as retroactive approval under s. 8(1)–(2) in sibling block oas-pension-payment), no pension may be paid to any person in respect of any period prior to the day on which that person's application is approved. Bilingual note (R. v. Daoust): EN explicitly anchors non-retroactivity to 'any period prior to the day on which that person’s application is approved', whereas FR states concisely 'Le paiement de la pension n’est rétroactif que dans la mesure prévue par la présente loi'; under R. v. Daoust, EN supplies the explicit benchmark date (approval day) consistent with s. 8(1)–(2). Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            "the period for which pension payment is claimed is prior to the day on which the person's application is approved",
            'no statutory exception in the Act (e.g., s. 8(1) or s. 8(2) retroactive approval) authorizes payment for that prior period',
        ],
        overrides=[
            edge(
                'exception',
                'this Act',
                'except as provided in this Act',
                "Yields to statutory retroactivity exceptions elsewhere in the Act, notably s. 8(1) and s. 8(2) retroactive approval (in sibling sub-block oas-pension-payment) and s. 28.1 incapacity backdating (in oas-general-recovery); by contrast, s. 26.1 deems a waived application made on the waiver day and confirms an 11-month payment cap rather than authorizing pre-approval payment.",
            ),
        ],
        quote='except as provided in this Act, no pension may be paid to any person in respect of any period prior to the day on which that person’s application is approved.',
        def_links=['OASP-2-PENSION', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-5-2', '5(2)', '5', 'power', 'the Minister',
        'Where a Part III allowance ceases to be payable to a person because the person reached age 65, the Minister may deem a subsection 5(1) pension application to have been made by that person and approved on the day the person reached age 65. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'an allowance under Part III ceases to be payable to the person',
            'the cessation is by reason of the person having reached 65 years of age',
        ],
        overrides=[
            edge(
                'deeming',
                'an application under subsection 5(1) made by the person on the day they reached age 65',
                'deem an application under subsection (1) to have been made by that person and approved, on the day on which the person reached that age',
                "Authorizes the Minister to deem both the making and the approval of a s. 5(1) pension application on the person's 65th birthday when a Part III allowance expires at age 65.",
            ),
            edge(
                'deeming',
                'approval of that application on the day the person reached age 65',
                'deem an application under subsection (1) to have been made by that person and approved, on the day on which the person reached that age',
            ),
        ],
        quote='Where an allowance ceases to be payable to a person by reason of that person having reached sixty-five years of age, the Minister may deem an application under subsection (1) to have been made by that person and approved, on the day on which the person reached that age.',
        amounts=[('qualifying_age_years', 65, 1)],
        def_links=['OASP-2-ALLOWANCE', 'OASP-2-MINISTER', 'OASP-2-APPLICATION'],
    ),
    rule(
        'OASP-5-3', '5(3)', '5', 'prohibition', 'the Crown',
        "No pension may be paid in respect of a period of incarceration, exclusive of the first month of that period, to a person subject to a sentence of imprisonment (a) to be served in a federal penitentiary by virtue of any Act of Parliament, or (b) exceeding 90 days to be served in a provincial prison (as defined in Prisons and Reformatories Act s. 2(1)) where the provincial government has entered into an agreement under DESDA s. 41. Note: 'subject to a sentence of imprisonment' (FR 'assujettie à l’une des peines') is a factual status condition, not a statutory override edge. External definitions ('penitentiary' under CCRA, 'prison' under PRA, DESDA s. 41 agreements) and post-release resumption (s. 9.2, oas-pension-payment) are outside this block. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the payment is in respect of a period of incarceration, excluding the first month of that period',
            '(a) the person is subject to a sentence of imprisonment to be served in a penitentiary by virtue of any Act of Parliament; OR',
            '(b) the person is subject to a sentence of imprisonment strictly exceeding 90 days to be served in a prison as defined in s. 2(1) of the Prisons and Reformatories Act, and the government of the province where the prison is located has entered into an agreement under s. 41 of the Department of Employment and Social Development Act',
        ],
        quote='No pension may be paid in respect of a period of incarceration — exclusive of the first month of that period — to a person who is subject to a sentence of imprisonment (a) that is to be served in a penitentiary by virtue of any Act of Parliament; or (b) that exceeds 90 days and is to be served in a prison, as defined in subsection 2(1) of the Prisons and Reformatories Act , if the government of the province in which the prison is located has entered into an agreement under section 41 of the Department of Employment and Social Development Act .',
        amounts=[('excluded_initial_months', 1, 1), ('provincial_prison_min_days', 90, 1)],
        def_links=['OASP-2-PENSION'],
    ),
    rule(
        'OASP-5-4', '5(4)', '5', 'power', 'the Minister',
        "On the day on which a person attains age 65, the Minister may waive the subsection 5(1) requirement for an application if the Minister is satisfied on that day, based on information available under the Act, that the person is qualified under subsection 3(1) or (2) for payment of a pension. Bilingual note (R. v. Daoust, Layer 6 escalation): EN attaches the age-65 date to the act of waiving ('The Minister may, on the day on which a person attains 65 years of age, waive... if the Minister is satisfied'), whereas FR attaches the age-65 date to the Minister's satisfaction ('Le ministre peut dispenser ... si, le jour où la personne atteint l’âge de soixante-cinq ans, il est convaincu', paralleling EN and FR s. 11(3.1) for GIS). Under R. v. Daoust Step 1, the narrower shared intersection requires both waiver execution and Ministerial satisfaction on the person's 65th birthday (aligning with pre-65 deadlines in ss. 5(6)–(8) and the deemed waiver-day application date in s. 26.1); whether a waiver executed before or after the 65th birthday is valid where satisfaction held on the 65th birthday is escalated for Layer 6 adjudication. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the waiver is exercised on the day on which the person attains 65 years of age',
            'on the day on which the person attains 65 years of age, the Minister is satisfied, based on information available to the Minister under the Act, that the person is qualified under subsection 3(1) or (2) for payment of a pension',
        ],
        overrides=[
            edge(
                'exception',
                '5(1)',
                'waive the requirement referred to in subsection (1) for an application',
                'Displaces the s. 5(1) requirement that an application be made when the Minister grants an automatic-enrolment waiver at age 65 (paired with s. 26.1 deeming the application made on the waiver day, in oas-general-recovery).',
            ),
        ],
        quote='The Minister may, on the day on which a person attains 65 years of age, waive the requirement referred to in subsection (1) for an application if the Minister is satisfied, based on information that is available to him or her under this Act, that the person is qualified under subsection 3(1) or (2) for the payment of a pension.',
        amounts=[('qualifying_age_years', 65, 1)],
        def_links=['OASP-2-MINISTER', 'OASP-2-APPLICATION', 'OASP-2-PENSION'],
    ),
    rule(
        'OASP-5-5', '5(5)', '5', 'duty', 'the Minister',
        'If the Minister intends to waive the requirement for an application in respect of a person, the Minister shall notify the person in writing of that intention and provide the information on which the Minister intends to rely to approve payment of a pension. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'the Minister intends to waive the requirement for an application in respect of the person under subsection 5(4)',
        ],
        quote='If the Minister intends to waive the requirement for an application in respect of a person, the Minister shall notify the person in writing of that intention and provide them with the information on which the Minister intends to rely to approve the payment of a pension.',
        def_links=['OASP-2-MINISTER', 'OASP-2-APPLICATION', 'OASP-2-PENSION'],
    ),
    rule(
        'OASP-5-6', '5(6)', '5', 'duty', 'a person notified under subsection 5(5)',
        'Before the day on which they attain age 65, a person notified under subsection 5(5) shall file with the Minister a statement correcting any inaccuracies in the information provided by the Minister under subsection 5(5). Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'before the day on which the person attains 65 years of age',
            'there are inaccuracies in the information provided by the Minister under subsection 5(5)',
        ],
        quote='The person shall, before the day on which they attain 65 years of age, file with the Minister a statement in which the person corrects any inaccuracies in the information provided by the Minister under subsection (5).',
        amounts=[('qualifying_age_years', 65, 1)],
        def_links=['OASP-2-MINISTER'],
    ),
    rule(
        'OASP-5-7', '5(7)', '5', 'permission', 'a person notified under subsection 5(5)',
        'Before the day on which they attain age 65, a person notified under subsection 5(5) may decline a waiver of the application requirement by notifying the Minister in writing of their decision to do so. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'before the day on which the person attains 65 years of age',
            'the person notifies the Minister in writing of their decision to decline the waiver',
        ],
        quote='The person may, before the day on which they attain 65 years of age, decline a waiver of the requirement for an application by notifying the Minister in writing of their decision to do so.',
        amounts=[('qualifying_age_years', 65, 1)],
        def_links=['OASP-2-APPLICATION', 'OASP-2-MINISTER'],
    ),
    rule(
        'OASP-5-8', '5(8)', '5', 'power', 'the Minister',
        'Even if the requirement for an application is intended to be waived under subsection 5(4), the Minister may, before the day on which the person attains age 65, require that the person make an application for payment of a pension, and in that case the Minister shall notify the person in writing of that requirement. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'exercised before the day on which the person attains 65 years of age',
            'if exercised, the Minister must notify the person in writing of the requirement to make an application',
        ],
        overrides=[
            edge(
                'notwithstanding',
                '5(4)',
                'Even if the requirement for an application is intended to be waived in respect of a person under subsection (4)',
                'Allows the Minister before the person turns 65 to override an intended s. 5(4) automatic-enrolment waiver and require a formal application.',
            ),
        ],
        quote='Even if the requirement for an application is intended to be waived in respect of a person under subsection (4), the Minister may, before the day on which the person attains 65 years of age, require that the person make an application for payment of a pension and, in that case, the Minister shall notify the person in writing of that requirement.',
        amounts=[('qualifying_age_years', 65, 1)],
        def_links=['OASP-2-APPLICATION', 'OASP-2-MINISTER', 'OASP-2-PENSION'],
    ),
    # =====================================================================
    # Section 5.1: withdrawal of pension application
    # =====================================================================
    rule(
        'OASP-5.1-1', '5.1(1)', '5.1', 'permission', 'an applicant',
        'An applicant may withdraw an application for a pension by giving written notice of withdrawal to the Minister at any time before payment of the pension commences. Commencement of payment (s. 8) and post-commencement cancellation (s. 9.3) live in sibling sub-block oas-pension-payment. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'the applicant gives written notice of withdrawal to the Minister',
            'notice is given before payment of the pension commences',
        ],
        quote='An applicant may withdraw an application for a pension by giving a written notice of their withdrawal to the Minister at any time before payment of the pension commences.',
        def_links=['OASP-2-APPLICANT', 'OASP-2-APPLICATION', 'OASP-2-PENSION', 'OASP-2-MINISTER'],
    ),
    rule(
        'OASP-5.1-2', '5.1(2)', '5.1', 'prohibition', 'the Crown',
        "If an application for a pension is withdrawn under subsection 5.1(1), the withdrawn application shall not after that time be used to determine the applicant's eligibility for a pension. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the application for a pension has been withdrawn under subsection 5.1(1)',
            'the time is after the withdrawal',
            "the proposed use is for determining the applicant's eligibility for a pension",
        ],
        quote='If an application for a pension is withdrawn under subsection (1), the withdrawn application shall not after that time be used for the purpose of determining the applicant’s eligibility for a pension.',
        def_links=['OASP-2-APPLICATION', 'OASP-2-PENSION', 'OASP-2-APPLICANT'],
    ),
    # =====================================================================
    # Section 6: census statistics age verification
    # =====================================================================
    rule(
        'OASP-6', '6', '6', 'power', 'the Minister',
        "Subject to conditions specified in the regulations, the Minister is entitled, for ascertaining the age of any pensioner or applicant for a pension, to obtain from Statistics Canada on request any age information contained in the returns of any census taken more than 30 years before the date of the request. Bilingual note (R. v. Daoust): three EN/FR divergences resolve to the narrower and clearer EN text — (1) EN restricts records to age information 'contained in the returns of any census' rather than broader FR 'tous les renseignements pertinents recueillis lors de recensements'; (2) EN limits scope to 'any applicant for a pension' (confirmed by Part III s. 26(1) separately extending s. 6 to allowances) rather than unqualified FR 'd’un demandeur'; and (3) EN anchors the 30-year cutoff unambiguously to 'the date of the request' (Minister's request to Statistics Canada) rather than ambiguous FR 'la date de la demande'. Regulatory conditions and the Statistics Act are outside this block. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the request is made for the purpose of ascertaining the age of a pensioner or an applicant for a pension',
            'the census returns are from a census taken strictly more than 30 years before the date of the request',
            'conditions specified in the Old Age Security Regulations are satisfied',
        ],
        overrides=[
            edge(
                'subjectTo',
                'the conditions specified in the regulations',
                'Subject to the conditions specified in the regulations',
                "Subordinates the Minister's entitlement to obtain census age records from Statistics Canada to conditions in the Old Age Security Regulations (not encoded).",
            ),
        ],
        quote='Subject to the conditions specified in the regulations, the Minister is entitled, for the purpose of ascertaining the age of any pensioner or any applicant for a pension, to obtain from Statistics Canada, on request, any information respecting the age of a pensioner or applicant that is contained in the returns of any census taken more than thirty years before the date of the request.',
        amounts=[('min_census_age_years', 30, 1)],
        def_links=['OASP-2-MINISTER', 'OASP-2-PENSIONER', 'OASP-2-APPLICANT', 'OASP-2-PENSION'],
    ),
    # =====================================================================
    # Section 7: basic full monthly pension, quarterly CPI adjustment, non-decrease floor, deflation freeze, and age-75 10% increase
    # =====================================================================
    rule(
        'OASP-7-1', '7(1)', '7', 'definition', 'the Act',
        'The basic amount of the full monthly pension that may be paid to any person for a month in the payment quarter commencing on January 1, 1985 is $273.80 (exact rational 27380/100 = 1369/5). Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'applies to a month in the payment quarter commencing on January 1, 1985',
        ],
        quote='The amount of the full monthly pension that may be paid to any person for a month in the payment quarter commencing on January 1, 1985 is two hundred and seventy-three dollars and eighty cents.',
        formula=lit('27380/100'),
        amounts=[('base_full_pension_1985_dollars', 27380, 100)],
        def_links=['OASP-2-PENSION', 'OASP-2-PAYMENT-QUARTER'],
    ),
    rule(
        'OASP-7-2', '7(2)', '7', 'definition', 'the Act',
        "For any month in a payment quarter commencing after March 31, 1985, the full monthly pension is adjusted quarterly in the manner prescribed by regulation by multiplying (a) the full monthly pension for a month in the immediately preceding three-month period by (b) the ratio of the Consumer Price Index for the first adjustment quarter to the Consumer Price Index for the second adjustment quarter. Bilingual note: EN frames per person ('Where a full monthly pension has been authorized to be paid to a person') and says 'three month period immediately before', while FR states the regime-level rule ('Le montant de la pleine pension est rajusté trimestriellement') and says 'trimestre de paiement précédent'; identical substantive calculation. Because CaLaw.Rules.Expr has no variable-denominator division, cpiRatio supplies the precomputed CPI_1 / CPI_2 ratio; regulatory rounding under s. 34(b) is outside this block. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'month is in any payment quarter commencing after March 31, 1985',
            'adjusted quarterly in the manner prescribed by regulation',
            'cpiRatio is the ratio of CPI for the first adjustment quarter to CPI for the second adjustment quarter relating to that payment quarter (subject to s. 7(4) freeze and baseline deeming)',
        ],
        quote='Where a full monthly pension has been authorized to be paid to a person, the amount of the pension shall be adjusted quarterly, in such manner as may be prescribed by regulation, so that the amount that may be paid to that person for a month in any payment quarter commencing after March 31, 1985 is the amount obtained by multiplying (a) the amount of the pension that might have been paid to that person for a month in the three month period immediately before that payment quarter by (b) the ratio that the Consumer Price Index for the first adjustment quarter that relates to that payment quarter bears to the Consumer Price Index for the second adjustment quarter that relates to that payment quarter.',
        formula=mul(var('prevFullPension'), var('cpiRatio')),
        amounts=[('preceding_period_months', 3, 1)],
        def_links=['OASP-2-PENSION', 'OASP-2-PRESCRIBED', 'OASP-2-PAYMENT-QUARTER', 'OASP-2-CPI', 'OASP-2-FIRST-ADJ-Q', 'OASP-2-SECOND-ADJ-Q', 'OASP-7-1'],
    ),
    rule(
        'OASP-7-3', '7(3)', '7', 'definition', 'the Act',
        "Notwithstanding subsection 7(2), the amount of a full monthly pension payable for any month in a payment quarter shall not be less than the amount of the full monthly pension for any month in the immediately preceding three-month period (downward-ratchet floor: greater(indexedFullPension, prevFullPension)). Bilingual note (R. v. Daoust): EN frames as a 'Notwithstanding subsection (2)' floor ('shall be not less than'), whereas FR frames as an explicit non-application exception ('Le paragraphe (2) ne s’applique pas dans les cas où le rajustement entraînerait une diminution...'); both produce the identical no-decrease floor.",
        overrides=[
            edge(
                'notwithstanding',
                '7(2)',
                'Notwithstanding subsection (2)',
                "Prevents quarterly CPI indexation under s. 7(2) from reducing the full monthly pension below the preceding payment quarter (FR frames as non-application: 'Le paragraphe (2) ne s’applique pas...').",
            ),
        ],
        quote='Notwithstanding subsection (2), the amount of a full monthly pension that may be paid to a pensioner for any month in a payment quarter shall be not less than the amount of the full monthly pension that was or may be paid to a pensioner for any month in the three month period immediately before that payment quarter.',
        formula=greater(var('indexedFullPension'), var('prevFullPension')),
        amounts=[('preceding_period_months', 3, 1)],
        def_links=['OASP-2-PENSION', 'OASP-2-PENSIONER', 'OASP-2-PAYMENT-QUARTER', 'OASP-7-2'],
    ),
    rule(
        'OASP-7-4', '7(4)', '7', 'applicationGate', 'the Act',
        "Where the Consumer Price Index for the first adjustment quarter is strictly lower than for the second adjustment quarter, (a) no pension adjustment under subsection 7(2) is made for that payment quarter, and (b) no adjustment under subsection 7(2) is made for any subsequent payment quarter until a subsequent payment quarter's first adjustment quarter CPI is strictly higher than the second adjustment quarter CPI for the initial drop quarter in paragraph (a), in which case that pre-drop second adjustment quarter is deemed to be the second adjustment quarter for the recovery quarter. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'in relation to a payment quarter (quarter A), CPI for its first adjustment quarter is strictly lower than CPI for its second adjustment quarter',
            '(a) no s. 7(2) pension adjustment is made for quarter A',
            "(b) no s. 7(2) pension adjustment is made for any subsequent payment quarter until a subsequent payment quarter's first adjustment quarter CPI is strictly higher than quarter A's second adjustment quarter CPI, at which point quarter A's second adjustment quarter is deemed to be the second adjustment quarter for that recovery quarter",
        ],
        overrides=[
            edge(
                'exception',
                '7(2)',
                'no pension adjustment shall be made pursuant to subsection (2) in respect of that payment quarter',
                'Suspends s. 7(2) quarterly CPI adjustment in any quarter where first-adjustment-quarter CPI is below second-adjustment-quarter CPI.',
            ),
            edge(
                'exception',
                '7(2)',
                'no pension adjustment shall be made pursuant to that subsection in respect of any subsequent payment quarter',
                'Continues suspending s. 7(2) quarterly adjustments in subsequent quarters until first-adjustment-quarter CPI exceeds the pre-drop second-adjustment-quarter CPI.',
            ),
            edge(
                'deeming',
                'the second adjustment quarter relating to the recovery payment quarter',
                'shall be deemed to be the second adjustment quarter that relates to that subsequent payment quarter',
                'Carries forward the pre-deflation second adjustment quarter from paragraph (a) as the CPI baseline when indexation resumes.',
            ),
        ],
        quote='Where, in relation to any payment quarter, the Consumer Price Index for the first adjustment quarter is lower than the Consumer Price Index for the second adjustment quarter, (a) no pension adjustment shall be made pursuant to subsection (2) in respect of that payment quarter; and (b) no pension adjustment shall be made pursuant to that subsection in respect of any subsequent payment quarter until, in relation to a subsequent payment quarter, the Consumer Price Index for the first adjustment quarter that relates to that subsequent payment quarter is higher than the Consumer Price Index for the second adjustment quarter that relates to the payment quarter referred to in paragraph (a), in which case the second adjustment quarter that relates to the payment quarter referred to in that paragraph shall be deemed to be the second adjustment quarter that relates to that subsequent payment quarter.',
        def_links=['OASP-2-PAYMENT-QUARTER', 'OASP-2-CPI', 'OASP-2-FIRST-ADJ-Q', 'OASP-2-SECOND-ADJ-Q', 'OASP-2-PENSION'],
    ),
    rule(
        'OASP-7-5', '7(5)', '7', 'definition', 'the Act',
        'Beginning in the payment quarter commencing on July 1, 2022, for the period beginning in the month after the month in which a person attains age 75, the amount of the full monthly pension calculated under subsections 7(1) to (4) is increased by 10% (fullPensionBase + 10% * fullPensionBase = 11/10 * fullPensionBase). Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'month is in the payment quarter commencing on July 1, 2022 or any subsequent payment quarter',
            'month is in the period beginning in the month after the month in which the person attains 75 years of age',
            'fullPensionBase is the full monthly pension calculated under subsections 7(1) to (4)',
        ],
        quote='Beginning in the payment quarter commencing on July 1, 2022, for the period that begins in the month after the month in which a person attains 75 years of age, the amount of the full monthly pension, as it is calculated in accordance with subsections (1) to (4), is increased by 10%.',
        formula=add(var('fullPensionBase'), rate('10/100', var('fullPensionBase'))),
        amounts=[('age_75_threshold_years', 75, 1), ('age_75_increase_rate', 10, 100)],
        def_links=['OASP-2-PAYMENT-QUARTER', 'OASP-2-PENSION', 'OASP-7-1', 'OASP-7-2', 'OASP-7-3'],
    ),
    # =====================================================================
    # Section 7.1: voluntary deferral (0.6%/month), greatest-of selection, deferral limitations, and age-75 compounding
    # =====================================================================
    rule(
        'OASP-7.1-1', '7.1(1)', '7.1', 'definition', 'the Act',
        'If a person applies for their pension after becoming qualified to receive a full monthly pension, the amount of that full monthly pension calculated under subsections 7(1) to (4) (excluding s. 7(5)) is increased by 0.6% (6/1000) for each countable deferral month from the month after qualification through the month of application approval (subject to s. 7.1(4) exclusions, effectively capping deferral at 60 months / +36% between ages 65 and 70). The variable deferralMonths supplies the count of eligible deferral months after s. 7.1(4) exclusions. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'the person applies for their pension after becoming qualified to receive a full monthly pension',
            'fullPensionBase is the full monthly pension calculated under subsections 7(1) to (4) (excluding the s. 7(5) age-75 enhancement)',
            'deferralMonths is the number of countable months in the period starting in the month after qualification and ending in the month of approval, excluding any months barred by subsection 7.1(4)',
        ],
        quote='If a person applies for their pension after they become qualified to receive a full monthly pension, the amount of that pension, as it is calculated in accordance with subsections 7(1) to (4), is increased by 0.6% for each month in the period that begins in the month after the month in which the person becomes qualified for that pension and that ends in the month in which the person’s application is approved.',
        formula=add(var('fullPensionBase'), mul(rate('6/1000', var('fullPensionBase')), var('deferralMonths'))),
        amounts=[('monthly_deferral_rate', 6, 1000)],
        def_links=['OASP-2-PENSION', 'OASP-2-APPLICATION', 'OASP-7-1', 'OASP-7-2', 'OASP-7-3'],
    ),
    rule(
        'OASP-7.1-2', '7.1(2)', '7.1', 'definition', 'the Act',
        'If a person applies for their pension after becoming qualified to receive a partial monthly pension, the amount of that partial monthly pension calculated under subsection 3(3) without regard to subsection 7(5), as at the time they became qualified, is increased by 0.6% (6/1000) for each countable deferral month from the month after qualification through the month of application approval (subject to s. 7.1(4) exclusions). Excluding s. 7(5) prevents double-counting the age-75 10% enhancement, which s. 7.1(6) separately applies to the deferred partial pension. Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'the person applies for their pension after becoming qualified to receive a partial monthly pension',
            'partialPensionAtQual is the partial monthly pension calculated under subsection 3(3) without regard to subsection 7(5) at the time the person became qualified for a partial monthly pension',
            'deferralMonths is the number of countable months in the period starting in the month after qualification and ending in the month of approval, excluding any months barred by subsection 7.1(4)',
        ],
        overrides=[
            edge(
                'exception',
                '7(5)',
                'without regard to subsection 7(5)',
                'Excludes the s. 7(5) age-75 10% enhancement from the s. 3(3) partial pension base before applying the 0.6%/month deferral increase; s. 7.1(6) separately applies the 10% enhancement to the deferred partial pension at age 75+.',
            ),
        ],
        quote='If a person applies for their pension after they become qualified to receive a partial monthly pension, the amount of that pension, as it is calculated in accordance with subsection 3(3) without regard to subsection 7(5), at the time that they become qualified for that pension, is increased by 0.6% for each month in the period that begins in the month after that time and that ends in the month in which the person’s application is approved.',
        formula=add(var('partialPensionAtQual'), mul(rate('6/1000', var('partialPensionAtQual')), var('deferralMonths'))),
        amounts=[('monthly_deferral_rate', 6, 1000)],
        def_links=['OASP-2-PENSION', 'OASP-2-APPLICATION', 'OASP-3-3'],
    ),
    rule(
        'OASP-7.1-3', '7.1(3)', '7.1', 'duty', 'the Crown',
        "Unless a person qualified to receive a monthly pension decides otherwise, the Crown shall pay the person the greatest of (a) the deferred full monthly pension under subsection 7.1(1) (if the person is qualified for a full monthly pension; 0 in the formula when not full-qualified), (b) the deferred partial monthly pension under subsection 7.1(2), and (c) the partial monthly pension calculated under subsection 3(3) at the time the application is approved. Bilingual note: EN marginal note reads 'Greatest amount of pension' whereas FR marginal note reads 'Montant — pension partielle', but marginal notes are not enacted text (Interpretation Act s. 14) and the enacted body text in both languages agrees that subsection 7.1(3) covers all qualified monthly-pension applicants including full pension under paragraph (a). FR paragraph (c) uses 'approuvée' instead of 'agréée' with identical meaning. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'the person is qualified to receive a monthly pension',
            'the person does not decide otherwise (applicant may opt out of receiving the greatest amount)',
            'paragraph (a) (deferredFull) is included only if the person is qualified to receive a full monthly pension (otherwise deferredFull = 0 so the greatest-of reduces to max(deferredPartial, approvalPartial))',
        ],
        quote='A person who is qualified to receive a monthly pension shall, unless they decide otherwise, receive the greatest of the following amounts: (a) the amount of the full monthly pension as it is increased under subsection (1), if the person is qualified to receive a full monthly pension, (b) the amount of the partial monthly pension as it is increased under subsection (2), and (c) the amount of the partial monthly pension as it is calculated under subsection 3(3) at the time that the person’s application is approved.',
        formula=greater(var('deferredFull'), greater(var('deferredPartial'), var('approvalPartial'))),
        def_links=['OASP-2-PENSION', 'OASP-2-APPLICATION', 'OASP-7.1-1', 'OASP-7.1-2', 'OASP-3-3'],
    ),
    rule(
        'OASP-7.1-4', '7.1(4)', '7.1', 'applicationGate', 'the Act',
        "Despite subsections 7.1(1) and (2), the amount of a pension is not increased for any month (a) before July 2013, (b) after the month in which the person attains age 70 (effectively capping deferral at 60 months / +36% for a person qualified at age 65), or (c) in which the person's pension would not be paid under subsection 5(3) (incarceration) or would be suspended under subsection 9(1) or (3) (absence/non-residence) if the person were a pensioner. Bilingual note (R. v. Daoust): EN paragraph (c) states the counterfactual explicitly ('if the person were a pensioner'), whereas FR writes 'dans le cas d’un pensionné, au cours desquels la pension ne serait pas versée ... ou ... serait suspendu'; because a deferring applicant is not yet a pensioner, under R. v. Daoust the EN counterfactual harmonizes with the FR conditional mood ('ne serait pas versée' / 'serait suspendu') to exclude hypothetical incarceration/suspension months during deferral. Subsections 9(1) and 9(3) live in sibling sub-block oas-pension-payment. Prose conditions remain Design Plan v2 marked debt.",
        conditions=[
            'no voluntary deferral increase under s. 7.1(1) or s. 7.1(2) accrues for a month if any of the following holds:',
            '(a) the month is before July 2013; OR',
            '(b) the month is after the month in which the person attains 70 years of age; OR',
            '(c) the month is one in which, if the person were a pensioner, their pension would not be paid under subsection 5(3) (incarceration) or would be suspended under subsection 9(1) or (3) (absence or non-residence)',
        ],
        overrides=[
            edge(
                'notwithstanding',
                '7.1(1)',
                'Despite subsections (1) and (2)',
                'Bars voluntary deferral increases under ss. 7.1(1) and 7.1(2) for months before July 2013, months after attaining age 70 (effectively capping deferral at 60 months / +36% from age 65), and months of hypothetical s. 5(3) incarceration or s. 9(1)/(3) suspension.',
            ),
            edge(
                'notwithstanding',
                '7.1(2)',
                'Despite subsections (1) and (2)',
            ),
        ],
        quote='Despite subsections (1) and (2), the amount of a pension is not increased for any month (a) before July 2013; (b) after the month in which the person attains 70 years of age; or (c) in which the person’s pension would not be paid by virtue of subsection 5(3), or would be suspended under subsection 9(1) or (3), if the person were a pensioner.',
        amounts=[('deferral_max_age_years', 70, 1)],
        def_links=['OASP-2-PENSION', 'OASP-2-PENSIONER'],
    ),
    rule(
        'OASP-7.1-5', '7.1(5)', '7.1', 'definition', 'the Act',
        'Beginning in the payment quarter commencing on July 1, 2022, for the period beginning in the month after the month in which a person attains age 75, the amount of the full monthly pension as increased under subsection 7.1(1) is increased by 10% (deferredFull + 10% * deferredFull = 11/10 * deferredFull, compounding multiplicatively with deferral up to 1.36 * 1.10 = 1.496 times base). Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'month is in the payment quarter commencing on July 1, 2022 or any subsequent payment quarter',
            'month is in the period beginning in the month after the month in which the person attains 75 years of age',
            'deferredFull is the full monthly pension as increased under subsection 7.1(1)',
        ],
        quote='Beginning in the payment quarter commencing on July 1, 2022, for the period that begins in the month after the month in which a person attains 75 years of age, the amount of the full monthly pension, as it is increased under subsection (1), is increased by 10%.',
        formula=add(var('deferredFull'), rate('10/100', var('deferredFull'))),
        amounts=[('age_75_threshold_years', 75, 1), ('age_75_increase_rate', 10, 100)],
        def_links=['OASP-2-PAYMENT-QUARTER', 'OASP-2-PENSION', 'OASP-7.1-1'],
    ),
    rule(
        'OASP-7.1-6', '7.1(6)', '7.1', 'definition', 'the Act',
        'Beginning in the payment quarter commencing on July 1, 2022, for the period beginning in the month after the month in which a person attains age 75, the amount of the partial monthly pension as increased under subsection 7.1(2) is increased by 10% (deferredPartial + 10% * deferredPartial = 11/10 * deferredPartial, compounding multiplicatively with deferral). Prose conditions remain Design Plan v2 marked debt.',
        conditions=[
            'month is in the payment quarter commencing on July 1, 2022 or any subsequent payment quarter',
            'month is in the period beginning in the month after the month in which the person attains 75 years of age',
            'deferredPartial is the partial monthly pension as increased under subsection 7.1(2)',
        ],
        quote='Beginning in the payment quarter commencing on July 1, 2022, for the period that begins in the month after the month in which a person attains 75 years of age, the amount of the partial monthly pension, as it is increased under subsection (2), is increased by 10%.',
        formula=add(var('deferredPartial'), rate('10/100', var('deferredPartial'))),
        amounts=[('age_75_threshold_years', 75, 1), ('age_75_increase_rate', 10, 100)],
        def_links=['OASP-2-PAYMENT-QUARTER', 'OASP-2-PENSION', 'OASP-7.1-2'],
    ),
]

# Load-bearing combination edges proved over the encoding by `edgeExists`.
COMBOS = [
    ("OASP-3-3", "7.1(3)", "subjectTo"),
    ("OASP-4-1", "3(1)(b)", "subjectTo"),
    ("OASP-4-1", "3(1)(c)", "subjectTo"),
    ("OASP-4-1", "3(2)", "subjectTo"),
    ("OASP-5-4", "5(1)", "exception"),
    ("OASP-5-8", "5(4)", "notwithstanding"),
    ("OASP-7-3", "7(2)", "notwithstanding"),
    ("OASP-7-4", "7(2)", "exception"),
    ("OASP-7.1-2", "7(5)", "exception"),
    ("OASP-7.1-4", "7.1(1)", "notwithstanding"),
    ("OASP-7.1-4", "7.1(2)", "notwithstanding"),
    ("OASP-4.1", "the person having met the residence requirements of subparagraph 3(1)(b)(iii) or (c)(iii) or paragraph 3(2)(b)", "deeming"),
    ("OASP-4.1", "the person having met the citizenship or legal residence requirements of paragraph 4(1)(a) or (b)", "deeming"),
    ("OASP-5-2", "an application under subsection 5(1) made by the person on the day they reached age 65", "deeming"),
    ("OASP-5-2", "approval of that application on the day the person reached age 65", "deeming"),
    ("OASP-7-4", "the second adjustment quarter relating to the recovery payment quarter", "deeming"),
]

EVALUATOR = """
/-- Whole units (dollars, years, or months) as an exact Amount, for golden cases. -/
def d (n : Int) : Amount := Amount.ofInt n

/-- A rule's formula, or zero where the rule does not compute. -/
def ruleFormula (r : Rule) : Expr := r.formula.getD (Expr.lit (d 0))

/-- Partial monthly pension: (yearsResidedRounded / 40) * fullMonthlyPension (s. 3(3)). -/
def partialMonthlyPension (yearsResidedRounded fullMonthlyPension : Amount) : Amount :=
  evalExpr [
    ("yearsResidedRounded", yearsResidedRounded),
    ("fullMonthlyPension", fullMonthlyPension)
  ] (ruleFormula rule_OASP_3_3)

/-- Basic full monthly pension for the January 1, 1985 payment quarter (s. 7(1)). -/
def basicFullPension1985 : Amount :=
  evalExpr [] (ruleFormula rule_OASP_7_1)

/-- Quarterly CPI-adjusted full monthly pension: prevFullPension * cpiRatio (s. 7(2)). -/
def indexedFullMonthlyPension (prevFullPension cpiRatio : Amount) : Amount :=
  evalExpr [
    ("prevFullPension", prevFullPension),
    ("cpiRatio", cpiRatio)
  ] (ruleFormula rule_OASP_7_2)

/-- Non-decrease downward-ratchet floor on quarterly CPI adjustment (s. 7(3)). -/
def fullPensionRatchet (indexedFullPension prevFullPension : Amount) : Amount :=
  evalExpr [
    ("indexedFullPension", indexedFullPension),
    ("prevFullPension", prevFullPension)
  ] (ruleFormula rule_OASP_7_3)

/-- Age-75 10% enhancement on full monthly pension calculated under ss. 7(1)-(4) (s. 7(5)). -/
def age75FullPension (fullPensionBase : Amount) : Amount :=
  evalExpr [("fullPensionBase", fullPensionBase)] (ruleFormula rule_OASP_7_5)

/-- Voluntarily deferred full monthly pension (+0.6% per countable month) (s. 7.1(1)). -/
def deferredFullPension (fullPensionBase deferralMonths : Amount) : Amount :=
  evalExpr [
    ("fullPensionBase", fullPensionBase),
    ("deferralMonths", deferralMonths)
  ] (ruleFormula rule_OASP_7_1_1)

/-- Voluntarily deferred partial monthly pension (+0.6% per countable month) (s. 7.1(2)). -/
def deferredPartialPension (partialPensionAtQual deferralMonths : Amount) : Amount :=
  evalExpr [
    ("partialPensionAtQual", partialPensionAtQual),
    ("deferralMonths", deferralMonths)
  ] (ruleFormula rule_OASP_7_1_2)

/-- Greatest-of selection among deferred full, deferred partial, and approval-time partial (s. 7.1(3)). -/
def greatestPension (deferredFull deferredPartial approvalPartial : Amount) : Amount :=
  evalExpr [
    ("deferredFull", deferredFull),
    ("deferredPartial", deferredPartial),
    ("approvalPartial", approvalPartial)
  ] (ruleFormula rule_OASP_7_1_3)

/-- Age-75 10% enhancement on voluntarily deferred full monthly pension (s. 7.1(5)). -/
def age75DeferredFullPension (deferredFull : Amount) : Amount :=
  evalExpr [("deferredFull", deferredFull)] (ruleFormula rule_OASP_7_1_5)

/-- Age-75 10% enhancement on voluntarily deferred partial monthly pension (s. 7.1(6)). -/
def age75DeferredPartialPension (deferredPartial : Amount) : Amount :=
  evalExpr [("deferredPartial", deferredPartial)] (ruleFormula rule_OASP_7_1_6)
"""

# Hand-worked golden fact patterns computed from the statutory text before drafting (golden_cases.md Part B).
GOLDEN = [
    # FP-1: s. 3(3) partial pension with s. 3(4) floor truncation and 20-year portability boundary
    ("golden_fp1a_partial_19_40ths",
     "amountEq (partialMonthlyPension (d 19) ⟨72767, 100⟩) ⟨1382573, 4000⟩ = true"),
    ("golden_fp1b_partial_20_40ths_portable",
     "amountEq (partialMonthlyPension (d 20) ⟨72767, 100⟩) ⟨72767, 200⟩ = true"),
    ("golden_fp1c_partial_10_40ths_min",
     "amountEq (partialMonthlyPension (d 10) (d 700)) (d 175) = true"),
    ("golden_fp1d_partial_40_40ths_full_identity",
     "amountEq (partialMonthlyPension (d 40) (d 700)) (d 700) = true"),
    # FP-2: s. 7(1) 1985 base, s. 7(2) CPI adjustment, s. 7(3) deflation floor ratchet, s. 7(4) recovery
    ("golden_fp2a_basic_1985_base",
     "amountEq basicFullPension1985 ⟨1369, 5⟩ = true"),
    ("golden_fp2b_cpi_inflation_102_100",
     "amountEq (indexedFullMonthlyPension ⟨1369, 5⟩ ⟨102, 100⟩) ⟨69819, 250⟩ = true"),
    ("golden_fp2b_ratchet_inflation_passes",
     "amountEq (fullPensionRatchet ⟨69819, 250⟩ ⟨1369, 5⟩) ⟨69819, 250⟩ = true"),
    ("golden_fp2c_cpi_deflation_raw_98_100",
     "amountEq (indexedFullMonthlyPension (d 700) ⟨98, 100⟩) (d 686) = true"),
    ("golden_fp2c_ratchet_deflation_floor",
     "amountEq (fullPensionRatchet (d 686) (d 700)) (d 700) = true"),
    ("golden_fp2d_cpi_recovery_101_100",
     "amountEq (indexedFullMonthlyPension (d 700) ⟨101, 100⟩) (d 707) = true"),
    # FP-3: s. 7(5) age-75 +10% enhancement and s. 2.1(1) pass-through to s. 3(3) non-deferred partial pension
    ("golden_fp3a_age75_full_700",
     "amountEq (age75FullPension (d 700)) (d 770) = true"),
    ("golden_fp3b_age75_partial_24_40ths",
     "amountEq (partialMonthlyPension (d 24) (d 770)) (d 462) = true"),
    # FP-4: s. 7.1(1) voluntary deferral of full pension, s. 7.1(4) exclusions, s. 7.1(5) multiplicative age-75
    ("golden_fp4a_defer_full_60mo_max",
     "amountEq (deferredFullPension (d 700) (d 60)) (d 952) = true"),
    ("golden_fp4c_defer_full_48mo_after_incarceration",
     "amountEq (deferredFullPension (d 700) (d 48)) ⟨4508, 5⟩ = true"),
    ("golden_fp4d_age75_deferred_full_60mo",
     "amountEq (age75DeferredFullPension (d 952)) ⟨5236, 5⟩ = true"),
    # FP-5: s. 7.1(2) partial deferral vs s. 3(3) approval-time crossover under s. 7.1(3) & s. 7.1(6)
    ("golden_fp5a_partial_at_qual_20_40ths",
     "amountEq (partialMonthlyPension (d 20) (d 700)) (d 350) = true"),
    ("golden_fp5a_defer_partial_20yr_60mo",
     "amountEq (deferredPartialPension (d 350) (d 60)) (d 476) = true"),
    ("golden_fp5a_approval_partial_25_40ths",
     "amountEq (partialMonthlyPension (d 25) (d 700)) ⟨875, 2⟩ = true"),
    ("golden_fp5a_greatest_branch_b_wins",
     "amountEq (greatestPension (d 0) (d 476) ⟨875, 2⟩) (d 476) = true"),
    ("golden_fp5a_age75_deferred_partial",
     "amountEq (age75DeferredPartialPension (d 476)) ⟨2618, 5⟩ = true"),
    ("golden_fp5b_partial_at_qual_10_40ths",
     "amountEq (partialMonthlyPension (d 10) (d 700)) (d 175) = true"),
    ("golden_fp5b_defer_partial_10yr_60mo",
     "amountEq (deferredPartialPension (d 175) (d 60)) (d 238) = true"),
    ("golden_fp5b_approval_partial_15_40ths",
     "amountEq (partialMonthlyPension (d 15) (d 700)) ⟨525, 2⟩ = true"),
    ("golden_fp5b_greatest_branch_c_wins",
     "amountEq (greatestPension (d 0) (d 238) ⟨525, 2⟩) ⟨525, 2⟩ = true"),
    # FP-6: Mid-deferral full-pension qualification — all three branches (a), (b), (c) of s. 7.1(3)
    ("golden_fp6a_defer_full_24mo",
     "amountEq (deferredFullPension (d 700) (d 24)) ⟨4004, 5⟩ = true"),
    ("golden_fp6a_partial_at_qual_37_40ths",
     "amountEq (partialMonthlyPension (d 37) (d 700)) ⟨1295, 2⟩ = true"),
    ("golden_fp6a_defer_partial_37yr_60mo",
     "amountEq (deferredPartialPension ⟨1295, 2⟩ (d 60)) ⟨4403, 5⟩ = true"),
    ("golden_fp6a_greatest_branch_b_beats_a",
     "amountEq (greatestPension ⟨4004, 5⟩ ⟨4403, 5⟩ (d 700)) ⟨4403, 5⟩ = true"),
    ("golden_fp6b_greatest_branch_a_wins",
     "amountEq (greatestPension (d 952) (d 0) (d 0)) (d 952) = true"),
    # FP-7: Zero/unit deferral boundaries and 1-cent comparator discrimination for OASP-7-3
    ("golden_fp7a_defer_full_0mo_identity",
     "amountEq (deferredFullPension (d 700) (d 0)) (d 700) = true"),
    ("golden_fp7b_defer_full_1mo_step",
     "amountEq (deferredFullPension (d 700) (d 1)) ⟨3521, 5⟩ = true"),
    ("golden_fp7c_ratchet_1cent_below_floor",
     "amountEq (fullPensionRatchet ⟨69999, 100⟩ (d 700)) (d 700) = true"),
    ("golden_fp7d_ratchet_1cent_above_floor",
     "amountEq (fullPensionRatchet ⟨70001, 100⟩ (d 700)) ⟨70001, 100⟩ = true"),
]

# Cross-rule composition / interaction theorems proved over the slice's own evaluators.
INTERACTIONS = [
    ("combo_deflation_ratchet_composes_s7_2_s7_3",
     "amountEq (fullPensionRatchet (indexedFullMonthlyPension (d 700) ⟨98, 100⟩) (d 700)) (d 700) = true"),
    ("combo_inflation_ratchet_composes_s7_2_s7_3",
     "amountEq (fullPensionRatchet (indexedFullMonthlyPension basicFullPension1985 ⟨102, 100⟩) basicFullPension1985) ⟨69819, 250⟩ = true"),
    ("combo_age75_partial_via_s2_1_1_commutes",
     "amountEq (partialMonthlyPension (d 24) (age75FullPension (d 700))) (age75FullPension (partialMonthlyPension (d 24) (d 700))) = true"),
    ("combo_defer_60mo_age75_multiplicative_beats_additive",
     "(amountLe (d 1022) (age75DeferredFullPension (deferredFullPension (d 700) (d 60))) && amountEq (age75DeferredFullPension (deferredFullPension (d 700) (d 60))) ⟨5236, 5⟩) = true"),
    ("combo_partial_defer_60mo_age75_composes",
     "amountEq (age75DeferredPartialPension (deferredPartialPension (partialMonthlyPension (d 20) (d 700)) (d 60))) ⟨2618, 5⟩ = true"),
    ("combo_crossover_13yr_approval_wins",
     "amountEq (greatestPension (d 0) (deferredPartialPension (partialMonthlyPension (d 13) (d 700)) (d 60)) (partialMonthlyPension (d 18) (d 700))) (partialMonthlyPension (d 18) (d 700)) = true"),
    ("combo_crossover_14yr_deferral_wins",
     "amountEq (greatestPension (d 0) (deferredPartialPension (partialMonthlyPension (d 14) (d 700)) (d 60)) (partialMonthlyPension (d 19) (d 700))) (deferredPartialPension (partialMonthlyPension (d 14) (d 700)) (d 60)) = true"),
    ("combo_mid_deferral_37yr_to_40yr_branch_b_wins",
     "amountEq (greatestPension (deferredFullPension (d 700) (d 24)) (deferredPartialPension (partialMonthlyPension (d 37) (d 700)) (d 60)) (d 700)) ⟨4403, 5⟩ = true"),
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
    """Map rule ID to a collision-free Lean identifier compatible with tools/boundary.py.
    Whole-section decimal IDs (e.g. OASP-4.1) use `_d` for `.` so they never collide with
    subsection IDs (e.g. OASP-4-1), while subsection-level formula IDs (e.g. OASP-7.1-1)
    keep standard `_` replacement expected by tools/boundary.py."""
    if "." in rid and "-" not in rid.split(".", 1)[1]:
        return "rule_" + rid.replace(".", "_d").replace("-", "_")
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
    elif k in ("add", "sub", "mul", "lesser", "greater", "excess"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed {k} {v!r}")
            return
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")


def render(rules, labels, definition_ids, combos, path):
    prose_conds = sum(len(r["conditions"]) for r in rules)
    rules_with_conds = sum(1 for r in rules if r["conditions"])
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Old Age Security Act (O-9): rules block oas-pension-eligibility-amount,",
        "-- The pension: eligibility, residence, amount and deferral (Part I ss. 3-7.1,",
        "-- closed over the live s. 2 and s. 2.1(1) definitions they use; s. 2.2 repealed).",
        f"-- Design Plan v2 marked debt: cond := none (prose-encoded stage; {prose_conds} prose conditions across {rules_with_conds} rules).",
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
        lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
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
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    for name, stmt in INTERACTIONS:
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
    forbid_pat = re.compile(r"\b(sorry|admit|native_decide)\b")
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
        blob = json.dumps(r, ensure_ascii=False)
        if forbid_pat.search(blob):
            failures.append(f"{r['id']}: forbidden Lean token in rule text")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or r["quote"] not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        seen_words = set()
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            if o["words"] in seen_words and o["note"]:
                failures.append(f"{r['id']}: shared override words must carry note on edge 1 only")
            seen_words.add(o["words"])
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
    with open(EXPORT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    formulas = sum(1 for r in rules if r["formula"] is not None)
    prose_conds = sum(len(r["conditions"]) for r in rules)
    rules_with_conds = sum(1 for r in rules if r["conditions"])
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions, {formulas} formulas), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {len(COMBOS)} combination theorems, "
        f"{len(GOLDEN)} golden theorems, {len(INTERACTIONS)} interaction theorems "
        f"({prose_conds} prose conditions across {rules_with_conds} rules)"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
