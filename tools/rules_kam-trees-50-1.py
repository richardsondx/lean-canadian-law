#!/usr/bin/env python3
"""Generate the City of Kamloops Tree Protection Bylaw No. 50-1 rule slice.

Municipal pilot: the first non-federal source this generator pattern has
been pointed at. The source is the City's consolidation PDF, not Justice
Canada XML, so the structural layer here is the bylaw's own section list,
parsed from the pinned PDF's text layer (pdftotext -layout).
"""
# Drafter: Anthropic Claude (claude-opus-5-5), rule drafter, 2026-12-23.
# Readers: two second readings by separate model runs, Claude and GPT-6.3
#   Astra (via Codex), each checked this data file against the source and
#   docs/rule-shape.md; every finding was closed and re-judged by its reader.
#   The two-readings points E1-E12 went to a Layer 6 adjudication by a
#   third model family (Gemini Helium, via Antigravity): nine settled and
#   encoded, three (E1, E6, E11) left as marked contestable points. See
#   contributions/kam-trees-50-1/rules.md.
# Source: City of Kamloops, "Consolidated Bylaw No. 50-1" (Tree Protection
#   Bylaw No. 50-1, 2017, consolidated with Bylaws 50-2 and 44-13), fetched
#   2026-12-23 from https://kamloops.civicweb.net/document/8156 ;
#   PDF ModDate 2025-12-30; SHA-256 below. The City states the consolidation
#   "is not a legal document"; the originals were not consulted.
# Not registered in docs/rules-blocks.json: no central claim exists for this
#   block yet. Proposed in docs/proposals/kamloops-municipal-rules.md; the
#   review layers are in contributions/kam-trees-50-1/.
import hashlib, json, os, re, subprocess, sys, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_URL = 'https://kamloops.civicweb.net/document/8156'
PDF = os.path.join(ROOT, 'src-data/kamloops/50-1.pdf')
TXT = os.path.join(ROOT, 'src-data/kamloops/50-1.txt')
PDF_SHA256 = '5a6fe4e0ab610fb9d9ae8906eb52b179e808e4b9fb88c20a8526ab06b5fc6908'
SLICE = os.path.join(ROOT, 'CaLaw/Rules/KamTrees501.lean')
OUT = os.path.join(ROOT, 'results/kam-trees-50-1-rules.json')
BLOCK = 'kam-trees-50-1'
NS = 'CaLaw.Rules.KamTrees501'
KINDS = {'duty', 'prohibition', 'permission', 'power', 'definition', 'exemption',
         'penalty', 'applicationGate', 'saving'}
OKINDS = {'subjectTo', 'notwithstanding', 'forGreaterCertainty', 'exception', 'deeming'}


def R(i, p, k, a, s, q, c=(), o=(), d=()):
    return {'id': i, 'provision': p, 'section': re.split(r'\(', p)[0], 'kind': k,
            'actor': a, 'statement': s, 'conditions': list(c),
            'overrides': [{'kind': x, 'target': y, 'targetEncoded': False, 'words': w, 'note': n}
                          for x, y, w, n in o],
            'quote': q, 'formula': None, 'amounts': [], 'defLinks': list(d)}


def D(term, slug, s, q, d=()):
    return R(f'K501-2.1-{slug}', '2.1', 'definition', 'the bylaw', s, q,
             c=('Unless the context otherwise requires.',), d=d)


# Short names for definition rule ids.
AC, AO, BLVD, ARB, CITY, COUNCIL, CL, CUT, DIR, HAZ, PERSON, PL, RCA, RT, TREE, TCP, TDA, TPZ, TRA = (
    'K501-2.1-' + x for x in (
        'ACTUAL-COST', 'APPROVING-OFFICER', 'BOULEVARD', 'CERTIFIED-ARBORIST', 'CITY',
        'CITY-COUNCIL', 'CITY-LANDS', 'CUT-DOWN', 'DIRECTOR', 'HAZARDOUS-TREE', 'PERSON',
        'PRIVATE-LANDS', 'REPLACEMENT-COST-AMOUNT', 'REPLACEMENT-TREES', 'TREE',
        'TREE-CUTTING-PERMIT', 'TREE-DAMAGING-ACTIVITY', 'TREE-PROTECTION-ZONE',
        'TREE-RISK-ASSESSOR'))
DRIP, DBH = 'K501-SchA-DRIP-LINE', 'K501-SchA-DBH'

SCHA_OPEN = ('The Tree is on a Boulevard or other City Lands, and a potentially Tree-damaging Activity or '
             'construction or development activity is taking place adjacent to it (Schedule "A" opening sentence).')
SCHA_SITE = ('Trees are to be protected on a construction site (Schedule "A" second heading sentence), and the '
             'Tree is on a Boulevard or other City Lands: this part keeps the opening sentence\'s scope, which is '
             'also the only incorporation section 9.5 makes (escalation E4, settled for that reading by the '
             'Layer 6 adjudication).')
EX41 = 'The provisions of Section 4.1 shall not apply'
EX41_NOTE = ('Section 5.1 takes the listed trees out of both Section 4.1 prohibitions, on a Person\'s own '
             'Private Lands, for that Person and anyone acting for them there (escalation E10, settled by the '
             'Layer 6 adjudication). It does not reach Section 9.2 or Schedule "A".')

