#!/usr/bin/env python3
"""Rules slice for cc-appeals-supreme-court, Criminal Code ss. 691-696.

Definition closure: Criminal Code s. 2 definitions of court of appeal,
the shared every one/person/owner cluster, organization, prosecutor,
provincial court judge, unfit to stand trial and mental disorder; Part XXI's
s. 673 court of appeal definition; and the reusable external Attorney
General definition. Named gaps include the Supreme Court of Canada Act
procedure, appellant/respondent and other procedural roles, the legal
standards for leave, dissent, acquittal and unfitness, and the case-law
content of disease of the mind. The shared s. 2 definition node for every
one/person/owner is represented by one rule because the official XML gives
the three terms one common definition element. No typed formulas occur.
Golden cases are recorded below.
"""
import html, json, os, re, sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE=os.path.join(ROOT,"src-data","cache.json")
XML_DIR=os.path.join(ROOT,"src-data","laws-lois-xml","eng","acts")
CHAPTER="C-46"; BLOCK="cc-appeals-supreme-court"
SLICE=os.path.join(ROOT,"CaLaw","Rules","CcAppealsSupremeCourt.lean")
EXPORT=os.path.join(ROOT,"results",f"{BLOCK}-rules.json")
NAMESPACE="CaLaw.Rules.CcAppealsSupremeCourt"
KINDS={"duty","prohibition","permission","power","definition","penalty","exemption","applicationGate","saving"}

def edge(kind,target,words,note):
 return {"kind":kind,"target":target,"targetEncoded":False,"words":words,"note":note}
def rule(rid,provision,section,kind,actor,statement,quote,conditions=(),def_links=(),overrides=()):
 return {"id":rid,"provision":provision,"section":section,"kind":kind,"actor":actor,"statement":statement,
         "conditions":list(conditions),"overrides":list(overrides),"quote":quote,"formula":None,"amounts":[],"defLinks":list(def_links)}

