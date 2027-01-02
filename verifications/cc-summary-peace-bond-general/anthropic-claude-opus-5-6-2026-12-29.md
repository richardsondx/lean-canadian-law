# Second reading: cc-summary-peace-bond-general

- **Block:** `cc-summary-peace-bond-general`, Criminal Code Part XXVII, ss. 810 and 810.01 (claim #1591)
- **Statement hash:** `stmt-1c42026e`, the hash in the block's registry entry
- **Layer:** second-reading
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: the 22 rules for s. 810; B: the 20 rules for s. 810.01), each a fresh agent working from the packet, then adjudicated by the run agent. The operator's project notes, which load automatically, describe how earlier runs by this judge graded some recurring points; they say nothing about this block's verdicts.
- **Drafter's family:** not named in the block's registry entry on main, so this run is filed as a second reading. The report `steward-run.md` on main, and claim #1591, say the drafting ran in OpenAI Codex GPT-6. That family differs from Anthropic, so a maintainer who accepts those as the record can relabel this run as cross-family.
- **Date:** 29 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-29.json` (42 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

336 fields judged: **265 ok, 5 wrong, 43 missing, 23 contestable**. No escalations.

### Defects that change what a reader would take from the record

- **CC-810.01-7, overrides (missing; patterns 40, 101, 113) and defLinks (wrong; patterns 18, 20):** "Subsections 810(4) and (5) apply" / "Les paragraphes 810(4) et (5) s’appliquent" gates two provisions encoded in this block, but there is no `subjectTo` edge to either. The only link, CC-785-PROCEEDINGS, is to a term the subsection does not use; it speaks of "recognizances made under this section", and recognizance is not linked. The statement's "Apply only" is contestable: the text does not say "only".
- **CC-810-5, overrides (missing; patterns 101, 113):** "The provisions of this Part apply" / "La présente partie s’applique" has no `subjectTo` edge to this Part.
- **CC-810-3, CC-810-3.01, CC-810.01-3, CC-810.01-3.1 and CC-810.01-4, amounts (missing x5; patterns 38, 123):** the ceilings of 12 months and two years are right in the statements but are not in the amounts field.
- **CC-810-3.02-b, -c and CC-810.01-4.1-f, -g, conditions (contestable x4; pattern 48, the second entry with that number):** the demander's "reasonable grounds to believe that the defendant has breached a condition of the recognizance", and service of the "notice in Form 51", are listed as conditions of the court's power to impose the sampling term. In the text they govern the later sample. A comment in `CaLaw/Rules.lean` says the typed gates "cover operating the sample conditions", which supports the other reading.
- **CC-810-1, conditions (contestable; pattern 35):** "any person who fears on reasonable grounds" needs an actual fear as well as reasonable grounds; the condition lists only the grounds.
- **CC-810-3.2-a and -b, conditions (contestable x2; pattern 31):** the test "whether it is desirable, in the interests of the safety of the informant, of the person on whose behalf the information was laid or of that person’s intimate partner or child" is reduced to "is considered under subsection 810(3.2)".

### Other defects

- **Definition links (missing x36; pattern 18):** s. 2 and other general terms are used without a link to the encoded record. CC-2-RECOGNIZANCE is missing on 33 of these rules, and on CC-810.01-7. CC-2-JUSTICE is missing on 18 s. 810 rules. CC-2-INTIMATE-PARTNER is missing on CC-810-1-a, -3.2, -3.2-a and -3.2-b; CC-2-PROP on CC-810-1-a; CC-2-PRISON on CC-810-3.01, CC-810-4 and CC-810.01-4; CC-2-PO on CC-810-3.02-b and CC-810.01-4.1-f; CC-2.1 (firearms terms) on CC-810-3.1, -3.1-ADD-CONDITION, -3.11-b, CC-810.01-5, -5-ADD-CONDITION and -5.1; CC-4-3 (possession) on CC-810-3.1, -3.1-ADD-CONDITION and -3.11-a, and arguably on CC-810.01-5 and -5.1. The link from CC-810.01-4.1 to CC-810.01-8-AG is arguably surplus. The record for recognizance, in `cc-summary-appeal-procedure`, carries a condition naming only ss. 825(a) and 828(3), which is narrower than s. 2; another block already links to it, and the condition is a point for that block.
- **Notes about the encoding inside statements (wrong x4; pattern 95):** CC-810-3 ("This slice records those provisions as dependencies"), CC-810-4 ("The form itself is outside the slice"), CC-810-3.1-ADD-CONDITION and CC-810.01-5-ADD-CONDITION ("Relevant definitions are recorded as external dependencies under sections 2 and 84"). The last two also say "Section 84(1) defines terms for Part III" without s. 2.1, which carries those terms across the Act. The law in all four statements is otherwise right.
- **Amendment history or pointers inside statements (contestable x5; pattern 95):** CC-810-1-b, CC-810-3.1, CC-810.01-5, CC-810-1-a and CC-810-3.2.
- **Bare "Require" (contestable x6):** the statements of CC-810-3.02-a to -c and CC-810.01-4.1-e to -g open with "Require", while the chapeau says "may add" / "peut"; the kind field does say power.
- **CC-810-3.01 and CC-810.01-4, conditions (contestable x2; pattern 66):** the Youth Criminal Justice Act limit is listed as a condition, though it is not in the provision.
- **CC-810-3.02 and CC-810.01-4.1, conditions (contestable x2; pattern 35):** "any reasonable conditions" is in the statement but not in the conditions.

### Escalations (questions about what the law means)

None. Eight rules differ in wording between English and French with a shared meaning; the statements already set out the differences that matter.

### Bilingual pass

42 of 42 rules read in both languages: 34 rules agree, 8 differ in wording with a shared meaning, 0 are escalated.

### Gap calls

The s. 2 definitions of criminal organization offence, explosive substance and territorial division, and the s. 84(1) firearms definitions (CC-2.1 carries only the cross-reference); the meaning of "child" in s. 810(1)(a); the bodily substances and designations under s. 810.3 and SOR/2014-304; the content of Forms 23, 32 and 51; and the transitional rule in 2024, c. 22, s. 8, which deems some earlier informations under s. 810(1) to have been laid under s. 810.03(1).

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **Google Gemini (gemini-helium-medium), 21 December:** 335 ok, 1 contestable. 71 fields differ. It passed 70 of the 71 fields that are not ok here. On the other, the definition links of CC-810.01-4.1, it noted the surplus Attorney General link and graded the field contestable; this run grades it missing because recognizance is not linked.
- **OpenAI Codex GPT-6 (Steward), 17 December, final reading:** passed every field it reports (294; its file has no entry for one of the eight fields on each rule). 66 of those differ from this run.
- **OpenAI Codex GPT-6 (Steward), 17 December, corrective reading:** passed all 64 fields of eight revised records. They include three of the four statements this run marks wrong (CC-810-3, CC-810-3.1-ADD-CONDITION and CC-810.01-5-ADD-CONDITION).

Changed in adjudication, to grade like cases alike across the two readers and with this judge's earlier runs: the conditions of CC-810-3.02-b and -c went from wrong to contestable; the statements of CC-810-3, CC-810-3.1-ADD-CONDITION and CC-810.01-5-ADD-CONDITION went from contestable to wrong and that of CC-810-4 from ok to wrong; and the statements of CC-810-1-a, CC-810-3.02-a to -c, CC-810-3.1, CC-810-3.2 and CC-810.01-5 and the conditions of CC-810-1 went from ok to contestable.

## Mechanical layers (run on main `feedec4e`)

- Block tool: 42 rules, 1 override edge (internal), 70 definition links, 55 prose conditions, 0 typed formulas; the tool exits 0 and regenerates the committed files unchanged.
- `lake build CaLaw.Rules.CcSummaryPeaceBondGeneral` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
