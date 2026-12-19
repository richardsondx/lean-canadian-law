#!/usr/bin/env python3
"""Render the preliminary inquiry evidence and remand rules slice.

Drafting agent: OpenAI Codex GPT-6 Luna. Claim #1711, statement hash
stmt-b828f8ea. Source: Justice Canada laws-lois-xml 855cdfc65207a6906c414e09a77d7f93267c5356.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from accounting import find_labelled, load_sections

ROOT = Path(__file__).resolve().parent.parent
BLOCK = "cc-preliminary-inquiry-evidence-remand"
MODULE = "CcPreliminaryInquiryEvidenceRemand"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
OUT = ROOT / "results" / f"{BLOCK}-rules.json"
SCOPE = ["540", "541", "542", "543", "544", "545", "546", "547", "547.1"]
PIN = "855cdfc65207a6906c414e09a77d7f93267c5356"
DIGESTS = {
    "eng/acts/C-46.xml": "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
    "fra/lois/C-46.xml": "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
}
PROVIDERS = {
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON",
    "CC-2-PROSECUTOR": "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR",
    "CC-2-JUSTICE": "CcJuryPriorConvictionsJurisdiction.rule_CC_2_JUSTICE",
    "CC-2-COUNSEL": "CcJuryQualificationsEmpanelling.rule_CC_2_COUNSEL",
}


def r(suffix, provision, kind, actor, statement, quote, conditions=(),
      overrides=(), defs=("CC-2-JUSTICE",)):
    return {"id": "CC-" + suffix, "provision": provision,
            "section": provision.split("(")[0], "kind": kind,
            "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides),
            "quote": quote, "defLinks": list(defs), "amounts": [],
            "formula": None}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "targetEncoded": False,
            "words": words, "note": note}


RULES = [
    r("540-1-A", "540(1)(a)", "duty", "the justice", "The justice must take under oath the evidence of prosecution witnesses, subject to subsection 537(1.01), and allow the accused or counsel to cross-examine them.", "take the evidence under oath of the witnesses called on the part of the prosecution, subject to subsection 537(1.01), and allow the accused or counsel for the accused to cross-examine them", ("An accused is before a justice holding a preliminary inquiry.",), (edge("subjectTo", "537(1.01)", "subject to subsection 537(1.01)"),), defs=("CC-2-JUSTICE", "CC-2-COUNSEL")),
    r("540-1-B", "540(1)(b)", "duty", "the justice", "The justice must cause a record of each witness's evidence to be taken in the permitted written or stenographic form, or by an authorized sound-recording apparatus in a province where provincial legislation authorizes its use in civil cases.", "cause a record of the evidence of each witness to be taken", ("An accused is before a justice holding a preliminary inquiry.", "The method used must be one of the methods specified in subparagraphs (i) and (ii).")),
    r("540-2-A", "540(2)(a)", "duty", "the justice", "Where a deposition is taken down in writing, before asking the accused whether they wish to call witnesses and in the accused's presence, the justice must cause it to be read to the witness.", "cause the deposition to be read to the witness", ("The deposition is taken down in writing.", "The accused is present.", "This occurs before the justice asks whether the accused wishes to call witnesses.")),
    r("540-2-B", "540(2)(b)", "duty", "the justice", "Where a deposition is taken down in writing, before asking the accused whether they wish to call witnesses and in the accused's presence, the justice must cause the witness to sign it.", "cause the deposition to be signed by the witness", ("The deposition is taken down in writing.", "The accused is present.", "This occurs before the justice asks whether the accused wishes to call witnesses.")),
    r("540-2-C", "540(2)(c)", "duty", "the justice", "Where a deposition is taken down in writing, before asking the accused whether they wish to call witnesses and in the accused's presence, the justice must sign it.", "sign the deposition himself", ("The deposition is taken down in writing.", "The accused is present.", "This occurs before the justice asks whether the accused wishes to call witnesses.")),
    r("540-3", "540(3)", "permission", "the justice", "Where depositions are taken down in writing, the justice may authenticate them by signing each deposition separately or by signing several or all depositions in a manner showing the signature authenticates each.", "Where depositions are taken down in writing, the justice may sign", ("Depositions are taken down in writing.",)),
    r("540-4", "540(4)", "duty", "a stenographer appointed to take down evidence", "A stenographer who is not a duly sworn court stenographer must swear to report the evidence truly and faithfully.", "he shall make oath that he will truly and faithfully report the evidence", ("The stenographer was appointed to take down the evidence.", "The stenographer is not a duly sworn court stenographer."), defs=("CC-2-PERSON",)),
    r("540-5", "540(5)", "duty", "the stenographer", "Where the evidence is taken down by an appointed stenographer, it need not be read to or signed by witnesses; on request of the justice or a party, the stenographer must transcribe all or part of it, and the transcript must carry the appropriate affidavit or certificate of true reporting.", "on request of the justice or of one of the parties, shall be transcribed, in whole or in part, by the stenographer", ("The evidence was taken down by a stenographer appointed by the justice or pursuant to law.", "The justice or a party requests a transcription."), defs=("CC-2-JUSTICE", "CC-2-PERSON")),
    r("540-6", "540(6)", "duty", "the person responsible for the record and transcription", "On request of the justice or a party, a sound-recorded record must be dealt with and transcribed, in whole or in part, certified and used under provincial legislation, with the required modifications.", "on request of the justice or of one of the parties, be dealt with and transcribed, in whole or in part", ("A sound-recording apparatus recorded proceedings under the Act.", "The justice or a party requests it."), defs=("CC-2-JUSTICE", "CC-2-PERSON")),
    r("540-7", "540(7)", "permission", "a justice acting under Part XVIII", "The justice may receive as evidence information that would otherwise be inadmissible if the justice considers it credible or trustworthy in the circumstances, including a witness statement made in writing or otherwise recorded.", "may receive as evidence any information that would not otherwise be admissible but that the justice considers credible or trustworthy in the circumstances", ("The justice acts under Part XVIII.", "The justice considers the information credible or trustworthy in the circumstances of the case."), (edge("exception", "ordinary admissibility rules", "any information that would not otherwise be admissible"),)),
    r("540-8", "540(8)", "prohibition", "a party tendering information under subsection 540(7)", "Unless the justice orders otherwise, a party may not tender information under subsection 540(7) without first giving each other party reasonable notice of the intention and a copy of any referred-to statement.", "no information may be received as evidence under subsection (7) unless the party has given to each of the other parties reasonable notice of his or her intention to tender it", ("The information is tendered under subsection 540(7).", "The justice has not ordered otherwise."), (edge("exception", "justice's contrary order", "Unless the justice orders otherwise"),), defs=("CC-2-PERSON", "CC-2-JUSTICE")),
    r("540-9", "540(9)", "duty", "the justice", "On a party's application, the justice must require a person the justice considers appropriate to appear for examination or cross-examination about information intended to be tendered under subsection 540(7).", "shall, on application of a party, require any person whom the justice considers appropriate to appear for examination or cross-examination", ("A party applies.", "The information is intended to be tendered under subsection 540(7)."), defs=("CC-2-JUSTICE", "CC-2-PERSON")),
    r("541-1", "541(1)", "duty", "the justice", "After prosecution witnesses' evidence has been taken down and, if this Part requires, read, the justice must hear witnesses called by the accused, subject to section 541 and subsection 537(1.01).", "the justice shall, subject to this section and subsection 537(1.01), hear the witnesses called by the accused", ("The prosecution witnesses' evidence has been taken down.", "If this Part requires that evidence to be read, it has been read."), (edge("subjectTo", "537(1.01)", "subject to this section and subsection 537(1.01)"),)),
    r("541-2", "541(2)", "duty", "the justice", "Before hearing a witness called by an accused not represented by counsel, the justice must address the accused in the prescribed words or words to like effect, including the right not to speak and that statements may be evidence at trial despite a promise or threat.", "the justice shall address the accused as follows or to the like effect", ("A witness is to be heard for an accused not represented by counsel.",), defs=("CC-2-COUNSEL",)),
    r("541-3", "541(3)", "duty", "the justice", "If an unrepresented accused answers the subsection (2) address, the answer must be written down, signed by the justice, kept with the witnesses' evidence and dealt with under Part XVIII.", "the answer shall be taken down in writing and shall be signed by the justice and kept with the evidence of the witnesses and dealt with in accordance with this Part", ("The accused is not represented by counsel.", "The accused says something in answer to the subsection (2) address."), defs=("CC-2-COUNSEL",)),
    r("541-4", "541(4)", "duty", "the justice", "After subsections 541(2) and (3) have been complied with, the justice must ask an unrepresented accused whether they wish to call witnesses.", "the justice shall ask the accused if he or she wishes to call any witnesses", ("The accused is not represented by counsel.", "Subsections 541(2) and (3) have been complied with."), defs=("CC-2-COUNSEL",)),
    r("541-5", "541(5)", "duty", "the justice", "Subject to subsection 537(1.01), the justice must hear each witness called by the accused who testifies to a matter relevant to the inquiry; section 540 applies with necessary modifications.", "the justice shall hear each witness called by the accused who testifies to any matter relevant to the inquiry", ("The witness is called by the accused and testifies to a matter relevant to the inquiry.",), (edge("subjectTo", "537(1.01)", "Subject to subsection 537(1.01)"),)),
    r("542-1", "542(1)", "saving", "the prosecutor", "The Act does not prevent the prosecutor from giving in evidence at a preliminary inquiry an admission, confession or statement made at any time by the accused that is admissible against them by law.", "Nothing in this Act prevents a prosecutor giving in evidence at a preliminary inquiry any admission, confession or statement made at any time by the accused that by law is admissible against him", ("The admission, confession or statement is admissible against the accused by law.",), (edge("exception", "any provision of this Act that would prevent admissibility", "Nothing in this Act prevents"),), defs=("CC-2-PROSECUTOR",)),
    r("542-2", "542(2)", "prohibition", "everyone", "A person commits an offence punishable on summary conviction by publishing, broadcasting or transmitting a report that an admission or confession was tendered at a preliminary inquiry, or a report of its nature, unless the accused has been discharged or, if ordered to stand trial, the trial has ended.", "Every one who publishes in any document, or broadcasts or transmits in any way, a report that any admission or confession was tendered in evidence at a preliminary inquiry or a report of the nature of such admission or confession so tendered in evidence unless", ("The report concerns an admission or confession tendered in evidence at a preliminary inquiry, or its nature.", "The accused has not been discharged and, if ordered to stand trial, the trial has not ended."), (edge("exception", "discharge of accused or end of trial", "unless (a) the accused has been discharged, or (b) if the accused has been ordered to stand trial, the trial has ended"),), defs=("CC-2-PERSON",)),
    r("543-1-ORDER", "543(1)", "power", "the justice before whom the accused appears or is brought", "After hearing both parties, the justice may at any stage of the inquiry order the accused to appear before a justice with jurisdiction where the offence is alleged to have been committed, who must continue and complete the inquiry.", "may, at any stage of the inquiry after hearing both parties, order the accused to appear", ("The accused is charged with an offence alleged to have been committed outside the limits of the jurisdiction where charged.", "Both parties have been heard.")),
    r("543-1-WARRANT", "543(1)", "power", "the justice before whom the accused appears or is brought", "If the accused is in custody, after hearing both parties the justice may issue a Form 15 warrant to convey the accused before a justice with jurisdiction where the offence is alleged to have been committed, who must continue and complete the inquiry.", "if the accused is in custody, issue a warrant in Form 15 to convey the accused before a justice", ("The accused is charged with an offence alleged to have been committed outside the limits of the jurisdiction where charged.", "The accused is in custody.", "Both parties have been heard.")),
    r("543-2-DUTY", "543(2)", "duty", "the justice who makes the order or issues the warrant", "The justice must transmit to a justice with jurisdiction where the offence is alleged to have been committed the transcript of evidence and all then-before documents relevant to the inquiry.", "he shall cause the transcript of any evidence given before him in the inquiry and all documents that were then before him and that are relevant to the inquiry to be transmitted", ("The justice made an order or issued a warrant under subsection 543(1).",)),
    r("543-2-EVIDENCE", "543(2)(a)", "definition", "the Act", "Evidence whose transcript is transmitted under subsection 543(2) is deemed to have been taken by the receiving justice.", "any evidence the transcript of which is so transmitted shall be deemed to have been taken by the justice to whom it is transmitted", ("The transcript of the evidence is transmitted under subsection 543(2).",), (edge("deeming", "evidence taken by receiving justice", "shall be deemed to have been taken by the justice to whom it is transmitted"),)),
    r("543-2-RELEASE", "543(2)(b)", "definition", "the Act", "An appearance notice, undertaking or release order issued to, given or entered into by the accused is deemed issued, given or entered into in the destination jurisdiction and to require appearance before the receiving justice at the time in the subsection 543(1) order.", "any appearance notice, undertaking or release order issued to or given or entered into by the accused shall be deemed to have been issued, given or entered into in the jurisdiction where the offence is alleged to have been committed", ("An appearance notice, undertaking or release order relates to the accused.", "A subsection 543(1) order specifies the appearance time."), (edge("deeming", "process issued in destination jurisdiction", "shall be deemed to have been issued, given or entered into in the jurisdiction where the offence is alleged to have been committed"),), defs=("CC-2-PERSON",)),
    r("544-1-A", "544(1)(a)", "definition", "the Act", "Notwithstanding any other provision of the Act, an accused who absconds during a preliminary inquiry is deemed to have waived the right to be present at it.", "he shall be deemed to have waived his right to be present at the inquiry", ("An accused absconds during a preliminary inquiry into an offence with which charged.",), (edge("notwithstanding", "any other provision of this Act", "Notwithstanding any other provision of this Act", "Applies to the absconding consequences in subsection (1)."), edge("deeming", "waiver of right to be present", "shall be deemed to have waived his right to be present at the inquiry"))),
    r("544-1-B-I", "544(1)(b)(i)", "power", "the justice", "The justice may continue the inquiry and, when all evidence has been taken, must dispose of it under section 548.", "may continue the inquiry and, when all the evidence has been taken, shall dispose of the inquiry in accordance with section 548", ("An accused absconds during the course of a preliminary inquiry into a charged offence.",)),
    r("544-1-B-II", "544(1)(b)(ii)", "power", "the justice", "If a warrant is issued for the accused's arrest, the justice may adjourn the inquiry to await the accused's appearance; the justice may later continue it under subparagraph (b)(i) when satisfied it is no longer in the interests of justice to await appearance.", "if a warrant is issued for the arrest of the accused, may adjourn the inquiry to await his appearance", ("An accused absconds during a preliminary inquiry.", "A warrant is issued for the accused's arrest.")),
    r("544-2", "544(2)", "power", "the justice", "When continuing an inquiry under subsection 544(1), the justice may draw an inference adverse to the accused from the fact of absconding.", "may draw an inference adverse to the accused from the fact that he has absconded", ("The justice continues the inquiry under subsection 544(1).",)),
    r("544-3", "544(3)", "prohibition", "the accused who reappears", "An accused who reappears during a continuing inquiry is not entitled to reopen any part conducted in their absence unless exceptional circumstances satisfy the justice that reopening is in the interests of justice.", "he is not entitled to have any part of the proceedings that was conducted in his absence re-opened unless the justice is satisfied that because of exceptional circumstances it is in the interests of justice to re-open the inquiry", ("The accused reappears at an inquiry continuing under subsection 544(1).", "The justice is satisfied exceptional circumstances make reopening in the interests of justice."), (edge("exception", "reopening on exceptional circumstances", "unless the justice is satisfied that because of exceptional circumstances it is in the interests of justice to re-open the inquiry"),)),
    r("544-4", "544(4)", "saving", "counsel for the accused", "The accused's absconding and the justice's continuation of the inquiry do not deprive counsel of any authority counsel may have to continue acting for the accused.", "counsel for the accused is not thereby deprived of any authority he may have to continue to act for the accused in the proceedings", ("The accused absconds during a preliminary inquiry and the justice continues it.",), (edge("exception", "counsel's existing authority", "is not thereby deprived of any authority"),), defs=("CC-2-COUNSEL",)),
    r("544-5", "544(5)", "duty", "the justice", "At the conclusion of prosecution evidence in an inquiry continued under subsection (1), if the accused is absent and counsel is present, counsel must be given an opportunity to call witnesses for the accused, subject to subsection 537(1.01); subsection 541(5) applies with necessary modifications. The French text frames this as counsel's ability to call witnesses.", "the counsel shall be given an opportunity to call witnesses on behalf of the accused", ("The prosecution's evidence has concluded at an inquiry continued under subsection 544(1).", "The accused is absent and counsel is present."), (edge("subjectTo", "537(1.01)", "subject to subsection 537(1.01)"),), defs=("CC-2-COUNSEL",)),
    r("545-1", "545(1)", "power", "the justice", "Without a reasonable excuse, where a person required by the justice to give evidence at an inquiry refuses to be sworn, answer questions, produce required writings or sign a deposition, the justice may adjourn the inquiry and commit the person by Form 20 warrant to prison for no more than eight clear days or the adjournment period, whichever is shorter.", "the justice may adjourn the inquiry and may, by warrant in Form 20, commit the person to prison", ("The person is present at the preliminary inquiry and required by the justice to give evidence.", "The person refuses one of the specified acts without reasonable excuse.")),
    r("545-2", "545(2)", "power", "the justice", "If a person to whom subsection (1) applies is brought before the justice when the adjourned inquiry resumes and again refuses to comply, the justice may again adjourn for at most eight clear days and commit the person for the adjournment or part of it, and may repeat adjournment and commitment until compliance.", "the justice may again adjourn the inquiry for a period not exceeding eight clear days and commit him to prison", ("The person was subject to subsection 545(1).", "The person is brought before the justice on resumption and again refuses to comply.")),
    r("545-3", "545(3)", "saving", "the justice", "Section 545 does not prevent the justice from sending the case for trial on other sufficient evidence taken by the justice.", "Nothing in this section shall be deemed to prevent the justice from sending the case for trial on any other sufficient evidence taken by him", ("Other sufficient evidence has been taken by the justice.",), (edge("exception", "sending case for trial on other sufficient evidence", "Nothing in this section shall be deemed to prevent"),)),
    r("546-A", "546(a)", "saving", "the validity of proceedings at or after a preliminary inquiry", "Validity is unaffected by an irregularity or defect in the substance or form of a summons or warrant.", "any irregularity or defect in the substance or form of the summons or warrant", (), (), defs=("CC-2-JUSTICE",)),
    r("546-B", "546(b)", "saving", "the validity of proceedings at or after a preliminary inquiry", "Validity is unaffected by a variance between the charge in a summons or warrant and the charge in the information.", "any variance between the charge set out in the summons or warrant and the charge set out in the information", (), (), defs=("CC-2-JUSTICE",)),
    r("546-C", "546(c)", "saving", "the validity of proceedings at or after a preliminary inquiry", "Validity is unaffected by a variance between the charge in a summons, warrant or information and the prosecution evidence at the inquiry.", "any variance between the charge set out in the summons, warrant or information and the evidence adduced by the prosecution at the inquiry", (), (), defs=("CC-2-JUSTICE", "CC-2-PROSECUTOR")),
    r("547", "547", "power", "the justice", "If the justice considers that an irregularity, defect or variance mentioned in section 546 deceived or misled the accused, the justice may adjourn the inquiry and remand the accused or grant interim release under Part XVI.", "he may adjourn the inquiry and may remand the accused or grant him interim release in accordance with Part XVI", ("The justice considers that an irregularity, defect or variance mentioned in section 546 deceived or misled the accused.",)),
    r("547.1-A", "547.1(a)", "power", "another justice", "If the justice who began taking evidence under Part XVIII dies or cannot continue, another justice may continue taking evidence from the point of interruption if it was recorded under section 540 and is available.", "continue taking the evidence at the point at which the interruption in the taking of the evidence occurred", ("A justice acting under Part XVIII began taking evidence and died or cannot continue for another reason.", "The evidence was recorded under section 540 and is available.")),
    r("547.1-B", "547.1(b)", "power", "another justice", "If the justice who began taking evidence under Part XVIII dies or cannot continue, another justice may begin taking evidence as though none had been taken if it was not recorded under section 540 or is unavailable.", "commence taking the evidence as if no evidence had been taken", ("A justice acting under Part XVIII began taking evidence and died or cannot continue for another reason.", "The evidence was not recorded under section 540 or is unavailable.")),
]

# Field-level corrections from the blind second reading, plus the additional
# operative subdivisions discovered while checking the full source packet.
_BY_ID = {rule["id"]: rule for rule in RULES}
_BY_ID["CC-540-1-B"].update(
    statement="The justice must cause each witness's evidence to be recorded either (i) in legible writing in the form of a deposition in Form 31 or by a stenographer appointed by the justice or pursuant to law, or (ii) using the type of sound-recording apparatus authorized by provincial legislation for civil cases in a province where that legislation authorizes such use, in accordance with that legislation.",
    conditions=["An accused is before a justice holding a preliminary inquiry."])
_BY_ID["CC-540-5"].update(
    statement="Where the evidence is taken down by an appointed stenographer, it need not be read to or signed by witnesses; on request of the justice or a party, the stenographer must transcribe all or part of it, and the transcript must carry an affidavit that it is a true report or, if the stenographer is duly sworn as a court stenographer, a certificate to that effect.",
    quote="it need not be read to or signed by the witnesses, but, on request of the justice or of one of the parties, shall be transcribed, in whole or in part, by the stenographer")
_BY_ID["CC-540-6"].update(
    actor="the record taken by sound-recording apparatus (passive duty; responsible person unspecified)",
    statement="On request of the justice or a party, the sound-recorded record must be dealt with and transcribed, in whole or in part; the transcription must be certified and used under the provincial legislation referred to in subsection (1), with such modifications as the circumstances require.")
_BY_ID["CC-540-7"].update(
    statement="The justice may receive as evidence information that would otherwise be inadmissible if the justice considers it credible or trustworthy in the circumstances of the case, including a witness statement made in writing or otherwise recorded. The English text says ‘credible or trustworthy’; French says ‘plausibles ou dignes de foi.’ Their equivalence is not decided here.",
    conditions=["The justice acts under Part XVIII.", "The information would otherwise be inadmissible.", "The justice considers the information to meet the statutory credibility threshold; the bilingual wording difference is recorded as a gap, not as alternative operative conditions."])
_BY_ID["CC-540-8"]["quote"] = "no information may be received as evidence under subsection (7) unless the party has given to each of the other parties reasonable notice of his or her intention to tender it, together with a copy of the statement, if any, referred to in that subsection"
_BY_ID["CC-540-8"]["statement"] = "Unless the justice orders otherwise, information under subsection 540(7) may not be received as evidence unless the party first gives each other party reasonable notice of the intention to tender it and a copy of any statement referred to in subsection (7)."
_BY_ID["CC-540-9"].update(
    statement="On a party's application, the justice must require a person whom the justice considers appropriate (English) or whose testimony the justice considers relevant (French) to appear for examination or cross-examination about information intended to be tendered under subsection 540(7). Whether these standards are coextensive is not decided here.",
    conditions=["A party applies.", "The information is intended to be tendered as evidence under subsection 540(7).", "The bilingual difference between ‘appropriate’ and ‘relevant testimony’ is recorded as a gap, not as alternative operative conditions."])
_BY_ID["CC-541-2"].update(
    statement="Before hearing any witness called by an accused not represented by counsel, the justice must address the accused in the prescribed words or words to like effect. The required address covers whether the accused wishes to answer the charges or other charges arising from the prosecution evidence, the right not to speak, use of anything said as evidence at trial, and the warning against a confession or admission induced by a promise or threat. The detailed address is marked as partial coverage debt.",
    conditions=["Before hearing any witness called by an accused not represented by counsel.", "The detailed prescribed address is marked as partially encoded debt."])
_BY_ID["CC-541-1"]["statement"] = "After prosecution witnesses' evidence has been taken down and, if this Part requires, read, the justice must hear witnesses called by the accused, subject to the other applicable provisions of section 541 and subsection 537(1.01)."
_BY_ID["CC-542-2"].update(
    kind="penalty",
    statement="Publishing, broadcasting or transmitting a report that an admission or confession was tendered at a preliminary inquiry, or a report of its nature, is an offence punishable on summary conviction unless the accused has been discharged or, if ordered to stand trial, the trial has ended. The French text uses broader ‘publie ou diffuse de quelque façon que ce soit’; equivalence to the English enumerated modes is escalated.",
    conditions=["The report concerns an admission or confession tendered in evidence at a preliminary inquiry, or its nature.", "The accused has not been discharged and, if ordered to stand trial, the trial has not ended.", "English enumerates publication, broadcast and transmission; the French diffusion wording is flagged for escalation."])
_BY_ID["CC-543-1-ORDER"]["statement"] = "After hearing both parties, the justice may at any stage of the inquiry order the accused to appear before a justice with jurisdiction where the offence is alleged to have been committed. The receiving justice's duty to continue and complete the inquiry is recorded separately."
_BY_ID["CC-543-1-WARRANT"]["statement"] = "If the accused is in custody, after hearing both parties the justice may issue a Form 15 warrant to convey the accused before a justice with jurisdiction where the offence is alleged to have been committed. The receiving justice's duty to continue and complete the inquiry is recorded separately."
_BY_ID["CC-543-2-EVIDENCE"]["actor"] = "the Act"
_BY_ID["CC-543-2-RELEASE"]["actor"] = "the Act"
_BY_ID["CC-543-2-DUTY"]["overrides"] = [
    edge("deeming", "evidence taken by receiving justice",
         "shall be deemed to have been taken by the justice to whom it is transmitted",
         "The deeming in paragraph (a) is also recorded on the parent subsection rule because its official XML packet includes the full subsection."),
    edge("deeming", "process issued in destination jurisdiction",
         "shall be deemed to have been issued, given or entered into in the jurisdiction where the offence is alleged to have been committed",
         "The deeming in paragraph (b) is also recorded on the parent subsection rule because its official XML packet includes the full subsection."),
]
_BY_ID["CC-542-1"]["overrides"][0]["note"] = "This saving preserves the prosecutor's ability to tender an admission, confession or statement that is admissible against the accused by law."
for _suffix, _target, _saving_note in (
    ("A", "validity of proceedings at or subsequent to a preliminary inquiry", "This saving preserves validity against an irregularity or defect in the substance or form of the summons or warrant."),
    ("B", "validity of proceedings at or subsequent to a preliminary inquiry", "This saving preserves validity against a variance between the charge in the summons or warrant and the charge in the information."),
    ("C", "validity of proceedings at or subsequent to a preliminary inquiry", "This saving preserves validity against a variance between the charge in the summons, warrant or information and prosecution evidence at the inquiry."),
):
    _BY_ID[f"CC-546-{_suffix}"]["overrides"] = [
        edge("exception", _target, "is not affected by", _saving_note)
    ]
_BY_ID["CC-543-1-ORDER"]["quote"] = "order the accused to appear or, if the accused is in custody, issue a warrant in Form 15 to convey the accused before a justice who, having jurisdiction in the place where the offence is alleged to have been committed, shall continue and complete the inquiry"
_BY_ID["CC-543-1-WARRANT"]["quote"] = _BY_ID["CC-543-1-ORDER"]["quote"]
_BY_ID["CC-543-2-RELEASE"]["quote"] = "any appearance notice, undertaking or release order issued to or given or entered into by the accused shall be deemed to have been issued, given or entered into in the jurisdiction where the offence is alleged to have been committed and to require the accused to appear before the justice to whom the transcript and documents are transmitted at the time provided in the order made in respect of the accused under paragraph (1)(a)"
_BY_ID["CC-543-2-RELEASE"].update(
    statement="An appearance notice, undertaking or release order issued to, given or entered into by the accused is deemed issued, given or entered into in the jurisdiction where the offence is alleged to have been committed and to require the accused to appear before the receiving justice at the time provided in the order made in respect of the accused under paragraph 543(1)(a).",
    conditions=["An appearance notice, undertaking or release order was issued to, given or entered into by the accused.", "An order under paragraph 543(1)(a) provides the appearance time."],
    overrides=[edge("deeming", "process issued in destination jurisdiction", "shall be deemed to have been issued, given or entered into in the jurisdiction where the offence is alleged to have been committed"),
               edge("deeming", "process requires appearance before receiving justice at the time in the order", "and to require the accused to appear before the justice to whom the transcript and documents are transmitted at the time provided in the order made in respect of the accused under paragraph (1)(a)")])
_BY_ID["CC-544-1-A"].update(
    statement="Notwithstanding any other provision of the Act, whether or not jointly charged with another, an accused who absconds during a preliminary inquiry is deemed to have waived the right to be present. The English text limits this to an inquiry into an offence with which the accused is charged; the French text does not state that qualifier. The scope difference is recorded without a harmonized conclusion.",
    quote="Notwithstanding any other provision of this Act, where an accused, whether or not he is charged jointly with another, absconds during the course of a preliminary inquiry into an offence with which he is charged, (a) he shall be deemed to have waived his right to be present at the inquiry",
    conditions=["The accused absconds during a preliminary inquiry, whether or not jointly charged with another.", "English additionally requires that the inquiry concern an offence with which the accused is charged; French does not state this qualifier. Scope equivalence remains unresolved."])
_BY_ID["CC-544-1-B-I"].update(
    statement="The justice may continue the inquiry.",
    quote="may continue the inquiry")
_BY_ID["CC-544-1-B-II"].update(
    statement="If a warrant is issued for the accused's arrest, the justice may adjourn the inquiry to await the accused's appearance. On resumption, English permits continuation when the justice is satisfied that it is no longer in the interests of justice to await appearance; French permits it when the justice considers continuation to be in the interests of justice. The formulations are preserved and a single governing threshold is withheld pending resolution.",
    quote="if a warrant is issued for the arrest of the accused, may adjourn the inquiry to await his appearance, but where the inquiry is adjourned pursuant to subparagraph (b)(ii), the justice may continue it at any time pursuant to subparagraph (b)(i) if he is satisfied that it would no longer be in the interests of justice to await the appearance of the accused",
    conditions=["An accused absconds during a preliminary inquiry.", "A warrant is issued for the accused's arrest.", "The inquiry was adjourned to await the accused's appearance.", "English threshold: the justice is satisfied it is no longer in the interests of justice to await appearance. French threshold: the justice considers continuation to be in the interests of justice. These formulations are escalated; no harmonized threshold is asserted."])
_BY_ID["CC-544-3"].update(
    conditions=["The accused reappears at an inquiry continuing under subsection 544(1).", "The justice is not satisfied that exceptional circumstances make reopening in the interests of justice."])
_BY_ID["CC-544-4"]["overrides"][0]["note"] = "This saving preserves whatever authority counsel already has to continue acting; it does not itself define or enlarge that authority."
_BY_ID["CC-544-5"].update(
    actor="the justice (English wording); counsel for the accused (French wording)",
    statement="At the conclusion of prosecution evidence in an inquiry continued under subsection 544(1), if the accused is absent and counsel is present, the English text requires the justice to give counsel an opportunity to call witnesses on the accused's behalf; the French text states counsel may call witnesses. Subsection 541(5) applies with the modifications the circumstances require. The duty label describes only the English wording; the separate French permission is not harmonized into it, and no single current-law actor/kind conclusion is asserted.")
_BY_ID["CC-545-1"]["statement"] = "Without a reasonable excuse, where a person present at a preliminary inquiry is required by the justice to give evidence and (a) refuses to be sworn, (b) after being sworn refuses to answer questions, (c) fails to produce required writings, or (d) refuses to sign the deposition, the justice may adjourn the inquiry and by Form 20 warrant commit the person to prison for no more than eight clear days or the adjournment period, whichever is shorter."
_BY_ID["CC-545-1"]["statement"] = "Where a person present at a preliminary inquiry is required by the justice to give evidence and, without offering a reasonable excuse for the failure or refusal, (a) refuses to be sworn, (b) having been sworn, refuses to answer questions, (c) fails to produce required writings, or (d) refuses to sign the deposition, the justice may adjourn the inquiry and by Form 20 warrant commit the person to prison for a period not exceeding eight clear days or the adjournment period, whichever is the lesser."
_BY_ID["CC-547"].update(
    statement="Where it appears to the justice that the accused has been deceived or misled by an irregularity, defect or variance mentioned in section 546, the justice may adjourn the inquiry and may remand the accused or grant interim release in accordance with Part XVI.",
    conditions=["It appears to the justice that an irregularity, defect or variance mentioned in section 546 has deceived or misled the accused."])
_BY_ID["CC-547.1-A"]["conditions"][0] = "A justice acting under Part XVIII commenced to take evidence and died or cannot continue for another reason."
_BY_ID["CC-547.1-B"]["conditions"][0] = "A justice acting under Part XVIII commenced to take evidence and died or cannot continue for another reason."
for _suffix in ("A", "B", "C"):
    _BY_ID[f"CC-546-{_suffix}"]["statement"] += " This is recorded as a saving because it preserves the validity status of proceedings against the listed defects or variances, although the provision states the legal effect directly rather than naming a separate preserved right or power."
_BY_ID["CC-546-A"]["actor"] = "proceedings at or subsequent to a preliminary inquiry (the protected subject; no personal actor specified)"
_BY_ID["CC-546-B"]["actor"] = "proceedings at or subsequent to a preliminary inquiry (the protected subject; no personal actor specified)"
_BY_ID["CC-546-C"]["actor"] = "proceedings at or subsequent to a preliminary inquiry (the protected subject; no personal actor specified)"
_BY_ID["CC-547.1-A"].update(statement="If the justice who began taking evidence under Part XVIII dies or cannot continue, another justice may continue taking evidence from the point of interruption if it was recorded pursuant to section 540 and is available.", conditions=["A justice acting under Part XVIII began taking evidence and died or cannot continue for another reason.", "The evidence was recorded pursuant to section 540 and is available."])
_BY_ID["CC-547.1-B"].update(statement="If the justice who began taking evidence under Part XVIII dies or cannot continue, another justice may begin taking evidence as though none had been taken if no evidence was recorded pursuant to section 540 or the evidence is unavailable.", conditions=["A justice acting under Part XVIII began taking evidence and died or cannot continue for another reason.", "No evidence was recorded pursuant to section 540, or the evidence is unavailable."])

RULES.extend([
    r("543-1-CONTINUE", "543(1)", "duty", "the justice with jurisdiction in the place where the offence is alleged to have been committed", "The receiving justice must continue and complete the inquiry.", "shall continue and complete the inquiry", ("The accused is transferred under subsection 543(1).",)),
    r("544-1-B-I-DUTY", "544(1)(b)(i)", "duty", "the justice", "When all the evidence has been taken in an inquiry continued under subparagraph (b)(i), the justice must dispose of the inquiry under section 548.", "when all the evidence has been taken, shall dispose of the inquiry in accordance with section 548", ("The justice continues the inquiry under subsection 544(1)(b)(i).", "All evidence has been taken.")),
])


def norm(s):
    return " ".join(s.split())


def lean_str(s):
    return json.dumps(s, ensure_ascii=False)


def lean_name(s):
    return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", s)


def main():
    for rel, digest in DIGESTS.items():
        import hashlib
        got = hashlib.sha256((SOURCE / rel).read_bytes()).hexdigest()
        if got != digest:
            raise ValueError(f"source digest mismatch for {rel}: {got}")
    sources = {lang: load_sections(SOURCE / rel, set(SCOPE))
               for lang, rel in (("en", "eng/acts/C-46.xml"), ("fr", "fra/lois/C-46.xml"))}
    by_id = {r["id"]: r for r in RULES}
    if len(by_id) != len(RULES):
        raise ValueError("duplicate rule id")
    provisions = {r["provision"] for r in RULES}
    for rule in RULES:
        tail = rule["provision"][len(rule["section"]):]
        for lang in ("en", "fr"):
            node = sources[lang][0][rule["section"]]
            for component in re.findall(r"\(([^)]+)\)", tail):
                node = find_labelled(node, component)
                if node is None:
                    raise ValueError(f"missing {lang} provision {rule['provision']}")
        section_node = sources["en"][0][rule["section"]]
        haystack = norm(" ".join(section_node.itertext()))
        if norm(rule["quote"]) not in haystack:
            raise ValueError(f"quote absent from {rule['provision']}: {rule['id']}")
        for e in rule["overrides"]:
            if norm(e["words"]) not in haystack:
                raise ValueError(f"override words absent for {rule['id']}")
            e["targetEncoded"] = e["kind"] != "deeming" and e["target"] in provisions

    imports = sorted({"CcAppealsSupremeCourt", "CcJuryPriorConvictionsJurisdiction",
                      "CcJuryQualificationsEmpanelling"})
    lines = ["-- Generated by tools/rules_cc-preliminary-inquiry-evidence-remand.py. Do not edit by hand.",
             f"-- Claim #1711; statement hash stmt-b828f8ea; Justice Canada source {PIN}.",
             "import CaLaw.Rules"]
    lines += [f"import CaLaw.Rules.{x}" for x in imports]
    lines += ["", "set_option maxRecDepth 16384", "", f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", ""]
    defs = [f"{PROVIDERS[k]}.id" for k in PROVIDERS]
    lines += [f"def definitionIds : List String := [{', '.join(defs)}]", ""]
    for rule in RULES:
        lines += [f"def {lean_name(rule['id'])} : Rule :=",
                  f"  {{ id := {lean_str(rule['id'])}, provision := {lean_str(rule['provision'])},",
                  f"    sectionLabel := {lean_str(rule['section'])}, kind := .{rule['kind']},",
                  f"    actor := {lean_str(rule['actor'])}, statement := {lean_str(rule['statement'])},",
                  "    conditions := [" + ", ".join(map(lean_str, rule["conditions"])) + "],"]
        edges = ["{ kind := .%s, target := %s, targetEncoded := %s, words := %s, note := %s }" %
                 (e["kind"], lean_str(e["target"]), str(e["targetEncoded"]).lower(),
                  lean_str(e["words"]), lean_str(e["note"])) for e in rule["overrides"]]
        lines += ["    overrides := [" + ", ".join(edges) + "],",
                  f"    quote := {lean_str(rule['quote'])},",
                  "    amounts := [], formula := none,",
                  "    defLinks := [" + ", ".join(map(lean_str, rule["defLinks"])) + "] }", ""]
    names = ", ".join(lean_name(rule["id"]) for rule in RULES)
    lines += [f"def sectionLabels : List String := [{', '.join(map(lean_str, SCOPE))}]",
              f"def rules : List Rule := [{names}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
              "theorem golden_broad_evidence : rule_CC_540_7.kind = .permission := by decide",
              "theorem golden_publication_penalty : rule_CC_542_2.kind = .penalty := by decide",
              "theorem golden_remand_discretion : rule_CC_547.kind = .power := by decide",
              "", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")
    # Keep the accounting tool's established `section` key and add the
    # canonical Rule field name for direct consumers of the result records.
    result_records = [{**rule, "sectionLabel": rule["section"]} for rule in RULES]
    OUT.write_text(json.dumps(result_records, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [e for rule in RULES for e in rule["overrides"]]
    print(f"{BLOCK}: {len(RULES)} rules; {len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved, {sum(not e['targetEncoded'] for e in edges)} marked unencoded); {sum(len(r['defLinks']) for r in RULES)} definition links; {sum(len(r['conditions']) for r in RULES)} prose conditions")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
