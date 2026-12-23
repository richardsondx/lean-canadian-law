# Cross-family verification: cc-appeals-indictable-rights

- **Block:** `cc-appeals-indictable-rights`, Criminal Code Part XXI, ss. 673 to 678.1 (claim #1218)
- **Statement hash:** `stmt-e0f39e28`, the hash in the block's registry entry
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: 17 rules, ss. 673 to 675; B: 15 rules, ss. 676 to 678.1), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6 Luna, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("independent blind second-reading agent, same-family OpenAI Codex GPT-6 Luna") and in its note ("Blind same-family second reading"); the block's run record of the same day also names OpenAI Codex GPT-6 Luna as the drafting agent. The 17 December OpenAI run read the entry as not identifying the drafter and filed itself as a second reading; a maintainer who agrees with that should relabel this run the same way. Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (32 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

256 fields judged: **188 ok, 21 wrong, 36 missing, 11 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **CC-675-1B, conditions (wrong; pattern 121):** "Leave of the court of appeal or a judge is required unless the sentence is fixed by law" lets a sentence fixed by law be appealed without leave. The Act bars that appeal: "with leave of the court of appeal or a judge thereof unless that sentence is one fixed by law"; the French commas settle it, "avec l’autorisation de la cour d’appel ou de l’un de ses juges, à moins que cette sentence ne soit de celles que fixe la loi". The parallel CC-676-1D has it right.
- **CC-675-1.1 and CC-676-1.1, statement and conditions (missing x4; pattern 90):** "pursuant to subsection (1)" / "conformément au paragraphe (1)" is in neither field. It brings in the limits of each subsection (1), so as recorded the Attorney General could appeal a summary acquittal on any ground, and either side could, with leave, appeal a sentence fixed by law.
- **CC-675-1A-I, statement and conditions (missing x2; patterns 31, 33):** no field says that the appeal goes to the court of appeal, and the condition "a question of law alone" is not recorded as one.
- **CC-676-1B and CC-676-1C, statement (missing x2; pattern 31):** no field says that the appeal goes to the court of appeal.
- **CC-674, conditions (missing; patterns 33, 35):** "other than those authorized by this Part and Part XXVI" is only in the statement.
- **CC-676-2, conditions (missing; pattern 36):** empty, though the rule applies only "where the accused has, on the trial thereof, been convicted or discharged under section 730 of any other offence". The statement also drops "on the trial thereof" (contestable; pattern 42).
- **CC-678-1A, statement (missing; pattern 89):** it says "the notice" without saying which: "a notice of appeal or notice of an application for leave to appeal".

### Other defects

- **Editorial note in the statement (wrong x19; pattern 95):** 19 statements are classed wrong only because they end with "Prose conditions are marked debt under Design Plan v2." Pattern 95 names that sentence. It has **no legal effect**, and one edit to the generator removes it: CC-675-1A-II, -1A-III, -1B, -2, -2.1, -2.2, -2.3, -3 and -4; CC-676-1A, -1D, -3, -4, -5 and -6; CC-676.1; CC-677; CC-678-1 and -2. Five of the statements listed above as missing carry it too. The statements of CC-675-2, -2.2 and -3 also leave the court of appeal to a definition link.
- **Definition links (missing x21; pattern 18):** CC-2-COUNSEL on the nine Attorney General rules under s. 676; CC-2-PERSON on CC-673-1A, CC-673-1B and the five rules under s. 675(1) and (1.1); terms of s. 673 on CC-673-1C, CC-675-1A-I, CC-675-1A-III, CC-675-1B, CC-676-1B, CC-676-1C and CC-677; CC-676-2 on CC-676-1.1; CC-231-7 on CC-675-2 and CC-676-4; and CC-2-COURT-OF-APPEAL, CC-2-PROVINCIAL-COURT-JUDGE, CC-2-SUPERIOR-CRIMINAL-COURT, CC-2-MENTAL-DISORDER and CC-2-UNFIT-TO-STAND-TRIAL where the text uses those terms.
- **CC-675-2.2, defLinks (wrong; pattern 20):** CC-673-1E (trial court) is surplus; the text says "the judge presiding at the trial".
- **Amounts (missing x4; pattern 38):** ten years on CC-675-2, age 18 on CC-675-2.2, seven days on CC-675-4 and 25 years on CC-676-4 are in the statement and conditions but not in amounts.
- **CC-675-2, CC-675-2.2 and CC-676-4, conditions (contestable x3; pattern 106):** no mention that s. 236(2), on which the manslaughter branch depends, "does not apply with respect to an offence that is committed before the 30th day after the day on which this Act receives royal assent" (2026, c. 12, s. 15; see also 2026, c. 19, s. 98).
- **CC-675-4, conditions (contestable; pattern 89):** "A judge" for "a judge of the court of appeal".
- **CC-676-1D, conditions (contestable; pattern 35):** "passed by a trial court in proceedings by indictment" is not a condition.
- **CC-677, conditions (contestable; pattern 67):** "in whole or in part" is attached to the dissent, not to its legal basis as in "on which the dissent, in whole or in part, is based".
- **CC-678-1, conditions (contestable; pattern 48):** giving notice in the required manner and time is the duty itself, restated as a condition.
- **CC-673-1A and CC-673-1D, statement (contestable x2; patterns 95, 41):** the first calls the s. 2 definition "a named gap", though CC-2-COURT-OF-APPEAL now encodes it; the second sends the reader to the quotation for the list.
- **CC-676-2, defLinks (contestable):** only the French, "mentionnée dans l’acte d’accusation", uses a defined term.

