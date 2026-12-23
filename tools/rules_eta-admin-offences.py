#!/usr/bin/env python3
# Drafter: Google Gemini (Antigravity, Gemini 4 Neon)
# Reader: Google Gemini (fresh isolated same-family second reading; same
# family as the drafter, so the reading stands as a second reading and
# earns no cross-family credit)
"""Rules block eta-admin-offences: Excise Tax Act (E-15), Part IX,
Division VIII, Subdivision F (ss. 326 to 332): failure to file/comply
offence, compliance orders and penalty exemption (s. 326); tax evasion and false
statement offences, indictment election, administrative penalty bar and
stay of Tax Court appeal (s. 327); electronic suppression of sales
device definitions, offences, indictment election, penalty bar and stay
(s. 327.1); confidential information offences and definitions (s. 328);
wilful failure to pay/collect/remit and general residual offence
(s. 329); officer/director/agent liability (s. 330); bar on reducing
minimum punishment or suspending sentence (s. 331); and information/
complaint authority, multi-offence informations, territorial
jurisdiction and 8-year summary limitation (s. 332). Split from
eta-imports-admin per Steward's decision on claim issue #883; claimed
whole as issue #1092 (untriggered: 8 sections, 24 rules, 18 closure
terms).

Statement hash: stmt-4f0fd5bf (the eta-imports-admin brief hash, from
claim issue #883, carried by its sibling sub-blocks).
Claim issue: #1092.

No rule carries a typed formula (comparators, boundary, properties:
not-applicable): statutory sentencing fine ranges (including percentage
bounds in ss. 327(1)(f), 327(2)(a) and 329(1)(a)) are judicial
sentencing bounds rather than deterministic amount computations, and
are carried in prose alongside verbatim statutory time limits in
`amounts`. Prose conditions in `conditions` are recorded as marked debt
under Design Plan v2 until a later lift types them.

Definition closure (18 terms):
- Encoded in-block (3 cross-reference definition rules): s. 327.1(1)
  (incorporating s. 285.01(1) definitions including electronic
  suppression of sales device), s. 328(3) official and confidential
  information (incorporating s. 295(1)).
- Relied on by reference outside this block (9): Minister, Tax Court,
  commercial activity, person, tax, net tax (s. 123(1)), s. 285.01(1),
  s. 295(1), plus referenced penalty/record/disclosure sections
  ss. 280.1, 280.11, 283-285.1, 286, 291, 295.
- Named gaps (6): wilfully, knowingly, without lawful excuse, false or
  deceptive, substantially the same facts, and case-law mental elements.

Run: python3 tools/rules_eta-admin-offences.py
Then: lake env lean CaLaw/Rules/EtaAdminOffences.lean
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
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "EtaAdminOffences.lean")
JSON_OUT = os.path.join(ROOT, "results", "eta-admin-offences-rules.json")


def E(kind, target, words, note=""):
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
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}
DEBT = " Prose conditions marked debt (Design Plan v2)."

DATA = [
    # ===== Section 326 =====
    R(
        "ETA-326-1",
        "326(1)",
        "326",
        "prohibition",
        "every person",
        "Failing to file or make a return as and when required under Part IX, "
        "or failing to comply with s. 286(2), s. 291(2), or a s. 326(2) "
        "compliance order, is a summary conviction offence punishable (in "
        "addition to any penalty otherwise provided) by a fine of $1,000 to "
        "$25,000, or both that fine and up to twelve months imprisonment."
        + DEBT,
        [
            "the person fails to file or make a return as and when required by or under Part IX, or fails to comply with s. 286(2), s. 291(2), or a compliance order made under s. 326(2)",
        ],
        "Every person who fails to file or make a return as and when "
        "required by or under this Part or who fails to comply with "
        "subsection 286(2) or 291(2) or with an order made under subsection "
        "(2) is guilty of an offence and, in addition to any penalty "
        "otherwise provided, is liable on summary conviction to (a) a fine "
        "of not less than $1,000 and not more than $25,000; or (b) both a "
        "fine referred to in paragraph (a) and imprisonment for a term not "
        "exceeding twelve months.",
        amounts=[
            ("minimum fine for s. 326(1) offence, $", 1000, 1),
            ("maximum fine for s. 326(1) offence, $", 25000, 1),
            ("maximum imprisonment for s. 326(1) offence, months", 12, 1),
        ],
    ),
    R(
        "ETA-326-2",
        "326(2)",
        "326",
        "power",
        "the convicting court",
        "Where a person is convicted under subsection 326(1) of failing to "
        "comply with a Part IX provision or regulation, the court may make "
        "such order as it deems proper to enforce compliance." + DEBT,
        [
            "the person has been convicted by a court of an offence under subsection 326(1) for failure to comply with a Part IX provision or regulation",
        ],
        "Where a person has been convicted by a court of an offence under "
        "subsection (1) for a failure to comply with a provision of this "
        "Part or a regulation made under this Part, the court may make such "
        "order as it deems proper in order to enforce compliance with the "
        "provision.",
    ),
    R(
        "ETA-326-3",
        "326(3)",
        "326",
        "exemption",
        "a person convicted under section 326",
        "A person convicted under section 326 of failing to comply with Part "
        "IX or its regulations is not liable to pay a penalty under "
        "ss. 280.1, 280.11, 283 to 284.1 or a Part IX regulation for the "
        "same failure, unless a notice of assessment for the penalty was "
        "issued before the information or complaint giving rise to the "
        "conviction was laid or made." + DEBT,
        [
            "the person is convicted under section 326 of failing to comply with a Part IX provision or regulation",
            "no notice of assessment for the administrative penalty was issued before the information or complaint giving rise to the conviction was laid or made",
        ],
        "A person that is convicted under this section of failing to comply "
        "with a provision of this Part or a regulation made under this Part "
        "is not liable to pay a penalty imposed under any of sections 280.1, "
        "280.11 and 283 to 284.1 or under a regulation made under this Part "
        "for the same failure, unless a notice of assessment for the penalty "
        "was issued before the information or complaint giving rise to the "
        "conviction was laid or made.",
        overrides=[
            E(
                "exception",
                "sections 280.1, 280.11 and 283 to 284.1 or a regulation made under this Part",
                "is not liable to pay a penalty imposed under any of sections 280.1, 280.11 and 283 to 284.1 or under a regulation made under this Part for the same failure",
                "Bars overlapping administrative penalties for the same failure unless assessed prior to the information or complaint.",
            ),
        ],
    ),

    # ===== Section 327 =====
    R(
        "ETA-327-1",
        "327(1)",
        "327",
        "prohibition",
        "every person",
        "Making or participating in false/deceptive statements (a), "
        "destroying/altering/falsifying documents to evade tax or obtain an "
        "improper refund/rebate (b), wilfully evading or attempting to evade "
        "compliance/payment/remittance (c), wilfully obtaining or attempting "
        "to obtain an improper rebate/refund (d), or conspiring to commit "
        "(a)-(c) (e) is a summary offence punishable (in addition to any "
        "other penalty) by a fine of 50% to 200% of tax/refund sought (or "
        "$1,000 to $25,000 if unascertainable), or both that fine and up to "
        "two years imprisonment. Wilfully and false or deceptive are named "
        "gaps." + DEBT,
        [
            "the person commits an act described in paragraph 327(1)(a), (b), (c), (d) or (e)",
        ],
        "Every person who has (a) made, or participated in, assented to or "
        "acquiesced in the making of, false or deceptive statements in a "
        "return, application, certificate, statement, document or answer "
        "filed or made as required by or under this Part or the regulations "
        "made under this Part, (b) for the purpose of evading payment or "
        "remittance of any tax or net tax payable under this Part, or "
        "obtaining a refund or rebate to which the person is not entitled "
        "under this Part, (i) destroyed, altered, mutilated, secreted or "
        "otherwise disposed of any documents of a person, or (ii) made, or "
        "assented to or acquiesced in the making of, false or deceptive "
        "entries, or omitted, or assented to or acquiesced in the omission, "
        "to enter a material particular in the documents of a person, (c) "
        "wilfully, in any manner, evaded or attempted to evade compliance "
        "with this Part or payment or remittance of tax or net tax imposed "
        "under this Part, (d) wilfully, in any manner, obtained or attempted "
        "to obtain a rebate or refund to which the person is not entitled "
        "under this Part, or (e) conspired with any person to commit an "
        "offence described in any of paragraphs (a) to (c), is guilty of an "
        "offence and, in addition to any penalty otherwise provided, is "
        "liable on summary conviction to (f) a fine of not less than 50%, "
        "and not more than 200%, of the amount of the tax or net tax that "
        "was sought to be evaded, or of the rebate or refund sought, or, "
        "where the amount that was sought to be evaded cannot be "
        "ascertained, a fine of not less than $1,000 and not more than "
        "$25,000, or (g) both a fine referred to in paragraph (f) and "
        "imprisonment for a term not exceeding two years.",
        amounts=[
            ("minimum summary fine rate for s. 327(1) offence, %", 50, 100),
            ("maximum summary fine rate for s. 327(1) offence, %", 200, 100),
            ("minimum fallback summary fine for s. 327(1) offence, $", 1000, 1),
            ("maximum fallback summary fine for s. 327(1) offence, $", 25000, 1),
            ("maximum summary imprisonment for s. 327(1) offence, years", 2, 1),
        ],
    ),
    R(
        "ETA-327-2",
        "327(2)",
        "327",
        "penalty",
        "every person charged with an offence under subsection 327(1)",
        "At the election of the Attorney General of Canada, a person charged "
        "under subsection 327(1) may be prosecuted on indictment and if "
        "convicted is liable (in addition to any other penalty) to a fine of "
        "100% to 200% of tax/refund sought (or $2,000 to $25,000 if "
        "unascertainable), or both that fine and up to five years "
        "imprisonment." + DEBT,
        [
            "the person is charged with an offence described in subsection 327(1)",
            "the Attorney General of Canada elects to prosecute on indictment",
            "the person is convicted",
        ],
        "Every person who is charged with an offence described in subsection "
        "(1) may, at the election of the Attorney General of Canada, be "
        "prosecuted on indictment and, if convicted, is, in addition to any "
        "penalty otherwise provided, liable to (a) a fine of not less than "
        "100%, and not more than 200%, of the amount of the tax or net tax "
        "that was sought to be evaded, or of the rebate or refund sought, "
        "or, where the amount that was sought to be evaded cannot be "
        "ascertained, a fine of not less than $2,000 and not more than "
        "$25,000, or (b) both a fine referred to in paragraph (a) and "
        "imprisonment for a term not exceeding five years.",
        amounts=[
            ("minimum indictable fine rate for s. 327(2) offence, %", 100, 100),
            ("maximum indictable fine rate for s. 327(2) offence, %", 200, 100),
            ("minimum fallback indictable fine for s. 327(2) offence, $", 2000, 1),
            ("maximum fallback indictable fine for s. 327(2) offence, $", 25000, 1),
            ("maximum indictable imprisonment for s. 327(2) offence, years", 5, 1),
        ],
    ),
    R(
        "ETA-327-3",
        "327(3)",
        "327",
        "exemption",
        "a person convicted of an offence under section 327",
        "A person convicted under section 327 is not liable to pay a penalty "
        "under ss. 280.1, 280.11, 283 to 285.1 or a Part IX regulation for "
        "the same evasion or attempt unless a notice of assessment for that "
        "penalty was issued before the information or complaint giving rise "
        "to the conviction was laid or made." + DEBT,
        [
            "the person is convicted of an offence under section 327",
            "no notice of assessment for the administrative penalty was issued before the information or complaint giving rise to the conviction was laid or made",
        ],
        "A person that is convicted of an offence under this section is not "
        "liable to pay a penalty imposed under any of sections 280.1, 280.11 "
        "and 283 to 285.1 or under a regulation made under this Part for the "
        "same evasion or attempt unless a notice of assessment for that "
        "penalty was issued before the information or complaint giving rise "
        "to the conviction was laid or made.",
        overrides=[
            E(
                "exception",
                "sections 280.1, 280.11 and 283 to 285.1 or a regulation made under this Part",
                "is not liable to pay a penalty imposed under any of sections 280.1, 280.11 and 283 to 285.1 or under a regulation made under this Part for the same evasion or attempt",
                "Bars overlapping administrative penalties on s. 327 conviction unless assessed before the information or complaint.",
            ),
        ],
    ),
    R(
        "ETA-327-4",
        "327(4)",
        "327",
        "power",
        "the Minister",
        "Where substantially the same facts are at issue in a Part IX appeal "
        "and a section 327 prosecution, the Minister may file a stay of "
        "proceedings with the Tax Court, staying the Tax Court proceedings "
        "pending final determination of the prosecution. Substantially the "
        "same facts is a named gap." + DEBT,
        [
            "an appeal under Part IX and a prosecution under section 327 put substantially the same facts at issue",
        ],
        "Where, in any appeal under this Part, substantially the same facts "
        "are at issue as those that are at issue in a prosecution under this "
        "section, the Minister may file a stay of proceedings with the Tax "
        "Court and thereupon the proceedings before the Tax Court are stayed "
        "pending final determination of the outcome of the prosecution.",
    ),

    # ===== Section 327.1 =====
    R(
        "ETA-327.1-1",
        "327.1(1)",
        "327.1",
        "definition",
        "the Act",
        "The definitions in subsection 285.01(1) (including electronic "
        "suppression of sales device, outside this block) apply in section "
        "327.1.",
        [],
        "The definitions in subsection 285.01(1) apply in this section.",
    ),
    R(
        "ETA-327.1-2",
        "327.1(2)",
        "327.1",
        "prohibition",
        "every person",
        "Without lawful excuse (proof on the person), using (a), acquiring "
        "or possessing (b), designing/manufacturing/selling/transferring "
        "(c), supplying installation/upgrade/maintenance for (d) an "
        "electronic suppression of sales device in relation to s. 286 "
        "records, or participating/assenting/acquiescing/conspiring (e), is "
        "a summary offence punishable (in addition to any other penalty) by "
        "a fine of $10,000 to $500,000, or up to two years imprisonment, or "
        "both. Without lawful excuse is a named gap." + DEBT,
        [
            "the person has no lawful excuse (the proof of which lies on the person)",
            "the person commits an act described in paragraph 327.1(2)(a), (b), (c), (d) or (e)",
        ],
        "Every person that, without lawful excuse, the proof of which lies "
        "on the person, (a) uses an electronic suppression of sales device "
        "or a similar device or software in relation to records that are "
        "required to be kept by any person under section 286, (b) acquires "
        "or possesses an electronic suppression of sales device, or a right "
        "in respect of an electronic suppression of sales device, that is, "
        "or is intended to be, capable of being used in relation to records "
        "that are required to be kept by any person under section 286, (c) "
        "designs, develops, manufactures, possesses for sale, offers for "
        "sale, sells, transfers or otherwise makes available to another "
        "person an electronic suppression of sales device that is, or is "
        "intended to be, capable of being used in relation to records that "
        "are required to be kept by any person under section 286, (d) "
        "supplies installation, upgrade or maintenance services for an "
        "electronic suppression of sales device that is, or is intended to "
        "be, capable of being used in relation to records that are required "
        "to be kept by any person under section 286, or (e) participates in, "
        "assents to or acquiesces in the commission of, or conspires with "
        "any person to commit, an offence described in any of paragraphs (a) "
        "to (d), is guilty of an offence and, in addition to any penalty "
        "otherwise provided, is liable on summary conviction to a fine of "
        "not less than $10,000 and not more than $500,000 or to imprisonment "
        "for a term not exceeding two years, or to both.",
        amounts=[
            ("minimum summary fine for s. 327.1(2) offence, $", 10000, 1),
            ("maximum summary fine for s. 327.1(2) offence, $", 500000, 1),
            ("maximum summary imprisonment for s. 327.1(2) offence, years", 2, 1),
        ],
        defLinks=["ETA-327.1-1"],
    ),
    R(
        "ETA-327.1-3",
        "327.1(3)",
        "327.1",
        "penalty",
        "every person charged with an offence under subsection 327.1(2)",
        "At the election of the Attorney General of Canada, a person charged "
        "under subsection 327.1(2) may be prosecuted on indictment and if "
        "convicted is liable (in addition to any other penalty) to a fine of "
        "$50,000 to $1,000,000, or up to five years imprisonment, or both."
        + DEBT,
        [
            "the person is charged with an offence described in subsection 327.1(2)",
            "the Attorney General of Canada elects to prosecute on indictment",
            "the person is convicted",
        ],
        "Every person that is charged with an offence described in "
        "subsection (2) may, at the election of the Attorney General of "
        "Canada, be prosecuted on indictment and, if convicted, is, in "
        "addition to any penalty otherwise provided, liable to a fine of not "
        "less than $50,000 and not more than $1,000,000 or to imprisonment "
        "for a term not exceeding five years, or to both.",
        amounts=[
            ("minimum indictable fine for s. 327.1(3) offence, $", 50000, 1),
            ("maximum indictable fine for s. 327.1(3) offence, $", 1000000, 1),
            ("maximum indictable imprisonment for s. 327.1(3) offence, years", 5, 1),
        ],
    ),
    R(
        "ETA-327.1-4",
        "327.1(4)",
        "327.1",
        "exemption",
        "a person convicted of an offence under section 327.1",
        "A person convicted under section 327.1 is not liable to pay a "
        "penalty under ss. 280.1, 280.11, 283 to 285.1 or a Part IX "
        "regulation for the same action unless a notice of assessment for "
        "that penalty was issued before the information or complaint giving "
        "rise to the conviction was laid or made." + DEBT,
        [
            "the person is convicted of an offence under section 327.1",
            "no notice of assessment for the administrative penalty was issued before the information or complaint giving rise to the conviction was laid or made",
        ],
        "A person that is convicted of an offence under this section is not "
        "liable to pay a penalty imposed under any of sections 280.1, 280.11 "
        "and 283 to 285.1 or under a regulation made under this Part for the "
        "same action unless a notice of assessment for that penalty was "
        "issued before the information or complaint giving rise to the "
        "conviction was laid or made.",
        overrides=[
            E(
                "exception",
                "sections 280.1, 280.11 and 283 to 285.1 or a regulation made under this Part",
                "is not liable to pay a penalty imposed under any of sections 280.1, 280.11 and 283 to 285.1 or under a regulation made under this Part for the same action",
                "Bars overlapping administrative penalties on s. 327.1 conviction unless assessed before the information or complaint.",
            ),
        ],
    ),
    R(
        "ETA-327.1-5",
        "327.1(5)",
        "327.1",
        "power",
        "the Minister",
        "If substantially the same facts are at issue in a Part IX appeal "
        "and a section 327.1 prosecution, the Minister may file a stay of "
        "proceedings with the Tax Court, staying the Tax Court proceedings "
        "pending final determination of the prosecution. Substantially the "
        "same facts is a named gap." + DEBT,
        [
            "an appeal under Part IX and a prosecution under section 327.1 put substantially the same facts at issue",
        ],
        "If, in any appeal under this Part, substantially the same facts are "
        "at issue as those that are at issue in a prosecution under this "
        "section, the Minister may file a stay of proceedings with the Tax "
        "Court and upon that filing the proceedings before the Tax Court are "
        "stayed pending final determination of the outcome of the "
        "prosecution.",
    ),

    # ===== Section 328 =====
    R(
        "ETA-328-1",
        "328(1)",
        "328",
        "prohibition",
        "every person",
        "Contravening subsection 295(2) or knowingly contravening an order "
        "under subsection 295(5.1) (s. 295 outside this block) is a summary "
        "offence punishable by a fine up to $5,000, or up to twelve months "
        "imprisonment, or both. Knowingly is a named gap." + DEBT,
        [
            "the person contravenes subsection 295(2) or knowingly contravenes an order made under subsection 295(5.1)",
        ],
        "Every person who (a) contravenes subsection 295(2), or (b) "
        "knowingly contravenes an order made under subsection 295(5.1) is "
        "guilty of an offence and liable on summary conviction to a fine not "
        "exceeding $5,000 or to imprisonment for a term not exceeding twelve "
        "months, or to both.",
        amounts=[
            ("maximum fine for s. 328(1) offence, $", 5000, 1),
            ("maximum imprisonment for s. 328(1) offence, months", 12, 1),
        ],
    ),
    R(
        "ETA-328-2",
        "328(2)",
        "328",
        "prohibition",
        "every person or official provided confidential information under subsection 295(5)",
        "A person provided confidential information for a particular purpose "
        "under para. 295(5)(b),(c),(g),(k),(l),(m) or (n), or an official "
        "provided confidential information under para. 295(5)(a),(d),(e) or "
        "(h), who knowingly uses, provides, or allows provision/access for "
        "any other purpose commits a summary offence punishable by a fine up "
        "to $5,000, or up to twelve months imprisonment, or both. Knowingly "
        "is a named gap." + DEBT,
        [
            "the person or official was provided confidential information for a particular purpose under the listed paragraphs of subsection 295(5)",
            "for any other purpose, the person knowingly uses, provides to any person, allows the provision to any person of, or allows any person access to that information",
        ],
        "Every person (a) to whom confidential information has been provided "
        "for a particular purpose under paragraph 295(5)(b), (c), (g), (k), "
        "(l), (m) or (n), or (b) who is an official to whom confidential "
        "information has been provided for a particular purpose pursuant to "
        "paragraph 295(5)(a), (d), (e) or (h), and who for any other purpose "
        "knowingly uses, provides to any person, allows the provision to any "
        "person of, or allows any person access to, that information is "
        "guilty of an offence and liable on summary conviction to a fine not "
        "exceeding $5,000 or to imprisonment for a term not exceeding twelve "
        "months, or to both.",
        amounts=[
            ("maximum fine for s. 328(2) offence, $", 5000, 1),
            ("maximum imprisonment for s. 328(2) offence, months", 12, 1),
        ],
        defLinks=["ETA-328-3-OFF", "ETA-328-3-CI"],
    ),
    R(
        "ETA-328-3-OFF",
        "328(3)",
        "328",
        "definition",
        "the Act",
        "In subsections 328(1) and (2), official has the meaning assigned by "
        "subsection 295(1) (outside this block).",
        [],
        "In subsections (1) and (2), official and confidential information "
        "have the meanings assigned by subsection 295(1).",
    ),
    R(
        "ETA-328-3-CI",
        "328(3)",
        "328",
        "definition",
        "the Act",
        "In subsections 328(1) and (2), confidential information has the "
        "meaning assigned by subsection 295(1) (outside this block).",
        [],
        "In subsections (1) and (2), official and confidential information "
        "have the meanings assigned by subsection 295(1).",
    ),

    # ===== Section 329 =====
    R(
        "ETA-329-1",
        "329(1)",
        "329",
        "prohibition",
        "every person",
        "Wilfully failing to pay, collect or remit tax or net tax as and "
        "when required under Part IX is a summary offence punishable (in "
        "addition to any penalty or interest otherwise provided) by a fine "
        "up to $1,000 plus 20% of the tax or net tax that should have been "
        "paid, collected or remitted, or both that fine and up to six months "
        "imprisonment. Wilfully is a named gap." + DEBT,
        [
            "the person wilfully fails to pay, collect or remit tax or net tax as and when required under Part IX",
        ],
        "Every person who wilfully fails to pay, collect or remit tax or net "
        "tax as and when required under this Part is guilty of an offence "
        "punishable on summary conviction and liable, in addition to any "
        "penalty or interest otherwise provided, to (a) a fine not exceeding "
        "the aggregate of $1,000 and an amount equal to 20% of the amount of "
        "tax or net tax that should have been paid, collected or remitted; "
        "or (b) both a fine referred to in paragraph (a) and imprisonment "
        "for a term not exceeding six months.",
        amounts=[
            ("fixed maximum fine component for s. 329(1) offence, $", 1000, 1),
            ("variable maximum fine rate for s. 329(1) offence, %", 20, 100),
            ("maximum imprisonment for s. 329(1) offence, months", 6, 1),
        ],
    ),
    R(
        "ETA-329-2",
        "329(2)",
        "329",
        "prohibition",
        "every person",
        "Failing to comply with any Part IX provision for which no other "
        "penalty is provided under Subdivision F is a summary offence "
        "punishable by a fine not exceeding $1,000." + DEBT,
        [
            "the person fails to comply with a provision of Part IX",
            "no other penalty is provided under Subdivision F for that failure",
        ],
        "Every person who fails to comply with any provision of this Part "
        "for which no other penalty is provided under this Subdivision is "
        "guilty of an offence punishable on summary conviction and liable to "
        "a fine not exceeding $1,000.",
        amounts=[
            ("maximum fine for s. 329(2) offence, $", 1000, 1),
        ],
    ),

    # ===== Section 330 =====
    R(
        "ETA-330",
        "330",
        "330",
        "prohibition",
        "every officer, director or agent of a person other than an individual",
        "Where a non-individual commits a Part IX offence, every officer, "
        "director or agent who directed, authorized, assented to, acquiesced "
        "in or participated in its commission is a party to and guilty of "
        "the offence and liable to its punishment, whether or not the entity "
        "has been prosecuted or convicted." + DEBT,
        [
            "a person other than an individual is guilty of an offence under Part IX",
            "the officer, director or agent directed, authorized, assented to, acquiesced in or participated in the commission of the offence",
        ],
        "Where a person other than an individual is guilty of an offence "
        "under this Part, every officer, director or agent of the person who "
        "directed, authorized, assented to, acquiesced in or participated in "
        "the commission of the offence is a party to and guilty of the "
        "offence and liable on conviction to the punishment provided for the "
        "offence, whether the person has been prosecuted or convicted.",
    ),

    # ===== Section 331 =====
    R(
        "ETA-331",
        "331",
        "331",
        "prohibition",
        "the court in any prosecution or proceeding under Part IX",
        "Notwithstanding the Criminal Code or any other law, the court has "
        "neither the power to impose less than the minimum fine or "
        "imprisonment fixed by Part IX nor the power to suspend sentence.",
        [],
        "Notwithstanding the Criminal Code or any other law, the court has, "
        "in any prosecution or proceeding under this Part, neither the power "
        "to impose less than the minimum fine or imprisonment fixed by this "
        "Part nor the power to suspend sentence.",
        overrides=[
            E(
                "notwithstanding",
                "the Criminal Code or any other law",
                "Notwithstanding the Criminal Code or any other law",
                "Displaces general sentencing discretion under the Criminal Code or other laws to preserve Part IX minimum punishments and bar suspended sentences.",
            ),
        ],
    ),

    # ===== Section 332 =====
    R(
        "ETA-332-1",
        "332(1)",
        "332",
        "power",
        "an officer of the CRA, a member of the RCMP, or a person authorized by the Minister",
        "An information or complaint under Part IX may be laid or made by a "
        "CRA officer, an RCMP member, or a Minister-authorized person; any "
        "information or complaint purporting to be laid under Part IX is "
        "deemed laid by a Minister-authorized person and cannot be "
        "questioned for lack of authority except by the Minister or a person "
        "acting for the Minister or Her Majesty in right of Canada.",
        [],
        "An information or complaint under this Part may be laid or made by "
        "any officer of the Canada Revenue Agency, by a member of the Royal "
        "Canadian Mounted Police or by any person authorized to do so by the "
        "Minister and, where an information or complaint purports to have "
        "been laid or made under this Part, it shall be deemed to have been "
        "laid or made by a person so authorized by the Minister and shall "
        "not be called in question for lack of authority of the informant or "
        "complainant, except by the Minister or a person acting for the "
        "Minister or for Her Majesty in right of Canada.",
        overrides=[
            E(
                "deeming",
                "an information or complaint purporting to be laid under Part IX, deemed laid by a person authorized by the Minister",
                "shall be deemed to have been laid or made by a person so authorized by the Minister",
                "Deems authority of the informant/complainant for any information purporting to be laid under Part IX.",
            ),
            E(
                "exception",
                "the Minister or a person acting for the Minister or for Her Majesty in right of Canada",
                "except by the Minister or a person acting for the Minister or for Her Majesty in right of Canada",
                "Carves out only the Minister or Crown representative from the bar on challenging informant authority.",
            ),
        ],
    ),
    R(
        "ETA-332-2",
        "332(2)",
        "332",
        "permission",
        "an informant or complainant under Part IX",
        "An information or complaint for a Part IX offence may cover one or "
        "more offences, and no information, complaint, warrant, conviction "
        "or other proceeding is objectionable or insufficient because it "
        "relates to two or more offences.",
        [],
        "An information or complaint in respect of an offence under this "
        "Part may be for one or more offences and no information, complaint, "
        "warrant, conviction or other proceeding in a prosecution under this "
        "Part is objectionable or insufficient by reason of the fact that it "
        "relates to two or more offences.",
    ),
    R(
        "ETA-332-3",
        "332(3)",
        "332",
        "power",
        "any court with territorial jurisdiction over the accused",
        "An information or complaint for a Part IX offence may be heard, "
        "tried or determined by any court where the accused is resident, "
        "carrying on a commercial activity, found, apprehended, or in "
        "custody within its territorial jurisdiction, notwithstanding that "
        "the matter did not arise within that jurisdiction." + DEBT,
        [
            "the accused is resident, carrying on a commercial activity, found or apprehended, or in custody within the court's territorial jurisdiction",
        ],
        "An information or complaint in respect of an offence under this "
        "Part may be heard, tried or determined by any court where the "
        "accused is resident, carrying on a commercial activity, found or "
        "apprehended or is in custody within its territorial jurisdiction "
        "notwithstanding the matter of the information or complaint did not "
        "arise within its territorial jurisdiction.",
        overrides=[
            E(
                "notwithstanding",
                "ordinary territorial-origin venue rules",
                "notwithstanding the matter of the information or complaint did not arise within its territorial jurisdiction",
                "Confers venue based on accused presence/activity even when the offence did not arise in that district.",
            ),
        ],
    ),
    R(
        "ETA-332-4",
        "332(4)",
        "332",
        "applicationGate",
        "an informant or complainant under Part IX",
        "A summary conviction information or complaint under the Criminal "
        "Code for a Part IX offence may be laid or made on or before the day "
        "that is eight years after the day the matter arose." + DEBT,
        [
            "the information or complaint is laid or made on or before the day that is eight years after the day the matter arose",
        ],
        "An information or complaint under the provisions of the Criminal "
        "Code relating to summary convictions, in respect of an offence "
        "under this Part, may be laid or made on or before the day that is "
        "eight years after the day the matter of the information or "
        "complaint arose.",
        amounts=[
            ("summary conviction limitation period for Part IX offences, years", 8, 1),
        ],
    ),
]

COMBOS = [
    ("ETA-326-3", "sections 280.1, 280.11 and 283 to 284.1 or a regulation made under this Part", "exception"),
    ("ETA-331", "the Criminal Code or any other law", "notwithstanding"),
    ("ETA-332-1", "an information or complaint purporting to be laid under Part IX, deemed laid by a person authorized by the Minister", "deeming"),
]

GOLDEN = [
    (
        "golden_326_offence_and_exemption",
        '(rule_ETA_326_1.kind == .prohibition && '
        'rule_ETA_326_1.amounts.map (·.2) == [⟨1000, 1⟩, ⟨25000, 1⟩, ⟨12, 1⟩] && '
        'rule_ETA_326_3.kind == .exemption) = true',
    ),
    (
        "golden_327_and_327_1_summary_and_indictable",
        '(rule_ETA_327_1.kind == .prohibition && rule_ETA_327_2.kind == .penalty && '
        'rule_ETA_327_1_2.kind == .prohibition && rule_ETA_327_1_2.defLinks == ["ETA-327.1-1"] && '
        'rule_ETA_327_1_3.kind == .penalty) = true',
    ),
    (
        "golden_331_and_332_procedure",
        '(rule_ETA_331.kind == .prohibition && '
        'edgeExists rules "ETA-331" "the Criminal Code or any other law" .notwithstanding && '
        'rule_ETA_332_4.kind == .applicationGate && '
        'rule_ETA_332_4.amounts.map (·.2) == [⟨8, 1⟩]) = true',
    ),
]

NUMBER_WORDS = {2: "two", 5: "five", 6: "six", 8: "eight", 12: "twelve"}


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


def render(rules, labels, definition_ids, path):
    lines = [
        "-- Generated by tools/rules_eta-admin-offences.py from its encoded rule data. Do not edit by hand.",
        "-- Excise Tax Act (E-15): rules block eta-admin-offences (ss. 326 to 332).",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        "namespace CaLaw.Rules.EtaAdminOffences",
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
                    f"      {{ kind := .{o['kind']}, target := {lean_str(o['target'])}, "
                    f"targetEncoded := {'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, note := {lean_str(o['note'])} }},"
                )
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append("    formula := none,")
        amts = ", ".join(f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels rules = true := by decide")
    lines.append("theorem provisions_match_sections : provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true := by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules = true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide")
    for i, (rid, target, kind) in enumerate(COMBOS):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules "
            f"{lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )
    lines.append("")
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append("end CaLaw.Rules.EtaAdminOffences")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    cache = json.load(open(CACHE))
    inst = {i["chapter"]: i for i in cache["en-acts"]}[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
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
            failures.append(f"{r['id']}: section {r['section']} not in structural layer")
        text = texts.get(r["section"], "")
        if r["quote"] not in text:
            failures.append(f"{r['id']}: quote not verbatim in s. {r['section']}")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words not verbatim in s. {r['section']}")
            o["targetEncoded"] = o["kind"] != "deeming" and o["target"] in provisions
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: bad defLink {link}")
        for a in r["amounts"]:
            unit = a[0].rsplit(", ", 1)[-1]
            if a[2] == 100 and unit == "%":
                forms = [f"{a[1]}%", f"{a[1]:,} per cent"]
                ok = any(f in r["quote"] for f in forms)
            elif a[2] == 1 and unit == "$":
                ok = f"${a[1]:,}" in r["quote"]
            else:
                forms = [f"{a[1]:,} {unit}"]
                if a[1] in NUMBER_WORDS:
                    forms.append(NUMBER_WORDS[a[1]] + " " + unit)
                ok = a[2] == 1 and any(f in r["quote"] for f in forms)
            if not ok:
                failures.append(f"{r['id']}: amount {a} not in quote")
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    enc = sum(1 for r in rules for o in r["overrides"] if o["targetEncoded"])
    print(
        f"{CHAPTER} eta-admin-offences: {len(rules)} rules, {total_edges} override edges "
        f"({enc} encoded, {total_edges - enc} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, rendered EtaAdminOffences.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print("all quote, override-words, section, and defLink checks pass")


if __name__ == "__main__":
    main()
