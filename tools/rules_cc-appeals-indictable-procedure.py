#!/usr/bin/env python3
# Drafting family: Anthropic Claude (Claude Code, Opus 5.5)
# Reading family: Anthropic Claude (fresh same-family second reading; same
# family as the drafter, so the reading stands as a second reading
# and earns no cross-family credit)
"""Rules block cc-appeals-indictable-procedure: Criminal Code (C-46),
Part XXI, ss. 679 to 685: release pending determination of an appeal
(s. 679), review of release decisions by the court of appeal (s. 680), the
trial judge's report and the transcript (s. 682), the court of appeal's
procedural powers and suspension orders (s. 683), assignment of counsel
(s. 684) and summary determination of frivolous appeals and appeals filed
in the wrong court (s. 685). Section 681 is repealed. Child 2 of the split
approved on claim issue #1218; claimed as issue #1378.

Statement hash: stmt-e0f39e28 (the hash in Steward's split decision on
claim issue #1218, under which this child was claimed).
Claim issue: #1378.

Source: Justice Canada laws-lois-xml commit
855cdfc65207a6906c414e09a77d7f93267c5356, eng/acts/C-46.xml and
fra/lois/C-46.xml (lims:pit-date 2026-07-18, current-date 2026-07-21).
Section 680(1) is in force as amended by 2026, c. 11, s. 34.1 (15 Jul 2026).

No typed formulas: no provision computes an amount. Prose conditions in
`conditions` are recorded as marked debt under Design Plan v2.

Definition closure: no term is defined inside ss. 679 to 685. Relied on
by reference: the s. 673 definitions of court of appeal, indictment,
registrar, sentence and trial court (cc-appeals-indictable-rights,
CC-673-1A to CC-673-1E); the s. 2 terms Attorney General, prosecutor,
justice and counsel; the s. 515 release order and s. 522 (Part XVI); and
the provisions the block borrows (ss. 495.1, 512.3, 524, 714.1 to 714.8,
715.25 and 715.26, 696.3, 731, 737, 738, 739 and 742.1). Named gaps:
interests of justice, public interest, frivolous or vexatious, sufficient
merit and unnecessary hardship, substantial ground of appeal, sufficient
means, rules of court, and anything that lives in case law.

This tool is the checker and renderer. It checks sections, verbatim
quotes, override words, definition links and amounts, and renders
CaLaw/Rules/CcAppealsIndictableProcedure.lean and
results/cc-appeals-indictable-procedure-rules.json.

Run: python3 tools/rules_cc-appeals-indictable-procedure.py
Then: lake env lean CaLaw/Rules/CcAppealsIndictableProcedure.lean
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
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcAppealsIndictableProcedure.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-appeals-indictable-procedure-rules.json")


# Definitions relied on from landed blocks, checked against their results
# files and resolved in the slice by importing their modules.
EXTERNAL_DEFINITIONS = {
    "cc-appeals-indictable-rights": {
        "CC-673-1A": "CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1A",
        "CC-673-1B": "CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1B",
        "CC-673-1C": "CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1C",
        "CC-673-1D": "CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1D",
        "CC-673-1E": "CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1E",
    },
    "cc-appeals-supreme-court": {
        "CC-2-PROSECUTOR": "CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR",
        "CC-2-PROVINCIAL-COURT-JUDGE": "CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE",
        "CC-2-UNFIT-TO-STAND-TRIAL": "CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_UNFIT_TO_STAND_TRIAL",
        "CC-2-MENTAL-DISORDER": "CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_MENTAL_DISORDER",
    },
    "cc-foundations-general": {
        "CC-2-AG": "CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG",
        "CC-2-PROP": "CaLaw.Rules.FoundationsGeneral.rule_CC_2_PROP",
    },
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
    {'id': 'CC-679-1-a',
     'provision': '679(1)(a)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'A judge of the court of appeal may, in accordance with s. 679, release an appellant '
                  "from custody pending the determination of the appellant's appeal to the court of "
                  'appeal against conviction, if the appellant has given notice of appeal or, where '
                  'leave is required, notice of the application for leave to appeal under s. 678.',
     'conditions': ['the appeal is to the court of appeal against conviction',
                    'the appellant has given notice of appeal or, where leave is required, notice of '
                    'the application for leave to appeal under s. 678'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '679(3)',
                    'targetEncoded': False,
                    'words': 'in accordance with this section',
                    'note': 'Release on a conviction appeal is governed by the s. 679(3) test.'}],
     'quote': 'A judge of the court of appeal may, in accordance with this section, release an '
              'appellant from custody pending the determination of his appeal if, (a) in the case of '
              'an appeal to the court of appeal against conviction, the appellant has given notice of '
              'appeal or, where leave is required, notice of his application for leave to appeal '
              'pursuant to section 678;',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-1-b',
     'provision': '679(1)(b)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'A judge of the court of appeal may, in accordance with s. 679, release an appellant '
                  "from custody pending the determination of the appellant's appeal to the court of "
                  'appeal against sentence only, if the appellant has been granted leave to appeal.',
     'conditions': ['the appeal is to the court of appeal against sentence only',
                    'the appellant has been granted leave to appeal'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '679(4)',
                    'targetEncoded': False,
                    'words': 'in accordance with this section',
                    'note': 'Release on a sentence appeal is governed by the s. 679(4) test.'}],
     'quote': 'A judge of the court of appeal may, in accordance with this section, release an '
              'appellant from custody pending the determination of his appeal if, (a) in the case of '
              'an appeal to the court of appeal against conviction, the appellant has given notice of '
              'appeal or, where leave is required, notice of his application for leave to appeal '
              'pursuant to section 678; (b) in the case of an appeal to the court of appeal against '
              'sentence only, the appellant has been granted leave to appeal;',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1D']},
    {'id': 'CC-679-1-c',
     'provision': '679(1)(c)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'A judge of the court of appeal may, in accordance with s. 679, release an appellant '
                  'from custody pending the determination of an appeal or an application for leave to '
                  'appeal to the Supreme Court of Canada, if the appellant has filed and served the '
                  'notice of appeal or, where leave is required, the application for leave to appeal.',
     'conditions': ['the appeal or application for leave to appeal is to the Supreme Court of Canada',
                    'the appellant has filed and served the notice of appeal or, where leave is '
                    'required, the application for leave to appeal'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '679(3)',
                    'targetEncoded': False,
                    'words': 'in accordance with this section',
                    'note': 'Release pending a Supreme Court of Canada appeal is governed by the s. '
                            '679(3) test.'}],
     'quote': 'A judge of the court of appeal may, in accordance with this section, release an '
              'appellant from custody pending the determination of his appeal if, (a) in the case of '
              'an appeal to the court of appeal against conviction, the appellant has given notice of '
              'appeal or, where leave is required, notice of his application for leave to appeal '
              'pursuant to section 678; (b) in the case of an appeal to the court of appeal against '
              'sentence only, the appellant has been granted leave to appeal; or (c) in the case of an '
              'appeal or an application for leave to appeal to the Supreme Court of Canada, the '
              'appellant has filed and served his notice of appeal or, where leave is required, his '
              'application for leave to appeal.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-2',
     'provision': '679(2)',
     'section': '679',
     'kind': 'duty',
     'actor': 'an appellant who applies to a judge of the court of appeal to be released pending the '
              'determination of the appeal',
     'statement': 'An appellant who applies to a judge of the court of appeal to be released pending '
                  'the determination of the appeal must give written notice of the application to the '
                  'prosecutor or to such other person as a judge of the court of appeal directs.',
     'conditions': ['the appellant applies to a judge of the court of appeal to be released pending '
                    'the determination of the appeal'],
     'overrides': [],
     'quote': 'Where an appellant applies to a judge of the court of appeal to be released pending the '
              'determination of his appeal, he shall give written notice of the application to the '
              'prosecutor or to such other person as a judge of the court of appeal directs.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-2-PROSECUTOR']},
    {'id': 'CC-679-3',
     'provision': '679(3)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'In an appeal referred to in s. 679(1)(a) or (c), a judge of the court of appeal may '
                  'order that the appellant be released pending the determination of the appeal if the '
                  'appellant establishes that the appeal or application for leave to appeal is not '
                  'frivolous, that the appellant will surrender into custody in accordance with the '
                  "terms of the order, and that the appellant's detention is not necessary in the "
                  'public interest.',
     'conditions': ['the appeal is one referred to in s. 679(1)(a) or (c)',
                    'the appellant establishes that the appeal or application for leave to appeal is '
                    'not frivolous',
                    'the appellant establishes that the appellant will surrender into custody in '
                    'accordance with the terms of the order',
                    "the appellant establishes that the appellant's detention is not necessary in the "
                    'public interest'],
     'overrides': [],
     'quote': 'In the case of an appeal referred to in paragraph (1)(a) or (c), the judge of the court '
              'of appeal may order that the appellant be released pending the determination of his '
              'appeal if the appellant establishes that (a) the appeal or application for leave to '
              'appeal is not frivolous; (b) he will surrender himself into custody in accordance with '
              'the terms of the order; and (c) his detention is not necessary in the public interest.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-4',
     'provision': '679(4)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'In an appeal referred to in s. 679(1)(b), a judge of the court of appeal may order '
                  'that the appellant be released pending the determination of the appeal or until '
                  'otherwise ordered by a judge of the court of appeal if the appellant establishes '
                  'that the appeal has sufficient merit that, in the circumstances, it would cause '
                  'unnecessary hardship if the appellant were detained in custody, that the appellant '
                  'will surrender into custody in accordance with the terms of the order, and that the '
                  "appellant's detention is not necessary in the public interest.",
     'conditions': ['the appeal is one referred to in s. 679(1)(b)',
                    'the appellant establishes that the appeal has sufficient merit that, in the '
                    'circumstances, it would cause unnecessary hardship if the appellant were detained '
                    'in custody',
                    'the appellant establishes that the appellant will surrender into custody in '
                    'accordance with the terms of the order',
                    "the appellant establishes that the appellant's detention is not necessary in the "
                    'public interest'],
     'overrides': [],
     'quote': 'In the case of an appeal referred to in paragraph (1)(b), the judge of the court of '
              'appeal may order that the appellant be released pending the determination of his appeal '
              'or until otherwise ordered by a judge of the court of appeal if the appellant '
              'establishes that (a) the appeal has sufficient merit that, in the circumstances, it '
              'would cause unnecessary hardship if he were detained in custody; (b) he will surrender '
              'himself into custody in accordance with the terms of the order; and (c) his detention '
              'is not necessary in the public interest.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-5',
     'provision': '679(5)',
     'section': '679',
     'kind': 'duty',
     'actor': 'a judge of the court of appeal',
     'statement': "If the judge of the court of appeal does not refuse the appellant's application for "
                  'release, the judge must make a release order referred to in s. 515, whose form may '
                  'be adapted to suit the circumstances, and which must include a condition that the '
                  'accused surrender into custody in accordance with the order.',
     'conditions': ["the judge of the court of appeal does not refuse the appellant's application for "
                    'release'],
     'overrides': [],
     'quote': 'If the judge of the court of appeal does not refuse the appellant’s application, the '
              'judge shall make a release order referred to in section 515, the form of which may be '
              'adapted to suit the circumstances, which must include a condition that the accused '
              'surrender themselves into custody in accordance with the order.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-5.1',
     'provision': '679(5.1)',
     'section': '679',
     'kind': 'duty',
     'actor': 'the person having the custody of the appellant',
     'statement': 'The person having the custody of the appellant must immediately release the '
                  'appellant if the appellant complies with the release order.',
     'conditions': ['a release order has been made under s. 679(5)',
                    'the appellant complies with the release order'],
     'overrides': [],
     'quote': 'The person having the custody of the appellant shall, if the appellant complies with '
              'the release order, immediately release the appellant.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-679-6',
     'provision': '679(6)',
     'section': '679',
     'kind': 'applicationGate',
     'actor': 'the Act',
     'statement': 'Sections 495.1, 512.3 and 524 apply, with any modifications that the circumstances '
                  'require, in respect of any proceedings under s. 679.',
     'conditions': ['the proceedings are under s. 679'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '495.1',
                    'targetEncoded': False,
                    'words': 'Sections 495.1, 512.3 and 524 apply',
                    'note': 'Borrowed provision (Part XVI), applied with modifications.'},
                   {'kind': 'subjectTo',
                    'target': '512.3',
                    'targetEncoded': False,
                    'words': 'Sections 495.1, 512.3 and 524 apply',
                    'note': 'Borrowed provision (Part XVI), applied with modifications.'},
                   {'kind': 'subjectTo',
                    'target': '524',
                    'targetEncoded': False,
                    'words': 'Sections 495.1, 512.3 and 524 apply',
                    'note': 'Borrowed provision (Part XVI), applied with modifications.'}],
     'quote': 'Sections 495.1, 512.3 and 524 apply, with any modifications that the circumstances '
              'require, in respect of any proceedings under this section.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-679-7',
     'provision': '679(7)',
     'section': '679',
     'kind': 'applicationGate',
     'actor': 'the Act',
     'statement': 'If the Minister of Justice gives a direction or makes a reference under s. 696.3 '
                  'with respect to a person, s. 679 applies to the release or detention of that person '
                  'pending the hearing and determination of the reference as though that person were '
                  'an appellant in an appeal described in s. 679(1)(a).',
     'conditions': ['the Minister of Justice gives a direction or makes a reference under s. 696.3 '
                    'with respect to the person'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '679',
                    'targetEncoded': False,
                    'words': 'this section applies to the release or detention of that person',
                    'note': 'Section 679 governs release pending the reference (error pattern 36).'},
                   {'kind': 'subjectTo',
                    'target': '679(1)(a)',
                    'targetEncoded': False,
                    'words': 'as though that person were an appellant in an appeal described in '
                             'paragraph (1)(a)',
                    'note': 'The person is treated as a conviction appellant, so ss. 679(1)(a), (3) '
                            'and (5) apply.'},
                   {'kind': 'deeming',
                    'target': 'a person who is the subject of a s. 696.3 direction or reference, '
                              'treated as an appellant in an appeal described in s. 679(1)(a)',
                    'targetEncoded': False,
                    'words': 'as though that person were an appellant',
                    'note': 'Treated as a conviction appellant for release purposes.'}],
     'quote': 'If, with respect to any person, the Minister of Justice gives a direction or makes a '
              'reference under section 696.3, this section applies to the release or detention of that '
              'person pending the hearing and determination of the reference as though that person '
              'were an appellant in an appeal described in paragraph (1)(a).',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-679-7.1',
     'provision': '679(7.1)',
     'section': '679',
     'kind': 'applicationGate',
     'actor': 'the Act',
     'statement': 'If the court of appeal or the Supreme Court of Canada orders a new trial with '
                  'respect to a person, s. 515 or s. 522 applies to the release or detention of that '
                  'person pending the new trial as though that person were charged with the offence '
                  'for the first time. The English says "pending the new trial or new hearing" and '
                  '"section 515 or 522, as the case may be"; the enacted French has neither phrase (it '
                  'applies the interim release and detention regime of ss. 515 and 522, "le régime de '
                  'mise en liberté ou de détention provisoire"), so the rule encodes release or '
                  'detention pending the new trial, the meaning both texts share.',
     'conditions': ['the court of appeal or the Supreme Court of Canada orders a new trial with '
                    'respect to the person'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '515',
                    'targetEncoded': False,
                    'words': 'section 515 or 522, as the case may be, applies',
                    'note': 'Release pending the new trial is governed by Part XVI.'},
                   {'kind': 'subjectTo',
                    'target': '522',
                    'targetEncoded': False,
                    'words': 'section 515 or 522, as the case may be, applies',
                    'note': 'Release pending the new trial is governed by Part XVI.'},
                   {'kind': 'deeming',
                    'target': 'a person awaiting a new trial ordered on appeal, treated as charged '
                              'with the offence for the first time',
                    'targetEncoded': False,
                    'words': 'as though that person were charged with the offence for the first time',
                    'note': 'Treated as first charged for release purposes.'}],
     'quote': 'Where, with respect to any person, the court of appeal or the Supreme Court of Canada '
              'orders a new trial, section 515 or 522, as the case may be, applies to the release or '
              'detention of that person pending the new trial or new hearing as though that person '
              'were charged with the offence for the first time',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-7.1-JUDGE',
     'provision': '679(7.1)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'Where the court of appeal or the Supreme Court of Canada orders a new trial with '
                  'respect to a person and s. 515 or s. 522 applies under s. 679(7.1) to the release '
                  'or detention of that person pending the new trial, the powers of a justice under s. '
                  '515 or of a judge under s. 522 are exercised by a judge of the court of appeal. The '
                  'English says "pending the new trial or new hearing" and "section 515 or 522, as the '
                  'case may be"; the enacted French has neither phrase (it applies the interim release '
                  'and detention regime of ss. 515 and 522, "le régime de mise en liberté ou de '
                  'détention provisoire"), so the rule encodes release or detention pending the new '
                  'trial, the meaning both texts share.',
     'conditions': ['the court of appeal or the Supreme Court of Canada orders a new trial with '
                    'respect to the person',
                    's. 515 or s. 522 applies under s. 679(7.1) to the release or detention of the '
                    'person pending the new trial (the English adds "or new hearing"; the enacted '
                    'French has no such phrase)'],
     'overrides': [{'kind': 'exception',
                    'target': '679(7.1)',
                    'targetEncoded': False,
                    'words': 'except that the powers of a justice under section 515 or of a judge '
                             'under section 522 are exercised by a judge of the court of appeal',
                    'note': 'Narrows the application gate: the deciding officer changes. The French '
                            'states it as a grant of the powers to the judge of the court of appeal, '
                            'without exception wording.'},
                   {'kind': 'exception',
                    'target': '515',
                    'targetEncoded': False,
                    'words': 'the powers of a justice under section 515',
                    'note': 'The s. 515 powers pass from the justice to a judge of the court of '
                            'appeal.'},
                   {'kind': 'exception',
                    'target': '522',
                    'targetEncoded': False,
                    'words': 'of a judge under section 522',
                    'note': 'The s. 522 powers are exercised by a judge of the court of appeal.'}],
     'quote': 'except that the powers of a justice under section 515 or of a judge under section 522 '
              'are exercised by a judge of the court of appeal.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-679-8',
     'provision': '679(8)',
     'section': '679',
     'kind': 'applicationGate',
     'actor': 'the Act',
     'statement': 'Section 679 applies to applications for leave to appeal and appeals to the Supreme '
                  'Court of Canada in summary conviction proceedings.',
     'conditions': ['the application for leave to appeal or the appeal is to the Supreme Court of '
                    'Canada in summary conviction proceedings'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '679',
                    'targetEncoded': False,
                    'words': 'This section applies',
                    'note': 'Section 679 is extended to Supreme Court of Canada appeals and leave '
                            'applications in summary conviction proceedings (error pattern 36).'}],
     'quote': 'This section applies to applications for leave to appeal and appeals to the Supreme '
              'Court of Canada in summary conviction proceedings.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-679-10',
     'provision': '679(10)',
     'section': '679',
     'kind': 'power',
     'actor': 'a judge of the court of appeal, or a judge of the Supreme Court of Canada in an appeal '
              'to that Court',
     'statement': 'A judge of the court of appeal who, on the application of an appellant, does not '
                  'make an order under s. 679(5) or cancels an order previously made under s. 679, or '
                  'a judge of the Supreme Court of Canada on application by an appellant in an appeal '
                  'to that Court, may give the directions the judge thinks necessary for expediting '
                  'the hearing of the appeal, the new trial or new hearing, or the hearing of the '
                  'reference.',
     'conditions': ['for a judge of the court of appeal: on the application of an appellant the judge '
                    'does not make an order under s. 679(5), or the judge cancels an order previously '
                    'made under s. 679',
                    'for a judge of the Supreme Court of Canada: the appellant applies in an appeal to '
                    'that Court'],
     'overrides': [],
     'quote': 'A judge of the court of appeal, where on the application of an appellant he does not '
              'make an order under subsection (5) or where he cancels an order previously made under '
              'this section, or a judge of the Supreme Court of Canada on application by an appellant '
              'in the case of an appeal to that Court, may give such directions as he thinks necessary '
              'for expediting the hearing of the appellant’s appeal or for expediting the new trial or '
              'new hearing or the hearing of the reference, as the case may be.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-680-1-a',
     'provision': '680(1)(a)',
     'section': '680',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'On the direction of the chief justice or acting chief justice of the court of '
                  'appeal, the court of appeal may review a decision made by a judge under s. 522, a '
                  'decision made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused '
                  'referred to in s. 524(1)(a), or a decision made by a judge of the court of appeal '
                  'under s. 320.25 or 679, and, if it does not confirm the decision, may vary the '
                  'decision.',
     'conditions': ['the chief justice or acting chief justice of the court of appeal directs the '
                    'review',
                    'the decision is one made by a judge under s. 522, one made under s. 524(3) to '
                    '(5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or '
                    'one made by a judge of the court of appeal under s. 320.25 or 679',
                    'the court of appeal does not confirm the decision'],
     'overrides': [],
     'quote': 'A decision made by a judge under section 522, a decision made under subsections 524(3) '
              'to (5), (6.1) or (6.2) with respect to an accused referred to in paragraph 524(1)(a) or '
              'a decision made by a judge of the court of appeal under section 320.25 or 679 may, on '
              'the direction of the chief justice or acting chief justice of the court of appeal, be '
              'reviewed by that court and that court may, if it does not confirm the decision, (a) '
              'vary the decision; or',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-680-1-b',
     'provision': '680(1)(b)',
     'section': '680',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'On the direction of the chief justice or acting chief justice of the court of '
                  'appeal, the court of appeal may review a decision made by a judge under s. 522, a '
                  'decision made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused '
                  'referred to in s. 524(1)(a), or a decision made by a judge of the court of appeal '
                  'under s. 320.25 or 679, and, if it does not confirm the decision, may substitute '
                  'another decision that, in its opinion, should have been made.',
     'conditions': ['the chief justice or acting chief justice of the court of appeal directs the '
                    'review',
                    'the decision is one made by a judge under s. 522, one made under s. 524(3) to '
                    '(5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or '
                    'one made by a judge of the court of appeal under s. 320.25 or 679',
                    'the court of appeal does not confirm the decision'],
     'overrides': [],
     'quote': 'A decision made by a judge under section 522, a decision made under subsections 524(3) '
              'to (5), (6.1) or (6.2) with respect to an accused referred to in paragraph 524(1)(a) or '
              'a decision made by a judge of the court of appeal under section 320.25 or 679 may, on '
              'the direction of the chief justice or acting chief justice of the court of appeal, be '
              'reviewed by that court and that court may, if it does not confirm the decision, (a) '
              'vary the decision; or (b) substitute another decision that, in its opinion, should have '
              'been made.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-680-2',
     'provision': '680(2)',
     'section': '680',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'On consent of the parties, the powers of the court of appeal under s. 680(1) may be '
                  'exercised by a judge of that court.',
     'conditions': ['the parties consent'],
     'overrides': [],
     'quote': 'On consent of the parties, the powers of the court of appeal under subsection (1) may '
              'be exercised by a judge of that court.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-680-3',
     'provision': '680(3)',
     'section': '680',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'A decision as varied or substituted under s. 680 has effect and may be enforced in '
                  'all respects as though it were the decision originally made.',
     'conditions': ['the decision has been varied or substituted under s. 680'],
     'overrides': [{'kind': 'deeming',
                    'target': 'a decision varied or substituted under s. 680, treated as the decision '
                              'originally made',
                    'targetEncoded': False,
                    'words': 'as though it were the decision originally made',
                    'note': 'The varied or substituted decision takes the place of the original.'}],
     'quote': 'A decision as varied or substituted under this section shall have effect and may be '
              'enforced in all respects as though it were the decision originally made.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-682-1',
     'provision': '682(1)',
     'section': '682',
     'kind': 'duty',
     'actor': 'the judge or provincial court judge who presided at the trial',
     'statement': 'Where an appeal is taken or an application for leave to appeal is made under Part '
                  'XXI, the judge or provincial court judge who presided at the trial must, at the '
                  'request of the court of appeal or a judge of that court and in accordance with '
                  'rules of court, furnish a report on the case or on any matter relating to the case '
                  'that is specified in the request.',
     'conditions': ['an appeal is taken or an application for leave to appeal is made under Part XXI',
                    'the court of appeal or a judge of that court requests the report'],
     'overrides': [],
     'quote': 'Where, under this Part, an appeal is taken or an application for leave to appeal is '
              'made, the judge or provincial court judge who presided at the trial shall, at the '
              'request of the court of appeal or a judge thereof, in accordance with rules of court, '
              'furnish it or him with a report on the case or on any matter relating to the case that '
              'is specified in the request.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-2-PROVINCIAL-COURT-JUDGE']},
    {'id': 'CC-682-2',
     'provision': '682(2)',
     'section': '682',
     'kind': 'duty',
     'actor': 'whoever has charge of the trial record under rules of court (the subsection is passive)',
     'statement': 'A copy or transcript of the evidence taken at the trial, of any charge to the jury '
                  'and any objections made to it, and of the reasons for judgment, if any, must be '
                  'furnished to the court of appeal, except in so far as it is dispensed with by order '
                  'of a judge of that court.',
     'conditions': ['an appeal is taken or an application for leave to appeal is made under Part XXI',
                    'a judge of the court of appeal has not dispensed with it by order'],
     'overrides': [{'kind': 'exception',
                    'target': '682(2)',
                    'targetEncoded': False,
                    'words': 'except in so far as it is dispensed with by order of a judge of that '
                             'court',
                    'note': 'A judge of the court of appeal may dispense with all or part of the '
                            'record (CC-682-2-DISPENSE).'}],
     'quote': 'A copy or transcript of (a) the evidence taken at the trial, (b) any charge to the jury '
              'and any objections that were made to a charge to the jury, (c) the reasons for '
              'judgment, if any, and (d) the addresses of the prosecutor and the accused, if a ground '
              'for the appeal is based on either of the addresses, shall be furnished to the court of '
              'appeal, except in so far as it is dispensed with by order of a judge of that court.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-682-2-d',
     'provision': '682(2)(d)',
     'section': '682',
     'kind': 'duty',
     'actor': 'whoever has charge of the trial record under rules of court (the subsection is passive)',
     'statement': 'If a ground for the appeal is based on the address of the prosecutor or of the '
                  'accused, a copy or transcript of the addresses of the prosecutor and the accused '
                  'must be furnished to the court of appeal, except in so far as it is dispensed with '
                  'by order of a judge of that court.',
     'conditions': ['an appeal is taken or an application for leave to appeal is made under Part XXI',
                    'a ground for the appeal is based on either of the addresses',
                    'a judge of the court of appeal has not dispensed with it by order'],
     'overrides': [{'kind': 'exception',
                    'target': '682(2)',
                    'targetEncoded': False,
                    'words': 'except in so far as it is dispensed with by order of a judge of that '
                             'court',
                    'note': 'A judge of the court of appeal may dispense with all or part of the '
                            'record (CC-682-2-DISPENSE).'}],
     'quote': 'A copy or transcript of (a) the evidence taken at the trial, (b) any charge to the jury '
              'and any objections that were made to a charge to the jury, (c) the reasons for '
              'judgment, if any, and (d) the addresses of the prosecutor and the accused, if a ground '
              'for the appeal is based on either of the addresses, shall be furnished to the court of '
              'appeal, except in so far as it is dispensed with by order of a judge of that court.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-2-PROSECUTOR']},
    {'id': 'CC-682-2-DISPENSE',
     'provision': '682(2)',
     'section': '682',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'A judge of the court of appeal may, by order, dispense in whole or in part with the '
                  'copy or transcript that s. 682(2) requires to be furnished to the court of appeal.',
     'conditions': ['an appeal is taken or an application for leave to appeal is made under Part XXI'],
     'overrides': [],
     'quote': 'shall be furnished to the court of appeal, except in so far as it is dispensed with by '
              'order of a judge of that court.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-682-4',
     'provision': '682(4)',
     'section': '682',
     'kind': 'permission',
     'actor': 'a party to an appeal',
     'statement': 'A party to an appeal is entitled to receive, on payment of any charges fixed by '
                  'rules of court, a copy or transcript of any material prepared under s. 682(1) and '
                  '(2).',
     'conditions': ['the person is a party to the appeal',
                    'the person pays any charges that are fixed by rules of court'],
     'overrides': [],
     'quote': 'A party to an appeal is entitled to receive, on payment of any charges that are fixed '
              'by rules of court, a copy or transcript of any material that is prepared under '
              'subsections (1) and (2).',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-682-5',
     'provision': '682(5)',
     'section': '682',
     'kind': 'permission',
     'actor': 'the Minister of Justice',
     'statement': 'The Minister of Justice is entitled, on request, to receive a copy or transcript of '
                  'any material prepared under s. 682(1) and (2).',
     'conditions': ['the Minister of Justice requests it'],
     'overrides': [],
     'quote': 'The Minister of Justice is entitled, on request, to receive a copy or transcript of any '
              'material that is prepared under subsections (1) and (2).',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-683-1-a',
     'provision': '683(1)(a)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, order the production of any writing, '
                  'exhibit or other thing connected with the proceedings.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings;',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-b-i',
     'provision': '683(1)(b)(i)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, order any witness who would have been a '
                  'compellable witness at the trial, whether or not called at the trial, to attend and '
                  'be examined before the court of appeal.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the witness would have been a compellable witness at the trial, whether or not '
                    'called at the trial'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-b-ii',
     'provision': '683(1)(b)(ii)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, order any witness who would have been a '
                  'compellable witness at the trial, whether or not called at the trial, to be '
                  'examined in the manner provided by rules of court before a judge of the court of '
                  'appeal, or before any officer of the court of appeal, justice of the peace or other '
                  'person appointed by the court of appeal for the purpose.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the witness would have been a compellable witness at the trial, whether or not '
                    'called at the trial'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or (ii) to be examined '
              'in the manner provided by rules of court before a judge of the court of appeal, or '
              'before any officer of the court of appeal or justice of the peace or other person '
              'appointed by the court of appeal for the purpose;',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-c',
     'provision': '683(1)(c)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, admit as evidence an examination taken '
                  'under s. 683(1)(b)(ii).',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the examination was taken under s. 683(1)(b)(ii)'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or (ii) to be examined '
              'in the manner provided by rules of court before a judge of the court of appeal, or '
              'before any officer of the court of appeal or justice of the peace or other person '
              'appointed by the court of appeal for the purpose; (c) admit, as evidence, an '
              'examination that is taken under subparagraph (b)(ii);',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-d',
     'provision': '683(1)(d)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, receive the evidence, if tendered, of any '
                  'witness, including the appellant, who is a competent but not compellable witness.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the evidence is tendered',
                    'the witness, who may be the appellant, is competent but not compellable'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or (ii) to be examined '
              'in the manner provided by rules of court before a judge of the court of appeal, or '
              'before any officer of the court of appeal or justice of the peace or other person '
              'appointed by the court of appeal for the purpose; (c) admit, as evidence, an '
              'examination that is taken under subparagraph (b)(ii); (d) receive the evidence, if '
              'tendered, of any witness, including the appellant, who is a competent but not '
              'compellable witness;',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-e',
     'provision': '683(1)(e)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, order that a question arising on the '
                  'appeal be referred for inquiry and report, in the manner provided by rules of '
                  'court, to a special commissioner appointed by the court of appeal, if the question '
                  'involves prolonged examination of writings or accounts, or scientific or local '
                  'investigation, and cannot in the opinion of the court of appeal conveniently be '
                  'inquired into before the court of appeal.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the question arises on the appeal',
                    'the question involves prolonged examination of writings or accounts, or '
                    'scientific or local investigation',
                    'in the opinion of the court of appeal the question cannot conveniently be '
                    'inquired into before the court of appeal'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or (ii) to be examined '
              'in the manner provided by rules of court before a judge of the court of appeal, or '
              'before any officer of the court of appeal or justice of the peace or other person '
              'appointed by the court of appeal for the purpose; (c) admit, as evidence, an '
              'examination that is taken under subparagraph (b)(ii); (d) receive the evidence, if '
              'tendered, of any witness, including the appellant, who is a competent but not '
              'compellable witness; (e) order that any question arising on the appeal that (i) '
              'involves prolonged examination of writings or accounts, or scientific or local '
              'investigation, and (ii) cannot in the opinion of the court of appeal conveniently be '
              'inquired into before the court of appeal, be referred for inquiry and report, in the '
              'manner provided by rules of court, to a special commissioner appointed by the court of '
              'appeal;',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-f',
     'provision': '683(1)(f)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, act on the report of a commissioner '
                  'appointed under s. 683(1)(e) in so far as it thinks fit to do so.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the commissioner was appointed under s. 683(1)(e)'],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or (ii) to be examined '
              'in the manner provided by rules of court before a judge of the court of appeal, or '
              'before any officer of the court of appeal or justice of the peace or other person '
              'appointed by the court of appeal for the purpose; (c) admit, as evidence, an '
              'examination that is taken under subparagraph (b)(ii); (d) receive the evidence, if '
              'tendered, of any witness, including the appellant, who is a competent but not '
              'compellable witness; (e) order that any question arising on the appeal that (i) '
              'involves prolonged examination of writings or accounts, or scientific or local '
              'investigation, and (ii) cannot in the opinion of the court of appeal conveniently be '
              'inquired into before the court of appeal, be referred for inquiry and report, in the '
              'manner provided by rules of court, to a special commissioner appointed by the court of '
              'appeal; (f) act on the report of a commissioner who is appointed under paragraph (e) in '
              'so far as the court of appeal thinks fit to do so; and',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-1-g',
     'provision': '683(1)(g)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'For the purposes of an appeal under Part XXI, the court of appeal may, where it '
                  'considers it in the interests of justice, amend the indictment, unless it is of the '
                  "opinion that the accused has been misled or prejudiced in the accused's defence or "
                  'appeal.',
     'conditions': ['the proceedings are for the purposes of an appeal under Part XXI',
                    'the court of appeal considers it in the interests of justice',
                    'the court of appeal is not of the opinion that the accused has been misled or '
                    "prejudiced in the accused's defence or appeal"],
     'overrides': [],
     'quote': 'For the purposes of an appeal under this Part, the court of appeal may, where it '
              'considers it in the interests of justice, (a) order the production of any writing, '
              'exhibit or other thing connected with the proceedings; (b) order any witness who would '
              'have been a compellable witness at the trial, whether or not he was called at the '
              'trial, (i) to attend and be examined before the court of appeal, or (ii) to be examined '
              'in the manner provided by rules of court before a judge of the court of appeal, or '
              'before any officer of the court of appeal or justice of the peace or other person '
              'appointed by the court of appeal for the purpose; (c) admit, as evidence, an '
              'examination that is taken under subparagraph (b)(ii); (d) receive the evidence, if '
              'tendered, of any witness, including the appellant, who is a competent but not '
              'compellable witness; (e) order that any question arising on the appeal that (i) '
              'involves prolonged examination of writings or accounts, or scientific or local '
              'investigation, and (ii) cannot in the opinion of the court of appeal conveniently be '
              'inquired into before the court of appeal, be referred for inquiry and report, in the '
              'manner provided by rules of court, to a special commissioner appointed by the court of '
              'appeal; (f) act on the report of a commissioner who is appointed under paragraph (e) in '
              'so far as the court of appeal thinks fit to do so; and (g) amend the indictment, unless '
              'it is of the opinion that the accused has been misled or prejudiced in his defence or '
              'appeal.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1B']},
    {'id': 'CC-683-2-EXAMINE',
     'provision': '683(2)',
     'section': '683',
     'kind': 'permission',
     'actor': 'the parties or their counsel',
     'statement': 'In proceedings under s. 683, the parties or their counsel are entitled to examine '
                  'or cross-examine witnesses.',
     'conditions': ['the proceedings are under s. 683'],
     'overrides': [],
     'quote': 'In proceedings under this section, the parties or their counsel are entitled to examine '
              'or cross-examine witnesses',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-683-2-INQUIRY',
     'provision': '683(2)',
     'section': '683',
     'kind': 'permission',
     'actor': 'the parties or their counsel',
     'statement': 'In an inquiry under s. 683(1)(e), the parties or their counsel are entitled to be '
                  'present during the inquiry, to adduce evidence and to be heard.',
     'conditions': ['the proceedings are an inquiry under s. 683(1)(e)'],
     'overrides': [],
     'quote': 'In proceedings under this section, the parties or their counsel are entitled to examine '
              'or cross-examine witnesses and, in an inquiry under paragraph (1)(e), are entitled to '
              'be present during the inquiry, to adduce evidence and to be heard.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-683-2.1',
     'provision': '683(2.1)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'In proceedings under s. 683, the court of appeal may order that a party appear by '
                  'audioconference or videoconference, if the technological means is satisfactory to '
                  'the court.',
     'conditions': ['the proceedings are under s. 683',
                    'the technological means is satisfactory to the court'],
     'overrides': [],
     'quote': 'In proceedings under this section, the court of appeal may order that a party appear by '
              'audioconference or videoconference, if the technological means is satisfactory to the '
              'court.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-2.2',
     'provision': '683(2.2)',
     'section': '683',
     'kind': 'applicationGate',
     'actor': 'the Act',
     'statement': 'Sections 714.1 to 714.8 apply, with any modifications that the circumstances '
                  'require, to examinations and cross-examinations of witnesses under s. 683.',
     'conditions': ['the examination or cross-examination of a witness is under s. 683'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '714.1 to 714.8',
                    'targetEncoded': False,
                    'words': 'Sections 714.1 to 714.8 apply',
                    'note': 'Borrowed provisions (Part XXII, virtual presence of witnesses), applied '
                            'with modifications.'}],
     'quote': 'Sections 714.1 to 714.8 apply, with any modifications that the circumstances require, '
              'to examinations and cross-examinations of witnesses under this section.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-683-2.3',
     'provision': '683(2.3)',
     'section': '683',
     'kind': 'applicationGate',
     'actor': 'the Act',
     'statement': 'Sections 715.25 and 715.26 apply, with any modifications that the circumstances '
                  'require, to proceedings under s. 683.',
     'conditions': ['the proceedings are under s. 683'],
     'overrides': [{'kind': 'subjectTo',
                    'target': '715.25',
                    'targetEncoded': False,
                    'words': 'Sections 715.25 and 715.26 apply',
                    'note': 'Borrowed provision (Part XXII.01), applied with modifications.'},
                   {'kind': 'subjectTo',
                    'target': '715.26',
                    'targetEncoded': False,
                    'words': 'Sections 715.25 and 715.26 apply',
                    'note': 'Borrowed provision (Part XXII.01), applied with modifications.'}],
     'quote': 'Sections 715.25 and 715.26 apply, with any modifications that the circumstances '
              'require, to proceedings under this section.',
     'formula': None,
     'amounts': [],
     'defLinks': []},
    {'id': 'CC-683-3-CIVIL',
     'provision': '683(3)',
     'section': '683',
     'kind': 'power',
     'actor': 'a court of appeal',
     'statement': 'A court of appeal may exercise, in relation to proceedings in the court, any powers '
                  'not mentioned in s. 683(1) that may be exercised by the court on appeals in civil '
                  'matters. This residual power does not authorize an award of costs barred by s. 683(3).',
     'conditions': ['the powers are exercised in relation to proceedings in the court',
                    'the powers are not mentioned in s. 683(1)',
                    'the powers may be exercised by the court on appeals in civil matters',
                    'the proceeding is governed by s. 683(3) under the applicable appeal route'],
     'overrides': [],
     'quote': 'A court of appeal may exercise, in relation to proceedings in the court, any powers not '
              'mentioned in subsection (1) that may be exercised by the court on appeals in civil '
              'matters',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-3-PROCESS',
     'provision': '683(3)',
     'section': '683',
     'kind': 'power',
     'actor': 'a court of appeal',
     'statement': 'A court of appeal may issue any process that is necessary to enforce the orders or '
                  'sentences of the court.',
     'conditions': ['the process is necessary to enforce the orders or sentences of the court',
                    'the proceeding is governed by s. 683(3) under the applicable appeal route'],
     'overrides': [],
     'quote': 'may issue any process that is necessary to enforce the orders or sentences of the court',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1D']},
    {'id': 'CC-683-3-COSTS',
     'provision': '683(3)',
     'section': '683',
     'kind': 'prohibition',
     'actor': 'a court of appeal',
     'statement': 'Where s. 683(3) applies, a court of appeal may not award costs to the appellant or '
                  'respondent on the hearing and determination of the appeal or in proceedings '
                  'preliminary or incidental to it. The prohibition does not apply to an appeal governed '
                  'by the contrary costs authority in s. 839(3).',
     'conditions': ['the proceedings are the hearing and determination of an appeal to which s. 683(3) '
                    'applies, or proceedings preliminary or incidental to that appeal',
                    'the contrary costs authority in s. 839(3) does not apply to the appeal'],
     'overrides': [],
     'quote': 'but no costs shall be allowed to the appellant or respondent on the hearing and '
              'determination of an appeal or on any proceedings preliminary or incidental thereto.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-4',
     'provision': '683(4)',
     'section': '683',
     'kind': 'definition',
     'actor': 'the Act',
     'statement': 'Any process issued by the court of appeal under s. 683 may be executed anywhere in '
                  'Canada.',
     'conditions': ['the process is issued by the court of appeal under s. 683'],
     'overrides': [],
     'quote': 'Any process that is issued by the court of appeal under this section may be executed '
              'anywhere in Canada.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-5',
     'provision': '683(5)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal or a judge of that court',
     'statement': 'If an appeal or an application for leave to appeal has been filed in the court of '
                  'appeal, that court or a judge of that court may, when it considers it to be in the '
                  'interests of justice, order that any of the following be suspended until the appeal '
                  'has been determined: an obligation to pay a fine; an order of forfeiture or '
                  'disposition of forfeited property; an order to make restitution under s. 738 or '
                  '739; an obligation to pay a victim surcharge under s. 737; a probation order under '
                  's. 731; and a conditional sentence order under s. 742.1.',
     'conditions': ['an appeal or an application for leave to appeal has been filed in the court of '
                    'appeal',
                    'the court or the judge considers it to be in the interests of justice'],
     'overrides': [],
     'quote': 'If an appeal or an application for leave to appeal has been filed in the court of '
              'appeal, that court, or a judge of that court, may, when the court, or the judge, '
              'considers it to be in the interests of justice, order that any of the following be '
              'suspended until the appeal has been determined: (a) an obligation to pay a fine; (b) an '
              'order of forfeiture or disposition of forfeited property; (c) an order to make '
              'restitution under section 738 or 739; (d) an obligation to pay a victim surcharge under '
              'section 737; (e) a probation order under section 731; and (f) a conditional sentence '
              'order under section 742.1.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-2-PROP']},
    {'id': 'CC-683-5.1',
     'provision': '683(5.1)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal or a judge of that court',
     'statement': 'Before making an order under s. 683(5)(e) or (f) suspending a probation order or a '
                  'conditional sentence order, the court of appeal or a judge of that court may make a '
                  'release order or order the offender to enter into a recognizance.',
     'conditions': ['the court or judge is about to make an order under s. 683(5)(e) or (f)'],
     'overrides': [],
     'quote': 'Before making an order under paragraph (5)(e) or (f), the court of appeal, or a judge '
              'of that court, may make a release order or order the offender to enter into a '
              'recognizance.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-6',
     'provision': '683(6)',
     'section': '683',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'The court of appeal may revoke any order it makes under s. 683(5) where it '
                  'considers the revocation to be in the interests of justice.',
     'conditions': ['the order was made by the court of appeal under s. 683(5)',
                    'the court of appeal considers the revocation to be in the interests of justice'],
     'overrides': [],
     'quote': 'The court of appeal may revoke any order it makes under subsection (5) where it '
              'considers the revocation to be in the interests of justice.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-683-7',
     'provision': '683(7)',
     'section': '683',
     'kind': 'duty',
     'actor': 'the court of appeal',
     'statement': 'If the offender is subject to a release order under s. 683(5.1), the court of '
                  'appeal must, in determining whether to vary the sentence of the offender, take into '
                  'account the conditions of that order and the period for which they were imposed on '
                  'the offender.',
     'conditions': ['the offender is subject to a release order under s. 683(5.1)',
                    'the court of appeal is determining whether to vary the sentence of the offender'],
     'overrides': [],
     'quote': 'If the offender is subject to a release order under subsection (5.1), the court of '
              'appeal shall, in determining whether to vary the sentence of the offender, take into '
              'account the conditions of that order and the period for which they were imposed on the '
              'offender.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1D']},
    {'id': 'CC-684-1',
     'provision': '684(1)',
     'section': '684',
     'kind': 'power',
     'actor': 'a court of appeal or a judge of that court',
     'statement': 'A court of appeal or a judge of that court may, at any time, assign counsel to act '
                  'on behalf of an accused who is a party to an appeal or to proceedings preliminary '
                  'or incidental to an appeal, where in the opinion of the court or judge it appears '
                  'desirable in the interests of justice that the accused should have legal assistance '
                  'and it appears that the accused has not sufficient means to obtain that assistance.',
     'conditions': ['the accused is a party to an appeal or to proceedings preliminary or incidental '
                    'to an appeal',
                    'in the opinion of the court or judge it appears desirable in the interests of '
                    'justice that the accused should have legal assistance',
                    'it appears that the accused has not sufficient means to obtain that assistance'],
     'overrides': [],
     'quote': 'A court of appeal or a judge of that court may, at any time, assign counsel to act on '
              'behalf of an accused who is a party to an appeal or to proceedings preliminary or '
              'incidental to an appeal where, in the opinion of the court or judge, it appears '
              'desirable in the interests of justice that the accused should have legal assistance and '
              'where it appears that the accused has not sufficient means to obtain that assistance.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-684-2',
     'provision': '684(2)',
     'section': '684',
     'kind': 'duty',
     'actor': 'the Attorney General who is the appellant or respondent in the appeal',
     'statement': 'Where counsel is assigned under s. 684(1) and legal aid is not granted to the '
                  'accused under a provincial legal aid program, the fees and disbursements of counsel '
                  'must be paid by the Attorney General who is the appellant or respondent, as the '
                  'case may be, in the appeal.',
     'conditions': ['counsel is assigned under s. 684(1)',
                    'legal aid is not granted to the accused under a provincial legal aid program'],
     'overrides': [],
     'quote': 'Where counsel is assigned pursuant to subsection (1) and legal aid is not granted to '
              'the accused pursuant to a provincial legal aid program, the fees and disbursements of '
              'counsel shall be paid by the Attorney General who is the appellant or respondent, as '
              'the case may be, in the appeal.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-2-AG']},
    {'id': 'CC-684-3-a',
     'provision': '684(3)',
     'section': '684',
     'kind': 'permission',
     'actor': 'the Attorney General or the counsel',
     'statement': 'Where s. 684(2) applies and counsel and the Attorney General cannot agree on the '
                  'fees or disbursements of counsel, the Attorney General or the counsel may apply to '
                  'the registrar of the court of appeal.',
     'conditions': ['s. 684(2) applies',
                    'counsel and the Attorney General cannot agree on the fees or disbursements of '
                    'counsel'],
     'overrides': [],
     'quote': 'Where subsection (2) applies and counsel and the Attorney General cannot agree on fees '
              'or disbursements of counsel, the Attorney General or the counsel may apply to the '
              'registrar of the court of appeal',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1C', 'CC-2-AG']},
    {'id': 'CC-684-3-b',
     'provision': '684(3)',
     'section': '684',
     'kind': 'power',
     'actor': 'the registrar of the court of appeal',
     'statement': 'On an application under s. 684(3), the registrar of the court of appeal may tax the '
                  'disputed fees and disbursements of counsel.',
     'conditions': ['s. 684(2) applies',
                    'the Attorney General or the counsel applies to the registrar because they cannot '
                    'agree on the fees or disbursements'],
     'overrides': [],
     'quote': 'Where subsection (2) applies and counsel and the Attorney General cannot agree on fees '
              'or disbursements of counsel, the Attorney General or the counsel may apply to the '
              'registrar of the court of appeal and the registrar may tax the disputed fees and '
              'disbursements.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1C', 'CC-2-AG']},
    {'id': 'CC-685-1-REFER',
     'provision': '685(1)',
     'section': '685',
     'kind': 'power',
     'actor': 'the registrar',
     'statement': 'Where it appears to the registrar that a notice of appeal against a conviction '
                  'which purports to be on a ground of appeal that involves a question of law alone '
                  'does not show a substantial ground of appeal, the registrar may refer the appeal to '
                  'the court of appeal for summary determination. The French text limits s. 685(1) to '
                  'a notice of appeal against a conviction ("un avis d\'appel d\'une condamnation"); '
                  'the English is not so limited; the rule encodes the narrower meaning both texts '
                  'share.',
     'conditions': ['the appeal is against a conviction (the French text; the English is not so '
                    'limited)',
                    'the notice of appeal purports to be on a ground of appeal that involves a '
                    'question of law alone',
                    'it appears to the registrar that the notice of appeal does not show a substantial '
                    'ground of appeal'],
     'overrides': [],
     'quote': 'Where it appears to the registrar that a notice of appeal, which purports to be on a '
              'ground of appeal that involves a question of law alone, does not show a substantial '
              'ground of appeal, the registrar may refer the appeal to the court of appeal for summary '
              'determination',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1C']},
    {'id': 'CC-685-1-DISMISS',
     'provision': '685(1)',
     'section': '685',
     'kind': 'power',
     'actor': 'the court of appeal',
     'statement': 'Where an appeal against a conviction is referred under s. 685(1), the court of '
                  'appeal may, if it considers that the appeal is frivolous or vexatious and can be '
                  'determined without being adjourned for a full hearing, dismiss the appeal '
                  'summarily, without calling on any person to attend the hearing or to appear for the '
                  'respondent on the hearing. The French text limits s. 685(1) to a notice of appeal '
                  'against a conviction ("un avis d\'appel d\'une condamnation"); the English is not '
                  'so limited; the rule encodes the narrower meaning both texts share.',
     'conditions': ['the appeal is against a conviction (the French text; the English is not so '
                    'limited)',
                    'the appeal is referred under s. 685(1)',
                    'the court of appeal considers that the appeal is frivolous or vexatious',
                    'the court of appeal considers that the appeal can be determined without being '
                    'adjourned for a full hearing'],
     'overrides': [],
     'quote': 'where an appeal is referred under this section, the court of appeal may, if it '
              'considers that the appeal is frivolous or vexatious and can be determined without being '
              'adjourned for a full hearing, dismiss the appeal summarily, without calling on any '
              'person to attend the hearing or to appear for the respondent on the hearing.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A']},
    {'id': 'CC-685-2-REFER',
     'provision': '685(2)',
     'section': '685',
     'kind': 'power',
     'actor': 'the registrar',
     'statement': 'If it appears to the registrar that a notice of appeal should have been filed with '
                  'another court, the registrar may refer the appeal to a judge of the court of appeal '
                  'for summary determination.',
     'conditions': ['it appears to the registrar that the notice of appeal should have been filed with '
                    'another court'],
     'overrides': [],
     'quote': 'If it appears to the registrar that a notice of appeal should have been filed with '
              'another court, the registrar may refer the appeal to a judge of the court of appeal for '
              'summary determination',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1C']},
    {'id': 'CC-685-2-DISMISS',
     'provision': '685(2)',
     'section': '685',
     'kind': 'power',
     'actor': 'a judge of the court of appeal',
     'statement': 'Where an appeal is referred under s. 685(2), the judge of the court of appeal may '
                  'dismiss the appeal summarily, without calling on any person to attend the hearing '
                  'or to appear for the respondent on the hearing.',
     'conditions': ['the appeal is referred to the judge under s. 685(2) because the notice of appeal '
                    'should have been filed with another court'],
     'overrides': [],
     'quote': 'If it appears to the registrar that a notice of appeal should have been filed with '
              'another court, the registrar may refer the appeal to a judge of the court of appeal for '
              'summary determination, and the judge may dismiss the appeal summarily without calling '
              'on any person to attend the hearing or to appear for the respondent on the hearing.',
     'formula': None,
     'amounts': [],
     'defLinks': ['CC-673-1A', 'CC-673-1C']},
]


DATA = D1

# Edge-existence combination theorems (rule id, target, kind).
COMBOS = [
    ("CC-679-1-a", "679(3)", "subjectTo"),
    ("CC-679-1-b", "679(4)", "subjectTo"),
    ("CC-679-1-c", "679(3)", "subjectTo"),
    ("CC-679-7", "679(1)(a)", "subjectTo"),
    ("CC-679-7.1-JUDGE", "679(7.1)", "exception"),
    ("CC-679-8", "679", "subjectTo"),
    ("CC-682-2", "682(2)", "exception"),
]

# No provision computes an amount: no value cases.
GOLDEN_VALUES = []

# Pre-drafting golden cases fixed from the provision text before the
# rule data was written (16 Dec 2026; see the block's golden.md and
# claim #1378).
GOLDEN = [
    # G1: three gateways, each tied to its test; the tests are powers with
    # three conjunctive limbs the appellant establishes.
    ("golden_679_release_gateways_and_tests",
     '([rule_CC_679_1_a, rule_CC_679_1_b, rule_CC_679_1_c, rule_CC_679_3, rule_CC_679_4].all (·.kind == .power) && '
     'edgeExists rules "CC-679-1-a" "679(3)" .subjectTo && edgeExists rules "CC-679-1-c" "679(3)" .subjectTo && '
     'edgeExists rules "CC-679-1-b" "679(4)" .subjectTo && '
     'rule_CC_679_3.conditions.length == 4 && rule_CC_679_4.conditions.length == 4 && '
     '[rule_CC_679_3, rule_CC_679_4].all (fun r => '
     'r.conditions.contains "the appellant establishes that the appellant will surrender into custody in accordance with the terms of the order" && '
     'r.conditions.contains "the appellant establishes that the appellant\'s detention is not necessary in the public interest")) = true'),
    # G2: the release order and the custodian's duty.
    ("golden_679_release_order_duties",
     '(rule_CC_679_5.kind == .duty && rule_CC_679_5_1.kind == .duty && '
     'rule_CC_679_5.conditions.length == 1 && '
     'rule_CC_679_5_1.actor == "the person having the custody of the appellant") = true'),
    # G3: borrowed machinery as application gates with edges; "as though" deemings.
    ("golden_679_borrowed_machinery",
     '([rule_CC_679_6, rule_CC_679_7, rule_CC_679_7_1, rule_CC_679_8].all (·.kind == .applicationGate) && '
     '["495.1", "512.3", "524"].all (fun t => edgeExists rules "CC-679-6" t .subjectTo) && '
     'rule_CC_679_7.overrides.any (·.kind == .deeming) && rule_CC_679_7_1.overrides.any (·.kind == .deeming) && '
     'edgeExists rules "CC-679-7.1" "515" .subjectTo && edgeExists rules "CC-679-7.1" "522" .subjectTo && '
     'edgeExists rules "CC-679-7.1-JUDGE" "679(7.1)" .exception && rule_CC_679_7_1_JUDGE.kind == .power && '
     'edgeExists rules "CC-679-8" "679" .subjectTo) = true'),
    # G4: review of release decisions.
    ("golden_680_review",
     '([rule_CC_680_1_a, rule_CC_680_1_b, rule_CC_680_2].all (·.kind == .power) && '
     'rule_CC_680_1_a.conditions.contains "the court of appeal does not confirm the decision" && '
     'rule_CC_680_1_b.conditions.contains "the court of appeal does not confirm the decision" && '
     'rule_CC_680_3.kind == .definition && rule_CC_680_3.overrides.any (·.kind == .deeming)) = true'),
    # G5: the record.
    ("golden_682_record",
     '(rule_CC_682_1.kind == .duty && rule_CC_682_2.kind == .duty && rule_CC_682_2_d.kind == .duty && '
     'rule_CC_682_2_d.conditions.contains "a ground for the appeal is based on either of the addresses" && '
     '!(rule_CC_682_2.conditions.contains "a ground for the appeal is based on either of the addresses") && '
     'rule_CC_682_2_DISPENSE.kind == .power && rule_CC_682_4.kind == .permission && rule_CC_682_5.kind == .permission) = true'),
    # G6: the s. 683(1) chapeau on every paragraph; costs barred; (5) to (7).
    ("golden_683_powers_and_chapeau",
     '([rule_CC_683_1_a, rule_CC_683_1_b_i, rule_CC_683_1_b_ii, rule_CC_683_1_c, rule_CC_683_1_d, '
     'rule_CC_683_1_e, rule_CC_683_1_f, rule_CC_683_1_g].all (fun r => r.kind == .power && '
     'r.conditions.contains "the proceedings are for the purposes of an appeal under Part XXI" && '
     'r.conditions.contains "the court of appeal considers it in the interests of justice") && '
     'rule_CC_683_3_COSTS.kind == .prohibition && rule_CC_683_3_CIVIL.kind == .power && rule_CC_683_3_PROCESS.kind == .power && '
     '[rule_CC_683_3_CIVIL, rule_CC_683_3_PROCESS].all (·.overrides.isEmpty) && '
     'rule_CC_683_3_CIVIL.conditions.contains "the proceeding is governed by s. 683(3) under the applicable appeal route" && '
     'rule_CC_683_3_CIVIL.conditions.contains "the powers may be exercised by the court on appeals in civil matters" && '
     '!(rule_CC_683_3_CIVIL.conditions.contains "the process is necessary to enforce the orders or sentences of the court") && '
     'rule_CC_683_3_PROCESS.conditions == ["the process is necessary to enforce the orders or sentences of the court", "the proceeding is governed by s. 683(3) under the applicable appeal route"] && '
     'rule_CC_683_5.kind == .power && rule_CC_683_5_1.kind == .power && rule_CC_683_7.kind == .duty) = true'),
    # G7: counsel.
    ("golden_684_counsel",
     '(rule_CC_684_1.kind == .power && rule_CC_684_1.conditions.length == 3 && '
     'rule_CC_684_2.kind == .duty && rule_CC_684_3_a.kind == .permission && rule_CC_684_3_b.kind == .power) = true'),
    # G8: summary determination, four rules.
    ("golden_685_summary_determination",
     '([rule_CC_685_1_REFER, rule_CC_685_1_DISMISS, rule_CC_685_2_REFER, rule_CC_685_2_DISMISS].all (·.kind == .power) && '
     '(rules.filter (fun r => r.sectionLabel == "685")).length == 4 && '
     'rule_CC_685_1_REFER.actor == "the registrar" && rule_CC_685_2_REFER.actor == "the registrar" && '
     'rule_CC_685_1_REFER.conditions.contains "the appeal is against a conviction (the French text; the English is not so limited)" && '
     '!(rule_CC_685_2_REFER.conditions.contains "the appeal is against a conviction (the French text; the English is not so limited)")) = true'),
    # No amounts and no formulas anywhere in the block; s. 681 (repealed) has no rule.
    ("golden_no_amounts_no_formulas",
     '(rules.all (fun r => r.formula.isNone && r.amounts.isEmpty) && '
     '!(rules.any (fun r => r.sectionLabel == "681"))) = true'),
    # W1: conviction appeal, release, then review and substitution.
    ("fact_w1_release_then_review",
     '(rule_CC_679_2.kind == .duty && edgeExists rules "CC-679-1-a" "679(3)" .subjectTo && '
     'rule_CC_679_5.kind == .duty && rule_CC_679_5_1.kind == .duty && rule_CC_680_1_b.kind == .power && '
     'rule_CC_680_3.overrides.any (·.kind == .deeming)) = true'),
    # W2: sentence appeal, suspension of a fine and a probation order, release order, no costs.
    ("fact_w2_suspension_pending_sentence_appeal",
     '(rule_CC_683_5.kind == .power && rule_CC_683_5.conditions.length == 2 && rule_CC_683_5_1.kind == .power && '
     'rule_CC_683_5_1.conditions.contains "the court or judge is about to make an order under s. 683(5)(e) or (f)" && '
     'rule_CC_683_7.kind == .duty && rule_CC_683_3_COSTS.kind == .prohibition) = true'),
]

EVALUATOR = """/-! ## Golden cases and worked fact patterns (kernel-checked by decide) -/
"""


# Numbers the statute spells out in words, for the amounts check.
NUMBER_WORDS = {1: "one", 2: "two", 5: "five", 8: "eight", 10: "ten", 14: "fourteen"}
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


def render(rules, labels, definition_ids, path, ext=None):
    ext = ext or {}
    lines = []
    lines.append(
        "-- Generated by tools/rules_cc-appeals-indictable-procedure.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Criminal Code (C-46): rules block cc-appeals-indictable-procedure "
        "(Part XXI, ss. 679 to 685)."
    )
    lines.append("import CaLaw.Rules")
    for mod in sorted({binding.rsplit(".", 1)[0] for bindings in ext.values() for binding in bindings.values()}):
        lines.append(f"import {mod}")
    lines.append("")
    lines.append("set_option maxRecDepth 16384")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.CcAppealsIndictableProcedure")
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
        f"[{', '.join([binding + '.id' for bindings in ext.values() for binding in bindings.values()] + [lean_str(x) for x in definition_ids])}]"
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
    lines.append("end CaLaw.Rules.CcAppealsIndictableProcedure")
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
    ext = globals().get("EXTERNAL_DEFINITIONS", {})
    for block, bindings in ext.items():
        # Each borrowed definition must be a landed definition rule of the
        # named block; the slice imports that block's module and lists the
        # binding's id, so the kernel checks the link too.
        with open(os.path.join(ROOT, "results", f"{block}-rules.json"), encoding="utf-8") as fh:
            landed = json.load(fh)
        present = {x["id"] for x in landed if x["kind"] == "definition"}
        missing = sorted(set(bindings) - present)
        if missing:
            failures.append(f"{block}: missing definitions {missing}")
    link_ids = definition_ids + [i for bindings in ext.values() for i in bindings]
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
            if link not in link_ids:
                failures.append(
                    f"{r['id']}: defLink {link} is not an encoded "
                    f"definition rule (in-block or listed in EXTERNAL_DEFINITIONS)"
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
            elif unit in ("times", "years", "preceding years", "number", "months", "week", "hours", "year"):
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
    render(rules, labels, definition_ids, SLICE, ext)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(
        1 for r in rules for o in r["overrides"] if o["targetEncoded"]
    )
    unencoded_edges = total_edges - encoded_edges
    print(
        f"{CHAPTER} cc-appeals-indictable-procedure: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, "
        f"{unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"{sum(1 for r in rules if r['formula'] is not None)} typed formulas, "
        f"rendered CcAppealsIndictableProcedure.lean"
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
