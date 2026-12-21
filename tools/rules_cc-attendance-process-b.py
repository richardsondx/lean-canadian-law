#!/usr/bin/env python3
# Drafter: Google Gemini (google/gemini-4-neon)
# Reader: Google Gemini (google/gemini-4-neon, blind bilingual second-reading subagent)
"""Rules layer: Criminal Code (C-46), block cc-attendance-process-b:
Part XXII, ss. 704 to 708.1 — warrant for absconding witness (s. 704),
warrant if witness does not attend and warrant endorsement/undertaking
variation (s. 705), release on undertaking by peace officer (s. 705.1),
detention or recognizance of arrested witness (s. 706), 30-day review and
90-day maximum detention period (s. 707), contempt of court and summary
punishment up to $5,000 / 2 years less a day (s. 708), and probative force
of electronically transmitted copies (s. 708.1).

Block id: cc-attendance-process-b. Claim issue #1335 (Ref #1221, Ref #975).
Statement hash: stmt-bb984339.
Regeneration source: Justice Canada laws-lois-xml 855cdfc, C-46.xml (EN and FR),
lims:pit-date 2026-07-18, lims:current-date 2026-07-21. The original reading's
2026-10-29 claim is preserved in the registry. See the source review on #1459.

Inventory: 7 live sections in ss. 704-708.1 (0 repealed), yielding 25 live
operative rules. No local definition sections and no closed-form arithmetic
formulas appear in ss. 704-708.1 (the $5,000 maximum fine in s. 708(2) is
recorded in `amounts`).

Run: python3 tools/rules_cc-attendance-process-b.py
Then: lake build CaLaw.Rules.CcAttendanceProcessB
"""

import hashlib
import html
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_ROOT = os.path.join(ROOT, "src-data", "laws-lois-xml")
EN_SHA256 = "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"
FR_SHA256 = "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"
CHAPTER = "C-46"
BLOCK = "cc-attendance-process-b"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcAttendanceProcessB.lean")
NAMESPACE = "CaLaw.Rules.CcAttendanceProcessB"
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


def checked_xml(relative_path, expected):
    with open(os.path.join(XML_ROOT, relative_path), "rb") as source:
        data = source.read()
    actual = hashlib.sha256(data).hexdigest()
    if actual != expected:
        raise ValueError(f"source digest mismatch for {relative_path}: {actual}")
    return data


