#!/usr/bin/env python3
# Drafter: OpenAI Codex GPT-6 (condition lift only)
# Reader: OpenAI Codex GPT-6 (same-family second reading of the lift)
"""Checker and renderer for Criminal Code ss. 402.1, 402.2, 403 and 405.

Drafting family: OpenAI Codex (GPT-6 Luna).

Claim #1763; parent statement hash stmt-464bad8c; child statement hash
stmt-eda754fd, computed from this exact child registry scope.
Source: Justice Canada laws-lois-xml 855cdfc65207a6906c414e09a77d7f93267c5356,
English and French Criminal Code C-46 XML.

Definition closure: identity information (s. 402.1) and personating a person
(s. 403(2)) are encoded as local definition rules. The offence expressions,
intent concepts (fraudulently, intent, advantage, property, disadvantage,
arrest/prosecution, justice), indictable-offence classification, lawful
authority or excuse, and the listed instruments/officials are external,
plain-language, or case-law-dependent and remain named prose debt. s. 404 is
repealed and has no operative rule. Typed gates model the English conditions. The bilingual
reservations remain open. There are no typed formulas.
"""
from collections import Counter
import hashlib
import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

from accounting import norm, packet_element

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "src-data" / "laws-lois-xml"
BLOCK = "cc-identity-personation"
MODULE = "CcIdentityPersonation"
CLAIM = 1763
STATEMENT_HASH = "stmt-eda754fd"
SCOPE = ("402.1", "402.2", "403", "404", "405")
SOURCE_SHA256 = {
    "eng/acts/C-46.xml": "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
    "fra/lois/C-46.xml": "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
}

def rule(suffix, provision, kind, actor, statement, quote, conditions=(), links=(), amounts=()):
    return {"id": "CC-" + suffix, "provision": provision,
            "section": provision.split("(")[0], "kind": kind, "actor": actor,
            "statement": statement, "conditions": list(conditions), "overrides": [],
            "quote": quote, "formula": None, "amounts": [list(x) for x in amounts],
            "defLinks": list(links)}

EVERYONE = "everyone"
COURT = "the court having jurisdiction to try the offence"
GOLDEN = [
    {"id":"identity_information_scope", "facts":"A person uses a fingerprint alone to identify or purport to identify an individual.",
     "expected":"Section 402.1 includes a fingerprint in identity information when the information is of a type commonly used alone or with other information to identify or purport to identify an individual.", "rules":["CC-402.1-IDENTITY-INFORMATION"]},
    {"id":"identity_theft_intended_fraud", "facts":"A person obtains another person's identity information intending to commit an indictable offence whose elements include fraud.",
     "expected":"Subsection 402.2(1) makes obtaining or possessing another person's identity information with that intent an offence.", "rules":["CC-402.2-1"]},
    {"id":"reckless_identity_trafficking", "facts":"A person offers another person's identity information for sale, aware of a risk that it will be used for an indictable deceit offence, and is reckless as to that use.",
     "expected":"The English text of subsection 402.2(2) covers offering the information for sale with the stated recklessness as to its use for an indictable offence that includes fraud, deceit or falsehood as an element; reserve any outcome affected by the French ‘does not care whether’ wording.", "rules":["CC-402.2-2"]},
    {"id":"personation_advantage_or_justice", "facts":"A person fraudulently pretends to be a living person to gain an advantage, and another person fraudulently uses that person's identity information to avoid prosecution.",
     "expected":"Paragraphs 403(1)(a) and (d) respectively cover intent to gain advantage and intent to avoid arrest or prosecution; subsection 403(2) includes pretending to be the person and using their identity information as if it pertained to the user.", "rules":["CC-403-1-A","CC-403-1-D","CC-403-2-PERSONATING"]},
    {"id":"false_name_acknowledgment_hybrid", "facts":"Without lawful authority or excuse, a person acknowledges another person's recognizance before an authorized person in the other's name.",
     "expected":"Section 405 applies to the acknowledgment; on indictment the maximum imprisonment is five years, or the offence may be prosecuted summarily.", "rules":["CC-405","CC-405-A","CC-405-B"]},
]