DATA = [
    # Enacting clauses. Section 3 (division list) is left out: it is an index and
    # neither imposes, permits nor changes anything. The repeal in section 2 is
    # carried as kind definition by convention (the rule shape has no repeal kind).
    R('K501-1', '1', 'permission', 'any Person',
      'This bylaw may be cited as the "Tree Protection Bylaw No. 50-1, 2017."',
      'This bylaw may be cited as the “Tree Protection Bylaw No. 50-1, 2017.”', d=(PERSON,)),
    R('K501-2', '2', 'definition', 'the bylaw',
      'Tree Protection Bylaw No. 24-35, 1998, and all its amendments are repealed.',
      'City of Kamloops Tree Protection Bylaw No. 24-35, 1998, and all amendments thereto, are hereby repealed.'),
    # Division One - Interpretation
    R('K501-1.1', '1.1', 'definition', 'the bylaw',
      'A reference to an enactment means a British Columbia enactment and its regulations, and a reference to a bylaw means a City of Kamloops Council enactment, in each case as amended, revised, consolidated or replaced from time to time.',
      'Any enactment referred to herein is a reference to an enactment of British Columbia and regulations thereto, as amended, revised, consolidated, or replaced from time to time'),
    R('K501-1.2', '1.2', 'definition', 'the bylaw',
      'A word or expression this bylaw does not define has its meaning under the Local Government Act, the Community Charter, the Interpretation Act, or successor legislation.',
      'Unless otherwise defined herein, all words or expressions used in this bylaw shall have the same meaning as defined in the Local Government Act, the Community Charter, the Interpretation Act, or any successor legislation',
      c=('The word or expression is not defined in this bylaw.',)),
    R('K501-1.3', '1.3', 'saving', 'the bylaw',
      'If a court of competent jurisdiction holds a provision invalid, that provision may be severed and the rest of the bylaw remains valid.',
      'such invalidity shall not affect the validity of the remaining portions of this bylaw',
      c=('A court of competent jurisdiction has held a provision of this bylaw invalid.',),
      o=(('exception', 'the remaining portions of this bylaw',
          'such invalidity shall not affect the validity of the remaining portions of this bylaw',
          'Severability: the saving preserves the validity of the provisions not held invalid.'),)),
    R('K501-1.4', '1.4', 'definition', 'the bylaw',
      'Headings are for convenience only and do not define or limit the scope or intent of any provision.',
      'The headings contained in this bylaw are for convenience only'),
    R('K501-1.5', '1.5', 'definition', 'the bylaw',
      'Schedule "A" forms part of the bylaw and is enforceable in the same manner as the bylaw.',
      'Schedule “A” is attached to and forms part of this bylaw and is enforceable in the same manner as this bylaw.'),
    # Division Two - Definitions (2.1)
    D('ACTUAL COST', 'ACTUAL-COST',
      'Actual Cost means, for work done by the City or its agents under this bylaw, all direct costs of the work plus 15% of those direct costs for administration and indirect costs.',
      'the value of all direct costs of work, including, without limitation, wages, contracted services, materials, and supplies plus an additional 15% of the value of such direct costs', d=(CITY,)),
    D('APPROVING OFFICER', 'APPROVING-OFFICER',
      'Approving Officer means the Person appointed by Council under the Land Titles Act, and includes that Person\'s deputy.',
      'means the Person duly appointed by Council in accordance with the Land Titles Act and includes that Person’s deputy', d=(PERSON,)),
    D('BOULEVARD', 'BOULEVARD',
      'Boulevard means the part of a highway between the curb line or lateral line of a roadway and the adjoining property or roadway, including curbs, sidewalks, slopes, ditches, flat lands and cycle paths.',
      'means that portion of a highway between the curb line or the lateral line of a roadway and the adjoining property or roadway'),
    D('CERTIFIED ARBORIST', 'CERTIFIED-ARBORIST',
      'Certified Arborist means a Person certified by the International Society of Arboriculture or the National Arborist Association, or certified as an Arborist Technician by the Industry Training Authority of BC.',
      'means a Person certified by the International Society of Arboriculture and/or the National Arborist Association', d=(PERSON,)),
    D('CITY', 'CITY', 'City means the City of Kamloops.', '“CITY” means the City of Kamloops.'),
    D('CITY COUNCIL', 'CITY-COUNCIL', 'City Council means the municipal Council of the City of Kamloops.',
      '“CITY COUNCIL” means the municipal Council of the City of Kamloops.'),
    D('CITY LANDS', 'CITY-LANDS',
      'City Lands means all land within the City\'s boundaries that is under the City\'s care, management or jurisdiction, or vested in, owned or held by the City.',
      'means all areas or lands within the municipal boundaries of the City of Kamloops that are under the care, management, or jurisdiction of the City of Kamloops', d=(CITY,)),
    D('CUT DOWN', 'CUT-DOWN',
      'Cut Down or Cutting means to cut down, kill or remove a Tree by any means, including pulling up, pushing, pulling over or otherwise felling it.',
      'means to cut down, kill, or remove a Tree by any means and includes to pull up, push, pull over, or otherwise fall a Tree', d=(TREE,)),
    D('DIRECTOR', 'DIRECTOR',
      'Director means the City\'s Parks, Recreation, and Cultural Services Director and any duly authorized delegate.',
      'means the Person appointed by the City as the Parks, Recreation, and Cultural Services Director and any duly authorized delegate', d=(PERSON, CITY)),
    D('HAZARDOUS TREE', 'HAZARDOUS-TREE',
      'Hazardous Tree means a Tree that the Director, taking into account a Certified Arborist\'s information, has determined is a hazard to the safety of Persons on City Lands, or is damaging or interfering with, or likely to damage or interfere with, City improvements, roads, sidewalks, pathways or utility infrastructure, or private utility infrastructure on, over or under a Boulevard or City Lands.',
      'the Director, taking into account information provided by a Certified Arborist, has determined to be a hazard to the safety of Persons on city Lands',
      d=(TREE, DIR, ARB, PERSON, CL, BLVD, CITY)),
    D('PERSON', 'PERSON',
      'Person includes a natural person, company, corporation, partnership, firm, association, society or party, and the personal or other legal representatives of a Person to whom the context can apply according to law.',
      'includes a natural Person, a company, corporation, partnership, firm, association, society, or party'),
    D('PRIVATE LANDS', 'PRIVATE-LANDS', 'Private Lands means all land within the City\'s boundaries that is not City Lands.',
      'means all lands within the municipal boundaries of the City of Kamloops that are not City Lands.', d=(CL, CITY)),
    D('REPLACEMENT COST AMOUNT', 'REPLACEMENT-COST-AMOUNT',
      'Replacement Cost Amount means the Actual Cost of planting Replacement Trees, as the Director determines under the Guide for Plant Appraisal (9th edition or its replacement), plus the Director\'s estimate of the Actual Cost of maintaining them for one year.',
      'the estimated Actual Cost of maintaining the Replacement Trees for a period of one (1) year, as determined by the Director.',
      d=(AC, RT, DIR)),
    D('REPLACEMENT TREES', 'REPLACEMENT-TREES',
      'Replacement Trees means two replacement Trees for each Tree Cut Down in contravention, planted as close as viably possible to the same location, of a species and size the Director determines, and generally of the largest stock that can viably be planted.',
      'means two (2) replacement Trees for each Tree that is Cut Down in contravention', d=(TREE, CUT, DIR)),
    D('TREE', 'TREE',
      'Tree means a member of any coniferous or deciduous species with one or more self-supporting trunks or stems, including its roots, branches, trunk or stems, crown, or any part of it.',
      'means a member of any coniferous or deciduous species having one or more self-supporting trunks/stems'),
    D('TREE CUTTING PERMIT', 'TREE-CUTTING-PERMIT',
      'Tree Cutting Permit means a permit issued under Division Six by the Parks, Recreation, and Cultural Services Department allowing the Cutting, removal and replacement of Trees under the permit\'s conditions.',
      'means a Tree Cutting Permit issued pursuant to Division Six of this bylaw', d=(CUT, TREE, CITY)),
    D('TREE-DAMAGING ACTIVITY', 'TREE-DAMAGING-ACTIVITY',
      'Tree-damaging Activity means any activity that causes a Tree to die, or to decline so that it will die sooner than it otherwise would, including girdling, ringing, poisoning or damaging the trunk; removing bark, denting or gouging; excessive pruning, crown raising or topping, or pruning not in accordance with the Standards for Tree Care Operations in the most recent edition of ANSI A300, as amended or replaced from time to time; and, inside a Tree Protection Zone, cutting, damaging or undermining roots, placing fill, building materials or asphalt, depositing concrete washout or other liquid or chemical substances harmful to a Tree, operating trucks, backhoes, excavators or other heavy equipment over the roots, constructing or placing a building or structure, removing soil, and blasting (inside or outside the zone) so as to damage roots or disturb soil in the zone. The list is not exhaustive.',
      'means any activity or action that causes a Tree to die or to decline in health to the extent that it will die sooner than it would have had the activity or action not occurred',
      d=(TREE, TPZ)),
    D('TREE PROTECTION ZONE', 'TREE-PROTECTION-ZONE',
      # The bylaw sets no formula for the zone; Schedule "A" separately sets a construction fencing setback.
      'Tree Protection Zone means the area around a Tree, including at least the canopy and root zone, as the Director determines.',
      'means the area around a Tree, including, but not limited to, the area occupied by the canopy and root zone and is to be determined by the Director.',
      d=(TREE, DIR)),
    D('TREE RISK ASSESSOR', 'TREE-RISK-ASSESSOR',
      'Tree Risk Assessor means a Certified Arborist with a current Tree Risk Assessment Qualification from the International Society of Arboriculture.',
      'means a Certified Arborist who has obtained a current Tree Risk Assessment Qualification from the International Society of Arboriculture.', d=(ARB,)),
    # Division Three - Delegation
    R('K501-3.1', '3.1', 'power', 'the Director',
      'The Director may carry out and enforce the provisions of this bylaw under authority delegated by City Council.',
      'City Council hereby delegates authority to the Director for the purposes of carrying out and enforcing the provisions of this bylaw.',
      d=(COUNCIL, DIR)),
    # Division Four - Prohibitions
    R('K501-4.1-a', '4.1(a)', 'prohibition', 'any Person',
      'No Person may Cut Down a Tree, on any land in the City, or permit a Tree to be Cut Down, unless the Person is exempt under Division Five for that Tree, holds a Tree Cutting Permit that specifically permits the Cutting and strictly complies with it and the bylaw, or is complying with a Director\'s Division Seven requirement to Cut Down a Hazardous Tree.',
      'Cut Down any Tree or permit a Tree to be Cut Down',
      c=('Exception (i): the Person is not specifically exempt under Division Five with respect to the Tree.',
         'Exception (ii): the Person has not first obtained a Tree Cutting Permit that specifically permits the Person to Cut Down a Tree, or does not strictly comply with all its terms and conditions and the bylaw.',
         'Exception (iii): the Person is not complying with a requirement of the Director to Cut Down a Hazardous Tree under Division Seven.'),
      o=(('exception', '5.1(a)', 'is specifically exempt from these prohibitions in accordance with Division Five of this bylaw',
          'Division Five comprises 5.1(a)-(h) and 5.2; the one phrase carries an edge to each encoded paragraph.'),
         *[('exception', f'5.1({x})', 'is specifically exempt from these prohibitions in accordance with Division Five of this bylaw', '') for x in 'bcdefgh'],
         ('exception', '5.2', 'is specifically exempt from these prohibitions in accordance with Division Five of this bylaw', ''),
         ('exception', '6.2', 'has first obtained a Tree Cutting Permit that specifically permits the Person to Cut Down a Tree',
          'The permit must be obtained first, and the Person must strictly comply with all its terms and the bylaw.'),
         ('exception', '7.1', 'is complying with a requirement of the Director to Cut Down a Hazardous Tree in accordance with Division Seven of this bylaw',
          'Only compliance with a Director\'s Division Seven requirement qualifies.')),
      d=(PERSON, CUT, TREE, TCP, DIR, HAZ)),
    R('K501-4.1-b', '4.1(b)', 'prohibition', 'any Person',
      'No Person may undertake a Tree-damaging Activity or permit one to occur, unless the Person is exempt under Division Five for that Tree, has first obtained a Tree Cutting Permit that covers the activity and strictly complies with all its terms and conditions and the provisions of this bylaw, or is complying with a Director\'s Division Seven requirement to Cut Down a Hazardous Tree.',
      'undertake any Tree-damaging Activity or permit any Tree-damaging Activity to occur',
      c=('Exception (i): the Person is not specifically exempt under Division Five with respect to the Tree.',
         'Exception (ii): the Person has not first obtained a Tree Cutting Permit that permits the Person to Cut Down the Tree or covers the Tree-damaging Activity, or does not strictly comply with all its terms and conditions and the bylaw. Read with section 6.5, a permit that covers the activity satisfies route (ii) (escalation E7, settled by the Layer 6 adjudication).',
         'Exception (iii): the Person is not complying with a requirement of the Director to Cut Down a Hazardous Tree under Division Seven.'),
      o=(('exception', '5.1(a)', 'is specifically exempt from these prohibitions in accordance with Division Five of this bylaw',
          'Division Five comprises 5.1(a)-(h) and 5.2; the one phrase carries an edge to each encoded paragraph.'),
         *[('exception', f'5.1({x})', 'is specifically exempt from these prohibitions in accordance with Division Five of this bylaw', '') for x in 'bcdefgh'],
         ('exception', '5.2', 'is specifically exempt from these prohibitions in accordance with Division Five of this bylaw', ''),
         ('exception', '6.2', 'has first obtained a Tree Cutting Permit that specifically permits the Person to Cut Down a Tree',
          'The permit must be obtained before the act. Read literally, the exception names only a permit to Cut Down a Tree. Read with section 6.5, which contemplates a permit covering Tree-damaging Activity, a permit that covers the activity satisfies route (ii) (escalation E7, settled by the Layer 6 adjudication).'),
         ('exception', '7.1', 'is complying with a requirement of the Director to Cut Down a Hazardous Tree in accordance with Division Seven of this bylaw', '')),
      d=(PERSON, TDA, TCP, CUT, TREE, DIR, HAZ)),
    R('K501-4.2', '4.2', 'prohibition', 'any Person',
      'No Person may cause or allow leaves or debris from a Tree to accumulate on a roadway or lane adjoining Private Lands or a Boulevard.',
      'No Person shall cause or allow leaves or debris from a Tree to accumulate on roadway or lane adjoining Private Lands or a Boulevard.',
      d=(PERSON, TREE, PL, BLVD)),
    R('K501-4.3', '4.3', 'prohibition', 'any Person',
      'No Person may cause or allow roots of a Tree on Private Lands to damage or interfere with City improvements, roads, sidewalks, pathways or utility infrastructure, or private utility infrastructure on, over or under a Boulevard or City Lands. A Tree is located on Private Lands if 50% or more of its trunk is on Private Lands.',
      'No Person shall cause or allow roots from a Tree located on Private Lands to damage or interfere with City improvements',
      o=(('deeming', 'location of a Tree on Private Lands',
          'a Tree shall be considered to be located on Private Lands if fifty percent (50%) or more of its trunk is located on Private Lands',
          'Location rule for straddling trunks; the same rule is restated in section 11.1.'),),
      d=(PERSON, TREE, PL, BLVD, CL, CITY)),
    # Division Five - Exemptions
] + [
    R(f'K501-5.1-{p}', f'5.1({p})', 'exemption', 'a Person on their own Private Lands, or a Person acting for them there', s, q,
      c=('The Person is on their own Private Lands, or is acting for that owner there (escalation E10, settled), and the Tree (including its limbs) is on those Private Lands.',) + extra,
      o=(('exception', '4.1(a)', EX41, EX41_NOTE if p == 'a' else ''), ('exception', '4.1(b)', EX41, '')),
      d=(PERSON, PL, TREE) + dl)
    for p, s, q, extra, dl in [
        ('a', 'Section 4.1 does not apply to a Tree that a Tree Risk Assessor has determined is hazardous and presents an immediate danger to the safety of Persons, or is likely to damage City Lands or Private Lands.',
         'Hazardous and present an immediate danger to the safety of Persons or are likely to damage City Lands or Private Lands, as determined by a Tree Risk Assessor',
         ('A Tree Risk Assessor has determined that the Tree is hazardous and presents an immediate danger to the safety of Persons, or is likely to damage City Lands or Private Lands.',), (TRA, CL)),
        ('b', 'Section 4.1 does not apply to a Tree on land defined as "managed forest land" in the Assessment Act.',
         'Located on lands defined as “managed forest land” in the Assessment Act',
         ('The Tree is on land that is "managed forest land" as defined in the Assessment Act.',), ()),
        ('c', 'Section 4.1 does not apply to a Tree that is both less than 5 m tall and less than 10 cm in diameter.',
         'Less than five metres (5 m) in height and less than ten centimetres (10 cm) in diameter',
         ('The Tree is less than 5 m in height and less than 10 cm in diameter; both limits are strict and both must be met.', 'Contestable point (E6, left open by the Layer 6 adjudication): the bylaw does not say where diameter is measured for this paragraph; the dbh footnote is in Schedule "A".'), ()),
        ('d', 'Section 4.1 does not apply to a Tree on a parcel of less than 2 hectares that is zoned Residential under the City\'s Zoning Bylaw.',
         'Located on parcels of land less than two hectares (2 ha) in size and zoned Residential in accordance with the City’s Zoning Bylaw',
         ('The Tree is on a parcel of less than 2 hectares that is zoned Residential under the City\'s Zoning Bylaw; both must be met.',), (CITY,)),
        ('e', 'Section 4.1 does not apply to a Tree on land undergoing development for which the Approving Officer has given preliminary or final subdivision approval, or the City has issued a Development Permit or Building Permit, to the extent the approved work requires Trees to be Cut Down.',
         'to the extent that in order to be carried out, the approved subdivision, development, or building requires Trees to be Cut Down',
         ('The land is undergoing development under a preliminary or final subdivision approval by the Approving Officer, or a Development Permit or Building Permit issued by the City.',
          'The exemption extends only to the Trees whose Cutting the approved subdivision, development or building requires in order to be carried out.'), (AO, CUT, CITY)),
        ('f', 'Section 4.1 does not apply to a Tree that the Approving Officer or the Building and Engineering Development Manager has requested be Cut Down under the City\'s Urban/Wildland Interface Policy.',
         'Requested to be Cut Down by the Approving Officer or the Building and Engineering Development Manager in accordance with the City\'s Urban/Wildland Interface Policy',
         ('The Approving Officer or the Building and Engineering Development Manager has requested that the Tree be Cut Down in accordance with the City\'s Urban/Wildland Interface Policy.',), (AO, CUT, CITY)),
        ('g', 'Section 4.1 does not apply to a Tree in a watercourse where a Person (not necessarily the owner) has obtained a permit to Cut Down the Tree under the City\'s Watercourses Regulations Bylaw.',
         'Located in a watercourse where a Person has obtained a permit to Cut Down the Tree(s) in accordance with the City’s Watercourses Regulations Bylaw',
         ('The Tree is located in a watercourse, and a Person has obtained a permit under the City\'s Watercourses Regulations Bylaw to Cut Down it.',), (CUT, CITY)),
        ('h', 'Section 4.1 does not apply to Russian olive (Elaeagnus angustifolia), Siberian elm (Ulmus pumila) or Tree of Heaven (Ailanthus altissima).',
         'Any of the following invasive species',
         ('The Tree is a Russian olive (Elaeagnus angustifolia), a Siberian elm (Ulmus pumila) or a Tree of Heaven (Ailanthus altissima).',), ()),
    ]
] + [
    R('K501-5.2-A', '5.2', 'exemption', 'the City, or any Person carrying out work under the authority of the City',
      'The bylaw does not apply to work carried out by or under the authority of the City on City Lands, to the installation, repair or maintenance of any public works or service carried out by or under the authority of the City, or to the Cutting Down or removal of a portion of a Hazardous Tree carried out by or under the authority of the City in accordance with this bylaw. Whenever the City proposes to Cut Down a Tree or carry out a Tree-damaging Activity, the proposed work must first be reviewed and approved by the Director (K501-5.2-B).',
      'The provisions of this bylaw shall not apply to work carried out by or under the authority of the City on City Lands',
      c=('The work is carried out by or under the authority of the City.',
         'The work is one of: (1) work on City Lands; (2) the installation, repair or maintenance of a public works or service; or (3) the Cutting Down or removal of a portion of a Hazardous Tree in accordance with this bylaw.',
         'Where the City proposes to Cut Down a Tree or carry out a Tree-damaging Activity, the Director has first reviewed and approved the proposed work.'),
      o=(('exception', 'this bylaw', 'The provisions of this bylaw shall not apply',
          'Whole-bylaw exemption for City work, subject to the Director review proviso (K501-5.2-B). The edges that follow name the main encoded provisions it reaches, not all of them. It reaches 9.3, so approved work under City authority need not be done by the Department itself (escalation E3). It does not reach 9.4: the cost-sharing precondition governs exactly the City work 9.3 requests, so the specific rule prevails (escalation E2). Both settled by the Layer 6 adjudication.'),
         ('exception', '4.1(a)', 'The provisions of this bylaw shall not apply', ''),
         *[('exception', t, 'The provisions of this bylaw shall not apply', '') for t in (
             '4.1(b)', '4.2', '4.3', '9.2', '9.3')],
         *[('exception', t, 'The provisions of this bylaw shall not apply', '') for t in (
             '9.5', '10.1(a)', '10.1(b)', '11.1', '12.1')],
         *[('exception', f'SchA({n})', 'The provisions of this bylaw shall not apply', '') for n in range(1, 16)]),
      d=(CITY, CL, CUT, HAZ, TREE, TDA, DIR, PERSON)),
    R('K501-5.2-B', '5.2', 'applicationGate', 'the Director (review and approval); the City as proposer',
      'Whenever the City proposes to Cut Down a Tree or carry out a Tree-damaging Activity, the proposed work must first be reviewed and approved by the Director. The section 5.2 exemption reaches that work only after this review and approval. The text does not say that approval must be given.',
      'whenever it is proposed by the City to Cut Down a Tree or carry out a Tree-damaging Activity, the proposed work shall first be reviewed and approved by the Director',
      c=('The City proposes to Cut Down a Tree or carry out a Tree-damaging Activity.',),
      o=(('exception', '5.2', 'provided that whenever it is proposed by the City to Cut Down a Tree or carry out a Tree-damaging Activity',
          'Proviso to the City-work exemption, K501-5.2-A: proposed Cutting or Tree-damaging Activity is exempt only after Director review and approval.'),),
      d=(CITY, CUT, TREE, TDA, DIR)),
    # Division Six - Tree Cutting Permits
    R('K501-6.1-a', '6.1(a)', 'duty', 'an applicant for a Tree Cutting Permit',
      'An application for a Tree Cutting Permit must be made to the Director on the Director\'s form, with the non-refundable fee set by Fees and Charges Bylaw No. 44-14.',
      'Every application for a Tree Cutting Permit shall be made to the Director on the application form determined by the Director',
      c=('The fee amount is set in Fees and Charges Bylaw No. 44-14 and is not encoded here.',),
      d=(TCP, DIR)),
    R('K501-6.1-b', '6.1(b)', 'exemption', 'an applicant for a Tree Cutting Permit',
      'No Tree Cutting Permit fee is charged for Hazardous Trees under Division Seven.',
      'There shall be no Tree Cutting Permit fee charged in respect of Hazardous Trees pursuant to Division Seven of this bylaw.',
      c=('The permit is in respect of a Hazardous Tree.', 'The Hazardous Tree is dealt with pursuant to Division Seven.'),
      o=(('exception', '6.1(a)', 'There shall be no Tree Cutting Permit fee charged',
          'Removes the 6.1(a) fee for Division Seven Hazardous Trees; the application duty itself stands.'),),
      d=(TCP, HAZ)),
    R('K501-6.1-c', '6.1(c)', 'duty', 'an applicant for a Tree Cutting Permit',
      'A separate Tree Cutting Permit is required for each parcel or property affected.',
      'A separate Tree Cutting Permit shall be required for each parcel or property affected.', d=(TCP,)),
    R('K501-6.2', '6.2', 'power', 'the Director',
      'On receiving an application and the required fee, the Director may, in their discretion, issue a permit, refuse it, or issue it subject to terms and conditions the Director considers appropriate.',
      'may, at his or her discretion, issue a permit, refuse to issue a permit, or issue a permit subject to such terms and conditions as may be deemed appropriate',
      c=('An application for a Tree Cutting Permit has been received with the required fee.',), d=(DIR, TCP)),
    R('K501-6.3-a', '6.3(a)', 'power', 'the Director', 'In considering an application, the Director may inspect the site where the Trees are located.',
      'inspect the site upon which the Trees are located', c=('The Director is considering a Tree Cutting Permit application.',), d=(DIR, TREE, TCP)),
    R('K501-6.3-b', '6.3(b)', 'power', 'the Director',
      'In considering an application, the Director may require more information at the applicant\'s cost, including a site plan, a Tree location plan, a contour plan, a geotechnical report identifying the impact of the proposed Tree removal, or a report by a Certified Arborist, landscape architect, professional forester or other qualified professional identifying the impact of the proposed Tree Cutting or removal.',
      'require the applicant to submit more information at the applicant\'s cost',
      c=('The Director is considering a Tree Cutting Permit application.', 'The listed items are examples; the list is not exhaustive.'),
      d=(DIR, ARB, TREE, TCP, CUT)),
    R('K501-6.3-c', '6.3(c)', 'power', 'the Director', 'In considering an application, the Director may refer it to other City departments or government agencies for input.',
      'refer the application to other City departments or government agencies for their input', c=('The Director is considering a Tree Cutting Permit application.',), d=(DIR, CITY, TCP)),
    R('K501-6.4', '6.4', 'power', 'the Director',
      'The Director may, in their discretion, refuse a Tree Cutting Permit for any reason, including where the Trees are on slopes of 30% or greater; are within a riparian area (as defined in the Riparian Areas Regulation), unless a development permit under the City\'s Riparian Areas Regulation Development Permit Area Guidelines authorizes development there that requires Trees to be Cut Down; are within a 7.5 m buffer abutting an established neighbourhood; or where large stands of Trees will be clear-cut, creating a significant visual impact or affecting wildlife habitat.',
      'refuse to issue a Tree Cutting Permit for any reason',
      c=('The Director is considering a Tree Cutting Permit application.',
         'The listed grounds are examples; the Director may refuse for any reason.',
         'Ground (b) does not apply where a development permit has been issued under the City\'s Riparian Areas Regulation Development Permit Area Guidelines authorizing development in the riparian area that requires Trees to be Cut Down.'),
      d=(DIR, TCP, TREE, CUT, CITY)),
    R('K501-6.5', '6.5', 'prohibition', 'any Person',
      'Where a Tree Cutting Permit is issued, the Trees it identifies may be Cut Down, and any Tree-damaging Activity undertaken, only strictly in accordance with the permit.',
      'may only be Cut Down strictly in accordance with the Tree Cutting Permit',
      c=('The Director has issued a Tree Cutting Permit.',), d=(DIR, TCP, TREE, CUT, TDA, PERSON)),
    # Division Seven - Removal of Hazardous Trees
    R('K501-7.1-A', '7.1', 'duty', 'the Director',
      'If the Director determines a Tree on Private Lands is a Hazardous Tree, the Director must forthwith notify the owner in writing of that condition and require the owner to have the Hazardous Tree Cut Down, or a portion of it removed, within 21 days from the date of delivery of the notice. For a mailed notice, delivery is the deemed receipt date in K501-7.1-C.',
      'the Director shall forthwith notify the owner of the Private Lands in writing of such condition and require that the owner have such Hazardous Tree Cut Down',
      c=('The Tree is growing or standing on Private Lands.', 'The Director has determined it is a Hazardous Tree.'),
      d=(DIR, TREE, PL, HAZ, CUT)),
    R('K501-7.1-B', '7.1', 'definition', 'the bylaw',
      'A Division Seven notice is validly given if delivered by personal service, or by registered mail to the owner\'s most recent address on the current assessment roll.',
      'A notice under this division shall be deemed to be validly given if delivered by personal service or by registered mail',
      c=('The notice is delivered by personal service, or by registered mail to the owner\'s most recent address on the current assessment roll.',),
      o=(('deeming', 'valid service of a Division Seven notice',
          'A notice under this division shall be deemed to be validly given',
          'Deems service valid by either method.'),)),
    R('K501-7.1-C', '7.1', 'definition', 'the bylaw',
      'A Division Seven notice sent by registered mail is received five business days after posting.',
      'If the notice is sent by registered mail, it shall be deemed to be received five (5) business days after the date of posting.',
      c=('The Division Seven notice is sent by registered mail.',),
      o=(('deeming', 'date of receipt of a mailed Division Seven notice',
          'it shall be deemed to be received five (5) business days after the date of posting',
          'Fixes the receipt date for a mailed notice. It starts both the 21-day removal period in 7.1 and the 14-day reconsideration period in 8.2(a) (escalation E9, settled by the Layer 6 adjudication: deemed receipt fixes delivery).'),)),
    R('K501-7.2', '7.2', 'power', 'the Director',
      'If the owner does not Cut Down, or remove a portion of, the Hazardous Tree as required within the 7.1 period, the Director may, without further notice, ask City Council to impose a remedial action requirement under Part 3, Division 12 of the Community Charter. Without limiting that requirement, it may require the owner to Cut Down or remove a portion of the Hazardous Tree and permit the City to do so at the owner\'s cost if the owner does not comply by the date specified for compliance in the requirement, a date distinct from the 21-day period in 7.1.',
      'may, without further notice to the owner, request that City Council impose a remedial action requirement',
      c=('The owner has not complied within the period in section 7.1.',), d=(DIR, COUNCIL, CUT, HAZ, CITY, TREE)),
    # Division Eight - Reconsideration
    R('K501-8.1', '8.1', 'permission', 'a Person subject to a section 6.4 or 7.1 decision',
      'A Person subject to the Director\'s decision under section 6.4 (refusal of a permit) or section 7.1 (hazardous tree notice) may ask Council to reconsider it by a written request to the Corporate Officer under section 8.2.',
      'may request that Council reconsider the decision by submitting a written request for reconsideration',
      c=('The decision is a refusal of a Tree Cutting Permit or a section 7.1 notice. Every refusal is a section 6.4 refusal, since 6.4 covers refusal for any reason (escalation E8, settled by the Layer 6 adjudication). Permit conditions under section 6.2 are not listed.',),
      o=(('subjectTo', '8.2(a)', 'in accordance with Section 8.2 of this bylaw', 'The request must meet the 8.2(a) form and time limit.'),
         ('subjectTo', '8.2(b)', 'in accordance with Section 8.2 of this bylaw', 'The request must include the 8.2(b) particulars.')),
      d=(PERSON, DIR, CITY)),
    R('K501-8.2-a', '8.2(a)', 'duty', 'a Person requesting reconsideration',
      'A request must be in writing to the Corporate Officer within 14 days of the owner\'s receipt of the 7.1 notice, or within 14 days of receiving notice that the Director is refusing a permit under 6.4.',
      'be submitted in writing to the Corporate Officer within fourteen (14) days', d=(PERSON, DIR, TCP)),
    R('K501-8.2-b', '8.2(b)', 'duty', 'a Person requesting reconsideration',
      'A request must include the applicant\'s delivery address, the particulars of the Trees involved, and the reason for seeking reconsideration.',
      'include the address for delivery of the Person applying for reconsideration', d=(PERSON, TREE, DIR)),
    R('K501-8.3', '8.3', 'duty', 'the Corporate Officer',
      'On receiving a written request, the Corporate Officer must schedule the time, date and place for Council to hear it.',
      'the Corporate Officer shall schedule the time, date, and place for Council to hear the matter.',
      c=('The Corporate Officer has received a written request for reconsideration.',)),
    R('K501-8.4-A', '8.4', 'permission', 'the applicant', 'At the hearing, the applicant may address Council.',
      'the applicant may address Council', c=('A reconsideration hearing is being held.',)),
    R('K501-8.4-B', '8.4', 'power', 'Council',
      'At the hearing, Council may question the applicant and may have the Director present to be questioned by Council and the applicant.',
      'Council may question the applicant and have the Director present to be questioned by Council and the applicant.',
      c=('A reconsideration hearing is being held.',), d=(DIR,)),
    R('K501-8.5', '8.5', 'power', 'Council', 'On reconsideration, Council may confirm, set aside or alter the Director\'s decision as it considers appropriate.',
      'Council may confirm, set aside, or alter the decision as it may deem appropriate in the circumstances.',
      c=('Council is reconsidering a decision made by the Director.',), d=(DIR,)),
    # Division Nine - Boulevard Trees
    R('K501-9.1', '9.1', 'duty', 'the owner or occupant of Private Lands adjoining a Boulevard',
      'The owner or occupant of Private Lands adjoining a Boulevard must water the Trees on that adjoining Boulevard.',
      'The owner or occupant of Private Lands adjoining a Boulevard shall water the Trees on the Boulevard adjoining the Private Lands.',
      d=(PL, BLVD, TREE)),
    R('K501-9.2', '9.2', 'prohibition', 'any Person',
      'No Person may Cut Down, plant, prune or spray any Tree, or undertake any Tree-damaging Activity, on a Boulevard. The section 5.1 exemptions do not apply to this prohibition; section 5.2 (City work) does.',
      'No Person shall Cut Down, plant, prune, or spray any Tree or undertake any Tree-damaging Activity on any Boulevard.',
      d=(PERSON, CUT, TREE, TDA, BLVD)),
    R('K501-9.3-A', '9.3', 'power', 'the Parks, Recreation, and Cultural Services Department',
      'Only the City\'s Parks, Recreation, and Cultural Services Department may plant, prune, spray or Cut Down Trees on Boulevards or undertake Tree-damaging Activity there.',
      'shall only be undertaken by the City’s Parks, Recreation, and Cultural Services Department',
      d=(CUT, TREE, BLVD, TDA, CITY)),
    R('K501-9.3-B', '9.3', 'duty', 'any Person requesting Boulevard tree work',
      'Any request for Boulevard tree work must be made to the Parks, Recreation, and Cultural Services Department, which evaluates it and takes any appropriate action.',
      'Any requests in this regard shall be made to the Parks, Recreation, and Cultural Services Department',
      d=(BLVD, TREE, CUT, TDA)),
    R('K501-9.4-A', '9.4', 'prohibition', 'the City',
      'Where the City is asked under 9.3 to Cut Down a Tree that the City did not plant, that self-seeded, or that straddles the property line, the City must not undertake the work before a cost-sharing agreement between the City and the owner of the adjacent Private Lands is entered into.',
      'any work shall be undertaken only after the entering into of a cost-sharing agreement between the City and the owner of adjacent Private Lands',
      c=('The City has been asked to Cut Down the Tree under section 9.3.', 'The Tree was not planted by the City, self-seeded, or straddles the property line.'),
      o=(('exception', '9.3', 'any work shall be undertaken only after the entering into of a cost-sharing agreement',
          'Restricts the Department\'s 9.3 power for the listed trees until a cost-sharing agreement exists.'),),
      d=(CITY, CUT, TREE, PL)),
    R('K501-9.4-B', '9.4', 'duty', 'the City',
      'Under a 9.4 cost-sharing agreement, the City and the adjacent owner each pay a portion of the Actual Cost. The City must calculate those portions taking into account the percentages of the Tree on the Boulevard and on the Private Lands, respectively.',
      'Such costs shall be calculated by the City taking into account the percentages of the Tree on the Boulevard and on Private Lands, respectively.',
      c=('A 9.4 cost-sharing agreement applies to the work.',), d=(AC, CITY, TREE, BLVD, PL)),
    R('K501-9.4-C', '9.4', 'power', 'the City',
      'If the City must determine the exact location of the property line, it may obtain a survey.',
      'in which case, the City may obtain a survey',
      c=('The City is required to determine the exact location of the property line.',), d=(CITY,)),
    R('K501-9.4-D', '9.4', 'duty', 'the City',
      'The City bears the cost of a survey it obtains under 9.4.',
      'the City will bear the cost of such survey.',
      c=('The City has obtained a survey to locate the property line.',), d=(CITY,)),
    R('K501-9.5', '9.5', 'duty', 'a Person undertaking excavation or construction on the adjacent Private Lands (inferred; the section is passive, and Schedule "A" places the protection measures on the Person undertaking construction)',
      'Trees on a Boulevard or other City Lands that are near, or may be affected by, excavation or construction of a building, structure, street or utility works on adjacent Private Lands must be protected under the Tree Protection Guidelines in Schedule "A".',
      'shall be protected in accordance with the Tree Protection Guidelines as set out in Schedule “A”.',
      c=('The Tree is located on a Boulevard or otherwise on City Lands.',
         'The Tree is near to, or may be affected by, excavation or construction of a building, structure, street or utility works occurring on adjacent Private Lands.'),
      d=(TREE, BLVD, CL, PL)),
    # Division Ten - Replacement Trees
    R('K501-10.1-a', '10.1(a)', 'duty', 'a Person who commits an act, or permits an act or thing to be done, in contravention of this bylaw',
      'In addition to any other offence or penalty, a Person who commits an act, or permits an act or thing to be done, in contravention of this bylaw that "attributes to" or results in a Tree on Private Lands being Cut Down must, within 21 days of written notice from the Director, plant Replacement Trees on those Private Lands and maintain them for one year.',
      'plant Replacement Trees on those Private Lands',
      c=('The Person committed an act, or permitted an act or thing to be done, in contravention of this bylaw.',
         'The contravention contributes to or results in a Tree being Cut Down. The source\'s "attributes to" is read as "contributes to" (escalation E5, settled by the Layer 6 adjudication).',
         'The Tree Cut Down was on Private Lands.', 'The Director has given written notice; the 21 days run from receipt.'),
      d=(PERSON, TREE, CUT, DIR, PL, RT)),
    R('K501-10.1-b', '10.1(b)', 'duty', 'a Person who commits an act, or permits an act or thing to be done, in contravention of this bylaw',
      'In addition to any other offence or penalty, a Person who commits an act, or permits an act or thing to be done, in contravention of this bylaw that "attributes to" or results in a Tree on City Lands being Cut Down must, within 21 days of written notice from the Director, pay the City the Replacement Cost Amount, to be used to plant and maintain Replacement Trees on the City Lands affected.',
      'pay the Replacement Cost Amount to the City',
      c=('The Person committed an act, or permitted an act or thing to be done, in contravention of this bylaw.',
         'The contravention contributes to or results in a Tree being Cut Down. The source\'s "attributes to" is read as "contributes to" (escalation E5, settled by the Layer 6 adjudication).',
         'The Tree Cut Down was on City Lands.', 'The Director has given written notice; the 21 days run from receipt.'),
      d=(PERSON, TREE, CUT, DIR, CL, RCA, RT, CITY)),
    R('K501-10.1-b-USE', '10.1(b)', 'duty', 'the City',
      'The City must use a Replacement Cost Amount paid under 10.1(b) to plant and maintain Replacement Trees on the City Lands affected.',
      'to be used by the City to plant and maintain Replacement Trees on the City Lands affected.',
      # Read as a duty from "to be used by the City"; the text has no "shall".
      c=('A Replacement Cost Amount has been paid to the City under 10.1(b).',
         'Contestable point (E11, left open by the Layer 6 adjudication): the text has no "shall", so this may be a statement of purpose rather than an enforceable duty.'),
      d=(CITY, RCA, RT, CL)),
    # Division Eleven - Root Damage or Interference
    R('K501-11.1', '11.1', 'duty', 'a Person who causes or allows roots from a Tree on Private Lands to damage or interfere with the listed infrastructure',
      'In addition to any other penalty, a Person who causes or allows roots from a Tree on Private Lands to damage or interfere with City improvements, roads, sidewalks, pathways or utility infrastructure, or private utility infrastructure on, over or under a Boulevard or City Lands, so that the Director deems repair necessary, must pay the City\'s Actual Cost of repair within 21 days of written notice from the Director. A Tree is on Private Lands if 50% or more of its trunk is.',
      'pay the City for its Actual Cost of repairing the damage or interference caused by the roots',
      c=('The Director deems it necessary to repair the damage or interference.', 'The Director has given written notice; the 21 days run from receipt.'),
      o=(('deeming', 'location of a Tree on Private Lands',
          'a Tree shall be considered to be located on Private Lands if fifty percent (50%) or more of its trunk is located on Private Lands',
          'Same location rule as section 4.3.'),),
      d=(PERSON, TREE, PL, BLVD, CL, DIR, AC, CITY)),
    # Division Twelve - Offences and Penalties
    R('K501-12.1', '12.1', 'prohibition', 'any Person',
      'No Person may do any act, or permit any act or thing to be done, in contravention of this bylaw.',
      'No Person shall do any act or permit any act or thing to be done in contravention of this bylaw.', d=(PERSON,)),
    R('K501-12.2', '12.2', 'penalty', 'any Person who contravenes the bylaw',
      'A Person who violates the bylaw, permits a contravention, or fails to do what the bylaw requires commits an offence and is liable to: (a) a fine under Municipal Ticket Utilization Bylaw No. 43-6, 2003; (b) a fine and/or penalty under the Community Charter of at least $1,000 and at most $10,000, plus prosecution costs and any other Community Charter order, including those referred to in 12.5; or (c) any combination of these.',
      'shall be deemed to have committed an offence against this bylaw',
      c=('The Person violated a provision of this bylaw, permitted an act or thing to be done in contravention of it, or failed to do an act or thing it requires.',
         'The ticket fine amounts are in Bylaw No. 43-6 and are not encoded here.',
         'The court fine range under (b) is from $1,000 to $10,000 for each offence.'),
      o=(('deeming', 'commission of an offence', 'shall be deemed to have committed an offence against this bylaw',
          'Any contravention, permission of a contravention, or failure to act is an offence.'),),
      d=(PERSON,)),
    R('K501-12.3', '12.3', 'definition', 'the bylaw', 'Each day an offence continues is a separate offence.',
      'Each day that an offence against this bylaw continues shall be deemed a separate and distinct offence.',
      c=('The offence continues on the day counted.',),
      o=(('deeming', 'number of offences', 'shall be deemed a separate and distinct offence', 'Daily count.'),)),
    R('K501-12.4', '12.4', 'definition', 'the bylaw',
      'Where Trees are Cut Down or subjected to Tree-damaging Activity without authorization under the bylaw, or are not replaced or maintained as required, a separate offence is committed for each Tree.',
      'a separate offence is committed in respect of each Tree.',
      c=('One or more Trees are Cut Down or subjected to Tree-damaging Activity other than as authorized by this bylaw, or one or more Trees are not replaced or maintained as required by this bylaw.',),
      d=(TREE, CUT, TDA)),
    R('K501-12.5', '12.5', 'power', 'the City',
      'In addition to any other offence or penalty, the City may seek court orders making a Person convicted of an offence against this bylaw subject to the additional sentencing powers in Community Charter section 263.1, including, without limiting those powers, orders requiring the Person to take action the court considers appropriate to remedy the harm that resulted from the offence, or to pay the City compensation, up to the Small Claims Act limit, for damage or loss the City sustained because of the offence.',
      'the City may seek court order(s) to make a Person convicted of an offence against this bylaw subject to the additional sentencing powers',
      c=('The Person has been convicted of an offence against this bylaw.',), d=(CITY, PERSON)),
    # Schedule "A" - Tree Protection Guidelines. The bullets are unnumbered in the source;
    # SchA(1)-SchA(15) number them in order of appearance (a drafting convention, not source text).
    # Bullets 1-4 sit under the opening sentence (Trees on Boulevards or other City Lands with
    # adjacent activity); bullets 5-15 under "When Trees are to be protected on a construction site".
    # Their passive voice names no actor; "a Person undertaking construction" is read from bullets 2-3.
    R(DRIP, 'SchA', 'definition', 'the bylaw', 'Drip line means the ground immediately below the canopy of a Tree, bounded by the tips of the longest branches.',
      'Drip line is the area of ground immediately below the canopy of a Tree and is defined by the tips of', d=(TREE,)),
    R(DBH, 'SchA', 'definition', 'the bylaw', 'dbh means the diameter of a tree measured 1.4 m (4.5 feet) above the ground.',
      'dbh - diameter of tree at 1.4 m (4.5’) above ground.'),
] + [
    R(i, p, k, a, s, q, c=(SCHA_OPEN,) + extra, d=dl)
    for i, p, k, a, s, q, extra, dl in [
        ('K501-SchA-1', 'SchA(1)', 'prohibition', 'any Person',
         'No Person may Cut Down a Tree or cause any Tree-damaging Activity on Boulevards or other City Lands.',
         'No Person shall Cut Down a Tree or cause any Tree-damaging Activity on Boulevards or other City Lands.',
         (), (PERSON, CUT, TREE, TDA, BLVD, CL)),
        ('K501-SchA-2', 'SchA(2)', 'duty', 'a Person undertaking construction adjacent to a Tree',
         'A Person undertaking construction next to a Tree must carry out tree protection measures under Schedule "A" at their own expense, and must provide security for the Tree\'s Replacement Cost Amount and removal costs in case the Tree dies from construction-related activities.',
         'Any Person undertaking construction adjacent to a Tree will be required to undertake Tree protection measures',
         (), (PERSON, TREE, RCA, BLVD, CL, TDA)),
        ('K501-SchA-3', 'SchA(3)', 'duty', 'a Person undertaking construction',
         'Where a Tree can be relocated with the Director\'s prior written consent, the Person undertaking construction must pay all costs of relocating it successfully and maintaining it for one year, and must post security with the City for those costs.',
         'the Person undertaking construction must pay for all costs to successfully relocate such Trees',
         ('The Tree can be relocated.', 'The Director has given prior written consent to relocation.'), (PERSON, TREE, DIR, CITY, BLVD, CL, TDA)),
        ('K501-SchA-4', 'SchA(4)', 'duty', 'the City',
         'If all attempts to protect, relocate or maintain the Trees fail, the City will use the security to plant and maintain Replacement Trees.',
         'the City will use the security provided in order to undertake Replacement Tree planting and maintenance',
         ('All attempts to protect, relocate or maintain the Trees have failed.', 'Security has been provided under this Schedule.'),
         (CITY, TREE, RT, BLVD, CL, TDA)),
    ]
] + [
    R(i, p, k, 'a Person undertaking construction (inferred; the bullet is passive)', s, q, c=(SCHA_SITE,) + extra, d=dl)
    for i, p, k, s, q, extra, dl in [
        ('K501-SchA-5', 'SchA(5)', 'duty',
         'Before a Building Permit is issued, open mesh see-through fencing must be erected around the Tree at the drip line. The basic setback is 30 cm from the base of the Tree for each 2.5 cm of dbh, as shown in the Schedule\'s table, which runs from 2.5 cm (30 cm setback) to 80 cm or 30 inches and over (9.0 m setback). Contestable point (E1, left open by the Layer 6 adjudication): three metric rows of the printed table (18 cm, 23 cm, 80 cm) do not follow the stated 30-cm-per-2.5-cm rule, and the open-ended last row conflicts with the rule for larger trees.',
         'The basic requirement is for a setback of thirty centimetres (30 cm) (twelve inches [12”]) from the base of the Tree for each two and one half centimetres (2.5 cm) (one inch [1”]) of tree diameter',
         ('The fencing must be up before the Building Permit is issued.',), (TREE, DRIP, DBH)),
        ('K501-SchA-6', 'SchA(6)', 'prohibition', 'Heavy equipment must not be driven over the area within the drip line.',
         'No heavy equipment shall be driven over the area within the drip line', (), (DRIP, TREE)),
        ('K501-SchA-7', 'SchA(7)', 'prohibition', 'Soil, construction materials and excavated materials must not be stockpiled within the drip line.',
         'Stockpiling of soil, construction materials, or excavated materials shall not be permitted within the drip line.', (), (DRIP, TREE)),
        ('K501-SchA-8', 'SchA(8)', 'prohibition', 'No utility or service line, including a temporary line, may interfere with the Trees.',
         'No utility or service lines, including temporary lines, shall be allowed to interfere with the Trees.', (), (TREE,)),
        ('K501-SchA-9', 'SchA(9)', 'prohibition', 'The Trees must not be used to support signs, lights, cables, fencing or any other structure.',
         'The Trees shall not be used to support signs, lights, cables, fencing, or any other structures.', (), (TREE,)),
        ('K501-SchA-10', 'SchA(10)', 'duty',
         'Necessary precautions must be taken to protect Trees close enough to construction works to put their health at risk, for example from heat, liquid contaminants, concrete, asphalt or paint.',
         'Necessary precautions shall be taken to protect the Trees',
         ('The Trees\' proximity would expose them to construction works that would jeopardize their health.',), (TREE,)),
        ('K501-SchA-11', 'SchA(11)', 'duty',
         'Where excavation is needed, or grades cannot be kept close to the Trees, hydro-excavation, pushing or pulling of services, or hand excavation must be used to protect them.',
         'hydro-excavating, pushing/pulling of services, or hand excavating shall be carried out to protect the Trees.',
         ('Excavation is necessary, or existing grades cannot be maintained in close proximity to the Trees.',), (TREE,)),
        ('K501-SchA-12', 'SchA(12)', 'duty',
         'Where tunnelling has been used, extreme care must be taken in backfilling to ensure no air pockets remain.',
         'Where tunnelling has been used, extreme care must be taken when backfilling to ensure that no air pockets remain.',
         ('Tunnelling has been used.',), (TREE,)),
        ('K501-SchA-13', 'SchA(13)', 'duty', 'Roots over 25 mm in diameter that are cut or left exposed must be cut with straight edges.',
         'they shall be cut to have straight edges to minimize root injury.',
         ('Tree roots over 25 mm in diameter are cut or left exposed.',), (TREE,)),
        ('K501-SchA-14', 'SchA(14)', 'duty', 'When trenches near Trees are backfilled, "a high-quality top soil or soil mixture that is approved by the City" must be used to promote root growth. Both "high-quality" and "approved by the City" qualify both top soil and soil mixture (escalation E12, settled by the Layer 6 adjudication).',
         'a high-quality top soil or soil mixture that is approved by the City must be used to promote the growth of roots.',
         ('Trenches near Trees are being backfilled.',), (TREE, CITY)),
        ('K501-SchA-15', 'SchA(15)', 'duty', 'Trees to be retained must be watered in June, July, August and September, subject to applicable watering guidelines and restrictions.',
         'All Trees that are to be retained shall be kept watered during the months of June, July, August, and September',
         ('The Tree is to be retained.',), (TREE,)),
    ]
]

