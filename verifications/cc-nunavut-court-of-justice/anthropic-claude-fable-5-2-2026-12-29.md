# cc-nunavut-court-of-justice: second reading, Anthropic Claude Fable 5.2, 2026-12-29

An independent run over all 37 rules of the block, eight fields each, with every rule read against both the English and the French text. It judges only. No rule, generated file or earlier run's file is changed.

## Run

| | |
|---|---|
| Block | cc-nunavut-court-of-justice (Nunavut Court of Justice, Criminal Code Part XIX.1, ss. 573, 573.1 and 573.2) |
| Layer | second-reading, with clearsJudgementQueue false |
| Why that layer | The block's registry entry on main does not record the drafter's model family, so docs/judge-prompt.md step 5 files this run as a second reading. clearsJudgementQueue is set false for the same reason, and because the run leaves one wrong field, 14 missing fields, four contestable fields and three escalations. |
| Model family and version | Anthropic Claude Fable 5.2 (claude-fable-5-2), run in Claude Code |
| Same family as the drafter? | Not recorded. The registry does not name the drafter's family. |
| Date | 2026-12-29 |
| Source | Justice Canada laws-lois-xml commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code EN `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, FR `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679` (SHA-256 of the files as stored in git); lims:pit-date 2026-07-18, lims:current-date 2026-07-21 |
| Statement hash | stmt-2549595d (claim issue 1651), as the block's registry notes record it |
| Repository commit | `f014b11e9cf3850fd528ea4aa6886d987f35ea57` |
| Raw verdicts | `verifications/cc-nunavut-court-of-justice/anthropic-claude-fable-5-2-2026-12-29.json` |
| Packet | `verifications/cc-nunavut-court-of-justice/anthropic-claude-fable-5-2-2026-12-29-packet.json` |

## Result

296 fields: 277 ok, 1 wrong, 14 missing, 4 contestable. 18 of the 37 rules have a non-ok field.

Every non-ok verdict is anchored to quoted text. All 234 anchors in the verdict file were checked by script to be verbatim in the official English or French text of the packet.

| Rule | Field | Verdict | Finding |
|---|---|---|---|
| CC-573.1-1 | defLinks | contestable | The Attorney General, person and indictment links match defined terms used. The court of appeal link is open: the provision names the institution and a single judge of it, so on one reading the defined term 'court of appeal' is not used and the link is surplus (error pattern 20); on the other reading the named court is exactly what the definition yields for Nunavut, so the link is apt. Whether 'provinces' reaches Nunavut is not in the packet. |
| CC-573.1-2 | actor | contestable | The record gives 'the Act' as actor of a prohibition. One reading: docs/rule-shape.md keeps 'the Act' for definition rules, and a prohibition needs the person the bar falls on, here the judge of the Court of Appeal who may not review. The other: the provision is passive and names no person, so no subject is dropped and the convention used for the block's application gates is carried over. |
| CC-573.1-3 | overrides | missing | The gate names subsection (4) as the provision it restricts, and the relief paragraphs of subsection (4) are encoded in this block, but the rule carries no edge to them (error patterns 40 and 101). |
| CC-573.1-3-A-I | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-A-II | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-B-III | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-C-I | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-C-II | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-C-III | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-D | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-E-I | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-E-II | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-E-III | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-3-F-III | conditions | missing | The conditions carry only the class of decision; the ground itself, which is the prerequisite the judge must be satisfied of, is left to the statement, while sibling rules (CC-573.1-3-B-I, B-IV, F-I) carry their ground as a condition. Error patterns 34 and 35. |
| CC-573.1-7 | overrides | missing | The second sentence applies Part XXI, with modifications, to the appeal, but the rule carries no edge naming Part XXI as the provisions applied (error pattern 113, which counts targets outside the block). |
| CC-573.2-1 | overrides | wrong | The edge names paragraphs (1)(a) and (b) as its target, but those paragraphs are the exclusions themselves; the words 'except where' cut down the subsection (1) permission, so the paragraphs are not what is overridden and the edge points the wrong way. The carve-out is already in the conditions, where the contract puts in-text carve-outs. |
| CC-573.2-1 | defLinks | contestable | The only link is to the s. 2 term 'court of appeal'. The provision names the institution and a single judge of it, so on one reading the defined term is not used and the link is surplus (error pattern 20); on the other reading the named court is exactly what the definition yields for Nunavut, so the link is apt. 'superior court of criminal jurisdiction' and the section 552 'judge' have no encoded rule to link. |
| CC-573.2-2 | defLinks | contestable | The person link matches a term the English uses. The court of appeal link is open: the provision names the institution and a single judge of it, so on one reading the defined term is not used and the link is surplus (error pattern 20); on the other reading the named court is exactly what the definition yields for Nunavut, so the link is apt. |
| CC-573.2-3 | overrides | missing | The gate applies subsections 784(2) to (6) to these proceedings but carries no edge to any of them; an application gate needs an edge to each provision it applies, with targetEncoded false where the target is outside the block (error patterns 101 and 113). |

## Where the two sittings differed

| Rule | Field | Sitting b1 | Sitting b2 | Consolidated | Basis |
|---|---|---|---|---|---|
| CC-573-1 | bilingual | diverge-shared-meaning | agree | diverge-shared-meaning | Sitting b1 found a wording difference with a shared meaning that sitting b2 did not record. The b1 entry, with its anchors, stands. |
| CC-573.1-2 | actor | wrong | ok | contestable | Sitting b1: wrong. Sitting b2: ok. The text names no actor, so the field cannot be called wrong against the text; recorded as contestable with both readings. |
| CC-573.1-3 | bilingual | diverge-shared-meaning | agree | diverge-shared-meaning | Sitting b1 found a wording difference with a shared meaning that sitting b2 did not record. The b1 entry, with its anchors, stands. |
| CC-573.1-3-A-I | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-A-II | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-B-II | conditions | contestable | ok | ok | Sitting b1 marked the condition contestable because it states no test; sitting b2 passed it because the record itself says which point it leaves unresolved. Ruled ok: docs/rule-shape.md lets a rule name what it does not settle, and the open question is carried once, as the escalation in the bilingual pass, not twice. |
| CC-573.1-3-B-II | bilingual | diverge-escalate | diverge-shared-meaning | diverge-escalate | Both sittings found the same difference. b1 escalated it; b2 took the English as the plain common meaning. Kept as escalated: the rule itself leaves open which test governs, and a difference that can change the outcome goes to adjudication with both readings. |
| CC-573.1-3-B-III | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-B-IV | bilingual | diverge-shared-meaning | agree | diverge-shared-meaning | Sitting b1 found a wording difference with a shared meaning that sitting b2 did not record. The b1 entry, with its anchors, stands. |
| CC-573.1-3-B-V | bilingual | diverge-shared-meaning | agree | diverge-shared-meaning | Sitting b1 found a wording difference with a shared meaning that sitting b2 did not record. The b1 entry, with its anchors, stands. |
| CC-573.1-3-C-I | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-C-II | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-C-III | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-D | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-E-I | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-E-II | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-E-III | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-3-F-II | conditions | contestable | ok | ok | Sitting b1 marked the condition contestable because it states no test; sitting b2 passed it because the record itself says which point it leaves unresolved. Ruled ok: docs/rule-shape.md lets a rule name what it does not settle, and the open question is carried once, as the escalation in the bilingual pass, not twice. |
| CC-573.1-3-F-II | bilingual | diverge-escalate | diverge-shared-meaning | diverge-escalate | Both sittings found the same difference. b1 escalated it; b2 took the English as the plain common meaning. Kept as escalated: the rule itself leaves open which test governs, and a difference that can change the outcome goes to adjudication with both readings. |
| CC-573.1-3-F-III | conditions | ok | missing | missing | Sitting b1 passed the conditions because they carry the class of decision; sitting b2 marked them missing because the ground the judge must be satisfied of is only in the statement. Ruled missing: the rule is an application gate, error pattern 34 says prose in the statement does not supply a gate's structured prerequisites, and six sibling ground rules of this block (B-I, B-II, B-IV, B-V, F-I, F-II) do carry their ground as a condition. The b2 verdict is adopted. |
| CC-573.1-5 | bilingual | diverge-shared-meaning | agree | diverge-shared-meaning | Sitting b1 found a wording difference with a shared meaning that sitting b2 did not record. The b1 entry, with its anchors, stands. |
| CC-573.1-6 | bilingual | diverge-shared-meaning | agree | diverge-shared-meaning | Sitting b1 found a wording difference with a shared meaning that sitting b2 did not record. The b1 entry, with its anchors, stands. |
| CC-573.1-7 | defLinks | contestable | ok | ok | Sitting b1: contestable. Sitting b2: ok. Ruled ok: in s. 573.1(7) the appeal lies to the Court of Appeal of Nunavut itself, not to a single judge of it, so the defined term is used; b1's own reason concedes the point. The like link stays contestable on the three rules that name 'a judge of' that court. |

## Block notes

- **How the run was made.** Two sittings, each a fresh context of the same model (Claude Fable 5.2), each judging all 37 rules independently from the sitting brief, docs/lawyer-agent.md, docs/rule-shape.md, docs/error-patterns.md and the packet, without opening earlier runs. A consolidating pass by the same model took sitting b1 as the base and ruled on each of the 23 points where sitting b2 differed; every ruling is recorded under sittingDifferences. The consolidating context had read the block's registry records (layer, who, scope, not-checked) but not their findings before the verdicts were hashed.
- **Agreement between the sittings.** Both sittings independently returned five findings: overrides missing on CC-573.1-3, CC-573.1-7 and CC-573.2-3, overrides wrong on CC-573.2-1, and the contestable court of appeal link. The 11 conditions findings come from one sitting; the other passed them, and the ruling that adopts them rests on error pattern 34 and on the block's own practice in six sibling rules. They are the least settled findings of this run.
- **French-only words in a record.** CC-573.2-1 and CC-573.2-2 speak of detention or confinement 'resulting from that order or warrant'. Those words correspond to the French 'qui en résulte' and have no English counterpart in s. 573.2. Both sittings noticed; the fields were left ok and the point is recorded in the bilingual pass.
- **Quote with a straight apostrophe.** The quote of CC-573.1-3-A-I has a straight apostrophe where the statute has a typographic one. The block checker accepts it. The quote is outside the eight fields and was checked mechanically only.
- **Limits.** Each sitting read the headings of the whole error-pattern library and, in full, the patterns bearing on its rules. Whether 'provinces' in the s. 2 definition of court of appeal reaches Nunavut is in the Interpretation Act, outside the packet. The packet's list of dependency definitions shows CC-2-AG and CC-2-PERSON under two blocks each.
- **Statement hash.** The registry notes record stmt-2549595d, claim issue 1651.

## Bilingual pass

20 rules agree, 14 differ in wording with a shared meaning, 3 are escalated on a French difference.

| Rule | Result | Note |
|---|---|---|
| CC-573-1 | diverge-shared-meaning | French says 'pouvoirs et fonctions' where English lists powers, duties and functions, and names 'juges de paix au sens de l'article 2' for 'justice'; the shared meaning is the English list, and the record follows it. |
| CC-573.1-1 | diverge-shared-meaning | French (d) says 'communication de renseignements' where English says publication or broadcasting, and French (f) does not say 'seized'; the shared meaning is the narrower English, which the record follows without noting the difference. |
| CC-573.1-3 | diverge-shared-meaning | French says the review may be granted only if the judge 'estime' the ground exists, where English says relief under subsection (4) and 'is satisfied'; the shared meaning is one threshold for granting relief. |
| CC-573.1-3-B-II | diverge-escalate | English asks for evidence that a statutory requirement was met; French asks for evidence as to the existence of a statutory requirement justifying the measure. The record notes the divergence, which exists. |
| CC-573.1-3-B-III | diverge-shared-meaning | French says 'sans souci de la vérité' with no word for reckless, and ties 'faits essentiels' only to the omission limb; the shared meaning is the narrower English, which the record follows without noting the difference. |
| CC-573.1-3-B-IV | diverge-shared-meaning | French says the warrant 'présente tant de lacunes' and permits a 'fouille ou perquisition abusive' where English says lacking in particularity and an unreasonable search; the shared meaning is the English one. |
| CC-573.1-3-B-V | diverge-shared-meaning | French says a 'condition pertinente' is missing where English says a material term or condition; the shared meaning is a required term or condition that matters. |
| CC-573.1-3-C-II | diverge-shared-meaning | French has no words for 'adduced' or 'acting reasonably'; the shared meaning is the fuller English test, which the record follows. |
| CC-573.1-3-C-III | diverge-shared-meaning | French has no words for 'adduced' or 'acting reasonably'; the shared meaning is the fuller English test, which the record follows. |
| CC-573.1-3-E-II | diverge-shared-meaning | French says only that the judge lacked jurisdiction, without 'to try the offence'; the shared meaning is the narrower English, which the record follows without noting the difference. |
| CC-573.1-3-F-II | diverge-escalate | English asks for evidence that a statutory requirement was met; French asks for evidence as to the existence of a statutory requirement justifying the measure. The record notes the divergence, which exists. |
| CC-573.1-3-F-III | diverge-shared-meaning | French says 'sans souci de la vérité' with no word for reckless, and ties 'faits essentiels' only to the omission limb; the shared meaning is the narrower English, which the record follows without noting the difference. |
| CC-573.1-4-F | diverge-escalate | English needs no 'substantial' wrong or miscarriage of justice, read together; French lists no wrong caused and no miscarriage of justice as separate alternatives joined by 'ou', with no word for substantial. Neither text contains the other. The record notes the divergence, which exists. |
| CC-573.1-5 | diverge-shared-meaning | French does not repeat the trigger 'If an application for review is made'; it is implied by 'avant la prise de la décision définitive', and the shared meaning is the English. |
| CC-573.1-6 | diverge-shared-meaning | French is passive (the application must be brought) and says 'sous réserve de prorogation' without 'at any time'; the shared meaning is a duty to follow the rules, open to extension by a judge. |
| CC-573.1-6-EXT | diverge-shared-meaning | French says only 'sous réserve de prorogation' and has no words for 'at any time'; the French does not limit when the extension may be given, so the shared meaning is the English. |
| CC-573.2-2 | diverge-shared-meaning | French adds 'qui en résulte' (the detention resulting from the measure) and drops 'a person's'; English has no causal words. The shared meaning is the narrower French, which the record encodes without noting that the English lacks the words. |

## Escalations

1. **CC-573.1-3-B-II.** Does the ground in 573.1(3)(b)(ii) turn on evidence that a statutory requirement was met, or on evidence that a justifying requirement exists?
   - Reading A: The English test governs as the shared meaning: 'in the absence of any evidence that a statutory requirement for the making of the decision or order was met'; the French 'la justifiant' supposes a requirement that is satisfied.
   - Reading B: The texts differ and neither contains the other: the French says 'en l'absence de preuve quant à l'existence d'une exigence législative la justifiant', which looks to whether a requirement exists, so the point stays reserved as the record has it.
   - What turns on it: A case where a statutory requirement plainly exists but no evidence showed it was met: the ground is made out on the English, and arguably not on a literal French reading.
2. **CC-573.1-3-F-II.** Does the ground in 573.1(3)(f)(ii) turn on evidence that a statutory requirement was met, or on evidence that a justifying requirement exists? (Same question as 573.1(3)(b)(ii).)
   - Reading A: The English test governs as the shared meaning: 'in the absence of any evidence that a statutory requirement for the making of the decision or order was met'; the French 'la justifiant' supposes a requirement that is satisfied.
   - Reading B: The texts differ and neither contains the other: the French says 'en l'absence de preuve quant à l'existence d'une exigence législative la justifiant', which looks to whether a requirement exists, so the point stays reserved as the record has it.
   - What turns on it: A detention, disposal or forfeiture order where a statutory requirement plainly exists but no evidence showed it was met.
3. **CC-573.1-4-F.** What must the judge be of the opinion of to refuse relief under 573.1(4)(f) on the wrong or miscarriage limb?
   - Reading A: English: that neither a substantial wrong nor a miscarriage of justice occurred, on 'no substantial wrong or miscarriage of justice has occurred'; a wrong that is not substantial does not block refusal, but any miscarriage does.
   - Reading B: French: that no wrong at all was caused, or alternatively that there was no miscarriage of justice, on 'aucun tort n'a été causé, qu'il n'y a pas eu d'erreur judiciaire ou que'; either opinion alone supports refusal.
   - What turns on it: A review where a minor wrong occurred without a miscarriage of justice, or where a wrong occurred that the judge would not call a miscarriage: the two texts give the refusal power different reach.

## Gap calls

- **CC-573-3.** Section 24 of the Canadian Charter of Rights and Freedoms, which fixes what the excluded remedy is Where it lives: Canadian Charter of Rights and Freedoms, s. 24 (not in the packet). Limits: statement.
- **CC-573.1-1.** The s. 2 definition of 'summons' (the term is listed as defined, but its text is not printed and no rule encodes it) Where it lives: Criminal Code s. 2. Limits: defLinks.
- **CC-573.1-1.** Whether 'province' in the s. 2 definition of court of appeal includes Nunavut Where it lives: Interpretation Act (not in the packet). Limits: defLinks.
- **CC-573.1-4-E.** Subsection 24(1) of the Canadian Charter of Rights and Freedoms, which fixes what remedy may be granted Where it lives: Canadian Charter of Rights and Freedoms, s. 24(1) (not in the packet). Limits: statement.
- **CC-573.1-6.** The manner and the period for applying for review Where it lives: Rules of court of the Court of Appeal of Nunavut (not in the packet). Limits: statement, amounts.
- **CC-573.1-7.** The provisions of Part XXI that apply to the appeal, and what modifications the circumstances require Where it lives: Criminal Code Part XXI (not in the packet). Limits: statement, overrides.
- **CC-573.1-7.** Whether 'province' in the s. 2 definition of court of appeal includes Nunavut Where it lives: Interpretation Act (not in the packet). Limits: defLinks.
- **CC-573.2-1.** Whether 'province' in the s. 2 definition of court of appeal includes Nunavut Where it lives: Interpretation Act (not in the packet). Limits: defLinks.
- **CC-573.2-2.** Whether 'province' in the s. 2 definition of court of appeal includes Nunavut Where it lives: Interpretation Act (not in the packet). Limits: defLinks.

## Applicability

The pinned consolidation shows no amendment to ss. 573, 573.1 or 573.2 since the start of the LIMS record (2003-01-01), so the encoded text states the law for the whole period the record covers, as far as the consolidation shows. Later versions were not checked. No section in scope is a repeal placeholder, and the English and French section attributes agree for every section. The amending Acts are not in the pinned source as enacted. Their commencement and transitional provisions could not be read, so no conclusion is offered on proceedings that straddle an amendment date.

| Section | In force from (record) | Last amended | Historical note |
|---|---|---|---|
| 573 | 2003-01-01 | 2003-01-01 | R.S., 1985, c. C-46, s. 573; R.S., 1985, c. 27 (1st Supp.), s. 113; 1999, c. 3, s. 50 |
| 573.1 | 2003-01-01 | 2003-01-01 | 1999, c. 3, s. 50 |
| 573.2 | 2003-01-01 | 2003-01-01 | 1999, c. 3, s. 50 |

2003-01-01 is the start of the LIMS record, not a commencement date.

## Mechanical layers

- **Block checker (python tools/rules_cc-nunavut-court-of-justice.py):** pass, exit 0, and it regenerates the block's Lean and results files identically. Run with the two source files read as stored in git: this Windows checkout holds them with CRLF line endings, which fails the checker's digest test; with line endings normalised both files match the digests the checker expects.

  ```
  cc-nunavut-court-of-justice: 37 rules ({'applicationGate': 20, 'definition': 1, 'duty': 1, 'permission': 3, 'power': 10, 'prohibition': 1, 'saving': 1}); 5 override edges (3 resolved inside the block, 2 marked unencoded); 14 definition links; 0 formulas; 5 combinations; 13 golden cases; 75 prose conditions
  all quote, override-words and section checks pass
  ```
- **Golden check (python tools/check_golden.py --committed-only):** pass, exit 0

  ```
  GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)
  ```
- **Counts check (python tools/check_counts.py):** pass, exit 0

  ```
  COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)
  ```
- **Accounting (python tools/accounting.py):** exit 1: 4 unaccounted items, all the phrase 'in the absence of' in s. 573.1(3)(b)(ii) and (f)(ii); reported as findings of the accounting layer and not re-decided. The registry notes and the 2026-12-21 run record them as known.

  ```
  accounting: 37 rules, 4 unaccounted items
  ```
- **Kernel check (lake env lean CaLaw/Rules/CcNunavutCourtOfJustice.lean, Lean 4.23.0):** exit 0, no output; 0 occurrences of sorry or native_decide
- **Full lake build CaLaw:** not run in this session; it last passed on this machine on 2026-12-26 (414 jobs, with a 64 MB thread stack for an unrelated file)
- **Anchor check on this run's verdicts:** 234 anchors, 0 not found in the official English or French text of the packet

## Against earlier runs

Compared only after this run's verdict set was written and hashed (2026-12-29T20:05:58Z); nothing was changed afterwards.

- Registry, 2026-12-18 (OpenAI Codex GPT-6 Steward reader): clear after corrections; no field table compared.
- Registry, 2026-12-21 (Google Gemini, Gemini Helium Medium): 296 fields, 290 ok, 6 contestable (statement 1, defLinks 5), 0 wrong, 0 missing. Raw verdicts on main; its summary was read, its raw verdicts were not read field by field.

Agreements:

- The link to the s. 2 term 'court of appeal' is contestable on CC-573.1-1, CC-573.2-1 and CC-573.2-2 in both the 2026-12-21 run and this run.
- Both report the four accounting items and do not re-decide them.
- Both find the French of s. 573.1(1)(d) ('communication de renseignements') and (f) (no word for 'seized') differing from the English without a note in the record.

| Rule | Field | This run | Earlier | Note |
|---|---|---|---|---|
| CC-573.1-3-A-I, A-II, B-III, C-I, C-II, C-III, D, E-I, E-II, E-III, F-III | conditions | missing | 2026-12-21: ok | The ground of review is in the statement only, while six sibling gates carry theirs as a condition (error pattern 34). One of this run's two sittings also passed these. |
| CC-573.1-3, CC-573.1-7, CC-573.2-3 | overrides | missing | 2026-12-21: ok | Gates and an application clause with no edge to the provisions they apply (error patterns 40, 101, 113). Both sittings of this run raised all three. |
| CC-573.2-1 | overrides | wrong | 2026-12-21: ok | The 'except where' edge targets the excepting paragraphs themselves. Both sittings of this run raised it. |
| CC-573.1-2 | actor | contestable | 2026-12-21: ok | 'the Act' as actor of a prohibition. |
| CC-573.1-7 | defLinks | ok | 2026-12-21: contestable | In s. 573.1(7) the appeal lies to the court itself, so this run takes the defined term as used. |
| CC-573.1-1 | statement | ok | 2026-12-21: contestable | The unnoted French difference in paragraph (d). This run records it in the bilingual pass as a difference with a shared meaning and did not raise a field defect. |
| CC-573-1 | defLinks | ok, noted | 2026-12-21: contestable | 'court of criminal jurisdiction' has no encoded definition rule to link; this run notes it without a field defect. |

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

The French version was checked for every rule and is therefore not on this list. Sections 552, 548, 784 and 785 and ten s. 2 definitions are outside the block but were in the packet and were read.

## Bottom line

The powers, grounds of review and remedies are restated correctly in both languages; no statement was found wrong or incomplete. The findings are structural. Eleven of the seventeen ground-of-review gates under s. 573.1(3) carry only the class of decision as a condition and leave the ground itself to the statement, where six siblings carry it. Three rules lack override edges to the provisions they gate or apply, and one exception edge points at the excepting paragraphs. Three French differences that can change an outcome are escalated; the rules already reserve all three.