DATA = [
 rule("402.1-IDENTITY-INFORMATION","402.1","definition","the Act",
      "For sections 402.2 and 403, identity information means information, including biological or physiological information, of a type commonly used alone or with other information to identify or purport to identify an individual. The illustrative examples are fingerprint, voice print, retina image, iris image, DNA profile, name, address, date of birth, written signature, electronic signature, digital signature, user name, credit card number, debit card number, financial institution account number, passport number, Social Insurance Number, health insurance number, driver's licence number and password.",
      "identity information means any information — including biological or physiological information — of a type that is commonly used alone or in combination with other information to identify or purport to identify an individual",
      conditions=("The term is used for the purposes of sections 402.2 or 403.",)),
 rule("402.2-1","402.2(1)","prohibition",EVERYONE,
      "A person commits an offence by obtaining or possessing another person's identity information with intent to use it to commit an indictable offence that includes fraud, deceit or falsehood as an element.",
      "obtains or possesses another person’s identity information with intent to use it to commit an indictable offence that includes fraud, deceit or falsehood as an element of the offence",
      ("The information is another person's identity information as defined by section 402.1.","The person obtains or possesses that information.","The person intends to use it to commit an indictable offence that includes fraud, deceit or falsehood as an element."),("CC-402.1-IDENTITY-INFORMATION",)),
 rule("402.2-2","402.2(2)","prohibition",EVERYONE,
      "A person commits an offence by transmitting, making available, distributing, selling or offering for sale another person's identity information, or possessing it for one of those purposes, knowing it will be used or being reckless as to whether it will be used to commit an indictable offence that includes fraud, deceit or falsehood as an element. The French text says the person knows it will be used or does not care whether that will be the case; reserve outcomes turning on any difference between those formulations.",
      "transmits, makes available, distributes, sells or offers for sale another person’s identity information, or has it in their possession for any of those purposes, knowing that or being reckless as to whether the information will be used to commit an indictable offence that includes fraud, deceit or falsehood as an element of the offence",
      ("The information is another person's identity information as defined by section 402.1.","The person transmits, makes available, distributes, sells, offers for sale, or possesses the information for one of those purposes.","The person knows the information will be used or, under the English text, is reckless as to whether it will be used for an indictable offence that includes fraud, deceit or falsehood as an element; the French text says the person knows or does not care whether it will be so used, so reserve outcomes affected by that difference."),("CC-402.1-IDENTITY-INFORMATION",)),
 rule("402.2-3","402.2(3)","definition","the Act",
      "For subsections 402.2(1) and (2), an indictable offence described there includes an offence under sections 57, 58, 130, 131, 342, 362, 366, 368, 380 or 403.",
      "an indictable offence referred to in either of those subsections includes an offence under any of the following sections",("The rule applies only when determining the indictable-offence reference in subsection 402.2(1) or (2).",)),
 rule("402.2-4","402.2(4)","applicationGate","an accused charged under subsection 402.2(1) or (2)",
      "An accused charged under subsection 402.2(1) or (2) may be tried and punished by a court having jurisdiction at the place where the offence is alleged to have been committed or where the accused is found, arrested or in custody. If the offence is alleged to have been committed outside a province, no proceeding in respect of it may be commenced in that province without that province's Attorney General's consent.",
      "may be tried and punished by any court having jurisdiction to try that offence in the place where the offence is alleged to have been committed or in the place where the accused is found, is arrested or is in custody. However, no proceeding in respect of the offence shall be commenced in a province without the consent of the Attorney General of that province if the offence is alleged to have been committed outside that province",("The accused is charged under subsection 402.2(1) or (2).","The court has jurisdiction to try the offence and sits at a listed place.","If the offence is alleged to have been committed outside the province where the proceeding would commence, no proceeding may be commenced there unless that province's Attorney General has consented."),("CC-2-AG",)),
 rule("402.2-5-A","402.2(5)(a)","penalty","a person who commits an offence under subsection 402.2(1) or (2)",
      "A person who commits an offence under subsection 402.2(1) or (2) is guilty of an indictable offence and liable to imprisonment for a term of not more than five years.","is guilty of an indictable offence and liable to imprisonment for a term of not more than five years",("The person committed an offence under subsection 402.2(1) or (2).",),("CC-2-PERSON",),(("maxImprisonmentYears",5,1),)),
 rule("402.2-5-B","402.2(5)(b)","penalty","a person who commits an offence under subsection 402.2(1) or (2)",
      "A person who commits an offence under subsection 402.2(1) or (2) is guilty of an offence punishable on summary conviction.","is guilty of an offence punishable on summary conviction",("The person committed an offence under subsection 402.2(1) or (2).",),("CC-2-PERSON",)),
 rule("403-1-A","403(1)(a)","prohibition",EVERYONE,
      "A person commits an offence by fraudulently personating another person, living or dead, with intent to gain an advantage for themselves or another person.","with intent to gain advantage for themselves or another person",("The person fraudulently personates another person, living or dead.","The person intends to gain an advantage for themselves or another person."),("CC-2-PERSON","CC-403-2-PERSONATING")),
 rule("403-1-B","403(1)(b)","prohibition",EVERYONE,
      "A person commits an offence by fraudulently personating another person, living or dead, with intent to obtain any property or an interest in any property.","with intent to obtain any property or an interest in any property",("The person fraudulently personates another person, living or dead.","The person intends to obtain property or an interest in property."),("CC-2-PERSON","CC-2-PROP","CC-403-2-PERSONATING")),
 rule("403-1-C","403(1)(c)","prohibition",EVERYONE,
      "A person commits an offence by fraudulently personating another person, living or dead, with intent to cause disadvantage to the person being personated or another person.","with intent to cause disadvantage to the person being personated or another person",("The person fraudulently personates another person, living or dead.","The person intends to cause disadvantage to the person being personated or another person."),("CC-2-PERSON","CC-403-2-PERSONATING")),
 rule("403-1-D","403(1)(d)","prohibition",EVERYONE,
      "A person commits an offence by fraudulently personating another person, living or dead, with intent to avoid arrest or prosecution or to obstruct, pervert or defeat the course of justice.","with intent to avoid arrest or prosecution or to obstruct, pervert or defeat the course of justice",("The person fraudulently personates another person, living or dead.","The person intends to avoid arrest or prosecution, or to obstruct, pervert or defeat the course of justice."),("CC-2-PERSON","CC-403-2-PERSONATING")),
 rule("403-2-PERSONATING","403(2)","definition","the Act",
      "For subsection 403(1), personating a person includes pretending to be that person or using that person's identity information, alone or combined with anyone's identity information, as if it pertained to the user.",
      "personating a person includes pretending to be the person or using the person’s identity information — whether by itself or in combination with identity information pertaining to any person — as if it pertains to the person using it",("The term is used for the purposes of subsection 403(1).",),("CC-402.1-IDENTITY-INFORMATION",)),
 rule("403-3-A","403(3)(a)","penalty","a person who commits an offence under subsection 403(1)",
      "A person who commits an offence under subsection 403(1) is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years.","is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years",("The person committed an offence under subsection 403(1).",),("CC-2-PERSON",),(("maxImprisonmentYears",10,1),)),
 rule("403-3-B","403(3)(b)","penalty","a person who commits an offence under subsection 403(1)",
      "A person who commits an offence under subsection 403(1) is guilty of an offence punishable on summary conviction.","is guilty of an offence punishable on summary conviction",("The person committed an offence under subsection 403(1).",),("CC-2-PERSON",)),
 rule("405","405","prohibition",EVERYONE,
      "Under the English text, without lawful authority or excuse, a person commits an offence by acknowledging in another person's name, before a court, judge or other authorized person, a recognizance, undertaking, release order, confession of judgment, consent to judgment or judgment, deed or other instrument or act. The French text states its list as un engagement, une promesse, une ordonnance de mise en liberté, une confession de jugement, un consentement à jugement, un jugement ou un acte; it does not separately enumerate the English deed or other instrument wording, so preserve this difference when applying the list.",
      "without lawful authority or excuse, acknowledges, in the name of another person before a court or a judge or other person authorized to receive the acknowledgment, a recognizance, undertaking, release order, confession of judgment, consent to judgment or judgment, deed or other instrument or act",("The person acknowledges an instrument or act named in section 405.","The acknowledgment is made in another person's name before a court, judge or another person authorized to receive it.","The person has no lawful authority or excuse."),("CC-2-PERSON","CC-2-RECOGNIZANCE","CC-2-RELEASE-ORDER")),
 rule("405-A","405(a)","penalty","a person who commits an offence under section 405",
      "A person who commits an offence under section 405 is guilty of an indictable offence and liable to imprisonment for a term of not more than five years.","an indictable offence and liable to imprisonment for a term of not more than five years",("The person committed an offence under section 405.",),("CC-2-PERSON",),(("maxImprisonmentYears",5,1),)),
 rule("405-B","405(b)","penalty","a person who commits an offence under section 405",
      "A person who commits an offence under section 405 is guilty of an offence punishable on summary conviction.","an offence punishable on summary conviction",("The person committed an offence under section 405.",),("CC-2-PERSON",)),
]

