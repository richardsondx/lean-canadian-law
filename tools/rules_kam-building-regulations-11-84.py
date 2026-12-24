#!/usr/bin/env python3
"""Generate the City of Kamloops Building Regulation Bylaw No. 11-84 rule slice.

Second municipal source in the generator pattern, after kam-trees-50-1. The
source is the City's consolidation PDF, not Justice Canada XML, so the
structural layer is the bylaw's own section list, parsed from the pinned
PDF's text layer (pdftotext -layout).

The bylaw has 34 Parts. This slice encodes the part centred on the task
brief, the bylaw's relationship to the Building Code: Parts 1, 3 and 4
(title, severability, interpretation and the definitions the slice uses),
5 (purpose), 6 (scope, exemptions, existing buildings), 7 (prohibitions),
8 (Building Official powers), 9 (owner's responsibilities), 12 (conditions
of permit), sections 13.1 and 13.3 (the permit requirement and separate
permits), 32 (offences), 33 (unsafe conditions) and 34 (in force). The
other Parts are indexed as context in contributions/kam-building-
regulations-11-84/text.md and are not encoded.
"""
# Drafter: Anthropic Claude (claude-opus-5-5), rule drafter, 2026-12-23.
# Reader: two independent second readings, 2026-12-23 (GPT-6.3 Astra, 57
#   findings; Claude Opus 5.5 in a separate run, 17 findings). The drafter
#   actioned both, and both readers' re-judgements; no human review has been
#   done. Adjudicator: Layer 6 adjudication of the twelve open contestable
#   points by a third model family (Gemini Helium, via Antigravity): C3, C5,
#   C6, C7, C16, C17 and C19 settled and encoded here; C4, C8, C12, C14 and
#   C18 left open and marked on their rules. The points are listed as C1-C19
#   in contributions/kam-building-regulations-11-84/rules.md.
# Source: City of Kamloops, "Consolidated Bylaw No. 11-84" (Building
#   Regulation Bylaw No. 11-84, 2025, consolidated with Bylaw 44-13), fetched
#   2026-12-23 from https://kamloops.civicweb.net/document/204248/ ;
#   PDF ModDate 2025-12-01; SHA-256 below. The City states the consolidation
#   "is not a legal document"; the original bylaws were not consulted.
# Not registered in docs/rules-blocks.json: no central claim exists for this
#   block yet. Proposed in docs/proposals/kamloops-municipal-rules.md; the
#   review layers are in contributions/kam-building-regulations-11-84/.
import hashlib, json, os, re, subprocess, sys, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_URL = 'https://kamloops.civicweb.net/document/204248/'
PDF = os.path.join(ROOT, 'src-data/kamloops/11-84.pdf')
TXT = os.path.join(ROOT, 'src-data/kamloops/11-84.txt')
PDF_SHA256 = '2254e86c19db525878743907a6f38e4981cb6a65c4521dbb561b06ff89c5bb35'
SLICE = os.path.join(ROOT, 'CaLaw/Rules/KamBuilding1184.lean')
OUT = os.path.join(ROOT, 'results/kam-building-regulations-11-84-rules.json')
BLOCK = 'kam-building-regulations-11-84'
NS = 'CaLaw.Rules.KamBuilding1184'
KINDS = {'duty', 'prohibition', 'permission', 'power', 'definition', 'exemption',
         'penalty', 'applicationGate', 'saving'}
OKINDS = {'subjectTo', 'notwithstanding', 'forGreaterCertainty', 'exception', 'deeming'}

# The encoded Parts, plus the two Part 13 sections the slice takes. Every
# source section with one of these labels must carry at least one rule.
SCOPE_PARTS = {'1', '3', '4', '5', '6', '7', '8', '9', '12', '32', '33', '34'}
SCOPE_EXTRA = {'13.1', '13.3'}
# Section 8.5 is a chapeau only ("A Building Official may:"); its operative
# text is in 8.5.1 and 8.5.2, parsed as their own labels.
CHAPEAU_ONLY = {'8.5'}


def R(i, p, k, a, s, q, c=(), o=(), d=()):
    return {'id': i, 'provision': p, 'section': re.split(r'\(', p)[0], 'kind': k,
            'actor': a, 'statement': s, 'conditions': list(c),
            'overrides': [{'kind': x, 'target': y, 'targetEncoded': False, 'words': w, 'note': n}
                          for x, y, w, n in o],
            'quote': q, 'formula': None, 'amounts': [], 'defLinks': list(d)}


def D(slug, s, q, d=(), o=()):
    return R(f'K1184-4.6-{slug}', '4.6', 'definition', 'the bylaw', s, q,
             c=('Displaces the common meaning of the word or phrase to the extent the definition changes, modifies or expands it (section 4.6 opening words).',),
             o=o, d=d)


# Short names for definition rule ids.
BC, BCS, AS = 'K1184-4.2-a', 'K1184-4.2-b', 'K1184-4.5-a'
(ACC, ADD, AGT, ALT, BLDG, BO, COU, CITY, CON, CRANE, EXIST, EXPIRE, FND, HOT, IMC, MH, MOD,
 OSS, OWNER, PERMIT, POOL, PROJ, RW, STEP, RACK, STRUCT, TEMP, WORK) = (
    'K1184-4.6-' + x for x in (
        'ACCEPTED', 'ADDITION', 'AGENT', 'ALTERATION', 'BUILDING', 'BUILDING-OFFICIAL',
        'CHANGE-OF-USE', 'CITY', 'CONSTRUCTION', 'CRANE', 'EXISTING', 'EXPIRE', 'FOUNDATION',
        'HOT-TUB', 'INTER-MODAL-CONTAINERS', 'MANUFACTURED-HOME', 'MODULAR-HOME', 'ON-SITE-SERVICES',
        'OWNER', 'PERMIT', 'POOL', 'PROJECT', 'RETAINING-WALL', 'STEP-CODE', 'STORAGE-RACKING',
        'STRUCTURE', 'TEMPORARY-BUILDING', 'WORK'))

# Section 4.5(b) adopts 28 Building Code terms. Each gets its own definition
# rule (rule shape: one rule per term); rules link the term they use.
CT_TERMS = ['accessible', 'assembly occupancy', 'building area', 'building height',
            'business and personal services occupancy', 'care occupancy', 'Constructor',
            'Coordinating Registered Professional', 'designer', 'detention occupancy', 'excavation',
            'field review', 'firewall', 'first storey', 'grade', 'high hazard industrial occupancy',
            'industrial occupancy', 'low hazard industrial occupancy', 'major occupancy',
            'medium hazard industrial occupancy', 'mercantile occupancy', 'occupancy',
            'post-disaster occupancy', 'private sewage disposal system', 'registered professional',
            'residential occupancy', 'treatment occupancy', 'unsafe condition']
CTT = {t: 'K1184-4.5-b-' + t.upper().replace(' ', '-') for t in CT_TERMS}
OCC, UNSAFE, CTOR, DESIGNER, GRADE, BHT, FREV, REGPRO, CRP, EXCAV = (
    CTT['occupancy'], CTT['unsafe condition'], CTT['Constructor'], CTT['designer'], CTT['grade'],
    CTT['building height'], CTT['field review'], CTT['registered professional'],
    CTT['Coordinating Registered Professional'], CTT['excavation'])

# Section 6.4 says "This bylaw does not apply to" the listed things. The edges
# record the literal reach ("this bylaw") and name the encoded permit
# requirements, the occupancy gates and the conformity prohibition, the
# provisions a reader combines with an exemption first.
EX64 = 'This bylaw does not apply to'
EX64_TARGETS = ('7.1(a)', '7.1(b)', '7.9', '9.1', '12.1', '13.1', '7.2(a)', '9.14')
EX64_NOTE = ('Whole-bylaw exemption for the listed thing. The first edge records the literal reach; the '
             'others name every encoded permit requirement (7.1(b), 7.9, 9.1, 12.1, 13.1), the occupancy '
             'gates (7.2(a), 9.14) and the conformity prohibition (7.1(a)). The exemption reaches every other '
             'provision of the bylaw too; the named edges are the ones a reader combines with it first. It is '
             'from this bylaw only: it does not say that the Building Code itself does not apply, and section '
             '4.3 keeps other enactments in force. Part 24 (24.1, not encoded) is expressly without limiting 6.4.')


def ex64(first=False):
    return ((('exception', 'this bylaw', EX64, EX64_NOTE if first else ''),) +
            tuple(('exception', t, EX64, '') for t in EX64_TARGETS))


C3_NOTE = ('Section 4.5\'s express adoption-date anchor is specific and displaces the general successor-section '
           'rule in 4.2(b) for the 29 citations 4.5 makes: each meaning is read at the cited section of the '
           'edition current at adoption (C3, settled by the Layer 6 adjudication: Reading A). The same edge is '
           'on each 4.5(b) term rule.')
SUBJ87 = 'Subject to applicable enactments, a Building Official may, by notice in writing'
OWN88 = ('Section 8.8 extends "owner" in section 8.7 to the owner\'s agent or constructor.')
WL911 = 'Without limiting Sections 13.38 to 13.44 of this bylaw'

