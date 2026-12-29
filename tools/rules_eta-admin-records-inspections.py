#!/usr/bin/env python3
# Drafter: Google Gemini (google/gemini-4-neon)
# Reader: Google Gemini (google/gemini-4-neon, blind bilingual second-reading subagent)
"""Rules layer: Excise Tax Act (E-15), block eta-admin-records-inspections:
Part IX, Division VIII, Subdivision C (ss. 286-292) — keeping books and
records (s. 286), definitions for ss. 288-292 (s. 287), inspections and
dwelling-house warrants (s. 288), requirements to provide documents or
information and unnamed-person judicial authorization (s. 289; ss. 289(4)-(6)
repealed), compliance orders (s. 289.1), limitation-period tolling (s. 289.2),
search warrants and seized things (ss. 290, 290.1, 290.2), copies and
compliance/non-interference (s. 291), and foreign-based information or
documents (s. 292).

Block id: eta-admin-records-inspections. Claim issue #1192 (Ref #883).
Statement hash: stmt-6032caf3.
Steward's split on #1192: replaces eta-admin-records-enforcement with
eta-admin-records-inspections (ss. 286-292, this block) and unclaimed child
eta-admin-privilege-confidentiality (ss. 293-295). Cross-split dependencies
recorded: s. 289.1(1)(b) solicitor-client privilege (s. 293(1)) and s. 291(2)
'official' (s. 295).

Source: E-15.xml (EN and FR), lims:pit-date 2026-10-29.

Inventory: 11 live sections in ss. 286-292 (47 live subsection/section units;
s. 289(4)-(6) repealed; s. 287 split into 3 per-term definitions), yielding
49 live operative rules (4 definitions, 45 operative rules). No closed-form
arithmetic amount formulas appear in ss. 286-292.

Run: python3 tools/rules_eta-admin-records-inspections.py
Then: lake build CaLaw.Rules.EtaAdminRecordsInspections
"""

import html
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_PATH = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "E-15.xml")
CHAPTER = "E-15"
BLOCK = "eta-admin-records-inspections"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "EtaAdminRecordsInspections.lean")
NAMESPACE = "CaLaw.Rules.EtaAdminRecordsInspections"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def norm_text(s: str) -> str:
    s = html.unescape(s)
    s = re.sub(r"\s+", " ", s).strip()
    s = re.sub(r"\s+([.,;:])", r"\1", s)
    return s


def load_section_texts():
    tree = ET.parse(XML_PATH)
    root = tree.getroot()
    body = root.find("Body")
    texts = {}
    for sec in body.findall(".//Section"):
        lbl_el = sec.find("Label")
        if lbl_el is None or not lbl_el.text:
            continue
        lbl = lbl_el.text.strip()
        if lbl not in texts:
            texts[lbl] = norm_text(" ".join(sec.itertext()))
    return texts


def load_structural_labels():
    with open(CACHE, encoding="utf-8") as f:
        cache = json.load(f)
    for act in cache["en-acts"]:
        if act["chapter"] == CHAPTER:
            return {s["label"] for s in act["sections"]}
    raise RuntimeError(f"Chapter {CHAPTER} not found in cache.json")


def rule(
    rid, section, provision, kind, subject, statement,
    conditions=(), exceptions=(), amounts=(), overrides=(),
    quote="", def_links=(),
):
    return {
        "id": rid,
        "section": section,
        "provision": provision,
        "kind": kind,
        "subject": subject,
        "statement": statement,
        "conditions": list(conditions),
        "exceptions": list(exceptions),
        "amounts": [list(a) for a in amounts],
        "overrides": [
            {"kind": k, "target": t, "words": w, "targetEncoded": False}
            for (k, t, w) in overrides
        ],
        "quote": quote,
        "defLinks": list(def_links),
    }