DEFS = {"CC-402.1-IDENTITY-INFORMATION":"rule_CC_402_dot_1_IDENTITY_INFORMATION.id", "CC-402.2-3":"rule_CC_402_dot_2_3.id", "CC-403-2-PERSONATING":"rule_CC_403_2_PERSONATING.id", "CC-2-PERSON":"CcAppealsSupremeCourt.rule_CC_2_PERSON.id", "CC-2-PROP":"FoundationsGeneral.rule_CC_2_PROP.id", "CC-2-AG":"FoundationsGeneral.rule_CC_2_AG.id", "CC-2-RECOGNIZANCE":"CcSummaryAppealProcedure.rule_CC_2_RECOGNIZANCE.id", "CC-2-RELEASE-ORDER":"CcSummaryAppealProcedure.rule_CC_2_RELEASE_ORDER.id"}
IMPORTS = ["import CaLaw.Rules", "import CaLaw.Rules.CcAppealsSupremeCourt", "import CaLaw.Rules.CcSummaryAppealProcedure", "import CaLaw.Rules.FoundationsGeneral"]
COMBOS = []

def labels(el):
    out=[]
    for child in el:
        if child.tag in ("HistoricalNote","HistoricalNoteSubItem"): continue
        if child.tag == "Label" and child.text: out.append(child.text.strip().strip("()"))
        out.extend(labels(child))
    return out

