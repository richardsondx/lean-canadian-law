# Cross-family verification: cc-jury-prior-convictions-jurisdiction

- **Block:** `cc-jury-prior-convictions-jurisdiction`, Criminal Code Part XX, ss. 664 to 672, with offender and justice from s. 2 (claim #1609)
- **Statement hash:** `stmt-5c40d22a`, the hash in the block's registry entry
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: 13 rules, s. 2 and ss. 664 to 667; B: 12 rules, ss. 669.1 to 672), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 18 December second-reading `verifications` entry ("Fresh isolated blind second-reading subagent, OpenAI Codex GPT-6; same model family as drafter"). Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (25 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

200 fields judged: **155 ok, 22 wrong, 5 missing, 18 contestable**. 1 escalation.

### Defects that change what a reader would take from the record

- **CC-667-4, conditions (wrong; pattern 121):** giving notice is recorded as a condition of the prohibition, so the record bars a certificate when notice was given. The Act says the reverse: "unless the party intending to produce it has given to the accused reasonable notice" / "n’est admissible en preuve que si". The statement has it right.
- **CC-667-1-a, statement (wrong; patterns 87, 112):** it ties the listed signatories only to the rule that the signature need not be proved, so a certificate signed by anyone else would still be evidence. Signature by a listed person is a condition of the whole effect: "if it is signed by" / "et si celui-ci est signé". The fourth condition has it right.
- **CC-669.2-2, statement and conditions (wrong x2; pattern 114):** both have the original adjudicator render the jury's verdict. The text is "a verdict was rendered by a jury or an adjudication was made by a judge".
- **CC-669.2-5, conditions (wrong; patterns 67, 111):** the parties' consent is recorded as a condition of the deeming. The evidence is deemed adduced whenever the trial is continued; consent matters only for hearing it again: "but, if the prosecutor and the accused consent, any part of that evidence may be adduced again".
- **CC-669.3, statement (wrong; pattern 112):** it says the English does not mention trials with or without a jury and reserves outcomes on that. The English opens "Where a court composed of a judge and a jury, a judge or a provincial court judge is conducting a trial", so the two versions agree.
- **CC-672, overrides (wrong; patterns 19, 75):** the only edge targets the powers and practices the section does **not** protect. docs/rule-shape.md has a saving name what it preserves.
- **CC-667-1-c, conditions (missing; pattern 36):** empty, though the effect depends on a certificate "stating that he has compared the fingerprints" and "that they are those of the same person".

### Other defects

- **Definition links to Part XXIII (wrong x14; pattern 20):** CC-716-ACCUSED is linked on six rules under s. 667 and seven under ss. 669.1 and 669.2, and CC-716-COURT on CC-672. Section 716 applies only "In this Part", Part XXIII; these sections are in Part XX. The effect is to read "accused" as including a defendant where the text distinguishes them. One edit to the generator would fix all 14. Some of these rules also have a surplus CC-2-PERSON, CC-2-JUSTICE, CC-2-PROVINCIAL-COURT-JUDGE or CC-785-SUMMARY-CONVICTION-COURT, and CC-667-1-a lacks CC-2-CLERK.
- **CC-671, defLinks (wrong; pattern 20):** CC-2-PERSON is surplus; the text says "jurors".
- **CC-2-OFFENDER and CC-2-JUSTICE, defLinks (missing x2; pattern 18):** CC-2-PERSON and CC-2-PROVINCIAL-COURT-JUDGE.
- **CC-667-4, overrides (missing; pattern 124):** no edges to s. 667(1)(a) and (c), which it limits.
- **CC-669.2-1, overrides (missing; pattern 53):** "Subject to this section" has one worded edge marked unencoded, though ss. 669.2(2) to (5) are encoded here.
- **CC-669.2-5, statement (contestable; patterns 65, 95):** it leaves out the French "en tout ou en partie" and ends with a drafting note.
- **CC-667-1-b, conditions (contestable; pattern 24):** "are proved to be the same" for "evidence that the fingerprints of the accused or defendant are the same".
- **CC-667-1-c, CC-671 and CC-672, statement (contestable x3):** "those statements" for "the statements contained in the certificate"; the French "motif suffisant" is not noted; "except to the extent" for "except where".
- **Actor (contestable x8):** the five evidence rules under s. 667(1), (2) and (2.1) are definitions with the court as actor; CC-669.2-1 names "the proceedings"; both rules under s. 670 name a reviewing court the text does not.
- **Kind (contestable x4):** permission or power on CC-669.1-2 and CC-669.2-4; one rule or two on CC-669.2-5; power or saving on CC-669.3.
- **CC-670-b-UNRETURNED-JUROR, defLinks (contestable; pattern 20):** whether "a person who served on the jury" uses the defined term.

### Escalations (questions about what the law means)

- **CC-669.2-5, s. 669.2(5):** when the parties agree to present evidence again before the new judge, does the first version still count? In English the deeming stands and a second hearing is added: "but, if the prosecutor and the accused consent, any part of that evidence may be adduced again". In French the deeming gives way for whatever is presented again: "à moins que les parties ne consentent à la présenter de nouveau, en tout ou en partie". It matters if a witness changes their account, or cannot testify again. The record notes the difference in part and reserves it.

### Bilingual pass

25 of 25 rules read in both languages: 17 rules agree, 7 differ in wording with a shared meaning, 1 is escalated (CC-669.2-5).

### Gap calls

Case law on good character evidence, similar names, reasonable notice, inability to continue and jury irregularities; Interpretation Act s. 25(1) on the weight of documents that are evidence of a fact; s. 795, which applies Part XX to summary conviction proceedings; Forms 44 and 45; ministerial designations; and jury practice before April 1, 1955 are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 19 December (25 rules, the same 8 fields plus the quotation: 222 ok, 3 contestable). On the 8 shared fields, 45 verdicts differ. No verdict here was changed after the comparison.

- **Flagged here, passed there (42):** every item above except the three in the next point.
- **Flagged in both, classed differently (3):** definition links on CC-669.1-1 and CC-669.2-4, and conditions on CC-669.2-5: wrong here, contestable there. On the links that run raised CC-2-JUSTICE only; this one adds CC-716-ACCUSED. On the conditions that run raised the French wording; this one finds the condition wrong on the English as well.
- **Flagged there, passed here:** none.

That run found that CC-669.3 "appropriately records" a difference between the versions. This run disagrees: the opening words of the English already cover trials with and without a jury. Both runs escalate s. 669.2(5).

One reader verdict was changed in adjudication: CC-669.2-5 statement, from wrong to contestable, because it records and reserves the main difference between the versions.

## Mechanical layers (run on main `f7178788`)

- Block tool: 25 rules, 7 override edges (2 internal), 52 definition links, 51 prose conditions, 0 typed formulas, 6 golden checks; all designation, commencement, repeal, quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcJuryPriorConvictionsJurisdiction` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 1 item, not a defect: "justice" on CC-667-1-a is matched inside the title "Youth Criminal Justice Act".

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