# Section 5.2 disapplies "the provisions of this bylaw" to the listed City work.
# Beyond the explicit targets above, give 5.2-A an edge to every other encoded
# provision that imposes a duty or prohibition on the Persons doing the work.
# Provisions binding only the bylaw's administrators (Director, Corporate
# Officer) or the City itself are left out, as are the 8.2 reconsideration
# request duties (they govern a request, not the work) and 5.2 itself.
_A = next(r for r in DATA if r['id'] == 'K501-5.2-A')
_have = {e['target'] for e in _A['overrides']}
for _r in DATA:
    if (_r['kind'] in ('duty', 'prohibition') and _r['section'] not in ('5.2', '8.2')
            and _r['provision'] not in _have
            and not _r['actor'].startswith(('the Director', 'the Corporate Officer', 'the City'))):
        _A['overrides'].append({'kind': 'exception', 'target': _r['provision'], 'targetEncoded': False,
                                'words': 'The provisions of this bylaw shall not apply', 'note': ''})
        _have.add(_r['provision'])

_TERMS = {CUT: 'cut down (alias: cutting)', TDA: 'tree-damaging activity'}
_ENC = [{'term': _TERMS.get(r['id'], r['id'].split('2.1-')[-1].replace('-', ' ').lower()), 'ruleId': r['id']}
        for r in DATA if r['provision'] == '2.1'] + [{'term': 'drip line', 'ruleId': DRIP}, {'term': 'dbh', 'ruleId': DBH}]
