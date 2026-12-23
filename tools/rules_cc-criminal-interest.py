#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6
# Independent bilingual review pending.
"""Criminal Code ss. 347, 347.01, 347.1 and S.C. 2023, c. 26, ss. 613–615.
Claim #1820, parent #976, statement hash stmt-6f9f8b01.
The new provisions commenced January 1, 2025 by SI/2024-25 under s. 616.
The s. 614 saving covers receipt only. Section 615 disapplies only
paragraph 347.1(2)(a.1) to its specified pre-commencement agreements and
receipts. Section 613 supplies the Code meanings for both transition rules.
Criminal Interest Rate Regulations, SOR/2024-114, ss. 1–3, supply
external exemptions and the cost limit. Bank Act s. 2, Interest Act s. 2,
Tax Rebate Discounting Act and provincial laws remain external dependencies.
Conditional rule premises are lifted. Rate calculations remain external.
The two-year-less-a-day maximum stays in prose because of mixed units.
Run python3 tools/rules_cc-criminal-interest.py to render and check.
"""

import html
import hashlib
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcCriminalInterest.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-criminal-interest-rules.json")


LIFTED = {
    'CC-347-1': 'offenceRoute',
    'CC-347-1-A': 'offenceRoute',
    'CC-347-1-B': 'offenceRoute',
    'CC-347-3': 'presumedReceiptKnowledge',
    'CC-347-4': 'actuarialCertificate',
    'CC-347-5': 'noticeFailure',
    'CC-347-6': 'crossExamination',
    'CC-347-8': 'taxRebateDiscount',
    'CC-347.01-1': 'regulationScope',
    'CC-347.01-2': 'hypotheticalRegulationScope',
    'CC-347.01-3': 'regulationRecommendation',
    'CC-347.1-2': 'paydayExclusion',
    'CC-347.1-2-A': 'paydayAmountAndTerm',
    'CC-347.1-2-A1': 'paydayCostParagraph',
    'CC-347.1-2.1': 'regulationRecommendation',
    'CC-347.1-2.2': 'continuedPaydayExclusion',
    'CC-347.1-3': 'provinceDesignation',
    'CC-347.1-4': 'provinceRevocation',
}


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

DEBT = " Prose conditions marked debt (Design Plan v2)."
BREAK = ["CC-321-BREAK"]
PLACE = ["CC-348-3"]