DATA=[
 rule("CC-2-COURT-OF-APPEAL","2","2","definition","the Act",
      "In the Criminal Code, court of appeal means, in all provinces, the Court of Appeal.",
      "court of appeal means, in all provinces, the Court of Appeal"),
 rule("CC-2-PERSON","2","2","definition","the Act",
      "In the Criminal Code, every one, person, owner and similar expressions include Her Majesty and an organization.",
      "every one , person and owner , and similar expressions, include Her Majesty and an organization",
      def_links=("CC-2-ORGANIZATION",)),
 rule("CC-2-ORGANIZATION","2","2","definition","the Act",
      "In the Criminal Code, organization means a listed public body or legal organization, or an association of persons formed for a common purpose, with an operational structure, that holds itself out publicly as an association.",
      "organization means (a) a public body, body corporate, society, company, firm, partnership, trade union or municipality, or (b) an association of persons that (i) is created for a common purpose, (ii) has an operational structure, and (iii) holds itself out to the public as an association of persons",
      def_links=("CC-2-PERSON",)),
 rule("CC-2-PROSECUTOR","2","2","definition","the Act",
      "In the Criminal Code, prosecutor means the Attorney General or, where the Attorney General does not intervene, the person who institutes proceedings under the Act, and includes counsel acting for either.",
      "prosecutor means the Attorney General or, where the Attorney General does not intervene, means the person who institutes proceedings to which this Act applies, and includes counsel acting on behalf of either of them",
      def_links=("CC-2-AG","CC-2-PERSON")),
 rule("CC-2-PROVINCIAL-COURT-JUDGE","2","2","definition","the Act",
      "In the Criminal Code, provincial court judge means a person appointed or authorized under provincial legislation, by any title, with the powers and authority of two or more justices of the peace, and includes that person's lawful deputy.",
      "provincial court judge means a person appointed or authorized to act by or pursuant to an Act of the legislature of a province, by whatever title that person may be designated, who has the power and authority of two or more justices of the peace and includes the lawful deputy of that person",
      def_links=("CC-2-PERSON",)),
 rule("CC-2-MENTAL-DISORDER","2","2","definition","the Act",
      "In the Criminal Code, mental disorder means a disease of the mind.",
      "mental disorder means a disease of the mind"),
 rule("CC-2-UNFIT-TO-STAND-TRIAL","2","2","definition","the Act",
      "In the Criminal Code, unfit to stand trial means unable because of mental disorder to conduct a defence before verdict or instruct counsel to do so, and in particular unable to understand the proceedings' nature or object, understand their possible consequences, or communicate with counsel.",
      "unfit to stand trial means unable on account of mental disorder to conduct a defence at any stage of the proceedings before a verdict is rendered or to instruct counsel to do so, and, in particular, unable on account of mental disorder to (a) understand the nature or object of the proceedings, (b) understand the possible consequences of the proceedings, or (c) communicate with counsel",
      def_links=("CC-2-MENTAL-DISORDER",)),
 rule("CC-673-1-A","673","673","definition","the Act",
      "For Part XXI, court of appeal means the court of appeal defined in section 2 for the province or territory where the person was tried by indictment.",
      "court of appeal means the court of appeal, as defined by the definition court of appeal in section 2, for the province or territory in which the trial of a person by indictment is held",
      def_links=("CC-2-COURT-OF-APPEAL","CC-2-PERSON")),
 rule("CC-691-1-A","691(1)(a)","691","permission","a person whose indictable-offence conviction is affirmed by a court of appeal",
      "The person may appeal to the Supreme Court of Canada on a question of law on which a court of appeal judge dissents.",
      "on any question of law on which a judge of the court of appeal dissents",conditions=("The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal.",),def_links=("CC-673-1-A","CC-2-PERSON")),
 rule("CC-691-1-B","691(1)(b)","691","permission","a person whose indictable-offence conviction is affirmed by a court of appeal",
      "The person may appeal to the Supreme Court of Canada on a question of law if that Court grants leave.",
      "on any question of law, if leave to appeal is granted by the Supreme Court of Canada",conditions=("The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave.",),def_links=("CC-673-1-A","CC-2-PERSON")),
 rule("CC-691-2-A","691(2)(a)","691","permission","a person acquitted of an indictable offence whose acquittal is set aside",
      "The person may appeal to the Supreme Court of Canada on a question of law on which a court of appeal judge dissents.",
      "on any question of law on which a judge of the court of appeal dissents",conditions=("The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder, and the court of appeal set it aside.",),def_links=("CC-673-1-A","CC-2-PERSON","CC-2-MENTAL-DISORDER")),
 rule("CC-691-2-B","691(2)(b)","691","permission","a person acquitted of an indictable offence whose acquittal is set aside",
      "The person may appeal to the Supreme Court of Canada on a question of law if the Court of Appeal enters a verdict of guilty against the person.",
      "on any question of law, if the Court of Appeal enters a verdict of guilty against the person",conditions=("The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder, and the court of appeal set it aside by entering a verdict of guilty against the person.",),def_links=("CC-673-1-A","CC-2-PERSON","CC-2-MENTAL-DISORDER")),
 rule("CC-691-2-C","691(2)(c)","691","permission","a person acquitted of an indictable offence whose acquittal is set aside",
      "The person may appeal to the Supreme Court of Canada on a question of law if that Court grants leave.",
      "on any question of law, if leave to appeal is granted by the Supreme Court of Canada",conditions=("The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder and was set aside by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave.",),def_links=("CC-673-1-A","CC-2-PERSON","CC-2-MENTAL-DISORDER")),
 rule("CC-692-1","692(1)","692","permission","a person found not criminally responsible on account of mental disorder",
      "The person may appeal to the Supreme Court of Canada if the court of appeal affirms that verdict on that ground or enters a verdict of guilty under subparagraph 686(4)(b)(ii).",
      "may appeal to the Supreme Court of Canada",conditions=("The person was found not criminally responsible on account of mental disorder; the court of appeal affirms that verdict on that ground or enters a verdict of guilty under subparagraph 686(4)(b)(ii).",),def_links=("CC-673-1-A","CC-2-PERSON","CC-2-MENTAL-DISORDER")),
 rule("CC-692-2","692(2)","692","permission","a person found unfit to stand trial",
      "The person may appeal to the Supreme Court of Canada if the court of appeal affirms the verdict that the person is unfit to stand trial.",
      "may appeal to the Supreme Court of Canada",conditions=("The person was found unfit to stand trial and the court of appeal affirmed that verdict.",),def_links=("CC-673-1-A","CC-2-PERSON","CC-2-UNFIT-TO-STAND-TRIAL")),
 rule("CC-692-3-A","692(3)(a)","692","permission","a person appealing under subsection 692(1) or (2)",
      "The appeal may raise a question of law on which a court of appeal judge dissents.",
      "on any question of law on which a judge of the court of appeal dissents",conditions=("The appeal is under subsection 692(1) or (2).",),def_links=("CC-673-1-A","CC-2-PERSON")),
 rule("CC-692-3-B","692(3)(b)","692","permission","a person appealing under subsection 692(1) or (2)",
      "The appeal may raise a question of law if the Supreme Court of Canada grants leave.",
      "on any question of law, if leave to appeal is granted by the Supreme Court of Canada",conditions=("The appeal is under subsection 692(1) or (2); the ground raises a question of law; the Supreme Court of Canada grants leave.",),def_links=("CC-673-1-A","CC-2-PERSON")),
 rule("CC-693-1-A","693(1)(a)","693","permission","the Attorney General",
      "The Attorney General may appeal to the Supreme Court of Canada on a question of law on which a court of appeal judge dissents, where the court of appeal sets aside a conviction on a qualifying appeal or dismisses a qualifying appeal by the accused.",
      "on any question of law on which a judge of the court of appeal dissents",conditions=("A court of appeal judgment sets aside a conviction on an appeal under section 675, or dismisses an appeal under paragraph 676(1)(a), (b) or (c) or subsection 676(3).",),def_links=("CC-2-AG","CC-673-1-A","CC-2-PERSON")),
 rule("CC-693-1-B","693(1)(b)","693","permission","the Attorney General",
      "The Attorney General may appeal to the Supreme Court of Canada on a question of law if that Court grants leave, where the court of appeal sets aside a conviction on a qualifying appeal or dismisses a qualifying appeal by the accused.",
      "on any question of law, if leave to appeal is granted by the Supreme Court of Canada",conditions=("A court of appeal judgment sets aside a conviction on an appeal under section 675, or dismisses an appeal under paragraph 676(1)(a), (b) or (c) or subsection 676(3); the ground raises a question of law; the Supreme Court of Canada grants leave.",),def_links=("CC-2-AG","CC-673-1-A","CC-2-PERSON")),
 rule("CC-693-2","693(2)","693","power","the Supreme Court of Canada",
      "When it grants leave under paragraph 693(1)(b), the Supreme Court of Canada may impose terms it considers appropriate.",
      "the Supreme Court of Canada may impose such terms as it sees fit",conditions=("Leave to appeal was granted under paragraph 693(1)(b).",)),
 rule("CC-694","694","694","applicationGate","an appellant seeking an appeal to the Supreme Court of Canada",
      "An appeal lies only if the appellant serves written notice of appeal on the respondent in accordance with the Supreme Court Act. The incorporated Act's procedure is outside this slice.",
      "No appeal lies to the Supreme Court of Canada unless notice of appeal in writing is served by the appellant on the respondent in accordance with the Supreme Court Act",conditions=("The appellant serves written notice of appeal on the respondent in accordance with the Supreme Court Act.",)),
 rule("CC-694.1-1","694.1(1)","694.1","power","the Supreme Court of Canada or a judge of that Court",
      "The Supreme Court of Canada or a judge of that Court may, at any time, assign counsel to act on behalf of an accused who is a party to an appeal to the Court or to proceedings preliminary or incidental to an appeal to the Court, where, in the opinion of the Court or judge, it appears desirable in the interests of justice that the accused should have legal assistance and where it appears that the accused has not sufficient means to obtain that assistance.",
      "The Supreme Court of Canada or a judge thereof may, at any time, assign counsel to act on behalf of an accused who is a party to an appeal to the Court or to proceedings preliminary or incidental to an appeal to the Court where, in the opinion of the Court or judge, it appears desirable in the interests of justice that the accused should have legal assistance and where it appears that the accused has not sufficient means to obtain that assistance.",
      conditions=("The accused is a party to an appeal to the Supreme Court of Canada or to proceedings preliminary or incidental to an appeal to the Court.","In the opinion of the Court or judge, it appears desirable in the interests of justice that the accused should have legal assistance.","It appears that the accused has not sufficient means to obtain that assistance."),def_links=("CC-2-PERSON",)),
 rule("CC-694.1-2","694.1(2)","694.1","duty","the Attorney General who is the appellant or respondent, as the case may be, in the appeal",
      "Where counsel is assigned under subsection 694.1(1) and legal aid is not granted to the accused under a provincial legal aid program, the fees and disbursements of counsel shall be paid by the Attorney General who is the appellant or respondent, as the case may be, in the appeal.",
      "Where counsel is assigned pursuant to subsection (1) and legal aid is not granted to the accused pursuant to a provincial legal aid program, the fees and disbursements of counsel shall be paid by the Attorney General who is the appellant or respondent, as the case may be, in the appeal.",
      conditions=("Counsel is assigned pursuant to subsection 694.1(1).","Legal aid is not granted to the accused pursuant to a provincial legal aid program."),def_links=("CC-2-AG","CC-2-PERSON")),
 rule("CC-694.1-3","694.1(3)","694.1","power","the Registrar of the Supreme Court of Canada",
      "Where subsection 694.1(2) applies and counsel and the Attorney General cannot agree on the fees or disbursements of counsel, the Attorney General or the counsel may apply to the Registrar of the Supreme Court of Canada, and the Registrar may tax the disputed fees and disbursements.",
      "Where subsection (2) applies and counsel and the Attorney General cannot agree on fees or disbursements of counsel, the Attorney General or the counsel may apply to the Registrar of the Supreme Court of Canada, and the Registrar may tax the disputed fees and disbursements.",
      conditions=("Subsection 694.1(2) applies.","Counsel and the Attorney General cannot agree on the fees or disbursements of counsel.","The Attorney General or the counsel applies to the Registrar of the Supreme Court of Canada."),def_links=("CC-2-AG",)),
 rule("CC-694.2-1","694.2(1)","694.2","permission","an appellant who is in custody",
      "Subject to subsection 694.2(2), an appellant who is in custody and who desires to be present at the hearing of the appeal before the Supreme Court of Canada is entitled to be present at it.",
      "Subject to subsection (2), an appellant who is in custody and who desires to be present at the hearing of the appeal before the Supreme Court of Canada is entitled to be present at it.",
      conditions=("The appellant is in custody.","The appellant desires to be present at the hearing of the appeal before the Supreme Court of Canada."),def_links=("CC-2-PERSON",),
      overrides=(edge("subjectTo","694.2(2)","Subject to subsection (2)","Subsection 694.2(1) expressly yields to the limits in subsection 694.2(2) on an in-custody appellant who is represented by counsel."),)),
 rule("CC-694.2-2","694.2(2)","694.2","exemption","an appellant who is in custody and who is represented by counsel",
      "An appellant who is in custody and who is represented by counsel is not entitled to be present before the Supreme Court of Canada on an application for leave to appeal, on any proceedings that are preliminary or incidental to an appeal, or at the hearing of the appeal, unless rules of court provide that entitlement or the Supreme Court of Canada or a judge of that Court gives the appellant leave to be present.",
      "An appellant who is in custody and who is represented by counsel is not entitled to be present before the Supreme Court of Canada (a) on an application for leave to appeal, (b) on any proceedings that are preliminary or incidental to an appeal, or (c) at the hearing of the appeal, unless rules of court provide that entitlement or the Supreme Court of Canada or a judge thereof gives the appellant leave to be present.",
      conditions=("The appellant is in custody and is represented by counsel.","The proceeding is an application for leave to appeal, proceedings preliminary or incidental to an appeal, or the hearing of the appeal.","Rules of court do not provide that entitlement.","The Supreme Court of Canada or a judge of that Court has not given the appellant leave to be present."),def_links=("CC-2-PERSON",),
      overrides=(edge("exception","694.2(1)","is not entitled to be present","Cuts back the subsection 694.2(1) entitlement for an in-custody appellant who is represented by counsel, unless rules of court provide that entitlement or the Court or a judge gives leave to be present."),)),
 rule("CC-695-1","695(1)","695","power","the Supreme Court of Canada",
      "On an appeal under Part XXI, the Supreme Court of Canada may make any order that the court of appeal might have made and any rule or order necessary to give effect to its judgment.",
      "may, on an appeal under this Part, make any order that the court of appeal might have made and may make any rule or order that is necessary to give effect to its judgment",def_links=("CC-673-1-A","CC-2-PERSON")),
 rule("CC-695-2","695(2)","695","permission","an accused facing a new trial ordered by the Supreme Court of Canada",
      "Subject to subsection 695(3), the accused may elect a trial before a judge without a jury or a provincial court judge, with the prosecutor's consent, where the new trial is to be before a judge and jury; the election is treated as a re-election within subsection 561(5), and subsections 561(5) to (7) apply with required modifications.",
      "Subject to subsection (3), if a new trial ordered by the Supreme Court of Canada is to be held before a court composed of a judge and jury, the accused may, with the consent of the prosecutor, elect to have the trial heard before a judge without a jury or a provincial court judge. The election is deemed to be a re-election within the meaning of subsection 561(5) and subsections 561(5) to (7) apply to it with any modifications that the circumstances require",conditions=("The Supreme Court of Canada ordered a new trial before a court composed of a judge and jury; the trial is not governed by the Nunavut rule in subsection 695(3); the prosecutor consents.",),
      def_links=("CC-673-1-A","CC-2-PROSECUTOR","CC-2-PROVINCIAL-COURT-JUDGE"),
      overrides=(edge("subjectTo","695(3)","Subject to subsection (3)","Subsection 695(2) expressly yields to the Nunavut-specific election rule in subsection (3)."),
                 edge("deeming","the election is a re-election within subsection 561(5)","The election is deemed to be a re-election within the meaning of subsection 561(5)","The provision directs this election to be treated as a re-election within subsection 561(5)."),)),
 rule("CC-695-3","695(3)","695","permission","an accused facing a new trial in Nunavut ordered by the Supreme Court of Canada",
      "The accused may elect a trial before a judge without a jury, with the prosecutor's consent, where the new trial in Nunavut is to be before a judge and jury; the election is treated as a re-election within subsection 561.1(6), and subsections 561.1(6) to (9) apply with required modifications.",
      "If a new trial ordered by the Supreme Court of Canada is to be held before a court composed of a judge and jury in Nunavut, the accused may, with the consent of the prosecutor, elect to have the trial heard before a judge without a jury. The election is deemed to be a re-election within the meaning of subsection 561.1(6) and subsections 561.1(6) to (9) apply to it with any modifications that the circumstances require",conditions=("The Supreme Court of Canada ordered a new trial in Nunavut before a court composed of a judge and jury; the prosecutor consents.",),def_links=("CC-2-PROSECUTOR",),
      overrides=(edge("deeming","the election is a re-election within subsection 561.1(6)","The election is deemed to be a re-election within the meaning of subsection 561.1(6)","The provision directs the election to be treated as a re-election within subsection 561.1(6) and applies the referenced subsections with modifications."),)),
 rule("CC-696","696","696","permission","the Attorney General of Canada",
      "In proceedings instituted at the instance of and conducted by or for the Government of Canada, the Attorney General of Canada has the same rights of appeal under Part XXI as a provincial Attorney General.",
      "has the same rights of appeal in proceedings instituted at the instance of the Government of Canada and conducted by or on behalf of that Government as the Attorney General of a province has under this Part",conditions=("Proceedings are instituted at the instance of the Government of Canada and conducted by or on behalf of that Government.",),def_links=("CC-2-AG","CC-673-1-A")),
]
COMBOS=[("combo_nunavut_election_overrides_general_election","CC-695-2","695(3)","subjectTo")]
GOLDEN=[
 ("golden_conviction_appeal_routes", '(rule_CC_691_1_A.kind == .permission && rule_CC_691_1_B.kind == .permission && rule_CC_691_1_A.conditions == ["The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal."] && rule_CC_691_1_B.conditions == ["The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave."]) = true'),
 ("golden_ncr_appeal_ground_gate", '(rule_CC_692_3_A.statement == "The appeal may raise a question of law on which a court of appeal judge dissents." && rule_CC_692_3_B.conditions == ["The appeal is under subsection 692(1) or (2); the ground raises a question of law; the Supreme Court of Canada grants leave."]) = true'),
 ("golden_appeal_notice_and_federal_rights", '(rule_CC_694.kind == .applicationGate && rule_CC_696.statement == "In proceedings instituted at the instance of and conducted by or for the Government of Canada, the Attorney General of Canada has the same rights of appeal under Part XXI as a provincial Attorney General.") = true'),
]
def strip_tags(s): return re.sub(r"\s+"," ",html.unescape(re.sub(r"<[^>]+>"," ",s))).strip()
def section_texts(path):
 xml=open(path,encoding="utf-8-sig").read(); out={}
 for m in re.finditer(r"<Section [^>]*>(.*?)</Section>",xml,re.S):
  body=m.group(1); lm=re.search(r"<Label>([^<]+)</Label>",body)
  if lm: out.setdefault(lm.group(1).strip(),strip_tags(body))
 return out