### Escalations (questions about what the law means)

- **CC-675-1.1, s. 675(1.1)(a) and (c):** does an earlier appeal of the summary conviction that is over (dismissed or abandoned) bar this one? "there has not been an appeal" says yes; "ne fait pas déjà l’objet d’un appel" suggests that only an appeal under way does. The French of (c), "fait déjà l’objet d’un appel", also suggests that the indictable appeal must already have started. Not in the record.
- **CC-676-1.1, s. 676(1.1)(a):** the same question for the Attorney General, and whether (a) applies at all after an acquittal: the English speaks of "an appeal with respect to the summary conviction", the French of "l’infraction de procédure sommaire". Not in the record.

### Bilingual pass

32 of 32 rules read in both languages: 19 rules agree, 11 differ in wording with a shared meaning, 2 are escalated (CC-675-1.1, CC-676-1.1).

### Gap calls

Case law, including whether s. 745.51 can still be applied (CC-675-2.3, CC-676-6); ss. 236(2), 743.6, 745 and 745.51 to 745.52; the provisions listed in the s. 673 definition of sentence; the Controlled Drugs and Substances Act and the Cannabis Act; and rules of court under s. 678(1) are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 17 December (32 rules x 8 fields; 9 fields flagged). 66 field verdicts differ. No verdict here was changed after the comparison.

- **Flagged here, passed there (62):** every item above except those named in the next two points. 19 of them are statements carrying the editorial note.
- **Flagged in both, same class (5):** definition links on CC-673-1C, CC-675-1A-I, CC-675-1A-III, CC-675-1B and CC-677.
- **Flagged in both, classed differently (1):** CC-678-1A statement, missing here (which notice) and contestable there (the French names no period).
- **Flagged there, passed here (3):**
  - CC-675-4 overrides. "otherwise than under paragraph (1)(b)" is a carve-out inside the rule's own text, which docs/rule-shape.md puts in conditions, where it is.
  - CC-678-1A actor. The text is passive; naming the person who serves under the judge's direction is a fair reading.
  - CC-678-1A conditions. The French "conformément à une ordonnance d’un juge de la cour d’appel" is wide enough to include a period; recorded here as a shared meaning.

Changes made in adjudication:

- 16 statements from contestable to wrong and 3 from missing to wrong (the editorial note), to match earlier runs by this judge.
- Amounts on CC-675-2, CC-675-2.2 and CC-675-4, and CC-676-1.1 conditions, from contestable to missing.
- CC-675-2 definition links, from ok to missing.
- CC-677 conditions, from wrong to contestable.
- One escalation on CC-676-4 withdrawn: it is a question about ss. 236 and 745, not s. 676.

The reasons are in the verdict file.

## Mechanical layers (run on main `f7178788`)

- Block tool: 32 rules, 5 override edges (3 internal), 51 definition links, 0 typed formulas, 3 combinations, 3 golden cases; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcAppealsIndictableRights` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