def load_section_texts():
    # Quotes below are English. Require the complete reviewed source pair.
    checked_xml("fra/lois/C-46.xml", FR_SHA256)
    root = ET.fromstring(checked_xml("eng/acts/C-46.xml", EN_SHA256))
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
    # --- s. 704: Warrant for absconding witness ---
    rule(
        "APB-704-1", "704", "704(1)", "power",
        "justice",
        "Where a person is bound by recognizance to give evidence in any proceedings and the justice is satisfied on written information under oath that the person is about to abscond or has absconded, may issue a warrant in Form 18 directing a peace officer to arrest that person and bring them before the court, judge, justice, or provincial court judge before whom they are bound to appear.",
        conditions=[
            "Person is bound by recognizance to give evidence in any proceedings",
            "Justice is satisfied on information in writing and under oath that the person is about to abscond or has absconded",
        ],
        quote="Where a person is bound by recognizance to give evidence in any proceedings, a justice who is satisfied on information being made before him in writing and under oath that the person is about to abscond or has absconded may issue his warrant in Form 18 directing a peace officer to arrest that person and to bring him before the court, judge, justice or provincial court judge before whom he is bound to appear.",
    ),
    rule(
        "APB-704-2", "704", "704(2)", "applicationGate",
        "warrant issued under section 704",
        "Section 528 (endorsement of warrant) applies, with such modifications as the circumstances require, to a warrant issued under s. 704.",
        quote="Section 528 applies, with such modifications as the circumstances require, to a warrant issued under this section.",
    ),
    rule(
        "APB-704-3", "704", "704(3)", "permission",
        "person arrested under section 704",
        "Entitled, on request, to receive a copy of the information on which the warrant for their arrest was issued.",
        conditions=[
            "Person is arrested under section 704 and requests a copy of the information",
        ],
        quote="A person who is arrested under this section is entitled, on request, to receive a copy of the information on which the warrant for his arrest was issued.",
    ),

    # --- s. 705: Warrant if witness does not attend ---
    rule(
        "APB-705-1", "705", "705(1)", "power",
        "court, judge, justice or provincial court judge before whom a subpoenaed person was required to attend",
        "If a person served with a subpoena to give evidence in a proceeding does not attend or remain in attendance, may issue a warrant in Form 17 for their arrest if established that (a) the subpoena was served in accordance with Part XXII, and (b) the person is likely to give material evidence.",
        conditions=[
            "Person served with a subpoena to give evidence does not attend or remain in attendance",
            "(a) Established that the subpoena was served in accordance with Part XXII",
            "(b) Established that the person is likely to give material evidence",
        ],
        quote="If a person who has been served with a subpoena to give evidence in a proceeding does not attend or remain in attendance, the court, judge, justice or provincial court judge before whom that person was required to attend may issue a warrant in Form 17 for the arrest of that person if it is established (a) that the subpoena has been served in accordance with this Part, and (b) that the person is likely to give material evidence.",
    ),
    rule(
        "APB-705-2", "705", "705(2)", "power",
        "court, judge, justice or provincial court judge before whom a person bound by recognizance was bound to attend",
        "If a person bound by a recognizance to attend to give evidence in any proceeding does not attend or does not remain in attendance, may issue a warrant in Form 17 for the arrest of that person.",
        conditions=[
            "Person bound by a recognizance to attend to give evidence does not attend or does not remain in attendance",
        ],
        quote="If a person who has been bound by a recognizance to attend to give evidence in any proceeding does not attend or does not remain in attendance, the court, judge, justice or provincial court judge before whom that person was bound to attend may issue a warrant in Form 17 for the arrest of that person.",
    ),
    rule(
        "APB-705-3", "705", "705(3)", "applicationGate",
        "warrant issued by a justice or provincial court judge under subsection 705(1) or (2)",
        "May be executed anywhere in Canada.",
        quote="A warrant that is issued by a justice or provincial court judge pursuant to subsection (1) or (2) may be executed anywhere in Canada.",
    ),
    rule(
        "APB-705-4", "705", "705(4)", "power",
        "court, judge, justice or provincial court judge issuing a warrant under section 705",
        "May, by making an endorsement on the warrant in Form 29.1, authorize the release of the person referred to in the warrant on an undertaking with conditions.",
        quote="A court, judge, justice or provincial court judge that issues a warrant under this section may, by making an endorsement on the warrant in Form 29.1, authorize the release of the person referred to in the warrant, on an undertaking with conditions.",
    ),
    rule(
        "APB-705-5", "705", "705(5)", "duty",
        "court, judge, justice or provincial court judge endorsing a warrant under subsection 705(4)",
        "Must include any conditions of the undertaking that it considers necessary to ensure that the person will appear and give evidence in the proceeding.",
        quote="The court, judge, justice or provincial court judge that endorses the warrant must include any conditions of the undertaking that the court, judge, justice or provincial court judge considers necessary to ensure that the person will appear and give evidence in the proceeding.",
    ),
    rule(
        "APB-705-6", "705", "705(6)", "permission",
        "person referred to in subsection 705(1) or (2) released on an undertaking",
        "May apply to the court, judge, justice or provincial court judge to vary the undertaking in respect of which they have been released.",
        quote="The person referred to in subsections (1) or (2) may apply to the court, judge, justice or provincial court judge to vary the undertaking in respect of which they have been released.",
    ),
    rule(
        "APB-705-7", "705", "705(7)", "applicationGate",
        "undertaking varied under subsection 705(6)",
        "An undertaking that is varied under s. 705(6) is deemed to be an undertaking given under s. 705.1.",
        overrides=[
            ("deeming", "705.1(1)", "An undertaking that is varied under subsection (6) is deemed to be an undertaking given under section 705.1"),
        ],
        quote="An undertaking that is varied under subsection (6) is deemed to be an undertaking given under section 705.1.",
    ),

    # --- s. 705.1: Release — undertaking ---
    rule(
        "APB-705.1-1", "705.1", "705.1(1)", "power",
        "peace officer",
        "If a person has been arrested by a peace officer under a s. 705(1) or (2) warrant endorsed under s. 705(4), may release the person if they give an undertaking in Form 10.1.",
        conditions=[
            "Person was arrested by a peace officer under a warrant issued under subsection 705(1) or (2)",
            "Warrant was endorsed under subsection 705(4)",
            "Person gives an undertaking in Form 10.1",
        ],
        quote="If a person has been arrested by a peace officer under a warrant issued under subsection 705(1) or (2) and the warrant has been endorsed under subsection 705(4), a peace officer may release the person if they give an undertaking in Form 10.1.",
    ),
    rule(
        "APB-705.1-2", "705.1", "705.1(2)", "duty",
        "undertaking in Form 10.1 under section 705.1",
        "Must set out (a) the name, date of birth, and contact information of the person, and (b) information about the proceeding in which the person was served a subpoena or bound by a recognizance to attend to give evidence.",
        quote="The undertaking must set out (a) the name, date of birth and contact information of the person; and (b) information about the proceeding in which the person was served a subpoena or bound by a recognizance, to attend to give evidence.",
    ),
    rule(
        "APB-705.1-3", "705.1", "705.1(3)", "duty",
        "undertaking under section 705.1",
        "Must include a condition that the person attend court at the time and place stated in the undertaking and attend afterwards as required by the court.",
        quote="The undertaking must include a condition that the person attend court at the time and place stated in the undertaking and to attend afterwards as required by the court.",
    ),
    rule(
        "APB-705.1-4", "705.1", "705.1(4)", "duty",
        "undertaking under section 705.1",
        "Must include any condition imposed by the court, judge, justice or provincial court judge under s. 705(5) and set out in the Form 29.1 endorsement.",
        quote="The undertaking must include any condition that is imposed by the court, judge, justice or provincial court judge under subsection 705(5) and set out in the endorsement made in Form 29.1.",
    ),
    rule(
        "APB-705.1-5", "705.1", "705.1(5)", "duty",
        "peace officer releasing a person under section 705.1",
        "The person referred to in s. 705(1) or (2) shall be requested to sign their undertaking in duplicate, and whether or not they comply with that request, one of the duplicates shall be given to them.",
        quote="The person referred to in subsection 705(1) or (2) shall be requested to sign in duplicate their undertaking and, whether or not they comply with that request, one of the duplicates shall be given to them.",
    ),
    rule(
        "APB-705.1-6", "705.1", "705.1(6)", "saving",
        "undertaking under section 705.1",
        "If the person fails or refuses to sign, the lack of the person's signature does not invalidate the undertaking.",
        conditions=[
            "The person fails or refuses to sign the undertaking",
        ],
        quote="If the person fails or refuses to sign, the lack of the person’s signature does not invalidate the undertaking.",
    ),
    rule(
        "APB-705.1-7", "705.1", "705.1(7)", "applicationGate",
        "conditions of an undertaking under section 705.1",
        "Remain in effect until they are cancelled or changed, or until the person appears and remains in attendance at the proceeding as required by the mandatory condition.",
        quote="The conditions with respect to the undertaking remain in effect until they are cancelled or changed or until the person appears and remains in attendance at the proceeding as required by the mandatory condition.",
    ),

    # --- ss. 706-707: Detention & maximum period ---
    rule(
        "APB-706", "706", "706", "power",
        "court, judge, provincial court judge or justice",
        "If a person is brought before them under a warrant issued under s. 698(2), s. 704, or s. 705, may, so that the person will appear and give evidence when required, order that the person be detained in custody or be released on recognizance, with or without sureties.",
        conditions=[
            "Person is brought before the court, judge, provincial court judge or justice under a warrant issued under subsection 698(2) or section 704 or 705",
        ],
        quote="If a person is brought before a court, judge, provincial court judge or justice under a warrant issued under subsection 698(2) or section 704 or 705, the court, judge, provincial court judge or justice may, so that the person will appear and give evidence when required, order that the person be detained in custody or be released on recognizance, with or without sureties.",
    ),
    rule(
        "APB-707-1", "707", "707(1)", "prohibition",
        "detaining authority",
        "No person shall be detained in custody under the authority of any provision of the Criminal Code, for the purpose only of appearing and giving evidence when required as a witness, for any period exceeding 30 days unless prior to the expiration of those 30 days they have been brought before a judge of a superior court of criminal jurisdiction in the province in which they are being detained.",
        conditions=[
            "Detention is under the Criminal Code for the purpose only of appearing and giving evidence as a witness",
        ],
        exceptions=[
            "Prior to expiration of 30 days, the person is brought before a judge of a superior court of criminal jurisdiction in the province of detention",
        ],
        quote="No person shall be detained in custody under the authority of any provision of this Act, for the purpose only of appearing and giving evidence when required as a witness, for any period exceeding thirty days unless prior to the expiration of those thirty days he has been brought before a judge of a superior court of criminal jurisdiction in the province in which he is being detained.",
    ),
    rule(
        "APB-707-2", "707", "707(2)", "duty",
        "judge of a superior court of criminal jurisdiction and person having custody of the witness",
        "Where prior to expiration of the 30 days in s. 707(1) a detained witness applies to be brought before a superior court judge, the judge shall fix a hearing time prior to expiration of the 30 days and cause notice to be given to the witness, the custodian, and any other specified persons; and at the fixed time the custodian shall cause the witness to be brought before a judge of the court.",
        conditions=[
            "Prior to expiration of the 30-day period in subsection 707(1), a detained witness applies to be brought before a judge of a superior court of criminal jurisdiction",
        ],
        quote="Where at any time prior to the expiration of the thirty days referred to in subsection (1), a witness being detained in custody as described in that subsection applies to be brought before a judge of a court described therein, the judge before whom the application is brought shall fix a time prior to the expiration of those thirty days for the hearing of the application and shall cause notice of the time so fixed to be given to the witness, the person having custody of the witness and such other persons as the judge may specify, and at the time so fixed for the hearing of the application the person having custody of the witness shall cause the witness to be brought before a judge of the court for that purpose.",
    ),
    rule(
        "APB-707-3", "707", "707(3)", "power",
        "judge of a superior court of criminal jurisdiction",
        "If not satisfied that continued detention of the witness is justified, shall order them discharged or released on recognizance (with or without sureties); if satisfied continued detention is justified, may order continued detention until they comply with s. 550, the trial concludes, or they appear and give evidence when required, except that total detention from first detention shall in no case exceed 90 days.",
        exceptions=[
            "Total period of detention of the witness from the time they were first detained in custody shall not in any case exceed 90 days",
        ],
        quote="If the judge before whom a witness is brought under this section is not satisfied that the continued detention of the witness is justified, the judge shall order them to be discharged or to be released on recognizance, with or without sureties, so that the witness will appear and give evidence when required. However, if the judge is satisfied that the continued detention of the witness is justified, the judge may order their continued detention until they do what is required of them under section 550 or the trial is concluded, or until they appear and give evidence when required, except that the total period of detention of the witness from the time they were first detained in custody shall not in any case exceed 90 days.",
    ),

    # --- ss. 708-708.1: Contempt & electronic copies ---
    rule(
        "APB-708-1", "708", "708(1)", "prohibition",
        "person required by law to attend or remain in attendance to give evidence",
        "A person who, being required by law to attend or remain in attendance for the purpose of giving evidence, fails without lawful excuse to attend or remain in attendance accordingly is guilty of contempt of court.",
        conditions=[
            "Person is required by law to attend or remain in attendance to give evidence",
            "Person fails to attend or remain in attendance",
        ],
        exceptions=[
            "Lawful excuse",
        ],
        quote="A person who, being required by law to attend or remain in attendance for the purpose of giving evidence, fails, without lawful excuse, to attend or remain in attendance accordingly is guilty of contempt of court.",
    ),
    rule(
        "APB-708-2", "708", "708(2)", "penalty",
        "court, judge, justice or provincial court judge (and person guilty of contempt under section 708)",
        "May deal summarily with a person guilty of contempt under s. 708; the person is liable to a fine not exceeding $5,000, imprisonment for a term not exceeding two years less a day, or both, and may be ordered to pay costs incident to service of process under Part XXII and to detention, if any.",
        conditions=[
            "Person is guilty of contempt of court under section 708",
        ],
        amounts=[("maxContemptFine", 5000, 1)],
        quote="A court, judge, justice or provincial court judge may deal summarily with a person who is guilty of contempt of court under this section and that person is liable to a fine not exceeding $5,000 or to imprisonment for a term not exceeding two years less a day, or to both, and may be ordered to pay the costs that are incident to the service of any process under this Part and to that person’s detention, if any.",
    ),
    rule(
        "APB-708-3", "708", "708(3)", "permission",
        "court, judge, justice or provincial court judge",
        "A conviction under s. 708 may be in Form 38 and a warrant of committal in respect of a conviction under s. 708 may be in Form 25.",
        quote="A conviction under this section may be in Form 38 and a warrant of committal in respect of a conviction under this section may be in Form 25.",
    ),
    rule(
        "APB-708.1", "708.1", "708.1", "applicationGate",
        "copy of a summons, warrant or subpoena transmitted by a means of telecommunication that produces a writing",
        "Has the same probative force as the original for the purposes of the Criminal Code.",
        quote="A copy of a summons, warrant or subpoena transmitted by a means of telecommunication that produces a writing has the same probative force as the original for the purposes of this Act.",
    ),
]


COMBOS = [
    ("APB-705-7", "705.1(1)", "deeming"),
]


def lean_str(s: str) -> str:
    esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    return f'"{esc}"'


def lean_name(rid: str) -> str:
    return "rule_" + re.sub(r"[^A-Za-z0-9]", "_", rid.replace(".", "p")).lower()


def render(rules, labels, definition_ids, combos, out_path):
    sorted_labels = sorted(labels)
    lines = [
        "-- Generated by tools/rules_cc-attendance-process-b.py from its encoded rule data. Do not edit by hand.",
        f"-- Criminal Code ({CHAPTER}): rules block {BLOCK},",
        "-- Part XXII (ss. 704-708.1): witness arrest warrants, undertakings, detention limits, contempt, and electronic copies.",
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
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block), "
        f"0 defLinks, 0 typed formulas, {sum(len(r['conditions']) for r in rules)} prose conditions, "
        f"{len(COMBOS)} combination theorems"
    )
    print("all quote, override-words, section, and defLink checks pass")


if __name__ == "__main__":
    main()
