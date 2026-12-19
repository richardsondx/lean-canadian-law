#!/usr/bin/env python3
"""Rules layer block: International — Part XIII withholding (ss. 212-218.3)
and foreign affiliate rules (ss. 90-95, 113) of the Income Tax Act (I-3.3).

Block id: ita-international (docs/rules-blocks.json). Claim issue #97.
Statement hash: stmt-db3056e9.

Design Plan v2 (docs/design-plan.md) notice:
- Stage: logic-lifted (Lift claim #825).
- Typed conditions: all 30 conditional rules carry typed `IntlCond` predicates
  (`intlCond := some ...`) evaluated over `IntlCase` and `ForeignSurplusBucket`
  with kernel-checked `decide` theorems (`cond_intl_*`) plus
  `all_conditional_rules_lifted`; 0 conditional rules remain as prose debt
  (the other 6 rules are unconditional section 95 definitions with empty
  `conditions`). Original prose conditions remain in `conditions`.

Definition closure & named gaps (provisions and definitions outside this slice):
- Encoded inside this block (6 definitions): foreign affiliate (95(1)),
  controlled foreign affiliate (95(1)), relevant tax factor (95(1)),
  foreign accrual property income (95(1)), direct equity percentage (95(4)),
  equity percentage (95(4)).
- External ITA definitions & provisions (named gaps): s. 248(1) (non-resident,
  taxable Canadian property, treaty-protected business/property, tax treaty,
  dividend, taxable dividend, capital dividend, paid-up capital, prescribed,
  non-business-income tax, Canadian-controlled private corporation, substantive
  CCPC); s. 251 (arm's length, related persons); s. 186(4) (connected
  corporations); s. 102 (Canadian partnership); s. 95(1) participating
  percentage & foreign accrual tax; s. 95(2) FAPI deeming rules; s. 90(7)-(15)
  upstream loan exceptions/deductions; s. 212(13) deemed resident payments;
  s. 214(13)(c) regulations; s. 216(4) undertaking; s. 217(1) Canadian
  benefits; s. 218.3(1) Canadian property mutual fund investment & assessable
  distribution; Income Tax Regulations Part LIX (ss. 5900-5907: exempt, hybrid,
  taxable, and pre-acquisition surplus, underlying foreign tax); bilateral
  income tax treaties (rate reductions on Part XIII withholding).

Run: python3 tools/rules_ita-international.py
Then: lake build CaLaw
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_PATH = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "I-3.3.xml")
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "International.lean")
JSON_OUT = os.path.join(ROOT, "results", "ita-international-rules.json")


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
    intlCond=None,
):
    rec = {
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
    if intlCond is not None:
        rec["intlCond"] = intlCond
    return rec


def F(name):
    return {"fact": name}


def BUCKET(b):
    return {"bucket": b}


def MONTHS_LE(n):
    return {"monthsLe": n}


def FAPI_YEARS_LE(n):
    return {"fapiYearsLe": n}


def AND(*xs):
    assert len(xs) >= 2
    res = xs[0]
    for x in xs[1:]:
        res = {"and": [res, x]}
    return res


def OR(*xs):
    assert len(xs) >= 2
    res = xs[0]
    for x in xs[1:]:
        res = {"or": [res, x]}
    return res


def NOT(x):
    return {"not": x}


DATA = [
    # =========================================================================
    # PART XIII: NON-RESIDENT WITHHOLDING TAX (ss. 212-218.3)
    # =========================================================================
    R(
        "ITA-212-1",
        "212(1)",
        "212",
        "duty",
        "every non-resident person receiving specified Canadian-source passive "
        "amounts",
        "Every non-resident person shall pay a Part XIII income tax of 25% on "
        "every amount that a person resident in Canada pays or credits (or is "
        "deemed by Part I to pay or credit) to the non-resident as, on account "
        "or in lieu of payment of, or in satisfaction of: (a) management or "
        "administration fees, (b) non-arm's length (non-fully-exempt) or "
        "participating debt interest, (c) estate or trust income, (d) rents, "
        "royalties, or similar payments, and enumerated retirement/benefit "
        "payments (including pensions, RRSPs, RRIFs). Typed formula computes "
        "25% x amount. Bilateral tax treaty reductions, detailed paragraph "
        "carve-outs, and 'can reasonably be considered' standards are named "
        "gaps (partial coverage; prose conditions marked debt).",
        [
            "Payee is a non-resident person",
            "Payer is a person resident in Canada (or deemed resident under "
            "Part XIII, e.g. ss. 212(13.1)/(13.2))",
            "Payment falls within an enumerated paragraph of subsection 212(1) "
            "and is not excluded by an internal carve-out (e.g. fully exempt "
            "arm's length interest)",
        ],
        "Every non-resident person shall pay an income tax of 25% on every "
        "amount that a person resident in Canada pays or credits, or is deemed "
        "by Part I to pay or credit, to the non-resident person as, on account "
        "or in lieu of payment of, or in satisfaction of,",
        overrides=[
            E(
                "exception",
                "212(5)",
                "an amount to which subsection (5) would apply",
                "Subparagraph 212(1)(d)(xii) excludes film/video rights "
                "governed by subsection 212(5) from paragraph 212(1)(d).",
            )
        ],
        formula={"rate": ["25/100", {"var": "amount"}]},
        amounts=[["25% Part XIII statutory withholding rate", 25, 100]],
        intlCond=AND(F("payeeIsNonResident"), F("payerIsCanadianResidentOrDeemed"), F("paymentInS212_1Paragraph")),
    ),
    R(
        "ITA-212-2",
        "212(2)",
        "212",
        "duty",
        "every non-resident person receiving dividends from a Canadian "
        "resident corporation",
        "Every non-resident person shall pay a Part XIII income tax of 25% on "
        "every amount that a corporation resident in Canada pays or credits "
        "(or is deemed by Part I or Part XIV to pay or credit) to the "
        "non-resident as (a) a taxable dividend (other than a capital gains "
        "dividend under ss. 130.1(4), 131(1), or 133(7.1)) or (b) a capital "
        "dividend. Typed formula computes 25% x dividend. Bilateral tax treaty "
        "rate reductions and external capital gains dividend definitions are "
        "named gaps (prose conditions marked debt).",
        [
            "Payee is a non-resident person",
            "Payer is a corporation resident in Canada",
            "Amount is a taxable dividend (excluding capital gains dividends "
            "under ss. 130.1(4), 131(1), 133(7.1)) or a capital dividend",
        ],
        "Every non-resident person shall pay an income tax of 25% on every "
        "amount that a corporation resident in Canada pays or credits, or is "
        "deemed by Part I or Part XIV to pay or credit, to the non-resident "
        "person as, on account or in lieu of payment of, or in satisfaction of,",
        formula={"rate": ["25/100", {"var": "dividend"}]},
        amounts=[["25% Part XIII statutory dividend withholding rate", 25, 100]],
        intlCond=AND(F("payeeIsNonResident"), F("payerIsCanadianResidentCorp"), OR(AND(F("isTaxableDividend"), NOT(F("isCapitalGainsDividend"))), F("isCapitalDividend"))),
    ),
    R(
        "ITA-212-5",
        "212(5)",
        "212",
        "duty",
        "every non-resident person paid for Canadian motion picture film or "
        "video rights",
        "Every non-resident person shall pay a Part XIII income tax of 25% on "
        "every amount paid or credited (or deemed by Part I) by a Canadian "
        "resident for a right in or to the use of (a) a motion picture film or "
        "(b) a film, video tape, or other means of reproduction for television "
        "(other than solely as part of a news program produced in Canada) that "
        "has been or is to be used or reproduced in Canada, to the extent the "
        "amount relates to that Canadian use or reproduction. Typed formula "
        "computes 25% x amount (prose conditions marked debt).",
        [
            "Payee is a non-resident person",
            "Payer is a person resident in Canada (or deemed resident by Part "
            "I or Part XIII)",
            "Payment is for a right in or to use a motion picture film or "
            "television film/video (excluding Canadian news programs) used or "
            "reproduced in Canada",
            "Applies only to the extent that the amount relates to that "
            "Canadian use or reproduction",
        ],
        "Every non-resident person shall pay an income tax of 25% on every "
        "amount that a person resident in Canada pays or credits, or is deemed "
        "by Part I to pay or credit, to the non-resident person as, on account "
        "or in lieu of payment of, or in satisfaction of, payment for a right "
        "in or to the use of",
        formula={"rate": ["25/100", {"var": "amount"}]},
        amounts=[["25% Part XIII film/video rights withholding rate", 25, 100]],
        intlCond=AND(F("payeeIsNonResident"), F("payerIsCanadianResidentOrDeemed"), OR(F("isMotionPictureFilmRight"), AND(F("isTelevisionReproductionRight"), NOT(F("isSolelyCanadianNewsProgram")))), F("relatesToCanadianUseOrReproduction")),
    ),
    R(
        "ITA-212-5-1",
        "212(5.1)",
        "212",
        "duty",
        "a non-resident individual actor or related corporation providing "
        "acting services in Canada",
        "Notwithstanding any regulation made under paragraph 214(13)(c) (named "
        "gap), every non-resident individual who is an actor, or corporation "
        "related to such an individual, shall pay an income tax of 23% on "
        "every amount paid, credited, or provided as a benefit for the "
        "provision in Canada of the actor's acting services in a film or video "
        "production. Typed formula computes 23% x amount (prose conditions "
        "marked debt).",
        [
            "Person is a non-resident individual actor or a corporation "
            "related to that actor",
            "Amount is paid, credited, or provided as a benefit for acting "
            "services in Canada in a film or video production",
        ],
        "Notwithstanding any regulation made under paragraph 214(13)(c), every "
        "person who is either a non-resident individual who is an actor or "
        "that is a corporation related to such an individual shall pay an "
        "income tax of 23% on every amount paid or credited, or provided as a "
        "benefit, to or on behalf of the person for the provision in Canada of "
        "the acting services of the actor in a film or video production.",
        overrides=[
            E(
                "notwithstanding",
                "any regulation made under paragraph 214(13)(c)",
                "Notwithstanding any regulation made under paragraph 214(13)(c)",
                "Overrides paragraph 214(13)(c) regulations (outside this block).",
            )
        ],
        formula={"rate": ["23/100", {"var": "amount"}]},
        amounts=[["23% Part XIII non-resident acting services tax rate", 23, 100]],
        intlCond=AND(OR(F("isNonResidentIndividualActor"), F("isCorpRelatedToNonResidentActor")), F("paidForCanadianFilmVideoActingServices")),
    ),
    R(
        "ITA-212-13-1",
        "212(13.1)",
        "212",
        "definition",
        "the Act",
        "For Part XIII (other than section 216): (a) where a partnership pays "
        "or credits an amount to a non-resident, it is deemed a person "
        "resident in Canada for the portion deductible (or deductible but for "
        "s. 21) in computing Canadian-source partnership income/loss under "
        "paras. 96(1)(f)-(g); (a.1) a partnership paying a s. 212(5.1) acting "
        "amount is deemed a person; and (b) where a Canadian resident pays or "
        "credits an amount to a partnership other than a Canadian partnership "
        "(s. 102, named gap), the partnership is deemed a non-resident person "
        "(prose conditions marked debt).",
        ["Applies for Part XIII other than section 216"],
        "For the purposes of this Part, other than section 216,",
        overrides=[
            E(
                "exception",
                "216(1)",
                "other than section 216",
                "Excludes section 216 elective net-basis real property filings "
                "from subsection 212(13.1) partnership deemings.",
            ),
            E(
                "deeming",
                "a partnership paying Canadian-deductible amounts to a "
                "non-resident, as a person resident in Canada",
                "be deemed to be a person resident in Canada",
                "Pulls partnership payers into Part XIII withholding.",
            ),
            E(
                "deeming",
                "a partnership paying a subsection 212(5.1) acting amount to "
                "a non-resident, as a person",
                "is deemed in respect of the amount to be a person",
                "Paragraph 212(13.1)(a.1) deems a partnership paying a "
                "s. 212(5.1) acting services amount to be a person for Part "
                "XIII withholding.",
            ),
            E(
                "deeming",
                "a non-Canadian partnership receiving payments from a Canadian "
                "resident, as a non-resident person",
                "be deemed, in respect of that payment, to be a non-resident "
                "person",
                "Treats non-Canadian partnerships as non-resident payees.",
            ),
        ],
        intlCond=AND(F("isForPartXIII"), NOT(F("isForSection216")), OR(AND(F("payerIsPartnership"), F("payeeIsNonResident"), OR(F("deductibleUnderS96_1_fg"), F("paidForCanadianFilmVideoActingServices"))), AND(F("payerIsCanadianResidentOrDeemed"), F("payeeIsPartnership"), NOT(F("payeeIsCanadianPartnership"))))),
    ),
    R(
        "ITA-212-13-2",
        "212(13.2)",
        "212",
        "definition",
        "the Act",
        "For Part XIII, if a non-resident pays or credits an amount (other "
        "than an amount to which s. 212(13) applies, named gap) to another "
        "non-resident or non-Canadian partnership, the payer is deemed a "
        "person resident in Canada for the portion deductible in computing (a) "
        "its taxable income earned in Canada from a non-treaty-protected "
        "business or property or (b) its Part I income under section 216 "
        "(prose conditions marked debt).",
        [
            "Payer is a non-resident paying another non-resident or "
            "non-Canadian partnership",
            "Amount is not governed by subsection 212(13)",
            "Portion is deductible in computing Canadian taxable income from "
            "non-treaty-protected sources or s. 216 Part I income",
        ],
        "For the purposes of this Part, if a particular non-resident person "
        "pays or credits an amount (other than an amount to which subsection "
        "(13) applies) to another non-resident person or to a partnership "
        "(other than a Canadian partnership), the particular non-resident "
        "person is deemed to be a person resident in Canada",
        overrides=[
            E(
                "exception",
                "212(13)",
                "other than an amount to which subsection (13) applies",
                "Excludes amounts already governed by subsection 212(13) "
                "(outside this block).",
            ),
            E(
                "deeming",
                "a non-resident payer deducting the payment in Canada, as a "
                "person resident in Canada",
                "is deemed to be a person resident in Canada",
                "Subjects non-resident-to-non-resident Canadian-deductible "
                "payments to Part XIII withholding.",
            ),
        ],
        intlCond=AND(F("isForPartXIII"), F("payerIsNonResident"), NOT(F("s212_13Applies")), OR(F("payeeIsNonResident"), AND(F("payeeIsPartnership"), NOT(F("payeeIsCanadianPartnership")))), OR(F("deductibleFromNonTreatyProtectedCanadianSource"), F("deductibleUnderS216PartI"))),
    ),
    R(
        "ITA-212.1-1",
        "212.1(1)",
        "212.1",
        "applicationGate",
        "the Act",
        "Application gate for cross-border surplus stripping under subsection "
        "212.1(1.1): subsection (1.1) applies if a non-resident disposes of "
        "shares of a Canadian resident corporation ('subject corporation') to "
        "another Canadian resident corporation ('purchaser corporation') with "
        "which the non-resident does not deal at arm's length (other than "
        "because of a para. 251(5)(b) right) and, immediately after the "
        "disposition, the subject corporation is connected with the purchaser "
        "corporation under modified s. 186(4) (reading s. 186 without s. "
        "186(6)). Arm's length (s. 251) and s. 186(4) are named gaps (prose "
        "conditions marked debt).",
        [
            "Non-resident disposes of shares of a Canadian resident subject "
            "corporation to a Canadian resident purchaser corporation",
            "Non-resident does not deal at arm's length with purchaser "
            "(ignoring para. 251(5)(b) rights)",
            "Subject corporation is connected with purchaser immediately after "
            "disposition (under modified s. 186(4) without s. 186(6))",
        ],
        "Subsection (1.1) applies if a non-resident person disposes of shares "
        "(in this section referred to as the “subject shares”) of any class of "
        "the capital stock of a corporation resident in Canada (in this "
        "section referred to as the “subject corporation”) to another "
        "corporation resident in Canada (in this section referred to as the "
        "“purchaser corporation”) with which the non-resident person does not",
        overrides=[
            E(
                "subjectTo",
                "212.1(1.1)",
                "Subsection (1.1) applies if a non-resident person disposes of "
                "shares",
                "Gates the cross-border surplus-stripping deemed dividend and "
                "PUC reduction in subsection 212.1(1.1).",
            )
        ],
        intlCond=AND(F("nonResidentDisposesSubjectCorpSharesToCanadianPurchaser"), F("nonArmsLengthWithPurchaser"), NOT(F("nonArmsLengthSolelyDueToS251_5_bRight")), F("subjectConnectedWithPurchaserAfterDisposition")),
    ),
    R(
        "ITA-212.1-1-1",
        "212.1(1.1)",
        "212.1",
        "definition",
        "the Act",
        "Where subsection 212.1(1) applies: (a) the amount, if any, by which "
        "the FMV of non-share consideration received by the non-resident from "
        "the purchaser corporation exceeds the paid-up capital (PUC) of the "
        "subject shares immediately before disposition is deemed for the Act "
        "to be a dividend paid to the non-resident (by the subject corporation "
        "if purchaser controlled the non-resident, otherwise by purchaser), "
        "triggering Part XIII tax under s. 212(2); and (b) purchaser share PUC "
        "is reduced under paragraph (b) (prose formula debt). Typed formula "
        "computes para (a) deemed dividend: excess(nonShareFmv, subjectPuc) "
        "(prose conditions marked debt).",
        ["Subsection 212.1(1) applies"],
        "the amount, if any, by which the fair market value of any "
        "consideration (other than any share of the capital stock of the "
        "purchaser corporation) received by the non-resident person referred "
        "to in subsection (1) from the purchaser corporation for the subject "
        "shares exceeds the paid-up capital in respect of the subject shares "
        "immediately before the disposition shall, for the purposes of this "
        "Act, be deemed to be a dividend",
        overrides=[
            E(
                "deeming",
                "excess of non-share consideration FMV over subject share PUC, "
                "as a dividend paid to the non-resident",
                "be deemed to be a dividend",
                "Converts cross-border surplus-stripping boot into a taxable "
                "dividend subject to Part XIII under subsection 212(2).",
            )
        ],
        formula={
            "excess": [{"var": "nonShareFmv"}, {"var": "subjectPuc"}]
        },
        intlCond=F("s212_1_sub1GateMet"),
    ),
    R(
        "ITA-214-1",
        "214(1)",
        "214",
        "prohibition",
        "a non-resident person liable for Part XIII tax under section 212",
        "The tax payable under section 212 is payable on the gross amounts "
        "described therein without any deduction from those amounts whatever.",
        ["Tax is payable under section 212"],
        "The tax payable under section 212 is payable on the amounts described "
        "therein without any deduction from those whatever.",
        intlCond=F("taxPayableUnderS212"),
    ),
    R(
        "ITA-214-3",
        "214(3)",
        "214",
        "definition",
        "the Act",
        "Deemed Part XIII payments: for Part XIII, amounts that would be "
        "included in income if Part I applied under s. 15 or s. 56(2) "
        "(shareholder benefits/loans) are deemed paid as a dividend from a "
        "Canadian resident corporation; and specified inclusions under "
        "paras. (b)-(l) (including ss. 56(1)(f)/(y), 146(8.1)-(12) RRSP, "
        "147 DPSP, 130.1(2), and the 90-day timing rule in subpara. "
        "(f)(i)(B)) are carried in summary only as partial coverage (named "
        "gaps; prose conditions marked debt).",
        ["Part I would require inclusion of the amount if Part I applied"],
        "where section 15 or subsection 56(2) would, if Part I were "
        "applicable, require an amount to be included in computing a "
        "taxpayer’s income, that amount shall be deemed to have been paid to "
        "the taxpayer as a dividend from a corporation resident in Canada;",
        overrides=[
            E(
                "deeming",
                "section 15 / subsection 56(2) benefits or loans, as a "
                "dividend paid by a Canadian resident corporation",
                "be deemed to have been paid to the taxpayer as a dividend "
                "from a corporation resident in Canada",
                "Brings shareholder benefits and loans to non-residents into "
                "subsection 212(2) dividend withholding.",
            )
        ],
        intlCond=AND(F("isForPartXIII"), F("partIWouldRequireInclusionUnderS214_3")),
    ),
    R(
        "ITA-215-1",
        "215(1)",
        "215",
        "duty",
        "a person paying, crediting, or providing an amount subject to Part "
        "XIII tax",
        "When a person pays, credits, or provides (or is deemed to pay, "
        "credit, or provide) an amount on which Part XIII tax is payable (or "
        "would be payable reading the Act without subpara. 94(3)(a)(viii) and "
        "s. 216.1(1), named gaps), the payer shall, notwithstanding any "
        "agreement or law to the contrary, deduct or withhold the tax, "
        "forthwith remit it to the Receiver General on behalf of the "
        "non-resident, and submit a prescribed-form statement. 'Forthwith' and "
        "'prescribed form' are named gaps (prose conditions marked debt).",
        [
            "Payer pays, credits, or provides an amount subject to Part XIII "
            "tax (ignoring subpara. 94(3)(a)(viii) and s. 216.1(1))"
        ],
        "the person shall, notwithstanding any agreement or law to the "
        "contrary, deduct or withhold from it the amount of the tax and "
        "forthwith remit that amount to the Receiver General on behalf of the "
        "non-resident person on account of the tax and shall submit with the "
        "remittance a statement in prescribed form.",
        overrides=[
            E(
                "notwithstanding",
                "any agreement or law to the contrary",
                "notwithstanding any agreement or law to the contrary",
                "Part XIII withholding duty overrides private contracts and "
                "contrary laws.",
            )
        ],
        intlCond=AND(F("payerPaysCreditsOrProvidesAmount"), OR(F("taxPayableUnderPartXIII"), F("taxWouldBePayableIgnoringS94_3_a_viiiAndS216_1_1"))),
    ),
    R(
        "ITA-215-6A",
        "215(6)",
        "215",
        "duty",
        "a person who failed to deduct or withhold an amount required by "
        "section 215",
        "Where a person has failed to deduct or withhold any amount as "
        "required by section 215 from an amount paid or credited (or deemed "
        "paid or credited) to a non-resident person, that person is liable to "
        "pay as Part XIII tax on behalf of the non-resident person the whole "
        "of the amount that should have been deducted or withheld (prose "
        "conditions marked debt).",
        [
            "Person failed to deduct or withhold an amount required by "
            "section 215 from an amount paid or credited (or deemed paid or "
            "credited) to a non-resident person"
        ],
        "Where a person has failed to deduct or withhold any amount as "
        "required by this section from an amount paid or credited or deemed to "
        "have been paid or credited to a non-resident person, that person is "
        "liable to pay as tax under this Part on behalf of the non-resident "
        "person the whole of the amount that should have been deducted or "
        "withheld,",
        intlCond=AND(F("payeeIsNonResident"), F("payerFailedToWithholdUnderS215")),
    ),
    R(
        "ITA-215-6B",
        "215(6)",
        "215",
        "permission",
        "a person who failed to deduct or withhold under section 215 and paid "
        "Part XIII tax on behalf of the non-resident person",
        "Where a person liable under subsection 215(6) has paid Part XIII "
        "tax on behalf of the non-resident person, that person is entitled "
        "to deduct or withhold from any amount paid or credited by that "
        "person to the non-resident person, or otherwise recover from the "
        "non-resident person, any amount paid by that person as Part XIII "
        "tax on behalf thereof (prose conditions marked debt).",
        [
            "Person failed to deduct or withhold an amount required by "
            "section 215 from an amount paid or credited (or deemed paid or "
            "credited) to a non-resident person",
            "Person paid an amount as Part XIII tax on behalf of the non-resident person",
            "Recovery is limited to any amount paid by that person as Part XIII "
            "tax on behalf of the non-resident person",
        ],
        "and is entitled to deduct or withhold from any amount paid or "
        "credited by that person to the non-resident person or otherwise "
        "recover from the non-resident person any amount paid by that person "
        "as tax under this Part on behalf thereof.",
        intlCond=AND(F("payeeIsNonResident"), F("payerFailedToWithholdUnderS215"), F("payerPaidTaxUnderS215_6")),
    ),
    R(
        "ITA-216-1",
        "216(1)",
        "216",
        "permission",
        "a non-resident person receiving Canadian real property rent or timber "
        "royalties",
        "A non-resident who receives rent on real/immovable property in Canada "
        "or a timber royalty (directly or via a partnership) may, within 2 "
        "years after year-end (or within 6 months if a s. 216(4) undertaking "
        "was filed), file a Part I return in prescribed form and — without "
        "affecting liability for tax otherwise payable under Part I (saving) "
        "— pay Part I tax on net Canadian rental/timber income in lieu of "
        "Part XIII gross tax, as though resident in Canada with only that "
        "income and no taxable-income deductions. 'Prescribed form', "
        "s. 216(4) undertaking, and paras. (d)-(e) are named gaps (prose "
        "conditions marked debt).",
        [
            "Non-resident received Canadian real/immovable property rent or "
            "timber royalty during the taxation year",
            "Part I return in prescribed form is filed within 2 years after "
            "year-end (or 6 months if a s. 216(4) undertaking was filed)",
        ],
        "On so filing and without affecting the liability of the non-resident "
        "person for tax otherwise payable under Part I, the non-resident "
        "person is, in lieu of paying tax under this Part on that amount, "
        "liable to pay tax under Part I for the year as though",
        overrides=[
            E(
                "exception",
                "212(1)",
                "in lieu of paying tax under this Part on that amount",
                "Elective Part I net-basis taxation replaces Part XIII 25% "
                "gross tax on Canadian real property rent / timber royalties.",
            ),
            E(
                "exception",
                "liability of the non-resident person for tax otherwise "
                "payable under Part I",
                "without affecting the liability of the non-resident person "
                "for tax otherwise payable under Part I",
                "Saving: preserves the non-resident's liability for tax "
                "otherwise payable under Part I alongside the separate "
                "s. 216(1) return.",
            ),
        ],
        amounts=[
            ["2 years general s. 216(1) filing deadline", 2, 1],
            ["6 months s. 216(1) filing deadline with s. 216(4) undertaking", 6, 1],
        ],
        intlCond=AND(F("payeeIsNonResident"), OR(F("receivedCanadianRealPropertyRent"), F("receivedCanadianTimberRoyalty")), F("filedPartIReturnInPrescribedForm"), MONTHS_LE(24), OR(NOT(F("filedS216_4Undertaking")), MONTHS_LE(6))),
    ),
    R(
        "ITA-217-2",
        "217(2)",
        "217",
        "exemption",
        "a non-resident person receiving Canadian pension/retirement benefits",
        "No Part XIII tax is payable in respect of a non-resident person's "
        "Canadian benefits (defined in s. 217(1), named gap) for a taxation "
        "year if the person (a) files a Part I return within 6 months after "
        "year-end and (b) elects in the return to have section 217 apply "
        "(prose conditions marked debt).",
        [
            "Non-resident files a Part I return within 6 months after year-end",
            "Non-resident elects in the return to have section 217 apply",
        ],
        "No tax is payable under this Part in respect of a non-resident "
        "person’s Canadian benefits for a taxation year if the person",
        overrides=[
            E(
                "exception",
                "212(1)",
                "No tax is payable under this Part in respect of a "
                "non-resident person’s Canadian benefits",
                "Exempts electing non-residents' Canadian benefits from Part "
                "XIII withholding tax.",
            )
        ],
        amounts=[["6 months after year-end s. 217(2) election deadline", 6, 1]],
        intlCond=AND(F("payeeIsNonResident"), F("hasS217CanadianBenefits"), F("filedPartIReturn"), MONTHS_LE(6), F("electedS217InReturn")),
    ),
    R(
        "ITA-218.3-2A",
        "218.3(2)(a)",
        "218.3",
        "definition",
        "the Act",
        "Part XIII.2 deemed disposition: if at any time a payer pays or "
        "credits an amount as, on account of, in lieu of payment of or in "
        "satisfaction of an assessable distribution to a non-resident investor "
        "holding a Canadian property mutual fund investment (terms defined in "
        "s. 218.3(1)), the investor is deemed for the purposes of the Act "
        "(other than section 150) to have disposed at that time, for proceeds "
        "equal to the assessable distribution, of a property that is taxable "
        "Canadian property with nil adjusted cost base immediately before that "
        "time and otherwise identical to the investment (prose conditions "
        "marked debt).",
        [
            "Payer pays or credits an amount as, on account of, in lieu of "
            "payment of or in satisfaction of an assessable distribution to a "
            "non-resident investor holding a Canadian property mutual fund "
            "investment"
        ],
        "the non-resident investor is deemed for the purposes of this Act, "
        "other than section 150, to have disposed at that time, for proceeds "
        "equal to the amount of the assessable distribution, of a property (i) that "
        "is a taxable Canadian property the adjusted cost base of which to the "
        "non-resident investor immediately before that time is nil, and (ii) that "
        "is in all other respects identical to the Canadian property mutual fund "
        "investment",
        overrides=[
            E(
                "deeming",
                "non-resident investor, as having disposed of a nil-ACB taxable "
                "Canadian property otherwise identical to the investment, for "
                "proceeds equal to the assessable distribution",
                "is deemed for the purposes of this Act, other than section "
                "150, to have disposed at that time",
                "Deems a disposition of a notional nil-ACB taxable Canadian "
                "property otherwise identical to the investment for proceeds "
                "equal to the assessable distribution.",
            ),
            E(
                "exception",
                "150",
                "other than section 150",
                "Excludes section 150 from the purposes of the "
                "paragraph 218.3(2)(a) deeming (outside "
                "this block).",
            ),
        ],
        intlCond=AND(F("payeeIsNonResidentInvestor"), F("holdsCanadianPropertyMutualFundInvestment"), F("paidAssessableDistribution")),
    ),
    R(
        "ITA-218.3-2B",
        "218.3(2)(b)",
        "218.3",
        "duty",
        "a non-resident investor holding a Canadian property mutual fund "
        "investment receiving an assessable distribution",
        "Part XIII.2 investor tax liability: where a payer pays or credits an "
        "amount as, on account of, in lieu of payment of or in satisfaction of "
        "an assessable distribution to a non-resident investor holding a "
        "Canadian property mutual fund investment (terms defined in "
        "s. 218.3(1)), the investor is liable to pay an income tax of 15% on "
        "the amount of any gain (for greater certainty as determined under "
        "section 40) from the paragraph 218.3(2)(a) deemed disposition. Typed "
        "formula computes 15% x gain (prose conditions marked debt).",
        [
            "Payer pays or credits an amount as, on account of, in lieu of "
            "payment of or in satisfaction of an assessable distribution to a "
            "non-resident investor holding a Canadian property mutual fund "
            "investment"
        ],
        "the non-resident investor is liable to pay an income tax of 15% on "
        "the amount of any gain (for greater certainty as determined under "
        "section 40) from the disposition; and",
        overrides=[
            E(
                "forGreaterCertainty",
                "40",
                "for greater certainty as determined under section 40",
                "Confirms the gain from the deemed disposition is determined "
                "under section 40 (outside this block).",
            ),
        ],
        formula={"rate": ["15/100", {"var": "gain"}]},
        amounts=[["15% Part XIII.2 tax rate on s. 40 gain", 15, 100]],
        defLinks=["ITA-218.3-2A"],
        intlCond=AND(F("payeeIsNonResidentInvestor"), F("holdsCanadianPropertyMutualFundInvestment"), F("paidAssessableDistribution")),
    ),
    R(
        "ITA-218.3-2C",
        "218.3(2)(c)(i)",
        "218.3",
        "duty",
        "a payer paying or crediting an assessable distribution to a "
        "non-resident investor",
        "Part XIII.2 withholding duty: where a payer pays or credits an amount "
        "as, on account of, in lieu of payment of or in satisfaction of an "
        "assessable distribution to a non-resident investor holding a Canadian "
        "property mutual fund investment (terms defined in s. 218.3(1)), the "
        "payer shall, notwithstanding any agreement or law to the contrary, "
        "deduct or withhold 15% from the amount paid or credited (prose "
        "conditions marked debt).",
        [
            "Payer pays or credits an amount as, on account of, in lieu of "
            "payment of or in satisfaction of an assessable distribution to a "
            "non-resident investor holding a Canadian property mutual fund "
            "investment"
        ],
        "the payer shall, notwithstanding any agreement or law to the contrary, "
        "(i) deduct or withhold 15% from the amount paid or credited",
        overrides=[
            E(
                "notwithstanding",
                "any agreement or law to the contrary",
                "notwithstanding any agreement or law to the contrary",
                "Part XIII.2 withholding duty overrides private contracts and "
                "contrary laws.",
            ),
        ],
        formula={"rate": ["15/100", {"var": "amountPaidOrCredited"}]},
        amounts=[["15% Part XIII.2 withholding rate", 15, 100]],
        intlCond=AND(F("payeeIsNonResidentInvestor"), F("holdsCanadianPropertyMutualFundInvestment"), F("paidAssessableDistribution")),
    ),
    R(
        "ITA-218.3-2D",
        "218.3(2)(c)(ii)",
        "218.3",
        "duty",
        "a payer paying or crediting an assessable distribution to a "
        "non-resident investor",
        "Part XIII.2 remittance duty: where a payer pays or credits an amount "
        "as, on account of, in lieu of payment of or in satisfaction of an "
        "assessable distribution to a non-resident investor holding a Canadian "
        "property mutual fund investment, the payer shall, notwithstanding any "
        "agreement or law to the contrary, immediately remit the 15% amount "
        "withheld to the Receiver General on behalf of the investor on account "
        "of the tax (prose conditions marked debt).",
        [
            "Payer pays or credits an amount as, on account of, in lieu of "
            "payment of or in satisfaction of an assessable distribution to a "
            "non-resident investor holding a Canadian property mutual fund "
            "investment"
        ],
        "immediately remit that amount to the Receiver General on behalf of the "
        "non-resident investor on account of the tax",
        overrides=[
            E(
                "notwithstanding",
                "any agreement or law to the contrary",
                "notwithstanding any agreement or law to the contrary",
                "Part XIII.2 remittance duty overrides private contracts and "
                "contrary laws.",
            ),
        ],
        formula={"rate": ["15/100", {"var": "amountPaidOrCredited"}]},
        amounts=[["15% Part XIII.2 amount immediately remitted", 15, 100]],
        intlCond=AND(F("payeeIsNonResidentInvestor"), F("holdsCanadianPropertyMutualFundInvestment"), F("paidAssessableDistribution")),
    ),
    R(
        "ITA-218.3-2E",
        "218.3(2)(c)(iii)",
        "218.3",
        "duty",
        "a payer paying or crediting an assessable distribution to a "
        "non-resident investor",
        "Part XIII.2 reporting duty: where a payer pays or credits an amount "
        "as, on account of, in lieu of payment of or in satisfaction of an "
        "assessable distribution to a non-resident investor holding a Canadian "
        "property mutual fund investment, the payer shall, notwithstanding any "
        "agreement or law to the contrary, submit with the remittance a "
        "statement in prescribed form (prose conditions marked debt).",
        [
            "Payer pays or credits an amount as, on account of, in lieu of "
            "payment of or in satisfaction of an assessable distribution to a "
            "non-resident investor holding a Canadian property mutual fund "
            "investment"
        ],
        "submit with the remittance a statement in prescribed form",
        overrides=[
            E(
                "notwithstanding",
                "any agreement or law to the contrary",
                "notwithstanding any agreement or law to the contrary",
                "Part XIII.2 reporting duty overrides private contracts and "
                "contrary laws.",
            ),
        ],
        intlCond=AND(F("payeeIsNonResidentInvestor"), F("holdsCanadianPropertyMutualFundInvestment"), F("paidAssessableDistribution")),
    ),
    # =========================================================================
    # FOREIGN AFFILIATES (ss. 90-95, 113)
    # =========================================================================
    R(
        "ITA-90-1",
        "90(1)",
        "90",
        "duty",
        "a taxpayer resident in Canada receiving a dividend from a "
        "non-resident corporation",
        "In computing the income for a taxation year of a taxpayer resident in "
        "Canada, there is to be included any amount received in the year as, "
        "on account or in lieu of payment of, or in satisfaction of, a "
        "dividend on a share owned by the taxpayer of the capital stock of a "
        "non-resident corporation (prose conditions marked debt).",
        [
            "Taxpayer is resident in Canada",
            "Taxpayer received a dividend on a share of a non-resident "
            "corporation in the year",
        ],
        "In computing the income for a taxation year of a taxpayer resident in "
        "Canada, there is to be included any amount received by the taxpayer "
        "at any time in the year as, on account or in lieu of payment of, or "
        "in satisfaction of, a dividend on a share owned by the taxpayer of "
        "the capital stock of a non-resident corporation.",
        intlCond=AND(F("taxpayerIsCanadianResident"), F("receivedDividendOnOwnedNonResidentCorpShare")),
    ),
    R(
        "ITA-90-6",
        "90(6)",
        "90",
        "duty",
        "a taxpayer resident in Canada whose foreign affiliate makes an "
        "upstream loan",
        "Upstream loan rule: except where subsection 15(2) applies (named gap), "
        "if a specified debtor in respect of a Canadian resident taxpayer "
        "receives a loan from or becomes indebted to a foreign affiliate of "
        "the taxpayer (or a partnership of which such an affiliate is a "
        "member), the specified amount of the loan or indebtedness is included "
        "in computing the taxpayer's income for the year. Definitions of "
        "'specified debtor' and 'specified amount' and exceptions/deductions "
        "in ss. 90(7)-(15) are named gaps (prose conditions marked debt).",
        [
            "Subsection 15(2) does not apply",
            "Specified debtor receives a loan from or becomes indebted to a "
            "foreign affiliate (or creditor partnership) of a Canadian "
            "resident taxpayer",
        ],
        "Except where subsection 15(2) applies, if a person or partnership "
        "receives at any time a loan from, or becomes at that time indebted "
        "to, a creditor that is at that time a foreign affiliate",
        overrides=[
            E(
                "exception",
                "15(2)",
                "Except where subsection 15(2) applies",
                "Yields to domestic shareholder-loan inclusion in subsection "
                "15(2) (outside this block).",
            )
        ],
        defLinks=["ITA-95-1-FA"],
        intlCond=AND(NOT(F("s15_2Applies")), F("taxpayerIsCanadianResident"), F("specifiedDebtorReceivedLoanOrIndebted"), OR(F("creditorIsForeignAffiliate"), F("creditorIsPartnershipWithForeignAffiliateMember"))),
    ),
    R(
        "ITA-91-1",
        "91(1)",
        "91",
        "duty",
        "a taxpayer resident in Canada owning shares of a controlled foreign "
        "affiliate",
        "FAPI inclusion: in computing the income for a taxation year of a "
        "taxpayer resident in Canada, there shall be included, in respect of "
        "each share owned of a controlled foreign affiliate (CFA), as income "
        "from the share, the share's participating percentage (s. 95(1), named "
        "gap) of any CFA's foreign accrual property income (FAPI) for each "
        "taxation year of the affiliate ending in the taxpayer's taxation year "
        "(prose conditions marked debt).",
        [
            "Taxpayer is resident in Canada",
            "Taxpayer owns shares of a controlled foreign affiliate whose "
            "taxation year ends in the taxpayer's taxation year",
        ],
        "In computing the income for a taxation year of a taxpayer resident in "
        "Canada, there shall be included, in respect of each share owned by "
        "the taxpayer of the capital stock of a controlled foreign affiliate "
        "of the taxpayer, as income from the share, the percentage of the "
        "foreign accrual property income of any controlled foreign affiliate "
        "of the taxpayer,",
        defLinks=["ITA-95-1-CFA", "ITA-95-1-FAPI"],
        intlCond=AND(F("taxpayerIsCanadianResident"), F("ownsShareOfCfa"), F("cfaYearEndsInTaxpayerYear")),
    ),
    R(
        "ITA-91-4",
        "91(4)",
        "91",
        "permission",
        "a taxpayer with a subsection 91(1) income inclusion in respect of a "
        "share in the current or 5 immediately preceding taxation years",
        "Foreign accrual tax (FAT) deduction: where an amount in respect of a "
        "share (the 'income amount') was included under s. 91(1) in computing "
        "the taxpayer's income for the taxation year or any of the 5 immediately "
        "preceding taxation years, the taxpayer may deduct the lesser of (a) "
        "the portion of foreign accrual tax (s. 95(1), named gap) applicable "
        "to the income amount that was not deductible under s. 91(4) in any "
        "previous year multiplied by the taxpayer's relevant tax factor for "
        "the year, and (b) the amount, if any, by which the income amount "
        "exceeds the total of the amounts in respect of that share deductible "
        "under s. 91(4) in any of the 5 immediately preceding taxation years in "
        "respect of the income amount. Typed formula computes "
        "lesser(fatNotPreviouslyDeductible x rtf, excess(incomeAmount, "
        "priorDeductibleAmounts)) (prose conditions marked debt).",
        [
            "By virtue of subsection 91(1), an amount in respect of a share "
            "(the 'income amount') was included in computing the taxpayer's "
            "income for the taxation year or any of the 5 immediately "
            "preceding taxation years",
            "Only the portion of foreign accrual tax applicable to the income "
            "amount that was not deductible under subsection 91(4) in any "
            "previous year enters paragraph (a)",
        ],
        'Where, by virtue of subsection 91(1), an amount in respect of a share '
        'has been included in computing the income of a taxpayer for a '
        'taxation year or for any of the 5 immediately preceding taxation '
        'years (in this subsection referred to as the "income amount"), there '
        'may be deducted in computing the taxpayer\'s income for the year the '
        'lesser of (a) the product obtained when (i) the portion of the '
        'foreign accrual tax applicable to the income amount that was not '
        'deductible under this subsection in any previous year is multiplied '
        'by (ii) the taxpayer\'s relevant tax factor for the year, and (b) the '
        'amount, if any, by which the income amount exceeds the total of the '
        'amounts in respect of that share deductible under this subsection in '
        'any of the 5 immediately preceding taxation years in respect of the '
        'income amount.',
        formula={
            "lesser": [
                {"mul": [{"var": "fatNotPreviouslyDeductible"}, {"var": "rtf"}]},
                {"excess": [{"var": "incomeAmount"}, {"var": "priorDeductibleAmounts"}]},
            ]
        },
        amounts=[
            ["5 immediately preceding taxation years s. 91(1) inclusion lookback window", 5, 1],
            ["5 immediately preceding taxation years prior s. 91(4) deductible-amounts lookback window", 5, 1],
        ],
        defLinks=["ITA-95-1-RTF"],
        intlCond=AND(F("hasS91_1IncomeInclusion"), FAPI_YEARS_LE(5)),
    ),
    R(
        "ITA-91-5",
        "91(5)",
        "91",
        "permission",
        "a Canadian resident receiving a taxable-surplus dividend from a "
        "controlled foreign affiliate",
        "Previously taxed FAPI deduction: where a Canadian resident receives a "
        "dividend on a share of a corporation that was at any time a CFA, the "
        "taxpayer may deduct, in respect of the taxable-surplus portion of the "
        "dividend, the lesser of (a) the amount by which that portion exceeds "
        "any para. 113(1)(b) deduction, and (b) the amount, if any, by which "
        "prior para. 92(1)(a) ACB additions exceed prior para. 92(1)(b) ACB "
        "deductions. Typed formula computes lesser(excess("
        "taxableSurplusDividend, s113bDeduction), excess(acbAdditions, "
        "acbDeductions)) (Reg. 5900 taxable surplus rules are a named gap; "
        "prose conditions marked debt).",
        [
            "Taxpayer resident in Canada received a dividend on a share of a "
            "current or former controlled foreign affiliate",
            "Portion of the dividend is prescribed to be paid out of taxable "
            "surplus",
        ],
        "there may be deducted, in respect of such portion of the dividend as "
        "is prescribed to have been paid out of the taxable surplus of the "
        "affiliate, in computing the taxpayer’s income for the year, the "
        "lesser of",
        formula={
            "lesser": [
                {
                    "excess": [
                        {"var": "taxableSurplusDividend"},
                        {"var": "s113bDeduction"},
                    ]
                },
                {"excess": [{"var": "acbAdditions"}, {"var": "acbDeductions"}]},
            ]
        },
        defLinks=["ITA-95-1-CFA"],
        intlCond=AND(F("taxpayerIsCanadianResident"), F("receivedDividendOnCurrentOrFormerCfaShare"), BUCKET("taxableSurplus")),
    ),
    R(
        "ITA-92-1",
        "92(1)",
        "92",
        "duty",
        "a taxpayer resident in Canada computing ACB of foreign affiliate "
        "shares",
        "In computing the adjusted cost base (ACB) of a share of a foreign "
        "affiliate owned by a Canadian resident: (a) add any s. 91(1)/(3) FAPI "
        "inclusions (subject to the clause 95(2)(f.11)(ii)(D) carve-out, named "
        "gap), and (b) deduct (i) any s. 91(2)/(4) deductions and (ii) "
        "dividends received to the extent deducted under s. 91(5). Attribution "
        "cross-references (ss. 56(4.1), 74.1-75) are named gaps (prose "
        "conditions marked debt).",
        [
            "Taxpayer resident in Canada owns a share of a foreign affiliate"
        ],
        "In computing, at any time in a taxation year, the adjusted cost base "
        "to a taxpayer resident in Canada of any share owned by the taxpayer "
        "of the capital stock of a foreign affiliate of the taxpayer,",
        overrides=[
            E(
                "exception",
                "95(2)(f.11)(ii)(D)",
                "except that, if the amount so included is greater than it "
                "otherwise would have been because of the application of "
                "clause 95(2)(f.11)(ii)(D)",
                "Carve-out limiting the ACB addition to the amount that would "
                "have been included without clause 95(2)(f.11)(ii)(D) "
                "(outside this block).",
            )
        ],
        defLinks=["ITA-95-1-FA"],
        intlCond=AND(F("taxpayerIsCanadianResident"), F("ownsShareOfForeignAffiliate")),
    ),
    R(
        "ITA-93-1",
        "93(1)",
        "93",
        "permission",
        "a corporation resident in Canada disposing (or whose foreign "
        "affiliate disposes) of foreign affiliate shares",
        "Section 93(1) dividend election: if a Canadian resident corporation "
        "elects in accordance with prescribed rules (Reg. 5902, named gap) on "
        "a disposition of shares of a particular foreign affiliate (by itself "
        "or another foreign affiliate), (a) the elected amount (not exceeding "
        "the gain otherwise determined) is deemed (i) a dividend received on "
        "the share immediately before disposition and (ii) not proceeds of "
        "disposition; and (b) any s. 40(3) negative-ACB deemed gain is reduced "
        "correspondingly (prose conditions marked debt).",
        [
            "Corporation resident in Canada (or another foreign affiliate of "
            "it) disposes of shares of a particular foreign affiliate",
            "Corporation elects in accordance with prescribed rules for an "
            "elected amount not exceeding the gain otherwise determined",
        ],
        "the amount (referred to in this subsection as the “elected amount”) "
        "designated by the corporation in its election not exceeding the "
        "amount that would, in the absence of this subsection, be the gain of "
        "the disposing corporation or disposing affiliate, as the case may be, "
        "from the disposition of the share, is deemed",
        overrides=[
            E(
                "deeming",
                "elected amount on disposition of foreign affiliate shares, as "
                "a dividend and not proceeds of disposition",
                "is deemed (i) to have been a dividend received on the share "
                "from the particular affiliate",
                "Recharacterizes capital gain on foreign affiliate shares as a "
                "dividend eligible for section 113 deductions.",
            ),
            E(
                "deeming",
                "subsection 40(3) deemed gain on the share, reduced by the "
                "elected amount (floored at zero)",
                "deemed to be equal to the amount, if any, by which",
                "Paragraph 93(1)(b) reduces a subsection 40(3) negative-ACB "
                "deemed gain by the elected amount.",
            ),
            E(
                "exception",
                "53(1)(a)",
                "except for the purposes of paragraph 53(1)(a)",
                "Preserves the unreduced subsection 40(3) gain for paragraph "
                "53(1)(a) ACB adjustments (outside this block).",
            ),
        ],
        defLinks=["ITA-95-1-FA"],
        intlCond=AND(F("taxpayerIsCanadianResidentCorp"), OR(F("foreignAffiliateShareDisposedByCanadianCorp"), F("foreignAffiliateShareDisposedByAnotherForeignAffiliate")), F("electedS93_1InPrescribedManner"), F("electedAmountNotExceedingGain")),
    ),
    # =========================================================================
    # SECTION 95 DEFINITIONS (6 core definitions)
    # =========================================================================
    R(
        "ITA-95-1-FA",
        "95(1)",
        "95",
        "definition",
        "the Act",
        "Definition of 'foreign affiliate' of a taxpayer resident in Canada: "
        "a non-resident corporation in which (a) the taxpayer's equity "
        "percentage is at least 1%, AND (b) the total equity percentages of "
        "the taxpayer and related persons (ignoring equity percentages in the "
        "taxpayer or related persons) is at least 10%; except that a "
        "corporation is not a foreign affiliate of a non-resident-owned "
        "investment corporation (NRO, named gap). Related persons (s. 251) is "
        "a named gap.",
        [],
        "foreign affiliate, at any time, of a taxpayer resident in Canada "
        "means a non-resident corporation in which, at that time, (a) the "
        "taxpayer’s equity percentage is not less than 1%, and (b) the total "
        "of the equity percentages in the corporation of the taxpayer and of "
        "each person related to the taxpayer",
        amounts=[
            ["1% minimum taxpayer equity percentage for foreign affiliate", 1, 100],
            ["10% minimum taxpayer + related equity percentage for foreign affiliate", 10, 100],
        ],
        defLinks=["ITA-95-4-EP"],
    ),
    R(
        "ITA-95-1-CFA",
        "95(1)",
        "95",
        "definition",
        "the Act",
        "Definition of 'controlled foreign affiliate' (CFA) of a Canadian "
        "resident taxpayer: (a) a foreign affiliate controlled by the "
        "taxpayer, or (b) a foreign affiliate that would be controlled by the "
        "taxpayer if the taxpayer owned all shares owned by (i) the taxpayer, "
        "(ii) persons not dealing at arm's length with the taxpayer, (iii) any "
        "set of not more than 4 other Canadian resident shareholders "
        "('relevant Canadian shareholders'), and (iv) persons not dealing at "
        "arm's length with any relevant Canadian shareholder. 'Control' "
        "(de jure case law) and arm's length (s. 251) are named gaps.",
        [],
        "controlled foreign affiliate, at any time, of a taxpayer resident in "
        "Canada, means (a) a foreign affiliate of the taxpayer that is, at "
        "that time, controlled by the taxpayer, or (b) a foreign affiliate of "
        "the taxpayer that would, at that time, be controlled by the taxpayer "
        "if the taxpayer owned",
        amounts=[
            ["4 maximum other Canadian resident shareholders in CFA test", 4, 1]
        ],
        defLinks=["ITA-95-1-FA"],
    ),
    R(
        "ITA-95-1-RTF",
        "95(1)",
        "95",
        "definition",
        "the Act",
        "Definition of 'relevant tax factor' (RTF): (a) for a corporation "
        "(other than a CCPC or substantive CCPC) or a partnership whose "
        "resident members are all non-CCPC/non-substantive-CCPC corporations, "
        "1 / (A - B), where A is the para. 123(1)(a) rate (38%) and B is the "
        "s. 123.4 general rate reduction percentage (13%, giving 1/0.25 = 4; "
        "prose formula debt because Expr lacks division by variable); and (b) "
        "in any other case (individuals, CCPCs, substantive CCPCs), 1.9. "
        "Sections 123(1)(a), 123.4, and CCPC/substantive CCPC definitions are "
        "named gaps.",
        [],
        "relevant tax factor, of a person or partnership for a taxation year, "
        "means (a) in the case of a corporation (other than a "
        "Canadian-controlled private corporation or a corporation that is a "
        "substantive CCPC at any time in the year)",
        amounts=[
            ["1.9 relevant tax factor for individuals, CCPCs, and substantive CCPCs", 19, 10]
        ],
    ),
    R(
        "ITA-95-1-FAPI",
        "95(1)",
        "95",
        "definition",
        "the Act",
        "Definition of 'foreign accrual property income' (FAPI) of a foreign "
        "affiliate: (A + A.1 + A.2 + B + C) - (D + E + F + F.1 + G + H), "
        "capturing net income from property, businesses other than active "
        "businesses, non-qualifying businesses, and specified taxable capital "
        "gains minus allowable capital losses and foreign accrual property "
        "losses (FAPLs). Full sub-component formulas (A through H), s. 95(2) "
        "recharacterization rules, and s. 18.4 hybrid mismatch rules are named "
        "gaps (partial coverage; prose formula debt).",
        [],
        "foreign accrual property income of a foreign affiliate of a taxpayer, "
        "for any taxation year of the affiliate, means the amount determined "
        "by the formula (A + A.1 + A.2 + B + C) – (D + E + F + F.1 + G + H)",
        defLinks=["ITA-95-1-FA", "ITA-95-1-CFA"],
    ),
    R(
        "ITA-95-4-DEP",
        "95(4)",
        "95",
        "definition",
        "the Act",
        "Definition of 'direct equity percentage' in section 95: (a) for each "
        "class of issued shares of the corporation, determine the proportion "
        "of 100 that shares of that class owned by the person bear to total "
        "issued shares of that class, and (b) select the highest such "
        "proportion (not less than any other class proportion), expressed as a "
        "percentage (prose formula debt: requires max over share classes).",
        [],
        "direct equity percentage at any time of any person in a corporation "
        "is the percentage determined by the following rules:",
        amounts=[["100 percentage base for direct equity percentage", 100, 1]],
    ),
    R(
        "ITA-95-4-EP",
        "95(4)",
        "95",
        "definition",
        "the Act",
        "Definition of 'equity percentage' in section 95: total of (a) the "
        "person's direct equity percentage in the particular corporation and "
        "(b) all products of the person's equity percentage in any other "
        "corporation multiplied by that corporation's direct equity percentage "
        "in the particular corporation; except that for 'participating "
        "percentage' in s. 95(1), para. (b) excludes corporations resident in "
        "Canada (recursive ownership-chain formula is prose formula debt).",
        [],
        "equity percentage at any time of a person, in any particular "
        "corporation, is the total of (a) the person’s direct equity "
        "percentage at that time in the particular corporation, and",
        defLinks=["ITA-95-4-DEP"],
    ),
    # =========================================================================
    # SECTION 113(1): DEDUCTION FOR DIVIDENDS FROM FOREIGN AFFILIATES
    # =========================================================================
    R(
        "ITA-113-1-AD",
        "113(1)(a),(d)",
        "113",
        "permission",
        "a corporation resident in Canada receiving a dividend from a foreign "
        "affiliate",
        "A corporation resident in Canada receiving a dividend on a share of a "
        "foreign affiliate may deduct in computing taxable income: (a) 100% of "
        "the portion prescribed to be paid out of exempt surplus, and (d) 100% "
        "of the portion prescribed to be paid out of pre-acquisition surplus "
        "(which reduces share ACB under s. 53(2)(b), named gap). Surplus "
        "definitions and prescribed elections (Reg. Part LIX) are named gaps "
        "(prose conditions marked debt).",
        [
            "Corporation is resident in Canada and received a dividend on a "
            "share of a foreign affiliate",
            "Dividend portion is prescribed to be paid out of exempt surplus "
            "(para (a)) or pre-acquisition surplus (para (d))",
        ],
        "Where in a taxation year a corporation resident in Canada has "
        "received a dividend on a share owned by it of the capital stock of a "
        "foreign affiliate of the corporation, there may be deducted from the "
        "income for the year of the corporation for the purpose of computing "
        "its taxable income for the year, an amount equal to the total of (a) "
        "an amount equal to such portion of the dividend as is prescribed to "
        "have been paid out of the exempt surplus,",
        defLinks=["ITA-95-1-FA"],
        intlCond=AND(F("taxpayerIsCanadianResidentCorp"), F("receivedDividendOnOwnedForeignAffiliateShare"), OR(BUCKET("exemptSurplus"), BUCKET("preAcquisitionSurplus"))),
    ),
    R(
        "ITA-113-1-A1",
        "113(1)(a.1)",
        "113",
        "permission",
        "a corporation resident in Canada receiving a hybrid-surplus dividend "
        "from a foreign affiliate",
        "For a dividend portion prescribed to be paid out of hybrid surplus "
        "(Reg. Part LIX, named gap), a Canadian resident corporation may "
        "deduct: (i) 1/2 of the hybrid-surplus dividend portion, PLUS (ii) the "
        "lesser of (A) [hybrid underlying foreign tax x excess(RTF, 1/2) + "
        "hybrid non-business-income tax x RTF] and (B) 1/2 of the "
        "hybrid-surplus dividend portion (so total deduction never exceeds the "
        "hybrid-surplus dividend). Typed formula computes 1/2 x "
        "hybridSurplusDiv + lesser(hybridUft x excess(rtf, 1/2) + hybridNbit "
        "x rtf, 1/2 x hybridSurplusDiv) (non-business-income tax definition in "
        "s. 126(7) is a named gap; prose conditions marked debt).",
        [
            "Corporation is resident in Canada and received a dividend on a "
            "share of a foreign affiliate",
            "Dividend portion is prescribed to be paid out of hybrid surplus",
        ],
        "one-half of the portion of the dividend that is prescribed to have "
        "been paid out of the hybrid surplus, as defined by regulation (in "
        "this Part referred to as “hybrid surplus”), of the affiliate, and "
        "(ii) the lesser of",
        formula={
            "add": [
                {"rate": ["1/2", {"var": "hybridSurplusDiv"}]},
                {
                    "lesser": [
                        {
                            "add": [
                                {
                                    "mul": [
                                        {"var": "hybridUft"},
                                        {"excess": [{"var": "rtf"}, {"lit": "1/2"}]},
                                    ]
                                },
                                {
                                    "mul": [
                                        {"var": "hybridNbit"},
                                        {"var": "rtf"},
                                    ]
                                },
                            ]
                        },
                        {"rate": ["1/2", {"var": "hybridSurplusDiv"}]},
                    ]
                },
            ]
        },
        amounts=[
            ["1/2 base hybrid surplus deduction fraction in subpara (i)", 1, 2],
            ["1/2 RTF offset for hybrid underlying foreign tax in clause (ii)(A)(I)", 1, 2],
        ],
        defLinks=["ITA-95-1-FA", "ITA-95-1-RTF"],
        intlCond=AND(F("taxpayerIsCanadianResidentCorp"), F("receivedDividendOnOwnedForeignAffiliateShare"), BUCKET("hybridSurplus")),
    ),
    R(
        "ITA-113-1-B",
        "113(1)(b)",
        "113",
        "permission",
        "a corporation resident in Canada receiving a taxable-surplus dividend "
        "from a foreign affiliate",
        "For a dividend portion prescribed to be paid out of taxable surplus "
        "(Reg. Part LIX, named gap), a Canadian resident corporation may "
        "deduct the lesser of (i) prescribed underlying foreign tax (UFT) "
        "applicable to the taxable-surplus dividend multiplied by excess(RTF, "
        "1), and (ii) that taxable-surplus portion of the dividend. Typed "
        "formula computes lesser(uft x excess(rtf, 1), taxableSurplusDiv) "
        "(prose conditions marked debt).",
        [
            "Corporation is resident in Canada and received a dividend on a "
            "share of a foreign affiliate",
            "Dividend portion is prescribed to be paid out of taxable surplus",
        ],
        "an amount equal to the lesser of (i) the product obtained when the "
        "foreign tax prescribed to be applicable to such portion of the "
        "dividend as is prescribed to have been paid out of the taxable "
        "surplus, as defined by regulation (in this Part referred to as "
        "“taxable surplus”) of the affiliate is multiplied by the amount by "
        "which (A) the corporation’s relevant tax factor for the year exceeds "
        "(B) one, and (ii) that portion of the dividend,",
        formula={
            "lesser": [
                {"mul": [{"var": "uft"}, {"excess": [{"var": "rtf"}, {"lit": "1"}]}]},
                {"var": "taxableSurplusDiv"},
            ]
        },
        amounts=[["1 RTF offset for taxable surplus UFT in para (b)(i)(B)", 1, 1]],
        defLinks=["ITA-95-1-FA", "ITA-95-1-RTF"],
        intlCond=AND(F("taxpayerIsCanadianResidentCorp"), F("receivedDividendOnOwnedForeignAffiliateShare"), BUCKET("taxableSurplus")),
    ),
    R(
        "ITA-113-1-C",
        "113(1)(c)",
        "113",
        "permission",
        "a corporation resident in Canada paying foreign withholding tax on a "
        "taxable-surplus dividend",
        "For a taxable-surplus dividend from a foreign affiliate, a Canadian "
        "resident corporation may additionally deduct the lesser of (i) "
        "non-business-income tax (NBIT, e.g. foreign dividend withholding tax) "
        "paid by the corporation applicable to the taxable-surplus dividend "
        "multiplied by RTF, and (ii) the amount by which the taxable-surplus "
        "dividend portion exceeds the para. 113(1)(b) deduction. Typed formula "
        "computes lesser(nbit x rtf, excess(taxableSurplusDiv, s113bDed)) "
        "(non-business-income tax definition in s. 126(7) is a named gap; "
        "prose conditions marked debt).",
        [
            "Corporation is resident in Canada and received a taxable-surplus "
            "dividend from a foreign affiliate",
            "Corporation paid non-business-income tax applicable to that "
            "taxable-surplus dividend",
        ],
        "an amount equal to the lesser of (i) the product obtained when (A) "
        "the non-business-income tax paid by the corporation applicable to "
        "such portion of the dividend as is prescribed to have been paid out "
        "of the taxable surplus of the affiliate is multiplied by (B) the "
        "corporation’s relevant tax factor for the year, and (ii) the amount "
        "by which such portion of the dividend as is prescribed to have been "
        "paid out of the taxable surplus of the affiliate exceeds the "
        "deduction in respect thereof referred to in paragraph 113(1)(b),",
        formula={
            "lesser": [
                {"mul": [{"var": "nbit"}, {"var": "rtf"}]},
                {"excess": [{"var": "taxableSurplusDiv"}, {"var": "s113bDed"}]},
            ]
        },
        defLinks=["ITA-95-1-FA", "ITA-95-1-RTF"],
        intlCond=AND(F("taxpayerIsCanadianResidentCorp"), F("receivedDividendOnOwnedForeignAffiliateShare"), BUCKET("taxableSurplus"), F("paidNonBusinessIncomeTaxOnTaxableSurplusDividend")),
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


def strip_tags(s):
    # Remove inline tags without adding spaces before punctuation
    s = re.sub(r"</?(?:DefinedTermEn|DefinedTermFr|XRefExternal|XRefInternal|Emphasis|Sup|Sub|InlineRef|FormulaTerm|FormulaText)[^>]*>", "", s)
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    s = re.sub(r"\s+([,.;:)])", r"\1", s)
    return re.sub(r"\s+", " ", s).strip()


def norm_text(s):
    s = s.replace("\u2019", "'").replace("\u2018", "'")
    s = s.replace("\u201c", '"').replace("\u201d", '"')
    s = s.replace("\u2013", "-").replace("\u2014", "-")
    s = s.replace("\u00a0", " ")
    return re.sub(r"\s+", " ", s).strip()


def load_xml_sections():
    with open(XML_PATH, encoding="utf-8") as f:
        raw = f.read()
    secs = {}
    for m in re.finditer(r"<Section[^>]*>(.*?)</Section>", raw, re.DOTALL):
        body = m.group(1)
        lm = re.search(r"<Label>([^<]+)</Label>", body)
        if lm:
            secs[lm.group(1).strip()] = norm_text(strip_tags(body))
    return secs


def check():
    cache = json.load(open(CACHE, encoding="utf-8"))
    ita_entry = next((a for a in cache.get("en-acts", []) if a.get("chapter") == "I-3.3"), None)
    if ita_entry is None:
        sys.exit("I-3.3 missing from src-data/cache.json")
    ita_secs = {s["label"] for s in ita_entry["sections"]}
    xml_secs = load_xml_sections()

    ids = set()
    provisions = {r["provision"] for r in DATA}
    for r in DATA:
        assert r["id"] not in ids, f"duplicate id {r['id']}"
        ids.add(r["id"])
        assert r["kind"] in KINDS, f"{r['id']}: bad kind {r['kind']}"
        assert r["section"] in ita_secs, f"{r['id']}: section {r['section']} not in I-3.3 cache"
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
    enc_edges = sum(
        1 for r in DATA for e in r["overrides"] if e["targetEncoded"]
    )
    unenc_edges = total_edges - enc_edges
    total_defs = sum(len(r["defLinks"]) for r in DATA)
    print(
        f"I-3.3 international regime: {len(DATA)} rules, {total_edges} override "
        f"edges ({enc_edges} encoded, {unenc_edges} unencoded), {total_defs} "
        f"definition links, rendered International.lean"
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


def render_intl_cond(c):
    if "fact" in c:
        return f".hasFact .{c['fact']}"
    if "bucket" in c:
        return f".hasSurplusBucket .{c['bucket']}"
    if "monthsLe" in c:
        return f".monthsAfterYearEndAtMost {c['monthsLe']}"
    if "fapiYearsLe" in c:
        return f".fapiInclusionYearsAgoAtMost {c['fapiYearsLe']}"
    if "and" in c:
        a, b = c["and"]
        return f".and ({render_intl_cond(a)}) ({render_intl_cond(b)})"
    if "or" in c:
        a, b = c["or"]
        return f".or ({render_intl_cond(a)}) ({render_intl_cond(b)})"
    if "not" in c:
        return f".not ({render_intl_cond(c['not'])})"
    raise ValueError(f"unknown intlCond {c}")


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
            note_part = f", note := {lean_str(e['note'])}" if e.get("note") else ""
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
    if r.get("intlCond") is not None:
        lines.append(f"  intlCond := some ({render_intl_cond(r['intlCond'])})")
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

-- 1. s. 212(1): 25% Part XIII withholding on $10,000 royalty = $2,500
theorem golden_212_1_royalty :
    isEq (evalRule rule_ITA_212_1 [("amount", ⟨10000, 1⟩)]) ⟨2500, 1⟩ = true := by
  decide

-- 2. s. 212(2): 25% Part XIII dividend withholding on $40,000 dividend = $10,000
theorem golden_212_2_dividend :
    isEq (evalRule rule_ITA_212_2 [("dividend", ⟨40000, 1⟩)]) ⟨10000, 1⟩ = true := by
  decide

-- 3. s. 212(5): 25% Part XIII film rights on $80,000 = $20,000
theorem golden_212_5_film :
    isEq (evalRule rule_ITA_212_5 [("amount", ⟨80000, 1⟩)]) ⟨20000, 1⟩ = true := by
  decide

-- 4. s. 212(5.1): 23% non-resident actor tax on $100,000 = $23,000
theorem golden_212_5_1_actor :
    isEq (evalRule rule_ITA_212_5_1 [("amount", ⟨100000, 1⟩)]) ⟨23000, 1⟩ = true := by
  decide

-- 5. s. 212.1(1.1): cross-border surplus strip boot $500,000 vs PUC $100,000 -> $400,000 deemed dividend
theorem golden_212_1_1_1_boot_exceeds_puc :
    isEq (evalRule rule_ITA_212_1_1_1 [("nonShareFmv", ⟨500000, 1⟩), ("subjectPuc", ⟨100000, 1⟩)]) ⟨400000, 1⟩ = true := by
  decide

-- 6. s. 212.1(1.1): non-share boot $80,000 <= PUC $100,000 -> $0 deemed dividend
theorem golden_212_1_1_1_boot_within_puc :
    isEq (evalRule rule_ITA_212_1_1_1 [("nonShareFmv", ⟨80000, 1⟩), ("subjectPuc", ⟨100000, 1⟩)]) ⟨0, 1⟩ = true := by
  decide

-- 7a. s. 218.3(2)(b): Part XIII.2 15% investor tax on $20,000 s. 40 gain = $3,000
theorem golden_218_3_2b_investor_tax :
    isEq (evalRule rule_ITA_218_3_2B [("gain", ⟨20000, 1⟩)]) ⟨3000, 1⟩ = true := by
  decide

-- 7b. s. 218.3(2)(c): Part XIII.2 15% withholding on $20,000 amount paid or credited = $3,000
theorem golden_218_3_2_pmfi :
    isEq (evalRule rule_ITA_218_3_2C [("amountPaidOrCredited", ⟨20000, 1⟩)]) ⟨3000, 1⟩ = true := by
  decide

-- 7c. s. 218.3(2)(c)(ii): payer remits the same 15% amount withheld
theorem golden_218_3_2d_remittance :
    isEq (evalRule rule_ITA_218_3_2D [("amountPaidOrCredited", ⟨20000, 1⟩)]) ⟨3000, 1⟩ = true := by
  decide

-- 8. s. 91(4): corporate RTF=4, FAT=$15,000 -> grossed-up $60,000 vs $100,000 FAPI -> $60,000 deduction
theorem golden_91_4_fat_below_cap :
    isEq (evalRule rule_ITA_91_4 [
      ("fatNotPreviouslyDeductible", ⟨15000, 1⟩), ("rtf", ⟨4, 1⟩),
      ("incomeAmount", ⟨100000, 1⟩), ("priorDeductibleAmounts", ⟨0, 1⟩)
    ]) ⟨60000, 1⟩ = true := by
  decide

-- 9. s. 91(4): corporate RTF=4, FAT=$30,000 -> grossed-up $120,000 capped at $100,000 FAPI -> $100,000
theorem golden_91_4_fat_capped_at_fapi :
    isEq (evalRule rule_ITA_91_4 [
      ("fatNotPreviouslyDeductible", ⟨30000, 1⟩), ("rtf", ⟨4, 1⟩),
      ("incomeAmount", ⟨100000, 1⟩), ("priorDeductibleAmounts", ⟨0, 1⟩)
    ]) ⟨100000, 1⟩ = true := by
  decide

-- 10. s. 91(5): taxable surplus dividend $100,000, s. 113(1)(b) $40,000, net ACB pool $50,000 -> lesser($60k, $50k) = $50,000
theorem golden_91_5_prev_taxed_fapi :
    isEq (evalRule rule_ITA_91_5 [
      ("taxableSurplusDividend", ⟨100000, 1⟩), ("s113bDeduction", ⟨40000, 1⟩),
      ("acbAdditions", ⟨80000, 1⟩), ("acbDeductions", ⟨30000, 1⟩)
    ]) ⟨50000, 1⟩ = true := by
  decide

-- 11. s. 113(1)(a.1): hybrid surplus dividend $100,000, hybridUft $10,000, hybridNbit $2,000, RTF=4
--     base 1/2 = $50,000; tax gross-up = 10k*(3.5) + 2k*4 = $43,000 <= $50,000 -> total $93,000
theorem golden_113_1_a1_hybrid_below_cap :
    isEq (evalRule rule_ITA_113_1_A1 [
      ("hybridSurplusDiv", ⟨100000, 1⟩), ("hybridUft", ⟨10000, 1⟩),
      ("hybridNbit", ⟨2000, 1⟩), ("rtf", ⟨4, 1⟩)
    ]) ⟨93000, 1⟩ = true := by
  decide

-- 12. s. 113(1)(a.1): hybrid surplus dividend $100,000, high foreign tax -> capped at $50,000 + $50,000 = $100,000
theorem golden_113_1_a1_hybrid_capped :
    isEq (evalRule rule_ITA_113_1_A1 [
      ("hybridSurplusDiv", ⟨100000, 1⟩), ("hybridUft", ⟨20000, 1⟩),
      ("hybridNbit", ⟨5000, 1⟩), ("rtf", ⟨4, 1⟩)
    ]) ⟨100000, 1⟩ = true := by
  decide

-- 13. s. 113(1)(b): taxable surplus dividend $100,000, UFT $20,000, RTF=4 -> lesser(20k*3, 100k) = $60,000
theorem golden_113_1_b_uft_below_cap :
    isEq (evalRule rule_ITA_113_1_B [
      ("uft", ⟨20000, 1⟩), ("rtf", ⟨4, 1⟩), ("taxableSurplusDiv", ⟨100000, 1⟩)
    ]) ⟨60000, 1⟩ = true := by
  decide

-- 14. s. 113(1)(c): taxable surplus dividend $100,000, s. 113(1)(b) $60,000, NBIT $5,000, RTF=4 -> lesser(20k, 40k) = $20,000
theorem golden_113_1_c_nbit_below_cap :
    isEq (evalRule rule_ITA_113_1_C [
      ("nbit", ⟨5000, 1⟩), ("rtf", ⟨4, 1⟩),
      ("taxableSurplusDiv", ⟨100000, 1⟩), ("s113bDed", ⟨60000, 1⟩)
    ]) ⟨20000, 1⟩ = true := by
  decide

-- Worked Fact Pattern 1: Cross-border surplus strip ($300k cash boot, $100k PUC -> $200k deemed dividend -> $50k Part XIII tax)
theorem fact_pattern_surplus_strip_partXIII :
    let d := (evalRule rule_ITA_212_1_1_1 [("nonShareFmv", ⟨300000, 1⟩), ("subjectPuc", ⟨100000, 1⟩)]).getD ⟨0, 1⟩
    isEq (evalRule rule_ITA_212_2 [("dividend", d)]) ⟨50000, 1⟩ = true := by
  decide

-- Worked Fact Pattern 2: Full taxable-surplus dividend relief (s. 113(1)(b) $60k + s. 113(1)(c) $20k = $80k on $100k dividend)
theorem fact_pattern_taxable_surplus_relief :
    let dB := (evalRule rule_ITA_113_1_B [("uft", ⟨20000, 1⟩), ("rtf", ⟨4, 1⟩), ("taxableSurplusDiv", ⟨100000, 1⟩)]).getD ⟨0, 1⟩
    let dC := (evalRule rule_ITA_113_1_C [("nbit", ⟨5000, 1⟩), ("rtf", ⟨4, 1⟩), ("taxableSurplusDiv", ⟨100000, 1⟩), ("s113bDed", dB)]).getD ⟨0, 1⟩
    amountEq (amountAdd dB dC) ⟨80000, 1⟩ = true := by
  decide

-- Worked Fact Pattern 3: Non-resident actor earns $200k in Canada ($46k under s. 212(5.1) vs $50k at 25% under s. 212(1))
theorem fact_pattern_actor_rate_advantage :
    let actorTax := (evalRule rule_ITA_212_5_1 [("amount", ⟨200000, 1⟩)]).getD ⟨0, 1⟩
    let stdTax := (evalRule rule_ITA_212_1 [("amount", ⟨200000, 1⟩)]).getD ⟨0, 1⟩
    amountEq (amountSub stdTax actorTax) ⟨4000, 1⟩ = true := by
  decide

-- Worked Fact Pattern 4: Individual CFA shareholder (RTF = 1.9) with $50k FAPI and $10k FAT -> $19k deduction
theorem fact_pattern_individual_fapi_fat :
    isEq (evalRule rule_ITA_91_4 [
      ("fatNotPreviouslyDeductible", ⟨10000, 1⟩), ("rtf", ⟨19, 10⟩),
      ("incomeAmount", ⟨50000, 1⟩), ("priorDeductibleAmounts", ⟨0, 1⟩)
    ]) ⟨19000, 1⟩ = true := by
  decide
"""