_GAPS = [
    {'term': 'Council', 'definedAt': 'Community Charter (via section 1.2)', 'reason': 'Provincial definition, outside this slice.'},
    {'term': 'Corporate Officer', 'definedAt': 'Community Charter (via section 1.2)', 'reason': 'Provincial definition, outside this slice.'},
    {'term': 'owner', 'definedAt': 'Community Charter (via section 1.2)', 'reason': 'Provincial definition, outside this slice.'},
    {'term': 'assessment roll', 'definedAt': 'Assessment Act (not among the Acts section 1.2 names)', 'reason': 'Provincial definition, outside this slice.'},
    {'term': 'highway', 'definedAt': 'Community Charter Schedule', 'reason': 'Used inside "Boulevard"; not encoded.'},
    {'term': 'managed forest land', 'definedAt': 'Assessment Act', 'reason': 'Cross-referenced by 5.1(b); not encoded.'},
    {'term': 'watercourse', 'definedAt': 'Watercourses Regulations Bylaw (not cited by number)', 'reason': 'Not encoded.'},
    {'term': 'riparian area', 'definedAt': 'Riparian Areas Regulation', 'reason': 'Cross-referenced by 6.4(b); not encoded.'},
    {'term': 'zoned Residential', 'definedAt': 'the City\'s Zoning Bylaw (number not stated in this bylaw)', 'reason': 'Not encoded.'},
    {'term': 'Development Permit', 'definedAt': 'Local Government Act', 'reason': 'Outside this slice.'},
    {'term': 'Building Permit', 'definedAt': 'the City\'s building bylaw (number not stated in this bylaw)', 'reason': 'Outside this slice.'},
]
CLOSURE = {
    'count': len(_ENC) + len(_GAPS),
    'encodedInBlock': _ENC,
    'encodedEarlier': [],
    'gaps': _GAPS,
    'otherNamedGaps': [
        {'term': 'Fees and Charges Bylaw No. 44-14', 'reason': 'Permit fee amounts are not encoded.'},
        {'term': 'Municipal Ticket Utilization Bylaw No. 43-6', 'reason': 'Ticket fine amounts are not encoded.'},
        {'term': 'Urban/Wildland Interface Policy', 'reason': 'Referenced instrument not encoded.'},
        {'term': 'established neighbourhood; large stands; significant visual impact', 'reason': 'Open-textured refusal grounds stay prose.'},
    ],
    # Instruments the bylaw depends on beyond single defined terms. The 1.2 fallback
    # names three Acts; attribution of a particular term to one of them is a candidate,
    # not verified against those Acts.
    'instrumentDependencies': [
        {'instrument': 'Guide for Plant Appraisal (9th edition or as replaced)', 'usedBy': 'Replacement Cost Amount'},
        {'instrument': 'ANSI A300 Standards for Tree Care Operations (most recent edition)', 'usedBy': 'Tree-damaging Activity (b)'},
        {'instrument': 'Land Titles Act (appointment of the Approving Officer)', 'usedBy': 'Approving Officer'},
        {'instrument': 'Riparian Areas Regulation Development Permit Area Guidelines', 'usedBy': '6.4(b)'},
        {'instrument': 'Community Charter Part 3, Division 12 (remedial action requirements)', 'usedBy': '7.2'},
        {'instrument': 'Community Charter s. 263.1 (additional sentencing powers)', 'usedBy': '12.5'},
        {'instrument': 'Small Claims Act (monetary limit)', 'usedBy': '12.5(b)'},
    ],
    'attributionNote': 'Terms marked "via section 1.2" are candidates: section 1.2 names the Local Government Act, the Community Charter and the Interpretation Act as fallbacks, but which of them defines each term was not checked against those Acts.',
}