DATA = [
    # --- s. 286: Keeping books and records ---
    rule(
        "ARI-286-1", "286", "286(1)", "duty",
        "every person that carries on a business or is engaged in a commercial activity in Canada, is required under Part IX to file a return, or applies for a rebate or refund",
        "Shall keep all records necessary to enable the determination of the person's liabilities and obligations under Part IX or the amount of any rebate or refund to which the person is entitled.",
        quote="Every person that carries on a business or is engaged in a commercial activity in Canada, every person that is required under this Part to file a return and every person that makes an application for a rebate or refund shall keep all records that are necessary to enable the determination of the person’s liabilities and obligations under this Part or the amount of any rebate or refund to which the person is entitled.",
    ),
    rule(
        "ARI-286-1.1", "286", "286(1.1)", "power",
        "Minister",
        "May specify the form a record is to take and any information that the record shall contain.",
        quote="The Minister may specify the form a record is to take and any information that the record shall contain.",
    ),
    rule(
        "ARI-286-1.2", "286", "286(1.2)", "duty",
        "person required to keep a record under section 286",
        "Unless otherwise authorized by the Minister, a record shall be kept in Canada in English or in French.",
        exceptions=[
            "Otherwise authorized by the Minister",
        ],
        quote="Unless otherwise authorized by the Minister, a record shall be kept in Canada in English or in French.",
    ),
    rule(
        "ARI-286-2", "286", "286(2)", "power",
        "Minister (and person failing to keep adequate records)",
        "Where a person fails to keep adequate records for the purposes of Part IX, the Minister may require the person to keep such records as the Minister specifies, and the person shall thereafter keep the records so specified.",
        conditions=[
            "The person fails to keep adequate records for the purposes of Part IX",
        ],
        quote="Where a person fails to keep adequate records for the purposes of this Part, the Minister may require the person to keep such records as the Minister may specify and the person shall thereafter keep the records so specified.",
    ),
    rule(
        "ARI-286-3", "286", "286(3)", "duty",
        "every person required under section 286 to keep records",
        "Shall retain the records until the expiration of six years after the end of the year to which they relate, or for such other period as may be prescribed.",
        conditions=[
            "The person is required under section 286 to keep records",
        ],
        quote="Every person required under this section to keep records shall retain them until the expiration of six years after the end of the year to which they relate or for such other period as may be prescribed.",
    ),
    rule(
        "ARI-286-3.1", "286", "286(3.1)", "duty",
        "every person required under section 286 to keep records who does so electronically",
        "Shall retain electronic records in an electronically readable format for the retention period set out in s. 286(3).",
        conditions=[
            "The person is required by section 286 to keep records and does so electronically",
        ],
        quote="Every person required by this section to keep records who does so electronically shall retain them in an electronically readable format for the retention period set out in subsection (3).",
    ),
    rule(
        "ARI-286-3.2", "286", "286(3.2)", "power",
        "Minister",
        "May, on such terms and conditions as are acceptable to the Minister, exempt a person or a class of persons from the electronically readable format requirement in s. 286(3.1).",
        overrides=[
            ("exception", "286(3.1)", "exempt a person or a class of persons from the requirement in subsection (3.1)"),
        ],
        quote="The Minister may, on such terms and conditions as are acceptable to the Minister, exempt a person or a class of persons from the requirement in subsection (3.1).",
    ),
    rule(
        "ARI-286-4", "286", "286(4)", "duty",
        "person required under section 286 to keep records who serves a notice of objection or is a party to an appeal or reference under Part IX",
        "Shall retain, until the objection, appeal or reference and any appeal therefrom is finally disposed of, every record that pertains to the subject-matter of the objection, appeal or reference.",
        conditions=[
            "The person is required under section 286 to keep records",
            "The person serves a notice of objection or is a party to an appeal or reference under Part IX",
        ],
        quote="Where a person who is required under this section to keep records serves a notice of objection or is a party to an appeal or reference under this Part, the person shall retain, until the objection, appeal or reference and any appeal therefrom is finally disposed of, every record that pertains to the subject-matter of the objection, appeal or reference.",
    ),
    rule(
        "ARI-286-5", "286", "286(5)", "power",
        "Minister",
        "Where of the opinion that it is necessary for the administration of Part IX, may by a demand served personally or by registered or certified mail require any person required under s. 286 to keep records to retain those records for such period as is specified in the demand.",
        conditions=[
            "The Minister is of the opinion that it is necessary for the administration of Part IX",
            "Demand is served personally or by registered or certified mail",
        ],
        quote="Where the Minister is of the opinion that it is necessary for the administration of this Part, the Minister may, by a demand served personally or by registered or certified mail, require any person required under this section to keep records to retain those records for such period as is specified in the demand.",
    ),
    rule(
        "ARI-286-6", "286", "286(6)", "permission",
        "person required under section 286 to keep records",
        "May dispose of records before the expiration of the required retention period if written permission for their disposal is given by the Minister.",
        conditions=[
            "Written permission for disposal is given by the Minister",
        ],
        overrides=[
            ("exception", "286(3)", "dispose of the records before the expiration of the period in respect of which the records are required to be kept if written permission for their disposal is given by the Minister"),
            ("exception", "286(3.1)", "dispose of the records before the expiration of the period in respect of which the records are required to be kept if written permission for their disposal is given by the Minister"),
            ("exception", "286(4)", "dispose of the records before the expiration of the period in respect of which the records are required to be kept if written permission for their disposal is given by the Minister"),
            ("exception", "286(5)", "dispose of the records before the expiration of the period in respect of which the records are required to be kept if written permission for their disposal is given by the Minister"),
        ],
        quote="A person who is required under this section to keep records may dispose of the records before the expiration of the period in respect of which the records are required to be kept if written permission for their disposal is given by the Minister.",
    ),

    # --- s. 287: Definitions (ss. 288 to 292) ---
    rule(
        "ARI-287-AP", "287", "287", "definition",
        "the Act",
        'Defines "authorized person" for ss. 288 to 292 as a person who is authorized by the Minister for the purposes of ss. 288 to 292.',
        quote="authorized person means a person who is authorized by the Minister for the purposes of sections 288 to 292;",
    ),
    rule(
        "ARI-287-DH", "287", "287", "definition",
        "the Act",
        'Defines "dwelling-house" for ss. 288 to 292 as the whole or any part of a building or structure kept or occupied as a permanent or temporary residence, including (a) a building within its curtilage connected by a doorway or covered and enclosed passageway, and (b) a mobile unit designed and being used as a permanent or temporary residence.',
        quote="dwelling-house means the whole or any part of a building or structure that is kept or occupied as a permanent or temporary residence, and includes (a) a building within the curtilage of a dwelling-house that is connected to it by a doorway or by a covered and enclosed passageway, and (b) a unit that is designed to be mobile and to be used as a permanent or temporary residence and that is being used as such a residence;",
    ),
    rule(
        "ARI-287-JG", "287", "287", "definition",
        "the Act",
        'Defines "judge" for ss. 288 to 292 as a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court.',
        quote="judge means a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court.",
    ),

    # --- s. 288: Inspections ---
    rule(
        "ARI-288-1", "288", "288(1)", "power",
        "authorized person",
        "Subject to s. 288(2), may at all reasonable times, for any purpose related to the administration or enforcement of Part IX: (a) inspect, audit or examine any documents, property or processes relevant to determining Part IX obligations or entitlements; (b) enter any premises or place where business/commercial activity is carried on, property is kept, anything is done in connection with business/commercial activity, or documents are or should be kept; (c) require any person to give all reasonable assistance, answer all proper questions orally (at a designated place or by video-conference/electronic communication) and in writing in any specified form; and (d) require the person or any other person to give all reasonable assistance with anything authorized under Part IX.",
        conditions=[
            "At all reasonable times",
            "For any purpose related to the administration or enforcement of Part IX",
        ],
        overrides=[
            ("subjectTo", "288(2)", "Subject to subsection (2)"),
        ],
        def_links=["ARI-287-AP"],
        quote="Subject to subsection (2), an authorized person may, at all reasonable times, for any purpose related to the administration or enforcement of this Part (a) inspect, audit or examine any documents, property or processes of a person that may be relevant in determining the obligations or entitlements of that or any other person under this Part; (b) enter any premises or place where any business or commercial activity is carried on, where any property is kept, where anything is done in connection with any business or commercial activity or where any documents are or should be kept; (c) require any person to give the authorized person all reasonable assistance, to answer all proper questions relating to the administration and enforcement of this Part and (i) to attend with the authorized person at a place designated by the authorized person, or by video-conference or by another form of electronic communication, and to answer the questions orally, and (ii) to answer the questions in writing, in any form specified by the authorized person; and (d) require the person or any other person to give the authorized person all reasonable assistance with anything the authorized person is authorized to do under this Part.",
    ),
    rule(
        "ARI-288-2", "288", "288(2)", "prohibition",
        "authorized person",
        "If any premises or place referred to in s. 288(1) is a dwelling-house, may not enter that dwelling-house without the consent of the occupant, except under the authority of a warrant issued under s. 288(3).",
        conditions=[
            "The premises or place referred to in subsection 288(1) is a dwelling-house",
            "The occupant has not consented to entry",
        ],
        exceptions=[
            "Under the authority of a warrant issued under subsection 288(3)",
        ],
        overrides=[
            ("exception", "288(3)", "except under the authority of a warrant issued under subsection (3)"),
        ],
        def_links=["ARI-287-AP", "ARI-287-DH"],
        quote="If any premises or place referred to in subsection (1) is a dwelling-house, an authorized person may not enter that dwelling-house without the consent of the occupant, except under the authority of a warrant issued under subsection (3).",
    ),
    rule(
        "ARI-288-3", "288", "288(3)", "power",
        "judge",
        "On ex parte application by the Minister supported by information on oath, if satisfied of reasonable grounds that (a) a dwelling-house is a s. 288(1) premises/place, (b) entry is necessary for Part IX administration or enforcement, and (c) entry has been or will reasonably be refused, may issue a warrant authorizing an authorized person to enter subject to specified conditions; if not satisfied entry is necessary, may (d) order the occupant to provide reasonable access to documents or property and (e) make any other appropriate order to carry out Part IX purposes.",
        conditions=[
            "Ex parte application by the Minister supported by information on oath",
            "For warrant: judge satisfied of reasonable grounds for paragraphs (a), (b), and (c)",
            "For alternative access/other order: judge not satisfied entry is necessary, to the extent access was or may be expected to be refused and document/property is or may be expected to be kept in the dwelling-house",
        ],
        def_links=["ARI-287-JG", "ARI-287-DH", "ARI-287-AP"],
        quote="Where, on ex parte application by the Minister, a judge is satisfied by information on oath that (a) there are reasonable grounds to believe that a dwelling-house is a premises or place referred to in subsection (1), (b) entry into the dwelling-house is necessary for any purpose relating to the administration or enforcement of this Part, and (c) entry into the dwelling-house has been, or there are reasonable grounds to believe that entry will be, refused, the judge may issue a warrant authorizing an authorized person to enter the dwelling-house subject to such conditions as are specified in the warrant, but, where the judge is not satisfied that entry into the dwelling-house is necessary for any purpose related to the administration or enforcement of this Part, the judge may (d) order the occupant of the dwelling-house to provide an authorized person with reasonable access to any document or property that is or should be kept in the dwelling-house, and (e) make such other order as is appropriate in the circumstances to carry out the purposes of this Part, to the extent that access was or may be expected to be refused and that the document or property is or may be expected to be kept in the dwelling-house.",
    ),

    # --- s. 289: Requirement to provide documents or information ---
    rule(
        "ARI-289-1", "289", "289(1)", "power",
        "Minister",
        "Despite any other provision of Part IX and subject to s. 289(2), may for any purpose related to the administration or enforcement of a listed international agreement or Part IX (including collection of any amount payable or remittable), by notice served or sent under s. 289(1.1), require any person to provide within a stipulated reasonable time (a) any information or additional information, including a Part IX return, or (b) any document.",
        conditions=[
            "For a purpose related to the administration or enforcement of a listed international agreement or Part IX (including collection)",
            "Notice served or sent in accordance with subsection 289(1.1) stipulating a reasonable time",
        ],
        overrides=[
            ("notwithstanding", "Part IX", "Despite any other provision of this Part"),
            ("subjectTo", "289(2)", "subject to subsection (2)"),
        ],
        quote="Despite any other provision of this Part, the Minister may, subject to subsection (2), for any purpose related to the administration or enforcement of a listed international agreement or this Part, including the collection of any amount payable or remittable under this Part by any person, by a notice served or sent in accordance with subsection (1.1), require that any person provide the Minister, within any reasonable time that is stipulated in the notice, with (a) any information or additional information, including a return under this Part; or (b) any document.",
    ),
    rule(
        "ARI-289-1.1", "289", "289(1.1)", "permission",
        "Minister",
        "A notice under s. 289(1) may be (a) served personally, (b) sent by registered or certified mail, or (c) sent electronically to a bank or credit union that has provided written consent to receive s. 289(1) notices electronically.",
        quote="A notice referred to in subsection (1) may be (a) served personally; (b) sent by registered or certified mail; or (c) sent electronically to a bank or credit union that has provided written consent to receive notices under subsection (1) electronically.",
    ),
    rule(
        "ARI-289-2", "289", "289(2)", "prohibition",
        "Minister",
        "Shall not impose on any third party a requirement under s. 289(1) to provide information or any document relating to one or more unnamed persons unless the Minister first obtains the authorization of a judge under s. 289(3).",
        conditions=[
            "The requirement under subsection 289(1) relates to one or more unnamed persons",
        ],
        exceptions=[
            "The Minister first obtains judicial authorization under subsection 289(3)",
        ],
        overrides=[
            ("exception", "289(3)", "unless the Minister first obtains the authorization of a judge under subsection (3)"),
        ],
        def_links=["ARI-287-JG"],
        quote="The Minister shall not impose on any person (in this section referred to as a “third party”) a requirement under subsection (1) to provide information or any document relating to one or more unnamed persons unless the Minister first obtains the authorization of a judge under subsection (3).",
    ),
    rule(
        "ARI-289-3", "289", "289(3)", "power",
        "judge of the Federal Court",
        "May, on application by the Minister and subject to appropriate conditions, authorize the Minister to impose on a third party a s. 289(1) requirement relating to an unnamed person or group if satisfied by information on oath that (a) the person or group is ascertainable, and (b) the requirement is made to verify compliance by the person or persons in the group with any Part IX duty or obligation. (Subsections 289(4) to (6) are repealed.)",
        conditions=[
            "Application by the Minister supported by information on oath",
            "(a) The unnamed person or group is ascertainable",
            "(b) The requirement is made to verify compliance with any duty or obligation under Part IX",
        ],
        quote="A judge of the Federal Court may, on application by the Minister and subject to any conditions that the judge considers appropriate, authorize the Minister to impose on a third party a requirement under subsection (1) relating to an unnamed person or more than one unnamed person (in this subsection referred to as the “group”) if the judge is satisfied by information on oath that (a) the person or group is ascertainable; and (b) the requirement is made to verify compliance by the person or persons in the group with any duty or obligation under this Part.",
    ),

    # --- ss. 289.1-289.2: Compliance order & tolling ---
    rule(
        "ARI-289.1-1", "289.1", "289.1(1)", "power",
        "judge",
        "On summary application by the Minister, may, despite s. 326(2), order a person to provide any access, assistance, information or document sought under s. 288 or s. 289 if satisfied that (a) the person was required under s. 288 or s. 289 to provide it and did not do so, and (b) in the case of information or a document, it is not protected from disclosure by solicitor-client privilege (within the meaning of s. 293(1), encoded in child block eta-admin-privilege-confidentiality).",
        conditions=[
            "Summary application by the Minister",
            "(a) The person was required under section 288 or 289 to provide the access, assistance, information or document and did not do so",
            "(b) In the case of information or a document, it is not protected from disclosure by solicitor-client privilege within the meaning of subsection 293(1)",
        ],
        exceptions=[
            "Information or a document protected from disclosure by solicitor-client privilege within the meaning of subsection 293(1)",
        ],
        overrides=[
            ("notwithstanding", "326(2)", "despite subsection 326(2)"),
            ("exception", "293(1)", "not protected from disclosure by solicitor-client privilege (within the meaning of subsection 293(1))"),
        ],
        def_links=["ARI-287-JG"],
        quote="On summary application by the Minister, a judge may, despite subsection 326(2), order a person to provide any access, assistance, information or document sought by the Minister under section 288 or 289 if the judge is satisfied that (a) the person was required under section 288 or 289 to provide the access, assistance, information or document and did not do so; and (b) in the case of information or a document, the information or document is not protected from disclosure by solicitor-client privilege (within the meaning of subsection 293(1)).",
    ),
    rule(
        "ARI-289.1-2", "289.1", "289.1(2)", "prohibition",
        "judge / court",
        "An application under s. 289.1(1) must not be heard before the end of five clear days from the day the notice of application is served on the person against whom the order is sought.",
        conditions=[
            "An application is made under subsection 289.1(1)",
        ],
        quote="An application under subsection (1) must not be heard before the end of five clear days from the day the notice of application is served on the person against whom the order is sought.",
    ),
    rule(
        "ARI-289.1-3", "289.1", "289.1(3)", "power",
        "judge making an order under subsection 289.1(1)",
        "May impose any conditions in respect of the order that the judge considers appropriate.",
        def_links=["ARI-287-JG"],
        quote="The judge making an order under subsection (1) may impose any conditions in respect of the order that the judge considers appropriate.",
    ),
    rule(
        "ARI-289.1-4", "289.1", "289.1(4)", "power",
        "judge",
        "If a person fails or refuses to comply with a compliance order under s. 289.1, may find the person in contempt of court, and the person is subject to the processes and punishments of the court to which the judge is appointed.",
        conditions=[
            "The person fails or refuses to comply with an order under section 289.1",
        ],
        def_links=["ARI-287-JG"],
        quote="If a person fails or refuses to comply with an order, a judge may find the person in contempt of court and the person is subject to the processes and the punishments of the court to which the judge is appointed.",
    ),
    rule(
        "ARI-289.1-5", "289.1", "289.1(5)", "permission",
        "party appealing a subsection 289.1(1) order",
        "An order by a judge under s. 289.1(1) may be appealed to a court having appellate jurisdiction over decisions of the court to which the judge is appointed; an appeal does not suspend execution of the order unless so ordered by a judge of the appellate court.",
        exceptions=[
            "Execution of the order is suspended only if so ordered by a judge of the appellate court",
        ],
        def_links=["ARI-287-JG"],
        quote="An order by a judge under subsection (1) may be appealed to a court having appellate jurisdiction over decisions of the court to which the judge is appointed. An appeal does not suspend the execution of the order unless it is so ordered by a judge of the court to which the appeal is made.",
    ),
    rule(
        "ARI-289.2", "289.2", "289.2", "applicationGate",
        "computation of the assessment limitation period under section 296 or 297",
        "Shall not count in computing the period within which an assessment may be made under s. 296 or 297: (a) where served or sent a s. 289(1) notice, the period from an application for judicial review of the requirement until final disposition; and (b) where the Minister commences a s. 289.1(1) compliance-order application, the period from the person's notice of appearance or other opposition until final disposition.",
        conditions=[
            "(a) Person served/sent a subsection 289(1) notice applies for judicial review of the requirement; OR (b) Minister commences a subsection 289.1(1) application and the person files a notice of appearance or otherwise opposes it",
        ],
        quote="The following periods of time shall not be counted in the computation of the period of time within which an assessment of a person may be made under section 296 or 297: (a) if the person is served or sent a notice of a requirement under subsection 289(1), the period of time between the day on which an application for judicial review in respect of the requirement is made and the day on which the application is finally disposed of; and (b) if an application is commenced by the Minister under subsection 289.1(1) to order the person to provide any access, assistance, information or document, the period of time between the day on which the person files a notice of appearance, or otherwise opposes the application, and the day on which the application is finally disposed of.",
    ),

    # --- ss. 290, 290.1, 290.2: Search warrants & seized things ---
    rule(
        "ARI-290-1", "290", "290(1)", "power",
        "judge",
        "May, on ex parte application by the Minister, issue a warrant authorizing any named person to enter and search any building, receptacle or place for any document or thing that may afford evidence of a Part IX offence, seize it, and as soon as practicable bring it before or report on it to the judge (or another judge of the same court) to be dealt with under s. 290.",
        conditions=[
            "Ex parte application by the Minister",
        ],
        def_links=["ARI-287-JG"],
        quote="A judge may, on ex parte application by the Minister, issue a warrant authorizing any person named therein to enter and search any building, receptacle or place for any document or thing that may afford evidence of the commission of an offence under this Part and to seize the document or thing and, as soon as is practicable, bring it before, or make a report in respect thereof to, the judge or, where that judge is unable to act, another judge of the same court, to be dealt with by the judge in accordance with this section.",
    ),
    rule(
        "ARI-290-2", "290", "290(2)", "duty",
        "Minister applying under subsection 290(1)",
        "An application under s. 290(1) shall be supported by information on oath establishing the facts on which the application is based.",
        conditions=[
            "An application is made under subsection 290(1)",
        ],
        quote="An application under subsection (1) shall be supported by information on oath establishing the facts on which the application is based.",
    ),
    rule(
        "ARI-290-3", "290", "290(3)", "power",
        "judge",
        "May issue a s. 290(1) warrant where satisfied that there are reasonable grounds to believe that (a) an offence under Part IX has been committed, (b) a document or thing that may afford evidence of the offence is likely to be found, and (c) the building, receptacle or place specified in the application is likely to contain it.",
        conditions=[
            "Judge is satisfied of reasonable grounds to believe paragraphs (a), (b), and (c)",
        ],
        def_links=["ARI-287-JG"],
        quote="A judge may issue a warrant referred to in subsection (1) where the judge is satisfied that there are reasonable grounds to believe that (a) an offence under this Part has been committed; (b) a document or thing that may afford evidence of the commission of the offence is likely to be found; and (c) the building, receptacle or place specified in the application is likely to contain such a document or thing.",
    ),
    rule(
        "ARI-290-4", "290", "290(4)", "duty",
        "warrant issued under subsection 290(1)",
        "Shall refer to the offence for which it is issued, identify the building, receptacle or place to be searched and the person alleged to have committed the offence, and be reasonably specific as to any document or thing to be searched for and seized.",
        quote="A warrant issued under subsection (1) shall refer to the offence for which it is issued, identify the building, receptacle or place to be searched and the person who is alleged to have committed the offence, and it shall be reasonably specific as to any document or thing to be searched for and seized.",
    ),
    rule(
        "ARI-290-5", "290", "290(5)", "power",
        "person executing a warrant issued under subsection 290(1)",
        "May seize, in addition to the document or thing referred to in s. 290(1), any other document or thing believed on reasonable grounds to afford evidence of a Part IX offence, and shall as soon as practicable bring it before or report on it to the issuing judge (or another judge of the same court) to be dealt with under s. 290.",
        conditions=[
            "Person is executing a warrant issued under subsection 290(1)",
            "Reasonable grounds to believe the additional document or thing affords evidence of a Part IX offence",
        ],
        def_links=["ARI-287-JG"],
        quote="Any person who executes a warrant issued under subsection (1) may seize, in addition to the document or thing referred to in that subsection, any other document or thing that the person believes on reasonable grounds affords evidence of the commission of an offence under this Part and shall, as soon as is practicable, bring the document or thing before, or make a report in respect thereof to, the judge who issued the warrant or, where that judge is unable to act, another judge of the same court, to be dealt with by the judge in accordance with this section.",
    ),
    rule(
        "ARI-290-6", "290", "290(6)", "duty",
        "judge (and Minister)",
        "Subject to s. 290(7), where any document or thing seized under s. 290(1) or (5) is brought before or reported to a judge, the judge shall, unless the Minister waives retention, order it retained by the Minister, who shall take reasonable care to preserve it until the conclusion of any investigation or until required for a criminal proceeding.",
        conditions=[
            "Document or thing seized under subsection 290(1) or (5) is brought before or reported to a judge",
        ],
        exceptions=[
            "The Minister waives retention",
        ],
        overrides=[
            ("subjectTo", "290(7)", "Subject to subsection (7)"),
        ],
        def_links=["ARI-287-JG"],
        quote="Subject to subsection (7), where any document or thing seized under subsection (1) or (5) is brought before a judge or a report in respect thereof is made to a judge, the judge shall, unless the Minister waives retention, order that it be retained by the Minister, who shall take reasonable care to ensure that it is preserved until the conclusion of any investigation into the offence in relation to which the document or thing was seized or until it is required to be produced for the purposes of a criminal proceeding.",
    ),
    rule(
        "ARI-290-7", "290", "290(7)", "power",
        "judge",
        "Subject to s. 290.2, where a seized document or thing is brought before or reported to a judge, may on the judge's own motion or on summary application by an interested person (on three clear days' notice to the Deputy Attorney General of Canada) order it returned to the person from whom it was seized or who is legally entitled to it, if satisfied it (a) will not be required for an investigation or criminal proceeding, or (b) was not seized in accordance with the warrant or s. 290.",
        conditions=[
            "Seized document or thing brought before or reported to a judge",
            "On judge's own motion OR summary application by an interested person on three clear days' notice to the Deputy Attorney General of Canada",
            "Satisfied of paragraph (a) or (b)",
        ],
        overrides=[
            ("subjectTo", "290.2(1)", "Subject to section 290.2"),
            ("subjectTo", "290.2(2)", "Subject to section 290.2"),
        ],
        def_links=["ARI-287-JG"],
        quote="Subject to section 290.2, if any document or thing seized under subsection (1) or (5) is brought before a judge or a report in respect of any document or thing seized is made to a judge, the judge may, on the judge’s own motion or on summary application by a person with an interest in the document or thing on three clear days notice of application to the Deputy Attorney General of Canada, order that the document or thing be returned to the person from whom it was seized or the person who is otherwise legally entitled to it, if the judge is satisfied that the document or thing (a) will not be required for an investigation or a criminal proceeding; or (b) was not seized in accordance with the warrant or this section.",
    ),
    rule(
        "ARI-290-8", "290", "290(8)", "permission",
        "person from whom any document or thing is seized under section 290",
        "Entitled, at all reasonable times and subject to reasonable conditions imposed by the Minister, to inspect the seized document or thing and, for a document, to obtain one copy at the expense of the Minister.",
        quote="The person from whom any document or thing is seized under this section is entitled, at all reasonable times and subject to such reasonable conditions as may be imposed by the Minister, to inspect the document or thing and, in the case of a document, to obtain one copy of the document at the expense of the Minister.",
    ),
    rule(
        "ARI-290.1-1", "290.1", "290.1(1)", "power",
        "judge / issuing authority (for an authorized person)",
        "For the purposes of Part IX and subject to s. 290.1(2), a warrant may be issued under s. 487.01(1) of the Criminal Code to an authorized person even though that person is not a peace officer.",
        overrides=[
            ("subjectTo", "290.1(2)", "subject to subsection (2)"),
            ("notwithstanding", "Criminal Code 487.01(1)", "even though that person is not a peace officer"),
        ],
        def_links=["ARI-287-AP"],
        quote="For the purposes of this Part and subject to subsection (2), a warrant may be issued under subsection 487.01(1) of the Criminal Code to an authorized person even though that person is not a peace officer.",
    ),
    rule(
        "ARI-290.1-2", "290.1", "290.1(2)", "prohibition",
        "warrant issued under subsection 290.1(1)",
        "The warrant is not to authorize the observation of a person by means of a video camera or other similar electronic device.",
        quote="The warrant is not to authorize the observation of a person by means of a video camera or other similar electronic device.",
    ),
    rule(
        "ARI-290.2-1", "290.2", "290.2(1)", "applicationGate",
        "authorized person who has seized anything under a Criminal Code warrant, Criminal Code s. 487.11 or 489, or Part IX duties",
        "Subsection 290.2(2) applies to an authorized person who has seized anything (a) under a warrant issued under the Criminal Code, (b) under s. 487.11 or 489 of the Criminal Code, or (c) in the execution of duties under Part IX.",
        overrides=[("subjectTo", "290.2(2)", "Subsection (2) applies")],
        def_links=["ARI-287-AP"],
        quote="Subsection (2) applies to an authorized person who has seized anything (a) under a warrant issued under the Criminal Code; (b) under section 487.11 or 489 of the Criminal Code; or (c) in the execution of duties under this Part.",
    ),
    rule(
        "ARI-290.2-2", "290.2", "290.2(2)", "duty",
        "authorized person to whom subsection 290.2(2) applies",
        "If satisfied that the circumstances set out in subparagraphs 489.1(1)(a)(i) and (ii) of the Criminal Code apply in respect of the thing seized, shall as soon as practicable return the thing seized and report in accordance with para. 489.1(1)(a) of the Criminal Code.",
        conditions=[
            "Subsection 290.2(1) applies to the authorized person",
            "Authorized person is satisfied that subparagraphs 489.1(1)(a)(i) and (ii) of the Criminal Code apply",
        ],
        def_links=["ARI-287-AP"],
        quote="If the authorized person is satisfied that the circumstances set out in subparagraphs 489.1(1)(a)(i) and (ii) of the Criminal Code apply in respect of the thing seized, the authorized person is, as soon as practicable, to return the thing seized and report in accordance with paragraph 489.1(1)(a) of that Act.",
    ),

    # --- s. 291: Copies & Compliance ---
    rule(
        "ARI-291-1", "291", "291(1)", "power",
        "person who seized, inspected, audited, examined or received a document under s. 276 or ss. 288-290, or any CRA officer",
        "May make or cause to be made one or more copies of the document (and for an electronic document, a print-out), and any document purporting to be certified by the Minister or an authorized person as a copy or print-out made under s. 291 is evidence of the nature and content of the original with the same probative force as the original proven in the ordinary way.",
        conditions=[
            "Document is seized, inspected, audited, examined or provided under section 276 or any of sections 288 to 290",
        ],
        def_links=["ARI-287-AP"],
        quote="If any document is seized, inspected, audited, examined or provided under any of sections 276 and 288 to 290, the person by whom it is seized, inspected, audited or examined or to whom it is provided or any officer of the Canada Revenue Agency may make or cause to be made one or more copies of it and, in the case of an electronic document, make or cause to be made a print-out of the electronic document, and any document purporting to be certified by the Minister or an authorized person to be a copy of the document, or to be a print-out of an electronic document, made under this section is evidence of the nature and content of the original document and has the same probative force as the original document would have if it were proven in the ordinary way.",
    ),
    rule(
        "ARI-291-2", "291", "291(2)", "prohibition",
        "every person",
        "No person shall, physically or otherwise, do or attempt to (a) interfere with, hinder or molest any official (as defined in s. 295, encoded in child block eta-admin-privilege-confidentiality) doing anything authorized under Part IX, or (b) prevent any official from doing anything authorized under Part IX; and every person shall, unless unable to do so, do everything required by or pursuant to s. 291(1) or any of ss. 288 to 290 and 292.",
        exceptions=[
            "For the positive compliance duty: where the person is unable to do so",
        ],
        quote="No person shall, physically or otherwise, do or attempt to do any of the following: (a) interfere with, hinder or molest any official (in this subsection having the same meaning as in section 295) doing anything the official is authorized to do under this Part, or (b) prevent any official from doing anything the official is authorized to do under this Part and every person shall, unless the person is unable to do so, do everything the person is required to do by or pursuant to subsection (1) or any of sections 288 to 290 and 292.",
    ),

    # --- s. 292: Foreign-based information or document ---
    rule(
        "ARI-292-1", "292", "292(1)", "definition",
        "the Act",
        'Defines "foreign-based information or document" for s. 292 as any information or document available or located outside Canada that may be relevant to the administration or enforcement of Part IX, including the collection of any amount payable or remittable under Part IX by any person.',
        quote="For the purposes of this section, foreign-based information or document means any information or document that is available or located outside Canada and that may be relevant to the administration or enforcement of this Part, including the collection of any amount payable or remittable under this Part by any person.",
    ),
    rule(
        "ARI-292-2", "292", "292(2)", "power",
        "Minister",
        "Despite any other provision of Part IX, may by a notice served or sent in accordance with s. 292(3.1) require a person resident in Canada or a non-resident person that carries on business in Canada to provide any foreign-based information or document.",
        conditions=[
            "Recipient is a person resident in Canada or a non-resident person carrying on business in Canada",
            "Notice served or sent in accordance with subsection 292(3.1)",
        ],
        overrides=[
            ("notwithstanding", "Part IX", "Despite any other provision of this Part"),
        ],
        def_links=["ARI-292-1"],
        quote="Despite any other provision of this Part, the Minister may, by a notice served or sent in accordance with subsection (3.1), require a person resident in Canada or a non-resident person that carries on business in Canada to provide any foreign-based information or document.",
    ),
    rule(
        "ARI-292-3", "292", "292(3)", "duty",
        "notice issued under subsection 292(2)",
        "Shall set out (a) a reasonable period of time of not less than 90 days for providing the information or document, (b) a description of the information or document sought, and (c) the consequences under s. 292(8) of failing to provide it within the period set out in the notice.",
        def_links=["ARI-292-1"],
        quote="A notice referred to in subsection (2) shall set out (a) a reasonable period of time of not less than ninety days for the provision of the information or document; (b) a description of the information or document being sought; and (c) the consequences under subsection (8) to the person of the failure to provide the information or document being sought within the period of time set out in the notice.",
    ),
    rule(
        "ARI-292-3.1", "292", "292(3.1)", "permission",
        "Minister",
        "A notice under s. 292(2) may be (a) served personally, (b) sent by registered or certified mail, or (c) sent electronically to a bank or credit union that has provided written consent to receive s. 292(2) notices electronically.",
        quote="A notice referred to in subsection (2) may be (a) served personally; (b) sent by registered or certified mail; or (c) sent electronically to a bank or credit union that has provided written consent to receive notices under subsection (2) electronically.",
    ),
    rule(
        "ARI-292-4", "292", "292(4)", "permission",
        "person served or sent a notice of a requirement under subsection 292(2)",
        "May, within 90 days after the day on which the notice is served or sent, apply to a judge for a review of the requirement.",
        conditions=[
            "Served or sent a notice of a requirement under subsection 292(2)",
            "Applied within 90 days after the day the notice is served or sent",
        ],
        def_links=["ARI-287-JG"],
        quote="If a person is served or sent a notice of a requirement under subsection (2), the person may, within 90 days after the day on which the notice is served or sent, apply to a judge for a review of the requirement.",
    ),
    rule(
        "ARI-292-5", "292", "292(5)", "power",
        "judge",
        "On hearing an application under s. 292(4) in respect of a requirement, may (a) confirm the requirement, (b) vary it if satisfied appropriate in the circumstances, or (c) set it aside if satisfied it is unreasonable.",
        conditions=[
            "Hearing an application under subsection 292(4)",
        ],
        def_links=["ARI-287-JG"],
        quote="On hearing an application under subsection (4) in respect of a requirement, a judge may (a) confirm the requirement; (b) vary the requirement if satisfied that it is appropriate in the circumstances; or (c) set aside the requirement if satisfied that it is unreasonable.",
    ),
    rule(
        "ARI-292-6", "292", "292(6)", "applicationGate",
        "judge reviewing a requirement under subsection 292(5)",
        "For the purposes of s. 292(5), a requirement shall not be considered unreasonable because the information or document is under the control of or available to a non-resident person not controlled by the person served/sent the notice, if that person is related to the non-resident person.",
        conditions=[
            "Information or document is under the control of or available to a non-resident person not controlled by the noticed person",
            "The noticed person is related to that non-resident person",
        ],
        def_links=["ARI-292-1"],
        quote="For the purposes of subsection (5), a requirement to provide information or a document shall not be considered to be unreasonable because the information or document is under the control of or available to a non-resident person that is not controlled by the person on which the notice of the requirement under subsection (2) is served, or to which that notice is sent, if that person is related to the non-resident person.",
    ),
    rule(
        "ARI-292-7", "292", "292(7)", "applicationGate",
        "computation of the notice compliance period and the s. 296/297 assessment period",
        "The period between the day an application for review is made under s. 292(4) and the day it is finally disposed of shall not be counted in computing (a) the period of time set out in the notice of requirement, and (b) the period of time within which an assessment may be made under s. 296 or 297.",
        conditions=[
            "An application for review of a requirement is made under subsection 292(4)",
        ],
        quote="The period of time between the day on which an application for the review of a requirement is made under subsection (4) and the day on which the application is finally disposed of shall not be counted in the computation of (a) the period of time set out in the notice of the requirement; and (b) the period of time within which an assessment may be made under section 296 or 297.",
    ),
    rule(
        "ARI-292-8", "292", "292(8)", "duty",
        "any court having jurisdiction in a civil proceeding relating to the administration or enforcement of Part IX",
        "If a person fails to comply substantially with a notice served or sent under s. 292(2) and the notice is not set aside under s. 292(5), shall, on motion of the Minister, prohibit the introduction by that person of any foreign-based information or document covered by that notice.",
        conditions=[
            "The person fails to comply substantially with a notice served or sent under subsection 292(2)",
            "The notice is not set aside under subsection 292(5)",
            "Motion is made by the Minister in a civil proceeding relating to the administration or enforcement of Part IX",
        ],
        def_links=["ARI-292-1"],
        quote="If a person fails to comply substantially with a notice served or sent under subsection (2) and if the notice is not set aside under subsection (5), any court having jurisdiction in a civil proceeding relating to the administration or enforcement of this Part shall, on motion of the Minister, prohibit the introduction by that person of any foreign-based information or document covered by that notice.",
    ),
]