DATA = [
    # Part 1 - Title. The repeal in 1.2 is carried as kind definition by
    # convention (the rule shape has no repeal kind).
    R('K1184-1.1', '1.1', 'permission', 'any person',
      'This bylaw may be cited as "Building Regulation Bylaw No. 11-84, 2025". The task proposal calls it the "Building Regulations Bylaw"; the bylaw\'s own title is singular.',
      'This bylaw may be cited as "Building Regulation Bylaw No. 11-84, 2025".'),
    R('K1184-1.2', '1.2', 'definition', 'the bylaw',
      'The City\'s Building Regulations By-law No. 11-80, 2006, and all its amendments are repealed. The bylaw has no transitional rule for permits or applications made under the repealed bylaw.',
      'City of Kamloops Building Regulations By-law No. 11-80, 2006, and all amendments thereto are hereby repealed.'),
    # Part 2 (table of contents) is not encoded: it neither imposes, permits nor changes anything.
    # Part 3 - Severability
    R('K1184-3.1', '3.1', 'saving', 'the bylaw',
      'If a court of competent jurisdiction declares any part of the bylaw invalid, the rest of the bylaw remains valid.',
      'the decision will not affect the validity of the remaining portions of this bylaw',
      c=('A court of competent jurisdiction has declared a section, subsection, paragraph, subparagraph or phrase of this bylaw invalid.',),
      o=(('exception', 'the remaining portions of this bylaw',
          'the decision will not affect the validity of the remaining portions of this bylaw',
          'Severability: the saving preserves the validity of the provisions not declared invalid.'),)),
    # Part 4 - Interpretation
    R('K1184-4.1', '4.1', 'definition', 'the bylaw',
      'A reference to this bylaw, in this or another City bylaw, is a reference to this bylaw as amended to the date of the reference.',
      'is a reference to this bylaw as amended to the date of the reference'),
    R(BC, '4.2(a)', 'definition', 'the bylaw',
      'A reference to the Building Code is a reference to the edition current on the date of application for the Building Permit. Marked gap: the bylaw does not define "Building Code" or name the instrument (marked gap C1); it names the British Columbia Building Code only twice, in the Step Code definition and in section 21.3 (outside this slice). The bylaw also does not say which edition applies where no Building Permit application is made, such as Work done without one, or a Permit of another kind, and gives no other date to use (marked gap C2).',
      'the Building Code is a reference to the current edition as of the date of application for the Building Permit',
      c=('The date that fixes the edition is the date of application for the Building Permit.',)),
    R(BCS, '4.2(b)', 'definition', 'the bylaw',
      'A reference to a section of the Building Code is a reference to the applicable successor sections, as the code or section is amended or re-enacted from time to time.',
      'a section of the Building Code is a reference to the applicable successor',
      d=(BC,)),
    R('K1184-4.3', '4.3', 'saving', 'the bylaw',
      'Where a provincial act or regulation or another City bylaw may apply to a matter this bylaw covers, complying with this bylaw does not relieve the Owner or their Agent from complying with that other enactment.',
      'compliance with this bylaw shall not relieve the Owner or their Agent from complying with provisions of such other act, regulation or bylaw',
      c=('A provincial act or regulation, or another City bylaw, may apply to a matter this bylaw covers.',),
      o=(('exception', 'provisions of such other act, regulation or bylaw',
          'compliance with this bylaw shall not relieve the Owner or their Agent from complying with provisions of such other act, regulation or bylaw',
          'Saving: preserves the Owner\'s and Agent\'s obligations under other enactments, including the provincial Building Code regime.'),),
      d=(OWNER, AGT)),
    R('K1184-4.4', '4.4', 'definition', 'the bylaw',
      'A word or phrase this Part does not define has the meaning commonly assigned to it in context, considering its specialized use in the trades and professions concerned.',
      'have the meanings commonly assigned to them in the context in which they are used in this bylaw',
      c=('The word or phrase is not defined in Part 4.',)),
    R(AS, '4.5(a)', 'definition', 'the bylaw',
      '"Alternative solutions" has the meaning set out in the Building Code at Section 1.2.1.1, as the code stood on the date the bylaw was adopted (March 4, 2025, per the signing block). Section 4.5 fixes the edition of meaning at adoption, and its express adoption-date anchor displaces the successor-section rule in 4.2(b) for this citation: the meaning is read at Section 1.2.1.1 of the adoption-date edition, not at a successor section (C3, settled by the Layer 6 adjudication: Reading A). Section 4.2(b) keeps its full effect for the bylaw\'s other Building Code section references. Whether the code states this meaning at the cited provision was not checked against the code.',
      'Section 1.2.1.1: alternative solutions',
      c=('The meaning is the one set out in the Building Code as it stood on the date this bylaw was adopted.',
         'The meaning is read at the cited section of that edition; 4.2(b) does not carry the citation to a successor section (C3, settled by the Layer 6 adjudication).'),
      o=(('exception', '4.2(b)', 'as of the date of the adoption of this bylaw', C3_NOTE),),
      d=(BC, BCS)),
] + [
    R(CTT[t], '4.5(b)', 'definition', 'the bylaw',
      f'"{t}" has the meaning set out in the Building Code at Section 1.4.1.2, as the code stood on the date the bylaw was adopted (March 4, 2025). Section 4.5(b) adopts 28 terms this way; each has its own rule. Section 4.5 fixes the edition of meaning at adoption, and its express anchor displaces the successor-section rule in 4.2(b) for this citation, so the meaning is read at Section 1.4.1.2 of the adoption-date edition (C3, settled by the Layer 6 adjudication: Reading A). The code\'s definition is not encoded here.',
      t, c=('The meaning is the one set out in the Building Code as it stood on the date this bylaw was adopted.',
            'The meaning is read at the cited section of that edition; 4.2(b) does not carry the citation to a successor section (C3, settled by the Layer 6 adjudication).'),
      o=(('exception', '4.2(b)', 'as of the date of the adoption of this bylaw', ''),),
      d=(BC, BCS))
    for t in CT_TERMS
] + [
    R('K1184-4.6', '4.6', 'definition', 'the bylaw',
      'Words and phrases have their common meaning, except where the definitions in section 4.6 change, modify or expand it.',
      'all words or phrases shall have their common meaning except where changed, modified, or expanded by the definitions set forth in this section'),
    # Section 4.6 definitions the slice uses. The others are indexed in text.md.
    D('ACCEPTED', 'Accepted means, for the Building Official\'s functions, reviewed by the Building Official under the applicable provisions of the Building Code and this bylaw.',
      'means, in respect of the functions of the Building Official, reviewed by the Building Official under the applicable provisions of the Building Code and this bylaw.', d=(BO, BC)),
    D('ADDITION', 'Addition means an Alteration that increases a Building\'s total aggregate floor area or its building height in storeys. It includes two or more separate buildings with openings between them for intercommunication, and any addition to a plumbing system by adding new plumbing fixtures, plumbing systems or piping systems.',
      'means an Alteration to any Building which will increase the total aggregate floor area or the building height (in storeys)', d=(ALT, BLDG, BHT)),
    D('AGENT', 'Agent includes a firm, corporation or other person representing the Owner by written designation or contract, and a hired tradesperson or Constructor who may be granted a Permit for Work within the limits of their licence.',
      'includes a firm, corporation, or other person representing the Owner by written designation or contract', d=(OWNER, PERMIT, WORK, CTOR)),
    D('ALTERATION', 'Alteration means a change, repair or modification of the Construction, arrangement or use of a Building or Structure, or of an occupancy the bylaw regulates, and any change, repair, relocation, removal or modification of plumbing On-site Services, plumbing systems or piping systems.',
      'means a change, repair or modification of the Construction or arrangement of or use of any Building or Structure', d=(CON, BLDG, STRUCT, OSS, OCC)),
    D('BUILDING', 'Building means any Construction used or intended for supporting or sheltering any use or occupancy, including a Mobile Home ("Mobile Home" is not defined).',
      'means any Construction used or intended for supporting or sheltering any use or occupancy, including a Mobile Home.', d=(CON, OCC)),
    D('BUILDING-OFFICIAL', 'Building Official means the person the City designates or appoints to that position, and the assistants that person designates from time to time.',
      'means the person designated in or appointed to that position by the City', d=(CITY,)),
    D('CHANGE-OF-USE', 'Change of Use or Occupancy means changing the use of a Building, or part of one, to another use, even if no Construction or Alteration is anticipated.',
      'means changing the use of a Building, or portion of a building, to an alternative use, even if no Construction or Alterations are anticipated.', d=(BLDG, CON, ALT)),
    D('CITY', 'City means the City of Kamloops.', '"City" means the City of Kamloops.'),
    D('CONSTRUCTION', 'Construct or Construction includes to build, erect, install, repair, alter, add, enlarge, move, locate, relocate, reconstruct, demolish, remove, excavate or shore.',
      'includes to build, erect, install, repair, alter, add, enlarge, move, locate, relocate, reconstruct, demolish, remove, excavate, or shore.'),
    D('CRANE', 'Crane means a freestanding or self-erecting machine for raising, shifting and lowering heavy weights by a projecting swinging arm, or with the hoisting apparatus on an overhead track.',
      'means a machine (either freestanding or self-erecting) for raising, shifting, and lowering heavy weights'),
    D('EXISTING', 'Existing, for a Building, means the part of the building constructed before a Permit application required under this bylaw is submitted.',
      'means the portion of a building constructed prior to the submission of a Permit application required under this bylaw.', d=(BLDG, PERMIT)),
    D('EXPIRE', 'Expire means a condition of Permit issuance under which the Owner\'s rights under the Permit end, typically through the passage of time.',
      'means a condition of Permit issuance where the rights of the Owner under that Permit are terminated', d=(PERMIT, OWNER)),
    D('FOUNDATION', 'Foundation means a system or arrangement of foundation units that transfers a Building\'s loads directly to supporting soil or rock, including the parts of the exterior walls below the finished grade immediately next to the Building.',
      'means a system or arrangement of foundation units through which the loads from a Building are transferred directly to supporting soil or rock', d=(BLDG, GRADE)),
    D('HOT-TUB', 'Hot Tub means a Structure or Constructed depression used or intended for swimming, bathing or wading, designed to contain water and deeper than 600 mm at any point. The definition ends by including an in-ground Pool and Hot Tub up to a maximum area of 7.5 m2: the area limit sits in that closing inclusion, and the definition names Hot Tub inside itself. The Pool definition in turn includes Hot Tub, so the two definitions refer to each other.',
      'including an in-ground Pool and Hot Tub to a maximum area of 7.5 m2', d=(STRUCT, CON, POOL)),
    D('INTER-MODAL-CONTAINERS', 'Inter-modal Containers means a large metal box in the shape of a rectangular parallelepiped, designed and used to transport goods from one port to another by road, rail, sea or air (freight shipping). One used for storage is treated as a Structure.',
      'except when used for storage it is considered a Structure, as defined by this bylaw.', d=(STRUCT,),
      o=(('deeming', 'an Inter-modal Container used for storage', 'except when used for storage it is considered a Structure',
          'Deeming: a container used for storage is treated as a Structure, and so falls within the rules that reach Structures.'),)),
    D('MANUFACTURED-HOME', 'Manufactured Home means a factory-built home built to CSA-Z240MH Series-16 or a preceding or replacement standard, also known as a prefabricated home. The Modular Home definition uses the same alias; the two definitions name different standards.',
      'means a factory-built home constructed to the requirements of the CSA-Z240MH Series-16 or any preceding or replacement standard'),
    D('MODULAR-HOME', 'Modular Home means a home conforming to CSA A277 (certification of prefabricated buildings, modules and panels) or a preceding or replacement standard for certified factory-built homes, also known as a prefabricated home. The Manufactured Home definition uses the same alias; the two definitions name different standards.',
      'or any preceding or replacement standard for certified factory-built homes'),
    D('ON-SITE-SERVICES', 'On-site Services means the utilities and features that service a Project within its own property, including water service piping and distribution, storm and sanitary sewer collection, access roads, natural gas, electric and communication cables.',
      'means utilities and features, which provide for servicing a Project within the property on which it is located', d=(PROJ,)),
    D('OWNER', 'Owner means the registered owner of an estate in fee simple, or an Agent authorized by the Owner in writing in the prescribed form; and, where the context or circumstances require, a tenant for life under a registered life estate, a registered holder of an agreement for sale, a holder or occupier of land held in the manner the Community Charter provides, or a lessee with authority to build.',
      'means the registered Owner of an estate in fee simple of land, or an Agent duly authorized by the Owner in writing in the prescribed form', d=(AGT,)),
    D('PERMIT', 'Permit means written permission or authorization by the Building Official to perform Work the bylaw regulates, and, for an occupancy inspection notice, to occupy a Building or part of one.',
      'means permission or authorization in writing by the Building Official to perform Work regulated by this bylaw', d=(BO, WORK, BLDG)),
    D('POOL', 'Pool means a Structure or Constructed depression used or intended for swimming, bathing, wading or diving, designed to contain water and deeper than 600 mm at any point, including an in-ground Pool and Hot Tub.',
      'means a Structure or Constructed depression used or intended to be used for swimming, bathing, wading, or diving', d=(STRUCT, CON, HOT)),
    D('PROJECT', 'Project means any Construction operation.', '"Project" means any Construction operation.', d=(CON,)),
    D('RETAINING-WALL', 'Retaining Wall means any Structure, other than a Building, that holds or retains soil or other earth material behind it.',
      'means any Structure other than a Building that holds or retains soil or other earth material behind it.', d=(STRUCT, BLDG)),
    D('STEP-CODE', 'Step Code means the BC Energy Step Code as referenced in British Columbia Building Code Section 9.36.6, as amended from time to time. With section 21.3 (outside this slice), it is one of only two places the bylaw names the British Columbia Building Code (generator check).',
      'means the BC Energy Step Code as referenced in the British Columbia Building Code Section 9.36.6 as amended from time to time.'),
    D('STORAGE-RACKING', 'Storage Racking means free-standing, floor-mounted storage racks holding materials typically loaded by forklift, with or without pallets.',
      'means free-standing, floor-mounted, storage racks containing materials typically loaded by forklift, with or without pallets.'),
    D('STRUCTURE', 'Structure means Construction or part of it, of any kind, fixed to, supported by or sunk into land, airspace or water, including Foundations or framework for exterior signs, equipment and machinery, interior storage racking over 2.6 m high, tents, Retaining Walls, Inter-modal Containers and Pool fences, but excluding paving, fences and landscaping. Marked gap: the racking item is in lower case, and the bylaw is not consistent in capitalizing this term (Part 24 uses both cases for the same racking system, lines 2840, 2844 and 2870). Whether the item carries the Storage Racking definition (free-standing, floor-mounted, forklift-loaded) or the common meaning of storage racking is not settled by the text; the link to Storage Racking is recorded and no reading is chosen.',
      'but specifically excludes paving, fences and landscaping.', d=(CON, FND, RW, IMC, POOL, RACK)),
    D('TEMPORARY-BUILDING', 'Temporary Building includes a temporary sales office, a Construction office, or a Structure in which tools are stored during Construction of a Building or other Structure.',
      'includes any temporary sales office, Construction office or a Structure in which tools are stored during Construction of a Building or other Structure.', d=(CON, STRUCT, BLDG)),
    D('WORK', 'Work means the same as Construct or Construction.',
      'means the same as Construct or Construction as defined in this bylaw.', d=(CON,)),
    # Part 5 - Purpose
    R('K1184-5.1', '5.1', 'definition', 'the bylaw',
      'Despite any other provision, the bylaw must be interpreted in accordance with Part 5.',
      'Despite any other provisions in this bylaw, this bylaw must be interpreted in accordance with this part.',
      o=(('notwithstanding', 'any other provisions in this bylaw', 'Despite any other provisions in this bylaw',
          'Part 5 governs the interpretation of every other provision.'),)),
    R('K1184-5.2', '5.2', 'definition', 'the bylaw',
      'Every Permit issued under the bylaw is issued expressly subject to Part 5.',
      'Every Permit issued under this bylaw is issued expressly subject to the provisions of this part.',
      o=(('subjectTo', '5.1', 'is issued expressly subject to the provisions of this part',
          'Every Permit carries Part 5: the interpretation rule (5.1) and the purpose limits. The one phrase carries an edge to each other Part 5 provision.'),
         ('subjectTo', '5.3', 'is issued expressly subject to the provisions of this part', ''),
         *[('subjectTo', f'5.4({x})', 'is issued expressly subject to the provisions of this part', '') for x in 'abcde']),
      d=(PERMIT,)),
    R('K1184-5.3', '5.3', 'definition', 'the bylaw',
      'The bylaw is enacted to regulate, prohibit and impose requirements for Construction in the City in the public interest.',
      'This bylaw is enacted to regulate, prohibit, and impose requirements in regard to Construction in the City in the public interest.',
      d=(CON, CITY)),
] + [
    R(f'K1184-5.4-{p}', f'5.4({p})', 'definition', 'the bylaw', s, q, d=dl)
    for p, s, q, dl in [
        ('a', 'The bylaw\'s purpose does not extend to protecting Owners, designers, Constructors or anyone else from economic loss.',
         'the protection of Owners, designers, Constructors, or any other persons from economic loss;', (OWNER, DESIGNER, CTOR)),
        ('b', 'The bylaw\'s purpose does not extend to the City or a Building Official taking on any responsibility for ensuring that an Owner, the Owner\'s Agents, or any employees, Constructors or designers the Owner retains, comply with the Building Code, the bylaw, or other applicable enactments, codes or standards.',
         'the assumption by the City or any Building Official of any responsibility for ensuring the compliance by any Owner', (CITY, BO, OWNER, AGT, CTOR, DESIGNER, BC)),
        ('c', 'The bylaw\'s purpose does not extend to giving anyone a warranty of design or workmanship for a Building or Structure for which a Building Permit or occupancy Permit is issued.',
         'providing any person with a warranty of design or workmanship with respect to any Building or Structure', (BLDG, STRUCT, PERMIT)),
        ('d', 'The bylaw\'s purpose does not extend to giving anyone a warranty or assurance that Construction under City Building Permits is free from defects, latent or otherwise.',
         'providing any person with a warranty or assurance that Construction undertaken under Building Permits issued by the City is free from latent, or any, defects', (CON, PERMIT, CITY)),
        ('e', 'The bylaw\'s purpose does not extend to protecting adjacent real property from incidental damage or nuisance.',
         'the protection of adjacent real property from incidental damage or nuisance.', ()),
    ]
] + [
    # Part 6 - Scope and exemptions
    R('K1184-6.1', '6.1', 'definition', 'the bylaw',
      'The bylaw applies to the geographical area of the City, and to land, the surface of water, air space, Buildings and Structures in the City.',
      'This bylaw applies to the geographical area of the City and to land, the surface of water, air space, Buildings, or Structures in the City.',
      d=(CITY, BLDG, STRUCT)),
    R('K1184-6.2', '6.2', 'definition', 'the bylaw',
      'The bylaw applies to the design, Construction and occupancy of new Buildings and Structures, and to the Alteration, reconstruction, demolition, removal, relocation, occupancy, or change of use or occupancy of existing buildings and Structures, including Farm Buildings, which it describes by reference to the National Farm Code. Marked gap: "Farm Buildings" and the National Farm Code are not defined or identified by edition. The farm-code reference only describes which farm buildings are in scope; it adds no standard for farm buildings, and the 7.1(a) conformity test is unchanged (C7, settled by the Layer 6 adjudication: Reading B). Marked gap: whether "existing" here carries the defined term Existing is not settled. The word is lower case, qualifies Structures as well as buildings, and is set against new Buildings or Structures, while Existing is defined only in respect of a Building, as the portion built before a Permit application. No reading is chosen.',
      'This bylaw applies to the design, Construction, and occupancy of new Buildings or Structures',
      d=(CON, BLDG, STRUCT, ALT, COU, OCC)),
    R('K1184-6.3', '6.3', 'definition', 'the bylaw',
      'The bylaw\'s measurements are metric. Bracketed imperial equivalents are for convenience only, do not form part of the bylaw, and yield to the metric figure in any conflict.',
      'Any ambiguity, conflict, or inconsistency between the metric measurements and the imperial measurements will be resolved by giving precedence to the metric measurements.'),
] + [
    R(i, '6.4(' + p + ')', 'exemption', 'any person, as to the listed thing or activity (the bylaw does not apply to it)', s, q, c=cc,
      o=ex64(first=(p == 'a')) + extra, d=dl)
    for i, p, s, q, cc, extra, dl in [
        ('K1184-6.4-a', 'a', 'The bylaw does not apply to a fence, except as Part 19 provides (pool fences).',
         'a fence, except as set out in Part 19 of this bylaw;',
         ('The thing is a fence.', 'Part 19 (pool permits, not encoded here) still applies to the fence as it provides.'),
         (('exception', 'Part 19', 'except as set out in Part 19 of this bylaw',
           'Exception to the exemption: Part 19 reaches fences (pool fences). Part 19 is not encoded in this slice.'),), ()),
        ('K1184-6.4-b', 'b', 'The bylaw does not apply to an accessory building with a floor area under 10 m2 that has no electrical or plumbing facilities.',
         'an accessory building with a floor area of less than 10m2 and does not contain electrical or plumbing facilities;',
         ('The building is an accessory building.', 'Its floor area is less than 10 m2 (strict).', 'It contains no electrical or plumbing facilities.'), (), ()),
        ('K1184-6.4-c', 'c', 'The bylaw does not apply to a trellis or arbour.', 'a trellis or arbour;',
         ('The thing is a trellis or arbour.',), (), ()),
        ('K1184-6.4-d', 'd', 'The bylaw does not apply to a Retaining Wall supporting soil that is less than 1.2 m high; or is one of a sequence of Retaining Walls each less than 1.2 m high and spaced at more than two horizontal to one vertical; or, in the Building Official\'s opinion, does not constitute a potentially unsafe condition. Limb (iii) suffices on its own. A wall that is not one of a sequence may rely on limb (i). A wall that is one of a sequence must meet limb (ii) or (iii), and cannot rely on limb (i) alone, or limb (ii) would have no work to do and 20.3(b) (not encoded) on closely spaced sequences would be undercut (C6, settled by the Layer 6 adjudication: Reading B).',
         'a Retaining Wall supporting soil that is:',
         ('The thing is a Retaining Wall supporting soil.',
          'Limb (i): it is less than 1.2 m in height (strict).',
          'Limb (ii): it is one of a sequence of Retaining Walls, each less than 1.2 m in height and spaced greater than two horizontal to one vertical.',
          'Limb (iii): in the opinion of the Building Official it does not constitute a potentially unsafe condition.',
          'Limb (iii) suffices on its own. A wall not in a sequence may rely on limb (i). A wall in a sequence must meet limb (ii) or (iii) (C6, settled by the Layer 6 adjudication).'),
         (), (RW, BO, UNSAFE)),
        ('K1184-6.4-e', 'e', 'The bylaw does not apply to landscaping or other surfacing of land, except when it creates a public parking lot.',
         'landscaping or other surfacing of land, except when creating a public parking lot;',
         ('The Work is landscaping or other surfacing of land.', 'It does not create a public parking lot.'), (), ()),
        ('K1184-6.4-f', 'f', 'The bylaw does not apply to bridges, other than pedestrian and vehicular bridges attached to Buildings.',
         'bridges other than pedestrian and vehicular bridges attached to Buildings;',
         ('The thing is a bridge.', 'It is not a pedestrian or vehicular bridge attached to a Building.'), (), (BLDG,)),
        ('K1184-6.4-g', 'g', 'The bylaw does not apply to docks or wharves.', 'docks or wharves;',
         ('The thing is a dock or wharf.',), (), ()),
        ('K1184-6.4-h', 'h', 'The bylaw does not apply to a deck or patio less than 600 mm from the ground or finished grade, not attached to a Building, and with no walls or roof.',
         'decks or patios which are less than 600mm from the ground or finished grade',
         ('The thing is a deck or patio.', 'It is less than 600 mm from the ground or finished grade (strict).',
          'It is not attached to a Building.', 'It has no walls or roofs.'), (), (BLDG, GRADE)),
        ('K1184-6.4-i', 'i', 'The bylaw does not apply to Manufactured Homes and components complying with the CAN/CSA-Z240 MH Series standard. The exemption does not extend to on-site preparations (Foundations, anchorage), connection to services, or installation of appliances.',
         'Manufactured Homes and components complying with CAN/CSA-Z240 MH',
         ('The thing is a Manufactured Home or component complying with the CAN/CSA-Z240 MH Series standard.',
          'The Work is not on-site preparation (Foundations, anchorage), connection to services, or installation of appliances.'),
         (), (MH, FND)),
        ('K1184-6.4-j', 'j', 'The bylaw does not apply to repair and maintenance of lawfully conforming Structures, where the level of life safety and building performance is not decreased below the existing level.',
         'repair and maintenance of lawfully conforming Structures where the level of life safety and building performance shall not be decreased below a level that',
         ('The Work is repair and maintenance.', 'The Structure is lawfully conforming.',
          'The level of life safety and building performance is not decreased below the level that already exists.'),
         (), (STRUCT,)),
        ('K1184-6.4-k-1', 'k', 'The bylaw does not apply to cleaning or repairing mechanical heating and ventilation systems, other than commercial ventilation systems. Paragraph (k) has a second, unlabelled limb (K1184-6.4-k-2).',
         'the cleaning or repair of mechanical heating and ventilation systems other than commercial ventilation systems',
         ('The Work is cleaning or repair of a mechanical heating or ventilation system.', 'The system is not a commercial ventilation system.'), (), ()),
        ('K1184-6.4-k-2', 'k', 'The bylaw does not apply to clearing stoppages or repairing leaks in pipes, valves or fixtures, or replacing tubs, showers, toilets, lavatories or sinks, where the Work does not involve or require the rearrangement of valves, pipes, fixtures or hot water tanks. This is the second, unlabelled limb of paragraph (k). The no-rearrangement condition qualifies all three activities (clearing stoppages, repairing leaks and replacing fixtures), not only fixture replacement (C16, settled by the Layer 6 adjudication: Reading A). Hot water tanks appear only as a thing not to be rearranged; replacing a tank is not among the listed activities.',
         'the clearing of stoppages or the repairing of leaks in pipes, valves or fixtures',
         ('The Work is clearing a stoppage, repairing a leak in a pipe, valve or fixture, or replacing a tub, shower, toilet, lavatory or sink.',
          'The Work does not involve or require the rearrangement of valves, pipes or fixtures, or hot water tanks. This applies to all three activities (C16, settled by the Layer 6 adjudication).'), (), (WORK,)),
        ('K1184-6.4-l', 'l', 'The bylaw does not apply to a Storage Racking system less than 2.4 m high that is not machine loaded. The Structure definition lists interior storage racking over 2.6 m. Non-machine-loaded racking from 2.4 m to 2.6 m is in neither list, but it is not exempt: installing it is Construction, 9.1(c) requires a Permit for Alterations including racking, and Part 24 (24.1, not encoded) requires a Permit to install or use a storage racking system. The band is a drafting gap, not two readings (C15, closed).',
         'a Storage Racking system less than 2.4m in height that is not machine',
         ('The thing is a Storage Racking system.', 'It is less than 2.4 m in height (strict).', 'It is not machine loaded.'), (), (RACK,)),
    ]
] + [
    R('K1184-6.5', '6.5', 'exemption', 'the Owner of an Existing Building constructed before the bylaw\'s enactment',
      'Enacting the bylaw does not require an Existing Building constructed before its enactment to be reconstructed or altered, unless this or another bylaw, regulation or statute expressly provides so. The limit does not apply where the Building Code provides otherwise, or to the extent the building is under Construction or has no occupancy Permit. Contestable point (C4, left open by the Layer 6 adjudication): whether "enactment" means adoption (March 4, 2025) or the effective date (April 1, 2025). No reading is chosen; the date is a caller input.',
      'the enactment of this bylaw shall not be interpreted to require the building be reconstructed or altered',
      c=('The Existing Building was constructed before the enactment of this bylaw.',
         'To the extent the Existing Building is under Construction, or does not have an occupancy Permit, the limit does not apply.',
         'The Building Code does not provide otherwise.',
         'No provision of this or another bylaw, regulation or statute expressly requires the reconstruction or alteration.'),
      o=(('exception', 'the Building Code', 'Except as provided in the Building Code',
          'The existing-building limit yields to the Building Code\'s own provisions for existing buildings.'),
         ('exception', '6.7', 'unless it is expressly so provided by this or another bylaw, regulation, or statute',
          'Express provisions prevail over the limit. Within this slice, 6.7 and 6.8 expressly require the entire Building to be made to comply. Section 6.9 is not one: it governs how an Alteration the owner chooses to make must comply, and orders no work. No edge is drawn to 6.10: its printed sentence has no main clause and requires nothing, so it is not an express provision (C5, settled by the Layer 6 adjudication).'),
         ('exception', '6.8', 'unless it is expressly so provided by this or another bylaw, regulation, or statute', ''),
         ('exception', 'another bylaw, regulation, or statute', 'unless it is expressly so provided by this or another bylaw, regulation, or statute', '')),
      d=(EXIST, BLDG, CON, PERMIT, BC)),
    R('K1184-6.6', '6.6', 'definition', 'the bylaw',
      'The bylaw applies if all or part of an Existing Building is moved within or into the City, including relocation relative to parcel lines created by subdivision or consolidation.',
      'This bylaw applies if the whole or any part of an Existing Building is moved either within or into the City',
      c=('All or part of an Existing Building is moved within or into the City, including relative to parcel lines created by subdivision or consolidation.',),
      d=(EXIST, BLDG, CITY)),
    R('K1184-6.7', '6.7', 'duty', 'the Owner making an Alteration to an Existing Building (inferred; the section is passive)',
      'An Alteration to an Existing Building must comply with the bylaw and the Building Code, and the entire Building must be made to comply with them, but only to the extent necessary to address new health and safety issues the Alteration creates in the rest of the Building.',
      'the entire Building shall be made to comply with this bylaw and the Building Code, but only to the extent necessary to address any new health and safety issues in the remainder of the Building as a result of the Alteration.',
      c=('An Alteration is made to an Existing Building.',
         'The rest of the Building must be brought into compliance only to the extent necessary to address new health and safety issues resulting from the Alteration.'),
      d=(ALT, EXIST, BLDG, BC)),
    R('K1184-6.8', '6.8', 'duty', 'the Owner making an Addition to an Existing Building (inferred; the section is passive)',
      'Where an Alteration creates an Addition to an Existing Building, the Alteration or Addition must comply with the bylaw and the Building Code, and the entire Building must be made to comply with them, but only to the extent necessary to address new health and safety issues the Alteration or Addition introduces in the rest of the Building. Every Addition is an Alteration by definition, so 6.7 also applies.',
      'If an Alteration creates an Addition to an Existing Building, the Alteration or Addition shall comply with this bylaw and the Building Code',
      c=('An Alteration creates an Addition to an Existing Building.',
         'The rest of the Building must be brought into compliance only to the extent necessary to address new health and safety issues introduced as a result of the Alteration or Addition.'),
      d=(ALT, ADD, EXIST, BLDG, BC)),
    R('K1184-6.9', '6.9', 'duty', 'the Owner making the Alteration (inferred; the section is passive)',
      'An Alteration to an Existing Building, its plumbing system or its fire suppression system must comply with the bylaw and the building code. This section has no whole-building upgrade.',
      'If an Alteration is made to an Existing Building, its plumbing system or fire suppression system, the Alteration shall comply with this bylaw and the building code.',
      c=('An Alteration is made to an Existing Building, its plumbing system or its fire suppression system.',),
      d=(ALT, EXIST, BLDG, BC)),
    R('K1184-6.10', '6.10', 'definition', 'the bylaw',
      'Marked gap: the section, as printed in the consolidation, has no main clause. It names a building damaged by fire, decay, storm or otherwise to more than 75% of its assessed value upon its Foundations, and a condition that the whole building be made to comply with the Building Code in every respect, but does not say what may not be done unless that happens, or who bears it. As printed it requires nothing: a sentence without its main clause is not the express provision 6.5 needs, and cannot ground an offence under 32.1 (C5, settled by the Layer 6 adjudication: Reading B). Recorded as a fragment, kind definition by the descriptive convention used for 1.2: only the threshold is recorded, and no trigger, obligation or obligor is supplied. 6.5 has no edge to it. The original bylaw should be checked for an omitted clause.',
      'Where a building is damaged by fire, decay, storm, or otherwise to an extent greater than 75% of its assessed value upon its Foundations unless in every respect the whole of the building is made to comply with the Building Code.',
      c=('The building is damaged by fire, decay, storm or otherwise.',
         'The damage exceeds 75% of the building\'s assessed value upon its Foundations (strict).',
         'Marked gap: the operative consequence, and who bears it, are missing from the printed text; as printed, the section requires nothing (C5, settled by the Layer 6 adjudication).'),
      d=(FND, BC)),
    # Part 7 - Prohibitions
    R('K1184-7.1-a', '7.1(a)', 'prohibition', 'any person',
      'No person may commence or continue any Construction, Alteration, excavation, reconstruction, demolition, removal or relocation, or change the use or occupancy of a Building or Structure, including other Work related to Construction, except in conformity with the Building Code and this bylaw.',
      'except in conformity with the requirements of the Building Code and this bylaw; and',
      c=('The person commences or continues Construction, Alteration, excavation, reconstruction, demolition, removal or relocation, or changes the use or occupancy of a Building or Structure, or other Work related to Construction.',
         'The Work does not conform with the requirements of the Building Code and this bylaw. Paragraphs (a) and (b) are joined by "and": the Work is lawful only if both are met.'),
      d=(CON, ALT, BLDG, STRUCT, WORK, BC, OCC, EXCAV)),
    R('K1184-7.1-b', '7.1(b)', 'prohibition', 'any person',
      'No person may commence or continue any Construction, Alteration, excavation, reconstruction, demolition, removal or relocation, or change the use or occupancy of a Building or Structure, including other Work related to Construction, unless a Building Official has issued a valid Permit for the Work under this bylaw.',
      'unless a Building Official has issued a valid Permit for the Work under this bylaw.',
      c=('The person commences or continues Construction, Alteration, excavation, reconstruction, demolition, removal or relocation, or changes the use or occupancy of a Building or Structure, or other Work related to Construction.',
         'No Building Official has issued a valid Permit for the Work under this bylaw.'),
      d=(CON, ALT, BLDG, STRUCT, WORK, BO, PERMIT, OCC, EXCAV)),
    R('K1184-7.2-a', '7.2(a)', 'prohibition', 'any person',
      'No person may occupy, or permit the occupancy of, a Building or Structure or part of it unless a Building Official has issued a valid occupancy inspection notice.',
      'unless a valid occupancy inspection notice has been issued by a Building',
      c=('No valid occupancy inspection notice has been issued by a Building Official for the Building, Structure or part.',),
      d=(BLDG, STRUCT, BO, PERMIT, OCC)),
    R('K1184-7.2-b', '7.2(b)', 'prohibition', 'any person',
      'No person may occupy, or permit the occupancy of, a Building or Structure or part of it contrary to the terms of any Permit issued, or any notice given, by a Building Official.',
      'in contrary to the terms of any Permit issued or any notice given by a Building Official.',
      c=('The occupancy is contrary to the terms of a Permit issued, or a notice given, by a Building Official.',),
      d=(BLDG, STRUCT, BO, PERMIT, OCC)),
    R('K1184-7.3', '7.3', 'prohibition', 'any person',
      'No person may knowingly submit false or misleading information to a Building Official about a Permit application or Construction under the bylaw.',
      'A person shall not knowingly submit false or misleading information to a Building Official',
      c=('The person knows the information is false or misleading.', 'The information relates to a Permit application or Construction under this bylaw.'),
      d=(BO, PERMIT, CON)),
    R('K1184-7.4', '7.4', 'prohibition', 'any person',
      'Except in accordance with the bylaw, no person may erase, alter or modify plans and supporting documents filed for reference with the Building Official. Marked gap: the section ends with an including-clause about acceptance of revised plans or supporting documents after they have been accepted or a Permit has been issued, which does not fit as something a person may not do. Contestable point (C18, left open by the Layer 6 adjudication): Reading A, the clause extends the bar to changes made after acceptance or issuance; Reading B, the clause describes the lawful route (acceptance of revised plans) that the opening exception refers to. The adjudicator found the clause scrambled, so that neither reading fits as printed. No reading is chosen; the original bylaw should be checked.',
      'Except in accordance with this bylaw, a person shall not erase, alter, or modify plans and supporting documents filed for reference with the Building Official',
      c=('The change is not made in accordance with this bylaw.', 'Contestable point (C18, left open by the Layer 6 adjudication): the role of the closing clause on revised plans.'),
      d=(BO, PERMIT)),
    R('K1184-7.5', '7.5', 'prohibition', 'any person',
      'No person may reverse, alter, deface, cover, remove or otherwise tamper with a notice, Permit or certificate posted or affixed to a Building or Structure under the bylaw, unless a Building Official authorizes it in writing.',
      'in any way tamper with any notice, Permit, or certificate posted or affixed to a Building or Structure pursuant to this bylaw unless authorized in writing by a Building Official.',
      c=('No Building Official has authorized it in writing.',),
      d=(PERMIT, BLDG, STRUCT, BO)),
    R('K1184-7.6', '7.6', 'prohibition', 'any person',
      'No person may do Work substantially at variance with the Accepted design or plans for which a Permit has been issued, unless a Building Official has authorized the variance in writing.',
      'A person shall not do any Work that is substantially at variance with the Accepted design or plans',
      c=('A Permit has been issued for the Building, Structure or other Works.', 'The variance is substantial.', 'No Building Official has authorized the variance in writing.'),
      d=(WORK, ACC, BLDG, STRUCT, PERMIT, BO)),
    R('K1184-7.7', '7.7', 'prohibition', 'any person',
      'No person may interfere with or obstruct the entry of a Building Official or other authorized City official onto property in administering the bylaw. Contestable point (C12, left open by the Layer 6 adjudication): whether declining access outside a reasonable time (the limit on the Owner\'s duty in 9.4) is obstruction, given entry under 8.6 and 8.7(b) is not so limited by the bylaw\'s own words. The adjudicator noted that Community Charter section 16, which 8.6 names and which reaches 8.7 through its opening words on applicable enactments, limits entry to a reasonable time except in an emergency; that limit is external and not encoded.',
      'A person shall not interfere with or obstruct the entry of a Building Official or other authorized City official on property in the administration of this bylaw.',
      c=('The entry is in the administration of this bylaw.',
         'Contestable point (C12, left open by the Layer 6 adjudication): whether declining access outside a reasonable time is obstruction.'),
      d=(BO, CITY)),
    R('K1184-7.8', '7.8', 'prohibition', 'any person',
      'No person may Construct on a parcel unless the civic address is conspicuously posted on the front of the premises or on a signpost, easily read from the public highway the parcel takes its address from.',
      'A person shall not Construct on a parcel unless the civic address is conspicuously posted',
      c=('The civic address is not conspicuously posted on the front of the premises or on a signpost so it may be easily read from the public highway from which the parcel takes its address.',),
      d=(CON,)),
    R('K1184-7.9', '7.9', 'prohibition', 'any person',
      'No person may change the use or occupancy of a Building or Structure or part of it without first applying for and obtaining a Building Permit.',
      'A person shall not change the use, occupancy or both of a Building or Structure or a part of it without first applying for and obtaining a Building Permit under this bylaw.',
      c=('The person has not first applied for and obtained a Building Permit under this bylaw.',),
      d=(BLDG, STRUCT, PERMIT, COU, OCC)),
    R('K1184-7.10', '7.10', 'prohibition', 'any person',
      'No person may cover or conceal Works required to be inspected under the bylaw without first obtaining written acceptance from a Building Official.',
      'A person shall not cover or conceal any Works required to be inspected under this bylaw without first obtaining written acceptance from a Building Official.',
      c=('The Works are required to be inspected under this bylaw.', 'No written acceptance from a Building Official has first been obtained.'),
      d=(WORK, BO)),
    R('K1184-7.11', '7.11', 'prohibition', 'any person',
      'No person may continue Work while a Stop Work Order posted by a Building Official is in place, other than the remedial actions the notice requires.',
      'A person shall not continue any Work if a Stop Work Order is posted by a Building Official other than the remedial actions required by the notice.',
      c=('A Building Official has posted a Stop Work Order.', 'The Work is not a remedial action the notice requires.'),
      d=(WORK, BO)),
    R('K1184-7.12', '7.12', 'prohibition', 'any person',
      'No person may occupy a Building, Structure or part of it if a Building Official has posted a Do Not Occupy Notice.',
      'A person shall not occupy a Building, Structure, or part of it if a Do Not Occupy Notice is posted by a Building Official.',
      c=('A Building Official has posted a Do Not Occupy Notice.',),
      d=(BLDG, STRUCT, BO)),
    R('K1184-7.13-A', '7.13', 'prohibition', 'any person',
      'No person may allow loose or blowing debris.',
      'A person shall not allow loose or blowing debris', d=()),
    R('K1184-7.13-B', '7.13', 'duty', 'any person carrying out a project (inferred; the clause is passive)',
      'Every project must be subject to a continuous and effective dust control program during the phases of Construction. Section 9.5(d) places a parallel duty on the Owner to whom a Permit is issued.',
      'all projects shall be subject to a continuous and effective program of dust control during the various phases of Construction.',
      c=('The project is in a phase of Construction.',), d=(CON, PROJ)),
    R('K1184-7.14', '7.14', 'prohibition', 'any person',
      'No person may alter, allow or cause damage to municipal Works or property.',
      'A person shall not alter, allow, or cause damage to municipal Works or property.', d=(WORK,)),
    R('K1184-7.15-A', '7.15', 'prohibition', 'any person',
      'No person may allow Work to extend outside the boundaries of the property on which it is or is to be located. Section 12.4 places a parallel duty on the Owner.',
      'A person shall not allow Work to extend outside the boundaries of the property on which the Work is or is to be located', d=(WORK,)),
    R('K1184-7.15-B', '7.15', 'duty', 'any person (the subject of section 7.15; the duty is not limited to the person doing the Work)',
      'A person must ensure that the Work does not adversely affect adjacent properties. The subject is the same "person" as in the first clause; the text does not limit it to whoever performs the Work.',
      'ensure that the Work does not adversely affect adjacent properties.', d=(WORK,)),
    R('K1184-7.16', '7.16', 'prohibition', 'any person',
      'No person may place water in a Pool until a swimming Pool fence, or equivalent temporary barrier, inspected and Accepted by a Building Official is in place. The section is read with Part 19 (not encoded): where 19.7 relieves the fence requirement (certain zones, pool 45 m or more from the nearest property line), the filling bar does not apply, and for a spa or Hot Tub a locking cover allowed under 19.10 in lieu of a fence takes the fence\'s place (C19, settled by the Layer 6 adjudication: Reading B).',
      'A person shall not place water within a Pool until a swimming Pool fence or equivalent temporary barrier inspected and Accepted by a Building Official is put in',
      c=('No swimming Pool fence or equivalent temporary barrier, inspected and Accepted by a Building Official, is in place.',
         'Part 19 requires a fence for this Pool: the bar does not apply where 19.7 relieves the fence requirement, and a locking cover used under 19.10 for a spa or Hot Tub takes the fence\'s place (C19, settled by the Layer 6 adjudication; Part 19 not encoded).'),
      d=(POOL, ACC, BO)),
    R('K1184-7.17', '7.17', 'prohibition', 'any person',
      'No person may allow a direct connection between any sewer or other drainage system and any line connected to a Pool.',
      'A person shall not allow a direct connection to be made between any sewer or any other drainage system and any line connected to a Pool.', d=(POOL,)),
    R('K1184-7.18', '7.18', 'prohibition', 'any person',
      'No person may allow a Pool to be designed with a direct connection from the domestic water supply below the Pool\'s flood level, unless protected by an approved backflow prevention device.',
      'unless protected by an approved backflow prevention device.',
      c=('The connection from the domestic water supply is below the flood level of the Pool.', 'It is not protected by an approved backflow prevention device.'),
      d=(POOL,)),
    R('K1184-7.19-A', '7.19', 'prohibition', 'any person',
      'No person may allow a Building or Structure to be occupied if its electricity or natural gas supply has been disconnected because of a hazardous or potentially hazardous situation in it. This first clause has no release term of its own; the release ("until allowed by a Building Official") is written in the second clause, K1184-7.19-B. Section 33.1 is a separate bar that also applies (C13, closed).',
      'A person shall not allow a Building or Structure to be occupied if the supply of electricity or natural gas has been disconnected',
      c=('The supply of electricity or natural gas has been disconnected due to a hazardous or potentially hazardous situation in the Building or Structure or part of it.',),
      d=(BLDG, STRUCT, BO)),
    R('K1184-7.19-B', '7.19', 'prohibition', 'any person',
      'Where the electricity or natural gas supply has been disconnected for a hazardous or potentially hazardous situation, it must not be reconnected, and the Building or Structure must not be used or occupied, until a Building Official allows it. Section 33.1 separately bars reconnection of the supply to the Building or Structure, and occupancy of the Building, until its four steps are met; both bars apply (C13, closed). Both reconnection bars cover Buildings and Structures. This section alone reaches use, and occupancy of a Structure.',
      'shall not be reconnected and the Building or Structure shall not be used or occupied until allowed by a Building Official.',
      c=('The supply of electricity or natural gas has been disconnected due to a hazardous or potentially hazardous situation in the Building or Structure or part of it.',
         'A Building Official has not allowed the reconnection, use or occupancy.'),
      d=(BLDG, STRUCT, BO)),
    R('K1184-7.20', '7.20', 'duty', 'a person doing Work under a Permit',
      'A person must cease work, or request a Permit extension, within 30 days of the date the Permit expires. Contestable point (C8, left open by the Layer 6 adjudication): whether the 30 days run before or after that date. No reading is chosen. Compliance with this section is distinct from eligibility for an extension, which 13.59(a) and 13.60(a) tie to an application at least 30 days before expiry, and from 13.57, under which Work ceases once the Permit has expired (Part 13, not encoded).',
      'A person shall cease work or request a Permit extension within 30-days of the Permit expiration date.',
      c=('The Permit has an expiration date.', 'Contestable point (C8, left open by the Layer 6 adjudication): whether the period runs before or after that date is not stated.'),
      d=(PERMIT, EXPIRE)),
    # Part 8 - Powers of a Building Official
    R('K1184-8.1', '8.1', 'definition', 'the bylaw',
      'Words defining a Building Official\'s authority are internal administrative powers and do not create a duty.',
      'Words defining the authority of Building Officials are to be construed as internal administrative powers and not as creating a duty.',
      o=(('deeming', 'the authority of Building Officials',
          'are to be construed as internal administrative powers and not as creating a duty',
          'Every Building Official power in the bylaw is read as an administrative power, not a duty owed to anyone.'),),
      d=(BO,)),
    R('K1184-8.2-a', '8.2(a)', 'power', 'a Building Official',
      'A Building Official may administer the bylaw, but owes no public duty to enforce or administer it.',
      'administer this bylaw, but owes no public duty to enforce or administer this', d=(BO,)),
    R('K1184-8.2-b', '8.2(b)', 'power', 'a Building Official',
      'A Building Official may keep records of applications, Permits, notices, orders, inspections and tests, and retain copies of the documents connected with administering the bylaw.',
      'keep records of applications received, Permits, notices; and orders issued,', d=(BO, PERMIT)),
    R('K1184-8.2-c', '8.2(c)', 'power', 'a Building Official',
      'A Building Official may establish, or require an Owner to establish, whether a method or type of Construction, or a material used in the Construction of a Building or Structure, complies with the bylaw and the Building Code.',
      'establish or require an Owner to establish whether a method or type of',
      c=('The method or type of Construction, or the material, is used in the Construction of a Building or Structure.',),
      d=(BO, OWNER, CON, BLDG, STRUCT, BC)),
    R('K1184-8.2-d', '8.2(d)', 'power', 'a Building Official',
      'A Building Official may direct that tests of materials, equipment, devices, Construction methods, structural assemblies or Foundations be carried out, or direct that sufficient evidence or proof be submitted by the Owner, or at the Owner\'s sole expense, where the evidence or proof is necessary to determine whether the material, equipment, device, Construction or Foundation condition complies with the bylaw and the Building Code. The phrase on the Owner\'s sole expense belongs to the evidence-or-proof limb only; this paragraph does not put the tests at the Owner\'s expense (C17, settled by the Layer 6 adjudication: Reading A).',
      'direct that tests of materials, equipment, devices, Construction methods,',
      c=('For the evidence-or-proof limb: the evidence or proof is sufficient, and is necessary to determine whether the material, equipment, device, Construction or Foundation condition complies with this bylaw and the Building Code.',
         'The evidence or proof is submitted by the Owner, or at the Owner\'s sole expense: two alternatives, not cumulative.',
         'The tests are not, by this paragraph, at the Owner\'s expense; the sole-expense phrase attaches to the evidence or proof (C17, settled by the Layer 6 adjudication).'),
      d=(BO, CON, FND, OWNER, BC)),
    R('K1184-8.2-e', '8.2(e)', 'permission', 'a Building Official',
      'A Building Official may carry credentials confirming their status.',
      'carry proper credentials confirming their status as a Building Official.', d=(BO,)),
    R('K1184-8.3', '8.3', 'power', 'a Building Official',
      'Where a Building Permit is applied for on land with no access to a City-approved water supply system, the Building Official may require a covenant registered against the property as a condition of issuing the Permit.',
      'the Building Official may require that a covenant be registered against the property as a condition of issuance of a Building Permit.',
      c=('A Building Permit is applied for on land having no access to a City approved water supply system.',),
      d=(BO, PERMIT, CITY)),
] + [
    R(f'K1184-8.4-{p}', f'8.4({p})', 'power', 'a Building Official', s, q,
      c=cc + ('Refusal on a reason outside this list needs another provision that authorizes it; none is identified in this slice. An unmet condition of 13.31 (not encoded) removes the duty to issue but is not shown to be a power to refuse. 8.1 adds no free-standing ground (C9, closed).',), d=dl)
    for p, s, q, cc, dl in [
        ('a', 'A Building Official may refuse to issue a Permit where the proposed Work will contravene the Building Code or this or any other City bylaw. The duty to state reasons in writing is K1184-8.4-a-R.',
         'the proposed Work will contravene the requirements of the Building Code or',
         ('The proposed Work will contravene the requirements of the Building Code or the provisions of this or any other bylaw of the City.',), (BO, PERMIT, WORK, BC, CITY)),
        ('b', 'A Building Official may refuse to issue a Permit where test results on materials, devices, Construction methods, structural assemblies or Foundation conditions are not satisfactory to the Building Official.',
         'the results of the tests on materials, devices, Construction methods,',
         ('The test results are not satisfactory to the Building Official.',), (BO, PERMIT, CON, FND)),
        ('c', 'A Building Official may refuse to issue a Permit where the parcel in the application does not have vehicular access, or does not meet the requirements of other City bylaws.',
         'the parcel referred to in the Permit application does not',
         ('The parcel does not have vehicular access, or does not meet requirements of other City bylaws.',), (BO, PERMIT, CITY)),
        ('d', 'A Building Official may refuse to issue a Permit where the applicant or Owner has been notified of an unremedied violation of this or another City bylaw about the Construction, occupancy or use of a Building or Structure.',
         'the applicant or Owner has been notified of a violation of this or any other',
         ('The applicant or Owner has been notified of a violation of this or another City bylaw regarding the Construction, occupancy or use of a Building, Structure or part.', 'The violation has not been remedied.'),
         (BO, PERMIT, OWNER, CON, BLDG, STRUCT, CITY, OCC)),
    ]
] + [
    R('K1184-8.4-a-R', '8.4(a)', 'duty', 'a Building Official',
      'A Building Official who refuses a Permit under 8.4(a) must state the reasons in writing. The words sit inside paragraph (a) and attach to that ground. Section 13.28 (not encoded) is a different duty: on a completed application, written confirmation that the City will issue the Permit or refuse it with reasons for the denial, within a set time. That confirmation duty is not this duty to state reasons in writing, and is not modelled as one (C10, closed).',
      'and must state the reasons in writing;',
      c=('The Building Official refuses to issue a Permit on the ground in paragraph (a).',),
      d=(BO, PERMIT)),
] + [
    R(f'K1184-8.5.1-{p}', f'8.5.1({p})', 'power', 'a Building Official', s, q, c=(cnd,), d=(BO, PERMIT) + dl)
    for p, s, q, cnd, dl in [
        ('a', 'A Building Official may revoke a Permit for violation of a condition under which it was issued.',
         'a condition under which the Permit was issued;', 'A condition under which the Permit was issued has been violated.', ()),
        ('b', 'A Building Official may revoke a Permit for violation of any requirement of the Building Code or of this or another City bylaw.',
         'any requirement of the Building Code or of this or another bylaw of the', 'A requirement of the Building Code, or of this or another City bylaw, has been violated.', (BC, CITY)),
        ('c', 'A Building Official may revoke a Permit issued in error. The chapeau frames the list as violations, which does not fit grounds (c) to (f); they are read as grounds for revocation.',
         'the Permit was issued in error;', 'The Permit was issued in error.', ()),
        ('d', 'A Building Official may revoke a Permit if the Homeowner Protection Office registration is cancelled or terminated before the Permit is finalized.',
         'cancellation or termination of Homeowner Protection Office', 'Homeowner Protection Office registration was cancelled or terminated before finalization of the Permit.', ()),
        ('e', 'A Building Official may revoke a Permit issued on false or incorrect information.',
         'the Permit was issued based on false or incorrect information; or', 'The Permit was issued based on false or incorrect information.', ()),
        ('f', 'A Building Official may revoke a Permit if the results of tests carried out are not satisfactory to the Building Official. Marked gap: the paragraph says the tests are carried out "pursuant" without saying pursuant to what; the provision authorizing the tests is not identified and no reading is chosen.',
         'the results of any tests carried out pursuant are not satisfactory to the', 'The results of tests carried out (under an authority the text leaves unstated) are not satisfactory to the Building Official.', ()),
    ]
] + [
    R('K1184-8.5.2', '8.5.2', 'power', 'a Building Official',
      'A Building Official may deliver the revocation of a Permit by written notice to the Owner. The text sits under "may"; it does not say whether revocation takes effect without the notice.',
      'deliver the revocation of such Permit by a written notice to the Owner.',
      c=('The Building Official has revoked the Permit under 8.5.1.',), d=(BO, PERMIT, OWNER)),
    R('K1184-8.6', '8.6', 'power', 'a Building Official',
      'Subject to Community Charter section 16, a Building Official may enter any property at any time to check whether the bylaw is being met, or where they have reason to believe an unsafe condition exists. Contestable point (C12, left open by the Layer 6 adjudication): whether declining access outside a reasonable time (the limit on the Owner\'s duty in 9.4) is obstruction under 7.7. Community Charter section 16 (external, not encoded) limits entry to a reasonable time except in an emergency.',
      'a Building Official has the authority to enter on or into any property at any time',
      c=('The entry is to ascertain whether the requirements of this bylaw are being met, or the Building Official has reason to believe an unsafe condition exists.',),
      o=(('subjectTo', 'Section 16 of the Community Charter', 'Subject to Section 16 of the Community Charter',
          'Provincial limits on municipal entry; not encoded.'),),
      d=(BO, UNSAFE)),
] + [
    R(f'K1184-8.7-{p}', f'8.7({p})', 'power', 'a Building Official', s, q, c=cc,
      o=(('subjectTo', 'applicable enactments', SUBJ87,
          'The Part 8 orders are subject to applicable enactments; the chapeau edge is carried on every paragraph.' if p == 'a' else ''),),
      d=(BO,) + dl)
    for p, s, q, cc, dl in [
        ('a', 'A Building Official may, by written notice, require a person or Owner who contravenes a provision of the bylaw to comply with it within the time ordered.',
         'a person or Owner who contravenes any provision of this bylaw to comply',
         ('The person or Owner contravenes a provision of this bylaw.', OWN88), (OWNER,)),
        ('b', 'A Building Official may, by written notice, require an Owner to stop Work on a Building or Structure, or any part of one, if the Work is proceeding in contravention of the bylaw, the Building Code, or another City or applicable enactment, or if an unsafe condition is deemed to exist. The separate power in the same paragraph to enter property to post the order is K1184-8.7-b-E.',
         'an Owner to stop Work on a Building or Structure, or any part thereof, if the',
         ('The Work is proceeding in contravention of this bylaw, the Building Code, or another City or applicable enactment, or an unsafe condition is deemed to exist.', OWN88),
         (OWNER, WORK, BLDG, STRUCT, BC, UNSAFE)),
        ('c', 'A Building Official may, by written notice, require an Owner to remove or prevent an unauthorized encroachment on a public parcel, a statutory right of way or easement, or a setback or yard required under an enactment.',
         'an Owner to remove or prevent any unauthorized encroachment on a public',
         ('For removal, an unauthorized encroachment exists; for prevention, the order is directed at an unauthorized encroachment not yet made. The text sets no imminence test.', OWN88), (OWNER,)),
        ('d', 'A Building Official may, by written notice, require an Owner to remove a Building or Structure, or part of it, constructed in contravention of the bylaw.',
         'an Owner to remove any Building or Structure, or any part thereof,',
         ('The Building or Structure, or part, was constructed in contravention of a provision of this bylaw.', OWN88), (OWNER, BLDG, STRUCT)),
        ('e', 'A Building Official may, by written notice, require an Owner to have Work inspected by a Building Official before covering.',
         'an Owner to have Work inspected by a Building Official prior to covering;',
         ('The Work is to be covered.', OWN88), (OWNER, WORK)),
        ('f', 'A Building Official may, by written notice, require an Owner to uncover and replace, at the Owner\'s expense, Work covered without inspection contrary to the bylaw or an order.',
         'an Owner to uncover and replace, at the Owner\'s expense, any Work that',
         ('The Work has been covered without inspection contrary to this bylaw or an order of a Building Official.', OWN88), (OWNER, WORK)),
        ('g', 'A Building Official may, by written notice, require a person to cease a use or occupancy that contravenes the bylaw.',
         'a person to cease any use or occupancy in contravention of a provision of',
         ('The use or occupancy contravenes a provision of this bylaw.',), (OCC,)),
        ('h', 'A Building Official may, by written notice, require a person to cease a use or occupancy if an unsafe condition exists because of incomplete Work for which no occupancy inspection notice has been issued.',
         'a person to cease any use or occupancy if any unsafe condition exists',
         ('An unsafe condition exists because of Work being undertaken but not complete.', 'The Building Official has not issued an occupancy inspection notice for the Work.'), (WORK, OCC, UNSAFE)),
        ('i', 'A Building Official may, by written notice, require an Owner to correct an unsafe condition.',
         'an Owner to correct any unsafe condition; and', ('An unsafe condition exists.', OWN88), (OWNER, UNSAFE)),
        ('j', 'A Building Official may, by written notice, require an Owner to correct Work that contravenes the bylaw, the Building Code or another enactment.',
         'an Owner to correct any Work that contravenes this bylaw, the Building Code,',
         ('The Work contravenes this bylaw, the Building Code, or another enactment.', OWN88), (OWNER, WORK, BC)),
    ]
] + [
    R('K1184-8.7-b-E', '8.7(b)', 'power', 'a Building Official',
      'A Building Official may enter any property to affix or post a stop Work order in the prescribed form. This is a second power in paragraph (b), separate from the order itself (K1184-8.7-b). The bylaw\'s own words do not limit it to a reasonable time; Community Charter section 16 (external, not encoded) reaches it through 8.7\'s opening words on applicable enactments. Contestable point (C12, left open by the Layer 6 adjudication): whether declining that entry outside a reasonable time is obstruction under 7.7.',
      'and may enter any property to affix or post a stop Work order in the prescribed form;',
      c=('The entry is to affix or post a stop Work order in the prescribed form.',),
      o=(('subjectTo', 'applicable enactments', SUBJ87, ''),),
      d=(BO, WORK)),
    R('K1184-8.8', '8.8', 'definition', 'the bylaw',
      'In section 8.7, "owner" includes the owner\'s agent or constructor. The Owner definition already covers an Agent authorized in writing; 8.8 reaches the owner\'s constructor as well, whether or not authorized.',
      'Every reference to "owner" in section 8.7 includes a reference to the owner\'s agent or constructor.',
      o=(('deeming', 'the owner in section 8.7', 'includes a reference to the owner\'s agent or constructor',
          'Widens the recipients of the Owner orders in 8.7.'),),
      d=(OWNER, AGT, CTOR)),
    R('K1184-8.9', '8.9', 'duty', 'every person served with a notice under Part 8',
      'A person served with a notice under Part 8 must comply with it at the time of issue or by the date listed on the order.',
      'Every person served with a notice under this part must comply with that notice at the time of issue or by the date listed on the order.',
      c=('The person has been served with a notice under Part 8.',)),
    # Part 9 - Owner's responsibilities
    R('K1184-9.1', '9.1', 'duty', 'every Owner',
      'Subject to Part 12, every Owner must apply for and obtain a Permit before any of the fifteen listed classes of Work. Part 12 contains nothing that narrows the duty (C11, closed).',
      'every Owner must apply for and obtain a Permit, prior to:',
      c=('The Work is one of: (a) Construction or replacement of new Buildings and Structures, including Manufactured and Modular Homes; (b) Additions to Buildings or Structures; (c) interior and exterior Alterations of Buildings and Structures, including racking; (d) Construction of Foundations for, and installation of, Manufactured Homes; (e) installation of plumbing systems; (f) Alterations and Additions to plumbing systems, including solar hot water systems; (g) installation and Alteration of fire alarm and fire protection sprinkler systems; (h) installation of Temporary Buildings, including fabric-covered structures; (i) installation or Alteration of commercial cooking exhaust and fire protection systems under NFPA 96; (j) installation or Alteration of spray booths or spray room equipment under NFPA 33, and wood dust collection systems to NFPA 664; (k) Construction, installation, Alteration or removal of chimneys or fireplaces; (l) installation of solid fuel burning appliances; (m) installation of a Pool, Retaining Walls, and site grading; (n) installation of an onsite freestanding Crane; (o) Construction, Additions or Alterations of On-site Services for Manufactured Home parks, campgrounds, recreation vehicle parks or Strata properties.',
         'The Permit must be applied for and obtained before the Work starts.'),
      o=(('subjectTo', '12.1', 'Subject to Part 12 of this bylaw',
          'The phrase carries an edge to each encoded Part 12 provision. Part 12 contains no provision that cuts down the permit duty; the duty is read with the Part 12 conditions, which do not narrow it. No second reading has textual support (C11, closed).'),
         *[('subjectTo', t, 'Subject to Part 12 of this bylaw', '') for t in
           ('12.2', '12.3', '12.4', '12.5(a)', '12.5(b)', '12.5(c)', '12.6')]),
      d=(OWNER, PERMIT, CON, BLDG, STRUCT, MH, MOD, ADD, ALT, FND, TEMP, POOL, RW, CRANE, OSS)),
    R('K1184-9.2-a', '9.2(a)', 'duty', 'every Owner',
      'Every Owner must comply with the Building Code, the bylaw and the conditions of a Permit. The separately worded bar on omitting required Work is K1184-9.2-a-P.',
      'comply with the Building Code, the requirements of this bylaw, and the', d=(OWNER, BC, PERMIT)),
    R('K1184-9.2-a-P', '9.2(a)', 'prohibition', 'every Owner',
      'An Owner must not omit any Work required by the Building Code, the bylaw or the conditions of a Permit.',
      'shall not omit any Work required by the Building Code, this bylaw, or the conditions of a Permit',
      c=('The Work is required by the Building Code, this bylaw, or the conditions of a Permit.',),
      d=(OWNER, BC, PERMIT, WORK)),
    R('K1184-9.2-b', '9.2(b)', 'duty', 'every Owner',
      'Every Owner must ensure that all Permits, the plans, specifications and supporting documents on which a Permit is based, all municipal inspection certificates and all professional field reviews are available at the site of the Work for inspection during the Building Official\'s working hours, and that all Permits are conspicuously posted on the site during the entire execution of the Work.',
      'ensure that all Permits, plans, specifications, and supporting documents on',
      c=('The plans, specifications and supporting documents are those on which a Permit is based.',
         'Availability limit: during the working hours of the Building Official.',
         'Posting limit: Permits are posted for the entire execution of the Work.'),
      d=(OWNER, PERMIT, WORK, BO, FREV)),
    R('K1184-9.2-c', '9.2(c)', 'duty', 'every Owner',
      'Where the Building Official requires it, the Owner must execute and submit to the City an Owner\'s undertaking in the prescribed form before a Building Permit is issued.',
      'execute and submit to the City an', c=('The Building Official requires an Owner\'s undertaking.', 'The undertaking must be submitted before the Building Permit is issued.'),
      d=(OWNER, CITY, PERMIT, BO)),
    R('K1184-9.3', '9.3', 'saving', 'the bylaw',
      'Issuing a Permit, reviewing plans and supporting documents, and inspections by a Building Official or registered professional do not relieve the Owner of full and sole responsibility to do the Work in strict accordance with the bylaw, the Building Code and all other applicable codes, standards and enactments. Section 12.5(a) overlaps; it names inspections by or on behalf of the City.',
      'shall relieve the Owner from full and sole responsibility to perform the',
      c=('A Permit has been issued, plans or supporting documents reviewed, or inspections made.',),
      o=(('exception', '9.2(a)', 'shall relieve the Owner from full and sole responsibility to perform the',
          'Saving: preserves the Owner\'s duty to comply (9.2(a)) against any inference from issuance, review or inspection.'),),
      d=(PERMIT, BO, OWNER, WORK, BC, REGPRO)),
    R('K1184-9.4', '9.4', 'duty', 'every Owner',
      'Every Owner must allow a Building Official to enter any Building or premises at any reasonable time to administer and enforce the bylaw. The Building Official\'s own power in 8.6 is not limited to a reasonable time by the bylaw\'s own words. Contestable point (C12, left open by the Layer 6 adjudication): whether 7.7 reaches declining access outside a reasonable time.',
      'Every Owner shall allow a Building Official to enter any Building or premises at any reasonable time to administer and enforce this bylaw.',
      c=('The entry is at a reasonable time.', 'The entry is to administer and enforce this bylaw.'),
      d=(OWNER, BO, BLDG)),
] + [
    R(f'K1184-9.5-{p}', f'9.5({p})', 'duty', 'every Owner to whom a Permit is issued', s, q,
      c=('A Permit has been issued to the Owner.', 'Construction is under way.'), d=(OWNER, PERMIT, CON) + dl)
    for p, s, q, dl in [
        ('a', 'During Construction, the Owner must post a civic address on the property, easily read from the public highway it takes its address from.',
         'post a civic address on the property so that it may be easily read from the', ()),
        ('b', 'During Construction, the Owner must post the Permit placard on the property, easily read from the public highway it takes its address from.',
         'post the Permit placard on the property so that it may be easily read from the', ()),
        ('c', 'During Construction, the Owner must give Building Officials safe access to the Work site and all areas requiring inspection.',
         'provide Building Officials with safe access to the Work site and all areas', (BO, WORK)),
        ('d', 'During Construction, the Owner must keep the site free of loose or blowing debris and subject to a continuous and effective dust control program. Section 7.13 states the parallel prohibition and duty for any person.',
         'ensure the Construction site is maintained free of loose or blowing debris and', ()),
    ]
] + [
    R('K1184-9.6', '9.6', 'duty', 'every Owner to whom a Permit is issued',
      'The Owner to whom a Permit is issued is responsible for the cost to repair damage or unauthorized alterations to municipal works or land that occur during, and arise directly or indirectly from, the permitted Work. Section 9.7 overlaps.',
      'shall be responsible for the cost to repair any damage or non-authorized alterations to municipal works or land',
      c=('A Permit has been issued to the Owner.', 'The damage or alteration occurs during, and arises directly or indirectly from, the Work authorized by the Permit.'),
      d=(OWNER, PERMIT, WORK)),
    R('K1184-9.7', '9.7', 'duty', 'every Owner',
      'In addition to the security deposit required under Fees and Charges Bylaw No. 44-14, every Owner is responsible for the cost of repairing and cleaning up damage to the City\'s municipal Works or property that occurs during, and arises directly or indirectly from, the permitted Work (amended by Bylaw 44-13). The deposit amount is not encoded.',
      'every Owner shall be responsible for the cost of repairing and cleaning up of any damage to the City\'s municipal Works or property',
      c=('The damage occurs during, and arises directly or indirectly from, the Work authorized by the Permit.',),
      d=(OWNER, CITY, WORK, PERMIT)),
    R('K1184-9.7-a', '9.7(a)', 'duty', 'every Owner',
      'If damage occurs, the Owner must pay the City the cost to repair damage to public property or Works on public property, within 30 days of receiving the City\'s invoice and before Occupancy.',
      'the Owner shall pay to the City, within 30 days of receiving an invoice for',
      c=('Damage to public property, or Works on public property, has occurred during, and arises directly or indirectly from, the Work authorized by the Permit (from the 9.7 chapeau). The paragraph\'s own words on causation are garbled: they speak of damage arising directly or indirectly "for which a Permit was issued".',
         'The City has invoiced the Owner.', 'Payment is due within 30 days of receipt of the invoice and before Occupancy, whichever is earlier. "Occupancy" is capitalized here and read with the code term occupancy (4.5(b)).'),
      d=(OWNER, CITY, WORK, PERMIT, OCC)),
    R('K1184-9.7-b', '9.7(b)', 'duty', 'the City (inferred; the clause is passive and mandatory)',
      'If the invoice for the cleanup is not paid within 30 days, the amount will be added to the Owner\'s property taxes. The consequence is stated as automatic, not as a discretion. Contestable point (C14, left open by the Layer 6 adjudication): Reading A, (b) reaches only an invoice for cleanup, which is the invoice it names; Reading B, it also reaches the repair invoice of (a), to which its definite article may refer back. No reading is chosen. The paragraph does not say when its 30 days start.',
      'if the invoice for the cleanup is not paid within 30 days, the amount will be added to the Owner\'s property taxes.',
      c=('The City has invoiced the Owner for cleanup under 9.7. Contestable point (C14, left open by the Layer 6 adjudication): whether a repair invoice under 9.7(a) also qualifies.', 'The invoice has not been paid within 30 days; the start of that period is not stated.'),
      d=(OWNER, CITY)),
    R('K1184-9.8', '9.8', 'duty', 'every Owner',
      'Every Owner must give a Building Official written or online notice of the intended start date of Work at least 24 hours before starting Work at a Building site.',
      'Every Owner shall provide a written or online notice to a Building Official of the date',
      c=('The notice must be given at least 24 hours before Work begins at the Building site.',), d=(OWNER, BO, WORK, BLDG)),
    R('K1184-9.9', '9.9', 'duty', 'every Owner',
      'Every Owner must give a Building Official written or online notice of any change in, or termination of, the engagement of a registered professional (including a Coordinating Registered Professional) during Construction, within 24 hours of the change.',
      'Every Owner shall provide a written or online notice to a Building Official of any',
      c=('The engagement of a registered professional changed or ended during Construction.', 'The notice is due within 24 hours of the change or termination.'),
      d=(OWNER, BO, CON, REGPRO, CRP)),
    R('K1184-9.10', '9.10', 'duty', 'every Owner',
      'If the Owner or a Registered Professional ends the professional\'s engagement, the Owner must stop all Work under the Building Permit until a new Registered Professional is engaged and new letters of assurance (Schedule A and/or B under the Building Code) are delivered to a Building Official. "Registered Professional" is capitalized here but defined only in lower case, by the Building Code (4.5(b)).',
      'the Owner shall terminate all Work under a Building Permit until the Owner has engaged',
      c=('The Owner or a Registered Professional has terminated the engagement of the Registered Professional, including a Coordinating Registered Professional.',
         'The duty lasts until a new Registered Professional is engaged and new letters of assurance have been delivered to a Building Official.'),
      d=(OWNER, WORK, PERMIT, BO, BC, REGPRO, CRP)),
] + [
    R(f'K1184-9.11-{p}', f'9.11({p})', 'duty', 'every Owner', s, q, c=(cnd, 'The notice is at least 24 hours, online or written.'),
      o=(('forGreaterCertainty', 'Sections 13.38 to 13.44', WL911,
          'The notice duties are in addition to the Part 13 inspection sections, which are not encoded in this slice.' if p == 'a' else ''),),
      d=(OWNER, BO, WORK) + dl)
    for p, s, q, cnd, dl in [
        ('a', 'Every Owner must give a Building Official at least 24 hours\' notice of intent to do Work that is required or ordered to be corrected during Construction.',
         'of intent to do Work that is required or ordered to be corrected during', 'The Work is required or ordered to be corrected during Construction.', (CON,)),
        ('b', 'Every Owner must give a Building Official at least 24 hours\' notice of intent to cover Work that this bylaw requires to be inspected before covering, or that has been ordered to be inspected before covering.',
         'of intent to cover Work that is required under this bylaw to be, or has been', 'The Work is required under this bylaw to be inspected before covering, or has been ordered to be.', ()),
        ('c', 'Every Owner must give a Building Official at least 24 hours\' notice when Work is complete so that an occupancy inspection can be made.',
         'when Work has been completed so that an occupancy inspection can be', 'The Work has been completed.', (OCC,)),
    ]
] + [
    R('K1184-9.12', '9.12', 'duty', 'every Owner',
      'Every Owner must give a Building Official written notice, and pay the non-refundable fee in Fees and Charges Bylaw No. 44-14 as amended or re-enacted from time to time, immediately on any change in ownership or in the Owner\'s address before an occupancy Permit issues (amended by Bylaw 44-13). The reference to the fee bylaw is a rolling one. The fee amount is not encoded.',
      'Every Owner shall provide a notice in writing to a Building Official and pay the non',
      c=('The ownership, or the Owner\'s address, changes before an occupancy Permit is issued.',),
      d=(OWNER, BO, PERMIT)),
    R('K1184-9.13', '9.13', 'duty', 'every Owner',
      'Every Owner must give a Building Official any other notice the Building Official or a provision of the bylaw requires.',
      'Every Owner shall provide such other notice to a Building Official as may be required',
      c=('The Building Official or a provision of this bylaw requires the notice.',), d=(OWNER, BO)),
    R('K1184-9.14', '9.14', 'duty', 'every Owner',
      'Every Owner must obtain written permission from the Building Official, under Part 13, before a Building or part of it is occupied. Section 7.2(a) frames the same gate as an occupancy inspection notice.',
      'Every Owner shall obtain, prior to the occupancy of a Building or part thereof, written',
      c=('The permission must be obtained before occupancy.', 'The permission is given pursuant to Part 13 (not encoded beyond 13.1 and 13.3).'),
      d=(OWNER, BO, BLDG, OCC)),
    # Part 12 - Conditions of permit
    R('K1184-12.1', '12.1', 'duty', 'any person undertaking Work regulated under this bylaw (inferred; the section is passive)',
      'A Permit is required if Work regulated under the bylaw is to be undertaken.',
      'A Permit is required if Work regulated under this bylaw is to be undertaken.',
      c=('Work regulated under this bylaw is to be undertaken.',), d=(PERMIT, WORK)),
    R('K1184-12.2-A', '12.2', 'prohibition', 'any person transferring or assigning a Building Permit or an application in process (inferred; the section is passive)',
      'A Building Permit, or an application for one in process, may not be transferred or assigned until the Owner has notified the Building Official in writing, the Building Official has authorized that transfer or assignment in writing, and the Owner has paid the non-refundable fee in Fees and Charges Bylaw No. 44-14 (amended by Bylaw 44-13). The bar is passive: it reaches whoever transfers or assigns, while the notice and fee are the Owner\'s. The fee amount is not encoded.',
      'may not be transferred or assigned until the Owner has notified the Building Official in writing',
      c=('Any of these is missing: written notice from the Owner to the Building Official; the Building Official\'s written authorization of the particular transfer or assignment; payment of the fee by the Owner.',),
      d=(PERMIT, OWNER, BO)),
    R('K1184-12.2-B', '12.2', 'definition', 'the bylaw',
      'Transferring or assigning a Building Permit does not extend it.',
      'The transfer or assignment of a Building Permit is not an extension of a Building Permit.',
      d=(PERMIT,)),
    R('K1184-12.3', '12.3', 'saving', 'the bylaw',
      'Reviewing plans and supporting documents and issuing a Building Permit do not prevent the Building Official from later requiring errors in the plans and supporting documents to be corrected, or from prohibiting building Construction or occupancy carried on in violation of this or another bylaw.',
      'do not prevent the Building Official from subsequently requiring the correction of errors',
      c=('Plans and supporting documents have been reviewed, or a Building Permit issued.',),
      o=(('exception', '8.7(j)', 'do not prevent the Building Official from subsequently requiring the correction of errors',
          'Saving: preserves the Building Official\'s correction and prohibition powers after review and issuance. The edges name the nearest encoded powers.'),
         ('exception', '8.7(b)', 'do not prevent the Building Official from subsequently requiring the correction of errors', ''),
         ('exception', '8.7(g)', 'do not prevent the Building Official from subsequently requiring the correction of errors', '')),
      d=(PERMIT, BO, CON, OCC)),
    R('K1184-12.4', '12.4', 'duty', 'the Owner',
      'The Owner must ensure all Work is confined within the boundaries of its property and does not adversely affect adjacent properties. Section 7.15 states the parallel rule for any person.',
      'The Owner shall ensure that all Work is confined within the boundaries of the', d=(OWNER, WORK)),
    R('K1184-12.5-a', '12.5(a)', 'saving', 'the bylaw',
      'Permit issuance, acceptance or review of plans, drawings, specifications or supporting documents, and inspections by or on behalf of the City do not relieve the Owner of full and sole responsibility to perform the Work in respect of which the Permit was issued in strict compliance with the bylaw, the Building Code, and other applicable codes, standards and enactments. Overlaps 9.3, which names inspections by a Building Official or a registered professional rather than inspections by or on behalf of the City, and is not limited to the permitted Work.',
      'relieve the Owner from full and sole responsibility to perform the Work in',
      c=('A Permit has been issued, plans or documents accepted or reviewed, or inspections made by or on behalf of the City.',
         'The responsibility saved is for the Work in respect of which the Permit was issued.'),
      o=(('exception', '9.2(a)', 'relieve the Owner from full and sole responsibility to perform the Work in',
          'Saving: preserves the Owner\'s duty to comply (9.2(a)).'),),
      d=(PERMIT, OWNER, WORK, CITY, BC)),
    R('K1184-12.5-b', '12.5(b)', 'definition', 'the bylaw',
      'Permit issuance, review and inspections are not a representation, warranty, assurance or statement that the Building Code, the bylaw, or other enactments on safety, protection, land use and zoning have been complied with.',
      'constitute a representation, warranty, assurance or statement that the',
      c=('A Permit has been issued, plans or documents accepted or reviewed, or inspections made by or on behalf of the City.',),
      d=(PERMIT, CITY, BC)),
    R('K1184-12.5-c', '12.5(c)', 'definition', 'the bylaw',
      'Permit issuance, review and inspections are not a representation or warranty that the Building or Structure meets any standard of materials or workmanship.',
      'constitute a representation or warranty that the Building or Structure meets',
      c=('A Permit has been issued, plans or documents accepted or reviewed, or inspections made by or on behalf of the City.',),
      d=(PERMIT, CITY, BLDG, STRUCT)),
    R('K1184-12.6', '12.6', 'duty', 'an Owner proposing an alternative solution',
      'An Owner who wishes to provide an alternative solution to satisfy a Building Code or bylaw requirement must submit sufficient evidence, certified by a professional Engineer, Architect or qualified person, that it provides the level of performance the Building Code or bylaw requires, and pay the fee in Fees and Charges Bylaw No. 44-14 (amended by Bylaw 44-13). The fee amount is not encoded.',
      'An Owner who wishes to provide an alternative solution to satisfy one or more of the',
      c=('The Owner wishes to provide an alternative solution to satisfy one or more requirements of the Building Code or this bylaw.',),
      d=(OWNER, AS, BC)),
    # Part 13, two sections only
    R('K1184-13.1', '13.1', 'duty', 'every Owner',
      'Every Owner must apply for and obtain a Permit before constructing, altering, repairing, demolishing or moving a Building or Structure. The list includes repairing; 6.4(j) and (k) take some repairs out of the bylaw.',
      'Every Owner shall apply for and obtain a Permit before constructing, altering,',
      c=('The Owner is constructing, altering, repairing, demolishing or moving a Building or Structure.', 'The Permit must be applied for and obtained before the Work.'),
      d=(OWNER, PERMIT, BLDG, STRUCT, CON)),
    R('K1184-13.3', '13.3', 'power', 'a Building Official (inferred; the section names no actor)',
      'Where required, separate Permits and inspections may be required for: building moves (Part 14), demolition or partial demolition of Buildings (Part 15), fire alarms (Part 16), commercial mechanical ventilation (Part 17), plumbing and fire suppression (Part 18), pools (Part 19), Retaining Walls (Part 20), solar hot water and photovoltaic systems (Part 21), Temporary Buildings (Part 22), erecting a Crane (Part 23), solid fuel-burning appliances (Part 25) and Storage Racking (Part 24). Those Parts are not encoded.',
      'Where required, separate Permits and inspections may be required in the following',
      c=('The case is one of the twelve listed, each governed by its own Part (14 to 25).',),
      d=(PERMIT, RW, TEMP, RACK, POOL, CRANE, BLDG)),
    # Part 32 - Offences and enforcement
    R('K1184-32.1', '32.1', 'penalty', 'any person who violates a provision of the bylaw, permits, suffers or allows any act to be done in violation of a provision, or neglects to do anything a provision requires',
      'A person who violates the bylaw, permits, suffers or allows an act in violation of it, or neglects to do anything it requires, commits an offence and on summary conviction is liable to a fine of not more than $10,000, imprisonment of not more than three months, or both, plus the costs of prosecution. This is without limiting Part 7.',
      'commits an offence and on summary conviction by a court of competent jurisdiction,',
      c=('The person violated a provision of this bylaw, permitted, suffered or allowed an act in violation of it, or neglected to do anything it requires.',
         'The person is convicted on summary conviction by a court of competent jurisdiction.',
         'The fine is at most $10,000 and the term of imprisonment at most three months, or both, in addition to the costs of prosecution. No minimum is stated.'),
      o=(('forGreaterCertainty', 'Part 7', 'Without limiting Part 7 of this bylaw',
          'The offence provision does not narrow the Part 7 prohibitions.'),)),
    R('K1184-32.1-DAY', '32.1', 'definition', 'the bylaw',
      'Each day a violation, contravention or breach of the bylaw continues is a separate offence.',
      'Each day during which a violation, contravention or breach of this bylaw continues is deemed to be a separate offence.',
      c=('The violation, contravention or breach continues on the day counted.',),
      o=(('deeming', 'number of offences', 'is deemed to be a separate offence', 'Daily count.'),)),
    R('K1184-32.2', '32.2', 'definition', 'the bylaw',
      'A person who fails to comply with an order or notice of a Building Official, or allows a violation of the bylaw to continue, contravenes the bylaw. The section declares these failures to be contraventions, so 32.1 reaches them; the duty to comply with a Part 8 notice is in 8.9.',
      'Every person who fails to comply with any order or notice issued by a Building Official, or who allows a violation of this bylaw to continue, contravenes this bylaw.',
      c=('The person failed to comply with an order or notice issued by a Building Official, or allowed a violation of this bylaw to continue.',),
      o=(('deeming', 'failure to comply with an order or notice, or allowing a violation to continue', 'contravenes this bylaw',
          'Treated as a contravention of the bylaw, and so an offence under 32.1.'),),
      d=(BO,)),
    R('K1184-32.3', '32.3', 'duty', 'a person who commences Work requiring a Building Permit without one',
      'A person who starts Work requiring a Building Permit without first obtaining one must pay an additional charge "as outlined in the City bylaws" if a Stop Work Order is issued and stays outstanding for 30 days. The charge and the bylaw that sets it are not identified or encoded.',
      'pay an additional charge as outlined in the City bylaws.',
      c=('The person commenced Work requiring a Building Permit without first obtaining the Permit.',
         'A Stop Work Order has been issued and has remained outstanding for 30 days.'),
      d=(WORK, PERMIT, CITY)),
    R('K1184-32.4', '32.4', 'definition', 'the bylaw',
      'An Owner is deemed to know of, and to be liable for, a violation of the bylaw for any Construction on a parcel they own, and any change in the use or occupancy (or both) of a Building or Structure, or part of one, on it, and is subject to the 32.1 penalties.',
      'An Owner is deemed to have knowledge of and be liable for a violation of this',
      c=('The violation concerns Construction on the parcel the Owner owns, or a change in the use, occupancy or both of a Building or Structure or part of one on that parcel.',),
      o=(('deeming', 'the Owner\'s knowledge of a violation', 'is deemed to have knowledge of',
          'First deeming: knowledge.'),
         ('deeming', 'the Owner\'s liability for a violation', 'is deemed to have knowledge of and be liable for a violation of this',
          'Second deeming: liability, subject to the penalties under 32.1.')),
      d=(OWNER, CON, BLDG, STRUCT, OCC)),
    R('K1184-32.5', '32.5', 'exemption', 'an Owner',
      'No person is liable under 32.4 who proves, on a balance of probabilities, that the Construction or change of use or occupancy happened before they became the Owner of the parcel.',
      'No person is liable for a violation of this bylaw under Section 32.4 who establishes,',
      c=('The person establishes, on a balance of probabilities, that the Construction or change of use or occupancy occurred before they became the Owner of the parcel.',),
      o=(('exception', '32.4', 'No person is liable for a violation of this bylaw under Section 32.4',
          'A defence to the deemed liability only; it does not reach direct liability under 32.1.'),),
      d=(OWNER, CON, OCC)),
] + [
    R(f'K1184-32.6-{p}', f'32.6({p})', 'saving', 'the bylaw', s, q,
      c=(('The work was undertaken in violation of this bylaw before the person became the owner of the parcel.',) if p in 'ab'
         else ('The construction or change of use or occupancy occurred before the person became the owner of the parcel.',)),
      o=(('exception', '32.5', 'Nothing in Section 32.5 affects:',
          'Saving: 32.5 does not reach what is listed in 32.6.' if p == 'a' else ''),
         ('exception', tgt, 'Nothing in Section 32.5 affects:', note)),
      d=dl)
    for p, s, q, tgt, note, dl in [
        ('a', 'Section 32.5 does not affect the City\'s right to require an owner to correct work done in violation of the bylaw before they became the owner.',
         'the City\'s right to require an owner to correct work that was undertaken', '8.7(j)', 'Preserves the correction power (nearest encoded provision, 8.7(j)).', (CITY, OWNER)),
        ('b', 'Section 32.5 does not affect the owner\'s obligation to obtain a Permit to correct work done in violation of the bylaw before they became the owner.',
         'the owner\'s obligation to obtain a Permit to correct work that was undertaken', '13.1', 'Preserves the permit duty (13.1).', (PERMIT, OWNER)),
        ('c', 'Section 32.5 does not affect the Owner\'s obligation otherwise to comply with the bylaw for construction or a change of use or occupancy that occurred before they became the owner.',
         'the obligation of the Owner to otherwise comply with this bylaw in respect of', '9.2(a)', 'Preserves the duty to comply (9.2(a)).', (OWNER, OCC)),
    ]
] + [
    R('K1184-32.7', '32.7', 'definition', 'the bylaw',
      'The offences in the City\'s Municipal Ticket Information Bylaw, as amended or replaced, are designated for enforcement under Community Charter section 264. The ticketing bylaw is named without a number and is not encoded.',
      'are designated for enforcement under Section 264 of the Community Charter.'),
    # Part 33 - Unsafe conditions
    R('K1184-33.1', '33.1', 'prohibition', 'any person',
      'Where electricity or natural gas has been disconnected for a hazardous or potentially hazardous situation, the supply to the Building or Structure must not be reconnected and the Building must not be occupied until: (a) the Owner has applied for a special safety inspection and paid the fees; (b) the Building Official, and the Fire Chief if the Building Official considers it necessary, has inspected it; (c) the Owner has obtained the Permits needed for the remedial Works; and (d) those Works are complete and the building complies. Section 7.19 is a separate bar, and both apply: a Building Official\'s allowance under 7.19 and the four steps here are each needed (C13, closed).',
      'the supply of electricity or natural gas to the Building or Structure shall not be',
      c=('The supply of electricity or natural gas has been disconnected due to a hazardous or potentially hazardous situation in the Building or Structure or part of it.',
         'Any of (a) to (d) is not yet met: (a) the Owner has applied to the Building Official for a special safety inspection and paid the required fees; (b) the Building Official (and, if the Building Official considers it necessary, the City Fire Chief) has inspected for compliance with this bylaw and other building, electrical, gas or fire safety bylaws, statutes and regulations; (c) the Owner has obtained the Permits required for the Works needed to bring it into compliance; (d) all those Works are complete and it has been brought into compliance.'),
      d=(BLDG, STRUCT, OWNER, BO, PERMIT, WORK, CITY)),
    # Part 34 - In force
    R('K1184-34.1', '34.1', 'definition', 'the bylaw',
      'The bylaw is effective on April 1, 2025. The signing block records adoption on March 4, 2025.',
      'This bylaw shall be effective on April 1, 2025.'),
]

