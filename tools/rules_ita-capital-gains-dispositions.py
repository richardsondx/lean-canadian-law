#!/usr/bin/env python3
# Drafter: Google Gemini (google/gemini-4-neon)
# Reader: Google Gemini (google/gemini-4-neon, blind bilingual second reading)
"""Rules layer: Income Tax Act (I-3.3), block
ita-capital-gains-dispositions: Capital gains: special
dispositions (Division B, Subdivision c in part).

This block encodes its whole registry scope: s. 38.1 and
s. 38.2; s. 39 from (2) on ((2), (2.01), (2.02), (2.03), (2.1),
(2.2), (2.3), (3) split into (3)(a) and (3)(b), (4), (4.1), (5),
(6), (7), (8), (9), (10), (11), (12), (13)); s. 39.1 ((1) the
definitions "exempt capital gains balance" and "flow-through
entity", (2), (3), (4), (6), (7); (5) is repealed); s. 40(1.01),
(1.2), (1.3), (1.4) ((1.1) is in ita-capital-gains-core);
s. 40(2)(d), (e.1), (e.2), (e.3), (f), (h), (i) (the paragraphs
of 40(2) not in ita-capital-gains-core; (e) is repealed);
s. 40(3) on ((3), (3.1), (3.11), (3.111), (3.12), (3.13),
(3.131), (3.14), (3.15), (3.16), (3.17), (3.18), (3.19), (3.2),
(3.21), (3.3), (3.4), (3.5), (3.6), (3.61), (3.7), (4), (6),
(6.1), (7), (7.1), (8), (9), (10), (11), (12), (13), (14),
(15), (16); (5) is repealed); s. 42 ((1)(a), (1)(b), (2));
s. 43 ((1), (2), (3)); s. 44 ((1), (1.01), (1.1), (2), (3), (4),
(5), (6), (7), (8)); and s. 44.1 ((1) the eight definitions,
(2) to (13)).

Encoded by the house method: the definition closure (66 terms:
19 encoded in this block, 16 relied on from earlier slices, 30
named gaps) and the golden cases (G1-G3, FP1-FP12) were fixed
before drafting (working notes closure.md and golden.md in the
run folder). Terms relied on but not encoded in any slice yet
(taxation year, arm's length, related persons, depreciable
property and capital cost, the s. 14(5) amounts, taxable
Canadian property, former business property, and the rest of
the closure's gap list) are named as gaps in the statements
that use them. Prose conditions are marked debt throughout,
per Design Plan v2.

Run: python3 tools/rules_ita-capital-gains-dispositions.py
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
BLOCK = "ita-capital-gains-dispositions"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CapitalGainsDispositions.lean")
NAMESPACE = "CaLaw.Rules.CapitalGainsDispositions"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = {
    # s. 38.1
    "excessThreshold", "fmvRatio",
    # s. 39
    "issuedAmount", "purchasePrice", "principalAmount",
    "unusedCredit", "bilBeforeDeduction", "creditsGross", "priorDeductions",
    "recoveredAmount", "amt121",
    # s. 39.1
    "aAmt", "bAmt", "cAmt", "fAmt", "ecgb", "cReductions", "priorClaims",
    # s. 40
    "gainBase", "claimAmount", "lossBase", "bcRatio",
    "deductions532", "cost", "additions531", "profAmt532", "profAmt531",
    "electedAmount", "priorGains31", "priorLosses312", "acbInterest",
    "gainA", "gainB", "excessC", "gainLossBase", "monthRatio",
    "signedA", "lossesB", "gainsC", "qAmount", "exemptBalance", "totalD",
    "lossOtherwise", "assistance", "priorAmounts", "totalActualGains", "exemptionThreshold",
    # s. 43
    "landAcb",
    # s. 44
    "proceeds", "acbOutlays", "replacementTotal", "reserveClaimed",
    "replacementCost", "clauseA", "clauseB",
    # s. 44.1
    "permittedDeferral", "efRatio", "ghRatio", "capitalGain",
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


ACT = "the Act"
TAXPAYER = "a taxpayer"

DATA = [
    # =====================================================================
    # s. 38.1, s. 38.2: flow-through share class transfers, gift allocation
    # =====================================================================
    rule(
        "ITA-38.1-A", "38.1", "38.1", "definition", ACT,
        "Where a taxpayer acquires a property (the “acquired property”) included in a flow-through share class of property in a transaction or series to which any of s. 51, ss. 73(1), 85(1) and (2) and 85.1(1), ss. 86 and 87 and ss. 88(1) and 98(3) apply, and the transfer is part of a gifting arrangement (s. 237.1, a named gap), or of a transaction or series to which s. 98(3) applies, or the transferor is a person with whom the taxpayer was not dealing at arm's length (s. 251, a named gap) at the time of the acquisition, there is added at the time of the transfer to the taxpayer's exemption threshold in respect of the flow-through share class of property, and deducted from the transferor's, the amount A x B, where A is the amount by which the transferor's exemption threshold immediately before that time exceeds the transferor's capital gain, if any, from the transfer (excessThreshold), and B is the proportion (fmvRatio) that the fair market value of the acquired property immediately before the transfer is of the fair market value of all the transferor's property then included in the flow-through share class of property. Formula: excessThreshold x fmvRatio; the expression type has no division by a variable, so B is supplied as one exact amount, as the core block supplies prFraction. A is an excess amount — the amount by which the threshold exceeds the gain — so A is nil where the gain equals or exceeds the threshold, and excessThreshold is supplied as that nonnegative excess; the “if any” in the text attaches to the transferor's capital gain, not to A. “Flow-through share class of property” and “exemption threshold” (s. 54) are named gaps, registered in the unclaimed block ita-capital-gains-definitions.",
        conditions=[
            "the acquired property is included in a flow-through share class of property",
            "the transaction or series is one to which a listed rollover provision applies",
            "the transfer is part of a gifting arrangement or a s. 98(3) transaction or series, or the transferor did not deal at arm's length with the taxpayer at the time of the acquisition",
        ],
        quote="there shall be added, at the time of the transfer, to the taxpayer’s exemption threshold in respect of the flow-through share class of property, and deducted from the transferor’s exemption threshold in respect of the flow-through share class of property, the amount determined by the formula A × B where A is the amount by which the transferor’s exemption threshold in respect of the flow-through share class of property immediately before that time exceeds the capital gain, if any, of the transferor as a result of the transfer, and B is the proportion that the fair market value of the acquired property immediately before the transfer is of the fair market value of all property of the transferor immediately before the transfer that is included in the flow-through share class of property",
        formula=mul(var("excessThreshold"), var("fmvRatio")),
    ),
    rule(
        "ITA-38.1-B", "38.1", "38.1", "definition", ACT,
        "In the circumstances of s. 38.1, if the transferor receives particular shares of the capital stock of the taxpayer as consideration for the acquired property and those shares are listed on a designated stock exchange (s. 248(1), a named gap) or are shares of a mutual fund corporation (s. 132(6), a named gap), then for the purposes of s. 38.1 and s. 40(12) (i) the particular shares are deemed to be flow-through shares of the transferor, and (ii) there is added to the transferor's exemption threshold in respect of the flow-through share class of property that includes the particular shares the amount determined under para. (a), or that would be so determined if para. (a) applied to the taxpayer.",
        conditions=[
            "the transferor receives particular shares of the capital stock of the taxpayer as consideration for the acquired property",
            "the particular shares are listed on a designated stock exchange or are shares of a mutual fund corporation",
        ],
        overrides=[
            edge("deeming", "the particular shares received by the transferor as consideration",
                 "the particular shares are deemed to be flow-through shares of the transferor",
                 "para. (b)(i) deeming; the target is a subject matter."),
        ],
        quote="if the transferor receives particular shares of the capital stock of the taxpayer as consideration for the acquired property and those particular shares are listed on a designated stock exchange or are shares of a mutual fund corporation, then for the purposes of this section and subsection 40(12)",
    ),
    rule(
        "ITA-38.2", "38.2", "38.2", "definition", ACT,
        "If a taxpayer is entitled to an amount of an advantage in respect of a gift of property described in para. 38(a.1) or (a.2) (encoded in ita-capital-gains-core), (a) those paragraphs apply only to that proportion of the taxpayer's capital gain in respect of the gift that the eligible amount of the gift is of the taxpayer's proceeds of disposition in respect of the gift, and (b) para. 38(a) applies to the extent that the taxpayer's capital gain in respect of the gift exceeds the amount of the capital gain to which para. 38(a.1) or (a.2) applies. An allocation rule carried as a definition by the pilot convention for computation provisions.",
        conditions=[
            "the taxpayer is entitled to an amount of an advantage in respect of the gift",
            "the gift is of property described in para. 38(a.1) or (a.2)",
        ],
        quote="If a taxpayer is entitled to an amount of an advantage in respect of a gift of property described in paragraph 38(a.1) or (a.2), (a) those paragraphs apply only to that proportion of the taxpayer’s capital gain in respect of the gift that the eligible amount of the gift is of the taxpayer’s proceeds of disposition in respect of the gift; and (b) paragraph 38(a) applies to the extent that the taxpayer’s capital gain in respect of the gift exceeds the amount of the capital gain to which paragraph 38(a.1) or (a.2) applies.",
    ),
    # =====================================================================
    # s. 39(2) on: foreign exchange, parked obligations, upstream loans,
    # issuer repurchases, Canadian securities, credits, BIL deductions
    # =====================================================================
    rule(
        "ITA-39-2", "39(2)", "39", "definition", ACT,
        "If, because of any fluctuation after 1971 in the value of a currency other than Canadian currency relative to Canadian currency, a taxpayer has made a gain or sustained a loss in a taxation year (taxation year, s. 249, is a named gap), other than a gain or loss that would, in the absence of this subsection, be a capital gain or capital loss to which s. 39(1) or (1.1) applies, or a gain or loss in respect of a transaction or event in respect of shares of the capital stock of the taxpayer, then (a) the amount of the gain, if any, to the extent it would not, on the s. 3 reading described in para. 39(1)(a), be included in computing the taxpayer's income for the year or any other year, is deemed to be a capital gain of the taxpayer for the year from the disposition of currency other than Canadian currency, and (b) the amount of the loss, if any, to the corresponding deductible extent, is deemed to be a capital loss of the taxpayer for the year from the disposition of currency other than Canadian currency.",
        conditions=[
            "the gain or loss arises from a fluctuation after 1971 in a foreign currency relative to Canadian currency",
            "it is not a gain or loss to which s. 39(1) or (1.1) would apply in the absence of this subsection",
            "it is not a gain or loss in respect of a transaction or event in respect of shares of the capital stock of the taxpayer",
            "each amount counts only to the extent stated in para. (a) or (b) (the s. 3 reading extent limit)",
        ],
        overrides=[
            edge("deeming", "a capital gain of the taxpayer from the disposition of currency other than Canadian currency",
                 "is deemed to be a capital gain of the taxpayer for the year from the disposition of currency other than Canadian currency",
                 "para. (a) deeming; the target is a subject matter. The same words carry the para. (b) loss deeming below."),
            edge("deeming", "a capital loss of the taxpayer from the disposition of currency other than Canadian currency",
                 "is deemed to be a capital loss of the taxpayer for the year from the disposition of currency other than Canadian currency", ""),
        ],
        quote="the amount of the gain (to the extent of the amount of that gain that would not, if section 3 were read in the manner described in paragraph (1)(a), be included in computing the taxpayer’s income for the year or any other taxation year), if any, is deemed to be a capital gain of the taxpayer for the year from the disposition of currency other than Canadian currency",
    ),
    rule(
        "ITA-39-2.01", "39(2.01)", "39", "definition", ACT,
        "For the purposes of s. 39(2), if a debt obligation owing by a taxpayer (the debtor) is denominated in a foreign currency and has become a parked obligation (ITA-39-2.02) at a particular time, the debtor is deemed at that time to have made the gain, if any, that the debtor otherwise would have made if it had paid at the particular time, in satisfaction of the debt obligation, an amount equal to (a) if the obligation became a parked obligation as a result of its acquisition by the holder, the amount paid by the holder to acquire it, and (b) in any other case, the fair market value of the debt obligation at the particular time.",
        conditions=[
            "the debt obligation is denominated in a foreign currency",
            "the debt obligation has become a parked obligation at the particular time",
        ],
        overrides=[
            edge("deeming", "a gain made by the debtor at the time the debt obligation became a parked obligation",
                 "the debtor is deemed at that time to have made the gain, if any, that the debtor otherwise would have made if it had paid an amount at the particular time in satisfaction of the debt obligation",
                 "the deeming target is a subject matter (a hypothetical gain)."),
        ],
        quote="if a debt obligation owing by a taxpayer (referred to in this subsection and subsections (2.02) and (2.03) as the debtor ) is denominated in a foreign currency and the debt obligation has become a parked obligation at a particular time, the debtor is deemed at that time to have made the gain, if any, that the debtor otherwise would have made if it had paid an amount at the particular time in satisfaction of the debt obligation equal to",
        def_links=["ITA-39-2.02"],
    ),
    rule(
        "ITA-39-2.02", "39(2.02)", "39", "definition", ACT,
        "For the purposes of s. 39(2.01), a debt obligation owing by a debtor is a “parked obligation” at a particular time if (a) both (i) at that time the holder does not deal at arm's length (s. 251, a named gap) with the debtor or, if the debtor is a corporation, has a significant interest (read in by s. 39(2.03) from s. 80.01(2)(b), a named gap) in the debtor, and (ii) at any previous time a person who held the obligation dealt at arm's length with the debtor and, where the debtor is a corporation, did not have a significant interest in it, and (b) it can reasonably be considered that one of the main purposes of the transaction or event or series that resulted in the obligation meeting the condition in subpara. (a)(i) is to avoid the application of s. 39(2).",
        conditions=[
            "at the particular time, the holder does not deal at arm's length with the debtor or has a significant interest in a corporate debtor",
            "at a previous time, a holder dealt at arm's length with the debtor and had no significant interest in it",
            "one of the main purposes of the transaction or series that produced that state is to avoid s. 39(2)",
        ],
        quote="a debt obligation owing by a debtor is a parked obligation at a particular time if (a) both (i) at that time, the holder of the debt obligation does not deal at arm’s length with the debtor or, if the debtor is a corporation, has a significant interest in the debtor, and (ii) at any previous time, a person who held the debt obligation dealt at arm’s length with the debtor and, where the debtor is a corporation, did not have a significant interest in the debtor; and (b) it can reasonably be considered that one of the main purposes of the transaction or event or series of transactions or events that resulted in the debt obligation meeting the condition in subparagraph (a)(i) is to avoid the application of subsection (2).",
    ),
    rule(
        "ITA-39-2.03", "39(2.03)", "39", "definition", ACT,
        "For the purposes of ss. 39(2.01) and (2.02), (a) para. 80(2)(j) applies for the purpose of determining whether two persons are related to each other (related persons, s. 251(2)-(6), are a named gap) or whether any person is controlled by any other person, and (b) para. 80.01(2)(b) applies for the purpose of determining whether a person has a significant interest in a corporation. An interpretation rule carried as a definition by the pilot convention.",
        quote="For the purposes of subsections (2.01) and (2.02), (a) paragraph 80(2)(j) applies for the purpose of determining whether two persons are related to each other or whether any person is controlled by any other person; and (b) paragraph 80.01(2)(b) applies for the purpose of determining whether a person has a significant interest in a corporation.",
    ),
    rule(
        "ITA-39-2.1", "39(2.1)", "39", "definition", ACT,
        "If a corporation resident in Canada, or a partnership of which such a corporation is a member (the borrowing party), has received a loan from, or become indebted to, a creditor that is a foreign affiliate (s. 95(1), a named gap) of a qualifying entity (ITA-39-2.2), or a partnership of which such an affiliate is a member (a creditor partnership), and the loan or indebtedness is later repaid in whole or in part, the borrowing party's capital gain or capital loss determined, in the absence of this subsection, under s. 39(2) in respect of the repayment is reduced (a) for a capital gain, by an amount not exceeding the gain equal to twice the hypothetical s. 91(1) inclusion total computed under subpara. (a)(i) (creditor affiliate) or (a)(ii) (creditor partnership), on the assumptions stated there (including reading the Act without subpara. 40(2)(g)(ii) and para. 95(2)(g.04)), and (b) for a capital loss, by the corresponding amount under subpara. (b)(i) or (ii), not exceeding the loss. The hypothetical computation is carried in this statement only; the expression type cannot state it.",
        conditions=[
            "the borrowing party received the loan from, or is indebted to, a creditor affiliate or a creditor partnership",
            "the loan or indebtedness is repaid in whole or in part at a later time",
            "the reduction does not exceed the capital gain or capital loss, as the case may be",
        ],
        quote="then the amount of the borrowing party’s capital gain or capital loss determined, in the absence of this subsection, under subsection (2) in respect of the repayment, is to be reduced",
        def_links=["ITA-39-2.2"],
    ),
    rule(
        "ITA-39-2.2", "39(2.2)", "39", "definition", ACT,
        "For the purposes of ss. 39(2.1) and (2.3), “qualifying entity” means (a) where the borrowing party is a corporation: the borrowing party; a corporation resident in Canada of which the borrowing party is a subsidiary wholly-owned corporation (s. 87(1.4), a named gap), or of which a corporation described in para. (a)(ii) itself is a subsidiary wholly-owned corporation (the description in para. (a)(ii) is recursive: a corporation described in it grounds the next one); a corporation resident in Canada each share of which is owned by the borrowing party or by a corporation described in this subparagraph or in para. (a)(ii), or all or substantially all of whose capital stock is owned by corporations resident in Canada that are borrowing parties in respect of the creditor affiliate because of s. 90(7); or a partnership each member of which is such a corporation or such a partnership; and (b) where the borrowing party is a partnership: the borrowing party; the parent corporation or its subsidiary wholly-owned corporation, where each member of the borrowing party (looking through partnership members) is the parent or its subsidiary wholly-owned corporation; or a partnership each member of which is the borrowing party, such a corporation, or such a partnership.",
        quote="For purposes of subsections (2.1) and (2.3), qualifying entity means (a) in the case of a borrowing party that is a corporation, (i) the borrowing party,",
    ),
    rule(
        "ITA-39-2.3", "39(2.3)", "39", "definition", ACT,
        "S. 39(2.1) and para. 95(2)(g.04) do not apply in respect of a repayment, in whole or in part, of a loan or indebtedness if an election was filed with the Minister before 2019 jointly by (a) the borrowing party, (b) if the creditor is a creditor affiliate, each qualifying entity of which the creditor affiliate is a foreign affiliate (a named gap), and (c) if the creditor is a creditor partnership, each qualifying entity of which a member of the creditor partnership is a foreign affiliate. Carried as a definition (an election-based non-application rule) by the pilot convention.",
        conditions=[
            "the election was filed with the Minister before 2019",
            "it was filed jointly by the persons listed in paras. (a) to (c)",
        ],
        overrides=[
            edge("exception", "39(2.1)",
                 "Subsection (2.1) and paragraph 95(2)(g.04) do not apply in respect of a repayment",
                 "the election takes the repayment out of s. 39(2.1) (encoded in this block) and para. 95(2)(g.04) (not encoded)."),
            edge("exception", "95(2)(g.04)",
                 "Subsection (2.1) and paragraph 95(2)(g.04) do not apply in respect of a repayment", ""),
        ],
        quote="Subsection (2.1) and paragraph 95(2)(g.04) do not apply in respect of a repayment, in whole or in part, of a loan or indebtedness if an election has been filed with the Minister before 2019 jointly by",
        def_links=["ITA-39-2.2"],
    ),
    rule(
        "ITA-39-3A", "39(3)(a)", "39", "definition", ACT,
        "Where a taxpayer has issued any bond, debenture or similar obligation and has at any subsequent time in a taxation year and after 1971 purchased the obligation in the open market, in the manner in which such an obligation would normally be purchased in the open market by any member of the public, the amount, if any, by which the amount for which the obligation was issued (issuedAmount) exceeds the purchase price paid or agreed to be paid for it (purchasePrice) is deemed to be a capital gain of the taxpayer for the year from the disposition of a capital property. Formula: excess(issuedAmount, purchasePrice). The deemed gain counts only to the extent stated in the closing words of s. 39(3) (see ITA-39-3B).",
        conditions=[
            "the taxpayer issued the bond, debenture or similar obligation",
            "the taxpayer later purchased it in the open market, in the normal manner, in a taxation year and after 1971",
            "the amount counts only to the extent that it would not, if s. 3 were read in the manner described in para. 39(1)(a) and this Act were read without reference to ss. 80(12) and (13), be included in computing the taxpayer's income for the year or any other taxation year (the closing words of s. 39(3), which limit paras. (a) and (b) alike)",
        ],
        overrides=[
            edge("deeming", "a capital gain of the taxpayer from the disposition of a capital property",
                 "shall be deemed to be a capital gain of the taxpayer for the taxation year from the disposition of a capital property",
                 "para. (a) deeming; the target is a subject matter. The same words carry the para. (b) deeming on ITA-39-3B."),
        ],
        quote="the amount, if any, by which the amount for which the obligation was issued by the taxpayer exceeds the purchase price paid or agreed to be paid by the taxpayer for the obligation shall be deemed to be a capital gain of the taxpayer for the taxation year from the disposition of a capital property",
        formula=excess(var("issuedAmount"), var("purchasePrice")),
    ),
    rule(
        "ITA-39-3B", "39(3)(b)", "39", "definition", ACT,
        "In the circumstances of s. 39(3) (see ITA-39-3A), the amount, if any, by which the purchase price paid or agreed to be paid for the obligation (purchasePrice) exceeds the greater of the principal amount of the obligation (principalAmount) and the amount for which it was issued (issuedAmount) is deemed to be a capital loss of the taxpayer for the year from the disposition of a capital property. Formula: excess(purchasePrice, greater(principalAmount, issuedAmount)). Both para. (a) and para. (b) amounts count only to the extent that the amount determined under para. 39(3)(a) or (b) would not, if s. 3 were read in the manner described in para. 39(1)(a) and the Act were read without ss. 80(12) and (13), be included or deductible in computing the taxpayer's income for the year or any other year.",
        conditions=[
            "the taxpayer issued the obligation and repurchased it in the open market as described in the s. 39(3) chapeau",
            "the deemed loss counts only to the extent stated in the closing words of s. 39(3)",
        ],
        overrides=[
            edge("deeming", "a capital loss of the taxpayer from the disposition of a capital property",
                 "shall be deemed to be a capital loss of the taxpayer for the taxation year from the disposition of a capital property",
                 "para. (b) deeming; the target is a subject matter."),
        ],
        quote="the amount, if any, by which the purchase price paid or agreed to be paid by the taxpayer for the obligation exceeds the greater of the principal amount of the obligation and the amount for which it was issued by the taxpayer shall be deemed to be a capital loss of the taxpayer for the taxation year from the disposition of a capital property, to the extent that the amount determined under paragraph 39(3)(a) or 39(3)(b) would not, if section 3 were read in the manner described in paragraph 39(1)(a) and this Act were read without reference to subsections 80(12) and 80(13), be included or be deductible, as the case may be, in computing the taxpayer’s income for the year or any other taxation year.",
        formula=excess(var("purchasePrice"), greater(var("principalAmount"), var("issuedAmount"))),
    ),
    rule(
        "ITA-39-4", "39(4)", "39", "definition", ACT,
        "Except as provided in s. 39(5), where a Canadian security (ITA-39-6) has been disposed of by a taxpayer in a taxation year and the taxpayer so elects in prescribed form (prescribed form is a named gap: the Regulations) in the taxpayer's return of income under Part I for that year, (a) every Canadian security owned by the taxpayer in that year or any subsequent year is deemed to have been a capital property owned by the taxpayer in those years, and (b) every disposition by the taxpayer of any such Canadian security is deemed to be a disposition of a capital property. A deeming by election, carried as a definition by the pilot convention (golden case G3).",
        conditions=[
            "a Canadian security has been disposed of by the taxpayer in the year",
            "the taxpayer elects in prescribed form in the return of income for the year",
        ],
        overrides=[
            edge("subjectTo", "39(5)",
                 "Except as provided in subsection 39(5)",
                 "the s. 39(5) exception for traders, dealers, financial institutions and the other listed persons; s. 39(5) is encoded at ITA-39-5."),
            edge("deeming", "every Canadian security owned by the taxpayer in the year of the election or a subsequent year",
                 "every Canadian security owned by the taxpayer in that year or any subsequent taxation year shall be deemed to have been a capital property owned by the taxpayer in those years",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "every disposition by the taxpayer of a Canadian security",
                 "every disposition by the taxpayer of any such Canadian security shall be deemed to be a disposition by the taxpayer of a capital property",
                 "para. (b) deeming; the target is a subject matter."),
        ],
        quote="Except as provided in subsection 39(5), where a Canadian security has been disposed of by a taxpayer in a taxation year and the taxpayer so elects in prescribed form in the taxpayer’s return of income under this Part for that year,",
        def_links=["ITA-39-6"],
    ),
    rule(
        "ITA-39-4.1", "39(4.1)", "39", "definition", ACT,
        "For the purpose of determining the income of a taxpayer who is a member of a partnership, ss. 39(4) and (5) apply as if (a) every Canadian security (ITA-39-6) owned by the partnership were owned by the taxpayer, and (b) every Canadian security disposed of by the partnership in a fiscal period of the partnership were disposed of by the taxpayer at the end of that fiscal period. A read-as application rule carried as a definition by the pilot convention.",
        overrides=[
            edge("deeming", "a Canadian security owned by a partnership",
                 "apply as if (a) every Canadian security owned by the partnership were owned by the taxpayer",
                 "para. (a): partnership securities are read as the member's own; the target is a subject matter."),
            edge("deeming", "a Canadian security disposed of by a partnership",
                 "every Canadian security disposed of by the partnership in a fiscal period of the partnership were disposed of by the taxpayer at the end of that fiscal period",
                 "para. (b): partnership dispositions are read as the member's, at the end of the fiscal period."),
        ],
        quote="For the purpose of determining the income of a taxpayer who is a member of a partnership, subsections 39(4) and 39(5) apply as if (a) every Canadian security owned by the partnership were owned by the taxpayer; and (b) every Canadian security disposed of by the partnership in a fiscal period of the partnership were disposed of by the taxpayer at the end of that fiscal period.",
        def_links=["ITA-39-6"],
    ),
    rule(
        "ITA-39-5", "39(5)", "39", "definition", ACT,
        "An election under s. 39(4) does not apply to a disposition of a Canadian security (ITA-39-6) by a taxpayer (other than a mutual fund corporation or a mutual fund trust, ss. 132(6) and (6.2), named gaps) who at the time of the disposition is (a) a trader or dealer in securities, (b) a financial institution as defined in s. 142.2(1), (f) a corporation whose principal business is the lending of money or the purchasing of debt obligations or a combination thereof, or (g) a non-resident, or any combination thereof. Paras. (c) to (e) are repealed. Carried as a definition of the reach of s. 39(4) by the pilot convention for exception provisions.",
        conditions=[
            "the taxpayer is not a mutual fund corporation or a mutual fund trust",
            "at the time of the disposition the taxpayer is within one of paras. (a), (b), (f) or (g)",
        ],
        overrides=[
            edge("exception", "39(4)",
                 "An election under subsection 39(4) does not apply to a disposition of a Canadian security by a taxpayer",
                 "the exception sits on s. 39(5), whose text names s. 39(4); s. 39(4) carries the mirror subjectTo edge."),
        ],
        quote="An election under subsection 39(4) does not apply to a disposition of a Canadian security by a taxpayer (other than a mutual fund corporation or a mutual fund trust) who at the time of the disposition is",
        def_links=["ITA-39-6"],
    ),
    rule(
        "ITA-39-6", "39(6)", "39", "definition", ACT,
        "For the purposes of s. 39, “Canadian security” means a security (other than a prescribed security, a named gap: the Regulations) that is a share of the capital stock of a corporation resident in Canada, a unit of a mutual fund trust (s. 132(6.2), a named gap) or a bond, debenture, bill, note, mortgage, hypothecary claim or similar obligation issued by a person resident in Canada.",
        quote="For the purposes of this section, Canadian security means a security (other than a prescribed security) that is a share of the capital stock of a corporation resident in Canada, a unit of a mutual fund trust or a bond, debenture, bill, note, mortgage, hypothecary claim or similar obligation issued by a person resident in Canada.",
    ),
    rule(
        "ITA-39-7", "39(7)", "39", "definition", ACT,
        "The amount of any unused share-purchase tax credit of a taxpayer for a particular taxation year, to the extent that it was not deducted from the taxpayer's tax otherwise payable under Part I for the immediately preceding taxation year, is deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular year.",
        conditions=[
            "only to the extent the credit was not deducted from tax otherwise payable for the immediately preceding year",
        ],
        overrides=[
            edge("deeming", "a capital loss of the taxpayer from a disposition of property",
                 "shall be deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular taxation year",
                 "the deeming target is a subject matter."),
        ],
        quote="The amount of any unused share-purchase tax credit of a taxpayer for a particular taxation year, to the extent that it was not deducted from the taxpayer’s tax otherwise payable under this Part for the immediately preceding taxation year, shall be deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular taxation year.",
    ),
    rule(
        "ITA-39-8", "39(8)", "39", "definition", ACT,
        "The amount of any unused scientific research and experimental development tax credit of a taxpayer for a particular taxation year, to the extent that it was not deducted from the taxpayer's tax otherwise payable under Part I for the immediately preceding taxation year, is deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular year, except that where the taxpayer is an individual the capital loss is deemed to be 147% of that amount. Formula (the individual case): 147/100 of unusedCredit. For a corporation the deemed loss is the amount itself; that case states no formula and is carried in this statement only (golden case FP10).",
        conditions=[
            "only to the extent the credit was not deducted from tax otherwise payable for the immediately preceding year",
            "the 147% formula applies only where the taxpayer is an individual",
        ],
        overrides=[
            edge("deeming", "a capital loss of the taxpayer from a disposition of property",
                 "shall be deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular taxation year, except that where the taxpayer is an individual the capital loss shall be deemed to be 147% of that amount",
                 "the deeming target is a subject matter; the words carry both the general deeming and the individual 147% case."),
        ],
        quote="The amount of any unused scientific research and experimental development tax credit of a taxpayer for a particular taxation year, to the extent that it was not deducted from the taxpayer’s tax otherwise payable under this Part for the immediately preceding taxation year, shall be deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular taxation year, except that where the taxpayer is an individual the capital loss shall be deemed to be 147% of that amount.",
        formula=rate("147/100", var("unusedCredit")),
        amounts=[("individual_rate_percent", 147, 1)],
    ),
    rule(
        "ITA-39-9", "39(9)", "39", "definition", ACT,
        "In computing the business investment loss of a taxpayer who is an individual (other than a trust) for a taxation year from the disposition of a particular property, there is deducted an amount equal to the lesser of (a) the amount that would be the taxpayer's business investment loss for the year from the disposition of the particular property if para. 39(1)(c) were read without subpara. 39(1)(c)(viii) (bilBeforeDeduction), and (b) the amount, if any, by which the total of the grossed-up lifetime capital gains exemption deductions described in subparas. (b)(i), (i.1) and (i.2) — twice the s. 110.6, 110.61 or 110.62 deductions for the years described, 3/2 or reciprocal-fraction amounts for the transition years, and 4/3 amounts for years ending after 1989 and before February 28, 2000 (creditsGross, supplied as one total) — exceeds the total of the amounts deducted under para. 39(1)(c) by virtue of subpara. (viii) for preceding years and for other property in the year (priorDeductions). Formula: lesser(bilBeforeDeduction, excess(creditsGross, priorDeductions)). The read-as of “3/2” as “4/3” for the s. 14(1)(a)(v) portion is carried in this statement only.",
        conditions=[
            "the taxpayer is an individual other than a trust",
            "creditsGross is the total of the subpara. (b)(i), (i.1) and (i.2) amounts, each computed for its own period as the text states",
        ],
        quote="In computing the business investment loss of a taxpayer who is an individual (other than a trust) for a taxation year from the disposition of a particular property, there shall be deducted an amount equal to the lesser of (a) the amount that would be the taxpayer’s business investment loss for the year from the disposition of that particular property if paragraph 39(1)(c) were read without reference to subparagraph 39(1)(c)(viii), and (b) the amount, if any, by which the total of",
        formula=lesser(var("bilBeforeDeduction"),
                       excess(var("creditsGross"), var("priorDeductions"))),
        amounts=[("lifetime_deduction_multiple", 2, 1), ("transition_multiple_3_2", 3, 2), ("transition_multiple_4_3", 4, 3)],
    ),
    rule(
        "ITA-39-10", "39(10)", "39", "definition", ACT,
        "In computing the business investment loss of a trust for a taxation year from the disposition of a particular property, there is deducted an amount equal to the lesser of (a) the amount that would be the trust's business investment loss for the year from the disposition of the particular property if para. 39(1)(c) were read without subpara. 39(1)(c)(viii) (bilBeforeDeduction), and (b) the amount, if any, by which the total of the grossed-up amounts designated by the trust under s. 104(21.2) in respect of a beneficiary for preceding years, on the same 2x, 3/2 (or reciprocal-fraction) and 4/3 pattern as s. 39(9) (creditsGross, supplied as one total), exceeds the total of the amounts deducted by the trust under para. 39(1)(c) by virtue of subpara. (viii) for preceding years and for other property in the year (priorDeductions). Formula: lesser(bilBeforeDeduction, excess(creditsGross, priorDeductions)) — the same shape as s. 39(9). The read-as of “3/2” as “4/3” for the s. 14(1)(a)(v) portion is carried in this statement only.",
        conditions=[
            "the taxpayer is a trust",
            "creditsGross is the total of the subpara. (b)(i), (i.1) and (i.2) designated amounts, each computed for its own period as the text states",
        ],
        quote="In computing the business investment loss of a trust for a taxation year from the disposition of a particular property, there shall be deducted an amount equal to the lesser of (a) the amount that would be the trust’s business investment loss for the year from the disposition of that particular property if paragraph 39(1)(c) were read without reference to subparagraph 39(1)(c)(viii), and (b) the amount, if any, by which the total of",
        formula=lesser(var("bilBeforeDeduction"),
                       excess(var("creditsGross"), var("priorDeductions"))),
        amounts=[("lifetime_deduction_multiple", 2, 1), ("transition_multiple_3_2", 3, 2), ("transition_multiple_4_3", 4, 3)],
    ),
    rule(
        "ITA-39-11", "39(11)", "39", "definition", ACT,
        "Where an amount is received in a taxation year on account of a debt (the recovered amount) in respect of which a deduction for bad debts had been made under s. 20(4.2) in computing a taxpayer's income for a preceding year, the amount, if any, by which 1/2 of the recovered amount (recoveredAmount) exceeds the amount determined under para. 12(1)(i.1) in respect of the recovered amount (amt121) is deemed to be a taxable capital gain of the taxpayer from a disposition of capital property in the year. Formula: excess(1/2 of recoveredAmount, amt121).",
        conditions=[
            "a deduction for bad debts was made under s. 20(4.2) in respect of the debt for a preceding year",
            "an amount is received in the year on account of the debt",
        ],
        overrides=[
            edge("deeming", "a taxable capital gain of the taxpayer from a disposition of capital property",
                 "is deemed to be a taxable capital gain of the taxpayer from a disposition of capital property in the year",
                 "the deeming target is a subject matter."),
        ],
        quote="the amount, if any, by which 1/2 of the recovered amount exceeds the amount determined under paragraph 12(1)(i.1) in respect of the recovered amount is deemed to be a taxable capital gain of the taxpayer from a disposition of capital property in the year.",
        formula=excess(rate("1/2", var("recoveredAmount")), var("amt121")),
        amounts=[("fraction", 1, 2)],
    ),
    rule(
        "ITA-39-12", "39(12)", "39", "definition", ACT,
        "For the purpose of para. 39(1)(c), where (a) an amount was paid by a taxpayer in respect of a debt of a corporation under an arrangement under which the taxpayer guaranteed the debt, (b) the amount was paid to a person with whom the taxpayer was dealing at arm's length (s. 251, a named gap), and (c) the corporation was a small business corporation (s. 248(1), a named gap) at the time the debt was incurred and at any time in the 12 months before the time an amount first became payable by the taxpayer under the arrangement in respect of a debt of the corporation, that part of the amount that is owing to the taxpayer by the corporation is deemed to be a debt owing to the taxpayer by a small business corporation.",
        conditions=[
            "the amount was paid under a guarantee arrangement in respect of the corporation's debt",
            "it was paid to a person with whom the taxpayer dealt at arm's length",
            "the corporation was a small business corporation at the two times stated in para. (c)",
        ],
        overrides=[
            edge("deeming", "a debt owing to the taxpayer by a small business corporation",
                 "that part of the amount that is owing to the taxpayer by the corporation shall be deemed to be a debt owing to the taxpayer by a small business corporation",
                 "the deeming target is a subject matter."),
        ],
        quote="that part of the amount that is owing to the taxpayer by the corporation shall be deemed to be a debt owing to the taxpayer by a small business corporation.",
        amounts=[("lookback_months", 12, 1)],
    ),
    rule(
        "ITA-39-13", "39(13)", "39", "definition", ACT,
        "The total of all amounts paid by a taxpayer in a taxation year, each of which is (a) such part of any assistance described in subpara. 53(2)(k)(i) in respect of, or for the acquisition of, a capital property (other than depreciable property, s. 13(21), a named gap) by the taxpayer that was repaid by the taxpayer in the year, where the repayment is made after the disposition of the property and under an obligation to repay all or any part of the assistance, or (b) an amount repaid by the taxpayer in the year in respect of a capital property (other than depreciable property) acquired by the taxpayer that is repaid after its disposition and that would have been an amount described in subpara. 53(2)(s)(ii) had the repayment been made before the disposition, is deemed to be a capital loss of the taxpayer for the year from the disposition of property by the taxpayer in the year and, for the purpose of s. 110.6, that property is deemed to have been disposed of by the taxpayer in the year.",
        conditions=[
            "each amount is a repayment of assistance of one of the two kinds described, made after the disposition of the property",
        ],
        overrides=[
            edge("deeming", "a capital loss of the taxpayer from the disposition of property",
                 "shall be deemed to be a capital loss of the taxpayer for the year from the disposition of property by the taxpayer in the year",
                 "first deeming; the target is a subject matter."),
            edge("deeming", "the property, disposed of by the taxpayer in the year for the purpose of s. 110.6",
                 "for the purpose of section 110.6, that property shall be deemed to have been disposed of by the taxpayer in the year",
                 "second deeming; the target is a subject matter."),
        ],
        quote="shall be deemed to be a capital loss of the taxpayer for the year from the disposition of property by the taxpayer in the year and, for the purpose of section 110.6, that property shall be deemed to have been disposed of by the taxpayer in the year.",
    ),
]

DATA += [
    # =====================================================================
    # s. 39.1: exempt capital gains balance reductions
    # =====================================================================
    rule(
        "ITA-39.1-1ECGB", "39.1(1)", "39.1", "definition", ACT,
        "In s. 39.1, the “exempt capital gains balance” of an individual for a taxation year that ends before 2005 in respect of a flow-through entity (ITA-39.1-1FTE) is A - B - C - F, where A is (a) if the entity is a trust referred to in any of paras. (f) to (j) of the definition flow-through entity, the amount determined under para. 110.6(19)(c) in respect of the individual's interest or interests in it, and (b) in any other case, the lesser of (i) 4/3 of the total of the taxable capital gains that resulted from elections under s. 110.6(19) in respect of the individual's interests in or shares of the entity, and (ii) the amount that would be determined under subpara. (i) on the D - E designated-amount recomputation and reading the Act without s. 110.6(20) (aAmt, supplied as one amount; its own computation is in prose); B is the total of the amounts by which the individual's capital gains for preceding years from dispositions of interests in or shares of the entity were reduced under s. 39.1(2) (bAmt); C is the para. (a), (b) or (c) total of prior reductions under ss. 39.1(3), (4) and (repealed) (5), or (6), grossed up by the period fractions the text states (cAmt, supplied as one amount); and F is, for a trust described in paras. (g) to (j) of the definition, the total of amounts included before the year in the cost of a property under s. 107(2.2) or para. 144(7.1)(c) because of the balance, and nil in any other case (fAmt). Formula: excess(excess(excess(aAmt, bAmt), cAmt), fAmt). The text states the bare formula A - B - C - F with no floor words; the floor at nil rests on s. 257 (encoded at ITA-257 in ita-capital-gains-core), matching ITA-39.1-2 and ITA-39.1-4.",
        conditions=[
            "the taxation year ends before 2005",
            "A, C and F each take the branch the text assigns to the kind of flow-through entity",
        ],
        quote="exempt capital gains balance of an individual for a taxation year that ends before 2005 in respect of a flow-through entity means the amount determined by the formula A - B - C - F where A is",
        formula=excess(excess(excess(var("aAmt"), var("bAmt")), var("cAmt")), var("fAmt")),
        def_links=["ITA-39.1-1FTE"],
    ),
    rule(
        "ITA-39.1-1FTE", "39.1(1)", "39.1", "definition", ACT,
        "In s. 39.1, “flow-through entity” means (a) an investment corporation, (b) a mortgage investment corporation, (c) a mutual fund corporation (s. 132(6), a named gap), (d) a mutual fund trust (s. 132(6.2), a named gap), (e) a partnership, (f) a related segregated fund trust for the purpose of s. 138.1, (g) a trust governed by an employees profit sharing plan, (h) a trust maintained primarily for the benefit of employees of a corporation or of two or more corporations that do not deal at arm's length with each other, where one of the main purposes of the trust is to hold interests in, or civil law rights in, shares of the corporation or corporations or of a corporation not dealing at arm's length with them, (i) a trust established exclusively for the benefit of persons each of whom was, when the trust was created, a person from whom the trust received property or a creditor of that person, where one of the main purposes of the trust is to secure payments to such a creditor, and (j) a trust all or substantially all of whose properties consist of shares of a corporation, established under an agreement between two or more shareholders, one of whose main purposes is to provide for the exercise of voting rights in respect of those shares.",
        quote="flow-through entity means (a) an investment corporation, (b) a mortgage investment corporation, (c) a mutual fund corporation, (d) a mutual fund trust, (e) a partnership,",
    ),
    rule(
        "ITA-39.1-2", "39.1(2)", "39.1", "definition", ACT,
        "Where at any time after February 22, 1994 an individual disposes of an interest in or a share of the capital stock of a flow-through entity (ITA-39.1-1FTE), the individual's capital gain, if any, otherwise determined for a taxation year from the disposition is reduced by such amount as the individual claims, not exceeding A - B - C, where A is the exempt capital gains balance (ITA-39.1-1ECGB) of the individual for the year in respect of the entity (ecgb), B is twice the amount claimed under s. 39.1(3) for the year in respect of the entity if the entity made a s. 104(21) designation in respect of the individual, twice the amount claimed under s. 39.1(4) if the entity is a partnership, and in any other case the amount claimed under s. 39.1(6) (bAmt, supplied as the B amount so determined), and C is the total of all reductions under this subsection in the individual's capital gains otherwise determined for the year from dispositions of other interests in or shares of the entity (cReductions). Formula (the cap): excess(excess(ecgb, bAmt), cReductions). The text states the bare formula A - B - C with no floor words; the floor at nil rests on s. 257 (encoded at ITA-257 in ita-capital-gains-core): the cap is an amount determined by an algebraic formula, and a reduction claim cannot exceed a nil cap. This is the same s. 257 convention the core block applies to ss. 39(1.1)(b), (c) and 40(2)(b).",
        conditions=[
            "the disposition is at a time after February 22, 1994",
            "the reduction is the amount the individual claims, not exceeding the formula amount",
        ],
        quote="the individual’s capital gain, if any, otherwise determined for a taxation year from the disposition shall be reduced by such amount as the individual claims, not exceeding the amount determined by the formula A - B - C where A is the exempt capital gains balance of the individual for the year in respect of the entity, B is",
        formula=excess(excess(var("ecgb"), var("bAmt")), var("cReductions")),
        def_links=["ITA-39.1-1ECGB", "ITA-39.1-1FTE"],
    ),
    rule(
        "ITA-39.1-3", "39.1(3)", "39.1", "definition", ACT,
        "The taxable capital gain otherwise determined under s. 104(21) of an individual for a taxation year as a result of a designation made under that subsection by a flow-through entity (ITA-39.1-1FTE) is reduced by such amount as the individual claims, not exceeding 1/2 of the individual's exempt capital gains balance (ITA-39.1-1ECGB) for the year in respect of the entity. Formula (the cap amount): 1/2 of ecgb.",
        conditions=[
            "the taxable capital gain results from a designation under s. 104(21) by a flow-through entity",
            "the reduction is the amount the individual claims, not exceeding the cap",
        ],
        quote="The taxable capital gain otherwise determined under subsection 104(21) of an individual for a taxation year as a result of a designation made under that subsection by a flow-through entity shall be reduced by such amount as the individual claims, not exceeding 1/2 of the individual’s exempt capital gains balance for the year in respect of the entity.",
        formula=rate("1/2", var("ecgb")),
        amounts=[("fraction", 1, 2)],
        def_links=["ITA-39.1-1ECGB", "ITA-39.1-1FTE"],
    ),
    rule(
        "ITA-39.1-4", "39.1(4)", "39.1", "definition", ACT,
        "An individual's share otherwise determined for a taxation year of a taxable capital gain of a partnership from the disposition of a property (other than property acquired by the partnership after February 22, 1994 in a transfer to which s. 97(2) applied) for its fiscal period that ends after February 22, 1994 and in the year is reduced by such amount as the individual claims, not exceeding A - B, where A is 1/2 of the individual's exempt capital gains balance (ITA-39.1-1ECGB) for the year in respect of the partnership (ecgb), and B is the total of amounts claimed by the individual under this subsection in respect of other taxable capital gains of the partnership for that fiscal period (priorClaims). Formula (the cap): excess(1/2 of ecgb, priorClaims). The text states the bare formula A - B with no floor words; the floor at nil rests on s. 257 (encoded at ITA-257 in ita-capital-gains-core), as on ITA-39.1-2: the cap is an amount determined by an algebraic formula, and a claim cannot exceed a nil cap.",
        conditions=[
            "the property was not acquired by the partnership after February 22, 1994 in a transfer to which s. 97(2) applied",
            "the partnership's fiscal period ends after February 22, 1994 and in the year",
            "the reduction is the amount the individual claims, not exceeding the formula amount",
        ],
        quote="shall be reduced by such amount as the individual claims, not exceeding the amount determined by the formula A - B where A is 1/2 of the individual’s exempt capital gains balance for the year in respect of the partnership, and B is the total of amounts claimed by the individual under this subsection in respect of other taxable capital gains of the partnership for that fiscal period.",
        formula=excess(rate("1/2", var("ecgb")), var("priorClaims")),
        amounts=[("fraction", 1, 2)],
        def_links=["ITA-39.1-1ECGB"],
    ),
    rule(
        "ITA-39.1-6", "39.1(6)", "39.1", "definition", ACT,
        "The total capital gains otherwise determined under s. 130.1(4) or 131(1), ss. 138.1(3) and (4) or s. 144(4), as the case may be, of an individual for a taxation year as a result of one or more elections, allocations or designations made after February 22, 1994 by a flow-through entity (ITA-39.1-1FTE) are reduced by such amount as the individual claims, not exceeding the individual's exempt capital gains balance (ITA-39.1-1ECGB) for the year in respect of the entity.",
        conditions=[
            "the gains result from elections, allocations or designations made after February 22, 1994 by a flow-through entity",
            "the reduction is the amount the individual claims, not exceeding the balance",
        ],
        quote="The total capital gains otherwise determined under subsection 130.1(4) or 131(1), subsections 138.1(3) and 138.1(4) or subsection 144(4), as the case may be, of an individual for a taxation year as a result of one or more elections, allocations or designations made after February 22, 1994 by a flow-through entity shall be reduced by such amount as the individual claims, not exceeding the individual’s exempt capital gains balance for the year in respect of the entity.",
        def_links=["ITA-39.1-1ECGB", "ITA-39.1-1FTE"],
    ),
    rule(
        "ITA-39.1-7", "39.1(7)", "39.1", "definition", ACT,
        "Notwithstanding s. 39.1(1), where at any time an individual ceases to be a member or shareholder of, or a beneficiary under, a flow-through entity (ITA-39.1-1FTE), the exempt capital gains balance (ITA-39.1-1ECGB) of the individual in respect of the entity for each taxation year that begins after that time is deemed to be nil.",
        conditions=[
            "the individual ceases to be a member, shareholder or beneficiary of the entity",
        ],
        overrides=[
            edge("notwithstanding", "39.1(1)",
                 "Notwithstanding subsection 39.1(1)",
                 "the nil balance displaces the s. 39.1(1) definition for years beginning after the cessation."),
            edge("deeming", "the exempt capital gains balance of the individual in respect of the entity",
                 "the exempt capital gains balance of the individual in respect of the entity for each taxation year that begins after that time is deemed to be nil",
                 "the deeming target is a subject matter (the balance)."),
        ],
        quote="Notwithstanding subsection 39.1(1), where at any time an individual ceases to be a member or shareholder of, or a beneficiary under, a flow-through entity, the exempt capital gains balance of the individual in respect of the entity for each taxation year that begins after that time is deemed to be nil.",
        def_links=["ITA-39.1-1ECGB", "ITA-39.1-1FTE"],
    ),
]

DATA += [
    # =====================================================================
    # s. 40(1.01), (1.2)-(1.4): non-qualifying security gifts, reserves
    # =====================================================================
    rule(
        "ITA-40-1.01", "40(1.01)", "40", "definition", ACT,
        "A taxpayer's gain for a particular taxation year from a disposition of a non-qualifying security of the taxpayer (as defined in s. 118.1(18); qualified donee, s. 149.1(1), and excepted gift, s. 118.1(19), are named gaps) that is the making of a gift (other than an excepted gift) to a qualified donee is the amount, if any, by which (a) where the disposition occurred in the particular year, the gain-base amount (gainBase: proceeds minus the total of adjusted cost base immediately before the disposition and outlays for the disposition), or (b) where the disposition occurred in the 60-month period ending at the beginning of the particular year, the amount deducted under para. (c) in computing the gain for the preceding year from the disposition (gainBase in that branch), exceeds (c) the amount the taxpayer claims in prescribed form filed with the return for the particular year, not exceeding the eligible amount of the gift (claimAmount), where the taxpayer is not deemed by s. 118.1(13) to have made a gift of property before the end of the particular year as a consequence of a disposition of the security by the donee or of the security ceasing to be a non-qualifying security before the end of the year. Formula: excess(gainBase, claimAmount); gainBase is supplied as the para. (a) or (b) amount, whose own computation repeats the s. 40(1)(a)(i) shape and is carried in this statement.",
        conditions=[
            "the disposition is the making of a gift, other than an excepted gift, of a non-qualifying security to a qualified donee",
            "the claim is made in prescribed form filed with the return for the particular year and does not exceed the eligible amount of the gift",
            "the taxpayer is not deemed by s. 118.1(13) to have made a gift before the end of the particular year in the circumstances stated",
        ],
        quote="A taxpayer’s gain for a particular taxation year from a disposition of a non-qualifying security of the taxpayer (as defined in subsection 118.1(18)) that is the making of a gift (other than an excepted gift, within the meaning assigned by subsection 118.1(19)) to a qualified donee (as defined in subsection 149.1(1)) is the amount, if any, by which",
        formula=excess(var("gainBase"), var("claimAmount")),
        amounts=[("lookback_months", 60, 1)],
    ),
    rule(
        "ITA-40-1.2", "40(1.2)", "40", "definition", ACT,
        "In computing the amount a taxpayer may claim under subpara. 40(1)(a)(iii) on a disposition of shares of the capital stock of a corporation resident in Canada to another corporation, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the conditions in s. 84.1(2.31) or (2.32) are satisfied in respect of the disposition. A read-as substitution in the reserve ceiling, carried as a definition and as an exception edge on the rewriting provision, following the core block's s. 40(1.1) convention.",
        conditions=[
            "the disposition is of shares of a corporation resident in Canada to another corporation",
            "the conditions in s. 84.1(2.31) or (2.32) are satisfied in respect of the disposition",
        ],
        overrides=[
            edge("exception", "40(1)(a)(iii)",
                 "that subparagraph is to be read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively",
                 "the read-as substitution; subpara. 40(1)(a)(iii) is encoded in ita-capital-gains-core, not in this slice."),
        ],
        quote="In computing the amount that a taxpayer may claim under subparagraph (1)(a)(iii) on a disposition of shares of the capital stock of a corporation resident in Canada to another corporation, that subparagraph is to be read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the conditions set out in subsection 84.1(2.31) or (2.32) are satisfied in respect of the disposition.",
        amounts=[("reserve_fraction_num", 1, 10), ("reserve_years", 9, 1)],
    ),
    rule(
        "ITA-40-1.3", "40(1.3)", "40", "definition", ACT,
        "In computing the amount a taxpayer may claim under subpara. 40(1)(a)(iii) in computing the gain from the disposition of a share of the capital stock of a corporation, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the shares were disposed of by the taxpayer under a qualifying business transfer (s. 248(1), a named gap). A read-as substitution, carried as in ITA-40-1.2.",
        conditions=[
            "the shares were disposed of under a qualifying business transfer",
        ],
        overrides=[
            edge("exception", "40(1)(a)(iii)",
                 "that subparagraph is to be read as if the references in that subparagraph to “1/5” and “4” were references to “1/10” and “9” respectively",
                 "the read-as substitution; subpara. 40(1)(a)(iii) is encoded in ita-capital-gains-core, not in this slice."),
        ],
        quote="In computing the amount that a taxpayer may claim under subparagraph (1)(a)(iii) in computing the taxpayer’s gain from the disposition of a share of the capital stock of a corporation, that subparagraph is to be read as if the references in that subparagraph to “1/5” and “4” were references to “1/10” and “9” respectively, if the shares were disposed of by the taxpayer under a qualifying business transfer.",
        amounts=[("reserve_fraction_num", 1, 10), ("reserve_years", 9, 1)],
    ),
    rule(
        "ITA-40-1.4", "40(1.4)", "40", "definition", ACT,
        "In computing the amount a taxpayer may claim under subpara. 40(1)(a)(iii) in computing the gain from the disposition of a share of the capital stock of a corporation, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the shares were disposed of by the taxpayer under a qualifying cooperative conversion (s. 248(1), a named gap). A read-as substitution, carried as in ITA-40-1.2.",
        conditions=[
            "the shares were disposed of under a qualifying cooperative conversion",
        ],
        overrides=[
            edge("exception", "40(1)(a)(iii)",
                 "that subparagraph is to be read as if the references in that subparagraph to “1/5” and “4” were references to “1/10” and “9” respectively",
                 "the read-as substitution; subpara. 40(1)(a)(iii) is encoded in ita-capital-gains-core, not in this slice."),
        ],
        quote="In computing the amount that a taxpayer may claim under subparagraph (1)(a)(iii) in computing the taxpayer’s gain from the disposition of a share of the capital stock of a corporation, that subparagraph is to be read as if the references in that subparagraph to “1/5” and “4” were references to “1/10” and “9” respectively, if the shares were disposed of by the taxpayer under a qualifying cooperative conversion.",
        amounts=[("reserve_fraction_num", 1, 10), ("reserve_years", 9, 1)],
    ),
    # =====================================================================
    # s. 40(2)(d), (e.1), (e.2), (e.3), (f), (h), (i)
    # =====================================================================
    rule(
        "ITA-40-2D", "40(2)(d)", "40", "definition", ACT,
        "Notwithstanding s. 40(1), where the taxpayer is a corporation, its loss for a taxation year from the disposition of a bond or debenture is its loss therefrom for the year otherwise determined, less the total of such amounts received by it as, on account or in lieu of payment of, or in satisfaction of interest thereon as were, by virtue of para. 81(1)(m), not included in computing its income.",
        conditions=[
            "the taxpayer is a corporation",
            "the property disposed of is a bond or debenture",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "Notwithstanding subsection 40(1)",
                 "the s. 40(2) chapeau; para. (d) displaces the loss otherwise computed under s. 40(1), which is encoded in ita-capital-gains-core, not in this slice."),
        ],
        quote="where the taxpayer is a corporation, its loss for a taxation year from the disposition of a bond or debenture is its loss therefrom for the year otherwise determined, less the total of such amounts received by it as, on account or in lieu of payment of, or in satisfaction of interest thereon as were, by virtue of paragraph 81(1)(m), not included in computing its income",
    ),
    rule(
        "ITA-40-2E1", "40(2)(e.1)", "40", "definition", ACT,
        "Notwithstanding s. 40(1), a particular taxpayer's loss, if any, from the disposition at any time to a particular person or partnership of an obligation that was, immediately after that time, payable by another person or partnership to the particular person or partnership is nil if the particular taxpayer, the particular person or partnership and the other person or partnership are related to each other (related persons, s. 251(2)-(6), a named gap) at that time, or would be related at that time if para. 80(2)(j) applied for the purpose of this paragraph. The foreign-affiliate surplus carve-out for obligations that are or would be excluded property (s. 95(1), a named gap) is a condition of the paragraph, recorded below.",
        conditions=[
            "the obligation is not, for the foreign affiliate surplus computations described, an obligation that is or would be excluded property of the particular taxpayer",
            "the three persons or partnerships are related to each other at that time, applying para. 80(2)(j) as the paragraph directs",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "Notwithstanding subsection 40(1)",
                 "the s. 40(2) chapeau; para. (e.1) makes the loss nil in the stated case."),
        ],
        quote="a particular taxpayer’s loss, if any, from the disposition at any time to a particular person or partnership of an obligation",
    ),
    rule(
        "ITA-40-2E2", "40(2)(e.2)", "40", "definition", ACT,
        "Notwithstanding s. 40(1) and subject to para. (e.3), a taxpayer's loss on the settlement or extinguishment of a particular commercial obligation (s. 80(1), a named gap) issued by a person or partnership and payable to the taxpayer is deemed to be A x (B - C)/B if any part of the consideration given for the settlement or extinguishment consists of one or more other commercial obligations issued by the person or partnership to the taxpayer, where A is the amount, if any, that would be the taxpayer's loss from the disposition of the particular obligation if the Act were read without this paragraph (lossBase), B is the total fair market value of all the consideration given, and C is the total fair market value of the other obligations. Formula: lossBase x bcRatio, where bcRatio is (B - C)/B supplied as one exact amount (the expression type has no division by a variable), as the core block supplies prFraction.",
        conditions=[
            "part of the consideration for the settlement or extinguishment consists of other commercial obligations issued to the taxpayer",
            "subject to para. (e.3) (ITA-40-2E3)",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "Notwithstanding subsection 40(1)",
                 "the s. 40(2) chapeau; para. (e.2) deems the loss to be the formula amount."),
            edge("subjectTo", "40(2)(e.3)",
                 "subject to paragraph (e.3)",
                 "para. (e.3) takes the excluded-property case out of para. (e.2) for the surplus computations."),
            edge("deeming", "the taxpayer's loss on the settlement or extinguishment of the particular commercial obligation",
                 "a taxpayer’s loss on the settlement or extinguishment of a particular commercial obligation (in this paragraph having the meaning assigned by subsection 80(1)) issued by a person or partnership and payable to the taxpayer is deemed to be the amount determined by the following formula",
                 "the deeming target is a subject matter."),
        ],
        quote="subject to paragraph (e.3), a taxpayer’s loss on the settlement or extinguishment of a particular commercial obligation (in this paragraph having the meaning assigned by subsection 80(1)) issued by a person or partnership and payable to the taxpayer is deemed to be the amount determined by the following formula if any part of the consideration given by the person or partnership for the settlement or extinguishment of the particular obligation consists of one or more other commercial obligations issued by the person or partnership to the taxpayer: A × (B - C)/B where A is the amount, if any, that would be the taxpayer’s loss from the disposition of the particular obligation if this Act were read without reference to this paragraph, B is the total fair market value of all the consideration given by the person or partnership for the settlement or extinguishment of the particular obligation, and C is the total fair market value of the other obligations",
        formula=mul(var("lossBase"), var("bcRatio")),
    ),
    rule(
        "ITA-40-2E3", "40(2)(e.3)", "40", "definition", ACT,
        "Para. 40(2)(e.2) does not apply, for the purposes of computing the exempt surplus or exempt deficit and taxable surplus or taxable deficit of the taxpayer in respect of another taxpayer, where the taxpayer or, if the taxpayer is a partnership, a member of the taxpayer is a foreign affiliate (s. 95(1), a named gap) of the other taxpayer, to the particular commercial obligation (s. 80(1), a named gap) if it is, or would be if the taxpayer were a foreign affiliate of the other taxpayer, excluded property (s. 95(1), a named gap) of the taxpayer. Carried as a definition of the reach of para. (e.2) by the pilot convention for exception provisions.",
        conditions=[
            "the computation is of the taxpayer's exempt or taxable surplus or deficit in respect of another taxpayer",
            "the taxpayer (or a member, if a partnership) is a foreign affiliate of the other taxpayer",
            "the obligation is or would be excluded property of the taxpayer",
        ],
        overrides=[
            edge("exception", "40(2)(e.2)",
                 "paragraph (e.2) does not apply, for the purposes of computing the exempt surplus or exempt deficit and taxable surplus or taxable deficit of the taxpayer in respect of another taxpayer",
                 "the exception sits on para. (e.3), whose text names para. (e.2)."),
        ],
        quote="paragraph (e.2) does not apply, for the purposes of computing the exempt surplus or exempt deficit and taxable surplus or taxable deficit of the taxpayer in respect of another taxpayer, where the taxpayer or, if the taxpayer is a partnership, a member of the taxpayer is a foreign affiliate of the other taxpayer, to the particular commercial obligation if the particular commercial obligation is, or would be, if the taxpayer were a foreign affiliate of the other taxpayer, excluded property (within the meaning assigned by subsection 95(1)) of the taxpayer",
    ),
    rule(
        "ITA-40-2F", "40(2)(f)", "40", "definition", ACT,
        "Notwithstanding s. 40(1), a taxpayer's gain or loss from the disposition of (i) a chance to win a prize or bet, or (ii) a right to receive an amount as a prize or as winnings on a bet, in connection with a lottery scheme or a pool system of betting referred to in s. 205 of the Criminal Code, is nil.",
        conditions=[
            "the property is a chance or right of one of the two kinds described",
            "it is in connection with a lottery scheme or pool system of betting referred to in s. 205 of the Criminal Code",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "Notwithstanding subsection 40(1)",
                 "the s. 40(2) chapeau; para. (f) makes the gain or loss nil."),
        ],
        quote="a taxpayer’s gain or loss from the disposition of (i) a chance to win a prize or bet, or (ii) a right to receive an amount as a prize or as winnings on a bet, in connection with a lottery scheme or a pool system of betting referred to in section 205 of the Criminal Code is nil",
    ),
    rule(
        "ITA-40-2H", "40(2)(h)", "40", "definition", ACT,
        "Notwithstanding s. 40(1), where the taxpayer is a corporation, its loss otherwise determined from the disposition at any time in a taxation year of shares of the capital stock of a corporation (the controlled corporation) that was controlled, directly or indirectly in any manner whatever, by it at any time in the year, is its loss therefrom otherwise determined less the amount, if any, by which (i) all amounts added under para. 53(1)(f.1) to the cost to a corporation (other than the controlled corporation) of property disposed of to that corporation by the controlled corporation, that were added during the period the controlled corporation was controlled by the taxpayer and that can reasonably be attributed to losses on the property that accrued during that period, exceeds (ii) all amounts by which losses have been reduced by this paragraph in respect of dispositions before that time of shares of the controlled corporation.",
        conditions=[
            "the taxpayer is a corporation",
            "the controlled corporation was controlled by the taxpayer at any time in the year",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "Notwithstanding subsection 40(1)",
                 "the s. 40(2) chapeau; para. (h) reduces the loss otherwise computed under s. 40(1)."),
        ],
        quote="where the taxpayer is a corporation, its loss otherwise determined from the disposition at any time in a taxation year of shares of the capital stock of a corporation (in this paragraph referred to as the “controlled corporation”) that was controlled, directly or indirectly in any manner whatever, by it at any time in the year, is its loss therefrom otherwise determined less the amount, if any, by which",
    ),
    rule(
        "ITA-40-2I", "40(2)(i)", "40", "definition", ACT,
        "Notwithstanding s. 40(1), where at a particular time a taxpayer has disposed of a share of the capital stock of a corporation that was at any time a prescribed venture capital corporation or a prescribed labour-sponsored venture capital corporation, or a share of a taxable Canadian corporation (“taxable Canadian corporation”, s. 248(1), a named gap) that was held in a prescribed stock savings plan, or of a property substituted for such a share, the taxpayer's loss from the disposition is deemed to be the amount, if any, by which (i) the loss otherwise determined (lossOtherwise) exceeds (ii) the amount, if any, by which (A) the amount of prescribed assistance that the taxpayer (or a person with whom the taxpayer was not dealing at arm's length, s. 251, a named gap) received or is entitled to receive in respect of the share (assistance) exceeds (B) the total of all amounts determined under subpara. 40(2)(i)(i) (priorAmounts) in respect of any disposition of the share or of the substituted property before the particular time by the taxpayer or by a person not dealing at arm's length with the taxpayer. Formula: excess(lossOtherwise, excess(assistance, priorAmounts)).",
        conditions=[
            "the share is one of the prescribed-corporation or prescribed-plan shares described, or a property substituted for one",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "Notwithstanding subsection 40(1)",
                 "the s. 40(2) chapeau; para. (i) deems the loss to be the stated excess."),
            edge("deeming", "the taxpayer's loss from the disposition of the share",
                 "the taxpayer’s loss from the disposition thereof shall be deemed to be the amount, if any, by which",
                 "the deeming target is a subject matter."),
        ],
        formula=excess(var("lossOtherwise"), excess(var("assistance"), var("priorAmounts"))),
        quote="the taxpayer’s loss from the disposition thereof shall be deemed to be the amount, if any, by which (i) the loss otherwise determined exceeds (ii) the amount, if any, by which (A) the amount of prescribed assistance that the taxpayer (or a person with whom the taxpayer was not dealing at arm’s length) received or is entitled to receive in respect of the share exceeds (B) the total of all amounts determined under subparagraph 40(2)(i)(i) in respect of any disposition of the share or of the property substituted for the share before the particular time by the taxpayer or by a person with whom the taxpayer was not dealing at arm’s length.",
    ),
    # =====================================================================
    # s. 40(3) on: negative ACB, partners, suspended losses, principal
    # residence mechanics, foreign currency debt, Class 14.1
    # =====================================================================
    rule(
        "ITA-40-3", "40(3)", "40", "definition", ACT,
        "Where (a) the total of all amounts required by s. 53(2) (except para. 53(2)(c)) to be deducted in computing the adjusted cost base to a taxpayer of any property at any time in a taxation year (deductions532) exceeds (b) the total of (i) the cost to the taxpayer of the property determined for the purpose of computing its adjusted cost base at that time (cost) and (ii) all amounts required by s. 53(1) to be added to the cost in computing the adjusted cost base at that time (additions531), then (c) subject to para. 93(1)(b), the amount of the excess is deemed to be a gain of the taxpayer for the year from a disposition at that time of the property, (d) for the purposes of s. 93 and ss. 116(6) and (6.1) the property is deemed to have been disposed of at that time, and (e) for the purposes of s. 2(3) and ss. 110.6 and 150 the property is deemed to have been disposed of in the year. Formula (the para. (c) excess): excess(deductions532, cost + additions531). The floor is in the provision's own gating words: the rules in paras. (c) to (e) apply only where the para. (a) total exceeds the para. (b) total, and the amount deemed is “the amount of the excess”. S. 53 itself is not encoded in any slice yet; the totals are supplied.",
        conditions=[
            "the s. 53(2) deductions (other than under para. 53(2)(c)) exceed the cost plus the s. 53(1) additions",
            "para. (c) is subject to para. 93(1)(b)",
        ],
        overrides=[
            edge("subjectTo", "93(1)(b)",
                 "subject to paragraph 93(1)(b)",
                 "s. 93 is not encoded in this block."),
            edge("deeming", "a gain of the taxpayer from a disposition of the property",
                 "the amount of the excess is deemed to be a gain of the taxpayer for the year from a disposition at that time of the property",
                 "para. (c) deeming; the target is a subject matter."),
            edge("deeming", "a disposition of the property by the taxpayer at that time, for the purposes of s. 93 and ss. 116(6) and (6.1)",
                 "the property is deemed to have been disposed of by the taxpayer at that time",
                 "para. (d) deeming; the target is a subject matter."),
            edge("deeming", "a disposition of the property by the taxpayer in the year, for the purposes of s. 2(3) and ss. 110.6 and 150",
                 "the property is deemed to have been disposed of by the taxpayer in the year",
                 "para. (e) deeming; the target is a subject matter."),
        ],
        quote="the total of all amounts required by subsection 53(2) (except paragraph 53(2)(c)) to be deducted in computing the adjusted cost base to a taxpayer of any property at any time in a taxation year exceeds (b) the total of (i) the cost to the taxpayer of the property determined for the purpose of computing the adjusted cost base to the taxpayer of that property at that time, and (ii) all amounts required by subsection 53(1) to be added to the cost to the taxpayer of the property in computing the adjusted cost base to the taxpayer of that property at that time, the following rules apply: (c) subject to paragraph 93(1)(b), the amount of the excess is deemed to be a gain of the taxpayer for the year from a disposition at that time of the property",
        formula=excess(var("deductions532"), add(var("cost"), var("additions531"))),
    ),
    rule(
        "ITA-40-3.1", "40(3.1)", "40", "definition", ACT,
        "Where, at the end of a fiscal period of a partnership, a member of the partnership is a limited partner (ITA-40-3.14) of the partnership, or is a member who was a specified member (s. 248(1), a named gap) of the partnership at all times since becoming a member, except where the member's partnership interest was held on February 22, 1994 and is an excluded interest (ITA-40-3.15) at the end of the fiscal period, (a) the amount determined under s. 40(3.11) is deemed to be a gain from the disposition, at the end of the fiscal period, of the member's interest in the partnership, and (b) for the purposes of s. 2(3), s. 110.6, ss. 116(6) and (6.1) and s. 150, the interest is deemed to have been disposed of by the member at that time. S. 40(3.19) and (3.2) state when this subsection does not apply.",
        conditions=[
            "the member is a limited partner, or was a specified member at all times since becoming a member",
            "the February 22, 1994 excluded-interest exception does not apply",
        ],
        overrides=[
            edge("deeming", "a gain from the disposition of the member's interest in the partnership",
                 "the amount determined under subsection 40(3.11) is deemed to be a gain from the disposition, at the end of the fiscal period, of the member’s interest in the partnership",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "a disposition of the partnership interest by the member at the end of the fiscal period, for the purposes of s. 2(3), s. 110.6, ss. 116(6) and (6.1) and s. 150",
                 "the interest is deemed to have been disposed of by the member at that time",
                 "para. (b) deeming; the target is a subject matter."),
        ],
        quote="the amount determined under subsection 40(3.11) is deemed to be a gain from the disposition, at the end of the fiscal period, of the member’s interest in the partnership; and (b) for the purposes of subsection 2(3), section 110.6, subsections 116(6) and (6.1) and section 150, the interest is deemed to have been disposed of by the member at that time.",
        def_links=["ITA-40-3.11", "ITA-40-3.14", "ITA-40-3.15"],
    ),
    rule(
        "ITA-40-3.11", "40(3.11)", "40", "definition", ACT,
        "For the purpose of s. 40(3.1), the amount determined at any time in respect of a member's interest in a partnership is A - B, where A is the total of (a) all amounts required by s. 53(2) to be deducted in computing the adjusted cost base to the member of the interest at that time (deductions532) and (b) if the member is a member of a professional partnership (ITA-40-3.111) and that time is the end of the fiscal period, the amount referred to in subpara. 53(2)(c)(i) in respect of the member for that fiscal period (profAmt532); and B is the total of (a) the cost to the member of the interest determined for the purpose of computing its adjusted cost base at that time (cost), (b) all amounts required by s. 53(1) to be added to that cost (additions531), and (c) in the professional partnership case, the amount referred to in subpara. 53(1)(e)(i) for that fiscal period (profAmt531). Formula: excess(deductions532 + profAmt532, (cost + additions531) + profAmt531); the professional-partnership amounts are nil outside that case, and the text's bare A - B is floored here by the excess operation under s. 257 (encoded at ITA-257 in ita-capital-gains-core): the amount is determined by an algebraic formula, so where B exceeds A the amount that feeds the deemed gain of s. 40(3.1) is nil, not a negative amount.",
        conditions=[
            "the para. A(b) and B(c) professional-partnership amounts enter only for a member of a professional partnership at the end of the fiscal period",
        ],
        quote="the amount determined at any time under this subsection in respect of a member’s interest in a partnership is the amount determined by the formula A - B where A is the total of (a) all amounts required by subsection 53(2) to be deducted in computing the adjusted cost base to the member of the interest in the partnership at that time, and (b) if the member is a member of a professional partnership, and that time is the end of the fiscal period of the partnership, the amount referred to in subparagraph 53(2)(c)(i) in respect of the taxpayer for that fiscal period; and B is the total of",
        formula=excess(add(var("deductions532"), var("profAmt532")),
                       add(add(var("cost"), var("additions531")), var("profAmt531"))),
        def_links=["ITA-40-3.111"],
    ),
    rule(
        "ITA-40-3.111", "40(3.111)", "40", "definition", ACT,
        "In s. 40, “professional partnership” means a partnership through which one or more persons carry on the practice of a profession that is governed or regulated under a law of Canada or a province.",
        quote="In this section, professional partnership means a partnership through which one or more persons carry on the practice of a profession that is governed or regulated under a law of Canada or a province.",
    ),
    rule(
        "ITA-40-3.12", "40(3.12)", "40", "definition", ACT,
        "If a corporation, an individual (other than a trust) or a graduated rate estate (s. 248(1), a named gap) — each the taxpayer — is a member of a partnership at the end of a fiscal period of the partnership, the taxpayer is deemed to have a loss from the disposition at that time of the member's interest in the partnership equal to the amount the taxpayer elects in the taxpayer's return of income for the taxation year that includes that time (electedAmount), not exceeding the lesser of (a) the amount, if any, by which the total of amounts deemed by s. 40(3.1) to be gains of the taxpayer from dispositions of the interest before that time (priorGains31) exceeds the total of amounts deemed by this subsection to be losses of the taxpayer from dispositions of the interest before that time (priorLosses312), and (b) the adjusted cost base to the taxpayer of the interest at that time (acbInterest). Formula (the cap): lesser(electedAmount, lesser(excess(priorGains31, priorLosses312), acbInterest)).",
        conditions=[
            "the taxpayer is a corporation, an individual other than a trust, or a graduated rate estate",
            "the amount is elected in the return for the year that includes the end of the fiscal period",
        ],
        overrides=[
            edge("deeming", "a loss of the taxpayer from the disposition of the partnership interest",
                 "the taxpayer is deemed to have a loss from the disposition at that time of the member’s interest in the partnership equal to the amount that the taxpayer elects in the taxpayer’s return of income under this Part for the taxation year that includes that time, not exceeding the lesser of",
                 "the deeming target is a subject matter."),
        ],
        quote="the taxpayer is deemed to have a loss from the disposition at that time of the member’s interest in the partnership equal to the amount that the taxpayer elects in the taxpayer’s return of income under this Part for the taxation year that includes that time, not exceeding the lesser of (a) the amount, if any, by which (i) the total of all amounts each of which was an amount deemed by subsection 40(3.1) to be a gain of the taxpayer from a disposition of the interest before that time exceeds (ii) the total of all amounts each of which was an amount deemed by this subsection to be a loss of the taxpayer from a disposition of the interest before that time, and (b) the adjusted cost base to the taxpayer of the interest at that time.",
        formula=lesser(var("electedAmount"),
                       lesser(excess(var("priorGains31"), var("priorLosses312")),
                              var("acbInterest"))),
    ),
    rule(
        "ITA-40-3.13", "40(3.13)", "40", "definition", ACT,
        "For the purpose of applying s. 53 at any time to a member of a partnership who would be a member described in s. 40(3.1) if the fiscal period that includes that time ended at that time, where at any time after February 21, 1994 the member makes a contribution of capital to the partnership and (a) the partnership or a person or partnership with whom the partnership does not deal at arm's length (s. 251, a named gap) makes a loan to the member or to a person not dealing at arm's length with the member, or pays an amount as, on account of, in lieu of payment of or in satisfaction of a distribution of the member's share of partnership profits or capital, or (b) the member or a non-arm's length person becomes indebted to the partnership or to a non-arm's length person or partnership, and it is established, by subsequent events or otherwise, that the loan, payment or indebtedness was made or arose as part of a series of contributions and such loans, payments or other transactions, the contribution of capital is deemed not to have been made.",
        conditions=[
            "the contribution is made after February 21, 1994",
            "one of the loan, payment or indebtedness events in para. (a) or (b) occurs",
            "it is established the loan, payment or indebtedness was part of the series described",
        ],
        overrides=[
            edge("deeming", "a contribution of capital to the partnership by the member",
                 "the contribution of capital shall be deemed not to have been made",
                 "the deeming target is a subject matter (the contribution)."),
        ],
        quote="the contribution of capital shall be deemed not to have been made.",
    ),
    rule(
        "ITA-40-3.131", "40(3.131)", "40", "definition", ACT,
        "Where it can reasonably be considered that one of the main reasons a member of a partnership was not a specified member (s. 248(1), a named gap) of the partnership at all times since becoming a member is to avoid the application of s. 40(3.1) to the member's interest, the member is deemed for the purpose of that subsection to have been a specified member of the partnership at all times since becoming a member.",
        conditions=[
            "avoiding s. 40(3.1) can reasonably be considered one of the main reasons for the non-specified-member status",
        ],
        overrides=[
            edge("deeming", "specified-member status of the member at all times since becoming a member",
                 "the member is deemed for the purpose of that subsection to have been a specified member of the partnership at all times since becoming a member of the partnership",
                 "the deeming target is a subject matter (the member's status)."),
        ],
        quote="Where it can reasonably be considered that one of the main reasons that a member of a partnership was not a specified member of the partnership at all times since becoming a member of the partnership is to avoid the application of subsection 40(3.1) to the member’s interest in the partnership, the member is deemed for the purpose of that subsection to have been a specified member of the partnership at all times since becoming a member of the partnership.",
    ),
    rule(
        "ITA-40-3.14", "40(3.14)", "40", "definition", ACT,
        "For the purpose of s. 40(3.1), a member of a partnership at a particular time is a “limited partner” of the partnership at that time if, at that time or within 3 years after that time, (a) by operation of any law governing the partnership arrangement, the liability of the member as a member is limited (except by operation of a statute of Canada or a province that limits the member's liability only for debts, obligations and liabilities arising from negligent acts or omissions, misconduct or fault of another member or an employee, agent or representative in the course of the partnership business while it is a limited liability partnership); (b) the member or a person not dealing at arm's length (s. 251, a named gap) with the member is entitled, immediately or in the future and absolutely or contingently, to receive an amount or obtain a benefit that would be described in para. 96(2.2)(d) if that paragraph were read without subparas. 40(3.14)(b)(ii) and (vi); (c) one of the reasons for the existence of the member who owns the interest can reasonably be considered to be to limit the liability of any person in respect of the interest, and cannot reasonably be considered to be to permit any person with an interest in the member to carry on that person's business (other than an investment business) in the most effective manner; or (d) there is an agreement or other arrangement for the disposition of an interest in the partnership and one of the main reasons for it can reasonably be considered to be to attempt to avoid the application of this subsection to the member.",
        conditions=[
            "one of paras. (a) to (d) is met at the particular time or within 3 years after it",
        ],
        quote="For the purpose of subsection 40(3.1), a member of a partnership at a particular time is a limited partner of the partnership at that time if, at that time or within 3 years after that time,",
        amounts=[("lookahead_years", 3, 1)],
    ),
    rule(
        "ITA-40-3.15", "40(3.15)", "40", "definition", ACT,
        "For the purpose of s. 40(3.1), an “excluded interest” in a partnership at any time means an interest in a partnership that actively carries on a business (active business, s. 248(1), is a named gap) that was carried on by it throughout the period beginning February 22, 1994 and ending at that time, or that earns income from a property that was owned by it throughout that period, unless in that period there was a substantial contribution of capital to the partnership or a substantial increase in its indebtedness. What is not substantial is fixed by s. 40(3.16), and s. 40(3.17) deems the carrying-on in the cases it lists.",
        conditions=[
            "the business was carried on, or the property owned, throughout the period from February 22, 1994 to that time",
            "there was no substantial contribution of capital or substantial increase in indebtedness in that period",
        ],
        quote="For the purpose of subsection 40(3.1), an excluded interest in a partnership at any time means an interest in a partnership that actively carries on a business that was carried on by it throughout the period beginning February 22, 1994 and ending at that time, or that earns income from a property that was owned by it throughout that period, unless in that period there was a substantial contribution of capital to the partnership or a substantial increase in the indebtedness of the partnership.",
    ),
    rule(
        "ITA-40-3.16", "40(3.16)", "40", "definition", ACT,
        "For the purpose of s. 40(3.15), an amount is considered not to be substantial where (a) one of four branches: (i) it was raised under a written agreement entered into by the partnership before February 22, 1994 to issue an interest in the partnership and was expended on the expenditures contemplated by the agreement before 1995 (or before March 2, 1995 for the prescribed film productions described); (ii) it was raised under another written agreement entered into before February 22, 1994 and was expended on the expenditures contemplated by it on the same timing; (iii) it was used before 1995 (or March 2, 1995 for such a production) to make an expenditure required to be made under such an agreement; or (iv) it was used to repay a loan, debt or contribution of capital that had been received or incurred in respect of such an expenditure; (b) it was raised before 1995 under a prospectus, preliminary prospectus, offering memorandum or registration statement filed before February 22, 1994 with a public authority in Canada under Canadian or provincial securities legislation and, where required, accepted for filing, and expended before 1995 (or March 2, 1995 for such a film production) on the expenditures contemplated by the filed document; (c) it was raised before 1995 under an offering memorandum distributed as part of an offering where the memorandum completely or substantially completely described the securities and the terms, was distributed and solicitations made before February 22, 1994, the sale was substantially in accordance with it, and the funds are expended in accordance with it before 1995 (or March 2, 1995 for such a film production); or (d) it was used for an activity carried on by the partnership on February 22, 1994, but not for a significant expansion of the activity nor for the acquisition or production of a film production.",
        conditions=[
            "one of paras. (a) to (d) is met, with the dates the paragraph states",
        ],
        quote="For the purpose of subsection 40(3.15), an amount will be considered not to be substantial where",
        def_links=["ITA-40-3.15"],
    ),
    rule(
        "ITA-40-3.17", "40(3.17)", "40", "definition", ACT,
        "For the purpose of s. 40(3.15), a partnership in respect of which para. 40(3.16)(a), (b) or (c) applies is considered to have actively carried on the business, or earned income from the property, contemplated in the document referred to in that paragraph throughout the period beginning February 22, 1994 and ending on the earlier of the closing date, if any, stipulated in the document and January 1, 1995. A deeming carried in the text's own “shall be considered” form.",
        overrides=[
            edge("deeming", "the partnership's carrying on of the business or earning of income from the property throughout the stated period",
                 "a partnership in respect of which paragraph 40(3.16)(a), 40(3.16)(b) or 40(3.16)(c) applies shall be considered to have actively carried on the business, or earned income from the property, contemplated in the document referred to in that paragraph throughout the period beginning February 22, 1994 and ending on the earlier of the closing date, if any, stipulated in the document and January 1, 1995",
                 "the deeming target is a subject matter."),
        ],
        quote="For the purpose of subsection 40(3.15), a partnership in respect of which paragraph 40(3.16)(a), 40(3.16)(b) or 40(3.16)(c) applies shall be considered to have actively carried on the business, or earned income from the property, contemplated in the document referred to in that paragraph throughout the period beginning February 22, 1994 and ending on the earlier of the closing date, if any, stipulated in the document and January 1, 1995.",
        def_links=["ITA-40-3.15", "ITA-40-3.16"],
    ),
    rule(
        "ITA-40-3.18", "40(3.18)", "40", "definition", ACT,
        "For the purpose of s. 40(3.1), a member of a partnership who acquired an interest in the partnership after February 22, 1994 is deemed to have held the interest on February 22, 1994 where the member acquired it (a) in circumstances where para. 70(6)(d.1) applied, the member's spouse or common-law partner (ss. 248(1), 252, named gaps) held the interest on February 22, 1994 (or, for a trust member, the taxpayer by whose will the trust was created held it), and immediately before that person's death the interest was an excluded interest (ITA-40-3.15); (b) in circumstances where para. 70(9.2)(c) applied, the member's parent held the interest on February 22, 1994 and it was then, immediately before the parent's death, an excluded interest; (c) in circumstances where para. 70(9.3)(e) applied and the s. 70(9.3) trust or the taxpayer by whose will it was created held the interest on February 22, 1994 and it was an excluded interest immediately before the death of the spouse or common-law partner referred to in s. 70(9.3); or (d) before 1995 under a document referred to in subpara. 40(3.16)(a)(i) or para. 40(3.16)(b) or (c).",
        conditions=[
            "the interest was acquired after February 22, 1994",
            "one of the succession or document cases in paras. (a) to (d) is met",
        ],
        overrides=[
            edge("deeming", "the member's holding of the partnership interest on February 22, 1994",
                 "a member of a partnership who acquired an interest in the partnership after February 22, 1994 shall be deemed to have held the interest on February 22, 1994",
                 "the deeming target is a subject matter."),
        ],
        quote="For the purpose of subsection 40(3.1), a member of a partnership who acquired an interest in the partnership after February 22, 1994 shall be deemed to have held the interest on February 22, 1994 where the member acquired the interest",
        def_links=["ITA-40-3.15"],
    ),
    rule(
        "ITA-40-3.19", "40(3.19)", "40", "definition", ACT,
        "S. 40(3) does not apply in any case where s. 40(3.1) applies. Carried as a definition of the reach of s. 40(3) by the pilot convention for exception provisions.",
        overrides=[
            edge("exception", "40(3)",
                 "Subsection 40(3) does not apply in any case where subsection 40(3.1) applies",
                 "the non-application sits on s. 40(3.19), whose text names s. 40(3)."),
        ],
        quote="Subsection 40(3) does not apply in any case where subsection 40(3.1) applies.",
        def_links=["ITA-40-3", "ITA-40-3.1"],
    ),
    rule(
        "ITA-40-3.2", "40(3.2)", "40", "definition", ACT,
        "S. 40(3.1) does not apply in any case where para. 98(1)(c) or 98.1(1)(c) applies. Carried as a definition of the reach of s. 40(3.1) by the pilot convention for exception provisions.",
        overrides=[
            edge("exception", "40(3.1)",
                 "Subsection 40(3.1) does not apply in any case where paragraph 98(1)(c) or 98.1(1)(c) applies",
                 "the non-application sits on s. 40(3.2), whose text names s. 40(3.1); ss. 98 and 98.1 are not encoded."),
        ],
        quote="Subsection 40(3.1) does not apply in any case where paragraph 98(1)(c) or 98.1(1)(c) applies.",
        def_links=["ITA-40-3.1"],
    ),
    rule(
        "ITA-40-3.21", "40(3.21)", "40", "definition", ACT,
        "If, in respect of a taxation year, a taxpayer has made an election under s. 180.01(1), the amount deemed to be a capital gain under para. 180.01(2)(b) is deemed to be a gain from the disposition of property for the taxation year.",
        conditions=[
            "the taxpayer made an election under s. 180.01(1) in respect of the year",
        ],
        overrides=[
            edge("deeming", "a gain from the disposition of property for the taxation year",
                 "the amount deemed to be a capital gain under paragraph 180.01(2)(b) is deemed to be a gain from the disposition of property for the taxation year",
                 "the deeming target is a subject matter."),
        ],
        quote="If, in respect of a taxation year, a taxpayer has made an election under subsection 180.01(1), the amount deemed to be a capital gain under paragraph 180.01(2)(b) is deemed to be a gain from the disposition of property for the taxation year.",
    ),
    rule(
        "ITA-40-3.3", "40(3.3)", "40", "definition", ACT,
        "Application gate, carried as a definition of the reach of s. 40(3.4) (the pilot convention for gates; the strain is recorded here): s. 40(3.4) applies when (a) a corporation, trust or partnership (the transferor) disposes of a particular capital property — other than depreciable property (s. 13(21), a named gap) of a prescribed class and other than, for the purposes of computing the exempt surplus or exempt deficit, hybrid surplus or hybrid deficit, and taxable surplus or taxable deficit of a foreign affiliate of a taxpayer, in respect of the taxpayer, where the transferor is the affiliate or is a partnership of which the affiliate is a member, property that is, or would be, if the transferor were a foreign affiliate of the taxpayer, excluded property (s. 95(1), a named gap) of the transferor — otherwise than in a disposition described in any of paras. (c) to (g) of the definition superficial loss in s. 54 (encoded in ita-capital-gains-core); (b) during the period that begins 30 days before and ends 30 days after the disposition, the transferor or a person affiliated with the transferor (affiliated persons, s. 251.1, a named gap) acquires a property (the substituted property) that is, or is identical to, the particular property; and (c) at the end of the period, the transferor or an affiliated person owns the substituted property.",
        conditions=[
            "the disposition is not one described in paras. (c) to (g) of the superficial loss definition",
            "the substituted property is acquired in the 61-day window from 30 days before to 30 days after the disposition",
            "the substituted property is owned at the end of that window",
        ],
        overrides=[
            edge("subjectTo", "40(3.4)",
                 "Subsection 40(3.4) applies when",
                 "the gate edge sits on the gating provision, where the gating words appear (the pilot convention for application gates)."),
        ],
        quote="Subsection 40(3.4) applies when (a) a corporation, trust or partnership (in this subsection and subsection (3.4) referred to as the “transferor”) disposes of a particular capital property",
        amounts=[("window_days_before", 30, 1), ("window_days_after", 30, 1)],
    ),
    rule(
        "ITA-40-3.4", "40(3.4)", "40", "definition", ACT,
        "If s. 40(3.4) applies because of s. 40(3.3) to a disposition of a particular property, (a) the transferor's loss, if any, from the disposition is deemed to be nil, and (b) the amount of the transferor's loss, if any, from the disposition (determined without reference to para. 40(2)(g) and this subsection) is deemed to be a loss of the transferor from a disposition of the particular property at the time that is immediately before the first time, after the disposition, at which one of the events in subparas. (b)(i) to (v) occurs: a 30-day period begins throughout which neither the transferor nor an affiliated person (s. 251.1, a named gap) owns the substituted property or an identical property acquired after the day 31 days before the period begins; the property would, if owned by the transferor, be deemed by s. 128.1 or s. 149(10) to have been disposed of; immediately before the transferor is subject to a loss restriction event (s. 251.2(2), encoded in ita-losses); the transferor or an affiliated person is deemed by s. 50 to have disposed of the property, where the substituted property is a debt or a share; or, for a corporate transferor, the listed liquidation, dissolution or winding-up times. For para. (b), a partnership that would otherwise cease to exist after the disposition is deemed not to have ceased to exist, and each person who was a member immediately before is deemed to remain a member, until immediately after the first such time (golden case G2: two deeming edges).",
        conditions=[
            "s. 40(3.3) applies to the disposition (ITA-40-3.3)",
        ],
        overrides=[
            edge("deeming", "the transferor's loss from the disposition",
                 "the transferor’s loss, if any, from the disposition is deemed to be nil",
                 "para. (a) deeming: the loss is deemed nil; the target is a subject matter."),
            edge("deeming", "a loss of the transferor from a disposition of the particular property at the time immediately before the first listed time",
                 "is deemed to be a loss of the transferor from a disposition of the particular property at the time that is immediately before the first time, after the disposition,",
                 "para. (b) deeming: the suspended loss is deemed to arise at the listed time; the target is a subject matter."),
            edge("deeming", "a partnership that would otherwise have ceased to exist, and the membership of its former members",
                 "the partnership is deemed not to have ceased to exist, and each person who was a member of the partnership immediately before the partnership would, but for this subsection, have ceased to exist is deemed to remain a member of the partnership",
                 "the closing deeming of para. (b); the target is a subject matter."),
        ],
        quote="If this subsection applies because of subsection 40(3.3) to a disposition of a particular property, (a) the transferor’s loss, if any, from the disposition is deemed to be nil, and (b) the amount of the transferor’s loss, if any, from the disposition (determined without reference to paragraph 40(2)(g) and this subsection) is deemed to be a loss of the transferor from a disposition of the particular property at the time that is immediately before the first time, after the disposition,",
        amounts=[("clear_period_days", 30, 1), ("lookback_days", 31, 1)],
    ),
    rule(
        "ITA-40-3.5", "40(3.5)", "40", "definition", ACT,
        "For the purposes of ss. 40(3.3) and (3.4), (a) a right to acquire a property (other than a right, as security only, derived from a mortgage, hypothec, agreement for sale or similar obligation) is deemed to be a property identical to the property; (b) a share acquired in exchange for another share in a transaction is deemed identical to the other share if s. 51, 86 or 87 applies to the transaction, or if s. 85.1 applies, s. 40(3.4) applied to a prior disposition of the other share, and none of the times in subparas. 40(3.4)(b)(i) to (v) has occurred for the prior disposition; (b.1) a share of a SIFT wind-up corporation in respect of a SIFT wind-up entity (ss. 248(1), 54, named gaps), acquired before 2013, is deemed identical to equity in the SIFT wind-up entity; (c) where ss. (3.3) and (3.4) apply to a disposition of a share and the issuing corporation is afterwards merged or combined (otherwise than in a para. (b) transaction), wound up under s. 88(1), or liquidated and dissolved in a qualifying or designated liquidation and dissolution (ss. 88(3.1), 95(1), named gaps), the successor corporation, the s. 88(1) parent, or the s. 88(3.1) taxpayer or s. 95(1) particular shareholder, as the case may be, is deemed to own the share while affiliated with the transferor; and (d) where the share is redeemed, acquired or cancelled by the corporation otherwise than in a para. (b) or (c) transaction, the transferor is deemed to own the share while the corporation is affiliated with the transferor. Affiliated persons (s. 251.1) are a named gap.",
        overrides=[
            edge("deeming", "a right to acquire a property",
                 "right to acquire a property (other than a right, as security only, derived from a mortgage, hypothec, agreement for sale or similar obligation) is deemed to be a property that is identical to the property",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "a share acquired in exchange for another share",
                 "a share of the capital stock of a corporation that is acquired in exchange for another share in a transaction is deemed to be a property that is identical to the other share if",
                 "para. (b) deeming."),
            edge("deeming", "a share of the capital stock of a SIFT wind-up corporation",
                 "a share of the capital stock of a SIFT wind-up corporation in respect of a SIFT wind-up entity is, if the share was acquired before 2013, deemed to be a property that is identical to equity in the SIFT wind-up entity",
                 "para. (b.1) deeming."),
            edge("deeming", "ownership of the share by the corporation formed on a merger or combination, the s. 88(1) parent, or the liquidation shareholder",
                 "then the corporation formed on the merger or combination is deemed to own the share while the corporation so formed is affiliated with the transferor",
                 "para. (c)(i) deeming; paras. (c)(ii) and (iii) carry parallel deemed-ownership rules, stated in the rule statement."),
            edge("deeming", "ownership of the share by the transferor after its redemption, acquisition or cancellation",
                 "the transferor is deemed to own the share while the corporation is affiliated with the transferor",
                 "para. (d) deeming."),
        ],
        quote="For the purposes of subsections 40(3.3) and 40(3.4), (a) right to acquire a property (other than a right, as security only, derived from a mortgage, hypothec, agreement for sale or similar obligation) is deemed to be a property that is identical to the property; (b) a share of the capital stock of a corporation that is acquired in exchange for another share in a transaction is deemed to be a property that is identical to the other share if",
    ),
    rule(
        "ITA-40-3.6", "40(3.6)", "40", "definition", ACT,
        "If at any time a taxpayer disposes, to a corporation affiliated (s. 251.1, a named gap) with the taxpayer immediately after the disposition, of a share of a class of the capital stock of the corporation (other than a distress preferred share within s. 80(1), and other than, for the foreign affiliate surplus computations described, a property that is or would be excluded property within s. 95(1), a named gap), (a) the taxpayer's loss, if any, from the disposition is deemed to be nil, and (b) in computing the adjusted cost base to the taxpayer after that time of a share of a class of the capital stock of the corporation owned by the taxpayer immediately after the disposition, there is added the proportion of the taxpayer's loss from the disposition (determined without para. 40(2)(g) and this subsection) that the fair market value, immediately after the disposition, of the share is of the fair market value, immediately after the disposition, of all shares of the capital stock of the corporation owned by the taxpayer.",
        conditions=[
            "the corporation is affiliated with the taxpayer immediately after the disposition",
            "the share is not a distress preferred share and not within the excluded-property carve-out",
        ],
        overrides=[
            edge("deeming", "the taxpayer's loss from the disposition",
                 "the taxpayer’s loss, if any, from the disposition is deemed to be nil",
                 "para. (a) deeming; the target is a subject matter."),
        ],
        quote="the taxpayer’s loss, if any, from the disposition is deemed to be nil; and (b) in computing the adjusted cost base to the taxpayer after that time of a share of a class of the capital stock of the corporation owned by the taxpayer immediately after the disposition, there shall be added the proportion of the amount of the taxpayer’s loss from the disposition (determined without reference to paragraph 40(2)(g) and this subsection) that",
    ),
    rule(
        "ITA-40-3.61", "40(3.61)", "40", "definition", ACT,
        "If, in the course of administering the estate of a deceased taxpayer, the taxpayer's legal representative elects under s. 164(6) to treat all or any portion of the estate's capital loss (determined without reference to ss. 40(3.4) and (3.6)) from the disposition of a share of the capital stock of a corporation as a capital loss of the deceased taxpayer from the disposition of the share, ss. 40(3.4) and (3.6) apply to the estate in respect of the loss only to the extent that the amount of the loss exceeds the portion of the loss to which the election applies. A saving of the elected portion from the suspended-loss rules, recorded as exception edges (the pilot convention for savings).",
        conditions=[
            "the legal representative's s. 164(6) election covers all or part of the estate's loss",
        ],
        overrides=[
            edge("exception", "40(3.4)",
                 "subsections (3.4) and (3.6) apply to the estate in respect of the loss only to the extent that the amount of the loss exceeds the portion of the loss to which the election applies",
                 "a saving: the elected portion of the loss is preserved from s. 40(3.4); recorded as an exception edge per the pilot convention for savings. The same words carry the edge to s. 40(3.6)."),
            edge("exception", "40(3.6)",
                 "subsections (3.4) and (3.6) apply to the estate in respect of the loss only to the extent that the amount of the loss exceeds the portion of the loss to which the election applies", ""),
        ],
        quote="subsections (3.4) and (3.6) apply to the estate in respect of the loss only to the extent that the amount of the loss exceeds the portion of the loss to which the election applies.",
    ),
    rule(
        "ITA-40-3.7", "40(3.7)", "40", "definition", ACT,
        "If an individual disposes of a property at any time after having ceased to be resident in Canada, for the purposes of applying ss. 100(4), 107(1) and 112(3) to (3.32) and (7) in computing the individual's loss from the disposition, (a) the individual is deemed to be a corporation in respect of dividends received by the individual, or deemed under Part XIII to have been paid to the individual, at a particular time that is after the time the individual last acquired the property and at which the individual was non-resident, and (b) an amount on account of each such taxable dividend received, and each amount so deemed paid, as a dividend from a corporation resident in Canada, to the extent it can reasonably be considered to relate to the property, is deemed to be a taxable dividend received by the individual that was deductible under s. 112 in computing the individual's taxable income or taxable income earned in Canada for the year that includes that particular time.",
        conditions=[
            "the individual disposed of the property after ceasing to be resident in Canada",
            "the dividends were received or deemed paid after the last acquisition of the property and while the individual was non-resident",
        ],
        overrides=[
            edge("deeming", "the individual, as a corporation in respect of the dividends described",
                 "the individual is deemed to be a corporation in respect of dividends received by the individual",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "a taxable dividend received by the individual and deductible under s. 112",
                 "is deemed to be a taxable dividend that was received by the individual and that was deductible under section 112 in computing the individual’s taxable income or taxable income earned in Canada for the taxation year that includes that particular time",
                 "para. (b) deeming; the target is a subject matter."),
        ],
        quote="the individual is deemed to be a corporation in respect of dividends received by the individual, or deemed under Part XIII to have been paid to the individual, at a particular time that is after the time at which the individual last acquired the property and at which the individual was non-resident",
    ),
    rule(
        "ITA-40-4", "40(4)", "40", "definition", ACT,
        "Where a taxpayer has, after 1971, disposed of property to an individual in circumstances to which s. 70(6) or 73(1) applied, for the purposes of computing the individual's gain from the disposition of the property under para. 40(2)(b) or (c), as the case may be, (a) the individual is deemed to have owned the property throughout the period during which the taxpayer owned it, (b) the property is deemed to have been the individual's principal residence (encoded in ita-capital-gains-core) (i) where s. 70(6) applies, for any year for which it would, if the taxpayer had designated it in prescribed manner, have been the taxpayer's principal residence, and (ii) where s. 73(1) applies, for any year for which it was the taxpayer's principal residence, and (c) where the individual is a trust, the trust is deemed to have been resident in Canada during each year during which the taxpayer was resident in Canada.",
        conditions=[
            "the disposition was after 1971 to an individual in circumstances to which s. 70(6) or 73(1) applied",
        ],
        overrides=[
            edge("deeming", "the individual's ownership of the property throughout the transferor's period of ownership",
                 "the individual shall be deemed to have owned the property throughout the period during which the taxpayer owned it",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "the property as the individual's principal residence for the years described",
                 "the property shall be deemed to have been the individual’s principal residence",
                 "para. (b) deeming."),
            edge("deeming", "the trust's residence in Canada during the transferor's years of residence",
                 "the trust shall be deemed to have been resident in Canada during each taxation year during which the taxpayer was resident in Canada",
                 "para. (c) deeming."),
        ],
        quote="the individual shall be deemed to have owned the property throughout the period during which the taxpayer owned it; (b) the property shall be deemed to have been the individual’s principal residence",
    ),
    rule(
        "ITA-40-6", "40(6)", "40", "definition", ACT,
        "Subject to s. 40(6.1), if a property was owned by a taxpayer, jointly or otherwise, at the end of 1981 and continuously from the beginning of 1982 until disposed of by the taxpayer, the gain determined under para. 40(2)(b) in respect of the disposition is not to exceed the amount, if any, by which the total of (a) the taxpayer's gain calculated under para. 40(2)(b) on the assumption the taxpayer disposed of the property on December 31, 1981 for proceeds equal to its fair market value on that date, and (b) the taxpayer's gain calculated under para. 40(2)(b) on the assumptions that the taxpayer acquired the property on January 1, 1982 at a cost equal to the para. (a) proceeds and that the description of B in para. 40(2)(b) is read without “one plus”, exceeds (c) the amount, if any, by which the fair market value of the property on December 31, 1981 exceeds the proceeds of disposition determined without reference to this subsection. A cap on the para. (2)(b) gain (encoded in ita-capital-gains-core), carried as a definition by the pilot convention for computation provisions; the two hypothetical gains are supplied by that computation and are not re-encoded here.",
        conditions=[
            "the property was owned at the end of 1981 and continuously from the beginning of 1982 until the disposition",
            "subject to s. 40(6.1) (ITA-40-6.1)",
        ],
        overrides=[
            edge("subjectTo", "40(6.1)",
                 "Subject to subsection (6.1)",
                 "s. 40(6.1) displaces this cap for the post-2016 trust dispositions it describes."),
        ],
        quote="Subject to subsection (6.1), if a property was owned by a taxpayer, whether jointly with another person or otherwise, at the end of 1981 and continuously from the beginning of 1982 until disposed of by the taxpayer, the amount of the gain determined under paragraph (2)(b) in respect of the disposition shall not exceed the amount, if any, by which the total of",
    ),
    rule(
        "ITA-40-6.1", "40(6.1)", "40", "definition", ACT,
        "If a trust owns property at the end of 2016, the trust is not in its first taxation year that begins after 2016 a trust described in subpara. (c.1)(iii.1) of the principal residence definition in s. 54, the trust disposes of the property after 2016, the disposition is the trust's first disposition of the property after 2016 and the trust owns the property, jointly or otherwise, continuously from the beginning of 2017 until the disposition, (a) s. 40(6) does not apply to the disposition, and (b) the trust's gain determined under para. 40(2)(b) in respect of the disposition is A + B - C, where A is the para. (2)(b) gain on the assumptions that the trust disposed of the property on December 31, 2016 for proceeds equal to its fair market value on that date and that para. (a) did not apply to that disposition (gainA), B is the para. (2)(b) gain on the assumptions that B in that paragraph is read without “one plus” and the trust acquired the property on January 1, 2017 at a cost equal to its December 31, 2016 fair market value (gainB), and C is the amount, if any, by which that fair market value exceeds the proceeds of disposition determined without reference to this subsection (excessC). Formula: excess(gainA + gainB, excessC): the prefatory words “the amount, if any, determined by the formula” floor the result at nil.",
        conditions=[
            "the trust owns the property at the end of 2016 and continuously from the beginning of 2017 until the disposition",
            "the trust is not a trust described in subpara. (c.1)(iii.1) of the principal residence definition in its first year beginning after 2016",
            "the disposition is after 2016 and is the trust's first disposition of the property after 2016",
        ],
        overrides=[
            edge("exception", "40(6)",
                 "subsection (6) does not apply to the disposition",
                 "para. (a) takes the disposition out of the s. 40(6) cap."),
        ],
        quote="the trust’s gain determined under paragraph (2)(b) in respect of the disposition is the amount, if any, determined by the formula A + B − C where A is the trust’s gain calculated in accordance with paragraph (2)(b) on the assumption that",
        formula=excess(add(var("gainA"), var("gainB")), var("excessC")),
    ),
    rule(
        "ITA-40-7", "40(7)", "40", "definition", ACT,
        "Where property has been acquired by a taxpayer in satisfaction of all or any part of the taxpayer's capital interest in a trust, in circumstances to which s. 107(2) applies and s. 107(4) does not apply, for the purposes of para. 40(2)(b) and the definition principal residence in s. 54 the taxpayer is deemed to have owned the property continuously since the trust last acquired it.",
        conditions=[
            "the property was acquired in satisfaction of all or part of a capital interest in a trust",
            "s. 107(2) applies and s. 107(4) does not apply",
        ],
        overrides=[
            edge("deeming", "the taxpayer's continuous ownership of the property since the trust last acquired it",
                 "the taxpayer shall be deemed to have owned the property continuously since the trust last acquired it",
                 "the deeming target is a subject matter."),
        ],
        quote="Where property has been acquired by a taxpayer in satisfaction of all or any part of the taxpayer’s capital interest in a trust, in circumstances to which subsection 107(2) applies and subsection 107(4) does not apply, for the purposes of paragraph 40(2)(b) and the definition principal residence in section 54 the taxpayer shall be deemed to have owned the property continuously since the trust last acquired it.",
    ),
    rule(
        "ITA-40-7.1", "40(7.1)", "40", "definition", ACT,
        "Where an election was made under s. 110.6(19) in respect of a property of a taxpayer that was the taxpayer's principal residence for the 1994 taxation year or that, in the taxpayer's return for the year of disposition or of granting an option to acquire it, is designated as the taxpayer's principal residence, in determining, for the purposes of para. 40(2)(b) and ss. 40(4) to (7), the day the property was last acquired or reacquired by the taxpayer and the period throughout which it was owned by the taxpayer, the Act is read without reference to s. 110.6(19). A read-as rule carried as a definition by the pilot convention.",
        quote="in determining, for the purposes of paragraph 40(2)(b) and subsections 40(4) to 40(7), the day on which the property was last acquired or reacquired by the taxpayer and the period throughout which the property was owned by the taxpayer this Act shall be read without reference to subsection 110.6(19).",
    ),
    rule(
        "ITA-40-8", "40(8)", "40", "definition", ACT,
        "The definitions in s. 70(10) — including “child” (s. 252 and the s. 70(10) definitions are named gaps) and the family farm or fishing corporation and partnership definitions — apply to s. 40. A definition by cross-reference; nothing is overridden.",
        quote="The definitions in subsection 70(10) apply to this section.",
    ),
    rule(
        "ITA-40-9", "40(9)", "40", "definition", ACT,
        "If a non-resident person disposes of a taxable Canadian property (s. 248(1), a named gap) (a) that the person last acquired before April 27, 1995, (b) that would not be a taxable Canadian property immediately before the disposition if s. 115 were read as it applied to dispositions on April 26, 1995, and (c) that would be a taxable Canadian property immediately before the disposition if s. 115 were read as it applied to dispositions on January 1, 1996, the person's gain or loss from the disposition is deemed to be A x B/C, where A is the gain or loss determined without reference to this subsection (gainLossBase), B is the number of calendar months in the period beginning with May 1995 and ending with the calendar month that includes the disposition, and C is the number of calendar months in the period beginning with the calendar month of last acquisition and ending with the calendar month that includes the disposition. Formula: gainLossBase x monthRatio, where monthRatio is B/C supplied as one exact amount (the expression type has no division by a variable).",
        conditions=[
            "the person is a non-resident person",
            "the property was last acquired before April 27, 1995",
            "the two s. 115 reading tests in paras. (b) and (c) are both met",
        ],
        overrides=[
            edge("deeming", "the person's gain or loss from the disposition",
                 "the person’s gain or loss from the disposition is deemed to be the amount determined by the formula A × B/C where A is the amount of the gain or loss determined without reference to this subsection",
                 "the deeming target is a subject matter."),
        ],
        quote="the person’s gain or loss from the disposition is deemed to be the amount determined by the formula A × B/C where A is the amount of the gain or loss determined without reference to this subsection; B is the number of calendar months in the period that begins with May 1995 and ends with the calendar month that includes the time of the disposition; and C is the number of calendar months in the period that begins with the calendar month in which the person last acquired the property and ends with the calendar month that includes the time of the disposition.",
        formula=mul(var("gainLossBase"), var("monthRatio")),
    ),
    rule(
        "ITA-40-10", "40(10)", "40", "definition", ACT,
        "Application gate, carried as a definition of the reach of s. 40(11) (the pilot convention for gates; the strain is recorded here): s. 40(11) applies in computing at any particular time a taxpayer's gain or loss (the new gain or new loss) in respect of any part (the relevant part, which may be the whole) of a foreign currency debt of the taxpayer, arising from a fluctuation in the value of the currency of the debt (other than a gain or capital loss arising because of s. 111(12)), if at any time before the particular time the taxpayer realized a capital loss or gain in respect of the debt because of s. 111(12). “Forgiven amount” in s. 40(11) has the s. 80(1) meaning (a named gap).",
        conditions=[
            "the gain or loss arises from a fluctuation in the value of the currency of a foreign currency debt",
            "the taxpayer previously realized a capital gain or loss in respect of the debt because of s. 111(12)",
        ],
        overrides=[
            edge("subjectTo", "40(11)",
                 "Subsection (11) applies in computing at any particular time a taxpayer’s gain or loss",
                 "the gate edge sits on the gating provision, where the gating words appear (the pilot convention for application gates)."),
        ],
        quote="Subsection (11) applies in computing at any particular time a taxpayer’s gain or loss (in this subsection and subsection (11) referred to as the “new gain” or “new loss”, as the case may be), in respect of any part (which in this subsection and subsection (11) is referred to as the “relevant part” and which may for greater certainty be the whole) of a foreign currency debt of the taxpayer, arising from a fluctuation in the value of the currency of the foreign currency debt (other than, for greater certainty, a gain or a capital loss that arises because of the application of subsection 111(12)), if at any time before the particular time the taxpayer realized a capital loss or gain in respect of the foreign currency debt because of subsection 111(12).",
    ),
    rule(
        "ITA-40-11", "40(11)", "40", "definition", ACT,
        "If s. 40(11) applies (gate at ITA-40-10), the new gain is the positive amount, or the new loss is the negative amount, as the case may be, determined by A + B - C, where A is the new gain determined without reference to this subsection, or, if the taxpayer would but for any application of s. 111(12) recognize a new loss, the amount of the new loss multiplied by -1 (signedA: the signed new gain or loss); B is the total of the portions of capital losses realized before the particular time in respect of the debt because of s. 111(12) that are reasonably attributable to the relevant part or to the forgiven amount, if any, as defined in s. 80(1) (a named gap) (lossesB); and C is the corresponding total for gains so realized (gainsC). Formula: (signedA + lossesB) - gainsC, a bare subtraction as the text states it; the sign convention of A is carried in the statement because the expression type has no negation.",
        conditions=[
            "s. 40(10) applies (ITA-40-10)",
        ],
        quote="If this subsection applies, the new gain is the positive amount, or the new loss is the negative amount, as the case may be, determined by the formula A + B – C where A is",
        formula=sub(add(var("signedA"), var("lossesB")), var("gainsC")),
    ),
    rule(
        "ITA-40-12", "40(12)", "40", "definition", ACT,
        "If at any time a taxpayer disposes of one or more capital properties included in a flow-through share class of property (s. 54, a named gap) and subpara. 38(a.1)(i) or (iii) applies to the disposition (the actual disposition), the taxpayer is deemed to have a capital gain from a disposition at that time of another capital property equal to the lesser of (a) the taxpayer's exemption threshold at that time in respect of the flow-through share class of property, and (b) the total of the capital gains from the actual disposition (calculated without reference to this subsection) (totalActualGains). Formula: lesser(exemptionThreshold, totalActualGains). Reading recorded: the text works by substitution (the s. 110.6 computation is run with “the lesser of (a) and (b)” read in place of the exempt-amount phrase), and the amount it yields cannot exceed either the para. (a) total of the thresholds or the para. (b) total of the actual gains; the cap is therefore recorded as the lesser of the two totals.",
        conditions=[
            "the disposition is of capital property included in a flow-through share class of property",
            "subpara. 38(a.1)(i) or (iii) applies to the disposition",
        ],
        overrides=[
            edge("deeming", "a capital gain of the taxpayer from a disposition of another capital property",
                 "the taxpayer is deemed to have a capital gain from a disposition at that time of another capital property equal to the lesser of",
                 "the deeming target is a subject matter."),
        ],
        formula=lesser(var("exemptionThreshold"), var("totalActualGains")),
        quote="If at any time a taxpayer disposes of one or more capital properties that are included in a flow-through share class of property and subparagraph 38(a.1)(i) or (iii) applies to the disposition (in this subsection referred to as the “actual disposition”), then the taxpayer is deemed to have a capital gain from a disposition at that time of another capital property equal to the lesser of (a) the taxpayer’s exemption threshold at that time in respect of the flow-through share class of property, and (b) the total of all amounts each of which is a capital gain from the actual disposition (for greater certainty, calculated without reference to this subsection).",
    ),
    rule(
        "ITA-40-13", "40(13)", "40", "definition", ACT,
        "Application gate, carried as a definition of the reach of s. 40(14) (the pilot convention for gates; the strain is recorded here): s. 40(14) applies in respect of a disposition by a taxpayer of a property included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the taxpayer if (a) the property was an eligible capital property (s. 14(5), a named gap) of the taxpayer immediately before January 1, 2017, (b) the amount determined for Q in the definition cumulative eligible capital in s. 14(5) in respect of the business immediately before January 1, 2017 is greater than nil, (c) the amount determined for B in that definition in respect of the business immediately before January 1, 2017 is nil, and (d) no amount is included in the taxpayer's income for a taxation year because of para. 13(38)(d).",
        conditions=[
            "the property is included in Class 14.1 of Schedule II to the Regulations in respect of a business of the taxpayer",
            "paras. (a) to (d) are all met, on the s. 14(5) amounts as stated",
        ],
        overrides=[
            edge("subjectTo", "40(14)",
                 "Subsection (14) applies in respect of a disposition by a taxpayer of a property that is included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the taxpayer if",
                 "the gate edge sits on the gating provision, where the gating words appear (the pilot convention for application gates)."),
        ],
        quote="Subsection (14) applies in respect of a disposition by a taxpayer of a property that is included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the taxpayer if (a) the property was an eligible capital property of the taxpayer immediately before January 1, 2017; (b) the amount determined for Q in the definition cumulative eligible capital in subsection 14(5) in respect of the business immediately before January 1, 2017 is greater than nil; (c) the amount determined for B in that definition in respect of the business immediately before January 1, 2017 is nil; and (d) no amount is included in the taxpayer’s income for a taxation year because of paragraph 13(38)(d).",
    ),
    rule(
        "ITA-40-14", "40(14)", "40", "definition", ACT,
        "If s. 40(14) applies (gate at ITA-40-13) in respect of a disposition at any time by a taxpayer of a property, the taxpayer's capital gain from the disposition is to be reduced by such amount as the taxpayer claims, not exceeding the amount by which (a) 2/3 of the amount determined for Q in the definition cumulative eligible capital in s. 14(5) (s. 14(5), a named gap) in respect of the business immediately before 2017 (qAmount) exceeds (b) the total of all amounts claimed under this subsection in respect of another disposition at or before that time (priorClaims). Formula (the cap): excess(2/3 of qAmount, priorClaims). The floor is in the text's own words: the cap is “the amount by which” (a) exceeds (b), which is nil where (b) equals or exceeds (a).",
        conditions=[
            "s. 40(13) applies in respect of the disposition (ITA-40-13)",
            "the reduction is the amount the taxpayer claims, not exceeding the formula amount",
        ],
        quote="the taxpayer’s capital gain from the disposition is to be reduced by such amount as the taxpayer claims, not exceeding the amount by which (a) 2/3 of the amount determined for Q in the definition cumulative eligible capital in subsection 14(5) in respect of the business immediately before 2017 exceeds (b) the total of all amounts each of which is an amount claimed under this subsection in respect of another disposition at or before that time.",
        formula=excess(rate("2/3", var("qAmount")), var("priorClaims")),
        amounts=[("fraction_num", 2, 3)],
    ),
    rule(
        "ITA-40-15", "40(15)", "40", "definition", ACT,
        "Application gate, carried as a definition of the reach of s. 40(16) (the pilot convention for gates; the strain is recorded here): s. 40(16) applies in respect of a disposition by an individual of a property included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the individual if (a) the property was an eligible capital property (s. 14(5), a named gap) of the individual immediately before January 1, 2017, and (b) the individual's exempt gains balance (s. 14(5), a named gap) in respect of the business is greater than nil for the taxation year that includes January 1, 2017.",
        conditions=[
            "the taxpayer is an individual and the property is included in Class 14.1 in respect of a business of the individual",
            "paras. (a) and (b) are both met",
        ],
        overrides=[
            edge("subjectTo", "40(16)",
                 "Subsection (16) applies in respect of a disposition by an individual of a property that is included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the individual if",
                 "the gate edge sits on the gating provision, where the gating words appear (the pilot convention for application gates)."),
        ],
        quote="Subsection (16) applies in respect of a disposition by an individual of a property that is included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the individual if (a) the property was an eligible capital property of the individual immediately before January 1, 2017; and (b) the individual’s exempt gains balance in respect of the business is greater than nil for the taxation year that includes January 1, 2017.",
    ),
    rule(
        "ITA-40-16", "40(16)", "40", "definition", ACT,
        "If s. 40(16) applies (gate at ITA-40-15) in respect of a disposition at any time by an individual of a property, the individual's capital gain from the disposition is to be reduced by such amount as the individual claims, not exceeding the amount by which (a) twice the individual's exempt gains balance (s. 14(5), a named gap) in respect of the business for the taxation year that includes January 1, 2017 (exemptBalance) exceeds (b) the total of (i) if para. 13(38)(d) applies in respect of the business for that year, the amount determined for D in para. 14(1)(b) for the purposes of para. 13(38)(d), and (ii) the total of amounts claimed under this subsection in respect of another disposition at or before that time (totalD, supplied as the para. (b) total). Formula (the cap): excess(2 x exemptBalance, totalD). The floor is in the text's own words: the cap is “the amount by which” (a) exceeds (b), which is nil where (b) equals or exceeds (a).",
        conditions=[
            "s. 40(15) applies in respect of the disposition (ITA-40-15)",
            "the reduction is the amount the individual claims, not exceeding the formula amount",
        ],
        quote="the individual’s capital gain from the disposition is to be reduced by such amount as the individual claims, not exceeding the amount by which (a) twice the amount of the individual’s exempt gains balance in respect of the business for the taxation year that includes January 1, 2017 exceeds (b) the total of",
        formula=excess(mul(lit(2), var("exemptBalance")), var("totalD")),
    ),
]

DATA += [
    # =====================================================================
    # s. 42: dispositions subject to warranty
    # =====================================================================
    rule(
        "ITA-42-1DEF", "42(1)", "42", "definition", ACT,
        "In s. 42(1), the person or partnership that disposed of a property and gave or incurred a warranty, covenant or other conditional or contingent obligation in respect of it is the “vendor”, and the property disposed of is the “subject property”. In-text labels carried as a definition rule (closure item: vendor / subject property, s. 42(1)). “Specified date” is defined by s. 42(2) at ITA-42-2.",
        quote="an amount received or receivable by a person or partnership (referred to in this subsection as the “vendor”), as the case may be, as consideration for a warranty, covenant or other conditional or contingent obligation given or incurred by the vendor in respect of a property (referred to in this section as the “subject property”) disposed of by the vendor,",
        def_links=["ITA-42-2"],
    ),
    rule(
        "ITA-42-1A", "42(1)(a)", "42", "definition", ACT,
        "For the purposes of Subdivision c, an amount received or receivable by a vendor (ITA-42-1DEF) as consideration for a warranty, covenant or other conditional or contingent obligation given or incurred by the vendor in respect of a subject property disposed of by the vendor (i) if received or receivable on or before the specified date (ITA-42-2), is deemed to be received as consideration for the disposition by the vendor of the subject property (and not as consideration for the obligation) and is to be included in computing the vendor's proceeds of disposition of the subject property for the taxation year or fiscal period in which the disposition occurred, and (ii) in any other case, is deemed to be a capital gain of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time the amount is received or becomes receivable.",
        conditions=[
            "para. (a)(i) applies where the amount is received or receivable on or before the specified date; para. (a)(ii) in any other case",
        ],
        overrides=[
            edge("deeming", "consideration for the disposition of the subject property",
                 "is deemed to be received as consideration for the disposition by the vendor of the subject property (and not to be an amount received or receivable by the vendor as consideration for the obligation)",
                 "subpara. (i) deeming; the target is a subject matter."),
            edge("deeming", "a capital gain of the vendor from the disposition of a property",
                 "is deemed to be a capital gain of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time when the amount is received or becomes receivable",
                 "subpara. (ii) deeming; the target is a subject matter."),
        ],
        quote="if it is received or receivable on or before the specified date, is deemed to be received as consideration for the disposition by the vendor of the subject property (and not to be an amount received or receivable by the vendor as consideration for the obligation) and is to be included in computing the vendor’s proceeds of disposition of the subject property for the taxation year or fiscal period in which the disposition occurred, and (ii) in any other case, is deemed to be a capital gain of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time when the amount is received or becomes receivable",
        def_links=["ITA-42-1DEF", "ITA-42-2"],
    ),
    rule(
        "ITA-42-1B", "42(1)(b)", "42", "definition", ACT,
        "For the purposes of Subdivision c, an outlay or expense paid or payable by the vendor (ITA-42-1DEF) under a warranty, covenant or other conditional or contingent obligation given or incurred by the vendor in respect of the subject property disposed of by the vendor (i) if paid or payable on or before the specified date (ITA-42-2), is deemed to reduce the consideration for the disposition by the vendor of the subject property (and not to be an outlay or expense paid or payable under the obligation) and is to be deducted in computing the vendor's proceeds of disposition of the subject property for the taxation year or fiscal period in which the disposition occurred, and (ii) in any other case, is deemed to be a capital loss of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time the outlay or expense is paid or becomes payable.",
        conditions=[
            "para. (b)(i) applies where the outlay or expense is paid or payable on or before the specified date; para. (b)(ii) in any other case",
        ],
        overrides=[
            edge("deeming", "a reduction of the consideration for the disposition of the subject property",
                 "is deemed to reduce the consideration for the disposition by the vendor of the subject property (and not to be an outlay or expense paid or payable by the vendor under the obligation)",
                 "subpara. (i) deeming; the target is a subject matter."),
            edge("deeming", "a capital loss of the vendor from the disposition of a property",
                 "is deemed to be a capital loss of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time when the outlay or expense is paid or becomes payable",
                 "subpara. (ii) deeming; the target is a subject matter."),
        ],
        quote="if it is paid or payable on or before the specified date, is deemed to reduce the consideration for the disposition by the vendor of the subject property (and not to be an outlay or expense paid or payable by the vendor under the obligation) and is to be deducted in computing the vendor’s proceeds of disposition of the subject property for the taxation year or fiscal period in which the disposition occurred, and (ii) in any other case, is deemed to be a capital loss of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time when the outlay or expense is paid or becomes payable.",
        def_links=["ITA-42-1DEF", "ITA-42-2"],
    ),
    rule(
        "ITA-42-2", "42(2)", "42", "definition", ACT,
        "In s. 42(1), “specified date” means (a) if the vendor is a partnership, the last day of the vendor's fiscal period in which the vendor disposed of the subject property, and (b) in any other case, the vendor's filing-due date for the vendor's taxation year in which the vendor disposed of the subject property.",
        quote="In subsection (1), specified date means, (a) if the vendor is a partnership, the last day of the vendor’s fiscal period in which the vendor disposed of the subject property; and (b) in any other case, the vendor’s filing-due date for the vendor’s taxation year in which the vendor disposed of the subject property.",
    ),
    # =====================================================================
    # s. 43: part dispositions
    # =====================================================================
    rule(
        "ITA-43-1", "43(1)", "43", "definition", ACT,
        "For the purpose of computing a taxpayer's gain or loss for a taxation year from the disposition of part of a property, the adjusted cost base to the taxpayer, immediately before the disposition, of that part is the portion of the adjusted cost base to the taxpayer at that time of the whole property that can reasonably be regarded as attributable to that part. A computation rule carried as a definition by the pilot convention; the reasonable-attribution measure states no formula and is carried in this statement.",
        quote="For the purpose of computing a taxpayer’s gain or loss for a taxation year from the disposition of part of a property, the adjusted cost base to the taxpayer, immediately before the disposition, of that part is the portion of the adjusted cost base to the taxpayer at that time of the whole property that can reasonably be regarded as attributable to that part.",
    ),
    rule(
        "ITA-43-2", "43(2)", "43", "definition", ACT,
        "For the purposes of s. 43(1) and s. 53, if at any time a taxpayer disposes of a covenant or an easement to which land is subject or, for land in Quebec, a real or personal servitude, in circumstances where s. 110.1(5) or 118.1(12) applies, (a) the portion of the adjusted cost base to the taxpayer of the land immediately before the disposition that can reasonably be regarded as attributable to the covenant, easement or servitude is deemed to be A x B/C, where A is the adjusted cost base to the taxpayer of the land immediately before the disposition (landAcb), B is the amount determined under s. 110.1(5) or 118.1(12) in respect of the disposition, and C is the fair market value of the land immediately before the disposition; and (b) for greater certainty, the cost to the taxpayer of the land is reduced at the time of the disposition by the para. (a) amount. Formula: landAcb x bcRatio, where bcRatio is B/C supplied as one exact amount (the expression type has no division by a variable).",
        conditions=[
            "the disposition is of a covenant, easement or servitude in circumstances where s. 110.1(5) or 118.1(12) applies",
        ],
        overrides=[
            edge("deeming", "the portion of the adjusted cost base of the land attributable to the covenant, easement or servitude",
                 "is deemed to be equal to the amount determined by the formula A × B/C where A is the adjusted cost base to the taxpayer of the land immediately before the disposition, B is the amount determined under subsection 110.1(5) or 118.1(12) in respect of the disposition, and C is the fair market value of the land immediately before the disposition",
                 "para. (a) deeming; the target is a subject matter."),
        ],
        quote="the portion of the adjusted cost base to the taxpayer of the land immediately before the disposition that can reasonably be regarded as attributable to the covenant, easement or servitude, as the case may be, is deemed to be equal to the amount determined by the formula A × B/C where A is the adjusted cost base to the taxpayer of the land immediately before the disposition, B is the amount determined under subsection 110.1(5) or 118.1(12) in respect of the disposition, and C is the fair market value of the land immediately before the disposition; and (b) for greater certainty, the cost to the taxpayer of the land shall be reduced at the time of the disposition by the amount determined under paragraph (a).",
        formula=mul(var("landAcb"), var("bcRatio")),
    ),
    rule(
        "ITA-43-3", "43(3)", "43", "definition", ACT,
        "Notwithstanding s. 43(1), where part of a capital interest of a taxpayer in a trust would, but for para. (h) or (i) of the definition disposition in s. 248(1) (encoded in ita-capital-gains-core), be disposed of solely because of the satisfaction of a right to enforce payment of an amount by the trust, no part of the adjusted cost base to the taxpayer of the taxpayer's capital interest in the trust is allocated to that part of the capital interest.",
        conditions=[
            "the part disposition would arise solely from the satisfaction of a right to enforce payment by the trust",
            "it is only paras. (h) and (i) of the disposition definition that prevent it from being a disposition",
        ],
        overrides=[
            edge("notwithstanding", "43(1)",
                 "Notwithstanding subsection (1)",
                 "no part of the adjusted cost base is allocated, displacing the s. 43(1) attribution rule for this case."),
        ],
        quote="Notwithstanding subsection (1), where part of a capital interest of a taxpayer in a trust would, but for paragraph (h) or (i) of the definition disposition in subsection 248(1), be disposed of solely because of the satisfaction of a right to enforce payment of an amount by the trust, no part of the adjusted cost base to the taxpayer of the taxpayer’s capital interest in the trust shall be allocated to that part of the capital interest.",
    ),
    # =====================================================================
    # s. 44: exchanges of property (replacement property)
    # =====================================================================
    rule(
        "ITA-44-1", "44(1)", "44", "definition", ACT,
        "Where at any time in a taxation year (the initial year) an amount has become receivable by a taxpayer as proceeds of disposition of a capital property that is not a share of the capital stock of a corporation (the taxpayer's “former property”, an in-text label), that is either (a) property the proceeds of disposition of which are described in para. (b), (c) or (d) of the definition proceeds of disposition in s. 13(21) or in s. 54 (both encoded in ita-capital-gains-core), or (b) a property that was, immediately before the disposition, a former business property (s. 248(1), a named gap) of the taxpayer, and the taxpayer has, within the para. (c) window for para. (a) property or the para. (d) window for other property, acquired a capital property that is a replacement property (ITA-44-5) for the former property and that has not been disposed of before the time the taxpayer disposed of the former property, then, notwithstanding s. 40(1), if the taxpayer so elects under this subsection in the return for the year the replacement property was acquired, the paras. (e) and (f) computations apply (ITA-44-1E, ITA-44-1F). A computation provision carried as a definition by the pilot convention (golden case G1). Depreciable property and capital cost (s. 13(21)) are named gaps.",
        conditions=[
            "the former property is within para. (a) or (b) and is not a share of the capital stock of a corporation",
            "for para. (a) property, the replacement property is acquired before the later of the end of the second taxation year following the initial year and 24 months after the end of the initial year",
            "in any other case, before the later of the end of the first taxation year following the initial year and 12 months after the end of the initial year",
            "the replacement property has not been disposed of before the time the taxpayer disposed of the former property",
            "the taxpayer elects under this subsection in the return of income for the year of acquisition",
        ],
        overrides=[
            edge("notwithstanding", "40(1)",
                 "notwithstanding subsection 40(1)",
                 "the paras. (e) and (f) computations displace the gain and cost otherwise determined under s. 40(1), which is encoded in ita-capital-gains-core, not in this slice."),
        ],
        quote="notwithstanding subsection 40(1), if the taxpayer so elects under this subsection in the taxpayer’s return of income for the year in which the taxpayer acquired the replacement property,",
        amounts=[("window_a_months", 24, 1), ("window_d_months", 12, 1)],
        def_links=["ITA-44-5"],
    ),
    rule(
        "ITA-44-1E", "44(1)", "44", "definition", ACT,
        "Under an election in s. 44(1) (ITA-44-1), (e) the gain for a particular taxation year from the disposition of the former property is deemed to be the amount, if any, by which (i) where the particular year is the initial year, the lesser of (A) the amount, if any, by which the proceeds of disposition of the former property exceed, for depreciable property, the lesser of the proceeds computed without s. 44(6) and the total of its adjusted cost base immediately before the disposition and the disposition outlays, and in any other case that total (the clause (A) amount is excess(proceeds, acbOutlays), where acbOutlays is the adjusted cost base plus the outlays and expenses for the disposition, supplied as one total on the non-depreciable branch; the depreciable branch's inner lesser is carried in this statement), and (B) the amount, if any, by which the proceeds exceed the total of the cost (or capital cost, without para. (f)) of the replacement property and the disposition outlays (the clause (B) amount is excess(proceeds, replacementTotal), replacementTotal supplied as one total), or (ii) where the particular year is subsequent to the initial year, the amount claimed under subpara. (iii) for the immediately preceding year, exceeds (iii) subject to s. 44(1.1), the reserve the taxpayer claims for the particular year, not exceeding the lesser of the reasonable reserve and the 1/5-and-4 ceiling stated in subpara. (iii) (reserveClaimed, supplied as the amount so claimed). Formula (the initial-year branch): excess(lesser(excess(proceeds, acbOutlays), excess(proceeds, replacementTotal)), reserveClaimed). The subsequent-year branch and the reserve ceiling are carried in this statement only.",
        conditions=[
            "an election under s. 44(1) is in effect (ITA-44-1)",
            "the formula states the initial-year branch of subpara. (e)(i)",
            "subpara. (e)(iii) is subject to s. 44(1.1) (ITA-44-1.1) and does not apply in the s. 44(7) cases (ITA-44-7)",
        ],
        overrides=[
            edge("deeming", "the gain for a particular taxation year from the disposition of the former property",
                 "the gain for a particular taxation year from the disposition of the taxpayer’s former property shall be deemed to be the amount, if any, by which",
                 "para. (e) deeming; the target is a subject matter."),
            edge("subjectTo", "44(1.1)",
                 "subject to subsection 44(1.1)",
                 "subpara. (e)(iii) is read with 1/10 and 9 in the s. 44(1.1) case."),
        ],
        quote="the gain for a particular taxation year from the disposition of the taxpayer’s former property shall be deemed to be the amount, if any, by which (i) where the particular year is the initial year, the lesser of (A) the amount, if any, by which the proceeds of disposition of the former property exceed",
        formula=excess(lesser(excess(var("proceeds"), var("acbOutlays")),
                              excess(var("proceeds"), var("replacementTotal"))),
                       var("reserveClaimed")),
        def_links=["ITA-44-1"],
    ),
    rule(
        "ITA-44-1F", "44(1)", "44", "definition", ACT,
        "Under an election in s. 44(1) (ITA-44-1), (f) the cost to the taxpayer (or, for depreciable property (s. 13(21), a named gap), the capital cost) of the replacement property at any time after the taxpayer disposed of the former property is deemed to be (i) its cost (or capital cost) otherwise determined (replacementCost), minus (ii) the amount, if any, by which the clause 44(1)(e)(i)(A) amount (clauseA) exceeds the clause 44(1)(e)(i)(B) amount (clauseB) (see ITA-44-1E). Formula: sub(replacementCost, excess(clauseA, clauseB)). The inner excess states the “amount, if any” floor of clause (ii); the outer operation is the text's bare “minus”, which carries no floor words, so it is a bare subtraction, and on inputs where clause (ii) exceeds the cost otherwise determined the encoded deemed cost goes negative. That is a finding about the text as encoded, recorded here and in the block's property file, and not changed.",
        conditions=[
            "an election under s. 44(1) is in effect (ITA-44-1)",
            "the time is after the disposition of the former property",
        ],
        overrides=[
            edge("deeming", "the cost (or capital cost) of the replacement property",
                 "the cost to the taxpayer or, in the case of depreciable property, the capital cost to the taxpayer, of the taxpayer’s replacement property at any time after the time the taxpayer disposed of the taxpayer’s former property, shall be deemed to be",
                 "para. (f) deeming; the target is a subject matter."),
        ],
        quote="the cost to the taxpayer or, in the case of depreciable property, the capital cost to the taxpayer, of the taxpayer’s replacement property at any time after the time the taxpayer disposed of the taxpayer’s former property, shall be deemed to be (i) the cost to the taxpayer or, in the case of depreciable property, the capital cost to the taxpayer of the taxpayer’s replacement property otherwise determined, minus (ii) the amount, if any, by which the amount determined under clause 44(1)(e)(i)(A) exceeds the amount determined under clause 44(1)(e)(i)(B).",
        formula=sub(var("replacementCost"), excess(var("clauseA"), var("clauseB"))),
        def_links=["ITA-44-1", "ITA-44-1E"],
    ),
    rule(
        "ITA-44-1.01", "44(1.01)", "44", "definition", ACT,
        "For the purposes of paras. 44(1)(c) and (d), the period beginning on March 15, 2020 and ending on March 12, 2022 is not to be counted. A time-counting rule carried as a definition by the pilot convention.",
        quote="For the purposes of paragraphs (1)(c) and (d), the period beginning on March 15, 2020 and ending on March 12, 2022 is not to be counted.",
    ),
    rule(
        "ITA-44-1.1", "44(1.1)", "44", "definition", ACT,
        "In computing the amount a taxpayer may claim under subpara. 44(1)(e)(iii) in computing the gain from the disposition of a former property, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively if the former property is real or immovable property in respect of the disposition of which, because of s. 73(3), the rules in s. 73(3.1) applied to the taxpayer and a child (s. 70(10) definitions, a named gap) of the taxpayer. A read-as substitution, carried as in ITA-40-1.2.",
        conditions=[
            "the former property is real or immovable property",
            "because of s. 73(3), the s. 73(3.1) rules applied to the taxpayer and a child of the taxpayer on the disposition",
        ],
        overrides=[
            edge("exception", "44(1)(e)(iii)",
                 "that subparagraph shall be read as if the references in that subparagraph to “1/5” and “4” were references to “1/10” and “9” respectively",
                 "the read-as substitution in the subpara. (e)(iii) reserve ceiling of s. 44(1)."),
        ],
        quote="In computing the amount that a taxpayer may claim under subparagraph (1)(e)(iii) in computing the taxpayer’s gain from the disposition of a former property of the taxpayer, that subparagraph shall be read as if the references in that subparagraph to “1/5” and “4” were references to “1/10” and “9” respectively if that former property is real or immovable property in respect of the disposition of which, because of subsection 73(3), the rules in subsection 73(3.1) applied to the taxpayer and a child of the taxpayer.",
        amounts=[("reserve_fraction_num", 1, 10), ("reserve_years", 9, 1)],
    ),
    rule(
        "ITA-44-2", "44(2)", "44", "definition", ACT,
        "For the purposes of the Act, the time at which a taxpayer has disposed of a property for which there are proceeds of disposition as described in para. (b), (c) or (d) of the definition proceeds of disposition in s. 13(21) or in s. 54, and the time at which an amount in respect of those proceeds has become receivable by the taxpayer, are deemed to be the earliest of (a) the day the taxpayer agreed to an amount as full compensation for the property lost, destroyed, taken or sold, (b) where a claim, suit, appeal or other proceeding was taken before tribunals or courts of competent jurisdiction, the day the compensation is finally determined by them, (c) where no such proceeding was taken within two years of the loss, destruction or taking, the day two years after the day of the loss, destruction or taking, (d) the time the taxpayer is deemed by s. 70 or para. 128.1(4)(b) to have disposed of the property, and (e) where the taxpayer is a corporation other than a subsidiary corporation referred to in s. 88(1), the time immediately before the winding-up of the corporation; and the taxpayer is deemed to have owned the property continuously until the time so determined.",
        overrides=[
            edge("deeming", "the time of disposition of the property and of receipt of the proceeds",
                 "the time at which a taxpayer has disposed of a property for which there are proceeds of disposition as described in paragraph (b), (c) or (d) of the definition proceeds of disposition in subsection 13(21) or paragraph (b), (c) or (d) of the definition proceeds of disposition in section 54, and the time at which an amount, in respect of those proceeds of disposition has become receivable by the taxpayer shall be deemed to be the earliest of",
                 "first deeming; the target is a subject matter."),
            edge("deeming", "the taxpayer's continuous ownership of the property until the time so determined",
                 "the taxpayer shall be deemed to have owned the property continuously until the time so determined",
                 "second deeming; the target is a subject matter."),
        ],
        quote="the time at which a taxpayer has disposed of a property for which there are proceeds of disposition as described in paragraph (b), (c) or (d) of the definition proceeds of disposition in subsection 13(21) or paragraph (b), (c) or (d) of the definition proceeds of disposition in section 54, and the time at which an amount, in respect of those proceeds of disposition has become receivable by the taxpayer shall be deemed to be the earliest of",
        amounts=[("proceeding_window_years", 2, 1)],
    ),
    rule(
        "ITA-44-3", "44(3)", "44", "definition", ACT,
        "S. 70(3) does not apply to compensation referred to in para. (b), (c) or (d) of the definition proceeds of disposition in s. 13(21) or in s. 54 that has been transferred or distributed to beneficiaries or other persons beneficially interested in an estate or trust. Carried as a definition of the reach of s. 70(3) by the pilot convention for exception provisions.",
        conditions=[
            "the compensation has been transferred or distributed to beneficiaries or other persons beneficially interested in an estate or trust",
        ],
        overrides=[
            edge("exception", "70(3)",
                 "Subsection 70(3) does not apply to compensation referred to in paragraph (b), (c) or (d) of the definition proceeds of disposition in subsection 13(21) or paragraph (b), (c) or (d) of the definition proceeds of disposition in section 54",
                 "s. 70(3) is not encoded in this block."),
        ],
        quote="Subsection 70(3) does not apply to compensation referred to in paragraph (b), (c) or (d) of the definition proceeds of disposition in subsection 13(21) or paragraph (b), (c) or (d) of the definition proceeds of disposition in section 54 that has been transferred or distributed to beneficiaries or other persons beneficially interested in an estate or trust.",
    ),
    rule(
        "ITA-44-4", "44(4)", "44", "definition", ACT,
        "Where a former property of a taxpayer was depreciable property (s. 13(21), a named gap) of the taxpayer, (a) if the taxpayer elected in respect of the property under s. 44(1), the taxpayer is deemed to have elected in respect of it under s. 13(4), and (b) if the taxpayer elected in respect of it under s. 13(4), the taxpayer is deemed to have elected in respect of it under s. 44(1).",
        overrides=[
            edge("deeming", "an election under s. 13(4) in respect of the former property",
                 "the taxpayer shall be deemed to have elected in respect thereof under subsection 13(4)",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "an election under s. 44(1) in respect of the former property",
                 "the taxpayer shall be deemed to have elected in respect thereof under subsection 44(1)",
                 "para. (b) deeming; the target is a subject matter."),
        ],
        quote="Where a former property of a taxpayer was a depreciable property of the taxpayer (a) if the taxpayer has elected in respect of that property under subsection 44(1), the taxpayer shall be deemed to have elected in respect thereof under subsection 13(4); and (b) if the taxpayer has elected in respect of that property under subsection 13(4), the taxpayer shall be deemed to have elected in respect thereof under subsection 44(1).",
    ),
    rule(
        "ITA-44-5", "44(5)", "44", "definition", ACT,
        "For the purposes of s. 44, a particular capital property of a taxpayer is a “replacement property” for a former property of the taxpayer if (a) it is reasonable to conclude the property was acquired by the taxpayer to replace the former property; (a.1) it was acquired by the taxpayer and used by the taxpayer or a person related (s. 251(2)-(6), a named gap) to the taxpayer for a use that is the same as or similar to the use to which the taxpayer or a related person put the former property; (b) where the former property was used by the taxpayer or a related person for the purpose of gaining or producing income from a business, the particular property was acquired for the purpose of gaining or producing income from that or a similar business or for use by a related person for such a purpose; (c) where the former property was a taxable Canadian property (s. 248(1), a named gap) of the taxpayer, the particular property is a taxable Canadian property of the taxpayer; and (d) where the former property was a taxable Canadian property (other than treaty-protected property) of the taxpayer, the particular property is a taxable Canadian property (other than treaty-protected property) of the taxpayer.",
        quote="For the purposes of this section, a particular capital property of a taxpayer is a replacement property for a former property of the taxpayer, if (a) it is reasonable to conclude that the property was acquired by the taxpayer to replace the former property;",
    ),
    rule(
        "ITA-44-6", "44(6)", "44", "definition", ACT,
        "If a taxpayer has disposed of property that was a former business property (s. 248(1), a named gap) and was in part a building and in part the land (or an interest, or for civil law a right, in it) subjacent to, or immediately contiguous to and necessary for the use of, the building, then for the purposes of Subdivision c, the amount, if any, by which (a) the proceeds of disposition of one such part determined without regard to this subsection exceed (b) the adjusted cost base to the taxpayer of that part is, to the extent the taxpayer so elects in the return for the year the taxpayer acquired a replacement property for the former business property, deemed not to be proceeds of disposition of that part and to be proceeds of disposition of the other part.",
        conditions=[
            "the taxpayer so elects in the return of income for the year of acquiring the replacement property, to the extent elected",
        ],
        overrides=[
            edge("deeming", "proceeds of disposition of the other part of the former business property",
                 "be deemed not to be proceeds of disposition of that part and to be proceeds of disposition of the other part",
                 "the deeming target is a subject matter."),
        ],
        quote="shall, to the extent that the taxpayer so elects in the taxpayer’s return of income under this Part for the year in which the taxpayer acquired a replacement property for the former business property, be deemed not to be proceeds of disposition of that part and to be proceeds of disposition of the other part.",
    ),
    rule(
        "ITA-44-7", "44(7)", "44", "definition", ACT,
        "Subpara. 44(1)(e)(iii) does not apply to permit a taxpayer to claim any amount under it in computing a gain for a taxation year where (a) the taxpayer, at the end of the year or at any time in the immediately following year, was not resident in Canada or was exempt from tax under any provision of Part I; (b) the person to whom the former property was disposed of was a corporation that, immediately after the disposition, was controlled, directly or indirectly in any manner whatever, by the taxpayer, was controlled by a person or group by whom the taxpayer was controlled, or controlled the taxpayer (where the taxpayer is a corporation); or (c) the former property was disposed of to a partnership in which the taxpayer was, immediately after the disposition, a majority-interest partner. Carried as a definition of the reach of subpara. 44(1)(e)(iii) by the pilot convention for exception provisions.",
        conditions=[
            "one of the cases in paras. (a) to (c) is met",
        ],
        overrides=[
            edge("exception", "44(1)(e)(iii)",
                 "Subparagraph 44(1)(e)(iii) does not apply to permit a taxpayer to claim any amount under that subparagraph in computing a gain for a taxation year where",
                 "the reserve permission in subpara. (e)(iii) of s. 44(1) does not apply in the listed cases."),
        ],
        quote="Subparagraph 44(1)(e)(iii) does not apply to permit a taxpayer to claim any amount under that subparagraph in computing a gain for a taxation year where (a) the taxpayer, at the end of the year or at any time in the immediately following year, was not resident in Canada or was exempt from tax under any provision of this Part;",
    ),
    rule(
        "ITA-44-8", "44(8)", "44", "definition", ACT,
        "The definitions in s. 70(10) — including “child” (s. 252 and the s. 70(10) definitions are named gaps) and the family farm or fishing corporation and partnership definitions — apply to s. 44. A definition by cross-reference; nothing is overridden.",
        quote="The definitions in subsection 70(10) apply to this section.",
    ),
    # =====================================================================
    # s. 44.1: small business corporation share deferral
    # =====================================================================
    rule(
        "ITA-44.1-ACBR", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, the “ACB reduction” of an individual in respect of a replacement share (ITA-44.1-RS) of the individual in respect of a qualifying disposition (ITA-44.1-QD) of the individual is D x (E/F), where D is the permitted deferral (ITA-44.1-PD) of the individual in respect of the qualifying disposition (permittedDeferral), E is the cost to the individual of the replacement share, and F is the cost to the individual of all the replacement shares in respect of the qualifying disposition. Formula: permittedDeferral x efRatio, where efRatio is E/F supplied as one exact amount (the expression type has no division by a variable).",
        quote="ACB reduction of an individual in respect of a replacement share of the individual in respect of a qualifying disposition of the individual means the amount determined by the formula D × (E/F) where D is the permitted deferral of the individual in respect of the qualifying disposition; E is the cost to the individual of the replacement share; and F is the cost to the individual of all the replacement shares of the individual in respect of the qualifying disposition.",
        formula=mul(var("permittedDeferral"), var("efRatio")),
        def_links=["ITA-44.1-PD", "ITA-44.1-QD", "ITA-44.1-RS"],
    ),
    rule(
        "ITA-44.1-ABC", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, an “active business corporation” at any time means, subject to s. 44.1(10), a corporation that is, at that time, a taxable Canadian corporation (“taxable Canadian corporation”, s. 248(1), a named gap) all or substantially all of the fair market value of the assets of which at that time is attributable to assets of the corporation that are (a) assets used principally in an active business (s. 248(1), a named gap) carried on by the corporation or by an active business corporation related (s. 251(2)-(6), a named gap) to the corporation, (b) shares issued by or debt owing by other active business corporations related to the corporation, or (c) a combination of the assets described in paras. (a) and (b).",
        conditions=[
            "subject to s. 44.1(10) (ITA-44.1-10)",
        ],
        overrides=[
            edge("subjectTo", "44.1(10)",
                 "active business corporation at any time means, subject to subsection (10), a corporation",
                 "s. 44.1(10) excludes professional corporations, specified financial institutions and the other listed corporations."),
        ],
        quote="active business corporation at any time means, subject to subsection (10), a corporation that is, at that time, a taxable Canadian corporation all or substantially all of the fair market value of the assets of which at that time is attributable to assets of the corporation that are (a) assets used principally in an active business carried on by the corporation or by an active business corporation that is related to the corporation;",
    ),
    rule(
        "ITA-44.1-CV", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, the “carrying value” of the assets of a corporation at any time means the amount at which the assets of the corporation would be valued for the purpose of the corporation's balance sheet as of that time if that balance sheet were prepared in accordance with generally accepted accounting principles used in Canada at that time, except that an asset of a corporation that is a share or debt issued by a related corporation (related persons, s. 251(2)-(6), a named gap) is deemed to have a carrying value of nil.",
        overrides=[
            edge("deeming", "the carrying value of a share or debt issued by a related corporation",
                 "an asset of a corporation that is a share or debt issued by a related corporation is deemed to have a carrying value of nil",
                 "the deeming target is a subject matter."),
        ],
        quote="carrying value of the assets of a corporation at any time means the amount at which the assets of the corporation would be valued for the purpose of the corporation’s balance sheet as of that time if that balance sheet were prepared in accordance with generally accepted accounting principles used in Canada at that time, except that an asset of a corporation that is a share or debt issued by a related corporation is deemed to have a carrying value of nil.",
    ),
    rule(
        "ITA-44.1-EPA", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, an “eligible pooling arrangement” in respect of an individual means an agreement in writing between the individual and another person or partnership (the investment manager) that provides for (a) the transfer of funds or other property by the individual to the investment manager for the purpose of making investments on behalf of the individual; (b) the purchase of eligible small business corporation shares (ITA-44.1-ESBCS) with those funds, or the proceeds of a disposition of the other property, within 60 days after receipt of the funds or property by the investment manager; and (c) the provision of a statement of account to the individual by the investment manager at the end of each month that ends after the transfer, disclosing the details of the investment portfolio held on behalf of the individual at the end of the month and of the transactions made on behalf of the individual during the month.",
        conditions=[
            "the agreement is in writing",
            "the purchase window in para. (b) is 60 days after receipt",
        ],
        quote="eligible pooling arrangement in respect of an individual means an agreement in writing made between the individual and another person or partnership (which other person or partnership is referred to in this definition and subsection (3) as the “investment manager”) where the agreement provides for (a) the transfer of funds or other property by the individual to the investment manager for the purpose of making investments on behalf of the individual; (b) the purchase of eligible small business corporation shares with those funds, or the proceeds of a disposition of the other property, within 60 days after receipt of those funds or the other property by the investment manager;",
        amounts=[("purchase_window_days", 60, 1)],
        def_links=["ITA-44.1-ESBCS"],
    ),
    rule(
        "ITA-44.1-ESBCS", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, an “eligible small business corporation share” of an individual means a common share issued by a corporation to the individual if (a) at the time the share was issued, the corporation was an eligible small business corporation (s. 248(1), a named gap), and (b) immediately before and after the share was issued, the total carrying value (ITA-44.1-CV) of the assets of the corporation and corporations related (s. 251(2)-(6), a named gap) to it did not exceed $100,000,000. (The consolidated section text carries two renderings of this definition: a first, fragmentary rendering (asset-test paragraphs only) and a second, complete rendering. This rule encodes the complete rendering; the text alone does not establish why the fragment stands there. The complete rendering turns on “common share”, whose own s. 44.1(1) definition is marked “[Repealed, 2026, c. 3, s. 8]” in the consolidated text: “common share” (s. 44.1(1), repealed 2026) is a named gap.)",
        conditions=[
            "the share is a common share issued by the corporation to the individual",
            "the $100,000,000 carrying value test is met immediately before and after the issue",
        ],
        quote="eligible small business corporation share of an individual means a common share issued by a corporation to the individual if (a) at the time the share was issued, the corporation was an eligible small business corporation; and (b) immediately before and after the share was issued, the total carrying value of the assets of the corporation and corporations related to it did not exceed $100,000,000.",
        amounts=[("carrying_value_cap_dollars", 100000000, 1)],
        def_links=["ITA-44.1-CV"],
    ),
    rule(
        "ITA-44.1-PD", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, the “permitted deferral” of an individual in respect of a qualifying disposition (ITA-44.1-QD) of the individual is (G/H) x I, where G is the lesser of the individual's proceeds of disposition from the qualifying disposition and the total cost to the individual of the replacement shares (ITA-44.1-RS) in respect of the qualifying disposition, H is the individual's proceeds of disposition from the qualifying disposition, and I is the individual's capital gain from the qualifying disposition (capitalGain). Formula: ghRatio x capitalGain, where ghRatio is G/H supplied as one exact amount (the expression type has no division by a variable). S. 44.1(12) deems the permitted deferral nil in the anti-avoidance case (ITA-44.1-12).",
        quote="permitted deferral of an individual in respect of a qualifying disposition of the individual means the amount determined by the formula (G/H) × I where G is the lesser of the individual’s proceeds of disposition from the qualifying disposition and the total of all amounts each of which is the cost to the individual of a replacement share in respect of the qualifying disposition; H is the individual’s proceeds of disposition from the qualifying disposition; and I is the individual’s capital gain from the qualifying disposition.",
        formula=mul(var("ghRatio"), var("capitalGain")),
        def_links=["ITA-44.1-QD", "ITA-44.1-RS"],
    ),
    rule(
        "ITA-44.1-QD", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, a “qualifying disposition” of an individual (other than a trust) means, subject to s. 44.1(9), a disposition of shares of the capital stock of a corporation where each share disposed of was (a) an eligible small business corporation share (ITA-44.1-ESBCS) of the individual; (b) throughout the period during which the individual owned the share, a share of an active business corporation (ITA-44.1-ABC); and (c) throughout the 185-day period that ended immediately before the disposition of the share, owned by the individual.",
        conditions=[
            "subject to s. 44.1(9) (ITA-44.1-9)",
            "each share disposed of meets paras. (a) to (c)",
        ],
        overrides=[
            edge("subjectTo", "44.1(9)",
                 "qualifying disposition of an individual (other than a trust) means, subject to subsection (9), a disposition of shares of the capital stock of a corporation",
                 "s. 44.1(9) deems a disposition not to be a qualifying disposition unless the Canada-activity test is met."),
        ],
        quote="qualifying disposition of an individual (other than a trust) means, subject to subsection (9), a disposition of shares of the capital stock of a corporation where each such share disposed of was (a) an eligible small business corporation share of the individual; (b) throughout the period during which the individual owned the share, a share of an active business corporation; and (c) throughout the 185-day period that ended immediately before the disposition of the share, owned by the individual.",
        amounts=[("holding_days", 185, 1)],
        def_links=["ITA-44.1-ESBCS", "ITA-44.1-ABC"],
    ),
    rule(
        "ITA-44.1-RS", "44.1(1)", "44.1", "definition", ACT,
        "In s. 44.1, a “replacement share” of an individual in respect of a qualifying disposition (ITA-44.1-QD) of the individual in a taxation year means an eligible small business corporation share (ITA-44.1-ESBCS) of the individual that is (a) acquired by the individual in the year or in the following calendar year, and (b) designated by the individual in the individual's return of income for the year to be a replacement share in respect of the qualifying disposition.",
        conditions=[
            "the share is acquired in the year of the qualifying disposition or the following calendar year",
            "it is designated in the return of income for the year",
        ],
        quote="replacement share of an individual in respect of a qualifying disposition of the individual in a taxation year means an eligible small business corporation share of the individual that is (a) acquired by the individual in the year or in the following calendar year; and (b) designated by the individual in the individual’s return of income for the year to be a replacement share in respect of the qualifying disposition.",
        def_links=["ITA-44.1-QD", "ITA-44.1-ESBCS"],
    ),
    rule(
        "ITA-44.1-2", "44.1(2)", "44.1", "definition", ACT,
        "Where an individual has made a qualifying disposition (ITA-44.1-QD) in a taxation year, (a) the individual's capital gain for the year from the qualifying disposition is deemed to be the amount by which the individual's capital gain for the year from the qualifying disposition, determined without reference to s. 44.1 (capitalGain), exceeds the individual's permitted deferral (ITA-44.1-PD) in respect of the qualifying disposition (permittedDeferral); (b) in computing the adjusted cost base to the individual of a replacement share (ITA-44.1-RS) at any time after its acquisition, there is deducted the ACB reduction (ITA-44.1-ACBR) in respect of the replacement share; and (c) where the qualifying disposition was a disposition of a share that was taxable Canadian property (s. 248(1), a named gap) of the individual, the replacement share is deemed to be, at any time within 60 months after the disposition, taxable Canadian property of the individual. Formula (para. (a)): excess(capitalGain, permittedDeferral). The floor is in the text's own words: para. (a) deems the gain to be “the amount by which” the gain exceeds the deferral, which is nil where the deferral equals or exceeds the gain. (S. 257 does not supply this floor: para. (a) states no algebraic formula; the floor rests on the “amount by which … exceeds” words alone.)",
        conditions=[
            "the individual made a qualifying disposition in the year",
        ],
        overrides=[
            edge("deeming", "the individual's capital gain from the qualifying disposition",
                 "the individual’s capital gain for the year from the qualifying disposition is deemed to be the amount by which the individual’s capital gain for the year from the qualifying disposition, determined without reference to this section, exceeds the individual’s permitted deferral in respect of the qualifying disposition",
                 "para. (a) deeming; the target is a subject matter."),
            edge("deeming", "the replacement share as taxable Canadian property of the individual",
                 "the replacement share of the individual in respect of the qualifying disposition is deemed to be, at any time that is within 60 months after the disposition, taxable Canadian property of the individual",
                 "para. (c) deeming; the target is a subject matter."),
        ],
        quote="the individual’s capital gain for the year from the qualifying disposition is deemed to be the amount by which the individual’s capital gain for the year from the qualifying disposition, determined without reference to this section, exceeds the individual’s permitted deferral in respect of the qualifying disposition; (b) in computing the adjusted cost base to the individual of a replacement share of the individual in respect of the qualifying disposition at any time after its acquisition, there shall be deducted the amount of the ACB reduction of the individual in respect of the replacement share",
        formula=excess(var("capitalGain"), var("permittedDeferral")),
        amounts=[("tcp_window_months", 60, 1)],
        def_links=["ITA-44.1-QD", "ITA-44.1-PD", "ITA-44.1-RS", "ITA-44.1-ACBR"],
    ),
    rule(
        "ITA-44.1-3", "44.1(3)", "44.1", "definition", ACT,
        "Except for the purpose of the definition eligible pooling arrangement in s. 44.1(1) (ITA-44.1-EPA), any transaction entered into by an investment manager under an eligible pooling arrangement on behalf of an individual is deemed to be a transaction of the individual and not a transaction of the investment manager.",
        overrides=[
            edge("deeming", "a transaction of the individual under an eligible pooling arrangement",
                 "any transaction entered into by an investment manager under an eligible pooling arrangement on behalf of an individual is deemed to be a transaction of the individual and not a transaction of the investment manager",
                 "the deeming target is a subject matter."),
        ],
        quote="Except for the purpose of the definition eligible pooling arrangement in subsection (1), any transaction entered into by an investment manager under an eligible pooling arrangement on behalf of an individual is deemed to be a transaction of the individual and not a transaction of the investment manager.",
        def_links=["ITA-44.1-EPA"],
    ),
    rule(
        "ITA-44.1-4", "44.1(4)", "44.1", "definition", ACT,
        "For the purpose of s. 44.1, a share of the capital stock of a corporation acquired by an individual as a consequence of the death of a person who is the individual's spouse, common-law partner or parent (ss. 248(1), 252, named gaps) is deemed to be a share acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period it was owned by that person, if (a) where the person was the spouse or common-law partner, the share was an eligible small business share of the person and s. 70(6) applied to the individual in respect of the share, or (b) where the person was the parent, the share was an eligible small business share of the parent and s. 70(9.2) applied to the individual in respect of the share. The text's “eligible small business share” is read as the eligible small business corporation share of s. 44.1(1) (ITA-44.1-ESBCS).",
        conditions=[
            "the share was acquired as a consequence of the death of the spouse, common-law partner or parent",
            "para. (a) or (b) is met, with the s. 70(6) or 70(9.2) application it states",
        ],
        overrides=[
            edge("deeming", "the individual's acquisition time and period of ownership of the share",
                 "is deemed to be a share that was acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period that it was owned by that person",
                 "the deeming target is a subject matter."),
        ],
        quote="a share of the capital stock of a corporation, acquired by an individual as a consequence of the death of a person who is the individual’s spouse, common-law partner or parent, is deemed to be a share that was acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period that it was owned by that person, if",
        def_links=["ITA-44.1-ESBCS"],
    ),
    rule(
        "ITA-44.1-5", "44.1(5)", "44.1", "definition", ACT,
        "For the purpose of s. 44.1, a share of the capital stock of a corporation acquired by an individual from a person who was the individual's former spouse or common-law partner (ss. 248(1), 252, named gaps) as a consequence of the settlement of rights arising out of their marriage or common-law partnership is deemed to be a share acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period it was owned by that person, if the share was an eligible small business share of the person and s. 73(1) applied to the individual in respect of the share. The text's “eligible small business share” is read as in ITA-44.1-4.",
        conditions=[
            "the share was acquired on the settlement of rights arising out of the marriage or common-law partnership",
            "the share was an eligible small business share of the transferor and s. 73(1) applied",
        ],
        overrides=[
            edge("deeming", "the individual's acquisition time and period of ownership of the share",
                 "is deemed to be a share that was acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period that it was owned by that person if the share was an eligible small business share of the person and subsection 73(1) applied to the individual in respect of the share",
                 "the deeming target is a subject matter."),
        ],
        quote="a share of the capital stock of a corporation, acquired by an individual from a person who was the individual’s former spouse or common-law partner as a consequence of the settlement of rights arising out of their marriage or common-law partnership, is deemed to be a share that was acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period that it was owned by that person if the share was an eligible small business share of the person and subsection 73(1) applied to the individual in respect of the share.",
        def_links=["ITA-44.1-ESBCS"],
    ),
    rule(
        "ITA-44.1-6", "44.1(6)", "44.1", "definition", ACT,
        "For the purpose of s. 44.1, where an individual receives shares of the capital stock of a particular corporation that are eligible small business corporation shares (ITA-44.1-ESBCS) of the individual (the new shares) as the sole consideration for the disposition by the individual of shares issued by the particular corporation or by another corporation that were eligible small business corporation shares of the individual (the exchanged shares), the new shares are deemed to have been owned by the individual throughout the period the exchanged shares were owned by the individual if (a) s. 51, para. 85(1)(h), s. 85.1(1), s. 86 or s. 87(4) applied to the individual in respect of the new shares, and (b) the individual's total proceeds of disposition of the exchanged shares equalled the total of the individual's adjusted cost bases of the exchanged shares immediately before the disposition.",
        conditions=[
            "the new shares are the sole consideration for the disposition of the exchanged shares",
            "one of the listed rollover provisions applied in respect of the new shares",
            "proceeds of the exchanged shares equal their total adjusted cost bases immediately before the disposition",
        ],
        overrides=[
            edge("deeming", "the individual's period of ownership of the new shares",
                 "the new shares are deemed to have been owned by the individual throughout the period that the exchanged shares were owned by the individual if",
                 "the deeming target is a subject matter."),
        ],
        quote="the new shares are deemed to have been owned by the individual throughout the period that the exchanged shares were owned by the individual if (a) section 51, paragraph 85(1)(h), subsection 85.1(1), section 86 or subsection 87(4) applied to the individual in respect of the new shares; and (b) the individual’s total proceeds of disposition of the exchanged shares was equal to the total of all amounts each of which was the individual’s adjusted cost base of an exchanged share immediately before the disposition.",
        def_links=["ITA-44.1-ESBCS"],
    ),
    rule(
        "ITA-44.1-7", "44.1(7)", "44.1", "definition", ACT,
        "For the purpose of s. 44.1, where an individual receives shares of the capital stock of a particular corporation (the new shares) as the sole consideration for the disposition by the individual of shares of the particular corporation or of another corporation (the exchanged shares), the new shares are deemed to be eligible small business corporation shares (ITA-44.1-ESBCS) of the individual and shares of the capital stock of an active business corporation (ITA-44.1-ABC) that were owned by the individual throughout the period the exchanged shares were owned by the individual, if (a) s. 51, para. 85(1)(h), s. 85.1(1), s. 86 or s. 87(4) applied to the individual in respect of the new shares, (b) the total of the individual's proceeds of disposition of the exchanged shares equalled the total of the individual's adjusted cost bases of them immediately before the disposition, and (c) the disposition of the exchanged shares was a qualifying disposition (ITA-44.1-QD) of the individual.",
        conditions=[
            "the new shares are the sole consideration for the disposition of the exchanged shares",
            "one of the listed rollover provisions applied in respect of the new shares",
            "proceeds equal total adjusted cost bases, and the disposition of the exchanged shares was a qualifying disposition",
        ],
        overrides=[
            edge("deeming", "the new shares as eligible small business corporation shares and active business corporation shares owned throughout the exchanged shares' period",
                 "the new shares are deemed to be eligible small business corporation shares of the individual and shares of the capital stock of an active business corporation that were owned by the individual throughout the period that the exchanged shares were owned by the individual, if",
                 "the deeming target is a subject matter."),
        ],
        quote="the new shares are deemed to be eligible small business corporation shares of the individual and shares of the capital stock of an active business corporation that were owned by the individual throughout the period that the exchanged shares were owned by the individual, if (a) section 51, paragraph 85(1)(h), subsection 85.1(1), section 86 or subsection 87(4) applied to the individual in respect of the new shares;",
        def_links=["ITA-44.1-ESBCS", "ITA-44.1-ABC", "ITA-44.1-QD"],
    ),
    rule(
        "ITA-44.1-8", "44.1(8)", "44.1", "definition", ACT,
        "For the purpose of the definitions in s. 44.1(1), a property held at any particular time by a corporation that would, if the Act were read without this subsection, be considered to carry on an active business (s. 248(1), a named gap) at that time, is deemed to be used or held by the corporation in the course of carrying on that active business if the property (or other property for which it is substituted property) was acquired by the corporation, at any time in the 36-month period ending at the particular time, because the corporation (a) issued a debt or a share of a class of its capital stock to acquire money to acquire property to be used in or held in the course of, or to make expenditures for the purpose of earning income from, an active business carried on by it; (b) disposed of property used or held in the course of carrying on an active business to acquire money for such a purpose; or (c) accumulated income derived from an active business carried on by it for such a purpose.",
        conditions=[
            "the property was acquired in the 36-month period ending at the particular time",
            "it was acquired for one of the reasons in paras. (a) to (c)",
        ],
        overrides=[
            edge("deeming", "the use or holding of the property in the course of carrying on the active business",
                 "is deemed to be used or held by the corporation in the course of carrying on that active business if the property (or other property for which the property is substituted property) was acquired by the corporation, at any time in the 36-month period ending at the particular time, because the corporation",
                 "the deeming target is a subject matter."),
        ],
        quote="a property held at any particular time by a corporation that would, if this Act were read without reference to this subsection, be considered to carry on an active business at that time, is deemed to be used or held by the corporation in the course of carrying on that active business if the property (or other property for which the property is substituted property) was acquired by the corporation, at any time in the 36-month period ending at the particular time, because the corporation",
        amounts=[("lookback_months", 36, 1)],
    ),
    rule(
        "ITA-44.1-9", "44.1(9)", "44.1", "definition", ACT,
        "A disposition of a share of an active business corporation (ITA-44.1-ABC) (the subject share) by an individual that, but for this subsection, would be a qualifying disposition (ITA-44.1-QD) of the individual is deemed not to be a qualifying disposition of the individual unless the active business of the corporation referred to in para. (a) of the definition active business corporation in s. 44.1(1) was carried on primarily in Canada (a) at all times in the period that began when the individual last acquired the subject share and ended at the time of disposition, if that period is less than 730 days, or (b) in any other case, for at least 730 days in that period.",
        conditions=[
            "the Canada-activity test in para. (a) or (b) is met, on the period stated",
        ],
        overrides=[
            edge("deeming", "the disposition as not a qualifying disposition",
                 "is deemed not to be a qualifying disposition of the individual unless the active business of the corporation referred to in paragraph (a) of the definition active business corporation in subsection (1) was carried on primarily in Canada",
                 "a negative deeming; the target is a subject matter."),
        ],
        quote="A disposition of a share of an active business corporation (in this subsection referred to as the “subject share”) by an individual that, but for this subsection, would be a qualifying disposition of the individual is deemed not to be a qualifying disposition of the individual unless the active business of the corporation referred to in paragraph (a) of the definition active business corporation in subsection (1) was carried on primarily in Canada",
        amounts=[("canada_activity_days", 730, 1)],
        def_links=["ITA-44.1-ABC", "ITA-44.1-QD"],
    ),
    rule(
        "ITA-44.1-10", "44.1(10)", "44.1", "definition", ACT,
        "For the purpose of s. 44.1, an eligible small business corporation (s. 248(1), a named gap) and an active business corporation (ITA-44.1-ABC) at any time do not include a corporation that is, at that time, (a) a professional corporation (s. 248(1), a named gap), (b) a specified financial institution (s. 248(1), a named gap), (c) a corporation whose principal business is the leasing, rental, development or sale, or any combination of those activities, of real or immovable property owned by it, or (d) a corporation more than 50% of the fair market value of whose property (net of debts incurred to acquire the property) is attributable to real or immovable property. Carried as a definition of the reach of the two defined terms by the pilot convention for exception provisions.",
        conditions=[
            "the corporation is within one of paras. (a) to (d) at that time",
        ],
        overrides=[
            edge("exception", "44.1(1)",
                 "an eligible small business corporation and an active business corporation at any time do not include a corporation that is, at that time,",
                 "the exclusions narrow the s. 44.1(1) definitions; the mirror subjectTo edge is on ITA-44.1-ABC."),
        ],
        quote="For the purpose of this section, an eligible small business corporation and an active business corporation at any time do not include a corporation that is, at that time, (a) a professional corporation; (b) a specified financial institution; (c) a corporation the principal business of which is the leasing, rental, development or sale, or any combination of those activities, of real or immovable property owned by it; or (d) a corporation more than 50% of the fair market value of the property of which (net of debts incurred to acquire the property) is attributable to real or immovable property.",
        amounts=[("real_property_percent", 50, 1)],
        def_links=["ITA-44.1-ABC"],
    ),
    rule(
        "ITA-44.1-11", "44.1(11)", "44.1", "definition", ACT,
        "In determining whether a share owned by an individual is an eligible small business corporation share (ITA-44.1-ESBCS) of the individual, the Act is read without reference to s. 48.1. A read-as determination rule carried as a definition by the pilot convention.",
        quote="In determining whether a share owned by an individual is an eligible small business corporation share of the individual, this Act shall be read without reference to section 48.1.",
        def_links=["ITA-44.1-ESBCS"],
    ),
    rule(
        "ITA-44.1-12", "44.1(12)", "44.1", "definition", ACT,
        "The permitted deferral (ITA-44.1-PD) of an individual in respect of a qualifying disposition of shares issued by a corporation (the new shares) is deemed to be nil where (a) the new shares (or shares for which the new shares are substituted property) were issued to the individual or a person related (s. 251(2)-(6), a named gap) to the individual as part of a series of transactions or events in which (i) shares of the capital stock of a corporation (the old shares) were disposed of by the individual or a related person, or (ii) the paid-up capital of old shares or the adjusted cost base to the individual or a related person of the old shares was reduced; (b) the new shares (or substituted shares) were issued by the corporation that issued the old shares, by a corporation not dealing at arm's length (s. 251, a named gap) with that corporation or with the individual at or immediately after the issue, or by a corporation that acquired the old shares (or a corporation related to it) as part of the transaction or series that included that acquisition; and (c) it is reasonable to conclude that one of the main reasons for the series or a transaction in it was to permit the individual, related persons, or both to become eligible to deduct under s. 44.1(2) permitted deferrals for qualifying dispositions of new shares exceeding the total they would have been eligible to deduct for qualifying dispositions of old shares. An anti-avoidance deeming carried as a definition by the pilot convention.",
        conditions=[
            "paras. (a), (b) and (c) are all met",
        ],
        overrides=[
            edge("deeming", "the permitted deferral of the individual in respect of the qualifying disposition of the new shares",
                 "The permitted deferral of an individual in respect of a qualifying disposition of shares issued by a corporation (in this subsection referred to as “new shares”) is deemed to be nil where",
                 "the deeming target is a subject matter."),
        ],
        quote="The permitted deferral of an individual in respect of a qualifying disposition of shares issued by a corporation (in this subsection referred to as “new shares”) is deemed to be nil where (a) the new shares (or shares for which the new shares are substituted property) were issued to the individual or a person related to the individual as part of a series of transactions or events in which",
        def_links=["ITA-44.1-PD"],
    ),
    rule(
        "ITA-44.1-13", "44.1(13)", "44.1", "definition", ACT,
        "For the purpose of s. 44.1, an individual is deemed to dispose of shares that are identical properties in the order in which the individual acquired them. An ordering rule carried as a definition by the pilot convention.",
        overrides=[
            edge("deeming", "the order of disposition of identical shares",
                 "an individual is deemed to dispose of shares that are identical properties in the order in which the individual acquired them",
                 "the deeming target is a subject matter."),
        ],
        quote="For the purpose of this section, an individual is deemed to dispose of shares that are identical properties in the order in which the individual acquired them.",
    ),
]

COMBOS = [
    ("ITA-44-1", "40(1)", "notwithstanding"),
    ("ITA-39-4", "39(5)", "subjectTo"),
    ("ITA-43-3", "43(1)", "notwithstanding"),
    ("ITA-39.1-7", "39.1(1)", "notwithstanding"),
    ("ITA-40-3.19", "40(3)", "exception"),
    ("ITA-40-3.2", "40(3.1)", "exception"),
    ("ITA-40-2E2", "40(2)(e.3)", "subjectTo"),
    ("ITA-40-3.3", "40(3.4)", "subjectTo"),
    ("ITA-44.1-QD", "44.1(9)", "subjectTo"),
    ("ITA-39-5", "39(4)", "exception"),
]

EVALUATOR = r'''
/-- Whole dollars (or whole counts) as an amount, for golden cases. -/
def d (n : Int) : Amount := Amount.ofInt n

/-- A rule's formula, or zero where the rule does not compute. -/
def ruleFormula (r : Rule) : Expr := r.formula.getD (Expr.lit (d 0))

/-- s. 38.1(a): A x B, with A supplied directly (the excess of the
    transferor's exemption threshold over the transferor's gain)
    and B as one exact proportion. -/
def thresholdTransfer (a b : Amount) : Amount :=
  evalExpr [("excessThreshold", a), ("fmvRatio", b)] (ruleFormula rule_ITA_38_1_A)

/-- s. 39(3)(a): excess(issuedAmount, purchasePrice). -/
def obligationGain (issued purchase : Amount) : Amount :=
  evalExpr [("issuedAmount", issued), ("purchasePrice", purchase)]
    (ruleFormula rule_ITA_39_3A)

/-- s. 39(3)(b): excess(purchasePrice, greater(principalAmount, issuedAmount)). -/
def obligationLoss (purchase principal issued : Amount) : Amount :=
  evalExpr [("purchasePrice", purchase), ("principalAmount", principal),
            ("issuedAmount", issued)] (ruleFormula rule_ITA_39_3B)

/-- s. 39(8), individual case: 147/100 of the unused SR&ED credit. -/
def unusedCreditLoss (credit : Amount) : Amount :=
  evalExpr [("unusedCredit", credit)] (ruleFormula rule_ITA_39_8)

/-- s. 39(9): the deduction from an individual's business investment loss. -/
def bilDeduction (before gross prior : Amount) : Amount :=
  evalExpr [("bilBeforeDeduction", before), ("creditsGross", gross),
            ("priorDeductions", prior)] (ruleFormula rule_ITA_39_9)

/-- s. 39(10): the same shape for a trust. -/
def bilDeductionTrust (before gross prior : Amount) : Amount :=
  evalExpr [("bilBeforeDeduction", before), ("creditsGross", gross),
            ("priorDeductions", prior)] (ruleFormula rule_ITA_39_10)

/-- s. 39(11): excess(1/2 of recoveredAmount, amt121). -/
def recoveredTcg (recovered amt : Amount) : Amount :=
  evalExpr [("recoveredAmount", recovered), ("amt121", amt)]
    (ruleFormula rule_ITA_39_11)

/-- s. 39.1(1): the exempt capital gains balance, A - B - C - F. -/
def ecgbBalance (a b c f : Amount) : Amount :=
  evalExpr [("aAmt", a), ("bAmt", b), ("cAmt", c), ("fAmt", f)]
    (ruleFormula rule_ITA_39_1_1ECGB)

/-- s. 39.1(2): the reduction cap, excess(excess(ecgb, bAmt), cReductions). -/
def reductionCap392 (ecgb b c : Amount) : Amount :=
  evalExpr [("ecgb", ecgb), ("bAmt", b), ("cReductions", c)]
    (ruleFormula rule_ITA_39_1_2)

/-- s. 39.1(3): the reduction cap, 1/2 of the balance. -/
def reductionCap393 (ecgb : Amount) : Amount :=
  evalExpr [("ecgb", ecgb)] (ruleFormula rule_ITA_39_1_3)

/-- s. 39.1(4): the reduction cap, excess(1/2 of ecgb, priorClaims). -/
def reductionCap394 (ecgb prior : Amount) : Amount :=
  evalExpr [("ecgb", ecgb), ("priorClaims", prior)] (ruleFormula rule_ITA_39_1_4)

/-- s. 40(1.01): excess(gainBase, claimAmount). -/
def nqsGain (base claim : Amount) : Amount :=
  evalExpr [("gainBase", base), ("claimAmount", claim)] (ruleFormula rule_ITA_40_1_01)

/-- s. 40(2)(e.2): lossBase x bcRatio, bcRatio = (B - C)/B supplied. -/
def settlementLoss (base ratio : Amount) : Amount :=
  evalExpr [("lossBase", base), ("bcRatio", ratio)] (ruleFormula rule_ITA_40_2E2)

/-- s. 40(3): excess(deductions532, cost + additions531). -/
def negativeAcbGain (deductions cost additions : Amount) : Amount :=
  evalExpr [("deductions532", deductions), ("cost", cost),
            ("additions531", additions)] (ruleFormula rule_ITA_40_3)

/-- s. 40(3.11): excess(deductions532 + profAmt532,
    (cost + additions531) + profAmt531). -/
def partnerAmount311 (deductions prof532 cost additions prof531 : Amount) : Amount :=
  evalExpr [("deductions532", deductions), ("profAmt532", prof532),
            ("cost", cost), ("additions531", additions), ("profAmt531", prof531)]
    (ruleFormula rule_ITA_40_3_11)

/-- s. 40(3.12): the deemed-loss cap,
    lesser(electedAmount, lesser(excess(priorGains31, priorLosses312), acbInterest)). -/
def partnerLossCap312 (elected gains losses acb : Amount) : Amount :=
  evalExpr [("electedAmount", elected), ("priorGains31", gains),
            ("priorLosses312", losses), ("acbInterest", acb)]
    (ruleFormula rule_ITA_40_3_12)

/-- s. 40(6.1): excess(gainA + gainB, excessC): "the amount, if any, of the total". -/
def trustPrGain61 (a b c : Amount) : Amount :=
  evalExpr [("gainA", a), ("gainB", b), ("excessC", c)] (ruleFormula rule_ITA_40_6_1)

/-- s. 40(9): gainLossBase x monthRatio, monthRatio = B/C supplied. -/
def tcpGain (base ratio : Amount) : Amount :=
  evalExpr [("gainLossBase", base), ("monthRatio", ratio)] (ruleFormula rule_ITA_40_9)

/-- s. 40(11): (signedA + lossesB) - gainsC. -/
def fxDebtAmount (a b c : Amount) : Amount :=
  evalExpr [("signedA", a), ("lossesB", b), ("gainsC", c)] (ruleFormula rule_ITA_40_11)

/-- s. 40(14): the reduction cap, excess(2/3 of qAmount, priorClaims). -/
def reductionCap4014 (q prior : Amount) : Amount :=
  evalExpr [("qAmount", q), ("priorClaims", prior)] (ruleFormula rule_ITA_40_14)

/-- s. 40(16): the reduction cap, excess(2 x exemptBalance, totalD). -/
def reductionCap4016 (balance total : Amount) : Amount :=
  evalExpr [("exemptBalance", balance), ("totalD", total)] (ruleFormula rule_ITA_40_16)

/-- s. 43(2): landAcb x bcRatio, bcRatio = B/C supplied. -/
def landPartAcb (acb ratio : Amount) : Amount :=
  evalExpr [("landAcb", acb), ("bcRatio", ratio)] (ruleFormula rule_ITA_43_2)

/-- s. 44(1)(e), initial year:
    excess(lesser(excess(proceeds, acbOutlays),
    excess(proceeds, replacementTotal)), reserveClaimed). -/
def replacementGain (proceeds acbOutlays replacementTotal reserve : Amount) : Amount :=
  evalExpr [("proceeds", proceeds), ("acbOutlays", acbOutlays),
            ("replacementTotal", replacementTotal), ("reserveClaimed", reserve)]
    (ruleFormula rule_ITA_44_1E)

/-- s. 44(1)(f): replacementCost - excess(clauseA, clauseB): the outer
    operation is the text's bare "minus" (no floor words); the floor
    attaches to clause (ii) only. -/
def replacementCostDeemed (cost a b : Amount) : Amount :=
  evalExpr [("replacementCost", cost), ("clauseA", a), ("clauseB", b)]
    (ruleFormula rule_ITA_44_1F)

/-- s. 44.1(1), "permitted deferral": ghRatio x capitalGain,
    ghRatio = G/H supplied. -/
def permittedDeferralAmt (ratio gain : Amount) : Amount :=
  evalExpr [("ghRatio", ratio), ("capitalGain", gain)] (ruleFormula rule_ITA_44_1_PD)

/-- s. 44.1(1), "ACB reduction": permittedDeferral x efRatio,
    efRatio = E/F supplied. -/
def acbReductionAmt (deferral ratio : Amount) : Amount :=
  evalExpr [("permittedDeferral", deferral), ("efRatio", ratio)]
    (ruleFormula rule_ITA_44_1_ACBR)

/-- s. 44.1(2)(a): excess(capitalGain, permittedDeferral). -/
def deferredGain (gain deferral : Amount) : Amount :=
  evalExpr [("capitalGain", gain), ("permittedDeferral", deferral)]
    (ruleFormula rule_ITA_44_1_2)
'''

# Hand-worked fact patterns computed from the statutory text before
# drafting (golden.md, FP1 to FP12).
GOLDEN = [
    # FP1: s. 40(3) negative-ACB deemed gain.
    ("golden_fp1_negative_acb_gain",
     "amountEq (negativeAcbGain (d 120000) (d 100000) (d 10000)) (d 10000) = true"),
    # FP2: ss. 40(3.11) and 40(3.12).
    ("golden_fp2_partner_amount_311",
     "amountEq (partnerAmount311 (d 90000) (d 0) (d 40000) (d 20000) (d 0)) (d 30000) = true"),
    ("golden_fp2_partner_loss_cap_312",
     "amountEq (partnerLossCap312 (d 25000) (d 30000) (d 0) (d 28000)) (d 25000) = true"),
    # FP3: s. 44(1)(e) and (f).
    ("golden_fp3_replacement_gain",
     "amountEq (replacementGain (d 500000) (d 300000) (d 450000) (d 20000)) (d 30000) = true"),
    ("golden_fp3_replacement_cost",
     "amountEq (replacementCostDeemed (d 430000) (d 200000) (d 50000)) (d 280000) = true"),
    # FP4: s. 44.1(1) and (2).
    ("golden_fp4_permitted_deferral",
     "amountEq (permittedDeferralAmt ⟨3, 4⟩ (d 120000)) (d 90000) = true"),
    ("golden_fp4_deferred_gain",
     "amountEq (deferredGain (d 120000) (permittedDeferralAmt ⟨3, 4⟩ (d 120000))) (d 30000) = true"),
    ("golden_fp4_acb_reduction",
     "amountEq (acbReductionAmt (d 90000) ⟨2, 5⟩) (d 36000) = true"),
    # FP5: s. 39(3)(a) and (b).
    ("golden_fp5_obligation_gain",
     "amountEq (obligationGain (d 100000) (d 70000)) (d 30000) = true"),
    ("golden_fp5_obligation_loss",
     "amountEq (obligationLoss (d 120000) (d 100000) (d 100000)) (d 20000) = true"),
    # FP6: s. 39(11) bad-debt recovery.
    ("golden_fp6_recovered_tcg",
     "amountEq (recoveredTcg (d 10000) (d 2000)) (d 3000) = true"),
    # FP7: s. 43(2) ecological gift part ACB.
    ("golden_fp7_land_part_acb",
     "amountEq (landPartAcb (d 400000) ⟨1, 5⟩) (d 80000) = true"),
    # FP8: s. 40(9) taxable Canadian property months ratio.
    ("golden_fp8_tcp_gain",
     "amountEq (tcpGain (d 60000) ⟨1, 2⟩) (d 30000) = true"),
    # FP9: s. 38.1(a), A supplied directly (A = 90,000 - 40,000).
    ("golden_fp9_threshold_transfer",
     "amountEq (thresholdTransfer (d 50000) ⟨1, 4⟩) (d 12500) = true"),
    # FP10: s. 39(8), individual 147% case.
    ("golden_fp10_unused_credit_loss",
     "amountEq (unusedCreditLoss (d 10000)) (d 14700) = true"),
    # FP11: s. 40(6.1) trust principal residence gain.
    ("golden_fp11_trust_pr_gain",
     "amountEq (trustPrGain61 (d 20000) (d 15000) (d 5000)) (d 30000) = true"),
    # FP12: s. 39.1(4) partnership share reduction cap.
    ("golden_fp12_reduction_cap_394",
     "amountEq (reductionCap394 (d 80000) (d 15000)) (d 25000) = true"),
]

INTERACTIONS = [
    ("combo_deferred_gain_never_exceeds_gain",
     "amountLe (deferredGain (d 120000) (d 90000)) (d 120000) = true"),
    ("combo_replacement_gain_floored_at_zero",
     "amountEq (replacementGain (d 500000) (d 300000) (d 450000) (d 60000)) (d 0) = true"),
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


CGD_FACTS = {
    "propInFlowThroughShareClass",
    "listedRolloverApplies",
    "giftingArrOrS98_3OrNonArmLength",
    "transferorReceivesTaxpayerShares",
    "sharesListedOrMutualFundCorp",
    "entitledToAdvantageOnGift",
    "giftOfS38_a1OrA2Property",
    "fxFluctuationGainOrLoss",
    "s39_1Or1_1WouldApply",
    "ownCapitalStockTransaction",
    "foreignCurrencyDebtObligation",
    "becameParkedObligation",
    "holderNonArmLengthOrSigInterestNow",
    "priorHolderArmLengthNoSigInterest",
    "mainPurposeAvoidS39_2",
    "borrowingFromCreditorAffiliateOrPartnership",
    "loanRepaidInWholeOrPart",
    "electionFiledJointlyByListedPersons",
    "taxpayerIssuedDebtObligation",
    "repurchasedInOpenMarketNormalManner",
    "disposedCanadianSecurityInYear",
    "electsPrescribedFormInReturn39_4",
    "isMutualFundCorpOrTrust",
    "withinS39_5ParasABFG",
    "creditNotDeductedPrecedingYear",
    "taxpayerIsIndividual",
    "taxpayerIsTrust",
    "badDebtDeductionS20_4_2PriorYear",
    "amountReceivedOnAccountOfDebt",
    "paidUnderCorpDebtGuarantee",
    "paidToArmLengthPerson",
    "corpWasSbcAtBothParaCTimes",
    "repaymentOfDescribedAssistanceAfterDisp",
    "s104_21DesignationByFlowThroughEntity",
    "acquiredByPartnershipAfterFeb22_1994Under97_2",
    "partnershipFiscalPeriodEndsInYear",
    "gainsFromPostFeb22_1994FteElectionOrAlloc",
    "ceasesToBeMemberShareholderOrBeneficiary",
    "giftOfNonQualifyingSecurityToQualifiedDonee",
    "exceptedGift",
    "claimInPrescribedFormWithReturn",
    "deemedGiftUnderS118_1_13BeforeYearEnd",
    "dispOfCdnResidentCorpSharesToCorp",
    "s84_1_2_31Or2_32ConditionsMet",
    "dispUnderQualifyingBusinessTransfer",
    "dispUnderQualifyingCoopConversion",
    "taxpayerIsCorporation",
    "propIsBondOrDebenture",
    "obligationIsExcludedPropForFaSurplus",
    "threePartiesRelatedUnder80_2j",
    "settlementIncludesOtherCommercialObligations",
    "computingFaExemptOrTaxableSurplus",
    "foreignAffiliateOfOtherTaxpayer",
    "chanceOrRightInLotteryOrPoolBettingS205",
    "controlledCorpControlledInYear",
    "prescribedCorpOrPlanShareOrSubstituted",
    "limitedPartnerOrAlwaysSpecifiedMember",
    "feb22_1994ExcludedInterestApplies",
    "memberOfProfessionalPartnershipAtPeriodEnd",
    "taxpayerIsGraduatedRateEstate",
    "electedInFiscalPeriodEndReturn",
    "s40_3_13LoanPaymentOrIndebtednessOccurs",
    "partOfDescribedSeries40_3_13",
    "mainReasonAvoidS40_3_1",
    "s40_3_14ParasAToDMet",
    "businessOrPropHeldFromFeb22_1994",
    "substantialCapitalContribOrDebtIncrease",
    "s40_3_16ParasAToDMet",
    "s40_3_18SuccessionOrDocCaseMet",
    "electedUnderS180_01_1",
    "dispInSuperficialLossParasCToG",
    "substitutedPropOwnedAtWindowEnd",
    "s40_3_3Applies",
    "corpAffiliatedAfterDisp",
    "distressPreferredOrExcludedProp",
    "s164_6ElectionCoversEstateLoss",
    "dispAfterCeasingCanadianResidency",
    "dividendsReceivedWhileNonResidentAfterAcq",
    "dispToIndividualUnderS70_6Or73_1",
    "ownedEnd1981AndContinuouslyFrom1982",
    "trustOwnedEnd2016AndContinuouslyFrom2017",
    "trustInPrincipalResSubparaC1_iii1",
    "firstDispByTrustAfter2016",
    "acquiredInSatisfactionOfTrustCapitalInterest",
    "s107_2Applies",
    "s107_4Applies",
    "nonResidentPerson",
    "s115ReadingTestsBCMet",
    "fxDebtFluctuationAfterPriorS111_12Realization",
    "s40_10Applies",
    "subpara38_a1_iOr_iiiApplies",
    "propInClass14_1ForBusiness",
    "s40_13ParasAToDMet",
    "s40_13Applies",
    "s40_15ParasAAndBMet",
    "s40_15Applies",
    "receivedOrReceivableBySpecifiedDate",
    "receivedOrReceivableAfterSpecifiedDate",
    "outlayPaidOrPayableBySpecifiedDate",
    "outlayPaidOrPayableAfterSpecifiedDate",
    "dispOfCovenantEasementUnder110_1_5Or118_1_12",
    "partDispSolelyFromTrustPaymentRight",
    "preventedOnlyByDispDefParasHI",
    "formerPropInS44_1ParaA",
    "formerPropInS44_1ParaB",
    "formerPropIsCorpShare",
    "replacementDisposedBeforeFormerDisp",
    "electsS44_1InAcqYearReturn",
    "s44_1ElectionInEffect",
    "afterDispOfFormerProp",
    "formerPropIsRealOrImmovable",
    "s73_3And73_3_1AppliedWithChild",
    "compensationDistributedToBeneficiaries",
    "electsS44_6InAcqYearReturn",
    "s44_7CaseAToCMet",
    "s44_1_10ExcludesCorp",
    "agreementInWriting",
    "commonShareIssuedToIndividual",
    "eachShareMeetsS44_1QdParasAToC",
    "s44_1_9Applies",
    "designatedInYearReturn44_1",
    "individualMadeQualifyingDispInYear",
    "acquiredOnDeathOfSpouseOrParent",
    "s44_1_4ParaAOrBMet",
    "acquiredOnMarriageOrClpSettlement",
    "eligibleSmallBusShareAndS73_1Applied",
    "newSharesSoleConsideration",
    "listed44_1RolloverApplied",
    "exchangedShareDispWasQualifyingDisp",
    "acquiredForS44_1_8ReasonAToC",
    "canadaActivityTest44_1_9Met",
    "corpWithinS44_1_10ParasAToD",
    "s44_1_12ParasABCMet",
}


def cf(x):
    return {"hasFact": x}


def cand(a, b):
    return {"and": [a, b]}


def cor(a, b):
    return {"or": [a, b]}


def cnot(a):
    return {"not": a}


def call(*xs):
    res = xs[0]
    for x in xs[1:]:
        res = cand(res, x)
    return res


def cany(*xs):
    res = xs[0]
    for x in xs[1:]:
        res = cor(res, x)
    return res


# Stage 4a typed CgDispCond predicates for all 89 conditional rules (0 string atoms).
CGD_CONDS = {
    "ITA-38.1-A": call(cf("propInFlowThroughShareClass"), cf("listedRolloverApplies"), cf("giftingArrOrS98_3OrNonArmLength")),
    "ITA-38.1-B": cand(cf("transferorReceivesTaxpayerShares"), cf("sharesListedOrMutualFundCorp")),
    "ITA-38.2": cand(cf("entitledToAdvantageOnGift"), cf("giftOfS38_a1OrA2Property")),
    "ITA-39-2": call(
        {"eventYearAfter": 1971},
        cf("fxFluctuationGainOrLoss"),
        cnot(cf("s39_1Or1_1WouldApply")),
        cnot(cf("ownCapitalStockTransaction")),
    ),
    "ITA-39-2.01": cand(cf("foreignCurrencyDebtObligation"), cf("becameParkedObligation")),
    "ITA-39-2.02": call(
        cf("holderNonArmLengthOrSigInterestNow"),
        cf("priorHolderArmLengthNoSigInterest"),
        cf("mainPurposeAvoidS39_2"),
    ),
    "ITA-39-2.1": cand(cf("borrowingFromCreditorAffiliateOrPartnership"), cf("loanRepaidInWholeOrPart")),
    "ITA-39-2.3": cand({"eventYearBefore": 2019}, cf("electionFiledJointlyByListedPersons")),
    "ITA-39-3A": call(cf("taxpayerIssuedDebtObligation"), cf("repurchasedInOpenMarketNormalManner"), {"eventYearAfter": 1971}),
    "ITA-39-3B": call(cf("taxpayerIssuedDebtObligation"), cf("repurchasedInOpenMarketNormalManner"), {"eventYearAfter": 1971}),
    "ITA-39-4": cand(cf("disposedCanadianSecurityInYear"), cf("electsPrescribedFormInReturn39_4")),
    "ITA-39-5": cand(cnot(cf("isMutualFundCorpOrTrust")), cf("withinS39_5ParasABFG")),
    "ITA-39-7": cf("creditNotDeductedPrecedingYear"),
    "ITA-39-8": cand(cf("creditNotDeductedPrecedingYear"), cf("taxpayerIsIndividual")),
    "ITA-39-9": cand(cf("taxpayerIsIndividual"), cnot(cf("taxpayerIsTrust"))),
    "ITA-39-10": cf("taxpayerIsTrust"),
    "ITA-39-11": cand(cf("badDebtDeductionS20_4_2PriorYear"), cf("amountReceivedOnAccountOfDebt")),
    "ITA-39-12": call(cf("paidUnderCorpDebtGuarantee"), cf("paidToArmLengthPerson"), cf("corpWasSbcAtBothParaCTimes")),
    "ITA-39-13": cf("repaymentOfDescribedAssistanceAfterDisp"),
    "ITA-39.1-1ECGB": {"eventYearBefore": 2005},
    "ITA-39.1-2": {"eventDateAfter": 19940222},
    "ITA-39.1-3": cf("s104_21DesignationByFlowThroughEntity"),
    "ITA-39.1-4": call(
        cnot(cf("acquiredByPartnershipAfterFeb22_1994Under97_2")),
        {"eventDateAfter": 19940222},
        cf("partnershipFiscalPeriodEndsInYear"),
    ),
    "ITA-39.1-6": cand({"eventDateAfter": 19940222}, cf("gainsFromPostFeb22_1994FteElectionOrAlloc")),
    "ITA-39.1-7": cf("ceasesToBeMemberShareholderOrBeneficiary"),
    "ITA-40-1.01": call(
        cf("giftOfNonQualifyingSecurityToQualifiedDonee"),
        cnot(cf("exceptedGift")),
        cf("claimInPrescribedFormWithReturn"),
        cnot(cf("deemedGiftUnderS118_1_13BeforeYearEnd")),
    ),
    "ITA-40-1.2": cand(cf("dispOfCdnResidentCorpSharesToCorp"), cf("s84_1_2_31Or2_32ConditionsMet")),
    "ITA-40-1.3": cf("dispUnderQualifyingBusinessTransfer"),
    "ITA-40-1.4": cf("dispUnderQualifyingCoopConversion"),
    "ITA-40-2D": cand(cf("taxpayerIsCorporation"), cf("propIsBondOrDebenture")),
    "ITA-40-2E1": cand(cnot(cf("obligationIsExcludedPropForFaSurplus")), cf("threePartiesRelatedUnder80_2j")),
    "ITA-40-2E2": cf("settlementIncludesOtherCommercialObligations"),
    "ITA-40-2E3": call(
        cf("computingFaExemptOrTaxableSurplus"),
        cf("foreignAffiliateOfOtherTaxpayer"),
        cf("obligationIsExcludedPropForFaSurplus"),
    ),
    "ITA-40-2F": cf("chanceOrRightInLotteryOrPoolBettingS205"),
    "ITA-40-2H": cand(cf("taxpayerIsCorporation"), cf("controlledCorpControlledInYear")),
    "ITA-40-2I": cf("prescribedCorpOrPlanShareOrSubstituted"),
    "ITA-40-3": {"s53_2ExceedsCostPlus53_1": True},
    "ITA-40-3.1": cand(cf("limitedPartnerOrAlwaysSpecifiedMember"), cnot(cf("feb22_1994ExcludedInterestApplies"))),
    "ITA-40-3.11": cf("memberOfProfessionalPartnershipAtPeriodEnd"),
    "ITA-40-3.12": cand(
        cany(
            cf("taxpayerIsCorporation"),
            cand(cf("taxpayerIsIndividual"), cnot(cf("taxpayerIsTrust"))),
            cf("taxpayerIsGraduatedRateEstate"),
        ),
        cf("electedInFiscalPeriodEndReturn"),
    ),
    "ITA-40-3.13": call(
        {"eventDateAfter": 19940221},
        cf("s40_3_13LoanPaymentOrIndebtednessOccurs"),
        cf("partOfDescribedSeries40_3_13"),
    ),
    "ITA-40-3.131": cf("mainReasonAvoidS40_3_1"),
    "ITA-40-3.14": cand(cf("s40_3_14ParasAToDMet"), {"yearsAfterTimeAtMost": 3}),
    "ITA-40-3.15": cand(cf("businessOrPropHeldFromFeb22_1994"), cnot(cf("substantialCapitalContribOrDebtIncrease"))),
    "ITA-40-3.16": cf("s40_3_16ParasAToDMet"),
    "ITA-40-3.18": cand({"eventDateAfter": 19940222}, cf("s40_3_18SuccessionOrDocCaseMet")),
    "ITA-40-3.21": cf("electedUnderS180_01_1"),
    "ITA-40-3.3": call(
        cnot(cf("dispInSuperficialLossParasCToG")),
        {"daysFromDispAtMost": 30},
        cf("substitutedPropOwnedAtWindowEnd"),
    ),
    "ITA-40-3.4": cf("s40_3_3Applies"),
    "ITA-40-3.6": cand(cf("corpAffiliatedAfterDisp"), cnot(cf("distressPreferredOrExcludedProp"))),
    "ITA-40-3.61": cf("s164_6ElectionCoversEstateLoss"),
    "ITA-40-3.7": cand(cf("dispAfterCeasingCanadianResidency"), cf("dividendsReceivedWhileNonResidentAfterAcq")),
    "ITA-40-4": cand({"eventYearAfter": 1971}, cf("dispToIndividualUnderS70_6Or73_1")),
    "ITA-40-6": cf("ownedEnd1981AndContinuouslyFrom1982"),
    "ITA-40-6.1": call(
        cf("trustOwnedEnd2016AndContinuouslyFrom2017"),
        cnot(cf("trustInPrincipalResSubparaC1_iii1")),
        {"eventYearAfter": 2016},
        cf("firstDispByTrustAfter2016"),
    ),
    "ITA-40-7": call(cf("acquiredInSatisfactionOfTrustCapitalInterest"), cf("s107_2Applies"), cnot(cf("s107_4Applies"))),
    "ITA-40-9": call(cf("nonResidentPerson"), {"eventDateBefore": 19950427}, cf("s115ReadingTestsBCMet")),
    "ITA-40-10": cf("fxDebtFluctuationAfterPriorS111_12Realization"),
    "ITA-40-11": cf("s40_10Applies"),
    "ITA-40-12": cand(cf("propInFlowThroughShareClass"), cf("subpara38_a1_iOr_iiiApplies")),
    "ITA-40-13": cand(cf("propInClass14_1ForBusiness"), cf("s40_13ParasAToDMet")),
    "ITA-40-14": cf("s40_13Applies"),
    "ITA-40-15": call(cf("taxpayerIsIndividual"), cf("propInClass14_1ForBusiness"), cf("s40_15ParasAAndBMet")),
    "ITA-40-16": cf("s40_15Applies"),
    "ITA-42-1A": cor(cf("receivedOrReceivableBySpecifiedDate"), cf("receivedOrReceivableAfterSpecifiedDate")),
    "ITA-42-1B": cor(cf("outlayPaidOrPayableBySpecifiedDate"), cf("outlayPaidOrPayableAfterSpecifiedDate")),
    "ITA-43-2": cf("dispOfCovenantEasementUnder110_1_5Or118_1_12"),
    "ITA-43-3": cand(cf("partDispSolelyFromTrustPaymentRight"), cf("preventedOnlyByDispDefParasHI")),
    "ITA-44-1": call(
        cor(
            cand(cf("formerPropInS44_1ParaA"), {"s44ParaAWindowMet": True}),
            cand(cf("formerPropInS44_1ParaB"), {"s44OtherWindowMet": True}),
        ),
        cnot(cf("formerPropIsCorpShare")),
        cnot(cf("replacementDisposedBeforeFormerDisp")),
        cf("electsS44_1InAcqYearReturn"),
    ),
    "ITA-44-1E": cf("s44_1ElectionInEffect"),
    "ITA-44-1F": cand(cf("s44_1ElectionInEffect"), cf("afterDispOfFormerProp")),
    "ITA-44-1.1": cand(cf("formerPropIsRealOrImmovable"), cf("s73_3And73_3_1AppliedWithChild")),
    "ITA-44-3": cf("compensationDistributedToBeneficiaries"),
    "ITA-44-6": cf("electsS44_6InAcqYearReturn"),
    "ITA-44-7": cf("s44_7CaseAToCMet"),
    "ITA-44.1-ABC": cnot(cf("s44_1_10ExcludesCorp")),
    "ITA-44.1-EPA": cand(cf("agreementInWriting"), {"daysAfterReceiptAtMost": 60}),
    "ITA-44.1-ESBCS": cand(cf("commonShareIssuedToIndividual"), {"carryingValueAtMost": 100000000}),
    "ITA-44.1-QD": cand(cf("eachShareMeetsS44_1QdParasAToC"), cf("s44_1_9Applies")),
    "ITA-44.1-RS": cand({"acqInDispOrFollowingYear": True}, cf("designatedInYearReturn44_1")),
    "ITA-44.1-2": cf("individualMadeQualifyingDispInYear"),
    "ITA-44.1-4": cand(cf("acquiredOnDeathOfSpouseOrParent"), cf("s44_1_4ParaAOrBMet")),
    "ITA-44.1-5": cand(cf("acquiredOnMarriageOrClpSettlement"), cf("eligibleSmallBusShareAndS73_1Applied")),
    "ITA-44.1-6": call(cf("newSharesSoleConsideration"), cf("listed44_1RolloverApplied"), {"proceedsEqualTotalAcb": True}),
    "ITA-44.1-7": call(
        cf("newSharesSoleConsideration"),
        cf("listed44_1RolloverApplied"),
        {"proceedsEqualTotalAcb": True},
        cf("exchangedShareDispWasQualifyingDisp"),
    ),
    "ITA-44.1-8": cand({"monthsBeforeTimeAtMost": 36}, cf("acquiredForS44_1_8ReasonAToC")),
    "ITA-44.1-9": cf("canadaActivityTest44_1_9Met"),
    "ITA-44.1-10": cf("corpWithinS44_1_10ParasAToD"),
    "ITA-44.1-12": cf("s44_1_12ParasABCMet"),
}

# Kernel-checked decide theorems covering all 89 lifted rules + numeric/date boundaries.
COND_CASES = [
    # ss. 38.1, 38.2
    ("cond_cgd_38_1_a_true", "evalRuleCgDispCond rule_ITA_38_1_A { facts := [.propInFlowThroughShareClass, .listedRolloverApplies, .giftingArrOrS98_3OrNonArmLength] } = true"),
    ("cond_cgd_38_1_a_false", "evalRuleCgDispCond rule_ITA_38_1_A { facts := [.propInFlowThroughShareClass, .listedRolloverApplies] } = false"),
    ("cond_cgd_38_1_b_true", "evalRuleCgDispCond rule_ITA_38_1_B { facts := [.transferorReceivesTaxpayerShares, .sharesListedOrMutualFundCorp] } = true"),
    ("cond_cgd_38_1_b_false", "evalRuleCgDispCond rule_ITA_38_1_B { facts := [.transferorReceivesTaxpayerShares] } = false"),
    ("cond_cgd_38_2_true", "evalRuleCgDispCond rule_ITA_38_2 { facts := [.entitledToAdvantageOnGift, .giftOfS38_a1OrA2Property] } = true"),
    ("cond_cgd_38_2_false", "evalRuleCgDispCond rule_ITA_38_2 { facts := [.entitledToAdvantageOnGift] } = false"),
    # s. 39(2)-(13)
    ("cond_cgd_39_2_post1971_true", "evalRuleCgDispCond rule_ITA_39_2 { eventYear := 1972, facts := [.fxFluctuationGainOrLoss] } = true"),
    ("cond_cgd_39_2_1971_false", "evalRuleCgDispCond rule_ITA_39_2 { eventYear := 1971, facts := [.fxFluctuationGainOrLoss] } = false"),
    ("cond_cgd_39_2_own_stock_false", "evalRuleCgDispCond rule_ITA_39_2 { eventYear := 2025, facts := [.fxFluctuationGainOrLoss, .ownCapitalStockTransaction] } = false"),
    ("cond_cgd_39_2_01_true", "evalRuleCgDispCond rule_ITA_39_2_01 { facts := [.foreignCurrencyDebtObligation, .becameParkedObligation] } = true"),
    ("cond_cgd_39_2_01_false", "evalRuleCgDispCond rule_ITA_39_2_01 { facts := [.foreignCurrencyDebtObligation] } = false"),
    ("cond_cgd_39_2_02_true", "evalRuleCgDispCond rule_ITA_39_2_02 { facts := [.holderNonArmLengthOrSigInterestNow, .priorHolderArmLengthNoSigInterest, .mainPurposeAvoidS39_2] } = true"),
    ("cond_cgd_39_2_02_false", "evalRuleCgDispCond rule_ITA_39_2_02 { facts := [.holderNonArmLengthOrSigInterestNow, .priorHolderArmLengthNoSigInterest] } = false"),
    ("cond_cgd_39_2_1_true", "evalRuleCgDispCond rule_ITA_39_2_1 { facts := [.borrowingFromCreditorAffiliateOrPartnership, .loanRepaidInWholeOrPart] } = true"),
    ("cond_cgd_39_2_1_false", "evalRuleCgDispCond rule_ITA_39_2_1 { facts := [.borrowingFromCreditorAffiliateOrPartnership] } = false"),
    ("cond_cgd_39_2_3_2018_true", "evalRuleCgDispCond rule_ITA_39_2_3 { eventYear := 2018, facts := [.electionFiledJointlyByListedPersons] } = true"),
    ("cond_cgd_39_2_3_2019_false", "evalRuleCgDispCond rule_ITA_39_2_3 { eventYear := 2019, facts := [.electionFiledJointlyByListedPersons] } = false"),
    ("cond_cgd_39_2_3_zero_false", "evalRuleCgDispCond rule_ITA_39_2_3 { eventYear := 0, facts := [.electionFiledJointlyByListedPersons] } = false"),
    ("cond_cgd_39_3a_true", "evalRuleCgDispCond rule_ITA_39_3A { eventYear := 2025, facts := [.taxpayerIssuedDebtObligation, .repurchasedInOpenMarketNormalManner] } = true"),
    ("cond_cgd_39_3a_1971_false", "evalRuleCgDispCond rule_ITA_39_3A { eventYear := 1971, facts := [.taxpayerIssuedDebtObligation, .repurchasedInOpenMarketNormalManner] } = false"),
    ("cond_cgd_39_3b_true", "evalRuleCgDispCond rule_ITA_39_3B { eventYear := 2025, facts := [.taxpayerIssuedDebtObligation, .repurchasedInOpenMarketNormalManner] } = true"),
    ("cond_cgd_39_3b_false", "evalRuleCgDispCond rule_ITA_39_3B { eventYear := 2025, facts := [.taxpayerIssuedDebtObligation] } = false"),
    ("cond_cgd_39_4_true", "evalRuleCgDispCond rule_ITA_39_4 { facts := [.disposedCanadianSecurityInYear, .electsPrescribedFormInReturn39_4] } = true"),
    ("cond_cgd_39_4_false", "evalRuleCgDispCond rule_ITA_39_4 { facts := [.disposedCanadianSecurityInYear] } = false"),
    ("cond_cgd_39_5_trader_true", "evalRuleCgDispCond rule_ITA_39_5 { facts := [.withinS39_5ParasABFG] } = true"),
    ("cond_cgd_39_5_mfc_exempt_false", "evalRuleCgDispCond rule_ITA_39_5 { facts := [.isMutualFundCorpOrTrust, .withinS39_5ParasABFG] } = false"),
    ("cond_cgd_39_7_true", "evalRuleCgDispCond rule_ITA_39_7 { facts := [.creditNotDeductedPrecedingYear] } = true"),
    ("cond_cgd_39_7_false", "evalRuleCgDispCond rule_ITA_39_7 {} = false"),
    ("cond_cgd_39_8_indiv_true", "evalRuleCgDispCond rule_ITA_39_8 { facts := [.creditNotDeductedPrecedingYear, .taxpayerIsIndividual] } = true"),
    ("cond_cgd_39_8_corp_false", "evalRuleCgDispCond rule_ITA_39_8 { facts := [.creditNotDeductedPrecedingYear] } = false"),
    ("cond_cgd_39_9_indiv_true", "evalRuleCgDispCond rule_ITA_39_9 { facts := [.taxpayerIsIndividual] } = true"),
    ("cond_cgd_39_9_trust_false", "evalRuleCgDispCond rule_ITA_39_9 { facts := [.taxpayerIsIndividual, .taxpayerIsTrust] } = false"),
    ("cond_cgd_39_10_trust_true", "evalRuleCgDispCond rule_ITA_39_10 { facts := [.taxpayerIsTrust] } = true"),
    ("cond_cgd_39_10_false", "evalRuleCgDispCond rule_ITA_39_10 {} = false"),
    ("cond_cgd_39_11_true", "evalRuleCgDispCond rule_ITA_39_11 { facts := [.badDebtDeductionS20_4_2PriorYear, .amountReceivedOnAccountOfDebt] } = true"),
    ("cond_cgd_39_11_false", "evalRuleCgDispCond rule_ITA_39_11 { facts := [.badDebtDeductionS20_4_2PriorYear] } = false"),
    ("cond_cgd_39_12_true", "evalRuleCgDispCond rule_ITA_39_12 { facts := [.paidUnderCorpDebtGuarantee, .paidToArmLengthPerson, .corpWasSbcAtBothParaCTimes] } = true"),
    ("cond_cgd_39_12_false", "evalRuleCgDispCond rule_ITA_39_12 { facts := [.paidUnderCorpDebtGuarantee, .paidToArmLengthPerson] } = false"),
    ("cond_cgd_39_13_true", "evalRuleCgDispCond rule_ITA_39_13 { facts := [.repaymentOfDescribedAssistanceAfterDisp] } = true"),
    ("cond_cgd_39_13_false", "evalRuleCgDispCond rule_ITA_39_13 {} = false"),
    # s. 39.1
    ("cond_cgd_39_1_ecgb_2004_true", "evalRuleCgDispCond rule_ITA_39_1_1ECGB { eventYear := 2004 } = true"),
    ("cond_cgd_39_1_ecgb_2005_false", "evalRuleCgDispCond rule_ITA_39_1_1ECGB { eventYear := 2005 } = false"),
    ("cond_cgd_39_1_2_post_feb22_true", "evalRuleCgDispCond rule_ITA_39_1_2 { eventYyyymmdd := 19940223 } = true"),
    ("cond_cgd_39_1_2_on_feb22_false", "evalRuleCgDispCond rule_ITA_39_1_2 { eventYyyymmdd := 19940222 } = false"),
    ("cond_cgd_39_1_3_true", "evalRuleCgDispCond rule_ITA_39_1_3 { facts := [.s104_21DesignationByFlowThroughEntity] } = true"),
    ("cond_cgd_39_1_3_false", "evalRuleCgDispCond rule_ITA_39_1_3 {} = false"),
    ("cond_cgd_39_1_4_true", "evalRuleCgDispCond rule_ITA_39_1_4 { eventYyyymmdd := 19941231, facts := [.partnershipFiscalPeriodEndsInYear] } = true"),
    ("cond_cgd_39_1_4_s97_2_excluded", "evalRuleCgDispCond rule_ITA_39_1_4 { eventYyyymmdd := 19941231, facts := [.partnershipFiscalPeriodEndsInYear, .acquiredByPartnershipAfterFeb22_1994Under97_2] } = false"),
    ("cond_cgd_39_1_6_true", "evalRuleCgDispCond rule_ITA_39_1_6 { eventYyyymmdd := 19940223, facts := [.gainsFromPostFeb22_1994FteElectionOrAlloc] } = true"),
    ("cond_cgd_39_1_6_false", "evalRuleCgDispCond rule_ITA_39_1_6 { eventYyyymmdd := 19940222, facts := [.gainsFromPostFeb22_1994FteElectionOrAlloc] } = false"),
    ("cond_cgd_39_1_7_true", "evalRuleCgDispCond rule_ITA_39_1_7 { facts := [.ceasesToBeMemberShareholderOrBeneficiary] } = true"),
    ("cond_cgd_39_1_7_false", "evalRuleCgDispCond rule_ITA_39_1_7 {} = false"),
    # s. 40(1.01)-(2)
    ("cond_cgd_40_1_01_true", "evalRuleCgDispCond rule_ITA_40_1_01 { facts := [.giftOfNonQualifyingSecurityToQualifiedDonee, .claimInPrescribedFormWithReturn] } = true"),
    ("cond_cgd_40_1_01_excepted_false", "evalRuleCgDispCond rule_ITA_40_1_01 { facts := [.giftOfNonQualifyingSecurityToQualifiedDonee, .claimInPrescribedFormWithReturn, .exceptedGift] } = false"),
    ("cond_cgd_40_1_2_true", "evalRuleCgDispCond rule_ITA_40_1_2 { facts := [.dispOfCdnResidentCorpSharesToCorp, .s84_1_2_31Or2_32ConditionsMet] } = true"),
    ("cond_cgd_40_1_2_false", "evalRuleCgDispCond rule_ITA_40_1_2 { facts := [.dispOfCdnResidentCorpSharesToCorp] } = false"),
    ("cond_cgd_40_1_3_true", "evalRuleCgDispCond rule_ITA_40_1_3 { facts := [.dispUnderQualifyingBusinessTransfer] } = true"),
    ("cond_cgd_40_1_3_false", "evalRuleCgDispCond rule_ITA_40_1_3 {} = false"),
    ("cond_cgd_40_1_4_true", "evalRuleCgDispCond rule_ITA_40_1_4 { facts := [.dispUnderQualifyingCoopConversion] } = true"),
    ("cond_cgd_40_1_4_false", "evalRuleCgDispCond rule_ITA_40_1_4 {} = false"),
    ("cond_cgd_40_2d_true", "evalRuleCgDispCond rule_ITA_40_2D { facts := [.taxpayerIsCorporation, .propIsBondOrDebenture] } = true"),
    ("cond_cgd_40_2d_false", "evalRuleCgDispCond rule_ITA_40_2D { facts := [.propIsBondOrDebenture] } = false"),
    ("cond_cgd_40_2e1_true", "evalRuleCgDispCond rule_ITA_40_2E1 { facts := [.threePartiesRelatedUnder80_2j] } = true"),
    ("cond_cgd_40_2e1_excluded_false", "evalRuleCgDispCond rule_ITA_40_2E1 { facts := [.threePartiesRelatedUnder80_2j, .obligationIsExcludedPropForFaSurplus] } = false"),
    ("cond_cgd_40_2e2_true", "evalRuleCgDispCond rule_ITA_40_2E2 { facts := [.settlementIncludesOtherCommercialObligations] } = true"),
    ("cond_cgd_40_2e2_false", "evalRuleCgDispCond rule_ITA_40_2E2 {} = false"),
    ("cond_cgd_40_2e3_true", "evalRuleCgDispCond rule_ITA_40_2E3 { facts := [.computingFaExemptOrTaxableSurplus, .foreignAffiliateOfOtherTaxpayer, .obligationIsExcludedPropForFaSurplus] } = true"),
    ("cond_cgd_40_2e3_false", "evalRuleCgDispCond rule_ITA_40_2E3 { facts := [.computingFaExemptOrTaxableSurplus, .foreignAffiliateOfOtherTaxpayer] } = false"),
    ("cond_cgd_40_2f_true", "evalRuleCgDispCond rule_ITA_40_2F { facts := [.chanceOrRightInLotteryOrPoolBettingS205] } = true"),
    ("cond_cgd_40_2f_false", "evalRuleCgDispCond rule_ITA_40_2F {} = false"),
    ("cond_cgd_40_2h_true", "evalRuleCgDispCond rule_ITA_40_2H { facts := [.taxpayerIsCorporation, .controlledCorpControlledInYear] } = true"),
    ("cond_cgd_40_2h_false", "evalRuleCgDispCond rule_ITA_40_2H { facts := [.controlledCorpControlledInYear] } = false"),
    ("cond_cgd_40_2i_true", "evalRuleCgDispCond rule_ITA_40_2I { facts := [.prescribedCorpOrPlanShareOrSubstituted] } = true"),
    ("cond_cgd_40_2i_false", "evalRuleCgDispCond rule_ITA_40_2I {} = false"),
    # s. 40(3)-(16)
    ("cond_cgd_40_3_negative_acb_true", "evalRuleCgDispCond rule_ITA_40_3 { costPlus53_1Cents := 1000, s53_2DeductionsCents := 1001 } = true"),
    ("cond_cgd_40_3_equal_false", "evalRuleCgDispCond rule_ITA_40_3 { costPlus53_1Cents := 1000, s53_2DeductionsCents := 1000 } = false"),
    ("cond_cgd_40_3_1_true", "evalRuleCgDispCond rule_ITA_40_3_1 { facts := [.limitedPartnerOrAlwaysSpecifiedMember] } = true"),
    ("cond_cgd_40_3_1_excluded_false", "evalRuleCgDispCond rule_ITA_40_3_1 { facts := [.limitedPartnerOrAlwaysSpecifiedMember, .feb22_1994ExcludedInterestApplies] } = false"),
    ("cond_cgd_40_3_11_true", "evalRuleCgDispCond rule_ITA_40_3_11 { facts := [.memberOfProfessionalPartnershipAtPeriodEnd] } = true"),
    ("cond_cgd_40_3_11_false", "evalRuleCgDispCond rule_ITA_40_3_11 {} = false"),
    ("cond_cgd_40_3_12_gre_true", "evalRuleCgDispCond rule_ITA_40_3_12 { facts := [.taxpayerIsGraduatedRateEstate, .electedInFiscalPeriodEndReturn] } = true"),
    ("cond_cgd_40_3_12_non_gre_trust_false", "evalRuleCgDispCond rule_ITA_40_3_12 { facts := [.taxpayerIsIndividual, .taxpayerIsTrust, .electedInFiscalPeriodEndReturn] } = false"),
    ("cond_cgd_40_3_13_post_feb21_true", "evalRuleCgDispCond rule_ITA_40_3_13 { eventYyyymmdd := 19940222, facts := [.s40_3_13LoanPaymentOrIndebtednessOccurs, .partOfDescribedSeries40_3_13] } = true"),
    ("cond_cgd_40_3_13_on_feb21_false", "evalRuleCgDispCond rule_ITA_40_3_13 { eventYyyymmdd := 19940221, facts := [.s40_3_13LoanPaymentOrIndebtednessOccurs, .partOfDescribedSeries40_3_13] } = false"),
    ("cond_cgd_40_3_131_true", "evalRuleCgDispCond rule_ITA_40_3_131 { facts := [.mainReasonAvoidS40_3_1] } = true"),
    ("cond_cgd_40_3_131_false", "evalRuleCgDispCond rule_ITA_40_3_131 {} = false"),
    ("cond_cgd_40_3_14_yr3_true", "evalRuleCgDispCond rule_ITA_40_3_14 { yearsAfterTime := 3, facts := [.s40_3_14ParasAToDMet] } = true"),
    ("cond_cgd_40_3_14_yr4_false", "evalRuleCgDispCond rule_ITA_40_3_14 { yearsAfterTime := 4, facts := [.s40_3_14ParasAToDMet] } = false"),
    ("cond_cgd_40_3_15_true", "evalRuleCgDispCond rule_ITA_40_3_15 { facts := [.businessOrPropHeldFromFeb22_1994] } = true"),
    ("cond_cgd_40_3_15_contrib_false", "evalRuleCgDispCond rule_ITA_40_3_15 { facts := [.businessOrPropHeldFromFeb22_1994, .substantialCapitalContribOrDebtIncrease] } = false"),
    ("cond_cgd_40_3_16_true", "evalRuleCgDispCond rule_ITA_40_3_16 { facts := [.s40_3_16ParasAToDMet] } = true"),
    ("cond_cgd_40_3_16_false", "evalRuleCgDispCond rule_ITA_40_3_16 {} = false"),
    ("cond_cgd_40_3_18_true", "evalRuleCgDispCond rule_ITA_40_3_18 { eventYyyymmdd := 19940223, facts := [.s40_3_18SuccessionOrDocCaseMet] } = true"),
    ("cond_cgd_40_3_18_false", "evalRuleCgDispCond rule_ITA_40_3_18 { eventYyyymmdd := 19940222, facts := [.s40_3_18SuccessionOrDocCaseMet] } = false"),
    ("cond_cgd_40_3_21_true", "evalRuleCgDispCond rule_ITA_40_3_21 { facts := [.electedUnderS180_01_1] } = true"),
    ("cond_cgd_40_3_21_false", "evalRuleCgDispCond rule_ITA_40_3_21 {} = false"),
    ("cond_cgd_40_3_3_day30_true", "evalRuleCgDispCond rule_ITA_40_3_3 { daysFromDisposition := 30, facts := [.substitutedPropOwnedAtWindowEnd] } = true"),
    ("cond_cgd_40_3_3_day31_false", "evalRuleCgDispCond rule_ITA_40_3_3 { daysFromDisposition := 31, facts := [.substitutedPropOwnedAtWindowEnd] } = false"),
    ("cond_cgd_40_3_3_carveout_false", "evalRuleCgDispCond rule_ITA_40_3_3 { daysFromDisposition := 10, facts := [.substitutedPropOwnedAtWindowEnd, .dispInSuperficialLossParasCToG] } = false"),
    ("cond_cgd_40_3_4_true", "evalRuleCgDispCond rule_ITA_40_3_4 { facts := [.s40_3_3Applies] } = true"),
    ("cond_cgd_40_3_4_false", "evalRuleCgDispCond rule_ITA_40_3_4 {} = false"),
    ("cond_cgd_40_3_6_true", "evalRuleCgDispCond rule_ITA_40_3_6 { facts := [.corpAffiliatedAfterDisp] } = true"),
    ("cond_cgd_40_3_6_distress_false", "evalRuleCgDispCond rule_ITA_40_3_6 { facts := [.corpAffiliatedAfterDisp, .distressPreferredOrExcludedProp] } = false"),
    ("cond_cgd_40_3_61_true", "evalRuleCgDispCond rule_ITA_40_3_61 { facts := [.s164_6ElectionCoversEstateLoss] } = true"),
    ("cond_cgd_40_3_61_false", "evalRuleCgDispCond rule_ITA_40_3_61 {} = false"),
    ("cond_cgd_40_3_7_true", "evalRuleCgDispCond rule_ITA_40_3_7 { facts := [.dispAfterCeasingCanadianResidency, .dividendsReceivedWhileNonResidentAfterAcq] } = true"),
    ("cond_cgd_40_3_7_false", "evalRuleCgDispCond rule_ITA_40_3_7 { facts := [.dispAfterCeasingCanadianResidency] } = false"),
    ("cond_cgd_40_4_true", "evalRuleCgDispCond rule_ITA_40_4 { eventYear := 2025, facts := [.dispToIndividualUnderS70_6Or73_1] } = true"),
    ("cond_cgd_40_4_1971_false", "evalRuleCgDispCond rule_ITA_40_4 { eventYear := 1971, facts := [.dispToIndividualUnderS70_6Or73_1] } = false"),
    ("cond_cgd_40_6_true", "evalRuleCgDispCond rule_ITA_40_6 { facts := [.ownedEnd1981AndContinuouslyFrom1982] } = true"),
    ("cond_cgd_40_6_false", "evalRuleCgDispCond rule_ITA_40_6 {} = false"),
    ("cond_cgd_40_6_1_2017_true", "evalRuleCgDispCond rule_ITA_40_6_1 { eventYear := 2017, facts := [.trustOwnedEnd2016AndContinuouslyFrom2017, .firstDispByTrustAfter2016] } = true"),
    ("cond_cgd_40_6_1_2016_false", "evalRuleCgDispCond rule_ITA_40_6_1 { eventYear := 2016, facts := [.trustOwnedEnd2016AndContinuouslyFrom2017, .firstDispByTrustAfter2016] } = false"),
    ("cond_cgd_40_7_true", "evalRuleCgDispCond rule_ITA_40_7 { facts := [.acquiredInSatisfactionOfTrustCapitalInterest, .s107_2Applies] } = true"),
    ("cond_cgd_40_7_s107_4_false", "evalRuleCgDispCond rule_ITA_40_7 { facts := [.acquiredInSatisfactionOfTrustCapitalInterest, .s107_2Applies, .s107_4Applies] } = false"),
    ("cond_cgd_40_9_pre_apr27_1995_true", "evalRuleCgDispCond rule_ITA_40_9 { eventYyyymmdd := 19950426, facts := [.nonResidentPerson, .s115ReadingTestsBCMet] } = true"),
    ("cond_cgd_40_9_on_apr27_1995_false", "evalRuleCgDispCond rule_ITA_40_9 { eventYyyymmdd := 19950427, facts := [.nonResidentPerson, .s115ReadingTestsBCMet] } = false"),
    ("cond_cgd_40_10_true", "evalRuleCgDispCond rule_ITA_40_10 { facts := [.fxDebtFluctuationAfterPriorS111_12Realization] } = true"),
    ("cond_cgd_40_10_false", "evalRuleCgDispCond rule_ITA_40_10 {} = false"),
    ("cond_cgd_40_11_true", "evalRuleCgDispCond rule_ITA_40_11 { facts := [.s40_10Applies] } = true"),
    ("cond_cgd_40_11_false", "evalRuleCgDispCond rule_ITA_40_11 {} = false"),
    ("cond_cgd_40_12_true", "evalRuleCgDispCond rule_ITA_40_12 { facts := [.propInFlowThroughShareClass, .subpara38_a1_iOr_iiiApplies] } = true"),
    ("cond_cgd_40_12_false", "evalRuleCgDispCond rule_ITA_40_12 { facts := [.propInFlowThroughShareClass] } = false"),
    ("cond_cgd_40_13_true", "evalRuleCgDispCond rule_ITA_40_13 { facts := [.propInClass14_1ForBusiness, .s40_13ParasAToDMet] } = true"),
    ("cond_cgd_40_13_false", "evalRuleCgDispCond rule_ITA_40_13 { facts := [.propInClass14_1ForBusiness] } = false"),
    ("cond_cgd_40_14_true", "evalRuleCgDispCond rule_ITA_40_14 { facts := [.s40_13Applies] } = true"),
    ("cond_cgd_40_14_false", "evalRuleCgDispCond rule_ITA_40_14 {} = false"),
    ("cond_cgd_40_15_true", "evalRuleCgDispCond rule_ITA_40_15 { facts := [.taxpayerIsIndividual, .propInClass14_1ForBusiness, .s40_15ParasAAndBMet] } = true"),
    ("cond_cgd_40_15_false", "evalRuleCgDispCond rule_ITA_40_15 { facts := [.propInClass14_1ForBusiness, .s40_15ParasAAndBMet] } = false"),
    ("cond_cgd_40_16_true", "evalRuleCgDispCond rule_ITA_40_16 { facts := [.s40_15Applies] } = true"),
    ("cond_cgd_40_16_false", "evalRuleCgDispCond rule_ITA_40_16 {} = false"),
    # ss. 42, 43
    ("cond_cgd_42_1a_by_date_true", "evalRuleCgDispCond rule_ITA_42_1A { facts := [.receivedOrReceivableBySpecifiedDate] } = true"),
    ("cond_cgd_42_1a_after_date_true", "evalRuleCgDispCond rule_ITA_42_1A { facts := [.receivedOrReceivableAfterSpecifiedDate] } = true"),
    ("cond_cgd_42_1a_false", "evalRuleCgDispCond rule_ITA_42_1A {} = false"),
    ("cond_cgd_42_1b_by_date_true", "evalRuleCgDispCond rule_ITA_42_1B { facts := [.outlayPaidOrPayableBySpecifiedDate] } = true"),
    ("cond_cgd_42_1b_after_date_true", "evalRuleCgDispCond rule_ITA_42_1B { facts := [.outlayPaidOrPayableAfterSpecifiedDate] } = true"),
    ("cond_cgd_42_1b_false", "evalRuleCgDispCond rule_ITA_42_1B {} = false"),
    ("cond_cgd_43_2_true", "evalRuleCgDispCond rule_ITA_43_2 { facts := [.dispOfCovenantEasementUnder110_1_5Or118_1_12] } = true"),
    ("cond_cgd_43_2_false", "evalRuleCgDispCond rule_ITA_43_2 {} = false"),
    ("cond_cgd_43_3_true", "evalRuleCgDispCond rule_ITA_43_3 { facts := [.partDispSolelyFromTrustPaymentRight, .preventedOnlyByDispDefParasHI] } = true"),
    ("cond_cgd_43_3_false", "evalRuleCgDispCond rule_ITA_43_3 { facts := [.partDispSolelyFromTrustPaymentRight] } = false"),
    # s. 44
    ("cond_cgd_44_1_para_a_24m_true", "evalRuleCgDispCond rule_ITA_44_1 { monthsAfterInitialYearEnd := 24, taxYearsAfterInitialYear := 3, facts := [.formerPropInS44_1ParaA, .electsS44_1InAcqYearReturn] } = true"),
    ("cond_cgd_44_1_para_a_late_false", "evalRuleCgDispCond rule_ITA_44_1 { monthsAfterInitialYearEnd := 25, taxYearsAfterInitialYear := 3, facts := [.formerPropInS44_1ParaA, .electsS44_1InAcqYearReturn] } = false"),
    ("cond_cgd_44_1_para_b_12m_true", "evalRuleCgDispCond rule_ITA_44_1 { monthsAfterInitialYearEnd := 12, taxYearsAfterInitialYear := 2, facts := [.formerPropInS44_1ParaB, .electsS44_1InAcqYearReturn] } = true"),
    ("cond_cgd_44_1_share_excluded_false", "evalRuleCgDispCond rule_ITA_44_1 { monthsAfterInitialYearEnd := 6, taxYearsAfterInitialYear := 1, facts := [.formerPropInS44_1ParaB, .formerPropIsCorpShare, .electsS44_1InAcqYearReturn] } = false"),
    ("cond_cgd_44_1e_true", "evalRuleCgDispCond rule_ITA_44_1E { facts := [.s44_1ElectionInEffect] } = true"),
    ("cond_cgd_44_1e_false", "evalRuleCgDispCond rule_ITA_44_1E {} = false"),
    ("cond_cgd_44_1f_true", "evalRuleCgDispCond rule_ITA_44_1F { facts := [.s44_1ElectionInEffect, .afterDispOfFormerProp] } = true"),
    ("cond_cgd_44_1f_false", "evalRuleCgDispCond rule_ITA_44_1F { facts := [.s44_1ElectionInEffect] } = false"),
    ("cond_cgd_44_1_1_true", "evalRuleCgDispCond rule_ITA_44_1_1 { facts := [.formerPropIsRealOrImmovable, .s73_3And73_3_1AppliedWithChild] } = true"),
    ("cond_cgd_44_1_1_false", "evalRuleCgDispCond rule_ITA_44_1_1 { facts := [.formerPropIsRealOrImmovable] } = false"),
    ("cond_cgd_44_3_true", "evalRuleCgDispCond rule_ITA_44_3 { facts := [.compensationDistributedToBeneficiaries] } = true"),
    ("cond_cgd_44_3_false", "evalRuleCgDispCond rule_ITA_44_3 {} = false"),
    ("cond_cgd_44_6_true", "evalRuleCgDispCond rule_ITA_44_6 { facts := [.electsS44_6InAcqYearReturn] } = true"),
    ("cond_cgd_44_6_false", "evalRuleCgDispCond rule_ITA_44_6 {} = false"),
    ("cond_cgd_44_7_true", "evalRuleCgDispCond rule_ITA_44_7 { facts := [.s44_7CaseAToCMet] } = true"),
    ("cond_cgd_44_7_false", "evalRuleCgDispCond rule_ITA_44_7 {} = false"),
    # s. 44.1
    ("cond_cgd_44_1_abc_true", "evalRuleCgDispCond rule_ITA_44_1_ABC {} = true"),
    ("cond_cgd_44_1_abc_excluded_false", "evalRuleCgDispCond rule_ITA_44_1_ABC { facts := [.s44_1_10ExcludesCorp] } = false"),
    ("cond_cgd_44_1_epa_day60_true", "evalRuleCgDispCond rule_ITA_44_1_EPA { daysAfterReceipt := 60, facts := [.agreementInWriting] } = true"),
    ("cond_cgd_44_1_epa_day61_false", "evalRuleCgDispCond rule_ITA_44_1_EPA { daysAfterReceipt := 61, facts := [.agreementInWriting] } = false"),
    ("cond_cgd_44_1_esbcs_100m_true", "evalRuleCgDispCond rule_ITA_44_1_ESBCS { carryingValueBeforeDollars := 100000000, carryingValueAfterDollars := 100000000, facts := [.commonShareIssuedToIndividual] } = true"),
    ("cond_cgd_44_1_esbcs_over100m_false", "evalRuleCgDispCond rule_ITA_44_1_ESBCS { carryingValueBeforeDollars := 100000000, carryingValueAfterDollars := 100000001, facts := [.commonShareIssuedToIndividual] } = false"),
    ("cond_cgd_44_1_qd_true", "evalRuleCgDispCond rule_ITA_44_1_QD { facts := [.eachShareMeetsS44_1QdParasAToC, .s44_1_9Applies] } = true"),
    ("cond_cgd_44_1_qd_false", "evalRuleCgDispCond rule_ITA_44_1_QD { facts := [.eachShareMeetsS44_1QdParasAToC] } = false"),
    ("cond_cgd_44_1_rs_same_year_true", "evalRuleCgDispCond rule_ITA_44_1_RS { dispYear := 2025, acqYear := 2025, facts := [.designatedInYearReturn44_1] } = true"),
    ("cond_cgd_44_1_rs_next_year_true", "evalRuleCgDispCond rule_ITA_44_1_RS { dispYear := 2025, acqYear := 2026, facts := [.designatedInYearReturn44_1] } = true"),
    ("cond_cgd_44_1_rs_2_years_later_false", "evalRuleCgDispCond rule_ITA_44_1_RS { dispYear := 2025, acqYear := 2027, facts := [.designatedInYearReturn44_1] } = false"),
    ("cond_cgd_44_1_2_true", "evalRuleCgDispCond rule_ITA_44_1_2 { facts := [.individualMadeQualifyingDispInYear] } = true"),
    ("cond_cgd_44_1_2_false", "evalRuleCgDispCond rule_ITA_44_1_2 {} = false"),
    ("cond_cgd_44_1_4_true", "evalRuleCgDispCond rule_ITA_44_1_4 { facts := [.acquiredOnDeathOfSpouseOrParent, .s44_1_4ParaAOrBMet] } = true"),
    ("cond_cgd_44_1_4_false", "evalRuleCgDispCond rule_ITA_44_1_4 { facts := [.acquiredOnDeathOfSpouseOrParent] } = false"),
    ("cond_cgd_44_1_5_true", "evalRuleCgDispCond rule_ITA_44_1_5 { facts := [.acquiredOnMarriageOrClpSettlement, .eligibleSmallBusShareAndS73_1Applied] } = true"),
    ("cond_cgd_44_1_5_false", "evalRuleCgDispCond rule_ITA_44_1_5 { facts := [.acquiredOnMarriageOrClpSettlement] } = false"),
    ("cond_cgd_44_1_6_equal_acb_true", "evalRuleCgDispCond rule_ITA_44_1_6 { proceedsCents := 50000, totalAcbCents := 50000, facts := [.newSharesSoleConsideration, .listed44_1RolloverApplied] } = true"),
    ("cond_cgd_44_1_6_unequal_acb_false", "evalRuleCgDispCond rule_ITA_44_1_6 { proceedsCents := 60000, totalAcbCents := 50000, facts := [.newSharesSoleConsideration, .listed44_1RolloverApplied] } = false"),
    ("cond_cgd_44_1_7_true", "evalRuleCgDispCond rule_ITA_44_1_7 { proceedsCents := 50000, totalAcbCents := 50000, facts := [.newSharesSoleConsideration, .listed44_1RolloverApplied, .exchangedShareDispWasQualifyingDisp] } = true"),
    ("cond_cgd_44_1_7_not_qd_false", "evalRuleCgDispCond rule_ITA_44_1_7 { proceedsCents := 50000, totalAcbCents := 50000, facts := [.newSharesSoleConsideration, .listed44_1RolloverApplied] } = false"),
    ("cond_cgd_44_1_8_m36_true", "evalRuleCgDispCond rule_ITA_44_1_8 { monthsBeforeParticularTime := 36, facts := [.acquiredForS44_1_8ReasonAToC] } = true"),
    ("cond_cgd_44_1_8_m37_false", "evalRuleCgDispCond rule_ITA_44_1_8 { monthsBeforeParticularTime := 37, facts := [.acquiredForS44_1_8ReasonAToC] } = false"),
    ("cond_cgd_44_1_9_true", "evalRuleCgDispCond rule_ITA_44_1_9 { facts := [.canadaActivityTest44_1_9Met] } = true"),
    ("cond_cgd_44_1_9_false", "evalRuleCgDispCond rule_ITA_44_1_9 {} = false"),
    ("cond_cgd_44_1_10_true", "evalRuleCgDispCond rule_ITA_44_1_10 { facts := [.corpWithinS44_1_10ParasAToD] } = true"),
    ("cond_cgd_44_1_10_false", "evalRuleCgDispCond rule_ITA_44_1_10 {} = false"),
    ("cond_cgd_44_1_12_true", "evalRuleCgDispCond rule_ITA_44_1_12 { facts := [.s44_1_12ParasABCMet] } = true"),
    ("cond_cgd_44_1_12_false", "evalRuleCgDispCond rule_ITA_44_1_12 {} = false"),
]


def render_cgd_cond(c):
    (k, v), = c.items()
    if k == "hasFact":
        return f"CgDispCond.hasFact .{v}"
    if k in ("eventYearAfter", "eventYearBefore", "eventDateAfter", "eventDateBefore",
             "yearsAfterTimeAtMost", "daysFromDispAtMost", "daysAfterReceiptAtMost",
             "carryingValueAtMost", "monthsBeforeTimeAtMost"):
        return f"CgDispCond.{k} {v}"
    if k in ("s44ParaAWindowMet", "s44OtherWindowMet", "acqInDispOrFollowingYear",
             "s53_2ExceedsCostPlus53_1", "proceedsEqualTotalAcb"):
        return f"CgDispCond.{k}"
    if k == "not":
        return f"CgDispCond.not ({render_cgd_cond(v)})"
    a, b = v
    return f"CgDispCond.{k} ({render_cgd_cond(a)}) ({render_cgd_cond(b)})"


def check_cgd_cond(c, rid, failures):
    if not isinstance(c, dict) or len(c) != 1:
        failures.append(f"{rid}: malformed cgDispCond node {c!r}")
        return
    (k, v), = c.items()
    if k == "hasFact":
        if v not in CGD_FACTS:
            failures.append(f"{rid}: unknown CgDispFact {v!r}")
    elif k in ("eventYearAfter", "eventYearBefore", "eventDateAfter", "eventDateBefore",
               "yearsAfterTimeAtMost", "daysFromDispAtMost", "daysAfterReceiptAtMost",
               "carryingValueAtMost", "monthsBeforeTimeAtMost"):
        if not isinstance(v, int) or isinstance(v, bool) or v < 0:
            failures.append(f"{rid}: bad numeric bound for {k}: {v!r}")
    elif k in ("s44ParaAWindowMet", "s44OtherWindowMet", "acqInDispOrFollowingYear",
               "s53_2ExceedsCostPlus53_1", "proceedsEqualTotalAcb"):
        if v is not True:
            failures.append(f"{rid}: {k} must be True, got {v!r}")
    elif k == "not":
        check_cgd_cond(v, rid, failures)
    elif k in ("and", "or"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed {k} {v!r}")
            return
        check_cgd_cond(v[0], rid, failures)
        check_cgd_cond(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown cgDispCond node {k!r}")


def render(rules, labels, definition_ids, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Income Tax Act (I-3.3): rules block ita-capital-gains-dispositions, Capital gains: special dispositions",
        "-- (Subdivision c in part: ss. 38.1, 38.2, 39(2)-(13), 39.1, 40(1.01), 40(1.2)-(1.4), 40(2)(d), (e.1)-(e.3), (f), (h), (i), 40(3)-(16), 42, 43, 44, 44.1).",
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
        if r.get("cgDispCond") is not None:
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    cgDispCond := some ({render_cgd_cond(r['cgDispCond'])}) }}")
        else:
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
    lines.append("")
    lines.append(
        "theorem all_conditional_rules_lifted : "
        "rules.all (fun r => r.conditions.isEmpty || r.cgDispCond.isSome) = true := by decide"
    )
    for name, stmt in COND_CASES:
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
        cc = CGD_CONDS.get(r["id"])
        r["cgDispCond"] = cc
        if cc is not None:
            check_cgd_cond(cc, r["id"], failures)
        elif r["conditions"]:
            failures.append(f"{r['id']}: conditional rule missing cgDispCond")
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
    lifted = sum(1 for r in rules if r.get("cgDispCond") is not None)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {len(COMBOS)} combination theorems, "
        f"{lifted} lifted conditions ({len(COND_CASES)} cond cases + coverage theorem)"
    )
    print("all quote, override-words, section, and cgDispCond checks pass")


if __name__ == "__main__":
    main()