DATA = [
    R('CC-347-1', '347(1)', '347', 'prohibition', 'the person',
      'Despite any other Act of Parliament, section 347 criminalizes entering or offering to enter an agreement or arrangement to receive interest at a criminal rate, advertising such an offer, or receiving any payment or partial payment of interest at a criminal rate. Paragraphs (a) and (b) prescribe alternative penalties, including a maximum fine of $25,000 on summary conviction.',
      ['The person enters or offers to enter an agreement or arrangement to receive interest at a criminal rate, advertises such an offer, or receives a payment or partial payment of interest at a criminal rate. For the receipt route only, S.C. 2023, c. 26, s. 614 excludes the new criminal-rate definition when interest at a criminal rate under the new definition is received on or after January 1, 2025 under an agreement or arrangement to receive interest entered before that date, and the interest would not have been at a criminal rate under the prior definition.'],
      'Despite any other Act of Parliament, every person who enters or offers to enter into an agreement or arrangement to receive interest at a criminal rate, who advertises an offer to enter into an agreement or arrangement that provides for the receipt of interest at a criminal rate or who receives a payment or partial payment of interest at a criminal rate is',
      overrides=[{'kind': 'notwithstanding', 'target': 'other Acts of Parliament', 'targetEncoded': False, 'words': 'Despite any other Act of Parliament', 'note': 'The provision takes priority over inconsistent Acts of Parliament, subject to applicable exclusions and transition rules.'}], amounts=[], defLinks=['CC-2-PERSON', 'CC-347-2-CRIMINAL-RATE', 'CC-347-2-INTEREST']),
    R('CC-347-1-A', '347(1)(a)', '347', 'penalty', 'the convicted person',
      'A person committing the subsection 347(1) offence is guilty of an indictable offence and liable to imprisonment for up to five years.',
      ['The person enters or offers to enter an agreement or arrangement to receive interest at a criminal rate, advertises such an offer, or receives a payment or partial payment of interest at a criminal rate. For the receipt route only, S.C. 2023, c. 26, s. 614 excludes the new criminal-rate definition when interest at a criminal rate under the new definition is received on or after January 1, 2025 under an agreement or arrangement to receive interest entered before that date, and the interest would not have been at a criminal rate under the prior definition.'],
      'guilty of an indictable offence and liable to imprisonment for a term not exceeding five years; or',
      overrides=[], amounts=[('maximum imprisonment, years', 5, 1)], defLinks=['CC-347-2-CRIMINAL-RATE', 'CC-347-2-INTEREST']),
    R('CC-347-1-B', '347(1)(b)', '347', 'penalty', 'the convicted person',
      'A person committing the subsection 347(1) offence is guilty of an offence punishable on summary conviction and liable to a fine up to $25,000 or imprisonment up to two years less a day, or both.',
      ['The person enters or offers to enter an agreement or arrangement to receive interest at a criminal rate, advertises such an offer, or receives a payment or partial payment of interest at a criminal rate. For the receipt route only, S.C. 2023, c. 26, s. 614 excludes the new criminal-rate definition when interest at a criminal rate under the new definition is received on or after January 1, 2025 under an agreement or arrangement to receive interest entered before that date, and the interest would not have been at a criminal rate under the prior definition.'],
      'guilty of an offence punishable on summary conviction and liable to a fine of not more than $25,000 or to imprisonment for a term of not more than two years less a day, or to both.',
      overrides=[], amounts=[('maximum fine, dollars', 25000, 1)], defLinks=['CC-347-2-CRIMINAL-RATE', 'CC-347-2-INTEREST']),
    R('CC-347-2-CREDIT-ADVANCED', '347(2)', '347', 'definition', 'the Act',
      'For section 347, credit advanced means the following. The money and monetary value of goods, services or benefits actually advanced or to be advanced, including under an offer if accepted, less required deposit balances and fees, fines, penalties, commissions and similar charges or expenses directly or indirectly incurred under the original or a collateral agreement or arrangement.',
      [],
      'credit advanced means the aggregate of the money and the monetary value of any goods, services or benefits actually advanced or to be advanced under an agreement or arrangement, or that would be advanced if an agreement or arrangement — as offered, including in an advertisement — was entered into, minus the aggregate of any required deposit balance and any fee, fine, penalty, commission and other similar charge or expense directly or indirectly incurred under the original or any collateral agreement or arrangement;',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347-2-CRIMINAL-RATE', '347(2)', '347', 'definition', 'the Act',
      'For section 347, criminal rate means the following. An annual percentage rate of interest, calculated under generally accepted actuarial practices and principles, exceeding 35 per cent on the credit advanced.',
      [],
      'criminal rate means an annual percentage rate of interest calculated in accordance with generally accepted actuarial practices and principles that exceeds 35 per cent on the credit advanced;',
      overrides=[], amounts=[('strict threshold, per cent', 35, 1)], defLinks=['CC-347-2-CREDIT-ADVANCED']),
    R('CC-347-2-INSURANCE-CHARGE', '347(2)', '347', 'definition', 'the Act',
      'For section 347, insurance charge means the following. The cost of insuring the risk of the person advancing or to advance credit, where the face amount of insurance does not exceed the credit advanced.',
      [],
      'insurance charge means the cost of insuring the risk assumed by the person who advances or is to advance credit under an agreement or arrangement, where the face amount of the insurance does not exceed the credit advanced;',
      overrides=[], amounts=[], defLinks=['CC-347-2-CREDIT-ADVANCED']),
    R('CC-347-2-INTEREST', '347(2)', '347', 'definition', 'the Act',
      'For section 347, interest means the following. All charges and expenses paid or payable for advancing credit, by or on behalf of the recipient, regardless of payee, including those that would arise on acceptance. It excludes repayment of credit, insurance charges, official fees, overdraft charges, required deposit balances and mortgage or hypothec property taxes.',
      [],
      'interest means the aggregate of all charges and expenses, whether in the form of a fee, fine, penalty, commission or other similar charge or expense or in any other form, paid or payable for the advancing of credit under an agreement or arrangement, or that would be paid or payable if such an agreement or arrangement was entered into, by or on behalf of the person to whom the credit is or is to be advanced, or would be advanced, irrespective of the person to whom any such charges and expenses are or are to be paid or payable, or would be paid or payable, but does not include any repayment of credit advanced or any insurance charge, official fee, overdraft charge, required deposit balance or, in the case of a mortgage or hypothec transaction, any amount required to be paid on account of property taxes;',
      overrides=[], amounts=[], defLinks=['CC-347-2-CREDIT-ADVANCED']),
    R('CC-347-2-OFFICIAL-FEE', '347(2)', '347', 'definition', 'the Act',
      'For section 347, official fee means the following. A fee required by law to be paid to a governmental authority in connection with perfecting security under an agreement or arrangement for advancing credit.',
      [],
      'official fee means a fee required by law to be paid to any governmental authority in connection with perfecting any security under an agreement or arrangement for the advancing of credit;',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347-2-OVERDRAFT-CHARGE', '347(2)', '347', 'definition', 'the Act',
      'For section 347, overdraft charge means the following. A charge up to five dollars for creating or increasing an overdraft, imposed by a credit union or caisse populaire wholly or substantially comprising natural persons, or a deposit-taking institution whose deposits are insured in whole or part by the Canada Deposit Insurance Corporation or guaranteed in whole or part by the Quebec Deposit Insurance Board.',
      [],
      'overdraft charge means a charge not exceeding five dollars for the creation of or increase in an overdraft, imposed by a credit union or caisse populaire the membership of which is wholly or substantially comprised of natural persons or a deposit taking institution the deposits in which are insured, in whole or in part, by the Canada Deposit Insurance Corporation or guaranteed, in whole or in part, by the Quebec Deposit Insurance Board;',
      overrides=[], amounts=[('maximum overdraft charge, dollars', 5, 1)], defLinks=[]),
    R('CC-347-2-REQUIRED-DEPOSIT-BALANCE', '347(2)', '347', 'definition', 'the Act',
      'For section 347, required deposit balance means the following. A fixed or ascertainable amount of money actually advanced or to be advanced under the agreement, required as a condition of the agreement to be deposited or invested by or for the recipient, that may be available on default to or for the benefit of the person advancing or to advance the money.',
      [],
      'required deposit balance means a fixed or an ascertainable amount of the money actually advanced or to be advanced under an agreement or arrangement that is required, as a condition of the agreement or arrangement, to be deposited or invested by or on behalf of the person to whom the advance is or is to be made and that may be available, in the event of his defaulting in any payment, to or for the benefit of the person who advances or is to advance the money.',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347-3', '347(3)', '347', 'definition', 'the Act',
      'Receipt of any payment or partial payment of interest at a criminal rate raises a rebuttable presumption that the recipient knew the nature of the payment and that it was received at a criminal rate.',
      ['The person receives a payment or partial payment of interest at a criminal rate.', 'There is no evidence to the contrary.'],
      'Where a person receives a payment or partial payment of interest at a criminal rate, he shall, in the absence of evidence to the contrary, be deemed to have knowledge of the nature of the payment and that it was received at a criminal rate.',
      overrides=[{'kind': 'deeming', 'target': 'knowledge of the nature of the payment and its receipt at a criminal rate', 'targetEncoded': False, 'words': 'in the absence of evidence to the contrary, be deemed to have knowledge', 'note': 'The recipient’s knowledge is rebuttably presumed.'}], amounts=[], defLinks=['CC-347-2-CRIMINAL-RATE', 'CC-347-2-INTEREST']),
    R('CC-347-4', '347(4)', '347', 'definition', 'the Act',
      'In proceedings under section 347, a certificate from a Fellow of the Canadian Institute of Actuaries calculating the annual percentage rate on credit advanced and setting out the calculations and supporting information is proof of the rate absent contrary evidence, without proof of the apparent signer’s signature or official character.',
      ['The proceeding is under section 347.', 'The certificate is from a Fellow of the Canadian Institute of Actuaries and states that the Fellow calculated the annual percentage rate on credit advanced, with the calculations and supporting information.', 'There is no evidence to the contrary.'],
      'In any proceedings under this section, a certificate of a Fellow of the Canadian Institute of Actuaries stating that they have calculated the annual percentage rate of interest on any credit advanced and setting out the calculations and the information on which they are based is, in the absence of evidence to the contrary, proof of the annual percentage rate of interest without proof of the signature or official character of the person appearing to have signed the certificate.',
      overrides=[], amounts=[], defLinks=['CC-347-2-CREDIT-ADVANCED']),
    R('CC-347-5', '347(5)', '347', 'prohibition', 'the court',
      'A subsection 347(4) certificate cannot be received in evidence unless the party intending to produce it gave the accused or defendant reasonable notice of that intention with a copy of the certificate.',
      ['The party intending to produce the certificate has failed to give the accused or defendant reasonable notice of that intention together with a copy of the certificate.'],
      'A certificate referred to in subsection (4) shall not be received in evidence unless the party intending to produce it has given to the accused or defendant reasonable notice of that intention together with a copy of the certificate.',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347-6', '347(6)', '347', 'permission', 'the accused or defendant',
      'An accused or defendant against whom a subsection 347(4) certificate is produced may require the actuary to attend for cross-examination with leave of the court.',
      ['The certificate is produced against the accused or defendant.', 'The court grants leave.'],
      'An accused or a defendant against whom a certificate referred to in subsection (4) is produced may, with leave of the court, require the attendance of the actuary for the purposes of cross-examination.',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347-8', '347(8)', '347', 'exemption', 'the Act',
      'Section 347 does not apply to a transaction governed by the Tax Rebate Discounting Act.',
      ['The transaction is governed by the Tax Rebate Discounting Act.'],
      'This section does not apply to any transaction to which the Tax Rebate Discounting Act applies.',
      overrides=[{'kind': 'exception', 'target': '347(1)', 'targetEncoded': False, 'words': 'This section does not apply', 'note': 'Section-wide exclusion for transactions governed by the Tax Rebate Discounting Act.'}], amounts=[], defLinks=[]),
    R('CC-347.01-1', '347.01(1)', '347.01', 'exemption', 'the Act',
      'Section 347 does not apply to agreements or arrangements, or offers or advertisements of offers to enter them, provided for by regulation.',
      ['The agreement, arrangement, offer or advertisement is provided for by regulation.'],
      'Section 347 does not apply in respect of agreements or arrangements provided for by regulation or in respect of offers, or advertisements of offers, provided for by regulation, to enter into an agreement or arrangement.',
      overrides=[{'kind': 'exception', 'target': '347(1)', 'targetEncoded': False, 'words': 'Section 347 does not apply', 'note': 'The regulatory exclusion applies to section 347.'}], amounts=[], defLinks=[]),
    R('CC-347.01-2', '347.01(2)', '347.01', 'exemption', 'the Act',
      'Section 347 also does not apply to offers or advertisements of offers where the agreement or arrangement, if entered into, would be considered provided for by regulation.',
      ['The hypothetical agreement or arrangement would be provided for by regulation.'],
      'Section 347 also does not apply in respect of offers, or advertisements of offers, to enter into an agreement or arrangement if, had the agreement or arrangement been entered into, it would have been considered to be provided for by regulation.',
      overrides=[{'kind': 'exception', 'target': '347(1)', 'targetEncoded': False, 'words': 'Section 347 also does not apply', 'note': 'The exclusion reaches offers and advertisements for qualifying hypothetical agreements.'}], amounts=[], defLinks=[]),
    R('CC-347.01-3', '347.01(3)', '347.01', 'power', 'the Governor in Council',
      'The Governor in Council may make regulations, on the Minister of Justice’s recommendation after consultation with the Minister of Finance, specifying types or criteria for agreements or arrangements, or for offers and advertisements of offers, excluded from section 347.',
      ['The Minister of Justice recommends the regulation after consultation with the Minister of Finance.'],
      'The Governor in Council may, by regulation, on the recommendation of the Minister of Justice after consultation with the Minister of Finance, provide for',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347.1-1-INTEREST', '347.1(1)', '347.1', 'definition', 'the Act',
      'For subsection 347.1(2), interest has the meaning given in subsection 347(2).',
      [],
      'interest has the same meaning as in subsection 347(2).',
      overrides=[], amounts=[], defLinks=['CC-347-2-INTEREST']),
    R('CC-347.1-1-PAYDAY', '347.1(1)', '347.1', 'definition', 'the Act',
      'For subsection 347.1(2), a payday loan is an advance of money for a post-dated cheque, pre-authorized debit or similar future payment. Guarantees, suretyships, overdraft protection, property security, margin loans, pawnbroking, lines of credit and credit cards are excluded.',
      [],
      'payday loan means an advancement of money in exchange for a post-dated cheque, a pre-authorized debit or a future payment of a similar nature but not for any guarantee, suretyship, overdraft protection or security on property and not through a margin loan, pawnbroking, a line of credit or a credit card.',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347.1-2', '347.1(2)', '347.1', 'exemption', 'the Act',
      'Section 347 and section 2 of the Interest Act do not apply to a qualifying payday lender, excluding a financial institution within paragraphs (a) to (d) of the Bank Act section 2 definition, when all statutory conditions are met.',
      ['The person entered into or offered to enter a payday loan agreement to receive interest, advertised such an offer providing for interest, or received interest under such an agreement.', 'The amount advanced or to be advanced is at most $1,500 and the term is or would be at most 62 days.', 'The total cost of borrowing does not or would not exceed the regulatory limit when paragraph (2)(a.1) applies, subject to subsection (2.2). Under S.C. 2023, c. 26, s. 615, that paragraph does not apply to a person who entered a payday loan agreement to receive interest before January 1, 2025, or who on or after that date receives a payment or partial payment of interest under such an earlier agreement.', 'The person is licensed or otherwise specifically authorized under provincial law to enter the agreement.', 'The province is designated under subsection (3).', 'The person is not a financial institution within paragraphs (a) to (d) of the definition in section 2 of the Bank Act.'],
      'Section 347 and section 2 of the Interest Act do not apply to a person, other than a financial institution within the meaning of paragraphs (a) to (d) of the definition financial institution in section 2 of the Bank Act, who has entered into or has offered to enter into a payday loan agreement to receive interest, has advertised an offer to enter into a payday loan agreement that provides for the receipt of interest or has received interest under a payday loan agreement, if',
      overrides=[{'kind': 'exception', 'target': '347(1)', 'targetEncoded': False, 'words': 'Section 347 and section 2 of the Interest Act do not apply', 'note': 'Qualifying persons are excluded from section 347.'}, {'kind': 'exception', 'target': 'Interest Act 2', 'targetEncoded': False, 'words': 'Section 347 and section 2 of the Interest Act do not apply', 'note': ''}], amounts=[], defLinks=['CC-2-PERSON', 'CC-347.1-1-INTEREST', 'CC-347.1-1-PAYDAY']),
    R('CC-347.1-2.1', '347.1(2.1)', '347.1', 'power', 'the Governor in Council',
      'The Governor in Council may fix the paragraph 347.1(2)(a.1) limit by regulation on the recommendation of the Minister of Justice after consultation with the Minister of Finance.',
      ['The Minister of Justice recommends the limit after consulting the Minister of Finance.'],
      'For the purposes of paragraph (2)(a.1), the Governor in Council may, by regulation, on the recommendation of the Minister of Justice and after that Minister’s consultation with the Minister of Finance, fix the limit.',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347.1-2.2', '347.1(2.2)', '347.1', 'saving', 'the Act',
      'If section 347 did not apply to a person under subsection (2) immediately before a regulation under subsection (2.1) came into force, it continues not to apply if the agreement’s total borrowing cost did not exceed the previously applicable limit.',
      ['Section 347 did not apply to the person under subsection (2) immediately before the regulation came into force.', 'The total cost of borrowing under the agreement did not exceed the limit immediately before commencement.'],
      'If section 347 does not apply to a person by reason of subsection (2) immediately before a regulation made under subsection (2.1) comes into force, that section continues not to apply to the person if the total cost of borrowing under the agreement did not exceed the limit that applied immediately before the regulation came into force.',
      overrides=[{'kind': 'exception', 'target': '347(1)', 'targetEncoded': False, 'words': 'that section continues not to apply', 'note': 'Preserves the prior exemption subject to the former limit.'}], amounts=[], defLinks=[]),
    R('CC-347.1-3', '347.1(3)', '347.1', 'duty', 'the Governor in Council',
      'The Governor in Council shall designate a province by order at the request of its lieutenant governor in council if provincial legislative measures protect payday loan recipients and limit the total cost of borrowing under the agreements.',
      ['The lieutenant governor in council of the province requests designation.', 'Provincial legislative measures protect payday loan recipients and provide limits on total borrowing cost.'],
      'The Governor in Council shall, by order and at the request of the lieutenant governor in council of a province, designate the province for the purposes of this section if the province has legislative measures that protect recipients of payday loans and that provide for limits on the total cost of borrowing under the agreements.',
      overrides=[], amounts=[], defLinks=[]),
    R('CC-347.1-4', '347.1(4)', '347.1', 'duty', 'the Governor in Council',
      'The Governor in Council shall revoke a subsection (3) designation by order if the province’s lieutenant governor in council requests revocation or the specified legislative measures are no longer in force in the province.',
      ['The province’s lieutenant governor in council requests revocation, or the legislative measures described in subsection (3) are no longer in force.'],
      'The Governor in Council shall, by order, revoke the designation made under subsection (3) if requested to do so by the lieutenant governor in council of the province or if the legislative measures described in that subsection are no longer in force in that province.',
      overrides=[], amounts=[], defLinks=[]),
]
DATA.insert(next(i for i, r in enumerate(DATA) if r["id"] == "CC-347.1-2.1"),
    R("CC-347.1-2-A", "347.1(2)(a)", "347.1", "applicationGate", "the Act",
      "The subsection 347.1(2) exclusion requires money advanced or to be advanced of at most $1,500 and a term of at most 62 days.",
      ["The amount is or would be $1,500 or less and the term is or would be 62 days or less."],
      "the amount of money that is or would be advanced under the agreement is $1,500 or less and the term of the agreement is or would be 62 days or less;",
      amounts=[("maximum advance, dollars", 1500, 1), ("maximum term, days", 62, 1)]))

