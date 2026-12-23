# Cross-family verification: cc-jury-pleas

- **Block:** `cc-jury-pleas`, Criminal Code Part XX, ss. 606 to 610 (claim #1553)
- **Statement hash:** `stmt-0592509f`, the hash in the block's registry entry
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: 17 rules, s. 606; B: 21 rules, ss. 607 to 610), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 17 December second-reading `verifications` entry ("Separate Steward legal field reviewer, OpenAI Codex GPT-6, same model family as drafter"). Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (38 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

304 fields judged: **275 ok, 0 wrong, 18 missing, 11 contestable**. 3 escalations.

### Defects that change what a reader would take from the record

- **CC-606-3-ADJOURN, statement (contestable; patterns 25, 65):** the record allows adjournment "to a subsequent session or sittings". The English is "to the next of any subsequent session or sittings of the court"; the French is "à toute session subséquente". The record takes the wider French without noting the difference (see the escalation). It also shortens "on such terms as the court considers proper" to "on proper terms".
- **CC-607-6, statement and conditions (contestable x2; patterns 25, 76):** the record follows the English on two points where the French is wider and does not say so. The bar covers "a count that charges that offence" / "un chef d’accusation relatif à cet acte ou cette omission", and it depends on whether the person "was not punished in accordance with the sentence imposed on conviction" / the sentence "n’a pas été purgée" (see the escalations).
- **CC-606-4-NOT-GUILTY, CC-606-4-GUILTY and CC-606-4-ENTER, overrides (missing x3; pattern 49):** "Notwithstanding any other provision of this Act" opens the whole of s. 606(4), including "and, if the plea is accepted, the court shall". Only CC-606-4 carries the edge.
- **CC-607-6, overrides (missing; patterns 19, 124):** no exception edge to s. 607(1)(b), encoded here as CC-607-1-b, though "may not plead autrefois convict" withdraws that plea.
- **CC-609-1, conditions (contestable; pattern 31):** "it appears" governs both (a) and (b). The record puts it on (a) only, so (b) reads as a fact to be proved.
- **CC-610-1, conditions (contestable; patterns 30, 114):** "on which an accused was previously convicted or acquitted" becomes an indictment that "resulted in conviction or acquittal", which leaves out the accused.

### Other defects

- **Definition links (missing x13; pattern 18):** CC-2-CLERK on CC-606-2; CC-752-SERIOUS on CC-606-4.1 ("as that expression is defined in section 752"); CC-2-COUNT on CC-607-5, CC-607-6, CC-609-1, CC-609-2-a and CC-609-2-b; CC-222-1 ("homicide") on the six rules under s. 610(2) to (4). The two rules under s. 610(3) also lack the records that say what each degree of murder is (CC-231-2 and following, CC-231-7).
- **CC-606-4.2-FOLLOW-UP, amounts (missing; pattern 38):** the five-year maximum in its first condition is not in amounts; CC-606-4.2 records it.
- **CC-606-4.2, statement (contestable; pattern 24):** "had requested notice" does not say that the victim must have "advised the prosecutor".
- **CC-606-3, kind (contestable):** "An accused is not entitled as of right to have his trial postponed" can be a prohibition or a statement that no right exists.
- **CC-606-4.4-NOTICE, actor (contestable; pattern 114):** the actor is the court, but the omission is "the failure of the prosecutor".
- **CC-606-4.4-INQUIRY, defLinks (contestable; pattern 18):** CC-2-VICTIM is not linked; only the French of this limb mentions "les victimes".
- **CC-607-5, kind and overrides (contestable x2; patterns 94, 103):** "it is sufficient if he" can be a saving or a rule on what an adequate plea contains; the exception edge stands or falls with the kind.

### Escalations (questions about what the law means)

- **CC-606-3-ADJOURN, s. 606(3):** may the court adjourn past the next session or sittings to a later one? "the next of any subsequent session" points to no; "toute session subséquente" points to yes. Not in the record.
- **CC-607-6, s. 607(6), first question:** does the bar on autrefois convict apply only to a count charging the same offence, or to any count about the same act or omission? The English is the narrower. Not in the record.
- **CC-607-6, s. 607(6)(b), second question:** does the bar apply while the foreign sentence is still being served as imposed? The English suggests no, because the person is being punished in accordance with the sentence; the French "n’a pas été purgée" suggests yes. Not in the record.

### Bilingual pass

38 of 38 rules read in both languages: 30 rules agree, 6 differ in wording with a shared meaning, 2 are escalated (CC-606-3-ADJOURN, CC-607-6).

### Gap calls

Case law on ss. 606(1.1) and (1.2) and on the identity of charges; the Canadian Victims Bill of Rights definition of offence behind s. 606(4.2); ss. 611 and 612; and the Crimes Against Humanity and War Crimes Act and the Expungement of Historically Unjust Convictions Act are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna reading of 19 December (38 rules x 8 fields: 299 ok, 1 wrong, 4 contestable). 29 field verdicts differ. No verdict here was changed after the comparison.

- **Flagged here, passed there (26):** every item above except the three named in the next two points.
- **Flagged in both, same class (2):** CC-606-3-ADJOURN statement, on the same words, and CC-607-5 kind.
- **Flagged in both, classed differently (1):** CC-607-5 overrides, contestable here and wrong there, for the same reason.
- **Flagged there, passed here (2):** CC-608 and CC-608-RECORD, actor. The text says only that the materials "are admissible in evidence"; naming the court that rules on admissibility is a fair reading.

On s. 607(6), that run escalated the "or" / "et" difference before subsection 7(3.7), which the record already notes. It did not raise the two differences escalated here.

One reader verdict was changed in adjudication: CC-606-3-ADJOURN statement, from wrong to contestable, because the choice between the two versions is itself the escalated question.

## Mechanical layers (run on main `145eb4a6`)

- Block tool: 38 rules, 7 override edges (none internal), 44 definition links, 68 prose conditions, 0 typed formulas, 2 combinations, 13 golden checks; all designation, quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcJuryPleas` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 3 items, all the s. 606(4) notwithstanding clause missing from CC-606-4-NOT-GUILTY, CC-606-4-GUILTY and CC-606-4-ENTER; recorded above as defects.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
