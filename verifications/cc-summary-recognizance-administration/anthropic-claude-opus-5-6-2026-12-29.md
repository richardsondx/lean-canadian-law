# Second reading: cc-summary-recognizance-administration

- **Block:** `cc-summary-recognizance-administration`, Criminal Code Part XXVII, ss. 810.21 to 811.1 (claim #1612)
- **Statement hash:** `stmt-e8ffc574`, the hash in the block's registry entry
- **Layer:** second-reading
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: the 21 rules from s. 810.21(1) to s. 810.3(3); B: the 25 rules from s. 810.3(4) to s. 811.1(4)), each a fresh agent working from the packet, then adjudicated by the run agent. The operator's project notes, which load automatically, describe how earlier runs by this judge graded some recurring points; they say nothing about this block's verdicts.
- **Drafter's family:** not named in the block's registry entry on main, so this run is filed as a second reading. The report `lift-second-reading.md` on main gives the drafting family of the lift as OpenAI GPT-6 Codex, and `source.md` says OpenAI Codex GPT-6 prepared the source packet. That family differs from Anthropic, so a maintainer who accepts those as the record can relabel this run as cross-family.
- **Date:** 29 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-29.json` (46 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

368 fields judged: **320 ok, 4 wrong, 23 missing, 21 contestable**. 6 escalations.

### Defects that change what a reader would take from the record

- **CC-810.5-2, statement and conditions (wrong x2; patterns 24, 53):** the text is a range: "any of subsections 486.4(1) to (3)" / "l’un des paragraphes 486.4(1) à (3)". The statement narrows it to "subsection 486.4(1), (2) or (3)", and the condition counts "five listed subsections". Subsections 486.4(2.1) and (2.2), on victims under 18 where the offence is not one listed in subsection (1), are in force and fall inside the range. On the record, breach of such an order is not an offence. With s. 486.5(1) and (2) there are seven subsections.
- **CC-810.3-3, CC-810.3-4 and CC-810.4-1, conditions (missing x3; patterns 33, 35):** the carve-outs are not in the conditions: "except in accordance with the designations and specifications made under subsection (1)"; "unless the samples are reasonably expected to be used as evidence"; "except for the purpose of determining whether a defendant is complying". The statements and edges carry them.
- **CC-810.4-4 and CC-811.1-3, conditions (missing x2; patterns 33, 34, 35):** the offence's trigger, "contravenes subsection (1) or (2)", and the gate's own test, "before the trial, given reasonable notice and a copy of the certificate", are not recorded.
- **CC-810.22-2, overrides (missing; patterns 40, 124):** "The transfer may be granted only with" / "ne peut être transférée" limits the power in s. 810.22(1), encoded in this block, but has no edge to it.
- **CC-810.21-2 and CC-810.5-1, overrides (missing x2; patterns 40, 101, 113):** "sections 714.1 to 714.8 and Part XXII.01 apply" and "Sections 486 to 486.5 and 486.7 apply" have no `subjectTo` edges to the provisions they apply.
- **CC-810.3-6-FIRST and CC-810.3-6-LATER, amounts (missing x2; pattern 38):** 24 hours and seven days are right in the statements but are not in the amounts field.
- **CC-810.3-6, conditions (contestable; pattern 35):** "a condition in the quoted list" points to a list that is only in the statement.

### Other defects

- **Notes about the encoding inside statements (wrong x2; pattern 95):** CC-810.3-4 ("The regulation's one-year period is checked only within its express scope") and CC-811-b ("The general summary penalty under section 787 remains external to this slice"). The law in both statements is otherwise right.
- **Definition links (missing x13; pattern 18):** CC-2-RECOGNIZANCE on CC-810.3-4, CC-810.4-1, CC-810.4-2, the three s. 810.4(3) rules, the three s. 811 rules, CC-811.1-1 and CC-811.1-1-PROOF; CC-2-AUDIO and CC-2-VIDEO on CC-810.21-1; CC-785-TRIAL on CC-811.1-3. The record for recognizance, in `cc-summary-appeal-procedure`, carries a condition naming only ss. 825(a) and 828(3), which is narrower than s. 2; another block already links to it, and the condition is a point for that block.
- **CC-810.3-1-a to -h, CC-810.3-2-a and -b, overrides (contestable x10; patterns 49, 64):** "subject to the regulations" is an edge on the opening words but only a condition on each paragraph.
- **CC-810.3-3, overrides and defLinks (contestable x2; pattern 20):** the exception edge targets a description of the rule's own prohibition; the CC-2-PERSON link may be surplus, since the text is passive.
- **CC-810.3-1, CC-810.3-2-a, CC-810.3-2-b and CC-810.3-5-a, statement (contestable x4; pattern 95):** the sentence on what SOR/2014-304 omits is accurate, but may be commentary.
- **CC-810.3-1, CC-811.1-1 and CC-811.1-1-PROOF, kind (contestable x3; patterns 82, 111):** applicationGate, for text that says "shall ... designate", "is admissible in evidence" and "is proof of the statements".
- **CC-811.1-1, conditions (contestable; pattern 66):** the notice requirement of subsection (3) is repeated here.

### Escalations (questions about what the law means)

The records already note both points.

- **CC-810.22-2:** where the two divisions are in different provinces and the Attorney General of Canada consented to the information, is one consent enough? English joins the two with "or". French makes each a separate requirement: "a) qu’avec le consentement" and "b) qu’avec le consentement".
- **CC-810.3-2-a, CC-810.3-2-b, CC-810.3-6, CC-810.3-6-FIRST and CC-810.3-6-LATER (one question, five entries):** do these provisions reach a s. 810.03 recognizance? Both languages cite paragraphs 810.03(7)(g) and (h), which do not exist; the sampling conditions are paragraphs 810.03(6)(g) and (h).

### Bilingual pass

46 of 46 rules read in both languages: 43 rules agree, 2 differ in wording with a shared meaning, 1 is escalated (CC-810.22-2).

### Gap calls

The s. 2 definition of territorial division (no encoded record); SOR/2014-304 and provincial designations under it; the content of Form 51; ss. 486 to 486.7, 714.1 to 714.8 and Part XXII.01; the analyst designation in s. 320.4; and the summary conviction penalty in s. 787.

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **Google Gemini (gemini-helium-medium), 21 December:** 363 ok, 5 contestable. 50 fields differ. It passed 45 of the 48 fields that are not ok here, including both fields of CC-810.5-2. The other three (the amounts of CC-810.3-6-FIRST and CC-810.3-6-LATER, the conditions of CC-810.4-4) it graded contestable and this run grades missing. It also graded the conditions of CC-810.22-2-a and CC-810.22-2-b contestable, for leaving out the transfer context; they are ok here, because CC-810.22-2 records it.
- **OpenAI Codex GPT-6 (Steward), 18 December, corrective reread:** cleared 216 fields on 27 revised records; the other 19 were unchanged. It publishes no verdict by field.

Changed in adjudication, to grade like cases alike: the conditions of CC-810.3-3 went from ok to missing, and the statement of CC-811-b from ok to wrong.

## Mechanical layers (run on main `feedec4e`)

- Block tool: 46 rules, 11 override edges (3 internal), 60 definition links, 84 prose conditions, 0 typed formulas; the tool exits 0 and regenerates the committed files unchanged.
- `lake build CaLaw.Rules.CcSummaryRecognizanceAdministration` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 1 item, adjudicated: "in the absence of evidence to the contrary" in s. 811.1(1) is on the edge of CC-811.1-1-PROOF, the rule that states the proof effect.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