_ENC = [{'term': r['id'].split('4.6-')[-1].replace('-', ' ').lower(), 'ruleId': r['id']}
        for r in DATA if r['provision'] == '4.6' and r['id'] != 'K1184-4.6'] + [
    {'term': 'Building Code (edition reference)', 'ruleId': BC},
    {'term': 'section of the Building Code', 'ruleId': BCS},
    {'term': 'alternative solutions (Building Code meaning)', 'ruleId': AS}] + [
    {'term': f'{t} (Building Code meaning)', 'ruleId': CTT[t]} for t in CT_TERMS]
_GAPS = [
    {'term': 'Building Code', 'definedAt': 'not defined in the bylaw (4.2(a) fixes the edition, not the instrument)', 'reason': 'Marked gap C1: the instrument is not named; the provincial instrument is outside this slice (`bc-building-code-2024`).'},
    {'term': 'the 28 terms in 4.5(b) and alternative solutions in 4.5(a)', 'definedAt': 'Building Code Section 1.4.1.2 and Section 1.2.1.1, edition as of adoption', 'reason': 'Code meanings not encoded. Each is read at the cited section of the adoption-date edition; 4.2(b) does not carry the citation forward (C3, settled by the Layer 6 adjudication).'},
    {'term': 'Mobile Home', 'definedAt': 'not defined (used inside "Building")', 'reason': 'Not encoded.'},
    {'term': 'Farm Buildings; National Farm Code', 'definedAt': 'not defined or identified by edition (6.2)', 'reason': 'Not encoded. The reference describes which farm buildings are in scope and adds no standard (C7, settled by the Layer 6 adjudication).'},
    {'term': 'occupancy inspection notice; occupancy Permit', 'definedAt': 'Part 13 (not encoded beyond 13.1 and 13.3)', 'reason': 'Used by 7.2, 9.14 and the Permit definition.'},
    {'term': 'Stop Work Order; Do Not Occupy Notice', 'definedAt': 'not defined; posted under 13.47 (stop work order notice, with 13.49 deeming one) and 13.53 (Do Not Occupy Notice, with the duty to cease in 13.54), Part 13, not encoded', 'reason': 'Not encoded as terms. 8.7(b) is a related written-notice power to stop Work.'},
    {'term': 'storage racking (lower case, Structure definition)', 'definedAt': 'linked to the defined term Storage Racking; Part 24 uses both cases for the same thing', 'reason': 'Marked gap: whether the definition\'s free-standing, floor-mounted and forklift limits narrow the Structure item is not settled by the text.'},
    {'term': 'existing buildings (lower case, 6.2)', 'definedAt': 'not linked to the defined term Existing, which is capitalized and used with Building in 6.5 to 6.9', 'reason': 'Marked gap: whether "existing" in 6.2 carries the defined term Existing is not settled. In 6.2 the word qualifies Structures as well as buildings and is set against new Buildings or Structures, while Existing is defined only in respect of a Building and relative to a Permit application.'},
    {'term': 'Registered Professional (capitalized)', 'definedAt': 'not defined; 4.5(b) adopts the lower-case code term', 'reason': 'Used by 9.10.'},
    {'term': 'owner (lower case, 8.8 and 32.6)', 'definedAt': 'not defined; read with the Owner definition', 'reason': 'Not encoded separately.'},
    {'term': 'Fees and Charges Bylaw No. 44-14', 'definedAt': 'separate City bylaw', 'reason': 'Fee and deposit amounts are not encoded.'},
    {'term': 'Municipal Ticket Information Bylaw', 'definedAt': 'separate City bylaw (no number given)', 'reason': 'Ticket offences are not encoded.'},
    {'term': 'Homeowner Protection Office registration', 'definedAt': 'Homeowner Protection Act', 'reason': 'Provincial; not encoded.'},
]
CLOSURE = {
    'count': len(_ENC) + len(_GAPS),
    'encodedInBlock': _ENC,
    'encodedEarlier': [],
    'gaps': _GAPS,
    'instrumentDependencies': [
        {'instrument': 'Building Code (edition current at the date of application for the Building Permit, 4.2(a))', 'usedBy': '7.1(a), 9.2(a) and every rule linking K1184-4.2-a'},
        {'instrument': 'Building Code as of March 4, 2025 (adoption), Sections 1.2.1.1 and 1.4.1.2', 'usedBy': '4.5'},
        {'instrument': 'British Columbia Building Code Section 9.36.6 (BC Energy Step Code)', 'usedBy': 'Step Code definition'},
        {'instrument': 'National Farm Code (edition not stated)', 'usedBy': '6.2 (scope description only; C7)'},
        {'instrument': 'CSA-Z240MH Series-16; CSA A277', 'usedBy': 'Manufactured Home, Modular Home, 6.4(i)'},
        {'instrument': 'NFPA 96; NFPA 33; NFPA 664', 'usedBy': '9.1(i), (j)'},
        {'instrument': 'Community Charter s. 16 (entry); s. 264 (ticketing)', 'usedBy': '8.6; 32.7'},
    ],
}