DATA.insert(next(i for i, r in enumerate(DATA) if r["id"] == "CC-347.1-2.1"),
    R("CC-347.1-2-A1", "347.1(2)(a.1)", "347.1", "applicationGate", "the Act",
      "For the subsection 347.1(2) exclusion, the total cost of borrowing must not exceed the regulatory limit, subject to subsection (2.2) and S.C. 2023, c. 26, s. 615.",
      ["The agreement’s total borrowing cost does not or would not exceed the regulatory limit, subject to subsection (2.2). S.C. 2023, c. 26, s. 615 disapplies paragraph (2)(a.1) to a person who entered a payday loan agreement to receive interest before January 1, 2025, or who on or after that date receives payment or partial payment of interest under such an earlier agreement. Other subsection (2) conditions remain."],
      "the total cost of borrowing under the agreement does not or would not exceed the limit fixed by regulation;",
      defLinks=[]))

# The transition targets the criminal-rate definition only for the receipt
# route, and the cost-limit paragraph only, respectively.

# Explicit definition dependencies, including references in the transitional Act.
for rid, links in {
    "CC-347-2-CREDIT-ADVANCED": ["CC-347-2-REQUIRED-DEPOSIT-BALANCE"],
    "CC-347-2-CRIMINAL-RATE": ["CC-347-2-CREDIT-ADVANCED", "CC-347-2-INTEREST"],
    "CC-347-2-INTEREST": ["CC-347-2-CREDIT-ADVANCED", "CC-347-2-INSURANCE-CHARGE",
                          "CC-347-2-OFFICIAL-FEE", "CC-347-2-OVERDRAFT-CHARGE",
                          "CC-347-2-REQUIRED-DEPOSIT-BALANCE"],
    "CC-347-4": ["CC-347-2-CREDIT-ADVANCED", "CC-347-2-INTEREST"],
    "CC-347.1-3": ["CC-347.1-1-PAYDAY"],
}.items():
    next(r for r in DATA if r["id"] == rid)["defLinks"] = links

