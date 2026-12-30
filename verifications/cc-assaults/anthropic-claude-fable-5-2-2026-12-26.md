# cc-assaults: second reading, Anthropic Claude Fable 5.2, 2026-12-26

An independent run over all 40 rules of the block, eight fields each, with every rule read against both the English and the French text. It judges only. No rule, generated file or earlier run's file is changed.

## Run

| | |
|---|---|
| Block | cc-assaults (Uttering threats and assault, Criminal Code ss. 264.1 to 270.1) |
| Layer | second-reading |
| Why that layer | The registry entry on main does not record the drafter's model family, so docs/judge-prompt.md step 5 applies. |
| Model family and version | Anthropic Claude Fable 5.2 (claude-fable-5-2), run in Claude Code |
| Same family as the drafter? | Not recorded. The registry does not name the drafter's family. |
| Date | 2026-12-26 |
| Source | Justice Canada laws-lois-xml commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code EN `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, FR `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679` (SHA-256 of the files as stored in git); lims:pit-date 2026-07-18, lims:current-date 2026-07-21 |
| Statement hash | stmt-fc509f1b (from the block's registry notes) |
| Repository commit | `cf2b4ce251fa9190bb8df7034e15755ec8bf11ff` |
| Raw verdicts | `verifications/cc-assaults/anthropic-claude-fable-5-2-2026-12-26.json` |
| Packet | `verifications/cc-assaults/anthropic-claude-fable-5-2-2026-12-26-packet.json` |

The two source digests equal the ones the block's earlier runs record, so the text judged is the text the block was written against.

## Result

320 fields: 303 ok, 2 wrong, 4 missing, 11 contestable.

| Rule | Field | Verdict | Finding |
|---|---|---|---|
| CC-2-COMP | defLinks | missing | The definition is built on 'victim', itself defined in s. 2, and the encoded definition CC-2-VICTIM (cc-foundations-general, already linked by CC-269.01-1 in this block) is not linked here. Error pattern 18. |
| CC-2-PO | statement | contestable | Two points. (1) The statement calls the list inclusive on the English 'includes' alone; the French definition is a bare enumeration with no inclusive word, although the French definition of public officer in the same section has one ('S’entend notamment'). The difference is not recorded (error pattern 65). (2) 'authorized customs, excise and immigration officers' leaves out the non-officer class in paragraph (d), which only the quote carries (error pattern 30). |
| CC-265-1 | kind | contestable | Subsection 265(1) says when a person 'commits an assault'; it states no offence and no liability, which s. 266 does. On that reading it fixes the meaning of 'assault' and is a definition. The block carries it as a prohibition, in line with its other conduct clauses. See the escalation. |
| CC-265-1 | statement | contestable | The three modes are stated from the English text. Mode (c) in English is 'accosts or impedes'; the French is 'aborde ou importune', which is to bother or pester, not to obstruct. The difference is not recorded, although the block records smaller French differences elsewhere (CC-2-BH). Error pattern 65. |
| CC-265-1 | defLinks | missing | Mode (a) turns on 'without the consent of another person'. Two definition rules in this block say when consent is absent for s. 265 (CC-265-3 and CC-268-4) and neither is linked; CC-2-WPN for mode (c) is present. Error pattern 18 (a deeming that the rule consumes is not linked). |
| CC-268-1 | statement | contestable | The first sentence restates the text. The second says 'wounds' and 'maims' carry their ordinary meaning outside the s. 268(3) extension; s. 268.1(1), encoded in this block as CC-268.1-1 with an edge to this provision, also speaks to those words and is not mentioned. |
| CC-268-1 | defLinks | missing | The rule uses 'wounds' and 'maims'. Two definition rules in this block fix the reach of those words for s. 268(1) (CC-268-3 and CC-268.1-1) and neither is linked; the statement says no statutory definition is encoded. Error pattern 18. |
| CC-268-4 | overrides | contestable | Both edges are kind exception, but the quoted words are scope words and a bar on consent; nothing in s. 268(1) or s. 265 is excepted. The parallel bar in s. 265(3) is carried in this block as a deeming edge on the subject matter (CC-265-3). See the escalation on CC-269.1-3. |
| CC-269.1-3 | overrides | contestable | The edge is kind exception aimed at s. 269.1(1), but subsection (3) excepts nothing from the offence: it closes defences to it. What is displaced is the defence, which the target does not name. The quoted words also stop before the second barred defence. See the escalation. |
| CC-269.1-4 | actor | contestable | The text reaches 'any proceedings over which Parliament has jurisdiction', which are not confined to courts; the actor field names a court only (error pattern 114). |
| CC-269.1-4 | statement | contestable | The statement gives the English exception only. English admits the statement 'as evidence that the statement was so obtained'; French admits it 'à titre de preuve de cette infraction', that is, as evidence of the offence. The difference is not recorded (error pattern 65). See the escalation. |
| CC-270.02 | statement | contestable | The statement names the offence 'the aggravated assault of a peace officer'. That name comes from the marginal note, which is not enacted text; the enacted text reaches every assault referred to in s. 270, which includes assaults on public officers, on persons aiding them and on the persons described in s. 270(1)(b) and (c). Error pattern 10. |
| CC-270.02 | defLinks | wrong | CC-2-PO is a surplus link: 'peace officer' does not appear in the enacted text of s. 270.02, only in its marginal note. If the cross-reference to s. 270 justified the link, CC-2-PUBO would be owed as well, and CC-270.01-1, which has the same cross-reference, carries neither. Error pattern 20. |
| CC-270.02-P | defLinks | wrong | CC-2-PO is a surplus link, for the reason given on CC-270.02: 'peace officer' is in the marginal note only. Error pattern 20. |
| CC-270.03 | actor | contestable | The text names no court. Its subject is the sentence, and the person bears it; a penalty rule that names the sentencing court as actor is the shape error pattern 48 describes. If the norm is the court's, the kind would be a duty. |
| CC-270.03 | statement | contestable | The statement gives the English test only. English: another offence 'arising out of the same event or series of events'. French: 'une autre infraction basée sur les mêmes faits' (based on the same facts), with no counterpart to 'series of events'. The difference is not recorded (error pattern 65). See the escalation. |
| CC-270.03 | conditions | missing | The field is empty and the actor field carries none of the triggers: the offence must be one under s. 270(1), s. 270.01(1) or s. 270.02; it must have been committed against a law enforcement officer as defined in s. 445.01(4); and there must be another punishment for an offence arising out of the same event or series of events. Error patterns 33 and 35. |

By field: kind 1 contestable; actor 2 contestable; statement 6 contestable; conditions 1 missing; overrides 2 contestable; defLinks 2 wrong, 3 missing.

Every wrong, missing and contestable verdict is anchored to quoted text. All 221 anchors in the verdict file were checked by script to be verbatim in the packet.

## Bilingual pass

29 rules agree, 7 differ in wording with a shared meaning, 4 differ and are escalated.

| Rule | Result | Note |
|---|---|---|
| CC-2-BH | diverge-shared-meaning | English has 'hurt or injury' and 'health or comfort'; French has one noun, 'Blessure', and 'à la santé ou au bien-être'. Both describe a non-trivial, non-transient injury to a person; the statement records the French wording. |
| CC-2-PO | diverge-escalate | English 'includes' marks an open list; the French text lists paragraphs a) to g) with no inclusive word. Paragraph (d) is also built differently (English: an officer within the meaning of the Acts, or a person having such an officer's powers; French: any official or person having the powers of an officer under those Acts), with the same reach. |
| CC-265-1 | diverge-escalate | The chapeau differs in form only (English 'commits an assault'; French 'Commet des voies de fait, ou se livre à une attaque ou une agression'). Mode (c) differs in substance: 'impedes' against 'importune'. |
| CC-269.01-1 | diverge-shared-meaning | English puts both the status and the duty at the time of the offence ('was, at the time of the commission of the offence, a public transit employee engaged in the performance of his or her duty'). French puts the status in the present ('est un employé') and the duty at the time of the offence ('qui exerçait ses fonctions au moment de la perpétration de l’infraction'). Both require the victim to have been on duty as a transit employee when the offence was committed. |
| CC-269.01-EMPLOYEE | diverge-shared-meaning | English has two limbs (works for, or is contracted to work for); French has one limb that includes contract workers. English says 'individual'; French says 'Personne'. Same reach; the statement records the first difference. |
| CC-269.1-1 | diverge-shared-meaning | English: 'at the instigation of or with the consent or acquiescence of an official'. French: 'avec le consentement exprès ou tacite d’un fonctionnaire ou à sa demande' (express or tacit consent, or at the official's request). An official who instigates at least tacitly consents, so the two reach the same persons. |
| CC-269.1-TORTURE | diverge-shared-meaning | French limb b) reads 'pour tout autre motif fondé sur quelque forme de discrimination que ce soit' (any other reason), where English has 'for any reason based on discrimination of any kind'. French speaks of 'actes' in the exclusion where English has 'act or omission', but French defines torture as an 'Acte, commis par action ou omission'. Same reach. |
| CC-269.1-3 | diverge-shared-meaning | English ends the list with 'any other public emergency'; French with 'toute autre situation d’urgence', without 'public'. The list is illustrative in both ('including' / 'notamment'), so the reach is the same. |
| CC-269.1-4 | diverge-escalate | The two versions state the exception differently. |
| CC-270-1 | diverge-shared-meaning | In limb (c)(ii) English has 'taken under lawful process, distress or seizure'; French has 'saisie ou prise en vertu d’un acte judiciaire', with no word for 'lawful'. A thing taken under a judicial act is lawfully taken, so the reach is the same. |
| CC-270.03 | diverge-escalate | English 'the same event or series of events' against French 'les mêmes faits'. |

## Escalations

1. **CC-2-PO.** Is the s. 2 list of peace officers open or closed?
   - Reading A: Open: the English text says 'peace officer includes'.
   - Reading B: Closed: the French text gives the list 'a) Tout maire, président de conseil de comté, préfet, shérif, shérif adjoint, officier du shérif et juge de paix;' through g) with no inclusive word, while the French definition of public officer in the same section says 'fonctionnaire public S’entend notamment :'.
   - What turns on it: Whether a person outside paragraphs (a) to (g) can be a peace officer for ss. 269.1(2), 270, 270.01, 270.02 and 270.1.
2. **CC-265-1.** Does mode (c) reach armed conduct that bothers a person without obstructing them, or obstructs without bothering?
   - Reading A: English: 'he accosts or impedes another person or begs' (to impede is to obstruct).
   - Reading B: French: 'aborde ou importune une autre personne ou mendie' (importuner is to bother or pester).
   - What turns on it: The reach of assault under s. 265(1)(c), and of every provision that builds on assault.
3. **CC-265-1.** Is s. 265(1) a definition of 'assault' or a prohibition?
   - Reading A: Prohibition: it is the conduct clause of the offence, like 'Every one commits an offence who' in s. 264.1(1), and the block treats conduct clauses that way.
   - Reading B: Definition: 'A person commits an assault when' fixes what an assault is, 's. 265(2)' applies it 'to all forms of assault', and the offence and liability come from 'Every one who commits an assault is guilty of' in s. 266.
   - What turns on it: Only a definition rule can be the target of a definition link. As a prohibition, CC-265-1 cannot be linked from the rules that use 'assault' (CC-266, CC-267, CC-268-1, CC-270-1, CC-270.01-1), so the block's central term has no definition link.
4. **CC-269.1-3.** How should a bar on a defence or on consent be carried in the override graph?
   - Reading A: As an exception edge on the barring provision aimed at the offence provision, which the edge notes on CC-269.1-3 and CC-268-4 call the pilot convention ('It is no defence to a charge under this section'; 'For the purposes of this section and section 265, no consent').
   - Reading B: Not as an exception to the offence: the words displace a defence or a consent, and widen liability under the offence provision. docs/rule-shape.md gives exception for 'except' and 'does not apply' words; the block's own CC-265-3 carries the parallel consent bar ('no consent is obtained where the complainant submits or does not resist by reason of') as a deeming edge on the subject matter, marked unencoded.
   - What turns on it: A reader combining edges would take ss. 269.1(3) and 268(4) to narrow ss. 269.1(1), 268(1) and 265, when they do the opposite; and two parallel consent bars in one block are carried two different ways.
5. **CC-269.1-4.** For what purpose may a statement obtained by torture be admitted?
   - Reading A: English: only 'as evidence that the statement was so obtained'.
   - Reading B: French: 'à titre de preuve de cette infraction', as evidence of the s. 269.1 offence.
   - What turns on it: Whether the statement may be used to prove elements of the offence other than the fact that the statement was obtained by it.
6. **CC-270.03.** Which other sentences must the s. 270.03 sentence follow?
   - Reading A: English: any other punishment 'for an offence arising out of the same event or series of events'.
   - Reading B: French: any other sentence for 'une autre infraction basée sur les mêmes faits', an offence based on the same facts.
   - What turns on it: Whether an offence that belongs to the same series of events but rests on different facts triggers consecutive service.

## Gap calls

- **CC-2-PO.** The s. 2 definition of 'prison', used in paragraph (b) ('permanent employee of a prison other than a penitentiary'). A rule CC-2-PRISON exists in cc-dangerous-offenders, which this block does not depend on. Where it lives: Criminal Code s. 2, 'prison'. Limits: defLinks.
- **CC-2-PO.** The external Acts that fix who is designated, authorized or appointed (Corrections and Conditional Release Act, Integrated Cross-border Law Enforcement Operations Act, Customs Act, Excise Act, Excise Act, 2001, Immigration and Refugee Protection Act, Fisheries Act, Coastal Fisheries Protection Act, Aeronautics Act, National Defence Act). The block names these as a gap. Where it lives: the Acts named in paragraphs (b) to (g). Limits: statement, defLinks.
- **CC-264.1-1.** The content of the mental element ('knowingly'), which the statement names as a case-law gap. Where it lives: case law, not in the packet. Limits: statement, conditions.
- **CC-268-1.** The ordinary meaning of 'wounds', 'maims' and 'disfigures', and the mental element, which rest on case law. Where it lives: case law, not in the packet. Limits: statement.
- **CC-268.1-1.** The commencement and any transitional provision of S.C. 2026, c. 10, which enacted s. 268.1 (in force 2026-06-15 on the section's own attributes). Whether the section speaks to acts before that date is not settled by the packet (error pattern 106). Where it lives: S.C. 2026, c. 10, not in the pinned source. Limits: conditions.
- **CC-269.** What makes the causing 'unlawful', and the mental element. The statement names both as gaps. Where it lives: the rest of the Code and case law, not in the packet. Limits: statement, conditions.
- **CC-269.01-1.** What S.C. 2026, c. 11, s. 6.1 changed in s. 269.01 (in force 2026-07-15): the pinned source shows that section only as '[Amendments]'. Whether the amended text applies to an offence committed before that date is not settled by the packet. Where it lives: S.C. 2026, c. 11, s. 6.1 as enacted, not in the pinned source. Limits: conditions.
- **CC-269.1-TORTURE.** The meaning of 'lawful sanctions' and of 'intentionally', which the text does not define. Where it lives: case law and international instruments, not in the packet. Limits: statement, conditions.
- **CC-270.03.** The definition of 'law enforcement officer' in s. 445.01(4), which in turn points to paragraphs (b), (c.1), (d), (d.1), (e) and (g) of the s. 2 definition of peace officer. The text is in the packet for reference; no definition rule for it is in this block or the blocks it depends on. Where it lives: Criminal Code s. 445.01(4). Limits: conditions, defLinks.
- **Block.** The s. 2 definition of 'every one, person and owner', used by the actor of most rules. Where it lives: Criminal Code s. 2; encoded as CC-2-PERSON in cc-appeals-supreme-court. Limits: actor, defLinks.
- **Block.** The commencement and transitional provisions of the amending Acts other than S.C. 2026, c. 11. Where it lives: S.C. 2026, c. 10; S.C. 2019, c. 25; S.C. 2015, c. 34; S.C. 2015, c. 1; S.C. 2009, c. 22, as enacted. Limits: conditions.

## Block notes

- **Editorial marker in statements (error pattern 95).** The words '(prose conditions marked debt)' close the statement of 7 rules: CC-264.1-1, CC-264.1-2, CC-264.1-3, CC-267, CC-269.01-1, CC-270.1-1, CC-270.1-3. Error pattern 95 treats that marker as editorial text; docs/rule-shape.md (Marked gaps, way 2) lets a statement name what is not encoded. They are listed for a decision and not counted as field defects.
- **Quote spans (error pattern 79).** The quote is not one of the eight judged fields. Three quotes leave operative words of their own subsection outside the span: CC-268.1-2 (only the closing words on reversibility; the defining words are outside), CC-270.1-1 (starts after 'Every one commits an offence who,' and stops before the duty clause), CC-269.01-1 (starts at 'it shall consider', after the sentencing trigger). Four quotes stop at the chapeau while the statement and conditions restate the paragraphs below it: CC-264.1-1, CC-265-3, CC-267, CC-268-3.
- **Uneven form across like provisions.** Section 267 is one penalty rule; ss. 269, 269.1(1) and 270.02, which have the same sentence shape, are two rules each. Offence conduct is in conditions for CC-264.1-1, CC-265-1, CC-270-1, CC-270.01-1 and CC-270.1-1 and in the statement only for CC-268-1, CC-269, CC-269.1-1 and CC-270.02. A penalty's trigger is in conditions for CC-264.1-2, CC-264.1-3, CC-267 and CC-270.1-3 and in the actor field for the other penalty rules. None of this changes what a rule says.
- **Field not judged.** CC-265-1, CC-265-3 and CC-265-4 carry an 'assaultCond' value from the block's lift. It is outside the eight fields of docs/lawyer-agent.md and was not judged.
- **General definition not linked.** No rule links the s. 2 definition 'every one, person and owner, and similar expressions, include Her Majesty and an organization', though most actors are 'every one' or 'a person'. A rule CC-2-PERSON exists in cc-appeals-supreme-court, which this block does not depend on. Recorded as a block gap call.

## Applicability

The encoded text states the law from 2026-07-15, the date of the latest amendment to any section in scope (s. 269.01), as far as the pinned consolidation shows (current to 2026-07-21). Later versions were not checked. No section in scope is a repeal placeholder, and the English and French section attributes agree for every section.

| Section | In force from (record) | Last amended | Historical note |
|---|---|---|---|
| 264.1 | 2003-01-01 | 2019-09-19 | R.S., 1985, c. 27 (1st Supp.), s. 38; 1994, c. 44, s. 16; 2019, c. 25, s. 92 |
| 265 | 2003-01-01 | 2003-01-01 | R.S., c. C-34, s. 244; 1974-75-76, c. 93, s. 21; 1980-81-82-83, c. 125, s. 19 |
| 266 | 2003-01-01 | 2003-01-01 | R.S., c. C-34, s. 245; 1972, c. 13, s. 21; 1974-75-76, c. 93, s. 22; 1980-81-82-83, c. 125, s. 19 |
| 267 | 2003-01-01 | 2019-09-19 | R.S., 1985, c. C-46, s. 267; 1994, c. 44, s. 17; 2019, c. 25, s. 93 |
| 268 | 2003-01-01 | 2003-01-01 | R.S., 1985, c. C-46, s. 268; 1997, c. 16, s. 5 |
| 268.1 | 2026-06-15 | 2026-06-15 | 2026, c. 10, s. 1 |
| 269 | 2003-01-01 | 2019-09-19 | R.S., 1985, c. C-46, s. 269; 1994, c. 44, s. 18; 2019, c. 25, s. 94 |
| 269.01 | 2015-02-25 | 2026-07-15 | 2015, c. 1, s. 1; 2026, c. 11, s. 6.1 |
| 269.1 | 2003-01-01 | 2003-01-01 | R.S., 1985, c. 10 (3rd Supp.), s. 2 |
| 270 | 2003-01-01 | 2003-01-01 | R.S., c. C-34, s. 246; 1972, c. 13, s. 22; 1980-81-82-83, c. 125, s. 19 |
| 270.01 | 2009-10-02 | 2019-09-19 | 2009, c. 22, s. 9; 2019, c. 25, s. 95 |
| 270.02 | 2009-10-02 | 2009-10-02 | 2009, c. 22, s. 9 |
| 270.03 | 2015-06-23 | 2015-06-23 | 2015, c. 34, s. 2 |
| 270.1 | 2003-01-01 | 2019-09-19 | 2002, c. 13, s. 11; 2019, c. 25, s. 96 |

2003-01-01 is the start of the LIMS record, not a commencement date.

- **S.C. 2026, c. 11 (Bail and Sentencing Reform Act), s. 58(1).** Confines to later offences only the provisions enacted by its ss. 8, 9, 11, 37, 40 and 43. Section 6.1, which amended s. 269.01, is not in that list or in the list in s. 58(3).
- **S.C. 2026, c. 10, s. 1 (enacted s. 268.1); S.C. 2019, c. 25, ss. 92 to 96 (amended ss. 264.1, 267, 269, 270.01, 270.1); S.C. 2015, c. 34, s. 2 (enacted s. 270.03); S.C. 2015, c. 1, s. 1 (enacted s. 269.01); S.C. 2009, c. 22, s. 9 (enacted ss. 270.01, 270.02).** Not in the pinned source as enacted. Their commencement and transitional provisions could not be read, so no conclusion is offered on offences that straddle those dates.

## Mechanical layers

- **Block checker (python tools/rules_cc-assaults.py):** pass

  ```
  C-46 cc-assaults: 40 rules (15 definitions), 6 override edges (4 resolved inside the block, 2 marked unencoded), 39 defLinks, 3 combination theorems
  all quote, override-words and section checks pass
  ```
- **lake build CaLaw (Lean 4.23.0, Lake 5.0.0, Windows 11):** With Lean's default thread stack the build fails in one module outside this block, CaLaw.Rules.CppSurvivorDeathAmounts, and so in the root module that imports it. With the thread stack raised to 64 MB the build completes. The cc-assaults slice builds either way.

  ```
  default stack: libc++abi: terminating due to uncaught exception of type lean::stack_space_exception: deep recursion was detected at 'expression equality test' (potential solution: increase stack space in your system)
  default stack: error: Lean exited with code 3221226505
  default stack: Some required targets logged failures: - CaLaw.Rules.CppSurvivorDeathAmounts
  --tstack=65536: Build completed successfully (414 jobs).
  ```
- **lake env lean CaLaw/Rules/CcAssaults.lean:** exit 0, no output
- **grep for sorry and native_decide in CaLaw and Rules:** 0 matches
- **python tools/check_golden.py --committed-only:** pass

  ```
  GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)
  ```
- **python tools/check_counts.py:** pass

  ```
  COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)
  ```
- **python tools/accounting.py --rules results/cc-assaults-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml (no vars file exists for this block):** 40 rules, 4 unaccounted items (exit 1)

  ```
  CC-265-1 [defLinks/D1] defined term 'weapon' is used in the provision text but its definition (CC-270.1-2) is not linked
  CC-265-2 [defLinks/D1] defined term 'weapon' is used in the provision text but its definition (CC-270.1-2) is not linked
  CC-267 [defLinks/D1] defined term 'weapon' is used in the provision text but its definition (CC-270.1-2) is not linked
  CC-270.01-1 [defLinks/D1] defined term 'weapon' is used in the provision text but its definition (CC-270.1-2) is not linked
  accounting: 40 rules, 4 unaccounted items
  ```
- **Comparator accounting, boundary suite, combination properties:** not-applicable, as the registry records: the block has no typed formulas
- **Anchor check on this run's verdict file:** 221 anchors, 0 not found in the packet
- **Environment:** Windows 11; Python 3.13 with PYTHONUTF8=1. Without that setting, python tools/generate.py parse fails on Windows when it writes src-data/cache.json, because the file is opened with the platform's default encoding (UnicodeEncodeError, cp1252).

The four accounting items are the ones the block's notes already record: each asks for a link to the s. 270.1(2) definition of weapon, which applies only 'For the purpose of subsection (1)' of s. 270.1. They are reported as findings of the accounting layer and are not re-decided here.

## Against earlier runs

The earlier runs' counts in the registry were read before judging. Their raw verdicts were opened only after this run's verdicts were written and hashed (2026-12-27T05:07:34Z); nothing was changed afterwards.

Agreed by all three filed runs: CC-269.1-4 statement (contestable, all three runs); CC-270.02 statement (contestable, all three runs); CC-270.02-P defLinks (wrong, all three runs); CC-270.03 statement (contestable, all three runs); CC-270.03 conditions (missing, all three runs).

| Rule | Field | This run | Codex GPT-6 Luna | Gemini Helium | Note |
|---|---|---|---|---|---|
| CC-2-COMP | defLinks | missing | ok | ok | Link to CC-2-VICTIM. |
| CC-2-PO | statement | contestable | ok | ok | English 'includes' against a French list with no inclusive word; a class in paragraph (d) left out of the paraphrase. |
| CC-265-1 | kind | contestable | ok | ok | Definition of 'assault' or prohibition. |
| CC-265-1 | statement | contestable | ok | ok | 'impedes' against 'importune'. |
| CC-265-1 | defLinks | missing | ok | ok | Links to CC-265-3 and CC-268-4. |
| CC-268-1 | defLinks | missing | ok | ok | Links to CC-268-3 and CC-268.1-1. |
| CC-269.1-4 | actor | contestable | ok | ok | 'any proceedings' against 'a court'. |
| CC-2-PO, CC-2-PUBO, CC-265-3, CC-268-3, CC-268-4, CC-268.1-1, CC-268.1-2, CC-269.01-EMPLOYEE, CC-269.01-VEHICLE, CC-269.1-OFFICIAL, CC-269.1-TORTURE, CC-270.02, CC-270.1-2 | conditions | ok | missing | ok | Codex asks for a definition's scope words, and an offence's conduct, in conditions. This run takes scope words as carried by the statement (and the edge target where there is one) and conduct by the statement, and marks conditions missing only where a trigger or limit is in no structured field (CC-270.03). |
| CC-2-BH | statement | ok | contestable | ok | Codex questions how the statement describes the French term. |
| CC-264.1-1 | statement | ok | ok | contestable | Gemini flags the omission of 'in any manner'. This run notes it and treats it as narrowing nothing. |
| CC-269.1-1, CC-269.1-1P | actor | ok | contestable | ok | Codex escalates 'instigation' against 'à sa demande'. This run records the divergence with a shared meaning in the bilingual pass. |
| CC-269.1-4 | conditions | ok | contestable | ok | The same bilingual point as on statement; this run takes it once. |
| CC-270-1 | conditions | ok | contestable | ok | Codex questions the shorthand 'anything so taken' in mode (c). |
| CC-270.1-2 | statement | ok | contestable | ok | Codex questions 'designed to injure, kill' for 'designed to be used to cause injury or death to'. |
| CC-270.03 | actor | contestable | wrong | ok | Court or sentenced person. |
| CC-270.02 | defLinks | wrong | ok | wrong | Surplus CC-2-PO. |
| CC-268-1 | statement | contestable | ok | contestable | s. 268.1(1) not mentioned. |
| CC-268-4 | overrides | contestable | contestable | ok | Different grounds: this run questions the edge kind; Codex the level of the target. |
| CC-269.1-3 | overrides | contestable | contestable | contestable | Different grounds: this run questions the edge kind and direction and notes the second bar; Codex the level of the target; Gemini the second bar. |

- Codex escalates CC-269.1-1 and CC-269.1-1P (instigation / à sa demande), CC-269.1-TORTURE (structure of the purpose list), CC-270-1 (limb (c)(ii)) and CC-270.1-2 (designed to be used). This run records a shared meaning for the first three and agreement for the last.
- This run escalates CC-2-PO (open or closed list) and CC-265-1 (impedes / importune). Neither earlier run does.
- All three runs escalate CC-269.1-4 and CC-270.03.

Earlier not-checked item this run covered: the French version. Both earlier filed runs list it as not checked; this run read every rule against the French text.

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

The French version was checked for every rule and is therefore not on this list. 'Provisions outside the closure' has three exceptions, which are in the packet and were read: s. 445.01 and s. 787 of the Criminal Code, and ss. 6.1 and 58 of S.C. 2026, c. 11.

## Bottom line

The block's numbers, penalties and quotes hold against both languages: every amount field is ok, and no rule states a wrong maximum or a wrong offence. The findings are of four kinds. Two definition links are surplus (CC-2-PO on the two s. 270.02 rules). Three rules lack links to definitions the block already encodes (CC-2-COMP, CC-265-1, CC-268-1), and one rule has no conditions at all (CC-270.03). Four French differences are not recorded in the rules (ss. 2 peace officer, 265(1)(c), 269.1(4), 270.03). And three questions of form are open: whether s. 265(1) should be a definition so that 'assault' can be linked, how a bar on a defence or on consent should sit in the override graph, and who the actor of s. 270.03 is.