def lean_str(s): return '"'+s.replace('\\','\\\\').replace('"','\\"')+'"'
def ident(s): return "rule_"+s.replace("-","_").replace(".","_dot_")

GATES = {
    "402.1-IDENTITY-INFORMATION": "infoScope",
    "402.2-1": "theft", "402.2-2": "trafficking", "402.2-3": "offenceScope",
    "402.2-4": "venue", "402.2-5-A": "theftOrTrafficking", "402.2-5-B": "theftOrTrafficking",
    "403-1-A": "advantage", "403-1-B": "property", "403-1-C": "disadvantage",
    "403-1-D": "justice", "403-2-PERSONATING": "personationScope",
    "403-3-A": "personationOffence", "403-3-B": "personationOffence",
    "405": "falseAcknowledgment", "405-A": "falseAcknowledgment", "405-B": "falseAcknowledgment",
}

CHECKS = """
def matchesCase (r : Rule) (c : IdentityCase) : Bool :=
  r.identityCond.any (IdentityCond.eval c)

theorem all_conditions_typed : rules.all (fun r => r.identityCond.isSome) = true := by decide

-- Definition queries use the target offence being interpreted:
-- theft and trafficking refer to 402.2(1)/(2), personation to 403(1).
example : matchesCase rule_CC_402_dot_1_IDENTITY_INFORMATION
    { definitionUse := .personation } = true := by decide
example : matchesCase rule_CC_402_dot_1_IDENTITY_INFORMATION {} = false := by decide
example : matchesCase rule_CC_402_dot_2_3 { definitionUse := .theft } = true := by decide
example : matchesCase rule_CC_402_dot_2_3 { definitionUse := .personation } = false := by decide
example : matchesCase rule_CC_403_2_PERSONATING { definitionUse := .personation } = true := by decide
example : matchesCase rule_CC_403_2_PERSONATING { definitionUse := .trafficking } = false := by decide

private def sale : IdentityCase :=
  { anotherPersonsInfo := true, commonlyUsedToIdentifyOrPurportAloneOrCombined := true,
    transfers := [.offerForSale], recklessAsToUseForOffence := true, codeSection := some "380" }

example : matchesCase rule_CC_402_dot_2_2 sale = true := by decide
example : matchesCase rule_CC_402_dot_2_2 { sale with codeSection := some "380.1" } = false := by decide
example : matchesCase rule_CC_402_dot_2_2 { sale with transfers := [], possessed := true } = false := by decide
example : matchesCase rule_CC_402_dot_2_5_B
    { sale with transfers := [], possessed := true, possessionPurposes := [.sell] } = true := by decide
example : matchesCase rule_CC_402_dot_2_1
    { sale with obtained := true, intendsUseForOffence := true, codeSection := none, indictable := true, deceitElement := true } = true := by decide
example : matchesCase rule_CC_402_dot_2_1 { sale with obtained := true } = false := by decide

private def venue : IdentityCase :=
  { chargedUnder := .theft, courtCompetent := true, arrestedHere := true,
    allegedOutsideCommencingProvince := some true }

example : matchesCase rule_CC_402_dot_2_4 venue = false := by decide
example : matchesCase rule_CC_402_dot_2_4 { venue with provincialAGConsent := true } = true := by decide
example : matchesCase rule_CC_402_dot_2_4
    { venue with allegedOutsideCommencingProvince := some false } = true := by decide

private def pretense : IdentityCase :=
  { fraudulent := true, pretendsToBeAnother := true, intents := [.advantageOther, .avoidArrest] }

example : matchesCase rule_CC_403_1_A pretense = true := by decide
example : matchesCase rule_CC_403_1_B pretense = false := by decide
example : matchesCase rule_CC_403_1_C { pretense with intents := [.disadvantageOther] } = true := by decide
example : matchesCase rule_CC_403_1_D pretense = true := by decide
example : matchesCase rule_CC_403_3_A { pretense with fraudulent := false } = false := by decide
example : matchesCase rule_CC_403_3_B
    { sale with fraudulent := true, usesInfoAsOwn := true, intents := [.propertyInterest] } = true := by decide

private def acknowledgment : IdentityCase :=
  { acknowledged := some .recognizance, inAnothersName := true,
    beforeOtherAuthorizedRecipient := true, lawfulAuthority := some false, lawfulExcuse := some false }

example : matchesCase rule_CC_405 acknowledgment = true := by decide
example : matchesCase rule_CC_405_A { acknowledgment with lawfulExcuse := some true } = false := by decide
example : matchesCase rule_CC_405_B { acknowledgment with lawfulAuthority := none } = false := by decide
"""

