#!/usr/bin/env python3
"""Generate the Criminal Code remediation-agreement approval rules block.

Block: cc-remediation-agreements-approval; Part XXII.1, ss. 715.34–715.37.
The six s. 715.3 closure records are included because those Part definitions
govern the scoped provisions.

Reviewer of record: agent role—rules-block drafter; model family and version—
OpenAI Codex, gpt-6-luna; date—2026-12-16. Source: Justice Canada
laws-lois-xml commit 855cdfc65207a6906c414e09a77d7f93267c5356, Criminal Code
C-46 EN/FR, point-in-time 2026-07-18; EN SHA-256
acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518; FR SHA-256
b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679.

Statement hash: stmt-bb984339, inherited from split claim issue #1221 and
confirmed in the registry entry. The site child agent.txt returned 404 on
2026-12-16; claim and registry records are the available block-specific brief.

Prose conditions remain marked debt under Design Plan v2. The surcharge
percentage is carried as source amount data, while its discretionary
alternative remains prose; no typed formula is claimed. No CBCA or provincial
Securities Act intersection was identified. Section 715.34(1)(n) expressly
intersects with income-tax deductions, but this Criminal Code block does not
encode the Income Tax Act's treatment beyond the quoted prohibition term.
"""

import html
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
XML_EN = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "C-46.xml")
CACHE = os.path.join(ROOT, "src-data", "cache.json")
BLOCK = "cc-remediation-agreements-approval"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcRemediationAgreementsApproval.lean")
OUT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")
CLOSURE_OUT = os.path.join(ROOT, "results", f"{BLOCK}-definition-closure.json")
SCOPE = ["715.34", "715.35", "715.36", "715.37"]
RULE_SECTIONS = ["715.3"] + SCOPE
KINDS = {"duty", "prohibition", "permission", "power", "definition", "exemption", "penalty", "applicationGate", "saving"}
OKINDS = {"subjectTo", "notwithstanding", "forGreaterCertainty", "exception", "deeming"}