GOLDEN = [
    ('golden_permit_prohibition_split',
     '(rule_K1184_7_1_a.kind == .prohibition && rule_K1184_7_1_b.kind == .prohibition) = true'),
    ('golden_twelve_paragraphs_thirteen_exemptions',
     '(rules.filter (fun r => r.sectionLabel == "6.4")).length = 13'),
    ('golden_exemptions_reach_every_permit_requirement',
     '(rules.filter (fun r => r.sectionLabel == "6.4")).all (fun r => r.kind == .exemption && ["7.1(b)", "7.9", "9.1", "12.1", "13.1", "7.2(a)", "9.14"].all (fun t => r.overrides.any (fun o => o.target == t && o.kind == .exception && o.targetEncoded))) = true'),
    ('golden_building_code_reference_is_a_definition',
     '(rule_K1184_4_2_a.kind == .definition && rule_K1184_4_5_a.kind == .definition && (rules.filter (fun r => r.provision == "4.5(b)")).all (fun r => r.kind == .definition)) = true'),
    ('golden_twenty_eight_code_terms_one_rule_each',
     '(rules.filter (fun r => r.provision == "4.5(b)")).length = 28'),
    ('golden_building_code_links',
     '(rules.filter (fun r => r.defLinks.contains "K1184-4.2-a")).length ≥ 20'),
    ('golden_existing_building_limit_yields_to_express_provisions',
     '(rule_K1184_6_5.overrides.filter (fun o => o.targetEncoded)).map (·.target) = ["6.7", "6.8"]'),
    ('golden_offence_and_daily_deeming',
     '(rule_K1184_32_1.kind == .penalty && rule_K1184_32_1_DAY.overrides.any (fun o => o.kind == .deeming)) = true'),
    ('golden_owner_deeming_has_two_edges',
     '(rule_K1184_32_4.overrides.filter (fun o => o.kind == .deeming)).length = 2'),
]
COMBOS = [
    ('combo_6_4_h_exempts_permit_prohibition', 'edgeExists rules "K1184-6.4-h" "7.1(b)" .exception = true'),
    ('combo_6_4_j_exempts_13_1_repair', 'edgeExists rules "K1184-6.4-j" "13.1" .exception = true'),
    ('combo_6_4_b_exempts_change_of_use_permit', 'edgeExists rules "K1184-6.4-b" "7.9" .exception = true'),
    ('combo_6_5_not_overridden_by_6_9', 'edgeExists rules "K1184-6.5" "6.9" .exception = false'),
    ('combo_6_5_no_edge_to_fragment_6_10', 'edgeExists rules "K1184-6.5" "6.10" .exception = false'),
    ('combo_6_4_a_excepts_part_19', 'edgeExists rules "K1184-6.4-a" "Part 19" .exception = true'),
    ('combo_4_5_anchor_excepts_successor_rule', '((rules.filter (fun r => r.sectionLabel == "4.5")).all (fun r => r.overrides.any (fun o => o.target == "4.2(b)" && o.kind == .exception && o.targetEncoded))) = true'),
    ('combo_6_5_yields_to_6_7', 'edgeExists rules "K1184-6.5" "6.7" .exception = true'),
    ('combo_6_5_yields_to_building_code', 'edgeExists rules "K1184-6.5" "the Building Code" .exception = true'),
    ('combo_5_2_permits_subject_to_purpose', '(edgeExists rules "K1184-5.2" "5.3" .subjectTo && edgeExists rules "K1184-5.2" "5.4(b)" .subjectTo) = true'),
    ('combo_9_1_subject_to_part_12', 'edgeExists rules "K1184-9.1" "12.1" .subjectTo = true'),
    ('combo_9_3_saves_owner_duty', 'edgeExists rules "K1184-9.3" "9.2(a)" .exception = true'),
    ('combo_12_3_saves_correction_power', 'edgeExists rules "K1184-12.3" "8.7(j)" .exception = true'),
    ('combo_32_5_defence_to_32_4', 'edgeExists rules "K1184-32.5" "32.4" .exception = true'),
    ('combo_32_6_limits_32_5', '(edgeExists rules "K1184-32.6-a" "32.5" .exception && edgeExists rules "K1184-32.6-b" "13.1" .exception) = true'),
    ('combo_8_7_subject_to_enactments', '(edgeExists rules "K1184-8.7-a" "applicable enactments" .subjectTo && edgeExists rules "K1184-8.7-j" "applicable enactments" .subjectTo) = true'),
]