def render():
    if {"CC-" + k for k in GATES} != {r["id"] for r in DATA if r["conditions"]}:
        raise ValueError("identity gate coverage mismatch")
    for r in DATA:
        r["identityCond"] = GATES[r["id"][3:]]

    lines=[f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",f"-- Claim #{CLAIM}, statement hash {STATEMENT_HASH}.","-- Criminal Code Part X: ss. 402.1, 402.2, 403, 405; s. 404 repeal history.",*IMPORTS,"","set_option maxRecDepth 16384","",f"namespace CaLaw.Rules.{MODULE}","open CaLaw.Rules",""]
    for r in DATA:
        lines += [f"def {ident(r['id'])} : Rule :=",f"  {{ id := {lean_str(r['id'])},",f"    provision := {lean_str(r['provision'])},",f"    sectionLabel := {lean_str(r['section'])},",f"    kind := .{r['kind']},",f"    actor := {lean_str(r['actor'])},",f"    statement := {lean_str(r['statement'])},",f"    conditions := [{', '.join(map(lean_str,r['conditions']))}],",f"    overrides := [],",f"    quote := {lean_str(r['quote'])},",f"    amounts := [{', '.join(f'({lean_str(a)}, ⟨{n}, {d}⟩)' for a,n,d in r['amounts'])}],",f"    defLinks := [{', '.join(map(lean_str,r['defLinks']))}],",f"    identityCond := some .{r['identityCond']} }}",""]
    lines += [f"def definitionIds : List String := [{', '.join(DEFS.values())}]",f"def sectionLabels : List String := [{', '.join(map(lean_str,SCOPE))}]",f"def rules : List Rule := [{', '.join(ident(r['id']) for r in DATA)}]","","theorem ids_unique : idsUnique rules = true := by decide","theorem sections_exist : sectionsExist sectionLabels rules = true := by decide","theorem provisions_match_sections : provisionsMatchSections rules = true := by decide","theorem quotes_present : quotesPresent rules = true := by decide","theorem overrides_resolve : overridesResolve rules = true := by decide","theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",""]
    lines += [f"theorem golden_{ident(c['id'])} : (rules.map Rule.id).contains {lean_str(c['rules'][0])} = true := by decide" for c in GOLDEN]
    lines += [CHECKS,f"end CaLaw.Rules.{MODULE}",""]
    (ROOT/"CaLaw"/"Rules"/f"{MODULE}.lean").write_text("\n".join(lines))

def main():
    fail=[]
    for rel,want in SOURCE_SHA256.items():
        got=hashlib.sha256((SOURCE/rel).read_bytes()).hexdigest()
        if got!=want: fail.append(f"source digest mismatch {rel}: {got}")
    sources={}
    for lang,rel in (("en","eng/acts/C-46.xml"),("fr","fra/lois/C-46.xml")):
        root=ET.parse(SOURCE/rel).getroot(); parents={c:p for p in root.iter() for c in p}; sections={}
        for el in root.iter("Section"):
            lab=(el.findtext("Label") or "").strip()
            if lab in SCOPE: sections[lab]=el
        sources[lang]=(sections,parents)
    structures=[]
    for s in SCOPE:
        a=labels(sources['en'][0][s]); b=labels(sources['fr'][0][s]); structures.append((s,len(a),a==b))
        if a!=b: fail.append(f"French structural labels differ at {s}: {a} / {b}")
    def_ids=set(DEFS)
    for r in DATA:
        for lang,(secs,parents) in sources.items():
            section=secs.get(r['section'])
            if section is None: fail.append(f"{r['id']}: no {lang} section {r['section']}"); continue
            packet=packet_element(section,parents,r)
            if packet is None and r['provision']==r['section']: packet=section
            if packet is None: fail.append(f"{r['id']}: no {lang} provision {r['provision']}"); continue
            if lang=='en' and norm(r['quote']) not in norm(' '.join(packet.itertext())): fail.append(f"{r['id']}: quote missing from EN {r['provision']}")
        if set(r['defLinks'])-def_ids: fail.append(f"{r['id']}: unresolved definition links {set(r['defLinks'])-def_ids}")
    ids={r['id'] for r in DATA}
    if len(ids)!=len(DATA): fail.append("duplicate rule ids")
    if len(DATA)>60: fail.append("rule estimate exceeded sizing trigger")
    if len(GOLDEN)<3 or len({c['id'] for c in GOLDEN})!=len(GOLDEN): fail.append("need at least three unique golden cases")
    for c in GOLDEN:
        if not c['facts'] or not c['expected'] or set(c['rules'])-ids: fail.append(f"bad golden case {c['id']}")
    if {r['section'] for r in DATA} != set(SCOPE)-{'404'}: fail.append("rule sections do not cover live scope")
    if sources['en'][0]['404'].find('.//Repealed') is None or sources['fr'][0]['404'].find('.//Repealed') is None: fail.append("404 repeal marker missing")
    if fail:
        print("CHECK FAILURES:\n"+"\n".join("- "+x for x in fail)); sys.exit(1)
    render()
    (ROOT/"results"/f"{BLOCK}-rules.json").write_text(json.dumps(DATA,indent=1,ensure_ascii=False)+"\n")
    (ROOT/"results"/f"{BLOCK}-golden.json").write_text(json.dumps(GOLDEN,indent=2,ensure_ascii=False)+"\n")
    print(f"{BLOCK}: {len(DATA)} rules ({dict(sorted(Counter(r['kind'] for r in DATA).items()))}); 0 override edges; {sum(len(r['defLinks']) for r in DATA)} definition links across {len(DEFS)} defined terms; 0 formulas; {len(COMBOS)} combinations; {len(GOLDEN)} golden cases; {sum(len(r['conditions']) for r in DATA)} prose conditions")
    print("all bilingual provision, repeal, quote and section checks pass")
    print("mechanical French structure check (label sequence EN == FR): "+", ".join(f"s. {s} ({n} labels) {'match' if ok else 'DIFFER'}" for s,n,ok in structures))
    for rel,want in SOURCE_SHA256.items(): print(f"source sha256 {rel}: {want}")

if __name__ == '__main__': main()
