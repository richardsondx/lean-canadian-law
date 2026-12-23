# Cross-family verification: cc-preliminary-inquiry-jurisdiction

- **Block:** `cc-preliminary-inquiry-jurisdiction`, Criminal Code Part XVIII, ss. 535 to 536.2 (claim #1342)
- **Statement hash:** `stmt-b7244971`, the hash in the block's registry entry (the parent claim carries `stmt-e2cc059e`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: 12 rules, ss. 535 to 536(4.3); B: 13 rules, ss. 536(5) to 536.2), each a fresh agent working from the packet, then adjudicated by the run agent. The operator's project notes, which load automatically, told the readers how earlier runs by this judge grade editorial sentences; they say nothing about this block's verdicts.
- **Drafter's family:** OpenAI Codex, recorded in the block's registry entry on main, in the first of the 17 December second-reading `verifications` entries ("OpenAI Codex GPT-6 Luna (same family; not cross-family credit)"). The entry has no separate drafter field, and the 21 December Google Gemini run filed itself as a second reading for that reason; a maintainer who agrees with that should relabel this run too. Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (25 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

200 fields judged: **133 ok, 25 wrong, 38 missing, 4 contestable**. 5 escalations.

### Defects that change what a reader would take from the record

- **CC-536-5, conditions (missing):** the province is not identified. The text gives jurisdiction to "any justice having jurisdiction in the province where the offence with which the accused is charged is alleged to have been committed"; the actor field says only "the province", and only the statement says which one.
- **CC-536-3 and CC-536.1-4.2, conditions (missing x2; patterns 35, 87):** each rule has branches with their own triggers, and the triggers are only in the statement: "where the justice is not a provincial court judge", "where the justice is a provincial court judge", "if the accused does not plead guilty"; and in Nunavut "if the accused is before a justice of the peace", "if the accused is before a judge", "if the accused elects to be tried by a judge without a jury".
- **CC-536-4.1, 536-4.11, 536-4.12, 536.1-4, 536.1-4.01 and 536.1-4.02, conditions (missing x6; patterns 35, 87):** the second endorsement is required only "if the accused is in custody, on the warrant of remand". That limit is in the statement alone.
- **CC-536.1-4.01, actor and statement (contestable and wrong; pattern 65):** English puts the duty on "the justice or judge"; French puts it on "le juge de paix" alone. The label "(English wording)" hints at a difference, but the record never says what the French provides.
- **CC-535 and CC-535-OTHER, conditions (contestable x2; pattern 24):** the record adds "applying the maximum legally applicable to the accused". Neither version says so: "punishable by 14 years or more of imprisonment" / "passible d’un emprisonnement de quatorze ans ou plus". It may well be the right reading, but it is presented as if enacted.
- **CC-536.1-6, overrides (missing; patterns 53, 80):** "This section, and not section 536, applies" displaces all of section 536. The one edge goes to the bare label 536, so none of the encoded subsections of section 536 is reached.

### Other defects

- **All 25 statements (wrong; pattern 95):** each ends with "Marked gap: this rule records the statutory text in prose; it does not resolve transition law or external procedural dependencies." That is drafting commentary, not law, and it names no specific gap. It has no legal effect. It is the only defect in 22 of the 25; the others are CC-536.1-4.01 above and CC-536-4.2 and 536.1-4.1, which do not record the French wording escalated below.
- **Amounts (missing x12; pattern 38):** the 14-year threshold on CC-535, 535-OTHER, 536-2, 536-2.1, 536-4, 536-4.11, 536.1-2, 536.1-2.1, 536.1-3 and 536.1-4.01, and "two or more persons" on CC-536-4.2 and 536.1-4.1, are stated in the rules but not in amounts.
- **Definition links (missing x16; pattern 18):** CC-2-JUSTICE, encoded in cc-jury-prior-convictions-jurisdiction, on every rule that uses the s. 2 term "justice": all twelve rules of ss. 535 and 536 that name the justice, and CC-536.1-3, 536.1-4, 536.1-4.01 and 536.1-4.02. The definition matters because it takes in both a justice of the peace and a provincial court judge. The existing links are right.
- **CC-536.1-4.2, actor (contestable; pattern 43):** two people with different duties share one actor field: "the justice of the peace shall remand the accused" and "the judge shall".

### Escalations (questions about what the law means)

- **CC-535 and CC-535-OTHER (one question):** is "punishable by 14 years or more of imprisonment" measured by the offence as it stands, or by the most this accused could be sentenced to, for example where the maximum was raised after the alleged offence? The block's own source note cites *R. v. Archambault*, 2024 SCC 35, on this; case law was not checked here.
- **CC-536-4.2 and CC-536.1-4.1 (one question):** does one accused's request bring an inquiry for a co-accused who is charged separately in the same information? English requires persons "jointly charged in an information"; French says "font l’objet d’inculpations énoncées dans la même dénonciation".
- **CC-536.1-4.01:** must a judge in Nunavut endorse the information, or only a justice of the peace? English: "the justice or judge shall endorse". French: "le juge de paix inscrit sur la dénonciation", though its opening words cover an accused before either.

### Bilingual pass

25 of 25 rules read in both languages: 16 rules agree, 6 differ in wording with a shared meaning, 3 are escalated (CC-536-4.2, CC-536.1-4.01, CC-536.1-4.1).

### Gap calls

The list of offences in s. 469; the request periods set by rules of court; the s. 2 definitions of territorial division and writing, which have no record in the repository; which judge is meant by "judge" in Nunavut; who endorses under s. 536.1(4.02) when the accused is before a judge, since both versions name only the justice; and the reach of the 2019 amendments (2019, c. 25) to earlier charges. No 2026 amending Act touches these sections.

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **Google Gemini Helium Medium, 21 December:** 196 ok and 4 contestable. This run found the same four points: the added words on CC-535 and CC-535-OTHER, and the French actor on CC-536.1-4.01 (actor and statement). The statement is graded wrong here rather than contestable, because of the closing sentence as well. The other 63 verdicts that are not ok differ from it. Two of them, the missing CC-2-JUSTICE links and the bare edge to section 536, it recorded as gap calls rather than defects.
- **OpenAI Codex GPT-6 (Steward), 17 December (same family as the drafter):** 25 rules, all passed. It shares six fields with this run (kind, actor, statement, conditions, overrides, defLinks), and all 55 verdicts here that are not ok in those fields differ from it. It treats the maximum "applicable to the accused" as the settled reading, citing case law; this run marks it contestable because the record does not say where the words come from.
- **OpenAI Codex GPT-6 Luna, 17 December (two runs, same family as the drafter):** the first passed all 168 fields of an earlier 24-rule draft; the second found no definite error in the current 25 rules and suggested longer quotations.

Changed in adjudication, to treat like wording alike: the escalations on CC-536-4.1 and 536-4.11 ("whether" against "le cas échéant") were withdrawn as shared meaning, as the other reader had it on CC-536.1-4; and CC-536.1-4.1 was escalated to match CC-536-4.2. No field's class changed.

## Mechanical layers (run on main `7b852423`)

- Block tool: 25 rules, 7 override edges (none resolved, 7 marked unencoded), 14 definition links, 28 prose conditions, 0 typed formulas; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.PreliminaryInquiryJurisdiction` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 7 items, all adjudicated: the word "deemed" where the text refers back to an election already deemed by words on an edge in this block, or by paragraph 565(1)(a), which is outside it. No further edge is needed.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