COMBOS = [
    ("ARI-286-3.2", "286(3.1)", "exception"),
    ("ARI-286-6", "286(3)", "exception"),
    ("ARI-288-1", "288(2)", "subjectTo"),
    ("ARI-288-2", "288(3)", "exception"),
    ("ARI-289-1", "289(2)", "subjectTo"),
    ("ARI-289-2", "289(3)", "exception"),
    ("ARI-290-6", "290(7)", "subjectTo"),
    ("ARI-290-7", "290.2(1)", "subjectTo"),
    ("ARI-290-7", "290.2(2)", "subjectTo"),
    ("ARI-290.1-1", "290.1(2)", "subjectTo"),
]


def lean_str(s: str) -> str:
    esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    return f'"{esc}"'


def lean_name(rid: str) -> str:
    return "rule_" + re.sub(r"[^A-Za-z0-9]", "_", rid.replace(".", "p")).lower()


def render(rules, labels, definition_ids, combos, out_path):
    sorted_labels = sorted(labels)
    lines = [
        "-- Generated by tools/rules_eta-admin-records-inspections.py from its encoded rule data. Do not edit by hand.",
        f"-- Excise Tax Act ({CHAPTER}): rules block {BLOCK},",
        "-- Part IX, Division VIII, Subdivision C (ss. 286-292): records, inspections, and enforcement.",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in sorted_labels)}]",
        "",
        f"def definitionIds : List String := [{', '.join(lean_str(x) for x in definition_ids)}]",
        "",
    ]

    for r in rules:
        nm = lean_name(r["id"])
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)"
            for a in r["amounts"]
        )
        ovrs = ", ".join(
            "{ kind := ." + o["kind"]
            + ", target := " + lean_str(o["target"])
            + ", targetEncoded := " + ("true" if o["targetEncoded"] else "false")
            + ", words := " + lean_str(o["words"])
            + ", note := \"\" }"
            for o in r["overrides"]
        )
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.extend([
            f"def {nm} : Rule :=",
            f"  {{ id := {lean_str(r['id'])},",
            f"    provision := {lean_str(r['provision'])},",
            f"    sectionLabel := {lean_str(r['section'])},",
            f"    kind := .{r['kind']},",
            f"    actor := {lean_str(r['subject'])},",
            f"    statement := {lean_str(r['statement'])},",
            f"    conditions := [{conds}],",
            f"    overrides := [{ovrs}],",
            f"    quote := {lean_str(r['quote'])},",
            f"    formula := none,",
            f"    amounts := [{amts}],",
            f"    defLinks := [{links}] }}",
            "",
        ])

    rule_names = ", ".join(lean_name(r["id"]) for r in rules)
    lines.extend([
        f"def rules : List Rule := [{rule_names}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])

    for i, (rid, target, kind) in enumerate(combos, 1):
        lines.append(
            f"theorem combo_edge_{i} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )

    lines.extend([
        "",
        f"end {NAMESPACE}",
        "",
    ])
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))


def main():
    labels = load_structural_labels()
    texts = load_section_texts()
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
            o["targetEncoded"] = (o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")

    for rid, target, kind in COMBOS:
        if not any(
            r["id"] == rid and any(o["target"] == target and o["kind"] == kind for o in r["overrides"])
            for r in rules
        ):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")

    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)

    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    os.makedirs(os.path.dirname(EXPORT), exist_ok=True)
    render(rules, labels, definition_ids, COMBOS, SLICE)
    with open(EXPORT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")

    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    n_conds = sum(len(r["conditions"]) for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, "
        f"0 typed formulas, {n_conds} prose conditions, {len(COMBOS)} combination theorems"
    )
    print("all quote, override-words, section, and defLink checks pass")


if __name__ == "__main__":
    main()