# ---------------------------------------------------------------- source

HEADER = re.compile(r'^\s*BYLAW NO\. 11-84\s+PAGE \d+\s*$')
MARGIN = re.compile(r'^\(44-13\)\s+')
SEC = re.compile(r'^(\d{1,2}\.\d{1,2}(?:\.\d)?)\s+(\S.*)$')
PART = re.compile(r'^PART \d+\s')

# Source facts the brief asks to confirm, checked against the pinned text.
FACTS = [
    ('effective date on the cover', r'Effective Date\s+–\s+April 1, 2025'),
    ('amending Bylaw 44-13 effective July 29, 2025', r'Bylaw No\. 44-13\s+Consequential amendments due to adoption of\s+July 29, 2025'),
    ('34.1 in force April 1, 2025', r'34\.1\s+This bylaw shall be effective on April 1, 2025\.'),
    ('adopted March 4, 2025', r'ADOPTED this\s+4th\s+day of\s+March\s+2025'),
    ('third reading rescinded and amended February 25, 2025', r'THIRD READING AS AMENDED this 25th\s+day of\s+February\s+2025'),
    ('repeal of Bylaw No. 11-80, 2006', r'Building Regulations By-law No\. 11-80, 2006'),
]


def fetch():
    if not os.path.exists(PDF):
        os.makedirs(os.path.dirname(PDF), exist_ok=True)
        req = urllib.request.Request(SRC_URL, headers={'User-Agent': 'lean-canadian-law-rules/1.0'})
        with urllib.request.urlopen(req) as r, open(PDF, 'wb') as f:
            f.write(r.read())
    got = hashlib.sha256(open(PDF, 'rb').read()).hexdigest()
    if got != PDF_SHA256:
        raise SystemExit(f'{PDF}: SHA-256 {got} does not match the pinned {PDF_SHA256}; '
                         'the City has republished the consolidation. Re-read it before re-pinning.')
    subprocess.run(['pdftotext', '-layout', PDF, TXT], check=True)
    return open(TXT, encoding='utf-8').read()


