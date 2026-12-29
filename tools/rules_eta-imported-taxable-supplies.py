#!/usr/bin/env python3
"""Rules layer: Excise Tax Act (E-15), block eta-imported-taxable-supplies:
Part IX, Division IV — tax on imported taxable supplies: the s. 217
definitions, qualifying taxpayers and charges (ss. 217.1, 217.2),
the 5% tax (s. 218), the qualifying taxpayer tax (s. 218.01), the
participating province tax (s. 218.1), when tax is payable
(ss. 218.2, 218.3), filing and payment (s. 219), and dealings
between permanent establishments (s. 220).

Block id: eta-imported-taxable-supplies. Claim issue #883
(eta-imports-admin). Statement hash: stmt-4f0fd5bf (the parent
eta-imports-admin brief; the sub-block has no agent brief of its
own, the accepted sibling pattern used by eta-import-goods).

Steward's split on issue #883 approved the 13-sub-block split;
eta-import-goods landed first (PR #1039); this is the second
sub-block. Claim issue #883 stays open.

Source: E-15.xml (EN and FR), lims:pit-date 2026-10-29,
laws-lois-xml commit 37bd482b1bbcff2da542853f6b14c7cf5b6f836f.

Golden expectations, fixed from the statute before the draft:
1. s. 218: consideration $10,000 bears tax of $500 (5%); $0 bears $0.
2. s. 217 external charge: A $1,000 less B $300 gives $700.
3. s. 217 qualifying consideration: A $2,000 less B $500 gives $1,500.
4. s. 218.01(a): internal charges total $700 plus external charges
   total $300 gives $1,000 of base, taxed separately at 5% by the
   section (the formula here is the A + B base).
5. s. 218.1(1)(a): rate 8%, consideration $10,000, extent 50%
   gives $400.
6. s. 218.1(1)(b): rate 8%, consideration $10,000, extent 100%
   (tangible personal property) gives $800.

Design Plan v2: the rules that compute amounts carry typed Expr
formulas (6 of them). The nested totals and percentage formulas
in ss. 218.01(b) and 218.1(1.2) sum products over many items,
which the Expr type cannot state as a single closed formula over
named inputs without inventing aggregation variables for every
summand; the (1.2) formulas and the 218.01(b) total stay in prose
and their statements say so. The Division IV lift (claim #1271)
adds typed applicability conditions to the nine rules with explicit
conditions. Prose, including Part IX priority, remains available.

Run: python3 tools/rules_eta-imported-taxable-supplies.py
Then: lake build CaLaw (the slice is imported by CaLaw.lean)

Original encoding: a separate same-family reading (Anthropic
Claude, Muse Spark, separate pass) judged all 57 rules,
684 fields. Sustained and fixed before the pull request: the
comparator scan's nil-floor finding (the s. 217 external charge
and qualifying consideration formulas are floored subtractions),
33 definition-link findings, 5 deeming-edge findings and 1 number
finding from the accounting scan, all applied with the generator
re-run. 13 further findings were raised and not sustained,
including the 8 residual accounting items adjudicated in the
registry entry. The reading is recorded in full in the pull
request body and the block's registry entry.

Original drafter and reader: Anthropic Claude, Muse Spark.
Drafter: OpenAI Codex (GPT-6), OpenAI family (lift).
Reader: pending separate bilingual reading of the lift.
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "E-15"
BLOCK = "eta-imported-taxable-supplies"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "EtaImportedTaxableSupplies.lean")
NAMESPACE = "CaLaw.Rules.EtaImportedTaxableSupplies"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = {
    "considerationValue",
    "extentPercent",
    "externalChargesTotal",
    "formulaAmountA",
    "formulaAmountB",
    "internalChargesTotal",
    "provTaxRate",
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
    return {"lit": x}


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
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


def rule(rid, provision, section, kind, actor, statement, *,
         conditions=(), overrides=(), formula=None, amounts=(),
         def_links=()):
    return {
        "id": rid,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": "",
        "formula": formula,
        "amounts": [list(a) for a in amounts],
        "defLinks": list(def_links),
    }


ACT = "the Act"
QT = "a qualifying taxpayer"
DATA = [
    # ---- s. 217 definitions (21 terms; "reporting period" is repealed) ----
    rule("ITS-217-CA", "217", "217", "definition", ACT,
         "“Canadian activity” of a person means an activity of the person carried on, engaged in or conducted in Canada. The definition applies in Division IV."),
    rule("ITS-217-CC", "217", "217", "definition", ACT,
         "“ceding commission” means an amount paid to a particular insurer by another insurer under an agreement for the supply of a financial service that includes the issuance, renewal, variation or transfer of ownership of a policy of reinsurance issued by the other insurer in respect of one or more particular insurance policies issued by the particular insurer, which compensates the particular insurer for property acquired, manufactured or produced, and for services acquired or performed, exclusively in Canada by the particular insurer in order to issue and administer the particular insurance policies."),
    rule("ITS-217-DUTY", "217", "217", "definition", ACT,
         "“duty” means anything done by an employee in the course of, or in relation to, the office or employment of the employee.",
         def_links=["ITS-217-EMP"]),
    rule("ITS-217-EMP", "217", "217", "definition", ACT,
         "“employee” includes an individual who agrees to become an employee."),
    rule("ITS-217-EC", "217", "217", "definition", ACT,
         "“external charge” for a specified year of a qualifying taxpayer in respect of an outlay or expense described in any of paragraphs 217.1(2)(a) to (c) means the amount in respect of the outlay or expense determined by the formula A − B, where A is the deductible portion of the outlay or expense that may reasonably be regarded as applicable to a Canadian activity of the qualifying taxpayer, and B is the total of the amounts described in the definition (permitted deductions and returned commissions included in A). Typed formula: formulaAmountA − formulaAmountB.",
         formula=excess(var("formulaAmountA"), var("formulaAmountB")),
         def_links=["ITS-217-CA", "ITS-217-PD", "ITS-217-CC", "ITS-217-SY"]),
    rule("ITS-217-ITS", "217", "217", "definition", ACT,
         "“imported taxable supply” means the supplies described in paragraphs (a) to (e) of the definition: taxable supplies of services made outside Canada to a person resident in Canada (para. (a), with the six exclusions in subparagraphs (i) to (vi)), the drop-shipment and related tangible personal property supplies in paragraphs (b) to (b.3), taxable supplies of intangible personal property made outside Canada (para. (c)) and made in Canada that are zero-rated only under s. 10 or 10.1 of Part V of Schedule VI (para. (c.1)), and the certificate supplies in paragraphs (d) and (e). Zero-rated and prescribed supplies are excluded where the paragraph says so. Only the chapeau structure is stated here; each paragraph's full conditions stay in the definition text and are prose debt."),
    rule("ITS-217-LOAD", "217", "217", "definition", ACT,
         "“loading” means any part of the value of the consideration for a supply of a financial service that is attributable to the listed administrative and other costs and expenses of the supplier, other than commissions for a specified financial service and the part of the value equal to the amounts in paragraphs (a) to (c) of the definition (the estimate of the net premium and any margin for risk transfer, the estimate of the default risk premium, or their total under the formula A + B in para. (c)). The para. (c) formula adds two estimates over unlike items and stays in prose; its statement records it.",
         def_links=["ITS-217-MRT", "ITS-217-SFS", "ITS-217-EMP", "ITS-217-PD", "ITS-217-QI"]),
    rule("ITS-217-MRT", "217", "217", "definition", ACT,
         "“margin for risk transfer” means an amount payable to a particular insurer by another insurer under an agreement for the supply of a financial service that includes the issuance, renewal, variation or transfer of ownership of a policy of reinsurance issued by the particular insurer, which exclusively represents compensation for the assumption, by the particular insurer, of the risk of potential future claims under particular insurance policies issued by the other insurer and is in addition to the estimate of the net premium of the policy of reinsurance."),
    rule("ITS-217-PD", "217", "217", "definition", ACT,
         "“permitted deduction” for a specified year of a qualifying taxpayer means an amount described in any of paragraphs (a) to (m) of the definition, including consideration and tax amounts in para. (a) and (b), prescribed provincial levies, deemed assistance repaid, arm's length consideration, qualifying compensation, interest, dividends, and the specified supply amounts in paragraphs (i) to (m). Only the paragraph structure is stated here; the full paragraph conditions stay in the definition text and are prose debt.",
         amounts=[("reinsuranceFeesPercent", 99, 100)],
         def_links=["ITS-217-QCOMP", "ITS-217-SALS", "ITS-217-SDS", "ITS-217-SNALS", "ITS-217-EMP", "ITS-217-LOAD", "ITS-217-QE", "ITS-217-SFS", "ITS-217-SY", "ITS-217-TXN"]),
    rule("ITS-217-QCOMP", "217", "217", "definition", ACT,
         "“qualifying compensation” of an employee means any salary, wages and other remuneration of the employee and any other amount that is required to be included as income from an office or employment in computing the income of the employee for the purposes of the Income Tax Act.",
         def_links=["ITS-217-EMP"]),
    rule("ITS-217-QC", "217", "217", "definition", ACT,
         "“qualifying consideration” for a specified year of a qualifying taxpayer in respect of an outlay made, or expense incurred, outside Canada means the amount in respect of the outlay or expense determined by the formula A − B, where A is the deductible portion of the outlay or expense that may reasonably be regarded as applicable to a Canadian activity of the qualifying taxpayer, and B is the total of the amounts described in the definition (permitted deductions, derivative cost and profit amounts, and returned commissions included in A). Typed formula: formulaAmountA − formulaAmountB.",
         formula=excess(var("formulaAmountA"), var("formulaAmountB")),
         def_links=["ITS-217-CA", "ITS-217-PD", "ITS-217-CC", "ITS-217-EMP", "ITS-217-QE", "ITS-217-SY"]),
    rule("ITS-217-QE", "217", "217", "definition", ACT,
         "“qualifying establishment” means a permanent establishment as defined in subsection 123(1) or a permanent establishment as defined in subsection 132.1(2)."),
    rule("ITS-217-QI", "217", "217", "definition", ACT,
         "“qualifying instrument” means money, a credit card voucher, a charge card voucher or a financial instrument."),
    rule("ITS-217-QS", "217", "217", "definition", ACT,
         "“qualifying service” means a service or duty.",
         def_links=["ITS-217-DUTY"]),
    rule("ITS-217-SALS", "217", "217", "definition", ACT,
         "“specified arm's length supply” means a supply (other than a specified derivative supply) of a financial service (other than a specified financial service) made to a qualifying taxpayer as part of a transaction or series of transactions in which all participants deal at arm's length with the qualifying taxpayer.",
         def_links=["ITS-217-SDS", "ITS-217-SFS", "ITS-217-TXN"]),
    rule("ITS-217-SDS", "217", "217", "definition", ACT,
         "“specified derivative supply” means a supply that is a supply of a financial service of issuing, renewing, varying or transferring the ownership of a financial instrument that is a derivative, or a supply made by an agent, salesperson or broker of arranging for such a transaction, and for which all or substantially all of the value of the consideration is attributable to the amounts in subparagraphs (i) and (ii) of para. (b) of the definition.",
         def_links=["ITS-217-LOAD", "ITS-217-EMP"]),
    rule("ITS-217-SFS", "217", "217", "definition", ACT,
         "“specified financial service” means a financial service supplied to a qualifying taxpayer by an agent, salesperson or broker of arranging for the issuance, renewal, variation or transfer of ownership of a financial instrument that is property of a person other than the agent, salesperson or broker."),
    rule("ITS-217-SNALS", "217", "217", "definition", ACT,
         "“specified non-arm's length supply” means a supply (other than a specified derivative supply) of a financial service (other than a specified financial service) that includes the issuance, renewal, variation or transfer of ownership of a qualifying instrument, made to a qualifying taxpayer as part of a transaction or series of transactions in which any participant does not deal at arm's length with the qualifying taxpayer.",
         def_links=["ITS-217-QI", "ITS-217-SDS", "ITS-217-SFS", "ITS-217-TXN"]),
    rule("ITS-217-SY", "217", "217", "definition", ACT,
         "“specified year” of a person means the taxation year of the person in the para. (a) case, the fiscal year in the para. (b) case (a registrant not described in para. (a) or (b) of the definition taxation year in subsection 123(1)), and the calendar year in any other case."),
    rule("ITS-217-TS", "217", "217", "definition", ACT,
         "“taxing statute” of a country means a statute of the country, or of a state, province or other political subdivision of the country, that imposes a levy or charge of general application that is an income or profits tax."),
    rule("ITS-217-TXN", "217", "217", "definition", ACT,
         "“transaction” includes an arrangement or event."),
    # ---- s. 217.1 ----
    rule("ITS-217.1-1", "217.1(1)", "217.1", "definition", ACT,
         "A person is a qualifying taxpayer throughout a specified year of the person if the person is a financial institution at any time in the specified year and, at any time in the specified year, the person is resident in Canada, has a qualifying establishment in Canada, carries on an activity in Canada in the subpara. (iii) ownership case, or is a prescribed person or of a prescribed class.",
         conditions=["The person is a financial institution at any time in the specified year",
                     "One of subparagraphs (b)(i) to (iv) holds at any time in the specified year"],
         def_links=["ITS-217-QE", "ITS-217-SY"]),
    rule("ITS-217.1-2", "217.1(2)", "217.1", "definition", ACT,
         "An outlay made, or expense incurred, outside Canada includes any amount representing the outlays and expenses in paragraphs (a) to (e): property and service amounts in para. (a), adjustments in para. (b), reportable transaction amounts in para. (c), qualifying compensation in the resident case in para. (d), and allocations and related amounts in the non-resident case in para. (e). Only the paragraph structure is stated here; the full paragraph conditions stay in the provision text and are prose debt.",
         def_links=["ITS-217-QCOMP", "ITS-217-DUTY", "ITS-217-EMP", "ITS-217-QE", "ITS-217-SY", "ITS-217-TXN"]),
    rule("ITS-217.1-3", "217.1(3)", "217.1", "definition", ACT,
         "Where there is a reference to a series of transactions, the series is deemed to include any related transactions completed in contemplation of the series.",
         overrides=[edge("deeming", "any related transactions completed in contemplation of the series",
                         "the series is deemed to include any related transactions completed in contemplation of the series")],
         def_links=["ITS-217-TXN"]),
    rule("ITS-217.1-4", "217.1(4)", "217.1", "definition", ACT,
         "An internal charge for a specified year: any part of an amount in respect of a transaction or dealing between a qualifying establishment of a qualifying taxpayer in Canada and another qualifying establishment of the taxpayer in another country is an internal charge for the specified year if the para. (a) criteria hold (the deduction test in subpara. (i) and the inclusion test in subpara. (ii) or (iii)) and the part is not an amount described in subparagraphs (b)(i) to (iv). Only the structure is stated here; the full criteria stay in the provision text and are prose debt.",
         def_links=["ITS-217-EC", "ITS-217-PD", "ITS-217-QE", "ITS-217-TS", "ITS-217-TXN", "ITS-217-EMP", "ITS-217-SY"]),
    rule("ITS-217.1-5", "217.1(5)", "217.1", "applicationGate", ACT,
         "Separate entities: for the purposes of applying para. (4)(a) in respect of qualifying establishments in different countries, each establishment is deemed to be a distinct and separate enterprise dealing wholly independently, and transactions or dealings between the establishments and the remainder of the qualifying taxpayer are deemed to be supplies made on arm's length terms.",
         overrides=[
             edge("deeming", "a distinct and separate enterprise from the qualifying taxpayer",
                  "the particular qualifying establishment is deemed to be a distinct and separate enterprise from the qualifying taxpayer"),
             edge("deeming", "a distinct and separate enterprise from the qualifying taxpayer (other establishment)",
                  "the other qualifying establishment is deemed to be a distinct and separate enterprise from the qualifying taxpayer"),
             edge("deeming", "supplies made on such terms as would have been agreed upon between parties dealing at arm's length",
                  "are deemed to be supplies made on such terms as would have been agreed upon between parties dealing at arm’s length")],
         def_links=["ITS-217-QE", "ITS-217-TXN"]),
    rule("ITS-217.1-6", "217.1(6)", "217.1", "applicationGate", ACT,
         "Qualifying rule for credits and rebates: if a qualifying expenditure amount is greater than zero and, during a reporting period in which the qualifying taxpayer is a registrant, tax under s. 218.01 or subsec. 218.1(1.2) in respect of it becomes payable or is paid, the attributable property or service is deemed to have been acquired at the time the outlay was made or expense incurred, the tax is deemed to be tax in respect of a supply of it, and the commercial activities extent is deemed to be the corresponding extent for the outlay or expense.",
         conditions=["The qualifying expenditure is greater than zero",
                     "Tax under s. 218.01 or subsec. 218.1(1.2) in respect of it becomes payable, or is paid without having become payable, during a reporting period in which the qualifying taxpayer is a registrant"],
         overrides=[
             edge("deeming", "the attributable property or attributable service acquired at the time the outlay was made or the expense incurred",
                  "is deemed to have been acquired by the qualifying taxpayer at the time at which the outlay was made or the expense was incurred"),
             edge("deeming", "tax in respect of a supply of the attributable property or attributable service",
                  "the tax is deemed to be tax in respect of a supply of the attributable property or attributable service"),
             edge("deeming", "the same commercial activities extent as the outlay or expense",
                  "is deemed to be the same extent as that to which the whole or part of the outlay or expense")],
         amounts=[("qualifyingExpenditureFloor", 0, 1)],
         def_links=["ITS-217-QC", "ITS-217-EC", "ITS-217-QS"]),
    rule("ITS-217.1-7", "217.1(7)", "217.1", "applicationGate", ACT,
         "Qualifying rule for credits and rebates, internal charge: if internal tax under s. 218.01 or subsec. 218.1(1.2) in respect of an internal charge becomes payable or is paid and the charge is determined in whole or in part on an outlay or expense outside Canada, the internal property or service is deemed to have been supplied at the time the outlay was made or expense incurred, the attributable portion of the internal tax is deemed to be tax in respect of that supply payable at the same time, and the commercial activities extent is deemed to be the corresponding extent for the outlay or expense.",
         overrides=[
             edge("deeming", "the internal property or internal service supplied at the time the outlay was made or the expense incurred",
                  "is deemed to have been supplied to the qualifying taxpayer at the time the outlay was made or the expense was incurred"),
             edge("deeming", "tax in respect of the supply of the internal property or the internal service",
                  "is deemed to be tax"),
             edge("deeming", "the same commercial activities extent as the outlay or expense",
                  "is deemed to be the same extent as that to which the outlay or expense was made or incurred to consume, use or supply the internal property or internal service")],
         def_links=["ITS-217-QS"]),
    rule("ITS-217.1-8", "217.1(8)", "217.1", "applicationGate", ACT,
         "Input tax credits: for the purpose of determining an input tax credit of a qualifying taxpayer under s. 169, the reference in that section to “property or a service” is to be read as a reference to attributable property or an attributable service (para. (a)) or to internal property or an internal service (para. (b)), within the meaning of those terms in paras. 217.1(6)(a) and (7)(a)."),
    # ---- s. 217.2 election ----
    rule("ITS-217.2-1", "217.2(1)", "217.2", "power", QT,
         "A qualifying taxpayer that is resident in Canada may elect to determine tax under s. 218.01 in accordance with para. 218.01(a) and tax under subsec. 218.1(1.2) in accordance with para. 218.1(1.2)(a) for each specified year during which the election is in effect.",
         conditions=["The qualifying taxpayer is resident in Canada"],
         def_links=["ITS-217-SY"]),
    rule("ITS-217.2-2", "217.2(2)", "217.2", "duty", QT,
         "An election under subsec. (1) shall be made in prescribed form containing prescribed information, set out the first specified year during which it is to be in effect, specify if subpara. 217.1(4)(a)(iii) is to apply in all cases, and be filed with the Minister in prescribed manner on or before the filing day for the s. 219 return for the first specified year.",
         def_links=["ITS-217-SY"]),
    rule("ITS-217.2-3", "217.2(3)", "217.2", "definition", ACT,
         "An election made under subsec. (1) becomes effective on the first day of the specified year set out in the form.",
         def_links=["ITS-217-SY"]),
    rule("ITS-217.2-4", "217.2(4)", "217.2", "definition", ACT,
         "An election ceases to have effect on the earlier of the first day of the specified year in which the qualifying taxpayer ceases to be resident in Canada and the day on which a revocation of the election becomes effective.",
         def_links=["ITS-217-SY"]),
    rule("ITS-217.2-5", "217.2(5)", "217.2", "power", QT,
         "A qualifying taxpayer that has made an election may revoke it, effective on the first day of a specified year that begins at least two years after the election became effective, by filing a notice of revocation in prescribed form and manner not later than the day the revocation is to become effective.",
         amounts=[("revocationEarliestYears", 2, 1)],
         def_links=["ITS-217-SY"]),
    rule("ITS-217.2-6", "217.2(6)", "217.2", "prohibition", QT,
         "If a revocation becomes effective on a particular date, a subsequent election is not a valid election unless the first day of the specified year set out in it is at least two years after the day the revocation became effective.",
         amounts=[("subsequentElectionBarYears", 2, 1)],
         def_links=["ITS-217-SY"]),
    # ---- ss. 218, 218.01 ----
    rule("ITS-218-1", "218", "218", "duty", "every recipient of an imported taxable supply",
         "Tax on imported taxable supplies: every recipient shall pay to Her Majesty in right of Canada tax calculated at the rate of 5% on the value of the consideration for the imported taxable supply.",
         conditions=["Subject to Part IX", "The supply is an imported taxable supply"],
         overrides=[edge("subjectTo", "this Part", "Subject to this Part")],
         formula=rate("5/100", var("considerationValue")),
         amounts=[("rateOfTax", 5, 100)],
         def_links=["ITS-217-ITS"]),
    rule("ITS-218.01-1", "218.01", "218.01", "duty", QT,
         "Tax for qualifying taxpayers: every qualifying taxpayer shall, for each specified year, pay tax calculated at the rate of 5% on (a) if a s. 217.2(1) election is in effect, the amount determined by the formula A + B, where A is the total of internal charges for the year greater than zero and B is the total of external charges for the year greater than zero (typed formula: internalChargesTotal + externalChargesTotal, the para. (a) base), and (b) in any other case, the total of qualifying consideration amounts for the year greater than zero (that total stays in prose; the statement records it).",
         conditions=["Subject to Part IX", "The para. (a) branch applies only if an election under subsec. 217.2(1) is in effect for the specified year"],
         overrides=[edge("subjectTo", "this Part", "Subject to this Part")],
         formula=add(var("internalChargesTotal"), var("externalChargesTotal")),
         amounts=[("rateOfTax", 5, 100)],
         def_links=["ITS-217-EC", "ITS-217-QC", "ITS-217-SY"]),
    # ---- s. 218.1 ----
    rule("ITS-218.1-1A", "218.1(1)", "218.1", "duty", "every person resident in a participating province who is the recipient of an imported taxable supply of intangible personal property or a service",
         "Participating province tax, para. (1)(a) route: the person must, for each time consideration becomes due or is paid and for each participating province, pay, in addition to the s. 218 tax, tax equal to A × B × C, where A is the tax rate for the participating province, B is the value of the consideration paid or becoming due at that time, and C is the extent (as a percentage) to which the person acquired the property or service for consumption, use or supply in the participating province. Typed formula: provTaxRate × considerationValue × extentPercent.",
         conditions=["Subject to Part IX",
                     "The supply is acquired for consumption, use or supply in participating provinces to an extent that is prescribed"],
         overrides=[edge("subjectTo", "this Part", "Subject to this Part")],
         formula=mul(mul(var("provTaxRate"), var("considerationValue")), var("extentPercent")),
         def_links=["ITS-217-ITS"]),
    rule("ITS-218.1-1B", "218.1(1)", "218.1", "duty", "every person described in para. 218.1(1)(b)",
         "Participating province tax, para. (1)(b) route: a person in subpara. (i), (ii) or (iii) shall pay, each time consideration becomes due or is paid, in addition to the s. 218 tax, tax equal to A × B × C, where A is the tax rate for the particular participating province, B is the value of the consideration at that time, and C is 100% for an imported taxable supply of tangible personal property and, in any other case, the extent (as a percentage) of acquisition for consumption, use or supply in the particular province. Typed formula: provTaxRate × considerationValue × extentPercent, with extentPercent set to 1 for tangible personal property.",
         conditions=["Subject to Part IX", "One of subparagraphs (1)(b)(i) to (iii) holds"],
         overrides=[edge("subjectTo", "this Part", "Subject to this Part")],
         formula=mul(mul(var("provTaxRate"), var("considerationValue")), var("extentPercent")),
         amounts=[("tangiblePropertyExtent", 100, 100)],
         def_links=["ITS-217-ITS"]),
    rule("ITS-218.1-1.1", "218.1(1.1)", "218.1", "applicationGate", ACT,
         "Section 3 of Part II of Schedule IX applies for the purpose of subpara. (1)(b)(ii) (delivery in a province)."),
    rule("ITS-218.1-1.2", "218.1(1.2)", "218.1", "duty", QT,
         "Participating province tax for qualifying taxpayers: every qualifying taxpayer resident in a participating province shall, for each specified year and each particular participating province, pay, in addition to the s. 218.01 tax, tax calculated at the tax rate for the particular province on (a) the election-branch amount A + B (internal charge amounts A1 × A2 and external charge amounts B1 × B2), or (b) in any other case, the total of qualifying consideration amounts C × D. These nested totals of products stay in prose; the Expr type cannot state them as one closed formula, and this statement says so.",
         conditions=["Subject to Part IX"],
         overrides=[edge("subjectTo", "this Part", "Subject to this Part")],
         def_links=["ITS-217-EC", "ITS-217-QC", "ITS-217-SY", "ITS-217-QS"]),
    rule("ITS-218.1-1.3", "218.1(1.3)", "218.1", "definition", ACT,
         "Despite s. 132.1, for the purposes of subsec. (1.2) a qualifying taxpayer is deemed to be resident in a province at any time if at that time the taxpayer has a qualifying establishment in the province or, in the resident-in-Canada case, meets a para. (b) incorporation, entity or trust condition.",
         overrides=[
             edge("notwithstanding", "132.1", "Despite section 132.1"),
             edge("deeming", "resident in a province", "a qualifying taxpayer is deemed to be resident in a province at any time if")],
         def_links=["ITS-217-QE"]),
    rule("ITS-218.1-2", "218.1(2)", "218.1", "exemption", "a selected listed financial institution",
         "If tax under subsec. (1) or (1.2) would, in the absence of subsec. (2), become payable by a person when the person is a selected listed financial institution, the tax is not payable unless it is an amount described in para. (a), (b) or (c) (a prescribed amount for the s. 225.2(2) F description, an amount in respect of an imported taxable supply of property or a service acquired otherwise than for consumption, use or supply in the course of an endeavour, or a prescribed amount).",
         overrides=[edge("exception", "218.1(1)", "that tax is not payable unless it is an amount of tax that")],
         def_links=["ITS-217-ITS"]),
    rule("ITS-218.1-3", "218.1(3)", "218.1", "exemption", "a person resident in the Nova Scotia offshore area or the Newfoundland offshore area",
         "Subsection (1) does not apply to an imported taxable supply of intangible personal property or a service made to a person resident in the Nova Scotia offshore area or the Newfoundland offshore area (para. (a) conditions), or to an imported taxable supply of tangible personal property delivered in such an area (para. (b) condition).",
         overrides=[edge("exception", "218.1(1)", "Subsection (1) does not apply to")],
         def_links=["ITS-217-ITS"]),
    rule("ITS-218.1-4", "218.1(4)", "218.1", "definition", ACT,
         "For the purposes of subsec. (1), a person that acquires property or a service for consumption, use or supply in the Nova Scotia offshore area or the Newfoundland offshore area is deemed to acquire it for consumption, use or supply in that area only to the extent it is acquired for consumption, use or supply in that area in the course of an offshore activity.",
         overrides=[edge("deeming", "acquired for consumption, use or supply in the offshore area only in the course of an offshore activity",
                         "is deemed to acquire the property or service for consumption, use or supply in that area only to the extent that it is acquired for consumption, use or supply in that area in the course of an offshore activity")]),
    # ---- ss. 218.2, 218.3, 219 ----
    rule("ITS-218.2-1", "218.2", "218.2", "definition", ACT,
         "Tax under Division IV (other than tax under s. 218.01 or subsec. 218.1(1.2)) calculated on consideration that becomes due, or is paid without having become due, becomes payable at that time.",
         overrides=[edge("exception", "218.01", "other than tax under section 218.01 or subsection 218.1(1.2)")]),
    rule("ITS-218.3-1", "218.3", "218.3", "definition", ACT,
         "Tax under s. 218.01 and subsec. 218.1(1.2) determined for a specified year becomes payable on the Income Tax Act filing-due date in the para. (a) case, and in any other case on the day that is six months after the end of the specified year.",
         amounts=[("otherCaseMonths", 6, 1)],
         def_links=["ITS-217-SY"]),
    rule("ITS-219-1", "219", "219", "duty", "a person by whom tax under this Division is payable",
         "Where tax under Division IV is payable by a person, the person shall pay the tax to the Receiver General and report or file as the section requires: a registrant pays on or before the s. 238 return day for the reporting period (reporting the tax in that return if not a qualifying taxpayer, or filing the prescribed return if a qualifying taxpayer), and any other person pays and files on or before the last day of the month following the calendar month in which the tax became payable.",
         conditions=["Tax under this Division is payable by the person"]),
    # ---- s. 220 ----
    rule("ITS-220-IC", "220(1)", "220", "definition", ACT,
         "“intangible capital” of a specified person means any of the following consumed or used by the person in creating, developing or bringing into existence intangible personal property: all or part of a labour activity of the person, all or part of property (other than the para. (a) intangible personal property), or all or part of a service. The definition applies in s. 220.",
         def_links=["ITS-220-LA"]),
    rule("ITS-220-IR", "220(1)", "220", "definition", ACT,
         "“intangible resource” of a specified person means all or part of intangible personal property supplied to, or created, developed or brought into existence by, the person that is not support capital of the person, intangible capital of the person, or any combination of those items.",
         def_links=["ITS-220-IC", "ITS-220-SC"]),
    rule("ITS-220-LA", "220(1)", "220", "definition", ACT,
         "“labour activity” of a specified person means anything done by an employee of the specified person in the course of, or in relation to, the office or employment of the employee.",
         def_links=["ITS-217-EMP"]),
    rule("ITS-220-SC", "220(1)", "220", "definition", ACT,
         "“support capital” of a specified person means all or part of intangible personal property consumed or used by the person in creating, developing or bringing into existence property (other than intangible personal property) or in supporting, assisting or furthering a labour activity of the person.",
         def_links=["ITS-220-LA"]),
    rule("ITS-220-SR", "220(1)", "220", "definition", ACT,
         "“support resource” of a specified person means the items in paragraphs (a) to (e): property and services that are not intangible capital, a labour activity that is not intangible capital, support capital, or any combination of those items.",
         def_links=["ITS-220-IC", "ITS-220-LA", "ITS-220-SC"]),
    rule("ITS-220-2", "220(2)", "220", "definition", ACT,
         "A person (other than a financial institution) is a specified person throughout a taxation year if the person carries on, at any time in the year, a business through a permanent establishment outside Canada and through a permanent establishment in Canada; a business of a person is a specified business throughout a taxation year if it is carried on, at any time in the year, in Canada through a permanent establishment of the person.",
         def_links=["ITS-217-SY"]),
    rule("ITS-220-3", "220(3)", "220", "definition", ACT,
         "Internal use of a support resource, or of an intangible resource, of a specified person occurs during a taxation year if the person uses outside Canada any part of the resource in relation to a specified business (para. (a)), or is permitted under the Income Tax Act (or would be if it applied) to allocate an amount in respect of a specified business as described in para. (b).",
         def_links=["ITS-220-IR", "ITS-220-SR", "ITS-217-SY"]),
    rule("ITS-220-4", "220(4)", "220", "applicationGate", ACT,
         "Dealings between permanent establishments, support resource: if internal use of a support resource occurs during a taxation year, the specified person is deemed to have rendered and to be the recipient of a supply made outside Canada of a service of internally using the resource (and, if non-resident, to be resident in Canada); the supply is deemed not to be a service in respect of real property or tangible personal property situated outside Canada; the consideration value is deemed to be the total of fair market values as timed by para. (c); the consideration is deemed due and paid on the last day of the taxation year; and the person is deemed to have acquired the service for the same purpose as the support resource part.",
         overrides=[
             edge("deeming", "a service of internally using the support resource rendered and received by the specified person",
                  "the specified person is deemed"),
             edge("deeming", "not a supply of a service in respect of real property or tangible personal property situated outside Canada",
                  "the supply is deemed not to be a supply of a service that is in respect of"),
             edge("deeming", "the value of the consideration for the supply",
                  "the value of the consideration for the supply is deemed to be the total of all amounts"),
             edge("deeming", "consideration due and paid on the last day of the taxation year",
                  "the consideration for the supply is deemed to have become due and to have been paid, on the last day of the taxation year, by the specified person")],
         def_links=["ITS-220-SR", "ITS-217-SY"]),
    rule("ITS-220-5", "220(5)", "220", "applicationGate", ACT,
         "Dealings between permanent establishments, intangible resource: if internal use of an intangible resource occurs during a taxation year, the specified person is deemed to have made available and to be the recipient of a supply made outside Canada of the intangible personal property (and, if non-resident, to be resident in Canada); the supply is deemed not to be property relating to the listed outside-Canada matters; the consideration value is deemed to be the total of fair market values as timed by para. (c); the consideration is deemed due and paid on the last day of the taxation year; and the person is deemed to have acquired the property for the same purpose as the intangible resource part.",
         overrides=[
             edge("deeming", "intangible personal property made available and received by the specified person",
                  "the specified person is deemed"),
             edge("deeming", "not a supply of property relating to real property, services or tangible personal property outside Canada",
                  "the supply is deemed not to be a supply of property that relates to"),
             edge("deeming", "the value of the consideration for the supply",
                  "the value of the consideration for the supply is deemed to be the total of all amounts"),
             edge("deeming", "consideration due and paid on the last day of the taxation year",
                  "the consideration for the supply is deemed to have become due and to have been paid, on the last day of the taxation year, by the specified person")],
         def_links=["ITS-220-IR", "ITS-217-SY"]),
]

QUOTES = {
    "ITS-217-CA": "Canadian activity of a person means an activity of the person carried on, engaged in or conducted in Canada",
    "ITS-217-CC": "ceding commission means an amount that is paid to a particular insurer by another insurer under an agreement for the supply of a financial service",
    "ITS-217-DUTY": "duty means anything done by an employee in the course of, or in relation to, the office or employment of the employee",
    "ITS-217-EMP": "employee includes an individual who agrees to become an employee",
    "ITS-217-EC": "external charge for a specified year of a qualifying taxpayer in respect of an outlay or expense described in any of paragraphs 217.1(2)(a) to (c) means the amount in respect of the outlay or expense determined by the formula A – B where",
    "ITS-217-ITS": "imported taxable supply means (a) a taxable supply (other than a zero-rated or prescribed supply) of a service made outside Canada to a person who is resident in Canada",
    "ITS-217-LOAD": "loading means any part of the value of the consideration for a supply of a financial service that is attributable to administrative expenses",
    "ITS-217-MRT": "margin for risk transfer means an amount payable to a particular insurer by another insurer under an agreement for the supply of a financial service",
    "ITS-217-PD": "permitted deduction for a specified year of a qualifying taxpayer means an amount that is (a) consideration for a supply of property or a service, or the value of imported goods, upon which tax under this Part",
    "ITS-217-QCOMP": "qualifying compensation of an employee means any salary, wages and other remuneration of the employee",
    "ITS-217-QC": "qualifying consideration for a specified year of a qualifying taxpayer in respect of an outlay made, or expense incurred, outside Canada means the amount in respect of the outlay or expense determined by the formula A – B where",
    "ITS-217-QE": "qualifying establishment means a permanent establishment as defined in subsection 123(1) or a permanent establishment as defined in subsection 132.1(2)",
    "ITS-217-QI": "qualifying instrument means money, a credit card voucher, a charge card voucher or a financial instrument",
    "ITS-217-QS": "qualifying service means a service or duty",
    "ITS-217-SALS": "specified arm’s length supply means a supply (other than a specified derivative supply) of a financial service (other than a specified financial service) made to a qualifying taxpayer",
    "ITS-217-SDS": "specified derivative supply means a supply (a) that is a supply of a financial service of issuing, renewing, varying or transferring the ownership of a financial instrument that is a derivative",
    "ITS-217-SFS": "specified financial service means a financial service supplied to a qualifying taxpayer by an agent, salesperson or broker of arranging for the issuance, renewal, variation or transfer of ownership of a financial instrument",
    "ITS-217-SNALS": "specified non-arm’s length supply means a supply (other than a specified derivative supply) of a financial service (other than a specified financial service) that includes the issuance, renewal, variation or transfer of ownership of a qualifying instrument",
    "ITS-217-SY": "specified year of a person means (a) in the case of a person that is described in paragraph (a) or (b) of the definition taxation year in subsection 123(1), the taxation year of the person",
    "ITS-217-TS": "taxing statute of a country means a statute of the country, or of a state, province or other political subdivision of the country, that imposes a levy or charge of general application that is an income or profits tax",
    "ITS-217-TXN": "transaction includes an arrangement or event",
    "ITS-217.1-1": "a person is a qualifying taxpayer throughout a specified year of the person if (a) the person is a financial institution at any time in the specified year",
    "ITS-217.1-2": "an outlay made, or expense incurred, outside Canada includes any amount representing (a) an outlay made, or expense incurred, by a qualifying taxpayer in respect of",
    "ITS-217.1-3": "the series is deemed to include any related transactions completed in contemplation of the series",
    "ITS-217.1-4": "any part of an amount in respect of a transaction or dealing between a particular qualifying establishment of a qualifying taxpayer in Canada and another qualifying establishment of the qualifying taxpayer in a particular country other than Canada is an internal charge for a specified year of the qualifying taxpayer if",
    "ITS-217.1-5": "the particular qualifying establishment is deemed to be a distinct and separate enterprise from the qualifying taxpayer",
    "ITS-217.1-6": "the whole or part of property (in this subsection and subsection (8) referred to as “attributable property”) or of a qualifying service",
    "ITS-217.1-7": "the whole or part of property (in this subsection and subsection (8) referred to as “internal property”) or of a qualifying service",
    "ITS-217.1-8": "the reference in that section to “property or a service” is to be read as a reference to “attributable property or an attributable service, within the meaning of those terms in paragraph 217.1(6)(a)”",
    "ITS-217.2-1": "A qualifying taxpayer that is resident in Canada may elect to determine tax under section 218.01 in accordance with paragraph 218.01(a)",
    "ITS-217.2-2": "An election made under subsection (1) by a qualifying taxpayer shall (a) be made in prescribed form containing prescribed information",
    "ITS-217.2-3": "An election made under subsection (1) by a qualifying taxpayer shall become effective on the first day of the specified year set out in the form",
    "ITS-217.2-4": "An election made under subsection (1) by a qualifying taxpayer ceases to have effect on the earlier of",
    "ITS-217.2-5": "A qualifying taxpayer that has made an election under subsection (1) may revoke the election, effective on the first day of a specified year of the qualifying taxpayer that begins at least two years after the election became effective",
    "ITS-217.2-6": "any subsequent election under that subsection is not a valid election unless the first day of the specified year set out in the subsequent election is at least two years after the day on which the revocation became effective",
    "ITS-218-1": "every recipient of an imported taxable supply shall pay to Her Majesty in right of Canada tax calculated at the rate of 5% on the value of the consideration for the imported taxable supply",
    "ITS-218.01-1": "every qualifying taxpayer shall, for each specified year of the qualifying taxpayer, pay to Her Majesty in right of Canada tax calculated at the rate of 5% on (a) if an election under subsection 217.2(1) is in effect for the specified year, the amount determined by the formula A + B where",
    "ITS-218.1-1A": "every person that is resident in a participating province and is the recipient of an imported taxable supply that is a supply of intangible personal property or a service",
    "ITS-218.1-1B": "every person that (i) is a registrant and is the recipient of a supply, included in paragraph (b) of the definition imported taxable supply in section 217, of property the physical possession of which is transferred to the registrant in a particular participating province",
    "ITS-218.1-1.1": "Section 3 of Part II of Schedule IX applies for the purpose of subparagraph (1)(b)(ii)",
    "ITS-218.1-1.2": "every qualifying taxpayer that is resident in a participating province shall, for each specified year of the qualifying taxpayer and for each particular participating province, pay to Her Majesty in right of Canada, in addition to the tax payable under section 218.01, tax calculated at the tax rate for the particular participating province on",
    "ITS-218.1-1.3": "a qualifying taxpayer is deemed to be resident in a province at any time if, at that time, (a) the qualifying taxpayer has a qualifying establishment in the province",
    "ITS-218.1-2": "that tax is not payable unless it is an amount of tax that (a) is prescribed for the purposes of paragraph (a) of the description of F in subsection 225.2(2)",
    "ITS-218.1-3": "Subsection (1) does not apply to (a) an imported taxable supply of intangible personal property or a service made to a person who is resident in the Nova Scotia offshore area or the Newfoundland offshore area unless",
    "ITS-218.1-4": "a person that acquires property or a service for consumption, use or supply in the Nova Scotia offshore area or the Newfoundland offshore area is deemed to acquire the property or service for consumption, use or supply in that area only to the extent that it is acquired for consumption, use or supply in that area in the course of an offshore activity",
    "ITS-218.2-1": "Tax under this Division (other than tax under section 218.01 or subsection 218.1(1.2)) that is calculated on an amount of consideration for a supply that becomes due at any time, or is paid at any time without having become due, becomes payable at that time",
    "ITS-218.3-1": "Tax under section 218.01 and subsection 218.1(1.2) that is determined for a specified year of a qualifying taxpayer becomes payable by the qualifying taxpayer on",
    "ITS-219-1": "if the person is a registrant, the person shall, on or before the day on or before which the person’s return under section 238 for the reporting period in which the tax became payable is required to be filed, pay the tax to the Receiver General and",
    "ITS-220-IC": "intangible capital of a specified person means any of the following that is consumed or used by the specified person in the process of creating, developing or bringing into existence intangible personal property",
    "ITS-220-IR": "intangible resource of a specified person means (a) all or part of intangible personal property supplied to, or created, developed or brought into existence by, the specified person that is not support capital of the specified person",
    "ITS-220-LA": "labour activity of a specified person means anything done by an employee of the specified person in the course of, or in relation to, the office or employment of the employee",
    "ITS-220-SC": "support capital of a specified person means all or part of intangible personal property that is consumed or used by the specified person in the process of creating, developing or bringing into existence property (other than intangible personal property)",
    "ITS-220-SR": "support resource of a specified person means (a) all or part of property (other than intangible personal property) supplied to, or created, developed or brought into existence by, the specified person that is not intangible capital of the specified person",
    "ITS-220-2": "a person (other than a financial institution) is a specified person throughout a taxation year of the person if the person (i) carries on, at any time in the taxation year, a business through a permanent establishment of the person outside Canada",
    "ITS-220-3": "internal use of a support resource, or of an intangible resource, of a specified person occurs during a taxation year of the specified person if",
    "ITS-220-4": "the specified person is deemed (i) to have rendered, during the taxation year, a service of internally using the support resource at a permanent establishment of the specified person outside Canada",
    "ITS-220-5": "the specified person is deemed (i) to have made available, during the taxation year, at a permanent establishment of the specified person outside Canada intangible personal property",
}

COMBOS = [
    ("ITS-218.1-3", "218.1(1)", "exception"),
    ("ITS-218.1-2", "218.1(1)", "exception"),
    ("ITS-218.1-1.3", "132.1", "notwithstanding"),
    ("ITS-218-1", "this Part", "subjectTo"),
]

EVALUATOR = r"""
/-- Whole dollars as an amount, for golden cases. -/
def d (n : Int) : Amount := Amount.ofInt n