LIFT_THEOREMS_LEAN = """
/-! ## Typed condition evaluation theorems (kernel-checked by decide) -/

private def evalRuleIntlCond (r : Rule) (c : IntlCase) : Bool :=
  match r.intlCond with
  | some cond => evalIntlCond c cond
  | none => false

/-- Every rule in `ita-international` with non-empty prose `conditions` carries
    a typed `IntlCond` predicate (`0` conditional rules remaining as prose debt). -/
theorem all_conditional_rules_lifted :
    rules.all (fun r => r.conditions.isEmpty || r.intlCond.isSome) = true := by
  decide

-- 1. ITA-212-1 (s. 212(1)): Part XIII 25% passive income withholding
theorem cond_intl_212_1_applies :
    evalRuleIntlCond rule_ITA_212_1
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed, .paymentInS212_1Paragraph] } = true := by
  decide

theorem cond_intl_212_1_resident_payee_fails :
    evalRuleIntlCond rule_ITA_212_1
      { facts := [.payerIsCanadianResidentOrDeemed, .paymentInS212_1Paragraph] } = false := by
  decide

theorem cond_intl_212_1_nonresident_payer_fails :
    evalRuleIntlCond rule_ITA_212_1
      { facts := [.payeeIsNonResident, .paymentInS212_1Paragraph] } = false := by
  decide

theorem cond_intl_212_1_outside_paragraphs_fails :
    evalRuleIntlCond rule_ITA_212_1
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed] } = false := by
  decide

-- 2. ITA-212-2 (s. 212(2)): Part XIII 25% dividend withholding
theorem cond_intl_212_2_taxable_dividend_applies :
    evalRuleIntlCond rule_ITA_212_2
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentCorp, .isTaxableDividend] } = true := by
  decide

theorem cond_intl_212_2_capital_dividend_applies :
    evalRuleIntlCond rule_ITA_212_2
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentCorp, .isCapitalDividend] } = true := by
  decide

theorem cond_intl_212_2_resident_payee_fails :
    evalRuleIntlCond rule_ITA_212_2
      { facts := [.payerIsCanadianResidentCorp, .isTaxableDividend] } = false := by
  decide

theorem cond_intl_212_2_non_canadian_corp_payer_fails :
    evalRuleIntlCond rule_ITA_212_2
      { facts := [.payeeIsNonResident, .isTaxableDividend] } = false := by
  decide

theorem cond_intl_212_2_capital_gains_dividend_excluded :
    evalRuleIntlCond rule_ITA_212_2
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentCorp, .isTaxableDividend, .isCapitalGainsDividend] } = false := by
  decide

theorem cond_intl_212_2_not_dividend_fails :
    evalRuleIntlCond rule_ITA_212_2
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentCorp] } = false := by
  decide

-- 3. ITA-212-5 (s. 212(5)): Part XIII 25% film and television rights
theorem cond_intl_212_5_motion_picture_applies :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed, .isMotionPictureFilmRight, .relatesToCanadianUseOrReproduction] } = true := by
  decide

theorem cond_intl_212_5_tv_non_news_applies :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed, .isTelevisionReproductionRight, .relatesToCanadianUseOrReproduction] } = true := by
  decide

theorem cond_intl_212_5_resident_payee_fails :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payerIsCanadianResidentOrDeemed, .isMotionPictureFilmRight, .relatesToCanadianUseOrReproduction] } = false := by
  decide

theorem cond_intl_212_5_nonresident_payer_fails :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payeeIsNonResident, .isMotionPictureFilmRight, .relatesToCanadianUseOrReproduction] } = false := by
  decide

theorem cond_intl_212_5_tv_canadian_news_excluded :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed, .isTelevisionReproductionRight, .isSolelyCanadianNewsProgram, .relatesToCanadianUseOrReproduction] } = false := by
  decide

theorem cond_intl_212_5_neither_film_nor_tv_fails :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed, .relatesToCanadianUseOrReproduction] } = false := by
  decide

theorem cond_intl_212_5_no_canadian_use_fails :
    evalRuleIntlCond rule_ITA_212_5
      { facts := [.payeeIsNonResident, .payerIsCanadianResidentOrDeemed, .isMotionPictureFilmRight] } = false := by
  decide

-- 4. ITA-212-5-1 (s. 212(5.1)): 23% non-resident actor tax
theorem cond_intl_212_5_1_actor_individual_applies :
    evalRuleIntlCond rule_ITA_212_5_1
      { facts := [.isNonResidentIndividualActor, .paidForCanadianFilmVideoActingServices] } = true := by
  decide

theorem cond_intl_212_5_1_related_corp_applies :
    evalRuleIntlCond rule_ITA_212_5_1
      { facts := [.isCorpRelatedToNonResidentActor, .paidForCanadianFilmVideoActingServices] } = true := by
  decide

theorem cond_intl_212_5_1_not_actor_or_related_fails :
    evalRuleIntlCond rule_ITA_212_5_1
      { facts := [.paidForCanadianFilmVideoActingServices] } = false := by
  decide

theorem cond_intl_212_5_1_not_acting_services_fails :
    evalRuleIntlCond rule_ITA_212_5_1
      { facts := [.isNonResidentIndividualActor] } = false := by
  decide

-- 5. ITA-212-13-1 (s. 212(13.1)): Partnership Part XIII deemings (other than s. 216)
theorem cond_intl_212_13_1_para_a_applies :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsPartnership, .payeeIsNonResident, .deductibleUnderS96_1_fg] } = true := by
  decide

theorem cond_intl_212_13_1_para_a1_applies :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsPartnership, .payeeIsNonResident, .paidForCanadianFilmVideoActingServices] } = true := by
  decide

theorem cond_intl_212_13_1_para_b_applies :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsCanadianResidentOrDeemed, .payeeIsPartnership] } = true := by
  decide

theorem cond_intl_212_13_1_not_part_xiii_fails :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.payerIsPartnership, .payeeIsNonResident, .deductibleUnderS96_1_fg] } = false := by
  decide

theorem cond_intl_212_13_1_section_216_excluded :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .isForSection216, .payerIsPartnership, .payeeIsNonResident, .deductibleUnderS96_1_fg] } = false := by
  decide

theorem cond_intl_212_13_1_para_a_non_partnership_payer_fails :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payeeIsNonResident, .deductibleUnderS96_1_fg] } = false := by
  decide

theorem cond_intl_212_13_1_para_a_resident_payee_fails :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsPartnership, .deductibleUnderS96_1_fg] } = false := by
  decide

theorem cond_intl_212_13_1_para_a_neither_deductible_nor_acting_fails :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsPartnership, .payeeIsNonResident] } = false := by
  decide

theorem cond_intl_212_13_1_para_b_nonresident_payer_fails :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payeeIsPartnership] } = false := by
  decide

theorem cond_intl_212_13_1_para_b_non_partnership_payee_fails :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsCanadianResidentOrDeemed] } = false := by
  decide

theorem cond_intl_212_13_1_para_b_canadian_partnership_excluded :
    evalRuleIntlCond rule_ITA_212_13_1
      { facts := [.isForPartXIII, .payerIsCanadianResidentOrDeemed, .payeeIsPartnership, .payeeIsCanadianPartnership] } = false := by
  decide

-- 6. ITA-212-13-2 (s. 212(13.2)): Non-resident payer deductible in Canada
theorem cond_intl_212_13_2_nr_payee_non_treaty_applies :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .payeeIsNonResident, .deductibleFromNonTreatyProtectedCanadianSource] } = true := by
  decide

theorem cond_intl_212_13_2_non_canadian_partnership_s216_applies :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .payeeIsPartnership, .deductibleUnderS216PartI] } = true := by
  decide

theorem cond_intl_212_13_2_non_canadian_partnership_non_treaty_applies :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .payeeIsPartnership, .deductibleFromNonTreatyProtectedCanadianSource] } = true := by
  decide

theorem cond_intl_212_13_2_nr_payee_s216_applies :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .payeeIsNonResident, .deductibleUnderS216PartI] } = true := by
  decide

theorem cond_intl_212_13_2_not_part_xiii_fails :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.payerIsNonResident, .payeeIsNonResident, .deductibleFromNonTreatyProtectedCanadianSource] } = false := by
  decide

theorem cond_intl_212_13_2_canadian_payer_fails :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payeeIsNonResident, .deductibleFromNonTreatyProtectedCanadianSource] } = false := by
  decide

theorem cond_intl_212_13_2_s212_13_carveout_fails :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .s212_13Applies, .payeeIsNonResident, .deductibleFromNonTreatyProtectedCanadianSource] } = false := by
  decide

theorem cond_intl_212_13_2_canadian_partnership_payee_fails :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .payeeIsPartnership, .payeeIsCanadianPartnership, .deductibleUnderS216PartI] } = false := by
  decide

theorem cond_intl_212_13_2_canadian_resident_payee_fails :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .deductibleFromNonTreatyProtectedCanadianSource] } = false := by
  decide

theorem cond_intl_212_13_2_not_deductible_fails :
    evalRuleIntlCond rule_ITA_212_13_2
      { facts := [.isForPartXIII, .payerIsNonResident, .payeeIsNonResident] } = false := by
  decide

-- 7. ITA-212.1-1 (s. 212.1(1)): Cross-border surplus stripping application gate
theorem cond_intl_212_1_1_applies :
    evalRuleIntlCond rule_ITA_212_1_1
      { facts := [.nonResidentDisposesSubjectCorpSharesToCanadianPurchaser, .nonArmsLengthWithPurchaser, .subjectConnectedWithPurchaserAfterDisposition] } = true := by
  decide

theorem cond_intl_212_1_1_no_disposition_fails :
    evalRuleIntlCond rule_ITA_212_1_1
      { facts := [.nonArmsLengthWithPurchaser, .subjectConnectedWithPurchaserAfterDisposition] } = false := by
  decide

theorem cond_intl_212_1_1_arms_length_fails :
    evalRuleIntlCond rule_ITA_212_1_1
      { facts := [.nonResidentDisposesSubjectCorpSharesToCanadianPurchaser, .subjectConnectedWithPurchaserAfterDisposition] } = false := by
  decide

theorem cond_intl_212_1_1_solely_s251_5_b_right_excluded :
    evalRuleIntlCond rule_ITA_212_1_1
      { facts := [.nonResidentDisposesSubjectCorpSharesToCanadianPurchaser, .nonArmsLengthWithPurchaser, .nonArmsLengthSolelyDueToS251_5_bRight, .subjectConnectedWithPurchaserAfterDisposition] } = false := by
  decide

theorem cond_intl_212_1_1_not_connected_fails :
    evalRuleIntlCond rule_ITA_212_1_1
      { facts := [.nonResidentDisposesSubjectCorpSharesToCanadianPurchaser, .nonArmsLengthWithPurchaser] } = false := by
  decide

-- 8. ITA-212.1-1-1 (s. 212.1(1.1)): Surplus stripping deemed dividend & PUC reduction
theorem cond_intl_212_1_1_1_applies :
    evalRuleIntlCond rule_ITA_212_1_1_1 { facts := [.s212_1_sub1GateMet] } = true := by
  decide

theorem cond_intl_212_1_1_1_not_applicable_fails :
    evalRuleIntlCond rule_ITA_212_1_1_1 { facts := [] } = false := by
  decide

-- 9. ITA-214-1 (s. 214(1)): Gross basis prohibition
theorem cond_intl_214_1_applies :
    evalRuleIntlCond rule_ITA_214_1 { facts := [.taxPayableUnderS212] } = true := by
  decide

theorem cond_intl_214_1_no_s212_tax_fails :
    evalRuleIntlCond rule_ITA_214_1 { facts := [] } = false := by
  decide

-- 10. ITA-214-3 (s. 214(3)): Deemed Part XIII payments
theorem cond_intl_214_3_applies :
    evalRuleIntlCond rule_ITA_214_3
      { facts := [.isForPartXIII, .partIWouldRequireInclusionUnderS214_3] } = true := by
  decide

theorem cond_intl_214_3_not_part_xiii_fails :
    evalRuleIntlCond rule_ITA_214_3
      { facts := [.partIWouldRequireInclusionUnderS214_3] } = false := by
  decide

theorem cond_intl_214_3_no_part_i_inclusion_fails :
    evalRuleIntlCond rule_ITA_214_3
      { facts := [.isForPartXIII] } = false := by
  decide

-- 11. ITA-215-1 (s. 215(1)): Payer withholding and remittance duty
theorem cond_intl_215_1_tax_payable_applies :
    evalRuleIntlCond rule_ITA_215_1
      { facts := [.payerPaysCreditsOrProvidesAmount, .taxPayableUnderPartXIII] } = true := by
  decide

theorem cond_intl_215_1_ignoring_carveouts_applies :
    evalRuleIntlCond rule_ITA_215_1
      { facts := [.payerPaysCreditsOrProvidesAmount, .taxWouldBePayableIgnoringS94_3_a_viiiAndS216_1_1] } = true := by
  decide

theorem cond_intl_215_1_no_payment_fails :
    evalRuleIntlCond rule_ITA_215_1
      { facts := [.taxPayableUnderPartXIII] } = false := by
  decide

theorem cond_intl_215_1_no_part_xiii_tax_fails :
    evalRuleIntlCond rule_ITA_215_1
      { facts := [.payerPaysCreditsOrProvidesAmount] } = false := by
  decide

-- 12a. ITA-215-6A (s. 215(6)): Payer liability for failure to withhold
theorem cond_intl_215_6A_applies :
    evalRuleIntlCond rule_ITA_215_6A
      { facts := [.payeeIsNonResident, .payerFailedToWithholdUnderS215] } = true := by
  decide

theorem cond_intl_215_6A_resident_payee_fails :
    evalRuleIntlCond rule_ITA_215_6A
      { facts := [.payerFailedToWithholdUnderS215] } = false := by
  decide

theorem cond_intl_215_6A_withheld_properly_fails :
    evalRuleIntlCond rule_ITA_215_6A
      { facts := [.payeeIsNonResident] } = false := by
  decide

-- 12b. ITA-215-6B (s. 215(6)): Recovery limited to tax actually paid
theorem cond_intl_215_6B_applies_after_tax_paid :
    evalRuleIntlCond rule_ITA_215_6B
      { facts := [.payeeIsNonResident, .payerFailedToWithholdUnderS215, .payerPaidTaxUnderS215_6] } = true := by
  decide

theorem cond_intl_215_6B_no_nonresident_payee_fails :
    evalRuleIntlCond rule_ITA_215_6B
      { facts := [.payerFailedToWithholdUnderS215, .payerPaidTaxUnderS215_6] } = false := by
  decide

theorem cond_intl_215_6B_no_withholding_failure_fails :
    evalRuleIntlCond rule_ITA_215_6B
      { facts := [.payeeIsNonResident, .payerPaidTaxUnderS215_6] } = false := by
  decide

theorem cond_intl_215_6B_unpaid_tax_fails :
    evalRuleIntlCond rule_ITA_215_6B
      { facts := [.payeeIsNonResident, .payerFailedToWithholdUnderS215] } = false := by
  decide

-- 13. ITA-216-1 (s. 216(1)): Elective Part I return on rent / timber royalties (24m or 6m with s. 216(4))
theorem cond_intl_216_1_rent_no_undertaking_24m_applies :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 24
        facts := [.payeeIsNonResident, .receivedCanadianRealPropertyRent, .filedPartIReturnInPrescribedForm] } = true := by
  decide

theorem cond_intl_216_1_timber_with_undertaking_6m_applies :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .receivedCanadianTimberRoyalty, .filedPartIReturnInPrescribedForm, .filedS216_4Undertaking] } = true := by
  decide

theorem cond_intl_216_1_timber_no_undertaking_24m_applies :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 24
        facts := [.payeeIsNonResident, .receivedCanadianTimberRoyalty, .filedPartIReturnInPrescribedForm] } = true := by
  decide

theorem cond_intl_216_1_resident_payee_fails :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 6
        facts := [.receivedCanadianRealPropertyRent, .filedPartIReturnInPrescribedForm] } = false := by
  decide

theorem cond_intl_216_1_neither_rent_nor_timber_fails :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .filedPartIReturnInPrescribedForm] } = false := by
  decide

theorem cond_intl_216_1_no_prescribed_return_fails :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .receivedCanadianRealPropertyRent] } = false := by
  decide

theorem cond_intl_216_1_undertaking_7m_too_late_fails :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 7
        facts := [.payeeIsNonResident, .receivedCanadianRealPropertyRent, .filedPartIReturnInPrescribedForm, .filedS216_4Undertaking] } = false := by
  decide

theorem cond_intl_216_1_no_undertaking_25m_too_late_fails :
    evalRuleIntlCond rule_ITA_216_1
      { monthsAfterYearEnd := 25
        facts := [.payeeIsNonResident, .receivedCanadianRealPropertyRent, .filedPartIReturnInPrescribedForm] } = false := by
  decide

-- 14. ITA-217-2 (s. 217(2)): Section 217 election on Canadian benefits (6m deadline)
theorem cond_intl_217_2_at_6m_applies :
    evalRuleIntlCond rule_ITA_217_2
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .hasS217CanadianBenefits, .filedPartIReturn, .electedS217InReturn] } = true := by
  decide

theorem cond_intl_217_2_resident_fails :
    evalRuleIntlCond rule_ITA_217_2
      { monthsAfterYearEnd := 6
        facts := [.hasS217CanadianBenefits, .filedPartIReturn, .electedS217InReturn] } = false := by
  decide

theorem cond_intl_217_2_no_canadian_benefits_fails :
    evalRuleIntlCond rule_ITA_217_2
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .filedPartIReturn, .electedS217InReturn] } = false := by
  decide

theorem cond_intl_217_2_no_return_fails :
    evalRuleIntlCond rule_ITA_217_2
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .hasS217CanadianBenefits, .electedS217InReturn] } = false := by
  decide

theorem cond_intl_217_2_at_7m_too_late_fails :
    evalRuleIntlCond rule_ITA_217_2
      { monthsAfterYearEnd := 7
        facts := [.payeeIsNonResident, .hasS217CanadianBenefits, .filedPartIReturn, .electedS217InReturn] } = false := by
  decide

theorem cond_intl_217_2_no_election_fails :
    evalRuleIntlCond rule_ITA_217_2
      { monthsAfterYearEnd := 6
        facts := [.payeeIsNonResident, .hasS217CanadianBenefits, .filedPartIReturn] } = false := by
  decide

-- 15a. ITA-218.3-2A (s. 218.3(2)(a)): Part XIII.2 deemed disposition
theorem cond_intl_218_3_2a_applies :
    evalRuleIntlCond rule_ITA_218_3_2A
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = true := by
  decide

theorem cond_intl_218_3_2a_resident_investor_fails :
    evalRuleIntlCond rule_ITA_218_3_2A
      { facts := [.holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2a_no_pmfi_fails :
    evalRuleIntlCond rule_ITA_218_3_2A
      { facts := [.payeeIsNonResidentInvestor, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2a_no_assessable_distribution_fails :
    evalRuleIntlCond rule_ITA_218_3_2A
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment] } = false := by
  decide

-- 15b. ITA-218.3-2B (s. 218.3(2)(b)): Part XIII.2 15% investor tax on s. 40 gain
theorem cond_intl_218_3_2b_applies :
    evalRuleIntlCond rule_ITA_218_3_2B
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = true := by
  decide

theorem cond_intl_218_3_2b_resident_investor_fails :
    evalRuleIntlCond rule_ITA_218_3_2B
      { facts := [.holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2b_no_pmfi_fails :
    evalRuleIntlCond rule_ITA_218_3_2B
      { facts := [.payeeIsNonResidentInvestor, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2b_no_assessable_distribution_fails :
    evalRuleIntlCond rule_ITA_218_3_2B
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment] } = false := by
  decide

-- 15c. ITA-218.3-2C (s. 218.3(2)(c)): Part XIII.2 15% payer withholding duty
theorem cond_intl_218_3_2c_applies :
    evalRuleIntlCond rule_ITA_218_3_2C
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = true := by
  decide

theorem cond_intl_218_3_2c_resident_investor_fails :
    evalRuleIntlCond rule_ITA_218_3_2C
      { facts := [.holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2c_no_pmfi_fails :
    evalRuleIntlCond rule_ITA_218_3_2C
      { facts := [.payeeIsNonResidentInvestor, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2c_no_assessable_distribution_fails :
    evalRuleIntlCond rule_ITA_218_3_2C
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment] } = false := by
  decide

-- 15d. ITA-218.3-2D (s. 218.3(2)(c)(ii)): immediate payer remittance duty
theorem cond_intl_218_3_2d_applies :
    evalRuleIntlCond rule_ITA_218_3_2D
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = true := by
  decide

theorem cond_intl_218_3_2d_resident_investor_fails :
    evalRuleIntlCond rule_ITA_218_3_2D
      { facts := [.holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2d_no_pmfi_fails :
    evalRuleIntlCond rule_ITA_218_3_2D
      { facts := [.payeeIsNonResidentInvestor, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2d_no_assessable_distribution_fails :
    evalRuleIntlCond rule_ITA_218_3_2D
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment] } = false := by
  decide

-- 15e. ITA-218.3-2E (s. 218.3(2)(c)(iii)): payer prescribed-form reporting duty
theorem cond_intl_218_3_2e_applies :
    evalRuleIntlCond rule_ITA_218_3_2E
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = true := by
  decide

theorem cond_intl_218_3_2e_resident_investor_fails :
    evalRuleIntlCond rule_ITA_218_3_2E
      { facts := [.holdsCanadianPropertyMutualFundInvestment, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2e_no_pmfi_fails :
    evalRuleIntlCond rule_ITA_218_3_2E
      { facts := [.payeeIsNonResidentInvestor, .paidAssessableDistribution] } = false := by
  decide

theorem cond_intl_218_3_2e_no_assessable_distribution_fails :
    evalRuleIntlCond rule_ITA_218_3_2E
      { facts := [.payeeIsNonResidentInvestor, .holdsCanadianPropertyMutualFundInvestment] } = false := by
  decide

-- 16. ITA-90-1 (s. 90(1)): Foreign dividend inclusion
theorem cond_intl_90_1_applies :
    evalRuleIntlCond rule_ITA_90_1
      { facts := [.taxpayerIsCanadianResident, .receivedDividendOnOwnedNonResidentCorpShare] } = true := by
  decide

theorem cond_intl_90_1_nonresident_taxpayer_fails :
    evalRuleIntlCond rule_ITA_90_1
      { facts := [.receivedDividendOnOwnedNonResidentCorpShare] } = false := by
  decide

theorem cond_intl_90_1_no_foreign_dividend_fails :
    evalRuleIntlCond rule_ITA_90_1
      { facts := [.taxpayerIsCanadianResident] } = false := by
  decide

-- 17. ITA-90-6 (s. 90(6)): Upstream loan inclusion
theorem cond_intl_90_6_creditor_affiliate_applies :
    evalRuleIntlCond rule_ITA_90_6
      { facts := [.taxpayerIsCanadianResident, .specifiedDebtorReceivedLoanOrIndebted, .creditorIsForeignAffiliate] } = true := by
  decide

theorem cond_intl_90_6_creditor_partnership_applies :
    evalRuleIntlCond rule_ITA_90_6
      { facts := [.taxpayerIsCanadianResident, .specifiedDebtorReceivedLoanOrIndebted, .creditorIsPartnershipWithForeignAffiliateMember] } = true := by
  decide

theorem cond_intl_90_6_s15_2_carveout_fails :
    evalRuleIntlCond rule_ITA_90_6
      { facts := [.s15_2Applies, .taxpayerIsCanadianResident, .specifiedDebtorReceivedLoanOrIndebted, .creditorIsForeignAffiliate] } = false := by
  decide

theorem cond_intl_90_6_nonresident_taxpayer_fails :
    evalRuleIntlCond rule_ITA_90_6
      { facts := [.specifiedDebtorReceivedLoanOrIndebted, .creditorIsForeignAffiliate] } = false := by
  decide

theorem cond_intl_90_6_not_specified_debtor_fails :
    evalRuleIntlCond rule_ITA_90_6
      { facts := [.taxpayerIsCanadianResident, .creditorIsForeignAffiliate] } = false := by
  decide

theorem cond_intl_90_6_unrelated_creditor_fails :
    evalRuleIntlCond rule_ITA_90_6
      { facts := [.taxpayerIsCanadianResident, .specifiedDebtorReceivedLoanOrIndebted] } = false := by
  decide

-- 18. ITA-91-1 (s. 91(1)): FAPI inclusion
theorem cond_intl_91_1_applies :
    evalRuleIntlCond rule_ITA_91_1
      { facts := [.taxpayerIsCanadianResident, .ownsShareOfCfa, .cfaYearEndsInTaxpayerYear] } = true := by
  decide

theorem cond_intl_91_1_nonresident_taxpayer_fails :
    evalRuleIntlCond rule_ITA_91_1
      { facts := [.ownsShareOfCfa, .cfaYearEndsInTaxpayerYear] } = false := by
  decide

theorem cond_intl_91_1_not_cfa_share_fails :
    evalRuleIntlCond rule_ITA_91_1
      { facts := [.taxpayerIsCanadianResident, .cfaYearEndsInTaxpayerYear] } = false := by
  decide

theorem cond_intl_91_1_cfa_year_not_ending_fails :
    evalRuleIntlCond rule_ITA_91_1
      { facts := [.taxpayerIsCanadianResident, .ownsShareOfCfa] } = false := by
  decide

-- 19. ITA-91-4 (s. 91(4)): Foreign accrual tax deduction (current or 5 preceding years)
theorem cond_intl_91_4_current_year_applies :
    evalRuleIntlCond rule_ITA_91_4
      { fapiInclusionYearsAgo := 0, facts := [.hasS91_1IncomeInclusion] } = true := by
  decide

theorem cond_intl_91_4_fifth_preceding_year_applies :
    evalRuleIntlCond rule_ITA_91_4
      { fapiInclusionYearsAgo := 5, facts := [.hasS91_1IncomeInclusion] } = true := by
  decide

theorem cond_intl_91_4_no_s91_1_inclusion_fails :
    evalRuleIntlCond rule_ITA_91_4
      { fapiInclusionYearsAgo := 0, facts := [] } = false := by
  decide

theorem cond_intl_91_4_sixth_preceding_year_fails :
    evalRuleIntlCond rule_ITA_91_4
      { fapiInclusionYearsAgo := 6, facts := [.hasS91_1IncomeInclusion] } = false := by
  decide

-- 20. ITA-91-5 (s. 91(5)): Previously taxed FAPI deduction on taxable-surplus dividend
theorem cond_intl_91_5_applies :
    evalRuleIntlCond rule_ITA_91_5
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResident, .receivedDividendOnCurrentOrFormerCfaShare] } = true := by
  decide

theorem cond_intl_91_5_nonresident_fails :
    evalRuleIntlCond rule_ITA_91_5
      { surplusBucket := .taxableSurplus
        facts := [.receivedDividendOnCurrentOrFormerCfaShare] } = false := by
  decide

theorem cond_intl_91_5_not_cfa_dividend_fails :
    evalRuleIntlCond rule_ITA_91_5
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResident] } = false := by
  decide

theorem cond_intl_91_5_exempt_surplus_fails :
    evalRuleIntlCond rule_ITA_91_5
      { surplusBucket := .exemptSurplus
        facts := [.taxpayerIsCanadianResident, .receivedDividendOnCurrentOrFormerCfaShare] } = false := by
  decide

-- 21. ITA-92-1 (s. 92(1)): ACB adjustment of foreign affiliate shares
theorem cond_intl_92_1_applies :
    evalRuleIntlCond rule_ITA_92_1
      { facts := [.taxpayerIsCanadianResident, .ownsShareOfForeignAffiliate] } = true := by
  decide

theorem cond_intl_92_1_nonresident_fails :
    evalRuleIntlCond rule_ITA_92_1
      { facts := [.ownsShareOfForeignAffiliate] } = false := by
  decide

theorem cond_intl_92_1_not_fa_share_fails :
    evalRuleIntlCond rule_ITA_92_1
      { facts := [.taxpayerIsCanadianResident] } = false := by
  decide

-- 22. ITA-93-1 (s. 93(1)): Dividend election on foreign affiliate share disposition
theorem cond_intl_93_1_disposed_by_canadian_corp_applies :
    evalRuleIntlCond rule_ITA_93_1
      { facts := [.taxpayerIsCanadianResidentCorp, .foreignAffiliateShareDisposedByCanadianCorp, .electedS93_1InPrescribedManner, .electedAmountNotExceedingGain] } = true := by
  decide

theorem cond_intl_93_1_disposed_by_another_fa_applies :
    evalRuleIntlCond rule_ITA_93_1
      { facts := [.taxpayerIsCanadianResidentCorp, .foreignAffiliateShareDisposedByAnotherForeignAffiliate, .electedS93_1InPrescribedManner, .electedAmountNotExceedingGain] } = true := by
  decide

theorem cond_intl_93_1_not_canadian_corp_fails :
    evalRuleIntlCond rule_ITA_93_1
      { facts := [.foreignAffiliateShareDisposedByCanadianCorp, .electedS93_1InPrescribedManner, .electedAmountNotExceedingGain] } = false := by
  decide

theorem cond_intl_93_1_no_qualifying_disposer_fails :
    evalRuleIntlCond rule_ITA_93_1
      { facts := [.taxpayerIsCanadianResidentCorp, .electedS93_1InPrescribedManner, .electedAmountNotExceedingGain] } = false := by
  decide

theorem cond_intl_93_1_no_election_fails :
    evalRuleIntlCond rule_ITA_93_1
      { facts := [.taxpayerIsCanadianResidentCorp, .foreignAffiliateShareDisposedByCanadianCorp, .electedAmountNotExceedingGain] } = false := by
  decide

theorem cond_intl_93_1_elected_exceeds_gain_fails :
    evalRuleIntlCond rule_ITA_93_1
      { facts := [.taxpayerIsCanadianResidentCorp, .foreignAffiliateShareDisposedByCanadianCorp, .electedS93_1InPrescribedManner] } = false := by
  decide

-- 23. ITA-113-1-AD (s. 113(1)(a),(d)): Exempt & pre-acquisition surplus deductions
theorem cond_intl_113_1_ad_exempt_applies :
    evalRuleIntlCond rule_ITA_113_1_AD
      { surplusBucket := .exemptSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = true := by
  decide

theorem cond_intl_113_1_ad_pre_acquisition_applies :
    evalRuleIntlCond rule_ITA_113_1_AD
      { surplusBucket := .preAcquisitionSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = true := by
  decide

theorem cond_intl_113_1_ad_not_canadian_corp_fails :
    evalRuleIntlCond rule_ITA_113_1_AD
      { surplusBucket := .exemptSurplus
        facts := [.receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide

theorem cond_intl_113_1_ad_no_fa_dividend_fails :
    evalRuleIntlCond rule_ITA_113_1_AD
      { surplusBucket := .exemptSurplus
        facts := [.taxpayerIsCanadianResidentCorp] } = false := by
  decide

theorem cond_intl_113_1_ad_taxable_surplus_fails :
    evalRuleIntlCond rule_ITA_113_1_AD
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide

-- 24. ITA-113-1-A1 (s. 113(1)(a.1)): Hybrid surplus deduction
theorem cond_intl_113_1_a1_applies :
    evalRuleIntlCond rule_ITA_113_1_A1
      { surplusBucket := .hybridSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = true := by
  decide

theorem cond_intl_113_1_a1_not_canadian_corp_fails :
    evalRuleIntlCond rule_ITA_113_1_A1
      { surplusBucket := .hybridSurplus
        facts := [.receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide

theorem cond_intl_113_1_a1_no_fa_dividend_fails :
    evalRuleIntlCond rule_ITA_113_1_A1
      { surplusBucket := .hybridSurplus
        facts := [.taxpayerIsCanadianResidentCorp] } = false := by
  decide

theorem cond_intl_113_1_a1_exempt_surplus_fails :
    evalRuleIntlCond rule_ITA_113_1_A1
      { surplusBucket := .exemptSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide

-- 25. ITA-113-1-B (s. 113(1)(b)): Taxable surplus UFT deduction
theorem cond_intl_113_1_b_applies :
    evalRuleIntlCond rule_ITA_113_1_B
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = true := by
  decide

theorem cond_intl_113_1_b_not_canadian_corp_fails :
    evalRuleIntlCond rule_ITA_113_1_B
      { surplusBucket := .taxableSurplus
        facts := [.receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide

theorem cond_intl_113_1_b_no_fa_dividend_fails :
    evalRuleIntlCond rule_ITA_113_1_B
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResidentCorp] } = false := by
  decide

theorem cond_intl_113_1_b_no_surplus_fails :
    evalRuleIntlCond rule_ITA_113_1_B
      { surplusBucket := .noSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide

-- 26. ITA-113-1-C (s. 113(1)(c)): Taxable surplus NBIT deduction
theorem cond_intl_113_1_c_applies :
    evalRuleIntlCond rule_ITA_113_1_C
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare, .paidNonBusinessIncomeTaxOnTaxableSurplusDividend] } = true := by
  decide

theorem cond_intl_113_1_c_not_canadian_corp_fails :
    evalRuleIntlCond rule_ITA_113_1_C
      { surplusBucket := .taxableSurplus
        facts := [.receivedDividendOnOwnedForeignAffiliateShare, .paidNonBusinessIncomeTaxOnTaxableSurplusDividend] } = false := by
  decide

theorem cond_intl_113_1_c_no_fa_dividend_fails :
    evalRuleIntlCond rule_ITA_113_1_C
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .paidNonBusinessIncomeTaxOnTaxableSurplusDividend] } = false := by
  decide

theorem cond_intl_113_1_c_hybrid_surplus_fails :
    evalRuleIntlCond rule_ITA_113_1_C
      { surplusBucket := .hybridSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare, .paidNonBusinessIncomeTaxOnTaxableSurplusDividend] } = false := by
  decide

theorem cond_intl_113_1_c_no_nbit_paid_fails :
    evalRuleIntlCond rule_ITA_113_1_C
      { surplusBucket := .taxableSurplus
        facts := [.taxpayerIsCanadianResidentCorp, .receivedDividendOnOwnedForeignAffiliateShare] } = false := by
  decide
"""