COMBOS = [
    ("CC-347-3", "knowledge of the nature of the payment and its receipt at a criminal rate", "deeming"),
    ('CC-347-1', 'other Acts of Parliament', 'notwithstanding'),
    ('CC-347-8', '347(1)', 'exception'),
    ('CC-347.01-1', '347(1)', 'exception'),
    ('CC-347.01-2', '347(1)', 'exception'),
    ('CC-347.1-2', '347(1)', 'exception'),
    ('CC-347.1-2', 'Interest Act 2', 'exception'),
    ('CC-347.1-2.2', '347(1)', 'exception'),
]
GOLDEN = [
    ('criminal_rate', 'rule_CC_347_2_CRIMINAL_RATE.kind = .definition'),
    ('receipt_presumption', 'rule_CC_347_3.kind = .definition'),
    ('payday_exemption', 'rule_CC_347_1_2.kind = .exemption'),
    ('prior_receipt', 'rule_CC_347_1.kind = .prohibition'),
    ('prior_payday', 'rule_CC_347_1_2_A1.kind = .applicationGate'),
]

NUMBER_WORDS = {2: "two", 5: "five", 6: "six", 7: "seven", 10: "ten"}


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
    """First Section element per label, in document order (the
    body section; schedules come later in the file)."""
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


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append(
        "-- Generated by tools/rules_cc-criminal-interest.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Criminal Code (C-46): rules block cc-criminal-interest "
        "(ss. 347, 347.01, 347.1 and transitional provisions)."
    )
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.CcCriminalInterest")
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
        lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"]
        )
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        condition = r.get("criminalInterestCond")
        if condition is None:
            lines.append(f"    defLinks := [{links}] }}")
        else:
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    criminalInterestCond := some .{condition} }}")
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
    lines.extend("""private def earlierReceipt : CriminalInterestCase :=
  {
    route := some .receipt
    eventDay := some 20250101
    agreementDay := some 20241231
    newRateCriminal := true
    formerRateCriminal := some false
  }

example : CriminalInterestCond.eval earlierReceipt .offenceRoute = false := by decide
example : CriminalInterestCond.eval { earlierReceipt with formerRateCriminal := some true }
    .offenceRoute = true := by decide
example : CriminalInterestCond.eval { earlierReceipt with agreementDay := some 20250101 }
    .offenceRoute = true := by decide
example : CriminalInterestCond.eval { earlierReceipt with route := some .offer }
    .offenceRoute = true := by decide
example : CriminalInterestCond.eval { earlierReceipt with eventDay := some 20241231 }
    .offenceRoute = false := by decide
example : CriminalInterestCond.eval { earlierReceipt with agreementDay := none }
    .offenceRoute = false := by decide

example : CriminalInterestCond.eval
    { earlierReceipt with
      route := some .advertisement
      eventDay := some 20241231
      formerRateCriminal := some true
    } .offenceRoute = false := by decide
example : CriminalInterestCond.eval { earlierReceipt with contraryEvidenceAbsent := true }
    .presumedReceiptKnowledge = true := by decide
example : CriminalInterestCond.eval { route := some .receipt, hypotheticalProvidedForByRegulation := true }
    .hypotheticalRegulationScope = false := by decide
example : CriminalInterestCond.eval { route := some .offer, hypotheticalProvidedForByRegulation := true }
    .hypotheticalRegulationScope = true := by decide

private def paydayAtLimits : CriminalInterestCase :=
  {
    paydayInterestRoute := true
    advancedCents := some 150000
    termDays := some 62
    borrowingCostWithinLimit := true
    provinciallyAuthorized := true
    provinceDesignated := true
    outsideBankActClasses := true
  }

example : CriminalInterestCond.eval paydayAtLimits .paydayExclusion = true := by decide
example : CriminalInterestCond.eval { paydayAtLimits with advancedCents := some 150001 }
    .paydayExclusion = false := by decide
example : CriminalInterestCond.eval { paydayAtLimits with termDays := some 63 }
    .paydayExclusion = false := by decide

private def savedPaydayReceipt : CriminalInterestCase :=
  { paydayAtLimits with
    eventDay := some 20250101
    agreementDay := some 20241231
    receivedInterestUnderPaydayAgreement := true
    borrowingCostWithinLimit := false
  }

example : CriminalInterestCond.eval savedPaydayReceipt .paydayExclusion = true := by decide
example : CriminalInterestCond.eval { savedPaydayReceipt with provinceDesignated := false }
    .paydayExclusion = false := by decide
example : CriminalInterestCond.eval { savedPaydayReceipt with eventDay := some 20241231 }
    .paydayExclusion = false := by decide
example : CriminalInterestCond.eval { savedPaydayReceipt with agreementDay := some 20250101 }
    .paydayExclusion = false := by decide
example : CriminalInterestCond.eval
    {
      exemptImmediatelyBeforeLimitRegulation := true
      costWithinLimitImmediatelyBeforeRegulation := true
    } .continuedPaydayExclusion = true := by decide
private def earlierPaydayAgreement : CriminalInterestCase :=
  { paydayAtLimits with
    agreementDay := some 20241231
    enteredPaydayAgreementToReceiveInterest := true
    borrowingCostWithinLimit := false }

example : CriminalInterestCond.eval earlierPaydayAgreement .paydayExclusion = true := by decide
example : CriminalInterestCond.eval { earlierPaydayAgreement with agreementDay := some 20250101 }
    .paydayExclusion = false := by decide
example : CriminalInterestCond.eval { earlierPaydayAgreement with provinciallyAuthorized := false }
    .paydayExclusion = false := by decide
example : CriminalInterestCond.eval { earlierPaydayAgreement with outsideBankActClasses := false }
    .paydayExclusion = false := by decide

private def continued347Only : CriminalInterestCase :=
  { paydayAtLimits with
    borrowingCostWithinLimit := false
    exemptImmediatelyBeforeLimitRegulation := true
    costWithinLimitImmediatelyBeforeRegulation := true
  }

example : CriminalInterestCond.eval continued347Only .continuedPaydayExclusion = true := by decide
example : CriminalInterestCond.eval continued347Only .paydayExclusion = false := by decide
example : CriminalInterestCond.eval continued347Only .paydayCostParagraph = false := by decide
example : CriminalInterestCond.eval { exemptImmediatelyBeforeLimitRegulation := true }
    .continuedPaydayExclusion = false := by decide
example : CriminalInterestCond.eval
    {
      proceedingUnder347 := true
      fellowCertificate := true
      supportingCalculationsSupplied := true
      contraryEvidenceAbsent := true
    }
    .actuarialCertificate = true := by decide
example : CriminalInterestCond.eval
    {
      proceedingUnder347 := true
      fellowCertificate := true
      supportingCalculationsSupplied := true
    } .actuarialCertificate = false := by decide
example : CriminalInterestCond.eval { provinceRequestsRevocation := true }
    .provinceRevocation = true := by decide
example : CriminalInterestCond.eval {} .provinceRevocation = false := by decide
""".splitlines())
    lines.append("")
    lines.append("end CaLaw.Rules.CcCriminalInterest")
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
        actual = hashlib.sha256(open(os.path.join(ROOT, "src-data", "laws-lois-xml", rel), "rb").read()).hexdigest()
        if actual != expected:
            raise ValueError(f"source digest mismatch for {rel}: {actual}")
    cache = json.load(open(CACHE))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body" and s["label"] in {"347", "347.01", "347.1"}]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    texts = {k: re.sub(r" +([,;:.])", r"\1", v) for k, v in texts.items()}
    import xml.etree.ElementTree as ET
    annual_root = os.path.join(ROOT, "src-data", "laws-lois-xml", "annual-statutes-lois-annuelles")
    checks = {
        "en/2023/2023-c26_E.xml": {
            "614": ("does not apply in respect of any receipt", "would not have been at a criminal rate"),
            "615": ("Paragraph 347.1(2)(a.1)", "entered into a payday loan agreement to receive interest before that day"),
        },
        "fr/2023/2023-c26_F.xml": {
            "614": ("ne s’applique pas à toute perception", "n’auraient pas été à un taux criminel"),
            "615": ("L’alinéa 347.1(2)a.1)", "ne s’applique pas à la personne"),
        },
    }
    for rel, sections in checks.items():
        root = ET.parse(os.path.join(annual_root, rel))
        for label, anchors in sections.items():
            candidates = [" ".join(" ".join(e.itertext()).split()) for e in root.iter("Section") if e.findtext("Label") == label]
            if not any(all(a in text for a in anchors) for text in candidates):
                raise ValueError(f"Missing annual-statute anchors {rel} s. {label}")
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    lean_names = [
        "rule_" + r["id"].replace("-", "_").replace(".", "_") for r in rules
    ]
    if len(lean_names) != len(set(lean_names)):
        failures.append("duplicate generated Lean rule names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"] + ["CC-2-PERSON"]
    provisions = {r["provision"] for r in rules}
    if {r["section"] for r in rules} != {"347", "347.01", "347.1"}:
        failures.append("incorrect scope")
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(
                f"{r['id']}: section {r['section']} not in the "
                f"structural layer for {CHAPTER}"
            )
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue

        if r["quote"] not in text:
            failures.append(
                f"{r['id']}: quote is not a verbatim substring of "
                f"s. {r['section']} text"
            )
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(
                    f"{r['id']}: override words for target {o['target']} "
                    f"not a verbatim substring of s. {r['section']} text"
                )
            o["targetEncoded"] = o["kind"] != "deeming" and o["target"] in provisions
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(
                    f"{r['id']}: defLink {link} is not an encoded "
                    f"definition rule"
                )
        for a in r["amounts"]:
            # Every recorded amount is a whole number. Its label ends with the
            # unit as the statute prints it, after the last comma (for
            # example "..., years"), and the number followed by that unit
            # must appear verbatim in the rule's quote, in figures or, where
            # the statute spells it out ("five years"), in words.
            unit = a[0].rsplit(", ", 1)[-1]
            printed = f"{a[1]:,} " + unit
            forms = [printed]
            if a[1] in NUMBER_WORDS:
                forms.append(NUMBER_WORDS[a[1]] + " " + unit)
            if unit == "dollars":
                forms.append(f"${a[1]:,}")
            if a[2] != 1 or not any(f in r["quote"] for f in forms):
                failures.append(
                    f"{r['id']}: amount {a[0]!r} ({a[1]}/{a[2]}) is not "
                    f"printed in the quote as {printed!r}"
                )
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    conditional_ids = {rule["id"] for rule in rules if rule["conditions"]}
    if LIFTED.keys() != conditional_ids:
        raise ValueError(f"Unexpected conditional IDs: {LIFTED.keys() ^ conditional_ids}")
    for rule in rules:
        if rule["id"] in LIFTED:
            rule["criminalInterestCond"] = LIFTED[rule["id"]]
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    golden_cases = [
        {"id": "strict_rate", "facts": "The actuarially calculated annual percentage rate is exactly 35 percent.", "expected": "The criminal rate definition requires more than 35 percent.", "rules": ["CC-347-2-CRIMINAL-RATE"]},
        {"id": "receipt_knowledge", "facts": "A recipient receives interest at a criminal rate, with no contrary evidence.", "expected": "Subsection 347(3) presumes knowledge of the nature and criminal rate of the payment.", "rules": ["CC-347-3"]},
        {"id": "payday_boundary", "facts": "A non-bank authorized lender advances $1,500 for 62 days in a designated province within the regulatory cost limit.", "expected": "The subsection 347.1(2) exclusion applies if the payday definition and all other conditions are met. An excess term defeats the exclusion.", "rules": ["CC-347.1-2"]},
        {"id": "prior_receipt", "facts": "Interest is received after commencement under an earlier agreement and would not have been criminal under the prior definition.", "expected": "Section 614 excludes the new definition for this receipt, without excluding new offers.", "rules": ["CC-347-1"]},
        {"id": "prior_payday", "facts": "A payday agreement was entered before January 1, 2025.", "expected": "Section 615 disapplies paragraph 347.1(2)(a.1) to the person; other conditions remain.", "rules": ["CC-347.1-2-A1"]},
    ]
    with open(os.path.join(ROOT, "results", "cc-criminal-interest-golden.json"), "w", encoding="utf-8") as f:
        json.dump(golden_cases, f, indent=2, ensure_ascii=False)
        f.write("\n")
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(
        1 for r in rules for o in r["overrides"] if o["targetEncoded"]
    )
    unencoded_edges = total_edges - encoded_edges
    print(
        f"{CHAPTER} cc-criminal-interest: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, "
        f"{unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"rendered CcCriminalInterest.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print(
        "all quote, override-words, section, and defLink checks pass"
    )


if __name__ == "__main__":
    main()