GOLDEN = [
    ('golden_cutting_prohibition_exception_routes',
     '(rule_K501_4_1_a.kind == .prohibition && rule_K501_4_1_a.overrides.length == 11 && rule_K501_4_1_b.overrides.length == 11) = true'),
    ('golden_division_five_edges_resolve',
     '(rule_K501_4_1_a.overrides.filter (fun o => o.target != "6.2" && o.target != "7.1")).all (fun o => o.targetEncoded) = true'),
    ('golden_section_5_1_exempts_only_section_4_1',
     '(rules.filter (fun r => r.sectionLabel == "5.1")).all (fun r => r.kind == .exemption && r.overrides.all (fun o => (o.target == "4.1(a)" || o.target == "4.1(b)") && o.targetEncoded)) = true'),
    ('golden_eight_owner_exemptions', '(rules.filter (fun r => r.sectionLabel == "5.1")).length = 8'),
    ('golden_boulevard_prohibition_reached_only_by_city_work',
     '(rules.filter (fun r => r.overrides.any (fun o => o.target == "9.2"))).map (·.id) = ["K501-5.2-A"]'),
    ('golden_reconsideration_window_and_hazard_notice',
     '(rule_K501_8_1.kind == .permission && rule_K501_7_1_A.kind == .duty && rule_K501_7_1_C.kind == .definition) = true'),
    ('golden_penalty_is_deemed_offence', '(rule_K501_12_2.kind == .penalty && rule_K501_12_2.overrides.length == 1) = true'),
]
COMBOS = [
    ('combo_4_1_a_excepts_small_residential_parcels', 'edgeExists rules "K501-4.1-a" "5.1(d)" .exception = true'),
    ('combo_4_1_a_excepts_permit', 'edgeExists rules "K501-4.1-a" "6.2" .exception = true'),
    ('combo_4_1_b_excepts_hazard_order', 'edgeExists rules "K501-4.1-b" "7.1" .exception = true'),
    ('combo_5_1_d_exempts_4_1_a', 'edgeExists rules "K501-5.1-d" "4.1(a)" .exception = true'),
    ('combo_5_2_disapplies_boulevard_prohibition', 'edgeExists rules "K501-5.2-A" "9.2" .exception = true'),
    ('combo_6_1_b_waives_fee', 'edgeExists rules "K501-6.1-b" "6.1(a)" .exception = true'),
    ('combo_5_2_proviso_gates_city_work', 'edgeExists rules "K501-5.2-B" "5.2" .exception = true'),
    ('combo_5_2_disapplies_leaf_and_root_prohibitions', '(edgeExists rules "K501-5.2-A" "4.2" .exception && edgeExists rules "K501-5.2-A" "4.3" .exception) = true'),
    ('combo_8_1_subject_to_8_2', '(edgeExists rules "K501-8.1" "8.2(a)" .subjectTo && edgeExists rules "K501-8.1" "8.2(b)" .subjectTo) = true'),
    ('combo_9_4_restricts_9_3', 'edgeExists rules "K501-9.4-A" "9.3" .exception = true'),
]