def norm(s):
    s = s.replace('\u2019', "'").replace('\u2018', "'").replace('\u201c', '"').replace('\u201d', '"')
    return re.sub(r'\s+', ' ', s).strip()


def sections(text):
    """Split the bylaw into labelled sections ('1.1' to '34.1', with '8.5.1'
    and '8.5.2' as their own labels). Returns (sections, first page of each
    section, duplicate labels). A label printed twice (29.2, outside this
    slice) keeps one entry with both texts joined."""
    secs, page_of, dups = {}, {}, []
    cur, buf, page = None, [], 1

    def flush():
        if cur:
            secs[cur] = (secs[cur] + ' ' if cur in secs else '') + norm(' '.join(buf))
    for raw in text.split("\n"):
        page += raw.count('\f')
        raw = raw.replace('\f', '')
        if HEADER.match(raw):
            continue
        line = MARGIN.sub('', raw.strip())
        m = SEC.match(line)
        if m:
            flush()
            cur, buf = m.group(1), [m.group(2)]
            if cur in secs:
                dups.append(cur)
            page_of.setdefault(cur, page)
        elif PART.match(line) or line.startswith('READ A FIRST TIME'):
            flush(); cur, buf = None, []
        elif cur:
            buf.append(line)
    flush()
    return secs, page_of, dups


