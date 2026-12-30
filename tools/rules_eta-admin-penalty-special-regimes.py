#!/usr/bin/env python3
# Drafting family: Anthropic Claude (Claude Code, Opus 5.5)
# Reading family: Anthropic Claude (fresh same-family second reading; same
# family as the drafter, so the reading stands as a second reading
# and earns no cross-family credit)
"""Rules block eta-admin-penalty-special-regimes: Excise Tax Act (E-15),
Part IX, Division VIII, Subdivision B, ss. 285.01 to 285.1: penalties
for electronic suppression of sales devices (s. 285.01), for evading
tax by false registration information (s. 285.02), for section 325
avoidance planning (s. 285.03), and for misrepresentation by a third
party, the planner and preparer penalties (s. 285.1). Claimed as issue
#1250; Steward approved it whole on 16 Dec 2026 under the scope
approved on #1136 (parent #883).

Statement hash: stmt-d394c393 (the child hash Steward gave on claim
issue #1250).
Claim issue: #1250.

Source: Justice Canada laws-lois-xml commit
855cdfc65207a6906c414e09a77d7f93267c5356, eng/acts/E-15.xml and
fra/lois/E-15.xml (lims:pit-date 2026-10-29, current-date 2026-10-29).

Typed formulas: s. 285.02, s. 285.03(2), s. 285.1(3)(a), s. 285.1(5)
and the s. 285.1(14) maximum. The fixed amounts of s. 285.01 and
s. 285.1(3)(b) are recorded in amounts, as the sibling
eta-admin-relief-direct-penalties records s. 283. The s. 285.1(5)
"A - B" is floored at nil by the general rule in s. 125. Prose
conditions in `conditions` are recorded as marked debt under Design
Plan v2.

Definition closure: encoded in-block are the two s. 285.01(1) terms,
the six s. 285.03(1) terms (two of which take the s. 285.1(1)
meaning) and the twelve s. 285.1(1) terms. Relied on by reference:
s. 123(1) (person, registrant, consumer, supply, property, service,
reporting period, net tax, Minister), s. 125, s. 285, s. 286, s. 296,
s. 325, ITA ss. 163.3 and 248(1). Named gaps: similar device or
software, records required to be kept, arm's length, gross negligence,
the prescribed percentages of s. 285.1(10) (regulations), fair market
value, good faith, clerical, secretarial and bookkeeping services,
specified employee, and every knowledge element that lives in case
law.

This tool is the checker and renderer. It checks sections, verbatim
quotes, override words, definition links, amounts, formulas and golden
values, and renders CaLaw/Rules/EtaAdminPenaltySpecialRegimes.lean and
results/eta-admin-penalty-special-regimes-rules.json.

Run: python3 tools/rules_eta-admin-penalty-special-regimes.py
Then: lake env lean CaLaw/Rules/EtaAdminPenaltySpecialRegimes.lean
"""

import html
import json
import os
import re
import sys
from fractions import Fraction

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "E-15"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "EtaAdminPenaltySpecialRegimes.lean")
JSON_OUT = os.path.join(ROOT, "results", "eta-admin-penalty-special-regimes-rules.json")


def E(kind, target, words, note=""):
    """An override edge; targetEncoded is computed by main()."""
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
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