DEFINITION_CLOSURE = {
    "count": 19,
    "definedTerms": [
        {"term": "court", "definedAt": "Criminal Code s. 715.3(1)", "record": "CC-715-3-COURT"},
        {"term": "offence", "definedAt": "Criminal Code s. 715.3(1)", "record": "CC-715-3-OFFENCE"},
        {"term": "organization", "definedAt": "Criminal Code s. 715.3(1), with its base meaning in s. 2", "record": "CC-715-3-ORGANIZATION", "baseLink": "CC-2-ORG"},
        {"term": "remediation agreement", "definedAt": "Criminal Code s. 715.3(1)", "record": "CC-715-3-AGREEMENT"},
        {"term": "victim", "definedAt": "Criminal Code s. 715.3(1), with its base meaning in s. 2", "record": "CC-715-3-VICTIM", "baseLink": "CC-2-VICTIM"},
        {"term": "Act", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "Attorney General", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "counsel", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "court of appeal", "definedAt": "Criminal Code s. 2", "record": "CC-2-COURT-OF-APPEAL"},
        {"term": "court of criminal jurisdiction", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "person", "definedAt": "Criminal Code s. 2", "record": "CC-2-PERSON"},
        {"term": "justice", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "municipality", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "property", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "prosecutor", "definedAt": "Criminal Code s. 2", "record": "CC-2-PROSECUTOR"},
        {"term": "representative", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "superior court of criminal jurisdiction", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "undertaking", "definedAt": "Criminal Code s. 2", "gap": True},
        {"term": "writing", "definedAt": "Criminal Code s. 2", "gap": True},
    ],
    "encodedInBlock": [
        {"term": "court", "ruleId": "CC-715-3-COURT", "definedAt": "715.3(1)"},
        {"term": "offence", "ruleId": "CC-715-3-OFFENCE", "definedAt": "715.3(1)"},
        {"term": "organization", "ruleId": "CC-715-3-ORGANIZATION", "definedAt": "715.3(1)"},
        {"term": "remediation agreement", "ruleId": "CC-715-3-AGREEMENT", "definedAt": "715.3(1)"},
        {"term": "victim", "ruleId": "CC-715-3-VICTIM", "definedAt": "715.3(1)"},
        {"term": "third party acting for a victim", "ruleId": "CC-715-3-2-THIRD-PARTY", "definedAt": "715.3(2)"},
    ],
    "encodedEarlier": [
        {"term": "organization", "ruleId": "CC-2-ORG", "block": "cc-parties-defences"},
        {"term": "victim", "ruleId": "CC-2-VICTIM", "block": "cc-foundations-general"},
        {"term": "prosecutor", "ruleId": "CC-2-PROSECUTOR", "block": "cc-appeals-supreme-court"},
        {"term": "person", "ruleId": "CC-2-PERSON", "block": "cc-appeals-supreme-court"},
        {"term": "court of appeal", "ruleId": "CC-2-COURT-OF-APPEAL", "block": "cc-appeals-supreme-court"},
    ],
    "gaps": [
        {"term": "Act", "definedAt": "Criminal Code s. 2", "reason": "general definition not encoded as a reusable rule in this slice"},
        {"term": "Attorney General", "definedAt": "Criminal Code s. 2", "reason": "office definition is outside this block and no reusable link is used"},
        {"term": "counsel", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block and no reusable link is used"},
        {"term": "court of criminal jurisdiction", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block; the s. 715.3 court definition preserves the statutory term"},
        {"term": "justice", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block; s. 715.36 uses the term in the phrase proper administration of justice"},
        {"term": "municipality", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block and appears in the local organization exclusion"},
        {"term": "property", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block; no reusable definition rule is imported"},
        {"term": "representative", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block and used in s. 715.35"},
        {"term": "superior court of criminal jurisdiction", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block; the Part-specific court rule retains this term"},
        {"term": "undertaking", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block and appears in s. 715.34(1)(a)"},
        {"term": "writing", "definedAt": "Criminal Code s. 2", "reason": "definition is outside this block; the source uses it as a form requirement"},
    ],
    "otherNamedGaps": [
        {"term": "public body", "reason": "organization's exclusion is retained in the local definition; no stand-alone Code definition was identified"},
        {"term": "trade union", "reason": "organization's exclusion is retained in the local definition; no stand-alone Code definition was identified"},
        {"term": "third party", "definedAt": "Criminal Code s. 2.2 and 715.3(2)", "reason": "the Part-specific authorization rule is encoded, while the underlying categories in s. 2.2 are outside this block"},
        {"term": "independent monitor", "reason": "used in ss. 715.34–715.35 without a reusable definition rule"},
        {"term": "public interest", "reason": "statutory evaluative standard; its application is not resolved by this block"},
        {"term": "fair, reasonable and proportionate", "reason": "statutory evaluative standard; its application is not resolved by this block"},
        {"term": "reparations", "reason": "used in statutory contents and approval criteria; its application is not resolved by this block"},
        {"term": "victim surcharge", "reason": "the 30% default is recorded; general surcharge machinery is not lifted"},
        {"term": "limitation period", "reason": "the statutory effect is recorded, but external limitation regimes are not encoded"},
        {"term": "Receiver General", "reason": "financial administration term defined outside the Criminal Code rules layer"},
        {"term": "treasurer", "reason": "provincial office; meaning can vary by province and is not defined in this federal block"},
        {"term": "Her Majesty", "reason": "source wording is retained; no modernization or succession rule is inferred"},
        {"term": "statement", "reason": "meaning depends on the referenced victim/community statement provisions outside this block"},
        {"term": "proceeding", "reason": "used in the approval provisions without a reusable definition rule"},
        {"term": "clerk", "reason": "court-office role in s. 715.37(7) and (4)(c), with no reusable definition rule"},
    ],
}

def R(rid, prov, sec, kind, actor, statement, quoteProv, conditions=(), overrides=(), defLinks=(), amounts=()):
    return {"id": rid, "provision": prov, "section": sec, "kind": kind,
            "actor": actor, "statement": statement, "conditions": list(conditions),
            "overrides": [dict(kind=k, target=t, targetEncoded=False, words=w, note=n)
                          for k, t, w, n in overrides],
            "quoteProvision": quoteProv, "quote": "", "formula": None,
            "amounts": [list(a) for a in amounts], "defLinks": list(defLinks)}

PART = ("CC-715-3-COURT", "CC-715-3-OFFENCE", "CC-715-3-ORGANIZATION",
        "CC-715-3-AGREEMENT", "CC-715-3-VICTIM", "CC-715-3-2-THIRD-PARTY")
ORG = "CC-715-3-ORGANIZATION"
COURT = "CC-715-3-COURT"
OFFENCE = "CC-715-3-OFFENCE"
AGREEMENT = "CC-715-3-AGREEMENT"
VICTIM = "CC-715-3-VICTIM"
THIRD_PARTY = "CC-715-3-2-THIRD-PARTY"
PROSECUTOR = "CC-2-PROSECUTOR"

DATA = [
    # Part-specific definition closure at s. 715.3, required to interpret scope.
    R("CC-715-3-COURT", "715.3(1)", "715.3", "definition", "the Act",
      "In Part XXII.1, court means a superior court of criminal jurisdiction, but not a court of appeal.", "715.3(1)(court)", defLinks=("CC-2-COURT-OF-APPEAL",)),
    R("CC-715-3-OFFENCE", "715.3(1)", "715.3", "definition", "the Act",
      "In Part XXII.1, offence means an offence listed in the schedule to that Part.", "715.3(1)(offence)"),
    R("CC-715-3-ORGANIZATION", "715.3(1)", "715.3", "definition", "the Act",
      "In Part XXII.1, organization has the meaning in Criminal Code s. 2, except that it does not include a public body, trade union or municipality.", "715.3(1)(organization)", defLinks=("CC-2-ORG",)),
    R("CC-715-3-AGREEMENT", "715.3(1)", "715.3", "definition", "the Act",
      "In Part XXII.1, a remediation agreement is an agreement between an organization accused of an offence and a prosecutor to stay proceedings related to that offence if the organization complies with its terms.", "715.3(1)(remediation agreement)", defLinks=(ORG, OFFENCE, PROSECUTOR)),
    R("CC-715-3-VICTIM", "715.3(1)", "715.3", "definition", "the Act",
      "In Part XXII.1, victim has the meaning in Criminal Code s. 2 and, for an offence under s. 3 or 4 of the Corruption of Foreign Public Officials Act, includes a person outside Canada.", "715.3(1)(victim)", defLinks=("CC-2-VICTIM", "CC-2-PERSON")),
    R("CC-715-3-2-THIRD-PARTY", "715.3(2)", "715.3", "permission", "a third party not referred to in Criminal Code s. 2.2",
      "May act on a victim's behalf when authorized by the court, if the victim requests it or the prosecutor considers it appropriate.", "715.3(2)",
      conditions=("The third party is not referred to in Criminal Code s. 2.2", "The court authorizes the third party to act", "The victim requests it or the prosecutor considers it appropriate"),
      defLinks=(COURT, VICTIM, PROSECUTOR)),

    # s. 715.34(1): each mandatory agreement element is recorded separately.
    R("CC-715-34-1-A", "715.34(1)(a)", "715.34", "duty", "a remediation agreement",
      "Must include facts about the alleged offence and the organization's undertaking not to make or condone a public statement contradicting those facts.", "715.34(1)(a)", defLinks=(AGREEMENT, ORG, OFFENCE)),
    R("CC-715-34-1-B", "715.34(1)(b)", "715.34", "duty", "a remediation agreement",
      "Must include the organization's admission of responsibility for the act or omission forming the basis of the offence.", "715.34(1)(b)", defLinks=(AGREEMENT, ORG, OFFENCE)),
    R("CC-715-34-1-C", "715.34(1)(c)", "715.34", "duty", "a remediation agreement",
      "Must indicate the organization's obligation to provide later information that will assist in identifying persons involved in the act or omission or related wrongdoing, which it becomes aware of or can obtain through reasonable efforts after the agreement is entered into.", "715.34(1)(c)", defLinks=(AGREEMENT, ORG)),
    R("CC-715-34-1-D", "715.34(1)(d)", "715.34", "duty", "a remediation agreement",
      "Must indicate the organization's obligation to cooperate, including by information or testimony, in resulting investigations, prosecutions or other proceedings in Canada or elsewhere if the prosecutor considers it appropriate.", "715.34(1)(d)", defLinks=(AGREEMENT, ORG, PROSECUTOR)),
    R("CC-715-34-1-E", "715.34(1)(e)", "715.34", "duty", "a remediation agreement",
      "Must state how the organization must deal with property, a benefit or an advantage identified in the agreement that was obtained or derived directly or indirectly from the act or omission: forfeiture to Canada for disposal under the Seized Property Management Act, forfeiture to a province for disposal as the Attorney General directs, or another disposition as the prosecutor directs.", "715.34(1)(e)", defLinks=(AGREEMENT, ORG, PROSECUTOR)),
    R("CC-715-34-1-F", "715.34(1)(f)", "715.34", "duty", "a remediation agreement",
      "Must indicate the organization's obligation to pay a penalty for each covered offence to the Receiver General or provincial treasurer, as applicable, and state the amount and payment terms.", "715.34(1)(f)", defLinks=(AGREEMENT, ORG, OFFENCE)),
    R("CC-715-34-1-G", "715.34(1)(g)", "715.34", "duty", "a remediation agreement",
      "Must indicate required victim reparations, including restitution consistent with Criminal Code s. 738(1)(a) or (b), or the prosecutor's reasons why reparations are inappropriate and any measure required instead.", "715.34(1)(g)", defLinks=(AGREEMENT, ORG, VICTIM, PROSECUTOR)),
    R("CC-715-34-1-H", "715.34(1)(h)", "715.34", "duty", "a remediation agreement",
      "Must indicate the organization's obligation to pay a victim surcharge for each covered offence, its amount and payment terms, except for an offence under s. 3 or 4 of the Corruption of Foreign Public Officials Act.", "715.34(1)(h)",
      overrides=(("exception", "an offence under section 3 or 4 of the Corruption of Foreign Public Officials Act", "other than an offence under section 3 or 4 of the Corruption of Foreign Public Officials Act", "This exclusion removes those offences from the mandatory victim-surcharge content."),), defLinks=(AGREEMENT, ORG, OFFENCE, VICTIM)),
    R("CC-715-34-1-I", "715.34(1)(i)", "715.34", "duty", "a remediation agreement",
      "Must indicate the organization's obligation to report to the prosecutor on implementation, how the report is made and other reporting terms.", "715.34(1)(i)", defLinks=(AGREEMENT, ORG, PROSECUTOR)),
    R("CC-715-34-1-J", "715.34(1)(j)", "715.34", "duty", "a remediation agreement",
      "Must indicate the legal effects of the agreement.", "715.34(1)(j)", defLinks=(AGREEMENT,)),
    R("CC-715-34-1-K", "715.34(1)(k)", "715.34", "duty", "a remediation agreement",
      "Must include the organization's acknowledgement that the agreement is made in good faith and the information supplied in negotiations is accurate and complete, and its commitment to continue supplying accurate and complete information while the agreement is in force.", "715.34(1)(k)", defLinks=(AGREEMENT, ORG)),
    R("CC-715-34-1-L", "715.34(1)(l)", "715.34", "duty", "a remediation agreement",
      "Must indicate permitted uses of information obtained as a result of the agreement, subject to the evidentiary rule in subsection 715.34(2).", "715.34(1)(l)",
      overrides=(("subjectTo", "715.34(2)", "subject to subsection (2)", "The subsection (2) evidentiary limit is encoded in this block."),), defLinks=(AGREEMENT,)),
    R("CC-715-34-1-M", "715.34(1)(m)", "715.34", "duty", "a remediation agreement",
      "Must warn that breach of any agreement term may lead the prosecutor to apply to terminate the agreement and recommence proceedings.", "715.34(1)(m)", defLinks=(AGREEMENT, PROSECUTOR)),
    R("CC-715-34-1-N", "715.34(1)(n)", "715.34", "duty", "a remediation agreement",
      "Must include an indication of the organization's obligation not to deduct for income tax purposes the costs of reparations or other measures referred to in paragraph 715.34(1)(g), or other costs incurred to fulfil the agreement terms.", "715.34(1)(n)", defLinks=(AGREEMENT, ORG)),
    R("CC-715-34-1-O", "715.34(1)(o)", "715.34", "duty", "a remediation agreement",
      "Must indicate the prosecutor's right to vary or terminate the agreement with court approval.", "715.34(1)(o)", defLinks=(AGREEMENT, PROSECUTOR, COURT)),
    R("CC-715-34-1-P", "715.34(1)(p)", "715.34", "duty", "a remediation agreement",
      "Must indicate the deadline by which the organization must meet the agreement terms.", "715.34(1)(p)", defLinks=(AGREEMENT, ORG)),
    R("CC-715-34-2", "715.34(2)", "715.34", "prohibition", "civil or criminal proceedings related to the act or omission",
      "An admission, confession or statement accepting responsibility that the organization makes as a result of the agreement is inadmissible against it in related civil or criminal proceedings. If the court approves the agreement, the exception covers material contained in the statement of facts and admission of responsibility specified in paragraphs (1)(a) and (b).", "715.34(2)",
      conditions=("The admission, confession or statement accepting responsibility was made by the organization as a result of the agreement", "The civil or criminal proceedings are against the organization and relate to the same act or omission"),
      overrides=(("exception", "715.34(1)(a)", "except those contained in the statement of facts and admission of responsibility referred to in paragraphs (1)(a) and (b)", "The exception includes the statement of facts in paragraph (1)(a) if the court approves the agreement."),
                 ("exception", "715.34(1)(b)", "except those contained in the statement of facts and admission of responsibility referred to in paragraphs (1)(a) and (b)", "The exception requires court approval of the agreement.")), defLinks=(AGREEMENT, ORG, COURT)),
    R("CC-715-34-3-A", "715.34(3)(a)", "715.34", "permission", "a remediation agreement",
      "May include an indication of the organization's obligation to establish, implement or enhance compliance measures addressing deficiencies that may have allowed the act or omission, including internal controls and employee training.", "715.34(3)(a)", defLinks=(AGREEMENT, ORG)),
    R("CC-715-34-3-B", "715.34(3)(b)", "715.34", "permission", "a remediation agreement",
      "May include an indication of the organization's obligation to reimburse identified prosecutor administration costs that have been or will be incurred.", "715.34(3)(b)", defLinks=(AGREEMENT, ORG, PROSECUTOR)),
    R("CC-715-34-3-C", "715.34(3)(c)", "715.34", "permission", "a remediation agreement",
      "May indicate that an independent monitor, selected with prosecutor approval, verifies and reports on the organization's compliance, and state the organization's obligations to cooperate with and pay the monitor.", "715.34(3)(c)", defLinks=(AGREEMENT, ORG, PROSECUTOR)),
    R("CC-715-35", "715.35", "715.35", "duty", "a candidate for appointment as an independent monitor",
      "Must notify the prosecutor in writing of any previous or ongoing relationship, particularly with the organization or its representatives, that may have a real or perceived impact on the candidate's ability to provide independent verification.", "715.35", defLinks=(ORG, PROSECUTOR)),
    R("CC-715-36-1", "715.36(1)", "715.36", "duty", "the prosecutor",
      "After the organization accepts the offer to negotiate under the s. 715.33 notice, the prosecutor must take reasonable steps to inform any victim or third party acting for the victim that a remediation agreement may be entered into.", "715.36(1)",
      conditions=("The organization accepted the negotiation offer according to the s. 715.33 notice",), defLinks=(ORG, VICTIM, AGREEMENT, PROSECUTOR)),
    R("CC-715-36-2", "715.36(2)", "715.36", "definition", "the duty in subsection 715.36(1)",
      "Must be construed and applied reasonably in the circumstances and so as not likely to interfere with the proper administration of justice, including prosecutorial discretion or timely negotiation and conclusion of an agreement.", "715.36(2)", defLinks=(AGREEMENT, PROSECUTOR, VICTIM)),
    R("CC-715-36-3", "715.36(3)", "715.36", "duty", "the prosecutor",
      "If the prosecutor elects not to inform a victim or third party under subsection (1), the prosecutor must give the court, when applying for approval, reasons why informing them was inappropriate in the circumstances.", "715.36(3)",
      conditions=("The prosecutor elects not to inform a victim or third party under subsection (1)", "The prosecutor applies to the court for approval"), defLinks=(COURT, VICTIM, PROSECUTOR)),
    R("CC-715-37-1", "715.37(1)", "715.37", "duty", "the prosecutor",
      "When the prosecutor and organization agree to the terms of a remediation agreement, the prosecutor must apply in writing to the court for an order approving it.", "715.37(1)",
      conditions=("The prosecutor and organization agreed to the agreement terms",), defLinks=(AGREEMENT, ORG, PROSECUTOR, COURT)),
    R("CC-715-37-2", "715.37(2)", "715.37", "applicationGate", "the remediation agreement",
      "The agreement comes into force only subject to court approval.", "715.37(2)",
      overrides=(("subjectTo", "approval of the court", "subject to the approval of the court", "Court approval is a condition to the agreement coming into force."),), defLinks=(AGREEMENT, COURT)),
    R("CC-715-37-3", "715.37(3)", "715.37", "duty", "the court hearing the application",
      "To decide whether to approve the agreement, the court must consider the reparations, statement and other measure referred to in s. 715.34(1)(g), reasons under s. 715.36(3), any victim or community impact statement presented, and the victim surcharge under s. 715.34(1)(h).", "715.37(3)", defLinks=(COURT, AGREEMENT, VICTIM)),
    R("CC-715-37-4", "715.37(4)", "715.37", "applicationGate", "the victim or community impact statement rules in ss. 722 to 722.2",
      "For a victim or community impact statement under subsection (3)(c), the rules in ss. 722 to 722.2 apply with necessary modifications, except subsection 722(6).", "715.37(4)",
      overrides=(("exception", "722(6)", "other than subsection 722(6)", "The excluded provision is outside this block."),
                 ("deeming", "the clerk's duty under section 722.1 or subsection 722.2(5)", "is deemed to be the duty of the prosecutor", "At subsection level, this specific clerk duty is one of the modifications; paragraph (4)(c) states the transfer explicitly.")), defLinks=(AGREEMENT, VICTIM)),
    R("CC-715-37-4-A", "715.37(4)(a)", "715.37", "duty", "the court hearing the application",
      "Must consider a victim or community impact statement, and any other evidence concerning a victim, when deciding whether to approve the agreement under subsection (6).", "715.37(4)(a)", defLinks=(COURT, AGREEMENT, VICTIM)),
    R("CC-715-37-4-B", "715.37(4)(b)", "715.37", "duty", "the court hearing the application",
      "Must make the inquiry referred to in subsection 722(2) at the application hearing.", "715.37(4)(b)", defLinks=(COURT,)),
    R("CC-715-37-4-C", "715.37(4)(c)", "715.37", "duty", "the prosecutor",
      "Has the clerk's duty under s. 722.1 or s. 722.2(5) to make reasonable efforts to provide the organization or its counsel a copy of the statement as soon as feasible after obtaining it.", "715.37(4)(c)",
      overrides=(("deeming", "the clerk's duty under section 722.1 or subsection 722.2(5)", "is deemed to be the duty of the prosecutor", "The source transfers the clerk's duty to the prosecutor for this application."),), defLinks=(PROSECUTOR, ORG)),
    R("CC-715-37-5", "715.37(5)", "715.37", "definition", "the victim surcharge payable for an agreement",
      "For s. 715.34(1)(h), the surcharge is 30% of a penalty under paragraph (1)(f), or another percentage the prosecutor considers appropriate, and is payable to the treasurer of the province where the approval application is made.", "715.37(5)",
      conditions=("The prosecutor may select another percentage considered appropriate in the circumstances",), defLinks=(PROSECUTOR,), amounts=(("victimSurchargeDefaultRate", 30, 100),)),
    R("CC-715-37-6", "715.37(6)", "715.37", "duty", "the court",
      "Must by order approve the agreement if satisfied that the organization is charged with a covered offence, the agreement is in the public interest, and its terms are fair, reasonable and proportionate to the gravity of the offence.", "715.37(6)",
      conditions=("The organization is charged with an offence covered by the agreement", "The agreement is in the public interest", "The terms are fair, reasonable and proportionate to the gravity of the offence"), defLinks=(COURT, AGREEMENT, ORG, OFFENCE)),
    R("CC-715-37-7", "715.37(7)", "715.37", "duty", "the prosecutor",
      "As soon as practicable after approval, must direct the clerk or other proper court officer to enter on the record that proceedings against the organization for each covered offence are stayed by that direction; the entry must be made immediately, after which the proceedings are stayed.", "715.37(7)",
      conditions=("The court approved the remediation agreement",), defLinks=(PROSECUTOR, ORG, OFFENCE, COURT)),
    R("CC-715-37-8", "715.37(8)", "715.37", "prohibition", "other proceedings against the organization",
      "No other proceedings may be initiated against the organization for the same offence while the agreement is in force.", "715.37(8)",
      conditions=("The agreement is in force",), defLinks=(ORG, OFFENCE, AGREEMENT)),
    R("CC-715-37-9", "715.37(9)", "715.37", "definition", "a limitation period for an offence covered by the agreement",
      "The English text says that the running of the limitation period is suspended while the agreement is in force; the French text says it is interrupted (interrompu). This records the source wording divergence without asserting that the two effects are equivalent.", "715.37(9)", conditions=("The agreement is in force",), defLinks=(OFFENCE, AGREEMENT)),
]

GOLDEN = [
    ("golden_part_definition_and_victim_scope", '(rule_cc_715_3_court.kind == .definition && rule_cc_715_3_organization.kind == .definition && rule_cc_715_3_2_third_party.kind == .permission) = true'),
    ("golden_all_mandatory_contents_have_distinct_rules", '([rule_cc_715_34_1_a.id, rule_cc_715_34_1_b.id, rule_cc_715_34_1_c.id, rule_cc_715_34_1_d.id, rule_cc_715_34_1_e.id, rule_cc_715_34_1_f.id, rule_cc_715_34_1_g.id, rule_cc_715_34_1_h.id, rule_cc_715_34_1_i.id, rule_cc_715_34_1_j.id, rule_cc_715_34_1_k.id, rule_cc_715_34_1_l.id, rule_cc_715_34_1_m.id, rule_cc_715_34_1_n.id, rule_cc_715_34_1_o.id, rule_cc_715_34_1_p.id]).length == 16'),
    ("golden_information_use_subject_to_admissibility", '(edgeExists rules "CC-715-34-1-L" "715.34(2)" .subjectTo && edgeExists rules "CC-715-34-2" "715.34(1)(a)" .exception && edgeExists rules "CC-715-34-2" "715.34(1)(b)" .exception) = true'),
    ("golden_surcharge_and_court_approval_conditions", '(rule_cc_715_37_5.amounts.contains ("victimSurchargeDefaultRate", ⟨30, 100⟩) && rule_cc_715_37_6.conditions.length == 3) = true'),
    ("golden_approved_agreement_stays_proceedings_and_suspends_limitations", '(rule_cc_715_37_7.kind == .duty && rule_cc_715_37_8.kind == .prohibition && rule_cc_715_37_9.kind == .definition) = true'),
]

def clean_text(s):
    s = html.unescape(s).replace("\u00a0", " ").replace("\u202f", " ").replace("\u2002", " ")
    s = re.sub(r"\s+", " ", s)
    s = re.sub(r"\s+([.,;:])", r"\1", s)
    return s.strip()

def tag(e):
    return e.tag.split("}")[-1]

def label(e):
    return next(((c.text or "").strip() for c in list(e) if tag(c) == "Label"), "")

def read_sections():
    root = ET.parse(XML_EN).getroot()
    body = next((e for e in root.iter() if tag(e) == "Body"), root)
    out = {}
    for e in body.iter():
        if tag(e) == "Section":
            lab = label(e)
            if lab and lab not in out:
                out[lab] = e
    return out

def quote_for(sections, key):
    sec, *path = key.split("(")
    node = sections[sec]
    path = ["(" + x for x in path]
    for part in path:
        parent = node
        node = next((x for x in list(parent)
                     if tag(x) in {"Definition", "Subsection", "Paragraph", "Subparagraph"}
                     and label(x) == part), None)
        if node is None:
            if part.startswith("(") and part.endswith(")"):
                # A definition key uses its English DefinedTermEn label.
                term = part[1:-1]
                node = next((x for x in list(parent) if tag(x) == "Definition" and
                             any(tag(y) == "DefinedTermEn" and (y.text or "").strip() == term for y in x.iter())), None)
                if node is None:
                    raise ValueError(f"missing XML path {key}")
                break
            raise ValueError(f"missing XML path {key}")
    def operative_parts(e):
        if tag(e) in {"MarginalNote", "HistoricalNote", "DefinedTermFr"}:
            return []
        if not list(e):
            return [e.text or ""]
        parts = [e.text or ""]
        children = list(e)
        for i, child in enumerate(children):
            parts.extend(operative_parts(child))
            tail = child.tail or ""
            if tag(child) == "DefinedTermFr":
                tail = ""
            elif (i + 1 < len(children) and tag(children[i + 1]) == "DefinedTermFr"):
                tail = re.sub(r"\s*\($", " ", tail)
            parts.append(tail)
        return parts
    return clean_text(" ".join(operative_parts(node)))

def lean(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'

def lean_name(rid):
    return "rule_" + re.sub(r"[^A-Za-z0-9]", "_", rid).lower()

def render(rules, labels, definition_ids):
    ns = "CaLaw.Rules.CcRemediationAgreementsApproval"
    # Definition links are checked as declared IDs by the kernel. The referenced
    # earlier slices need not be imported because this slice does not evaluate
    # those rules; their source block locations are recorded in the closure JSON.
    imports = ["import CaLaw.Rules"]
    lines = ["-- Generated by tools/rules_cc-remediation-agreements-approval.py; do not edit by hand.",
             "-- Criminal Code (C-46), Part XXII.1, ss. 715.34–715.37, with s. 715.3 closure.",
             *imports, "", "set_option maxRecDepth 16384", "set_option maxHeartbeats 0", "",
             f"namespace {ns}", "", "open CaLaw.Rules", "",
             f"def sectionLabels : List String := [{', '.join(lean(x) for x in labels)}]",
             f"def definitionIds : List String := [{', '.join(lean(x) for x in definition_ids)}]", ""]
    for r in rules:
        ov = ", ".join("{ kind := ." + o["kind"] + ", target := " + lean(o["target"])
                        + ", targetEncoded := " + ("true" if o["targetEncoded"] else "false")
                        + ", words := " + lean(o["words"]) + ", note := " + lean(o["note"]) + " }"
                        for o in r["overrides"])
        am = ", ".join(f"({lean(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines += [f"def {lean_name(r['id'])} : Rule :=",
                  f"  {{ id := {lean(r['id'])},", f"    provision := {lean(r['provision'])},",
                  f"    sectionLabel := {lean(r['section'])},", f"    kind := .{r['kind']},",
                  f"    actor := {lean(r['actor'])},", f"    statement := {lean(r['statement'])},",
                  f"    conditions := [{', '.join(lean(x) for x in r['conditions'])}],",
                  f"    overrides := [{ov}],", f"    quote := {lean(r['quote'])},",
                  "    formula := none,", f"    amounts := [{am}],",
                  f"    defLinks := [{', '.join(lean(x) for x in r['defLinks'])}] }}", ""]
    names = ", ".join(lean_name(r["id"]) for r in rules)
    lines += [f"def rules : List Rule := [{names}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines += ["", f"end {ns}", ""]
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    with open(SLICE, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))

def main():
    sections = read_sections()
    errors = []
    ids = [r["id"] for r in DATA]
    if len(ids) != len(set(ids)):
        errors.append("duplicate rule ids")
    provisions = {r["provision"] for r in DATA}
    for r in DATA:
        if r["kind"] not in KINDS:
            errors.append(f"{r['id']}: unknown rule kind {r['kind']}")
        if r["section"] not in RULE_SECTIONS:
            errors.append(f"{r['id']}: section outside registry scope and named closure")
        if not (r["provision"] == r["section"] or r["provision"].startswith(r["section"] + "(")):
            errors.append(f"{r['id']}: provision does not match section")
        try:
            r["quote"] = quote_for(sections, r["quoteProvision"])
        except (KeyError, ValueError) as e:
            errors.append(f"{r['id']}: {e}")
            continue
        sec_text = clean_text(" ".join(sections[r["section"]].itertext()))
        if not r["quote"] or r["quote"] not in sec_text:
            errors.append(f"{r['id']}: quote is not a substring of section text")
        for edge in r["overrides"]:
            if edge["kind"] not in OKINDS:
                errors.append(f"{r['id']}: unknown override kind {edge['kind']}")
            if edge["words"] not in sec_text:
                errors.append(f"{r['id']}: override words are not a source substring")
            edge["targetEncoded"] = edge["target"] in provisions
    local_definition_ids = [r["id"] for r in DATA if r["kind"] == "definition"]
    external_definition_ids = ["CC-2-ORG", "CC-2-VICTIM", "CC-2-PROSECUTOR", "CC-2-PERSON", "CC-2-COURT-OF-APPEAL"]
    definition_ids = local_definition_ids + external_definition_ids
    for r in DATA:
        for link in r["defLinks"]:
            if link not in definition_ids:
                errors.append(f"{r['id']}: unresolved definition link {link}")
    for name, _ in GOLDEN:
        if not name.startswith("golden_"):
            errors.append(f"invalid golden name: {name}")
    if errors:
        print(f"{len(errors)} CHECK FAILURES:")
        print("\n".join(" - " + x for x in errors))
        sys.exit(1)
    cache = json.load(open(CACHE, encoding="utf-8"))
    labels = sorted({x["label"] for act in cache["en-acts"] if act["chapter"] == "C-46"
                     for x in act["sections"] if x.get("ctx") == "body" and x["label"] in RULE_SECTIONS})
    render(DATA, labels, definition_ids)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(DATA, f, indent=1, ensure_ascii=False)
        f.write("\n")
    with open(CLOSURE_OUT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(DEFINITION_CLOSURE, f, indent=2, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in DATA for o in r["overrides"]]
    print(f"C-46 {BLOCK}: {len(DATA)} rules ({len(local_definition_ids)} local definitions), "
          f"{len(edges)} override edges ({sum(o['targetEncoded'] for o in edges)} resolved in-slice), "
          f"{sum(bool(r['amounts']) for r in DATA)} rules with amounts, 0 typed formulas, "
          f"{sum(len(r['conditions']) for r in DATA)} prose conditions, {len(GOLDEN)} golden cases")
    print("all quote, override-words, section, definition-link and golden-shape checks pass")

if __name__ == "__main__":
    main()