def lean_str(s): return '"'+s.replace('\\','\\\\').replace('"','\\"')+'"'
def lean_name(rid): return 'rule_'+rid.replace('-','_').replace('.','_')
def render(rules,labels,defs):
 L=["-- Generated by tools/rules_cc-appeals-supreme-court.py. Do not edit by hand.","-- Criminal Code (C-46), Part XXI ss. 691-696.","import CaLaw.Rules","import CaLaw.Rules.FoundationsGeneral","","set_option maxRecDepth 16384","set_option maxHeartbeats 0","",f"namespace {NAMESPACE}","","open CaLaw.Rules","",f"def sectionLabels : List String := [{', '.join(map(lean_str,labels))}]","",f"def definitionIds : List String := [{', '.join(map(lean_str,defs))}] ++ [CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG.id]",""]
 names=[]
 for r in rules:
  n=lean_name(r['id']); names.append(n)
  L += [f"def {n} : Rule :=",f"  {{ id := {lean_str(r['id'])},",f"    provision := {lean_str(r['provision'])},",f"    sectionLabel := {lean_str(r['section'])},",f"    kind := .{r['kind']},",f"    actor := {lean_str(r['actor'])},",f"    statement := {lean_str(r['statement'])},","    conditions := ["+', '.join(map(lean_str,r['conditions']))+"],","    overrides := ["+', '.join("{ kind := ."+e['kind']+", target := "+lean_str(e['target'])+", targetEncoded := "+str(e['targetEncoded']).lower()+", words := "+lean_str(e['words'])+", note := "+lean_str(e['note'])+" }" for e in r['overrides'])+"],",f"    quote := {lean_str(r['quote'])},","    formula := none,","    amounts := [],","    defLinks := ["+', '.join(map(lean_str,r['defLinks']))+"] }",""]
 L += [f"def rules : List Rule := [{', '.join(names)}]","","theorem ids_unique : idsUnique rules = true := by decide","theorem sections_exist : sectionsExist sectionLabels rules = true := by decide","theorem provisions_match_sections : provisionsMatchSections rules = true := by decide","theorem quotes_present : quotesPresent rules = true := by decide","theorem overrides_resolve : overridesResolve rules = true := by decide","theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",""]
 for name,rid,target,kind in COMBOS: L += [f"theorem {name} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide",""]
 for name,stmt in GOLDEN: L += [f"theorem {name} : {stmt} := by decide",""]
 L += [f"end {NAMESPACE}",""]; os.makedirs(os.path.dirname(SLICE),exist_ok=True); open(SLICE,'w',encoding='utf-8').write('\n'.join(L))