D1 = [
    {'id': 'ETA-285.01-1-ECR',
     'provision': '285.01(1)',
     'section': '285.01',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.01, electronic cash register means a device that keeps a register or '
                  'supporting documents through the means of an electronic device or computer system '
                  'designed to record transaction data or any other electronic point-of-sale system.',
     'conditions': [],
     'overrides': [],
     'quote': 'electronic cash register means a device that keeps a register or supporting documents '
              'through the means of an electronic device or computer system designed to record '
              'transaction data or any other electronic point-of-sale system.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.01-1-ESSD',
     'provision': '285.01(1)',
     'section': '285.01',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.01, electronic suppression of sales device means (a) a software program '
                  'that falsifies the records of electronic cash registers, including transaction data '
                  'and transaction reports; or (b) a hidden programming option, preinstalled or '
                  'installed later, embedded in the operating system of an electronic cash register or '
                  'hardwired into it, that may be used to create a virtual second till, or may '
                  'eliminate or manipulate transaction records (preserved in digital formats or not) '
                  'in order to represent the actual or manipulated record of transactions in the '
                  'electronic cash register.',
     'conditions': [],
     'overrides': [],
     'quote': 'electronic suppression of sales device means (a) a software program that falsifies the '
              'records of electronic cash registers, including transaction data and transaction '
              'reports; or (b) a hidden programming option, whether preinstalled or installed at a '
              'later time, embedded in the operating system of an electronic cash register or '
              'hardwired into the electronic cash register that (i) may be used to create a virtual '
              'second till, or (ii) may eliminate or manipulate transaction records, which may or may '
              'not be preserved in digital formats, in order to represent the actual or manipulated '
              'record of transactions in the electronic cash register.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.01-1-ECR']},
    {'id': 'ETA-285.01-2-a',
     'provision': '285.01(2)(a)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that uses, or participates in the use of, a suppression device',
     'statement': 'Every person that uses, or that knowingly or under circumstances attributable to '
                  'neglect, carelessness or wilful default participates in, assents to or acquiesces '
                  'in the use of, an electronic suppression of sales device or a similar device or '
                  'software in relation to records required to be kept by any person under s. 286 is '
                  'liable to a penalty of $5,000, unless para. (b) applies.',
     'conditions': ['the person uses, or knowingly or under circumstances attributable to neglect, '
                    'carelessness or wilful default participates in, assents to or acquiesces in the '
                    'use of, an electronic suppression of sales device or a similar device or software',
                    'the device or software is used in relation to records that are required to be '
                    'kept by any person under section 286',
                    'paragraph (b) does not apply (the Minister had not already assessed the person a '
                    'penalty under s. 285.01 or ITA s. 163.3 when the action occurred)'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '285.01(2)(b)',
                    'targetEncoded': False,
                    'words': 'unless paragraph (b) applies',
                    'note': 'The $5,000 amount yields to the $50,000 amount of para. (b) for an action '
                            'after a prior assessment.'}],
     'quote': 'Every person that uses, or that knowingly, or under circumstances attributable to '
              'neglect, carelessness or wilful default, participates in, assents to or acquiesces in '
              'the use of, an electronic suppression of sales device or a similar device or software '
              'in relation to records that are required to be kept by any person under section 286 is '
              'liable to a penalty of (a) unless paragraph (b) applies, $5,000;',
     'formula': None,
     'amounts': [('penalty, $', 5000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-2-b',
     'provision': '285.01(2)(b)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that uses, or participates in the use of, a suppression device',
     'statement': "The s. 285.01(2) penalty is $50,000 if the person's action occurs after the "
                  'Minister has assessed a penalty payable by the person under s. 285.01 or under s. '
                  '163.3 of the Income Tax Act.',
     'conditions': ['the person is liable under the opening words of s. 285.01(2)',
                    'the action of the person occurs after the Minister has assessed a penalty payable '
                    'by the person under s. 285.01 or s. 163.3 of the Income Tax Act'],
     'overrides': [],
     'quote': 'Every person that uses, or that knowingly, or under circumstances attributable to '
              'neglect, carelessness or wilful default, participates in, assents to or acquiesces in '
              'the use of, an electronic suppression of sales device or a similar device or software '
              'in relation to records that are required to be kept by any person under section 286 is '
              'liable to a penalty of (a) unless paragraph (b) applies, $5,000; or (b) $50,000 if the '
              'action of the person occurs after the Minister has assessed a penalty payable by the '
              'person under this section or section 163.3 of the Income Tax Act .',
     'formula': None,
     'amounts': [('penalty, $', 50000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-3-a',
     'provision': '285.01(3)(a)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that acquires or possesses a suppression device or a right in respect of '
              'one',
     'statement': 'Every person that acquires or possesses an electronic suppression of sales device, '
                  'or a right in respect of one, that is, or is intended to be, capable of being used '
                  'in relation to records required to be kept by any person under s. 286 is liable to '
                  'a penalty of $5,000, unless para. (b) applies.',
     'conditions': ['the person acquires or possesses an electronic suppression of sales device or a '
                    'right in respect of one',
                    'the device is, or is intended to be, capable of being used in relation to records '
                    'that are required to be kept by any person under section 286',
                    'paragraph (b) does not apply'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '285.01(3)(b)',
                    'targetEncoded': False,
                    'words': 'unless paragraph (b) applies',
                    'note': 'The $5,000 amount yields to the $50,000 amount of para. (b) for an action '
                            'after a prior assessment.'}],
     'quote': 'Every person that acquires or possesses an electronic suppression of sales device or a '
              'right in respect of an electronic suppression of sales device that is, or is intended '
              'to be, capable of being used in relation to records that are required to be kept by any '
              'person under section 286 is liable to a penalty of (a) unless paragraph (b) applies, '
              '$5,000;',
     'formula': None,
     'amounts': [('penalty, $', 5000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-3-b',
     'provision': '285.01(3)(b)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that acquires or possesses a suppression device or a right in respect of '
              'one',
     'statement': "The s. 285.01(3) penalty is $50,000 if the person's action occurs after the "
                  'Minister has assessed a penalty payable by the person under s. 285.01 or s. 163.3 '
                  'of the Income Tax Act.',
     'conditions': ['the person is liable under the opening words of s. 285.01(3)',
                    'the action of the person occurs after the Minister has assessed a penalty payable '
                    'by the person under s. 285.01 or s. 163.3 of the Income Tax Act'],
     'overrides': [],
     'quote': 'Every person that acquires or possesses an electronic suppression of sales device or a '
              'right in respect of an electronic suppression of sales device that is, or is intended '
              'to be, capable of being used in relation to records that are required to be kept by any '
              'person under section 286 is liable to a penalty of (a) unless paragraph (b) applies, '
              '$5,000; or (b) $50,000 if the action of the person occurs after the Minister has '
              'assessed a penalty payable by the person under this section or section 163.3 of the '
              'Income Tax Act .',
     'formula': None,
     'amounts': [('penalty, $', 50000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-4-a',
     'provision': '285.01(4)(a)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that makes available, or services, a suppression device',
     'statement': 'Every person that designs, develops, manufactures, possesses for sale, offers for '
                  'sale, sells, transfers or otherwise makes available to another person, or supplies '
                  'installation, upgrade or maintenance services for, an electronic suppression of '
                  'sales device that is, or is intended to be, capable of being used in relation to '
                  'records required to be kept by any person under s. 286 is liable to a penalty of '
                  '$10,000, unless para. (b) or (c) applies.',
     'conditions': ['the person designs, develops, manufactures, possesses for sale, offers for sale, '
                    'sells, transfers or otherwise makes available to another person, or supplies '
                    'installation, upgrade or maintenance services for, an electronic suppression of '
                    'sales device',
                    'the device is, or is intended to be, capable of being used in relation to records '
                    'that are required to be kept by any person under section 286',
                    'neither paragraph (b) nor paragraph (c) applies'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '285.01(4)(b)',
                    'targetEncoded': False,
                    'words': 'unless paragraph (b) or (c) applies',
                    'note': 'The $10,000 amount yields to the $50,000 amount of para. (b).'},
                   {'kind': 'subjectTo',
                    'target': '285.01(4)(c)',
                    'targetEncoded': False,
                    'words': 'unless paragraph (b) or (c) applies',
                    'note': 'The $10,000 amount yields to the $100,000 amount of para. (c).'}],
     'quote': 'Every person that designs, develops, manufactures, possesses for sale, offers for sale, '
              'sells, transfers or otherwise makes available to another person, or that supplies '
              'installation, upgrade or maintenance services for, an electronic suppression of sales '
              'device that is, or is intended to be, capable of being used in relation to records that '
              'are required to be kept by any person under section 286 is liable to a penalty of (a) '
              'unless paragraph (b) or (c) applies, $10,000;',
     'formula': None,
     'amounts': [('penalty, $', 10000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-4-b',
     'provision': '285.01(4)(b)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that makes available, or services, a suppression device',
     'statement': "The s. 285.01(4) penalty is $50,000 if the person's action occurs after the "
                  'Minister has assessed a penalty payable by the person under s. 285.01(2) or (3) or '
                  's. 163.3(2) or (3) of the Income Tax Act, unless para. (c) applies.',
     'conditions': ['the person is liable under the opening words of s. 285.01(4)',
                    'the action of the person occurs after the Minister has assessed a penalty payable '
                    'by the person under s. 285.01(2) or (3) or s. 163.3(2) or (3) of the Income Tax '
                    'Act',
                    'paragraph (c) does not apply'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '285.01(4)(c)',
                    'targetEncoded': False,
                    'words': 'unless paragraph (c) applies',
                    'note': 'The $50,000 amount yields to the $100,000 amount of para. (c).'}],
     'quote': 'Every person that designs, develops, manufactures, possesses for sale, offers for sale, '
              'sells, transfers or otherwise makes available to another person, or that supplies '
              'installation, upgrade or maintenance services for, an electronic suppression of sales '
              'device that is, or is intended to be, capable of being used in relation to records that '
              'are required to be kept by any person under section 286 is liable to a penalty of (a) '
              'unless paragraph (b) or (c) applies, $10,000; (b) unless paragraph (c) applies, $50,000 '
              'if the action of the person occurs after the Minister has assessed a penalty payable by '
              'the person under subsection (2) or (3) or subsection 163.3(2) or (3) of the Income Tax '
              'Act ; or',
     'formula': None,
     'amounts': [('penalty, $', 50000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-4-c',
     'provision': '285.01(4)(c)',
     'section': '285.01',
     'kind': 'penalty',
     'actor': 'every person that makes available, or services, a suppression device',
     'statement': "The s. 285.01(4) penalty is $100,000 if the person's action occurs after the "
                  'Minister has assessed a penalty payable by the person under s. 285.01(4) or s. '
                  '163.3(4) of the Income Tax Act.',
     'conditions': ['the person is liable under the opening words of s. 285.01(4)',
                    'the action of the person occurs after the Minister has assessed a penalty payable '
                    'by the person under s. 285.01(4) or s. 163.3(4) of the Income Tax Act'],
     'overrides': [],
     'quote': 'Every person that designs, develops, manufactures, possesses for sale, offers for sale, '
              'sells, transfers or otherwise makes available to another person, or that supplies '
              'installation, upgrade or maintenance services for, an electronic suppression of sales '
              'device that is, or is intended to be, capable of being used in relation to records that '
              'are required to be kept by any person under section 286 is liable to a penalty of (a) '
              'unless paragraph (b) or (c) applies, $10,000; (b) unless paragraph (c) applies, $50,000 '
              'if the action of the person occurs after the Minister has assessed a penalty payable by '
              'the person under subsection (2) or (3) or subsection 163.3(2) or (3) of the Income Tax '
              'Act ; or (c) $100,000 if the action of the person occurs after the Minister has '
              'assessed a penalty payable by the person under this subsection or subsection 163.3(4) '
              'of the Income Tax Act .',
     'formula': None,
     'amounts': [('penalty, $', 100000, 1)],
     'defLinks': ['ETA-285.01-1-ESSD']},
    {'id': 'ETA-285.01-5',
     'provision': '285.01(5)',
     'section': '285.01',
     'kind': 'prohibition',
     'actor': 'the Minister',
     'statement': 'Despite s. 296, if at any time the Minister assesses a penalty payable by a person '
                  'under s. 285.01, the Minister is not to assess, at or after that time, another '
                  'penalty payable by the person under s. 285.01 in respect of an action of the person '
                  'that occurred before that time.',
     'conditions': ['the Minister has, at a particular time, assessed a penalty payable by the person '
                    'under s. 285.01',
                    'the other penalty would be under s. 285.01 and in respect of an action of the '
                    'person that occurred before that time'],
     'overrides': [{'kind': 'notwithstanding',
                    'target': '296',
                    'targetEncoded': False,
                    'words': 'Despite section 296',
                    'note': 'Overrides the general assessment power in s. 296 (another block, '
                            'eta-admin-assessments).'}],
     'quote': 'Despite section 296, if at any time the Minister assesses a penalty payable by a person '
              'under this section, the Minister is not to assess, at or after that time, another '
              'penalty payable by the person under this section that is in respect of an action of the '
              'person that occurred before that time.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.01-6',
     'provision': '285.01(6)',
     'section': '285.01',
     'kind': 'prohibition',
     'actor': 'a person assessed a penalty under s. 285.01',
     'statement': 'Except as s. 285.01(7) provides, a person has no defence to a penalty assessed '
                  'under s. 285.01 by reason of having exercised due diligence to prevent the action '
                  'from occurring.',
     'conditions': ['the penalty is assessed under s. 285.01',
                    'the defence relied on is that the person exercised due diligence to prevent the '
                    'action from occurring',
                    's. 285.01(7) does not provide otherwise'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '285.01(7)',
                    'targetEncoded': False,
                    'words': 'Except as otherwise provided in subsection (7)',
                    'note': 'The due-diligence defence of s. 285.01(7) for (3) and (4) prevails.'}],
     'quote': 'Except as otherwise provided in subsection (7), a person does not have a defence in '
              'relation to a penalty assessed under this section by reason that the person exercised '
              'due diligence to prevent the action from occurring.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.01-7',
     'provision': '285.01(7)',
     'section': '285.01',
     'kind': 'exemption',
     'actor': 'a person liable under s. 285.01(3) or (4)',
     'statement': 'A person is not liable for a penalty under s. 285.01(3) or (4) in respect of an '
                  'action if the person exercised the degree of care, diligence and skill that a '
                  'reasonably prudent person would have exercised in comparable circumstances to '
                  'prevent the action.',
     'conditions': ['the penalty would be under s. 285.01(3) or (4)',
                    'the person exercised the degree of care, diligence and skill that a reasonably '
                    'prudent person would have exercised in comparable circumstances to prevent the '
                    'action from occurring'],
     'overrides': [{'kind': 'exception',
                    'target': '285.01(3)(a)',
                    'targetEncoded': False,
                    'words': 'A person is not liable for a penalty under subsection (3) or (4)',
                    'note': 'Due diligence removes the s. 285.01(3) penalty.'},
                   {'kind': 'exception',
                    'target': '285.01(3)(b)',
                    'targetEncoded': False,
                    'words': 'A person is not liable for a penalty under subsection (3) or (4)',
                    'note': 'Due diligence removes the s. 285.01(3) penalty.'},
                   {'kind': 'exception',
                    'target': '285.01(4)(a)',
                    'targetEncoded': False,
                    'words': 'A person is not liable for a penalty under subsection (3) or (4)',
                    'note': 'Due diligence removes the s. 285.01(4) penalty.'},
                   {'kind': 'exception',
                    'target': '285.01(4)(b)',
                    'targetEncoded': False,
                    'words': 'A person is not liable for a penalty under subsection (3) or (4)',
                    'note': 'Due diligence removes the s. 285.01(4) penalty.'},
                   {'kind': 'exception',
                    'target': '285.01(4)(c)',
                    'targetEncoded': False,
                    'words': 'A person is not liable for a penalty under subsection (3) or (4)',
                    'note': 'Due diligence removes the s. 285.01(4) penalty.'}],
     'quote': 'A person is not liable for a penalty under subsection (3) or (4) in respect of an '
              'action of the person if the person exercised the degree of care, diligence and skill '
              'that a reasonably prudent person would have exercised in comparable circumstances to '
              'prevent the action from occurring.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.01-8',
     'provision': '285.01(8)',
     'section': '285.01',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'For s. 285.01, if an assessment of a penalty under s. 285.01 is vacated, the '
                  'penalty is deemed never to have been assessed (so it does not trigger the higher '
                  'amounts in s. 285.01(2)(b), (3)(b) and (4)(b) and (c), nor the limitation in s. '
                  '285.01(5)).',
     'conditions': ['an assessment of a penalty under s. 285.01 is vacated'],
     'overrides': [{'kind': 'deeming',
                    'target': '285.01',
                    'targetEncoded': False,
                    'words': 'the penalty is deemed to have never been assessed',
                    'note': 'Deems a vacated s. 285.01 assessment never made, for the whole section.'}],
     'quote': 'For the purposes of this section, if an assessment of a penalty under this section is '
              'vacated, the penalty is deemed to have never been assessed.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.02',
     'provision': '285.02',
     'section': '285.02',
     'kind': 'penalty',
     'actor': 'the recipient of a supply',
     'statement': 'In addition to any other Part IX penalty, the recipient of a supply of property or '
                  'a service that evades or attempts to evade the payment or collection of Division II '
                  'tax payable by the recipient on the supply, by giving false information to a person '
                  'registered or required to be registered under Subdivision E of Division II, or (for '
                  'a consumer) by giving that person evidence that the recipient is registered under '
                  'Subdivision D of Division V, is liable to a penalty equal to the greater of $250 '
                  'and 50% of the tax evaded or attempted to be evaded. taxEvaded is the amount of tax '
                  'that has been evaded or attempted to be evaded.',
     'conditions': ['the person is the recipient of a supply of property or a service',
                    'the recipient evades or attempts to evade the payment or collection of tax '
                    'payable by the recipient under Division II in respect of the supply',
                    'the recipient does so by providing false information to a particular person that '
                    'is registered or required to be registered under Subdivision E of Division II or, '
                    'if the recipient is a consumer of the property or service, by providing to the '
                    'particular person evidence that the recipient is registered under Subdivision D '
                    'of Division V'],
     'overrides': [],
     'quote': 'In addition to any other penalty under this Part, the recipient of a supply of property '
              'or a service that evades or attempts to evade the payment or collection of tax payable '
              'by the recipient under Division II in respect of the supply by providing false '
              'information to a particular person that is registered or required to be registered '
              'under Subdivision E of Division II or, if the recipient is a consumer of the property '
              'or service, by providing to the particular person evidence that the recipient is '
              'registered under Subdivision D of Division V is liable to pay a penalty equal to the '
              'greater of $250 and 50% of the amount of tax that has been evaded or attempted to be '
              'evaded.',
     'formula': {'greater': [{'lit': '250'}, {'rate': ['50/100', {'var': 'taxEvaded'}]}]},
     'amounts': [('minimum penalty, $', 250, 1), ('rate of the tax evaded, %', 50, 100)],
     'defLinks': []},
    {'id': 'ETA-285.03-1-GE',
     'provision': '285.03(1)',
     'section': '285.03',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.03, gross entitlements of a person at any time, in respect of a planning '
                  'activity of the person, means all amounts to which the person, or another person '
                  "not dealing at arm's length with the person, is entitled, before or after that time "
                  'and absolutely or contingently, to receive or obtain in respect of the activity.',
     'conditions': [],
     'overrides': [],
     'quote': 'gross entitlements of a person at any time, in respect of a planning activity of the '
              'person, means all amounts to which the person, or another person not dealing at arm’s '
              'length with the person, is entitled, either before or after that time and either '
              'absolutely or contingently, to receive or obtain in respect of the activity.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.03-1-PA']},
    {'id': 'ETA-285.03-1-PA',
     'provision': '285.03(1)',
     'section': '285.03',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.03, planning activity has the same meaning as in s. 285.1(1).',
     'conditions': [],
     'overrides': [],
     'quote': 'planning activity has the same meaning as in subsection 285.1(1).',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-PA']},
    {'id': 'ETA-285.03-1-S325P',
     'provision': '285.03(1)',
     'section': '285.03',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.03, section 325 avoidance planning by a person means a planning activity '
                  'in respect of a transaction or series of transactions that (a) is, or is part of, a '
                  'section 325 avoidance transaction, and (b) has as one of its purposes to (i) reduce '
                  "a transferee's joint and several, or solidary, liability under s. 325 for an amount "
                  'payable or remittable under Part IX by a transferor (or that would be payable or '
                  'remittable by the transferor but for a transaction or series in which an amount '
                  'that is or may be relevant in determining any Part IX obligations or entitlements '
                  "of a person that dealt at arm's length with the transferor or transferee "
                  'immediately before the transaction or series is used directly or indirectly to '
                  'provide a tax benefit for the transferor or transferee), or (ii) reduce the ability '
                  'of the person or another person to pay any amount payable or remittable, or that '
                  'may become so, under Part IX.',
     'conditions': [],
     'overrides': [],
     'quote': 'section 325 avoidance planning , by a person, means a planning activity in respect of a '
              'transaction or series of transactions that meets the following conditions: (a) the '
              'transaction or series of transactions is, or is part of, a section 325 avoidance '
              'transaction; and (b) one of the purposes of the transaction or series of transactions '
              'is to (i) reduce a transferee’s joint and several, or solidary, liability under section '
              '325 for an amount payable or remittable under this Part by a transferor or for an '
              'amount that would be payable or remittable by the transferor but for a transaction or '
              'series of transactions in which an amount, that is or may be relevant in determining '
              'any obligations or entitlements under this Part of a person that dealt at arm’s length '
              'with the transferor or transferee immediately before the transaction or series of '
              'transactions, is used directly or indirectly to provide a tax benefit for the '
              'transferor or transferee, or (ii) reduce the person or another person’s ability to pay '
              'any amount payable or remittable, or that may become payable or remittable, under this '
              'Part.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.03-1-PA', 'ETA-285.03-1-S325T', 'ETA-285.03-1-TX', 'ETA-285.03-1-TB']},
    {'id': 'ETA-285.03-1-S325T',
     'provision': '285.03(1)',
     'section': '285.03',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.03, section 325 avoidance transaction means a transaction or series of '
                  'transactions for which (a) the conditions in s. 325(5)(a) or (b) are met, or (b) if '
                  's. 325(5) applied to it, the amount under s. 325(5)(c)(ii) would exceed the amount '
                  'under s. 325(5)(c)(i).',
     'conditions': [],
     'overrides': [],
     'quote': 'section 325 avoidance transaction means a transaction or series of transactions in '
              'respect of which (a) the conditions in paragraph 325(5)(a) or (b) are met; or (b) if '
              'subsection 325(5) applied to the transaction or series of transactions, the amount '
              'determined under subparagraph 325(5)(c)(ii) would exceed the amount determined under '
              'subparagraph 325(5)(c)(i).',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.03-1-TX']},
    {'id': 'ETA-285.03-1-TB',
     'provision': '285.03(1)',
     'section': '285.03',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.03, tax benefit has the same meaning as in s. 285.1(1).',
     'conditions': [],
     'overrides': [],
     'quote': 'tax benefit has the same meaning as in subsection 285.1(1).',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-TB']},
    {'id': 'ETA-285.03-1-TX',
     'provision': '285.03(1)',
     'section': '285.03',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.03, transaction includes an arrangement or event (an inclusive '
                  'definition).',
     'conditions': [],
     'overrides': [],
     'quote': 'transaction includes an arrangement or event.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.03-2',
     'provision': '285.03(2)',
     'section': '285.03',
     'kind': 'penalty',
     'actor': 'every person that engages or participates in section 325 avoidance planning',
     'statement': 'Every person that engages in, participates in, assents to or acquiesces in a '
                  'planning activity that they know, or would reasonably be expected to know but for '
                  'circumstances amounting to gross negligence, is section 325 avoidance planning is '
                  'liable to a penalty equal to the lesser of (a) 50% of the amount payable or '
                  'remittable under Part IX whose joint and several, or solidary, liability was sought '
                  "to be avoided through the planning, and (b) $100,000 plus the person's gross "
                  'entitlements in respect of the planning at the time the notice of assessment of the '
                  'penalty is sent. amountSoughtToBeAvoided is the para. (a) amount; grossEntitlements '
                  'is the s. 285.03(1) amount at that time.',
     'conditions': ['the person engages in, participates in, assents to or acquiesces in a planning '
                    'activity',
                    'the person knows, or would reasonably be expected to know but for circumstances '
                    'amounting to gross negligence, that the planning activity is section 325 '
                    'avoidance planning'],
     'overrides': [],
     'quote': 'Every person that engages in, participates in, assents to or acquiesces in a planning '
              'activity that they know is section 325 avoidance planning, or would reasonably be '
              'expected to know is section 325 avoidance planning, but for circumstances amounting to '
              'gross negligence, is liable to a penalty equal to the lesser of (a) 50% of the amount '
              'payable or remittable under this Part in respect of which the joint and several, or '
              'solidary, liability was sought to be avoided through the planning, and (b) the total of '
              '$100,000 and the person’s gross entitlements in respect of the planning at the time at '
              'which the notice of assessment of the penalty is sent to the person in respect of the '
              'planning.',
     'formula': {'lesser': [{'rate': ['50/100', {'var': 'amountSoughtToBeAvoided'}]},
                            {'add': [{'lit': '100000'}, {'var': 'grossEntitlements'}]}]},
     'amounts': [('rate of the amount sought to be avoided, %', 50, 100),
                 ('fixed part of the cap, $', 100000, 1)],
     'defLinks': ['ETA-285.03-1-PA', 'ETA-285.03-1-S325P', 'ETA-285.03-1-GE']},
    {'id': 'ETA-285.03-3',
     'provision': '285.03(3)',
     'section': '285.03',
     'kind': 'exemption',
     'actor': 'a person who provided clerical or secretarial services',
     'statement': 'Section 285.03(2) does not apply to a person solely because the person provided '
                  'clerical services or secretarial services with respect to the planning.',
     'conditions': ["the person's only involvement is having provided clerical services or secretarial "
                    'services with respect to the planning'],
     'overrides': [{'kind': 'exception',
                    'target': '285.03(2)',
                    'targetEncoded': False,
                    'words': 'Subsection (2) does not apply to a person solely because',
                    'note': 'Takes a person who only provided clerical or secretarial services out of '
                            'the s. 285.03(2) penalty.'}],
     'quote': 'Subsection (2) does not apply to a person solely because the person provided clerical '
              'services or secretarial services with respect to the planning.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-CC',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, culpable conduct means conduct, whether an act or a failure to act, '
                  'that (a) is tantamount to intentional conduct, (b) shows an indifference as to '
                  'whether Part IX is complied with, or (c) shows a wilful, reckless or wanton '
                  'disregard of the law.',
     'conditions': [],
     'overrides': [],
     'quote': 'culpable conduct means conduct, whether an act or a failure to act, that (a) is '
              'tantamount to intentional conduct; (b) shows an indifference as to whether this Part is '
              'complied with; or (c) shows a wilful, reckless or wanton disregard of the law.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-ENT',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, entity includes an association, a corporation, a fund, a joint '
                  'venture, an organization, a partnership, a syndicate and a trust (an inclusive '
                  'definition).',
     'conditions': [],
     'overrides': [],
     'quote': 'entity includes an association, a corporation, a fund, a joint venture, an '
              'organization, a partnership, a syndicate and a trust.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-EA',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, excluded activity, in respect of a false statement, means (a) '
                  'promoting or selling (as principal or agent, directly or indirectly) an '
                  'arrangement, entity, plan, property or scheme (the arrangement) where it can '
                  "reasonably be considered that one of the main purposes of a person's participation "
                  'in it is to obtain a tax benefit, or (b) accepting (as principal or agent, directly '
                  'or indirectly) consideration in respect of the promotion or sale of an arrangement.',
     'conditions': [],
     'overrides': [],
     'quote': 'excluded activity , in respect of a false statement, means the activity of (a) '
              'promoting or selling (whether as principal or agent or directly or indirectly) an '
              'arrangement, an entity, a plan, a property or a scheme (in this definition referred to '
              'as the “arrangement”) where it can reasonably be considered that one of the main '
              'purposes for a person’s participation in the arrangement is to obtain a tax benefit; or '
              '(b) accepting (whether as principal or agent or directly or indirectly) consideration '
              'in respect of the promotion or sale of an arrangement.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS', 'ETA-285.1-1-ENT', 'ETA-285.1-1-PROP', 'ETA-285.1-1-TB']},
    {'id': 'ETA-285.1-1-FS',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, false statement includes a statement that is misleading because of an '
                  'omission from the statement (an inclusive definition).',
     'conditions': [],
     'overrides': [],
     'quote': 'false statement includes a statement that is misleading because of an omission from the '
              'statement.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-GC',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, gross compensation of a particular person at any time, in respect of a '
                  'false statement that could be used by or on behalf of another person, means all '
                  "amounts to which the particular person, or any person not dealing at arm's length "
                  'with them, is entitled, before or after that time and absolutely or contingently, '
                  'to receive or obtain in respect of that statement.',
     'conditions': [],
     'overrides': [],
     'quote': 'gross compensation of a particular person at any time, in respect of a false statement '
              'that could be used by or on behalf of another person, means all amounts to which the '
              'particular person, or any person not dealing at arm’s length with the particular '
              'person, is entitled, either before or after that time and either absolutely or '
              'contingently, to receive or obtain in respect of that statement.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-1-GE',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, gross entitlements of a person at any time, in respect of a planning '
                  'activity or a valuation activity of the person, means all amounts to which the '
                  "person, or another person not dealing at arm's length with the person, is entitled, "
                  'before or after that time and absolutely or contingently, to receive or obtain in '
                  'respect of the activity.',
     'conditions': [],
     'overrides': [],
     'quote': 'gross entitlements of a person at any time, in respect of a planning activity or a '
              'valuation activity of the person, means all amounts to which the person, or another '
              'person not dealing at arm’s length with the person, is entitled, either before or after '
              'that time and either absolutely or contingently, to receive or obtain in respect of the '
              'activity.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-PA', 'ETA-285.1-1-VA']},
    {'id': 'ETA-285.1-1-PART',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, participate includes (a) causing a subordinate to act or to omit '
                  'information, and (b) knowing of, and not making a reasonable attempt to prevent, '
                  'the participation by a subordinate in an act or an omission of information (an '
                  'inclusive definition).',
     'conditions': [],
     'overrides': [],
     'quote': 'participate includes (a) to cause a subordinate to act or to omit information; and (b) '
              'to know of, and to not make a reasonable attempt to prevent, the participation by a '
              'subordinate in an act or an omission of information.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-SUB']},
    {'id': 'ETA-285.1-1-PA',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, planning activity includes (a) organizing or creating, or assisting in '
                  'organizing or creating, an arrangement, an entity, a plan or a scheme, and (b) '
                  'participating, directly or indirectly, in selling an interest in, or in promoting, '
                  'an arrangement, an entity, a plan, a property or a scheme (an inclusive '
                  'definition).',
     'conditions': [],
     'overrides': [],
     'quote': 'planning activity includes (a) organizing or creating, or assisting in the organization '
              'or creation of, an arrangement, an entity, a plan or a scheme; and (b) participating, '
              'directly or indirectly, in the selling of an interest in, or in the promotion of, an '
              'arrangement, an entity, a plan, a property or a scheme.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-ENT', 'ETA-285.1-1-PROP', 'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-1-PROP',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, property has the meaning assigned by s. 248(1) of the Income Tax Act.',
     'conditions': [],
     'overrides': [],
     'quote': 'property has the meaning assigned by subsection 248(1) of the Income Tax Act',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-SUB',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, subordinate, in respect of a particular person, includes any other '
                  'person over whose activities the particular person has direction, supervision or '
                  'control, whether or not an employee of the particular person or of another person; '
                  'but where the particular person is a member of a partnership, the other person is '
                  'not a subordinate solely because of that membership.',
     'conditions': [],
     'overrides': [],
     'quote': 'subordinate , in respect of a particular person, includes any other person over whose '
              'activities the particular person has direction, supervision or control whether or not '
              'the other person is an employee of the particular person or of another person, except '
              'that, if the particular person is a member of a partnership, the other person is not a '
              'subordinate of the particular person solely because the particular person is a member '
              'of the partnership.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-TB',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, tax benefit means a reduction, avoidance or deferral of tax, net tax '
                  'or another amount payable under Part IX, or an increase in a refund or rebate under '
                  'Part IX.',
     'conditions': [],
     'overrides': [],
     'quote': 'tax benefit means a reduction, avoidance or deferral of tax, net tax or other amount '
              'payable under this Part or an increase in a refund or rebate under this Part.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-1-VA',
     'provision': '285.1(1)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In s. 285.1, valuation activity of a person means anything done by the person in '
                  'determining the value of a property or a service.',
     'conditions': [],
     'overrides': [],
     'quote': 'valuation activity of a person means anything done by the person in determining the '
              'value of a property or a service.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-PROP']},
    {'id': 'ETA-285.1-2',
     'provision': '285.1(2)',
     'section': '285.1',
     'kind': 'penalty',
     'actor': 'a person who makes or furnishes, participates in the making of, or causes another '
              'person to make or furnish, a false statement',
     'statement': 'Every person who makes or furnishes, participates in the making of, or causes '
                  'another person to make or furnish a statement that the person knows, or would '
                  'reasonably be expected to know but for circumstances amounting to culpable conduct, '
                  'is a false statement that could be used by another person (the other person) for a '
                  'purpose of Part IX is liable to a penalty in respect of the false statement; the '
                  'amount is set by s. 285.1(3).',
     'conditions': ['the person makes or furnishes, participates in the making of, or causes another '
                    'person to make or furnish a statement',
                    'the person knows, or would reasonably be expected to know but for circumstances '
                    'amounting to culpable conduct, that it is a false statement',
                    'the false statement could be used by another person for a purpose of Part IX'],
     'overrides': [],
     'quote': 'Every person who makes or furnishes, participates in the making of or causes another '
              'person to make or furnish a statement that the person knows, or would reasonably be '
              'expected to know but for circumstances amounting to culpable conduct, is a false '
              'statement that could be used by another person (in subsections (6) and (15) referred to '
              'as the “other person”) for a purpose of this Part is liable to a penalty in respect of '
              'the false statement.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS', 'ETA-285.1-1-CC', 'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-3-a',
     'provision': '285.1(3)(a)',
     'section': '285.1',
     'kind': 'penalty',
     'actor': 'a person liable under s. 285.1(2)',
     'statement': 'If the false statement is made in the course of a planning activity or a valuation '
                  'activity, the s. 285.1(2) penalty is the greater of $1,000 and the total of the '
                  "person's gross entitlements, at the time the notice of assessment of the penalty is "
                  'sent, in respect of the planning activity and the valuation activity. '
                  'grossEntitlements is that total (after the s. 285.1(12)(b) exclusion).',
     'conditions': ['the person is liable to a penalty under s. 285.1(2) in respect of the false '
                    'statement',
                    'the statement is made in the course of a planning activity or a valuation '
                    'activity'],
     'overrides': [],
     'quote': '(a) if the statement is made in the course of a planning activity or a valuation '
              'activity, the greater of $1,000 and the total of the person’s gross entitlements, at '
              'the time at which the notice of assessment of the penalty is sent to the person, in '
              'respect of the planning activity and the valuation activity; and',
     'formula': {'greater': [{'lit': '1000'}, {'var': 'grossEntitlements'}]},
     'amounts': [('minimum penalty, $', 1000, 1)],
     'defLinks': ['ETA-285.1-1-PA', 'ETA-285.1-1-VA', 'ETA-285.1-1-GE', 'ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-3-b',
     'provision': '285.1(3)(b)',
     'section': '285.1',
     'kind': 'penalty',
     'actor': 'a person liable under s. 285.1(2)',
     'statement': 'In any other case (the false statement is not made in the course of a planning '
                  'activity or a valuation activity), the s. 285.1(2) penalty is $1,000.',
     'conditions': ['the person is liable to a penalty under s. 285.1(2) in respect of the false '
                    'statement',
                    'the statement is not made in the course of a planning activity or a valuation '
                    'activity'],
     'overrides': [],
     'quote': '(b) in any other case, $1,000.',
     'formula': None,
     'amounts': [('penalty, $', 1000, 1)],
     'defLinks': ['ETA-285.1-1-FS', 'ETA-285.1-1-PA', 'ETA-285.1-1-VA']},
    {'id': 'ETA-285.1-4',
     'provision': '285.1(4)',
     'section': '285.1',
     'kind': 'penalty',
     'actor': 'a person who makes or participates in a false statement to or for another person (the '
              'preparer penalty)',
     'statement': 'Every person who makes, or participates in, assents to or acquiesces in the making '
                  'of, a statement to, or by or on behalf of, another person (the other person) that '
                  'the person knows, or would reasonably be expected to know but for circumstances '
                  'amounting to culpable conduct, is a false statement that could be used by or on '
                  'behalf of the other person for a purpose of Part IX is liable to a penalty in '
                  'respect of the false statement; the amount is set by s. 285.1(5).',
     'conditions': ['the person makes, or participates in, assents to or acquiesces in the making of, '
                    'a statement to, or by or on behalf of, another person',
                    'the person knows, or would reasonably be expected to know but for circumstances '
                    'amounting to culpable conduct, that it is a false statement',
                    'the false statement could be used by or on behalf of the other person for a '
                    'purpose of Part IX'],
     'overrides': [],
     'quote': 'Every person who makes, or participates in, assents to or acquiesces in the making of, '
              'a statement to, or by or on behalf of, another person (in this subsection, subsections '
              '(5) and (6), paragraph (12)(c) and subsection (15) referred to as the “other person”) '
              'that the person knows, or would reasonably be expected to know but for circumstances '
              'amounting to culpable conduct, is a false statement that could be used by or on behalf '
              'of the other person for a purpose of this Part is liable to a penalty in respect of the '
              'false statement.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS', 'ETA-285.1-1-CC', 'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-5',
     'provision': '285.1(5)',
     'section': '285.1',
     'kind': 'penalty',
     'actor': 'a person liable under s. 285.1(4)',
     'statement': 'The s. 285.1(4) penalty is the greater of (a) $1,000 and (b) the lesser of (i) '
                  "$100,000 plus the person's gross compensation, at the time the notice of assessment "
                  'of the penalty is sent, in respect of the false statement, and (ii) 50% of the '
                  'total of all amounts each of which is: (A) for net tax of the other person for a '
                  'reporting period, A - B, where A is the net tax for the period and B the net tax if '
                  'the statement were not false (nil if negative under the general rule in s. 125); '
                  '(B) for tax payable by the other person, the amount, if any, by which that tax '
                  'payable exceeds the tax payable if the statement were not false; and (C) for a '
                  'rebate, the amount, if any, by which the rebate payable if the statement were not '
                  'false exceeds the rebate payable. Variables: grossCompensation (after the s. '
                  '285.1(12)(c) exclusion); netTax and netTaxIfNotFalse; taxPayable and '
                  'taxPayableIfNotFalse; rebateIfNotFalse and rebatePayable. The formula takes one '
                  'amount under each of (A), (B) and (C), each floored at nil; a branch to which the '
                  'statement is not relevant takes zero for both of its inputs.',
     'conditions': ['the person is liable to a penalty under s. 285.1(4) in respect of the false '
                    'statement'],
     'overrides': [],
     'quote': 'The penalty to which a person is liable under subsection (4) in respect of a false '
              'statement is the greater of (a) $1,000, and (b) the lesser of (i) the total of $100,000 '
              'and the person’s gross compensation, at the time at which the notice of assessment of '
              'the penalty is sent to the person, in respect of the false statement that could be used '
              'by or on behalf of the other person, and (ii) 50% of the total of all amounts each of '
              'which is (A) if the false statement is relevant to the determination of net tax of the '
              'other person for a reporting period, the amount determined by the formula A - B where A '
              'is the net tax of the other person for the period, and B is the amount that would be '
              'the net tax of the other person for the period if the statement were not a false '
              'statement, (B) if the false statement is relevant to the determination of an amount of '
              'tax payable by the other person, the amount, if any, by which (I) that tax payable '
              'exceeds (II) the amount that would be the tax payable by the other person if the '
              'statement were not a false statement, and (C) if the false statement is relevant to the '
              'determination of a rebate under this Part, the amount, if any, by which (I) the amount '
              'that would be the rebate payable to the other person if the statement were not a false '
              'statement exceeds (II) the amount of the rebate payable to the other person.',
     'formula': {'greater': [{'lit': '1000'},
                             {'lesser': [{'add': [{'lit': '100000'}, {'var': 'grossCompensation'}]},
                                         {'rate': ['50/100',
                                                   {'add': [{'add': [{'excess': [{'var': 'netTax'},
                                                                                 {'var': 'netTaxIfNotFalse'}]},
                                                                     {'excess': [{'var': 'taxPayable'},
                                                                                 {'var': 'taxPayableIfNotFalse'}]}]},
                                                            {'excess': [{'var': 'rebateIfNotFalse'},
                                                                        {'var': 'rebatePayable'}]}]}]}]}]},
     'amounts': [('minimum penalty, $', 1000, 1),
                 ('fixed part of the cap, $', 100000, 1),
                 ('rate of the total of the (A), (B) and (C) amounts, %', 50, 100)],
     'defLinks': ['ETA-285.1-1-GC', 'ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-6',
     'provision': '285.1(6)',
     'section': '285.1',
     'kind': 'exemption',
     'actor': 'an advisor acting on behalf of the other person',
     'statement': 'For s. 285.1(2) and (4), a person (the advisor) acting on behalf of the other '
                  'person is not considered to have acted in circumstances amounting to culpable '
                  'conduct in respect of the false statement solely because the advisor relied, in '
                  'good faith, on information provided by or on behalf of the other person, or, '
                  'because of that reliance, failed to verify, investigate or correct it.',
     'conditions': ['the advisor acts on behalf of the other person',
                    'the only basis for culpable conduct is that the advisor relied, in good faith, on '
                    'information provided to the advisor by or on behalf of the other person or, '
                    'because of such reliance, failed to verify, investigate or correct the '
                    'information'],
     'overrides': [{'kind': 'exception',
                    'target': '285.1(2)',
                    'targetEncoded': False,
                    'words': 'For the purposes of subsections (2) and (4)',
                    'note': 'Good-faith reliance alone does not make out culpable conduct under s. '
                            '285.1(2).'},
                   {'kind': 'exception',
                    'target': '285.1(4)',
                    'targetEncoded': False,
                    'words': 'For the purposes of subsections (2) and (4)',
                    'note': 'Good-faith reliance alone does not make out culpable conduct under s. '
                            '285.1(4).'}],
     'quote': 'For the purposes of subsections (2) and (4), a person (in this subsection and in '
              'subsection (7) referred to as the “advisor”) who acts on behalf of the other person is '
              'not considered to have acted in circumstances amounting to culpable conduct in respect '
              'of the false statement referred to in subsection (2) or (4) solely because the advisor '
              'relied, in good faith, on information provided to the advisor by or on behalf of the '
              'other person or, because of such reliance, failed to verify, investigate or correct the '
              'information.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-CC', 'ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-7',
     'provision': '285.1(7)',
     'section': '285.1',
     'kind': 'applicationGate',
     'actor': 'an advisor',
     'statement': 'Section 285.1(6) does not apply in respect of a statement that an advisor makes, or '
                  'participates in, assents to or acquiesces in the making of, in the course of an '
                  'excluded activity.',
     'conditions': ['the advisor makes, or participates in, assents to or acquiesces in the making of, '
                    'the statement in the course of an excluded activity'],
     'overrides': [{'kind': 'exception',
                    'target': '285.1(6)',
                    'targetEncoded': False,
                    'words': 'Subsection (6) does not apply in respect of a statement',
                    'note': 'No good-faith reliance protection for a statement made in an excluded '
                            'activity.'}],
     'quote': 'Subsection (6) does not apply in respect of a statement that an advisor makes, or '
              'participates in, assents to or acquiesces in the making of, in the course of an '
              'excluded activity.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-EA', 'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-8-a',
     'provision': '285.1(8)(a)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'For s. 285.1 (other than s. 285.1(4) and (5)), where a person makes or furnishes, '
                  'participates in the making of or causes another person to make or furnish two or '
                  'more false statements, they are deemed to be one false statement if made or '
                  'furnished in the course of (i) one or more planning activities in respect of a '
                  'particular arrangement, entity, plan, property or scheme, or (ii) a valuation '
                  'activity in respect of a particular property or service.',
     'conditions': ['the person makes or furnishes, participates in the making of or causes another '
                    'person to make or furnish two or more false statements',
                    'they are made or furnished in the course of one or more planning activities in '
                    'respect of a particular arrangement, entity, plan, property or scheme, or of a '
                    'valuation activity in respect of a particular property or service',
                    'the rule being applied is not s. 285.1(4) or (5)'],
     'overrides': [{'kind': 'deeming',
                    'target': '285.1(2)',
                    'targetEncoded': False,
                    'words': 'the false statements are deemed to be one false statement',
                    'note': 'Several false statements in one planning or valuation activity count as '
                            'one for s. 285.1, other than s. 285.1(4) and (5).'}],
     'quote': 'For the purpose of applying this section (other than subsections (4) and (5)), (a) '
              'where a person makes or furnishes, participates in the making of or causes another '
              'person to make or furnish two or more false statements, the false statements are deemed '
              'to be one false statement if the statements are made or furnished in the course of (i) '
              'one or more planning activities that are in respect of a particular arrangement, '
              'entity, plan, property or scheme, or (ii) a valuation activity that is in respect of a '
              'particular property or service; and',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS',
                  'ETA-285.1-1-PA',
                  'ETA-285.1-1-VA',
                  'ETA-285.1-1-ENT',
                  'ETA-285.1-1-PROP',
                  'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-8-b',
     'provision': '285.1(8)(b)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'For greater certainty, for s. 285.1(8)(a), a particular arrangement, entity, plan, '
                  'property or scheme includes one in respect of which one of the main purposes of a '
                  "person's participation (or acquisition of the property) is to obtain a tax benefit.",
     'conditions': [],
     'overrides': [{'kind': 'forGreaterCertainty',
                    'target': '285.1(8)(a)',
                    'targetEncoded': False,
                    'words': 'for greater certainty',
                    'note': "Confirms the reach of 'particular arrangement' in s. 285.1(8)(a)."}],
     'quote': '(b) for greater certainty, a particular arrangement, entity, plan, property or scheme '
              'includes an arrangement, an entity, a plan, a property or a scheme in respect of which '
              'one of the main purposes for a person’s participation in the arrangement, entity, plan '
              'or scheme, or a person’s acquisition of the property, is to obtain a tax benefit.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-ENT', 'ETA-285.1-1-PROP', 'ETA-285.1-1-TB']},
    {'id': 'ETA-285.1-9',
     'provision': '285.1(9)',
     'section': '285.1',
     'kind': 'exemption',
     'actor': 'a person who provided clerical or secretarial services',
     'statement': 'For s. 285.1, a person is not considered to have made or furnished, or participated '
                  'in, assented to or acquiesced in the making of, a false statement solely because '
                  'the person provided clerical services (other than bookkeeping services) or '
                  'secretarial services with respect to the statement.',
     'conditions': ["the person's only involvement is having provided clerical services (other than "
                    'bookkeeping services) or secretarial services with respect to the statement'],
     'overrides': [{'kind': 'exception',
                    'target': '285.1(2)',
                    'targetEncoded': False,
                    'words': 'a person is not considered to have made or furnished, or participated '
                             'in, assented to or acquiesced in the making of, a false statement solely '
                             'because',
                    'note': 'Clerical or secretarial help alone is not making a false statement under '
                            's. 285.1(2).'},
                   {'kind': 'exception',
                    'target': '285.1(4)',
                    'targetEncoded': False,
                    'words': 'a person is not considered to have made or furnished, or participated '
                             'in, assented to or acquiesced in the making of, a false statement solely '
                             'because',
                    'note': 'Clerical or secretarial help alone is not participating under s. '
                            '285.1(4).'}],
     'quote': 'For the purposes of this section, a person is not considered to have made or furnished, '
              'or participated in, assented to or acquiesced in the making of, a false statement '
              'solely because the person provided clerical services (other than bookkeeping services) '
              'or secretarial services with respect to the statement.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS', 'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-10',
     'provision': '285.1(10)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'Despite s. 285.1(6), a statement as to the value of a property or a service (the '
                  'stated value) made by the person who opined on it, or by a person in the course of '
                  'an excluded activity, is deemed to be a statement the person would reasonably be '
                  'expected to know, but for circumstances amounting to culpable conduct, is a false '
                  'statement if the stated value is (a) less than the prescribed percentage for the '
                  'property or service multiplied by its fair market value, or (b) greater than the '
                  'prescribed percentage multiplied by that fair market value.',
     'conditions': ['the statement is as to the value of a property or a service',
                    'it is made by the person who opined on the stated value or by a person in the '
                    'course of an excluded activity',
                    'the stated value is less than, or greater than, the product of the prescribed '
                    'percentage for the property or service and its fair market value'],
     'overrides': [{'kind': 'notwithstanding',
                    'target': '285.1(6)',
                    'targetEncoded': False,
                    'words': 'Despite subsection (6)',
                    'note': 'The valuation deeming prevails over the good-faith reliance protection.'},
                   {'kind': 'deeming',
                    'target': '285.1(2)',
                    'targetEncoded': False,
                    'words': 'is deemed to be a statement that the person would reasonably be expected '
                             'to know',
                    'note': 'Deems the knowledge element of s. 285.1(2) met for an out-of-range '
                            'valuation.'},
                   {'kind': 'deeming',
                    'target': '285.1(4)',
                    'targetEncoded': False,
                    'words': 'is deemed to be a statement that the person would reasonably be expected '
                             'to know',
                    'note': 'Deems the knowledge element of s. 285.1(4) met for an out-of-range '
                            'valuation.'}],
     'quote': 'Despite subsection (6), a statement as to the value of a property or a service (which '
              'value is in this subsection referred to as the “stated value”), made by the person who '
              'opined on the stated value or by a person in the course of an excluded activity is '
              'deemed to be a statement that the person would reasonably be expected to know, but for '
              'circumstances amounting to culpable conduct, is a false statement if the stated value '
              'is (a) less than the product obtained when the prescribed percentage for the property '
              'or service is multiplied by the fair market value of the property or service; or (b) '
              'greater than the product obtained when the prescribed percentage for the property or '
              'service is multiplied by the fair market value of the property or service.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-EA', 'ETA-285.1-1-CC', 'ETA-285.1-1-FS', 'ETA-285.1-1-PROP']},
    {'id': 'ETA-285.1-11',
     'provision': '285.1(11)',
     'section': '285.1',
     'kind': 'exemption',
     'actor': 'a person who stated a value',
     'statement': 'Section 285.1(10) does not apply to a person in respect of a statement as to the '
                  'value of a property or service if the person establishes that the stated value was '
                  'reasonable in the circumstances, that the statement was made in good faith and, '
                  'where applicable, that it was not based on one or more assumptions the person knew, '
                  'or would reasonably be expected to know but for circumstances amounting to culpable '
                  'conduct, were unreasonable or misleading.',
     'conditions': ['the person establishes that the stated value was reasonable in the circumstances',
                    'the person establishes that the statement was made in good faith',
                    'where applicable, the person establishes that the statement was not based on one '
                    'or more assumptions that the person knew or would reasonably be expected to know, '
                    'but for circumstances amounting to culpable conduct, were unreasonable or '
                    'misleading in the circumstances'],
     'overrides': [{'kind': 'exception',
                    'target': '285.1(10)',
                    'targetEncoded': False,
                    'words': 'Subsection (10) does not apply to a person',
                    'note': 'A reasonable value stated in good faith escapes the s. 285.1(10) '
                            'deeming.'}],
     'quote': 'Subsection (10) does not apply to a person in respect of a statement as to the value of '
              'a property or service if the person establishes that the stated value was reasonable in '
              'the circumstances and that the statement was made in good faith and, where applicable, '
              'was not based on one or more assumptions that the person knew or would reasonably be '
              'expected to know, but for circumstances amounting to culpable conduct, were '
              'unreasonable or misleading in the circumstances.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-PROP', 'ETA-285.1-1-CC']},
    {'id': 'ETA-285.1-12-a',
     'provision': '285.1(12)(a)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'For s. 285.1, where a person is assessed a s. 285.1(2) penalty based on gross '
                  'entitlements at any time in respect of a planning or valuation activity, and the '
                  'penalty is assessed again at a later time: (i) if the gross entitlements are '
                  'greater at the later time, the later assessment is deemed to be an assessment of a '
                  'separate penalty; (ii) in any other case, the notice of assessment sent before the '
                  'later time is deemed not to have been sent.',
     'conditions': ['the person is assessed a penalty referred to in s. 285.1(2) whose amount is based '
                    "on the person's gross entitlements in respect of a planning activity or a "
                    'valuation activity',
                    'another assessment of the penalty is made at a later time'],
     'overrides': [{'kind': 'deeming',
                    'target': '285.1(3)(a)',
                    'targetEncoded': False,
                    'words': 'is deemed to be an assessment of a separate penalty',
                    'note': 'A later assessment on greater gross entitlements is a separate penalty.'},
                   {'kind': 'deeming',
                    'target': '285.1(3)(a)',
                    'targetEncoded': False,
                    'words': 'is deemed not to have been sent',
                    'note': 'Otherwise the earlier notice is treated as never sent.'}],
     'quote': '(a) where a person is assessed a penalty that is referred to in subsection (2) the '
              'amount of which is based on the person’s gross entitlements at any time in respect of a '
              'planning activity or a valuation activity and another assessment of the penalty is made '
              'at a later time, (i) if the person’s gross entitlements in respect of the activity are '
              'greater at that later time, the assessment of the penalty made at that later time is '
              'deemed to be an assessment of a separate penalty, and (ii) in any other case, the '
              'notice of assessment of the penalty sent before that later time is deemed not to have '
              'been sent;',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-GE', 'ETA-285.1-1-PA', 'ETA-285.1-1-VA']},
    {'id': 'ETA-285.1-12-b',
     'provision': '285.1(12)(b)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': "For s. 285.1, a person's gross entitlements at any time in respect of a planning or "
                  'valuation activity in which the person makes or furnishes, participates in or '
                  'causes a false statement exclude the total of the s. 285.1(3)(a) penalties for that '
                  'false statement whose notices of assessment were sent to the person before that '
                  'time (other than penalties whose assessment is void under s. 285.1(13)).',
     'conditions': ['the gross entitlements are those of a person at a time, in respect of a planning '
                    'activity or a valuation activity in the course of which the person makes or '
                    'furnishes, participates in the making of or causes another person to make or '
                    'furnish a false statement',
                    'the amounts excluded are penalties determined under s. 285.1(3)(a) in respect of '
                    'that false statement, other than a penalty whose assessment is void because of s. '
                    '285.1(13)',
                    'notice of the assessment of each excluded penalty was sent to the person before '
                    'that time'],
     'overrides': [],
     'quote': '(b) a person’s gross entitlements at any time in respect of a planning activity or a '
              'valuation activity, in the course of which the person makes or furnishes, participates '
              'in the making of or causes another person to make or furnish a false statement, shall '
              'exclude the total of all amounts each of which is the amount of a penalty (other than a '
              'penalty the assessment of which is void because of subsection (13)) determined under '
              'paragraph (3)(a) in respect of the false statement for which notice of the assessment '
              'was sent to the person before that time; and',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-GE',
                  'ETA-285.1-1-PA',
                  'ETA-285.1-1-VA',
                  'ETA-285.1-1-FS',
                  'ETA-285.1-1-PART']},
    {'id': 'ETA-285.1-12-c',
     'provision': '285.1(12)(c)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': "For s. 285.1, where a person is assessed a s. 285.1(4) penalty, the person's gross "
                  'compensation at any time in respect of the false statement that could be used by or '
                  'on behalf of the other person excludes the total of the s. 285.1(5) penalties '
                  '(other than penalties whose assessment is void under s. 285.1(13)) to the extent '
                  'the false statement was used by or on behalf of that other person and whose notices '
                  'of assessment were sent to the person before that time.',
     'conditions': ['the person is assessed a penalty referred to in s. 285.1(4)',
                    'the amounts excluded are penalties determined under s. 285.1(5), other than a '
                    'penalty whose assessment is void because of s. 285.1(13), to the extent that the '
                    'false statement was used by or on behalf of that other person',
                    'notice of the assessment of each excluded penalty was sent to the person before '
                    'that time'],
     'overrides': [],
     'quote': '(c) where a person is assessed a penalty that is referred to in subsection (4), the '
              'person’s gross compensation at any time in respect of the false statement that could be '
              'used by or on behalf of the other person shall exclude the total of all amounts each of '
              'which is the amount of a penalty (other than a penalty the assessment of which is void '
              'because of subsection (13)) determined under subsection (5) to the extent that the '
              'false statement was used by or on behalf of that other person and for which notice of '
              'the assessment was sent to the person before that time.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-GC', 'ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-13',
     'provision': '285.1(13)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'For Part IX, if an assessment of a penalty referred to in s. 285.1(2) or (4) is '
                  'vacated, the assessment is deemed to be void.',
     'conditions': ['an assessment of a penalty referred to in s. 285.1(2) or (4) is vacated'],
     'overrides': [{'kind': 'deeming',
                    'target': '285.1(12)',
                    'targetEncoded': False,
                    'words': 'the assessment is deemed to be void',
                    'note': 'A vacated assessment is void, so its penalty is not excluded from gross '
                            'entitlements or compensation under s. 285.1(12)(b) and (c).'}],
     'quote': 'For the purposes of this Part, if an assessment of a penalty that is referred to in '
              'subsection (2) or (4) is vacated, the assessment is deemed to be void.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'ETA-285.1-14',
     'provision': '285.1(14)',
     'section': '285.1',
     'kind': 'penalty',
     'actor': 'a person liable under both s. 285.1(2) and (4) for the same false statement',
     'statement': 'A person liable at any time to penalties under both s. 285.1(2) and (4) in respect '
                  'of the same false statement is liable to pay a penalty not more than the greater of '
                  '(a) the total of the penalties under s. 285.1(2) in respect of the statement at '
                  'that time and (b) the total of the penalties under s. 285.1(4) in respect of it at '
                  'that time (totalPenaltiesUnder2 and totalPenaltiesUnder4); the formula gives that '
                  'maximum.',
     'conditions': ['the person is liable at that time to a penalty under both s. 285.1(2) and (4) in '
                    'respect of the same false statement'],
     'overrides': [],
     'quote': 'A person who is liable at any time to a penalty under both subsections (2) and (4) in '
              'respect of the same false statement is liable to pay a penalty that is not more than '
              'the greater of (a) the total amount of the penalties to which the person is liable at '
              'that time under subsection (2) in respect of the statement, and (b) the total amount of '
              'the penalties to which the person is liable at that time under subsection (4) in '
              'respect of the statement.',
     'formula': {'greater': [{'var': 'totalPenaltiesUnder2'}, {'var': 'totalPenaltiesUnder4'}]},
     'amounts': [],
     'defLinks': ['ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-15-a',
     'provision': '285.1(15)(a)',
     'section': '285.1',
     'kind': 'exemption',
     'actor': 'an employee of the other person',
     'statement': 'If an employee (other than a specified employee as defined in s. 248(1) of the '
                  'Income Tax Act, or an employee engaged in an excluded activity) is employed by the '
                  'other person referred to in s. 285.1(2) and (4), s. 285.1(2) to (5) do not apply to '
                  'the employee to the extent that the false statement could be used by or on behalf '
                  'of the other person for a purpose of Part IX.',
     'conditions': ['the employee is employed by the other person referred to in s. 285.1(2) and (4)',
                    'the employee is not a specified employee as defined in s. 248(1) of the Income '
                    'Tax Act, nor an employee engaged in an excluded activity',
                    'the false statement could be used by or on behalf of the other person for a '
                    'purpose of Part IX'],
     'overrides': [{'kind': 'exception',
                    'target': '285.1(2)',
                    'targetEncoded': False,
                    'words': 'subsections (2) to (5) do not apply to the employee',
                    'note': 'The employee of the other person is outside the planner penalty.'},
                   {'kind': 'exception',
                    'target': '285.1(3)(a)',
                    'targetEncoded': False,
                    'words': 'subsections (2) to (5) do not apply to the employee',
                    'note': 'Nor is the planner penalty amount computed for the employee.'},
                   {'kind': 'exception',
                    'target': '285.1(3)(b)',
                    'targetEncoded': False,
                    'words': 'subsections (2) to (5) do not apply to the employee',
                    'note': 'Nor is the fixed planner penalty amount payable by the employee.'},
                   {'kind': 'exception',
                    'target': '285.1(4)',
                    'targetEncoded': False,
                    'words': 'subsections (2) to (5) do not apply to the employee',
                    'note': 'The employee of the other person is outside the preparer penalty.'},
                   {'kind': 'exception',
                    'target': '285.1(5)',
                    'targetEncoded': False,
                    'words': 'subsections (2) to (5) do not apply to the employee',
                    'note': 'Nor is the preparer penalty amount computed for the employee.'}],
     'quote': 'If an employee (other than a specified employee, as defined in subsection 248(1) of the '
              'Income Tax Act , or an employee engaged in an excluded activity) is employed by the '
              'other person referred to in subsections (2) and (4) (a) subsections (2) to (5) do not '
              'apply to the employee to the extent that the false statement could be used by or on '
              'behalf of the other person for a purpose of this Part; and',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-EA', 'ETA-285.1-1-FS']},
    {'id': 'ETA-285.1-15-b',
     'provision': '285.1(15)(b)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'Where an employee (other than a specified employee as defined in s. 248(1) of the '
                  'Income Tax Act, or an employee engaged in an excluded activity) is employed by the '
                  'other person referred to in s. 285.1(2) and (4), the conduct of the employee is '
                  'deemed to be that of the other person for the purpose of applying s. 285 to the '
                  'other person.',
     'conditions': ['the employee is employed by the other person referred to in s. 285.1(2) and (4)',
                    'the employee is not a specified employee as defined in s. 248(1) of the Income '
                    'Tax Act, nor an employee engaged in an excluded activity',
                    'section 285 is being applied to the other person'],
     'overrides': [{'kind': 'deeming',
                    'target': '285',
                    'targetEncoded': False,
                    'words': 'the conduct of the employee is deemed to be that of the other person',
                    'note': "Attributes the employee's conduct to the employer under s. 285 (another "
                            'block).'}],
     'quote': '(b) the conduct of the employee is deemed to be that of the other person for the '
              'purpose of applying section 285 to the other person.',
     'formula': None,
     'amounts': [],
     'defLinks': ['ETA-285.1-1-EA']},
    {'id': 'ETA-285.1-16',
     'provision': '285.1(16)',
     'section': '285.1',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'In an appeal under Part IX where a penalty assessed by the Minister under s. 285.1 '
                  'or s. 285 is in issue, the burden of establishing the facts justifying the '
                  'assessment is on the Minister.',
     'conditions': ['the proceeding is an appeal under Part IX',
                    'a penalty assessed by the Minister under s. 285.1 or s. 285 is in issue'],
     'overrides': [],
     'quote': 'If, in an appeal under this Part, a penalty assessed by the Minister under this section '
              'or section 285 is in issue, the burden of establishing the facts justifying the '
              'assessment of the penalty is on the Minister.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
]


DATA = D1

# Edge-existence combination theorems (rule id, target, kind).
COMBOS = [
    ("ETA-285.01-2-a", "285.01(2)(b)", "subjectTo"),
    ("ETA-285.01-4-a", "285.01(4)(c)", "subjectTo"),
    ("ETA-285.01-6", "285.01(7)", "subjectTo"),
    ("ETA-285.01-7", "285.01(3)(a)", "exception"),
    ("ETA-285.01-7", "285.01(4)(c)", "exception"),
    ("ETA-285.03-3", "285.03(2)", "exception"),
    ("ETA-285.1-6", "285.1(2)", "exception"),
    ("ETA-285.1-6", "285.1(4)", "exception"),
    ("ETA-285.1-7", "285.1(6)", "exception"),
    ("ETA-285.1-10", "285.1(6)", "notwithstanding"),
    ("ETA-285.1-11", "285.1(10)", "exception"),
    ("ETA-285.1-15-a", "285.1(4)", "exception"),
]

# Pre-drafting golden cases, fixed from the provision text before the
# rule data was written (16 Dec 2026; see the block's golden.md and claim
# #1250): (theorem name, rule id, inputs, expected value). The tool
# checks each in exact arithmetic, and the slice proves each by decide.
Z5 = {"netTax": "0", "netTaxIfNotFalse": "0", "taxPayable": "0", "taxPayableIfNotFalse": "0",
      "rebateIfNotFalse": "0", "rebatePayable": "0"}
GOLDEN_VALUES = [
    ("golden_285_02_minimum_binds", "ETA-285.02", {"taxEvaded": "300"}, "250"),
    ("golden_285_02_equal_sides", "ETA-285.02", {"taxEvaded": "500"}, "250"),
    ("golden_285_02_rate_binds", "ETA-285.02", {"taxEvaded": "10000"}, "5000"),
    ("golden_285_02_no_tax", "ETA-285.02", {"taxEvaded": "0"}, "250"),
    ("golden_285_03_cap_binds", "ETA-285.03-2",
     {"amountSoughtToBeAvoided": "1000000", "grossEntitlements": "20000"}, "120000"),
    ("golden_285_03_half_binds", "ETA-285.03-2",
     {"amountSoughtToBeAvoided": "100000", "grossEntitlements": "50000"}, "50000"),
    ("golden_285_03_equal_sides", "ETA-285.03-2",
     {"amountSoughtToBeAvoided": "300000", "grossEntitlements": "50000"}, "150000"),
    ("golden_285_1_3a_minimum", "ETA-285.1-3-a", {"grossEntitlements": "0"}, "1000"),
    ("golden_285_1_3a_entitlements", "ETA-285.1-3-a", {"grossEntitlements": "25000"}, "25000"),
    ("golden_285_1_5_half_binds", "ETA-285.1-5",
     dict(Z5, grossCompensation="5000", netTax="50000", netTaxIfNotFalse="30000"), "10000"),
    ("golden_285_1_5_floor_binds", "ETA-285.1-5",
     dict(Z5, grossCompensation="5000", netTax="31000", netTaxIfNotFalse="30000"), "1000"),
    ("golden_285_1_5_cap_binds", "ETA-285.1-5",
     dict(Z5, grossCompensation="10000", netTax="530000", netTaxIfNotFalse="30000"), "110000"),
    ("golden_285_1_5_negative_net_tax_nil", "ETA-285.1-5",
     dict(Z5, grossCompensation="5000", netTax="3000", netTaxIfNotFalse="8000"), "1000"),
    ("golden_285_1_5_rebate", "ETA-285.1-5",
     dict(Z5, grossCompensation="0", rebateIfNotFalse="12000", rebatePayable="2000"), "5000"),
    ("golden_285_1_14_maximum", "ETA-285.1-14",
     {"totalPenaltiesUnder2": "40000", "totalPenaltiesUnder4": "15000"}, "40000"),
    # W1: the promoter: planner penalty on $40,000 of entitlements, preparer
    # penalty on $2,000 of compensation and a $30,000 understatement, and
    # the s. 285.1(14) maximum for the same statement.
    ("fact_w1_planner_penalty", "ETA-285.1-3-a", {"grossEntitlements": "40000"}, "40000"),
    ("fact_w1_preparer_penalty", "ETA-285.1-5",
     dict(Z5, grossCompensation="2000", netTax="45000", netTaxIfNotFalse="15000"), "15000"),
    ("fact_w1_maximum_for_same_statement", "ETA-285.1-14",
     {"totalPenaltiesUnder2": "40000", "totalPenaltiesUnder4": "15000"}, "40000"),
]


def _lean_amount(x):
    from fractions import Fraction as _F
    f = _F(x)
    return f"⟨{f.numerator}, {f.denominator}⟩"


def _lean_name(rid):
    return "rule_" + rid.replace("-", "_").replace(".", "_")


GOLDEN = [
    (name,
     f"amountEq (ev {_lean_name(rid)} ["
     + ", ".join(f'("{k}", {_lean_amount(v)})' for k, v in env.items())
     + f"]) {_lean_amount(want)} = true")
    for name, rid, env, want in GOLDEN_VALUES
] + [
    # G1: the fixed amounts of s. 285.01 and s. 285.1(3)(b).
    ("golden_fixed_amounts",
     '([(rule_ETA_285_01_2_a, 5000), (rule_ETA_285_01_2_b, 50000), (rule_ETA_285_01_3_a, 5000), '
     '(rule_ETA_285_01_3_b, 50000), (rule_ETA_285_01_4_a, 10000), (rule_ETA_285_01_4_b, 50000), '
     '(rule_ETA_285_01_4_c, 100000), (rule_ETA_285_1_3_b, 1000)].all (fun p => '
     'p.1.amounts.map (·.2) == [⟨p.2, 1⟩] && p.1.formula.isNone && p.1.kind == .penalty)) = true'),
    # G7: due diligence reaches (3) and (4), not (2).
    ("golden_285_01_due_diligence",
     '(["285.01(3)(a)", "285.01(3)(b)", "285.01(4)(a)", "285.01(4)(b)", "285.01(4)(c)"].all (fun t => '
     'edgeExists rules "ETA-285.01-7" t .exception) && '
     '!(edgeExists rules "ETA-285.01-7" "285.01(2)(a)" .exception) && '
     '!(edgeExists rules "ETA-285.01-7" "285.01(2)(b)" .exception) && '
     'edgeExists rules "ETA-285.01-6" "285.01(7)" .subjectTo) = true'),
    # G8: the good-faith reliance protection and its limits.
    ("golden_285_1_reliance_chain",
     '(rule_ETA_285_1_6.kind == .exemption && rule_ETA_285_1_7.kind == .applicationGate && '
     'edgeExists rules "ETA-285.1-7" "285.1(6)" .exception && '
     'edgeExists rules "ETA-285.1-10" "285.1(6)" .notwithstanding && '
     'edgeExists rules "ETA-285.1-11" "285.1(10)" .exception) = true'),
    # G9: s. 285.03(1) borrows the s. 285.1(1) meanings.
    ("golden_285_03_borrows_285_1",
     '(rule_ETA_285_03_1_PA.defLinks == ["ETA-285.1-1-PA"] && '
     'rule_ETA_285_03_1_TB.defLinks == ["ETA-285.1-1-TB"]) = true'),
    # W2: the zapper user, the second use and the vendor.
    ("fact_w2_zapper",
     '(rule_ETA_285_01_2_a.amounts.map (·.2) == [⟨5000, 1⟩] && '
     'rule_ETA_285_01_2_b.amounts.map (·.2) == [⟨50000, 1⟩] && '
     'rule_ETA_285_01_4_a.amounts.map (·.2) == [⟨10000, 1⟩] && '
     'edgeExists rules "ETA-285.01-7" "285.01(4)(a)" .exception && '
     'rule_ETA_285_01_8.overrides.any (·.kind == .deeming)) = true'),
]

EVALUATOR = """/-! ## Evaluation of the typed formulas -/

/-- The value of a rule's typed formula under an environment (zero for
    a rule with no formula). -/
def ev (r : Rule) (env : List (String × Amount)) : Amount :=
  evalExpr env (r.formula.getD (.lit ⟨0, 1⟩))

/-- s. 285.02: the penalty, from the tax evaded or attempted to be evaded. -/
def falseInfoPenalty (taxEvaded : Amount) : Amount :=
  ev rule_ETA_285_02 [("taxEvaded", taxEvaded)]

/-- s. 285.03(2): the penalty, from the amount whose joint and several
    liability was sought to be avoided and the gross entitlements. -/
def avoidancePlanningPenalty (amount entitlements : Amount) : Amount :=
  ev rule_ETA_285_03_2 [("amountSoughtToBeAvoided", amount), ("grossEntitlements", entitlements)]

/-- s. 285.1(3)(a): the planner penalty, from the gross entitlements. -/
def plannerPenalty (entitlements : Amount) : Amount :=
  ev rule_ETA_285_1_3_a [("grossEntitlements", entitlements)]

/-- s. 285.1(5): the preparer penalty, from the gross compensation and
    the three pairs of actual and as-if-true amounts. -/
def preparerPenalty (comp nt ntT tp tpT rbT rb : Amount) : Amount :=
  ev rule_ETA_285_1_5 [("grossCompensation", comp), ("netTax", nt), ("netTaxIfNotFalse", ntT),
    ("taxPayable", tp), ("taxPayableIfNotFalse", tpT), ("rebateIfNotFalse", rbT),
    ("rebatePayable", rb)]

/-- s. 285.1(14): the maximum payable for one false statement. -/
def bothPenaltiesMaximum (t2 t4 : Amount) : Amount :=
  ev rule_ETA_285_1_14 [("totalPenaltiesUnder2", t2), ("totalPenaltiesUnder4", t4)]

/-! ## Golden cases and worked fact patterns (kernel-checked by decide) -/
"""


# Numbers the statute spells out in words, for the amounts check.
NUMBER_WORDS = {1: "one", 6: "six", 10: "ten"}
# Amounts the statute prints only in words, by value.
PRINTED_IN_WORDS = {}


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
    """First top-level Section element per label, in document order
    (the body section; schedules come later in the file). Nested
    Section elements (text the Act quotes as read-as wording, as in
    s. 57(2)(b)(ii)) stay inside their enclosing section."""
    xml = open(path, encoding="utf-8").read()
    out = {}
    depth = 0
    start = None
    for m in re.finditer(r"<Section[ >]|</Section>", xml):
        if m.group(0).startswith("</"):
            depth -= 1
            if depth == 0 and start is not None:
                body = xml[start:m.start()]
                body = body[body.index(">") + 1:]
                lm = re.search(r"<Label>([^<]+)</Label>", body)
                if lm:
                    label = lm.group(1).strip()
                    if label not in out:
                        out[label] = strip_tags(body)
                start = None
        else:
            if depth == 0:
                start = m.start()
            depth += 1
    return out


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def parse_rat(x):
    """A literal or rate as the data writes it ("60/100" stays 60/100)."""
    if "/" in x:
        n, d = x.split("/", 1)
        return int(n), int(d)
    return int(x), 1


def render_expr(e):
    (op, args), = e.items()
    if op == "var":
        return f".var {lean_str(args)}"
    if op == "lit":
        n, d = parse_rat(args)
        return f".lit ⟨{n}, {d}⟩"
    if op == "rate":
        n, d = parse_rat(args[0])
        return f".rate ⟨{n}, {d}⟩ ({render_expr(args[1])})"
    if op in ("add", "sub", "mul", "excess", "lesser", "greater"):
        return f".{op} ({render_expr(args[0])}) ({render_expr(args[1])})"
    raise ValueError(f"unknown expression {e}")


def expr_vars(e, acc):
    (op, args), = e.items()
    if op == "var":
        acc.add(args)
    elif op == "rate":
        expr_vars(args[1], acc)
    elif op != "lit":
        expr_vars(args[0], acc)
        expr_vars(args[1], acc)
    return acc


def eval_expr(e, env):
    """Exact evaluation, as the core's evalExpr does it (an unbound
    variable is zero)."""
    (op, args), = e.items()
    if op == "var":
        return env.get(args, Fraction(0))
    if op == "lit":
        return Fraction(args)
    if op == "rate":
        return Fraction(args[0]) * eval_expr(args[1], env)
    a, b = eval_expr(args[0], env), eval_expr(args[1], env)
    return {"add": a + b, "sub": a - b, "mul": a * b, "lesser": min(a, b),
            "greater": max(a, b), "excess": max(Fraction(0), a - b)}[op]


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append(
        "-- Generated by tools/rules_eta-admin-penalty-special-regimes.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Excise Tax Act (E-15): rules block eta-admin-penalty-special-regimes "
        "(Part IX, Division VIII, Subdivision B, ss. 285.01 to 285.1)."
    )
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 16384")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.EtaAdminPenaltySpecialRegimes")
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
        if r["formula"] is None:
            lines.append("    formula := none,")
        else:
            lines.append(f"    formula := some ({render_expr(r['formula'])}),")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"]
        )
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}] }}")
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
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append("end CaLaw.Rules.EtaAdminPenaltySpecialRegimes")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    return len(lines)


def main():
    cache = json.load(open(CACHE))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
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
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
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
            o["targetEncoded"] = (
                o["kind"] != "deeming" and o["target"] in provisions
            )
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(
                    f"{r['id']}: defLink {link} is not an encoded "
                    f"definition rule"
                )
        for a in r["amounts"]:
            # Every recorded amount (label, numerator, denominator) must be
            # printed in the rule's quote in the form its unit names (the
            # unit is the label's text after the last comma): "%" as a
            # percentage ("37.5%"), "per cent" in figures or words ("ten per
            # cent"), "$" as dollars ("$2,500"), "fraction" as n/d
            # ("1/120"), "times" as a multiple ("six times", "1.02 times"),
            # "years", "months" or "week" in figures or words, "number" alone, and "dollars in
            # words" as the statute spells it.
            unit = a[0].rsplit(", ", 1)[-1]
            v = Fraction(a[1], a[2])
            def num(x):
                if x.denominator == 1:
                    return f"{x.numerator:,}"
                return f"{float(x):.10g}"
            forms = []
            if unit == "%":
                forms.append(num(v * 100) + "%")
            elif unit == "per cent":
                forms.append(num(v * 100) + " per cent")
                if (v * 100) in NUMBER_WORDS:
                    forms.append(NUMBER_WORDS[int(v * 100)] + " per cent")
            elif unit == "$":
                forms.append("$" + num(v))
            elif unit == "fraction":
                forms.append(f"{a[1]}/{a[2]}")
            elif unit in ("times", "years", "preceding years", "number", "months", "week"):
                tail_ = "" if unit == "number" else " " + unit
                forms.append(num(v) + tail_)
                if v in NUMBER_WORDS:
                    forms.append(NUMBER_WORDS[int(v)] + tail_)
            elif unit == "dollars in words":
                if v in PRINTED_IN_WORDS:
                    forms.append(PRINTED_IN_WORDS[v])
            if not forms or not any(f in r["quote"] for f in forms):
                failures.append(
                    f"{r['id']}: amount {a[0]!r} ({a[1]}/{a[2]}) is not "
                    f"printed in the quote as any of {forms!r}"
                )
        if r["formula"] is not None:
            try:
                render_expr(r["formula"])
            except (ValueError, KeyError) as exc:
                failures.append(f"{r['id']}: bad formula: {exc}")
    for name, rid, env, want in GOLDEN_VALUES:
        r = next(x for x in rules if x["id"] == rid)
        got = eval_expr(r["formula"], {k: Fraction(v) for k, v in env.items()})
        if got != Fraction(want):
            failures.append(
                f"golden {name}: {rid} evaluates to {got}, expected {want}"
            )
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(
        1 for r in rules for o in r["overrides"] if o["targetEncoded"]
    )
    unencoded_edges = total_edges - encoded_edges
    print(
        f"{CHAPTER} eta-admin-penalty-special-regimes: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, "
        f"{unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"{sum(1 for r in rules if r['formula'] is not None)} typed formulas, "
        f"rendered EtaAdminPenaltySpecialRegimes.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print(
        "all quote, override-words, section, defLink, amount, formula and "
        "golden-value checks pass"
    )


if __name__ == "__main__":
    main()