def in_scope(label):
    return label.split('.')[0] in SCOPE_PARTS or label in SCOPE_EXTRA


def main():
    text = fetch()
    errors = []
    pages = text.count('\f') + (0 if text.endswith('\f') else 1)
    if pages != 65:
        errors.append(f'expected 65 pages, found {pages}')
    for what, pat in FACTS:
        if not re.search(pat, text):
            errors.append(f'source fact not found: {what}')
    # The brief's core question: how the bylaw points at the Building Code.
    flat = norm(text)
    if '"Building Code" means' in flat or '"Building Code" is' in flat:
        errors.append('the bylaw now defines "Building Code"; revisit marked gap C1')
    if flat.count('British Columbia Building Code') != 2:
        errors.append('expected exactly two mentions of the "British Columbia Building Code" (Step Code definition, 21.3)')
    secs, page_of, dups = sections(text)
    if dups != ['29.2']:
        errors.append(f'duplicate section labels changed: {dups}')
    labels = list(secs)
    ids = [r['id'] for r in DATA]
    provisions = {r['provision'] for r in DATA}
    defs = [r['id'] for r in DATA if r['kind'] == 'definition']
    if len(ids) != len(set(ids)):
        errors.append('duplicate ids')
    for r in DATA:
        if r['kind'] not in KINDS:
            errors.append(f"{r['id']}: bad kind {r['kind']}")
        if r['section'] not in secs:
            errors.append(f"{r['id']}: section {r['section']} not in source")
            continue
        if not in_scope(r['section']):
            errors.append(f"{r['id']}: section {r['section']} is outside the slice scope")
        body = secs[r['section']]
        if norm(r['quote']) not in body:
            errors.append(f"{r['id']}: quote not a substring of section {r['section']}: {r['quote'][:70]}")
        for e in r['overrides']:
            if e['kind'] not in OKINDS:
                errors.append(f"{r['id']}: bad edge kind {e['kind']}")
            if norm(e['words']) not in body:
                errors.append(f"{r['id']}: edge words not in section {r['section']}: {e['words'][:60]}")
            e['targetEncoded'] = e['kind'] != 'deeming' and e['target'] in provisions
        for d in r['defLinks']:
            if d not in defs:
                errors.append(f"{r['id']}: unresolved defLink {d}")
        # Every rule that relies on the generic Building Code reference links
        # the 4.2(a) edition rule. The Step Code definition names the British
        # Columbia Building Code itself and is not a generic reference.
        uses_code = re.search(r'[Bb]uilding [Cc]ode', r['quote'] + ' '.join(r['conditions']))
        if uses_code and r['id'] not in (BC, STEP) and BC not in r['defLinks']:
            errors.append(f"{r['id']}: uses the Building Code but does not link {BC}")
        if r['kind'] in ('applicationGate', 'exemption', 'saving') and not r['conditions']:
            errors.append(f"{r['id']}: {r['kind']} rule with empty conditions")
    # Coverage: every in-scope source section carries at least one rule, and
    # the in-scope section list is the one this data was drafted against.
    encoded = {r['section'] for r in DATA}
    scoped = [lab for lab in labels if in_scope(lab)]
    for lab in scoped:
        if lab not in encoded and lab not in CHAPEAU_ONLY:
            errors.append(f'section {lab} has no rule')
    if len(scoped) != 85:
        errors.append(f'expected 85 in-scope source sections, found {len(scoped)}')
    if errors:
        raise SystemExit('\n'.join(errors))

    q = lambda x: json.dumps(x, ensure_ascii=False)
    name = lambda i: 'rule_' + re.sub(r'[^A-Za-z0-9]', '_', i)
    names = [name(r['id']) for r in DATA]
    if len(names) != len(set(names)):
        raise SystemExit('Lean names collide')
    L = ['-- Generated by tools/rules_kam-building-regulations-11-84.py; do not edit.',
         '-- Source: City of Kamloops Building Regulation Bylaw No. 11-84, 2025 (consolidated),',
         f'-- PDF SHA-256 {PDF_SHA256}.',
         'import CaLaw.Rules', '', 'set_option maxRecDepth 8192', 'set_option maxHeartbeats 0', '',
         f'namespace {NS}', '', 'open CaLaw.Rules', '',
         '/-- Section labels parsed from the pinned bylaw text (all 34 Parts): the structural layer for this slice. -/',
         f"def sectionLabels : List String := [{', '.join(q(x) for x in labels)}]",
         '/-- The source sections inside this slice\'s boundary. -/',
         f"def scopeLabels : List String := [{', '.join(q(x) for x in scoped)}]",
         f"def definitionIds : List String := [{', '.join(q(x) for x in defs)}]", '']
    for r, n in zip(DATA, names):
        L += [f'def {n} : Rule :=', f'  {{ id := {q(r["id"])},', f'    provision := {q(r["provision"])},',
              f'    sectionLabel := {q(r["section"])},', f'    kind := .{r["kind"]},', f'    actor := {q(r["actor"])},',
              f'    statement := {q(r["statement"])},', f'    conditions := [{", ".join(q(x) for x in r["conditions"])}],',
              '    overrides := [']
        L += [f'      {{ kind := .{e["kind"]}, target := {q(e["target"])}, targetEncoded := {str(e["targetEncoded"]).lower()}, '
              f'words := {q(e["words"])}, note := {q(e["note"])} }},' for e in r['overrides']]
        L += ['    ],', f'    quote := {q(r["quote"])},', '    formula := none,', '    amounts := [],',
              f'    defLinks := [{", ".join(q(x) for x in r["defLinks"])}] }}', '']
    L += [f'def rules : List Rule := [{", ".join(names)}]', '',
          'theorem ids_unique : idsUnique rules = true := by decide',
          'theorem sections_exist : sectionsExist sectionLabels rules = true := by decide',
          'theorem sections_in_scope : sectionsExist scopeLabels rules = true := by decide',
          'theorem provisions_match_sections : provisionsMatchSections rules = true := by decide',
          'theorem quotes_present : quotesPresent rules = true := by decide',
          'theorem overrides_resolve : overridesResolve rules = true := by decide',
          'theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide', '']
    L += [f'theorem {n} : {s} := by decide' for n, s in GOLDEN + COMBOS]
    L += ['', f'end {NS}', '']
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    open(SLICE, 'w').write('\n'.join(L))
    with open(OUT, 'w') as f:
        json.dump(DATA, f, ensure_ascii=False, indent=2)
        f.write('\n')
    edges = sum(len(r['overrides']) for r in DATA)
    resolved = sum(e['targetEncoded'] for r in DATA for e in r['overrides'])
    print(f'{BLOCK}: {len(DATA)} rules ({len(defs)} definitions), {edges} override edges '
          f'({resolved} resolved in block, {edges - resolved} marked unencoded), '
          f'{len(labels)} source sections ({len(scoped)} in scope); all quote, override-words, '
          'section, scope and source-fact checks pass')
    print(f"definition closure: {CLOSURE['count']} terms ({len(CLOSURE['encodedInBlock'])} encoded in block, "
          f"{len(CLOSURE['encodedEarlier'])} encoded earlier, {len(CLOSURE['gaps'])} gaps)")
    if '--pages' in sys.argv:
        for lab in scoped:
            print(lab, page_of[lab])


if __name__ == '__main__':
    main()