# ---------------------------------------------------------------- source

HEADER = re.compile(r'^\s*BYLAW NO\. 50-1\s+Schedule “A”\s+Page \d+\s*$')
MARGIN = re.compile(r'^\((?:50-2|44-13)\)\s+')
SEC = re.compile(r'^(\d{1,2}\.\d)\s{2,}(.*)$')
ENACT = re.compile(r'^([123])\.\s{2,}(.*)$')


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
    s = s.replace('\u2019', "'").replace('\u2018', "'")
    return re.sub(r'\s+', ' ', s).strip()


def sections(text):
    """Split the bylaw into labelled sections. Labels: '1'-'3' (enacting
    clauses), '1.1'-'12.5' (division sections), 'SchA' (Schedule "A")."""
    lines = [l for l in text.splitlines() if not HEADER.match(l)]
    secs, cur, buf = {}, None, []

    def flush():
        if cur:
            secs[cur] = norm(' '.join(buf))
    for raw in lines:
        line = MARGIN.sub('', raw.strip())
        if 'TREE PROTECTION GUIDELINES' in line:
            flush(); cur, buf = 'SchA', []
            continue
        m = SEC.match(line) if cur != 'SchA' else None
        e = ENACT.match(line) if cur is None or cur in ('1', '2') else None
        if m:
            flush(); cur, buf = m.group(1), [m.group(2)]
        elif e:
            flush(); cur, buf = e.group(1), [e.group(2)]
        elif line.startswith('DIVISION ') or line.startswith('ORIGINAL SIGNED') or line in ('MAYOR', 'CORPORATE OFFICER'):
            flush(); cur, buf = (None if cur != 'SchA' else cur), ([] if cur != 'SchA' else buf)
        elif cur:
            buf.append(line)
    flush()
    return secs