/-- A rule's formula, or zero where the rule does not compute. -/
def ruleFormula (r : Rule) : Expr := r.formula.getD (Expr.lit (d 0))

/-- s. 217 external charge / qualifying consideration: `A - B`. -/
def chargeAB (a b : Amount) : Amount :=
  evalExpr [("formulaAmountA", a), ("formulaAmountB", b)] (ruleFormula rule_ITS_217_EC)

/-- s. 218 tax: `5% of the value of the consideration`. -/
def tax218 (consideration : Amount) : Amount :=
  evalExpr [("considerationValue", consideration)] (ruleFormula rule_ITS_218_1)

/-- s. 218.01(a) base: `internal charges total + external charges total`. -/
def base21801 (internal external : Amount) : Amount :=
  evalExpr [("internalChargesTotal", internal),
            ("externalChargesTotal", external)] (ruleFormula rule_ITS_218_01_1)

/-- s. 218.1(1) tax: `rate x consideration x extent`. -/
def tax2181 (rate consideration extent : Amount) : Amount :=
  evalExpr [("provTaxRate", rate), ("considerationValue", consideration),
            ("extentPercent", extent)] (ruleFormula rule_ITS_218_1_1A)
"""

GOLDEN = [
    ("golden_fp1_tax218_five_percent",
     "amountEq (tax218 (d 10000)) (d 500) = true"),
    ("golden_fp2_tax218_zero",
     "amountEq (tax218 (d 0)) (d 0) = true"),
    ("golden_fp3_external_charge_a_minus_b",
     "amountEq (chargeAB (d 1000) (d 300)) (d 700) = true"),
    ("golden_fp4_base21801_internal_plus_external",
     "amountEq (base21801 (d 700) (d 300)) (d 1000) = true"),
    ("golden_fp5_tax2181_half_extent",
     "amountEq (tax2181 ⟨8, 100⟩ (d 10000) ⟨50, 100⟩) (d 400) = true"),
    ("golden_fp6_tax2181_full_extent",
     "amountEq (tax2181 ⟨8, 100⟩ (d 10000) ⟨100, 100⟩) (d 800) = true"),
]

INTERACTIONS = [
    ("combo_tax218_on_charge_base",
     "amountEq (tax218 (base21801 (d 700) (d 300))) (d 50) = true"),
    ("combo_tax2181_zero_extent",
     "amountEq (tax2181 ⟨8, 100⟩ (d 10000) (d 0)) (d 0) = true"),
    ("combo_charge_zero_when_equal",
     "amountEq (chargeAB (d 500) (d 500)) (d 0) = true"),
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


# Each inner list is one statutory route, with all listed facts required.
# prescribedPersonInSpecifiedYear includes membership in a prescribed class.
# Both expenditure tax event facts refer to tax under s. 218.01 or
# s. 218.1(1.2) on that same qualifying expenditure. The positive amount
# is qualifying consideration or an external charge for a foreign outlay
# or expense. Province in any paragraph (1)(b) route means a particular
# participating province.
GATES = {
    "ITS-217.1-1": [
        ["financialInstitutionInSpecifiedYear", nexus]
        for nexus in (
            "residentInCanadaInSpecifiedYear",
            "qualifyingEstablishmentInCanadaInSpecifiedYear",
            "activityInCanadaWithMajorityResidentBeneficialOwnersInSpecifiedYear",
            "prescribedPersonInSpecifiedYear",
        )
    ],
    "ITS-217.1-6": [
        ["qualifyingTaxpayer", "positiveQualifyingExpenditureFromForeignOutlay",
         "registrantInReportingPeriod", tax_event]
        for tax_event in (
            "expenditureTaxBecamePayableInReportingPeriod",
            "expenditureTaxPaidBeforePayableInReportingPeriod",
        )
    ],
    "ITS-217.2-1": [["qualifyingTaxpayer", "residentInCanada"]],
    "ITS-218-1": [["recipientOfImportedTaxableSupply"]],
    "ITS-218.01-1": [["qualifyingTaxpayer"]],
    "ITS-218.1-1A": [[
        "residentInParticipatingProvince",
        "recipientOfImportedTaxableIntangiblePropertyOrService",
        "prescribedExtentOfAcquisitionForConsumptionUseOrSupplyInParticipatingProvinces",
    ]],
    "ITS-218.1-1B": [
        ["registrantWithParagraphBPropertyPossessionTransferredInProvince"],
        ["paragraphB01ThroughB3PropertyDeliveredOrAvailableInProvince", "residentInThatProvince"],
        ["paragraphB01ThroughB3PropertyDeliveredOrAvailableInProvince", "registrant"],
        ["recipientOfParagraphC1DOrESupplyMadeInProvince"],
    ],
    "ITS-218.1-1.2": [["qualifyingTaxpayer", "residentInParticipatingProvince"]],
    "ITS-219-1": [["divisionTaxPayable"]],
}


def render_facts(facts):
    return "[" + ", ".join(f".{fact}" for fact in facts) + "]"


def render(rules, labels, definition_ids, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Excise Tax Act (E-15): rules block eta-imported-taxable-supplies,",
        "-- Part IX Division IV: tax on imported taxable supplies.",
        "import CaLaw.Rules",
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
        if "importedSupplyCond" in r:
            alternatives = ", ".join(render_facts(facts) for facts in r["importedSupplyCond"])
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    importedSupplyCond := some [{alternatives}] }}")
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
    lines += [
        "",
        "theorem all_explicit_condition_rules_lifted :",
        "    rules.all (fun r => r.conditions.isEmpty == r.importedSupplyCond.isNone) = true := by decide",
        "",
        "/-- Paragraph (a) of either qualifying-taxpayer computation requires the election.",
        "    The rule's applicability gate still holds for paragraph (b) without an election. -/",
        "def electionBranchApplies (r : Rule) (facts : List ImportedSupplyFact) : Bool :=",
        "  (r.id == rule_ITS_218_01_1.id || r.id == rule_ITS_218_1_1_2.id) &&",
        "    evalRuleImportedSupplyCond r facts && facts.contains .electionInEffectForSpecifiedYear",
        "",
    ]
    for rule_id, alternatives in GATES.items():
        name = lean_name(rule_id)
        for i, facts in enumerate(alternatives, start=1):
            lines.append(
                f"theorem {name}_gate_{i} : "
                f"evalRuleImportedSupplyCond {name} {render_facts(facts)} = true := by decide")
            for j, missing in enumerate(facts, start=1):
                present = [fact for fact in facts if fact != missing]
                lines.append(
                    f"theorem {name}_gate_{i}_without_{j} : "
                    f"evalRuleImportedSupplyCond {name} {render_facts(present)} = false := by decide")
    for rule_id in ("ITS-218.01-1", "ITS-218.1-1.2"):
        name = lean_name(rule_id)
        gate_facts = GATES[rule_id][0]
        for suffix, facts, expected in (
            ("with_election", gate_facts + ["electionInEffectForSpecifiedYear"], "true"),
            ("without_election", gate_facts, "false"),
            ("with_election_only", ["electionInEffectForSpecifiedYear"], "false"),
        ):
            lines.append(
                f"theorem {name}_{suffix} : "
                f"electionBranchApplies {name} {render_facts(facts)} = {expected} := by decide")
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
    for r in DATA:
        r["quote"] = QUOTES[r["id"]]
    cache = json.load(open(CACHE, encoding="utf-8"))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    rules = DATA
    if GATES.keys() != {r["id"] for r in rules if r["conditions"]}:
        raise ValueError("Typed gates must cover all rules with explicit conditions")
    for r in rules:
        if r["id"] in GATES:
            r["importedSupplyCond"] = GATES[r["id"]]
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
    with open(EXPORT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    n_formula = sum(1 for r in rules if r["formula"] is not None)
    n_conds = sum(len(r["conditions"]) for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, "
        f"{n_formula} typed formulas, {n_conds} prose conditions, "
        f"{len(COMBOS)} combination theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