def main():
 cache=json.load(open(CACHE,encoding='utf-8')); inst={x['chapter']:x for x in cache['en-acts']}[CHAPTER]; labels=[s['label'] for s in inst['sections'] if s['ctx']=='body']; texts=section_texts(os.path.join(XML_DIR,inst['file']))
 failures=[]; ids=[r['id'] for r in DATA]
 if len(ids)!=len(set(ids)): failures.append('duplicate rule ids')
 provisions={r['provision'] for r in DATA}
 for r in DATA:
  if r['kind'] not in KINDS: failures.append(f"{r['id']}: bad kind")
  if r['section'] not in labels: failures.append(f"{r['id']}: missing structural section {r['section']}")
  if r['provision']!=r['section'] and not r['provision'].startswith(r['section']+'('): failures.append(f"{r['id']}: provision/section mismatch")
  if r['quote'] not in texts.get(r['section'],''): failures.append(f"{r['id']}: quote not found in section {r['section']}")
  for e in r['overrides']:
   if e['kind'] not in {'subjectTo','notwithstanding','forGreaterCertainty','exception','deeming'}: failures.append(f"{r['id']}: invalid override kind {e['kind']}")
   if e['words'] not in texts.get(r['section'],''): failures.append(f"{r['id']}: override words missing from section {r['section']}")
   e['targetEncoded']=e['kind']!='deeming' and e['target'] in provisions
  if any(x not in {'CC-2-AG','CC-2-COURT-OF-APPEAL','CC-673-1-A','CC-2-PERSON','CC-2-ORGANIZATION','CC-2-PROSECUTOR','CC-2-PROVINCIAL-COURT-JUDGE','CC-2-UNFIT-TO-STAND-TRIAL','CC-2-MENTAL-DISORDER'} for x in r['defLinks']): failures.append(f"{r['id']}: unresolved defLink")
 if len(DATA)>60: failures.append('sizing estimate exceeded rule trigger')
 if failures: print('CHECK FAILURES:\n'+'\n'.join(' - '+x for x in failures)); sys.exit(1)
 render(DATA,sorted(set(labels+ ["2","673"]),key=lambda x: (int(re.match(r"\d+",x).group()), x)),["CC-2-COURT-OF-APPEAL","CC-2-PERSON","CC-2-ORGANIZATION","CC-2-PROSECUTOR","CC-2-PROVINCIAL-COURT-JUDGE","CC-2-UNFIT-TO-STAND-TRIAL","CC-2-MENTAL-DISORDER","CC-673-1-A"])
 with open(EXPORT,'w',encoding='utf-8') as f: json.dump(DATA,f,indent=1,ensure_ascii=False); f.write('\n')
 edges=[e for r in DATA for e in r['overrides']]
 print(f"{BLOCK}: {len(DATA)} rules ({sum(r['kind']=='definition' for r in DATA)} definitions), {len(edges)} override edges ({sum(e['targetEncoded'] for e in edges)} resolved inside the block, {sum(not e['targetEncoded'] for e in edges)} marked unencoded), {sum(len(r['defLinks']) for r in DATA)} defLinks, {len(COMBOS)} combination theorems, {len(GOLDEN)} golden cases")
 print('all quote, override-words and section checks pass')
if __name__=='__main__': main()