ROW = re.compile(r'^\s*([\d.]+) cm \((\d+)”( \+)?\)\s*\.{5,}\s*([\d.]+) (cm|m) \((\d+)\'\)\s*$')


def setback_table(text):
    """Schedule "A" fencing setback table, read from the source text.
    Returns (dbh mm, setback mm, dbh inches, setback feet, open-ended row)."""
    rows = []
    for line in text.splitlines():
        m = ROW.match(line)
        if m:
            dbh_mm = round(float(m.group(1)) * 10)
            set_mm = round(float(m.group(4)) * (10 if m.group(5) == 'cm' else 1000))
            rows.append((dbh_mm, set_mm, int(m.group(2)), int(m.group(6)), bool(m.group(3))))
    if len(rows) != 17:
        raise SystemExit(f'expected 17 setback table rows, parsed {len(rows)}')
    return rows


def main():
    text = fetch()
    secs = sections(text)
    table = setback_table(text)
    labels = list(secs)
    ids = [r['id'] for r in DATA]
    provisions = {r['provision'] for r in DATA}
    defs = [r['id'] for r in DATA if r['kind'] == 'definition']
    errors = []
    if len(ids) != len(set(ids)):
        errors.append('duplicate ids')
    for r in DATA:
        if r['kind'] not in KINDS:
            errors.append(f"{r['id']}: bad kind {r['kind']}")
        if r['section'] not in secs:
            errors.append(f"{r['id']}: section {r['section']} not in source")
            continue
        text = secs[r['section']]
        if norm(r['quote']) not in text:
            errors.append(f"{r['id']}: quote not a substring of section {r['section']}: {r['quote'][:70]}")
        for e in r['overrides']:
            if e['kind'] not in OKINDS:
                errors.append(f"{r['id']}: bad edge kind {e['kind']}")
            if norm(e['words']) not in text:
                errors.append(f"{r['id']}: edge words not in section {r['section']}: {e['words'][:60]}")
            e['targetEncoded'] = e['target'] in provisions
        for d in r['defLinks']:
            if d not in defs:
                errors.append(f"{r['id']}: unresolved defLink {d}")
    # Coverage: every division section in the source is encoded by at least one rule.
    encoded = {r['section'] for r in DATA}
    for lab in labels:
        if lab not in encoded and lab != '3':
            errors.append(f'section {lab} has no rule')
    if errors:
        raise SystemExit('\n'.join(errors))

    q = lambda x: json.dumps(x, ensure_ascii=False)
    name = lambda i: 'rule_' + re.sub(r'[^A-Za-z0-9]', '_', i)
    names = [name(r['id']) for r in DATA]
    L = ['-- Generated by tools/rules_kam-trees-50-1.py; do not edit.',
         '-- Source: City of Kamloops Tree Protection Bylaw No. 50-1, 2017 (consolidated),',
         f'-- PDF SHA-256 {PDF_SHA256}.',
         'import CaLaw.Rules', '', 'set_option maxRecDepth 8192', 'set_option maxHeartbeats 0', '',
         f'namespace {NS}', '', 'open CaLaw.Rules', '',
         '/-- Section labels parsed from the pinned bylaw text: the structural layer for this slice. -/',
         f"def sectionLabels : List String := [{', '.join(q(x) for x in labels)}]",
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
          'theorem provisions_match_sections : provisionsMatchSections rules = true := by decide',
          'theorem quotes_present : quotesPresent rules = true := by decide',
          'theorem overrides_resolve : overridesResolve rules = true := by decide',
          'theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide', '',
          '/-- Schedule "A" fencing setback table, parsed from the pinned source text:',
          '    (tree diameter at 1.4 m in mm, setback in mm), metric columns as printed. -/',
          f"def setbackTableMetric : List (Nat × Nat) := [{', '.join(f'({r[0]}, {r[1]})' for r in table)}]",
          '/-- The same table, imperial columns as printed: (diameter in inches, setback in feet). -/',
          f"def setbackTableImperial : List (Nat × Nat) := [{', '.join(f'({r[2]}, {r[3]})' for r in table)}]",
          '/-- The last row is printed as open-ended ("30” +"). -/',
          f"def setbackTableLastRowOpenEnded : Bool := {str(table[-1][4] and not any(r[4] for r in table[:-1])).lower()}", '']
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
          f'{len(labels)} source sections; all quote, override-words and section checks pass')
    print(f"definition closure: {CLOSURE['count']} terms ({len(CLOSURE['encodedInBlock'])} encoded in block, "
          f"{len(CLOSURE['encodedEarlier'])} encoded earlier, {len(CLOSURE['gaps'])} gaps)")


if __name__ == '__main__':
    main()