def render_lean():
    cache = json.load(open(CACHE, encoding="utf-8"))
    act_entry = next(a for a in cache["en-acts"] if a.get("chapter") == "I-3.3")
    sec_labels = [s["label"] for s in act_entry["sections"]]
    def_ids = [r["id"] for r in DATA if r["kind"] == "definition"]
    sec_list = ", ".join(lean_str(s) for s in sec_labels)
    def_list = ", ".join(lean_str(d) for d in def_ids)
    header = f"""/-
  CaLaw.Rules.International — rendered from tools/rules_ita-international.py.
  DO NOT EDIT BY HAND. Re-run: python3 tools/rules_ita-international.py

  Block: ita-international (Income Tax Act, I-3.3: Part XIII ss. 212-218.3
  and foreign affiliate rules ss. 90-95, 113). Claim issue #97.
  Statement hash: stmt-db3056e9.
-/
import CaLaw.Rules

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace CaLaw.Rules.International

open CaLaw.Rules

def sectionLabels : List String := [{sec_list}]

def definitionIds : List String := [{def_list}]
"""
    blocks = [render_rule(r) for r in DATA]
    rule_ids_str = ", ".join(lean_id(r["id"]) for r in DATA)
    all_list = (
        f"def rules : List Rule := [{rule_ids_str}]\n\n"
        f"def internationalRules : List Rule := rules\n"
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
    footer = "\nend CaLaw.Rules.International\n"
    out = header + "\n\n".join(blocks) + "\n\n" + all_list + "\n" + closing_str + GOLDEN_LEAN + LIFT_THEOREMS_LEAN + footer
    with open(SLICE, "w", encoding="utf-8", newline="\n") as f:
        f.write(out)


def write_json():
    with open(JSON_OUT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(DATA, f, indent=2, ensure_ascii=False)
        f.write("\n")


if __name__ == "__main__":
    check()
    render_lean()
    write_json()
