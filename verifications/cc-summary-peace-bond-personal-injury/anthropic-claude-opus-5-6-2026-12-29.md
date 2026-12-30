# Second reading: cc-summary-peace-bond-personal-injury

- **Block:** `cc-summary-peace-bond-personal-injury`, Criminal Code Part XXVII, ss. 810.1 and 810.2 (claim #1654)
- **Statement hash:** `stmt-0d539eb2`, the hash in the block's registry entry
- **Layer:** second-reading
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: the 26 rules for s. 810.1; B: the 23 rules for s. 810.2), each a fresh agent working from the packet, then adjudicated by the run agent. The operator's project notes, which load automatically, describe how earlier runs by this judge graded some recurring points; they say nothing about this block's verdicts.
- **Drafter's family:** not named in the block's registry entry on main, so this run is filed as a second reading. The report `lift-second-reading.md` on main says the drafting and review contexts of the lift both used OpenAI Codex GPT-6. That family differs from Anthropic, so a maintainer who accepts the report as the record can relabel this run as cross-family.
- **Date:** 29 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-29.json` (49 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

392 fields judged: **320 ok, 4 wrong, 57 missing, 11 contestable**. No escalations.

### Defects that change what a reader would take from the record

- **CC-810.1-5 and CC-810.2-8, statement (wrong x2; patterns 26, 95):** both cite "an undertaking under subsection 499(3)". Section 499 has no subsections in the pinned text, in either language; undertakings are varied or replaced under s. 502. Both also say that "consistent Part XVI provisions apply" through s. 795, which brings in Part XVI only "with respect to compelling the appearance of an accused before a justice". The interim release propositions and the citation of R. v. Penunsi are commentary on case law, not part of "Subsections 810(4) and (5) apply". This run did not check that case.
- **CC-810.1-5 and CC-810.2-8, overrides (missing x2; patterns 40, 101, 113) and defLinks (wrong x2; patterns 18, 20):** the gates have no `subjectTo` edges to 810(4) and 810(5). The only link, CC-785-PROCEEDINGS, is to a term these subsections do not use; they speak of "recognizances made under this section", and recognizance is not linked. For the same reason, the condition "The proceeding is under section 810.1" (or 810.2) is contestable.
- **CC-810.1-3.02-i and CC-810.2-4.1-g, conditions (missing x2; patterns 31, 35, 46):** the prerequisite "if a condition of the recognizance requires the defendant to abstain" is in the statement only.
- **CC-810.1-3.02-h and CC-810.2-4.1-f, conditions (contestable x2; pattern 35):** "if that person has reasonable grounds to believe that the defendant has breached a condition" is in the statement only; it may limit the later demand, not the judge's power.
- **Amounts (missing x9; patterns 38, 123):** the 12-month and two-year ceilings and the age of 18 are right in the text but not in the amounts field: CC-810.1-1, -3, -3.01, -3.1, -3.02-a and -3.02-b; CC-810.2-3, -3.1 and -4.

### Other defects

- **Definition links (missing x44; pattern 18):** CC-2-RECOGNIZANCE on 43 of these rules, and on the two gates above. CC-752-SERIOUS on CC-810.2-1 ("as that expression is defined in section 752"). CC-2-PRISON on CC-810.1-3.1, CC-810.1-5-FORM-23, CC-810.2-4 and CC-810.2-8-FORM-23. CC-2.1 (firearms terms) and CC-4-3 (possession) on the firearms rules of both sections. The record for recognizance, in `cc-summary-appeal-procedure`, carries a condition naming only ss. 825(a) and 828(3), which is narrower than s. 2; another block already links to it, and the condition is a point for that block.
- **CC-810.1-3.1 and CC-810.2-4, statement (contestable x2; pattern 95):** the last sentence calls the youth disposition "an external dependency", which describes the encoding.
- **CC-810.1-3.1, CC-810.2-4 and the two FORM-23 rules, conditions (contestable x4; pattern 66):** "The adult Code disposition applies" is not in the provision, though the Youth Criminal Justice Act supports it.
- **CC-810.2-5.2, statement (contestable; pattern 24):** "the firearm possession condition" is narrower than "a condition described in subsection (5)".

### Escalations (questions about what the law means)

None. Sixteen rules differ in wording between English and French with a shared meaning. One was considered and withdrawn: "the correctional authority of a province" / "les autorités correctionnelles de la province" in ss. 810.1(3.05) and 810.2(6), where the French can be read as the province concerned and the English allows the same.

### Bilingual pass

49 of 49 rules read in both languages: 33 rules agree, 16 differ in wording with a shared meaning, 0 are escalated.

### Gap calls

The s. 84(1) firearms definitions (CC-2.1 carries only the cross-reference); the bodily substances and designations under s. 810.3 and SOR/2014-304; the content of Forms 23 and 51; the Youth Criminal Justice Act dispositions; and the interim release provisions of Part XVI. The transitional clause for the 2026 amendment of s. 810.1 (2026, c. 19, s. 118) was checked; no record contradicts it.

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **Google Gemini (gemini-helium-medium), 21 December:** 386 ok, 6 contestable. 70 fields differ. All six fields it graded contestable are also not ok here: the statements of CC-810.1-5 and CC-810.2-8, for the case law; and the conditions of CC-810.1-3.02-h, CC-810.1-3.02-i, CC-810.2-4.1-f and CC-810.2-4.1-g. This run grades four of them wrong or missing. Its report lists s. 499(3) as a gap, outside the block, without noting that the subsection does not exist.
- **OpenAI Codex GPT-6 (Steward), 18 December, corrective reread:** cleared the block. It accepted the two interim-procedure statements and says "Subsection 499(3) undertaking review remains an external dependency". This run disagrees: the pinned text has no such subsection.

Changed in adjudication, to grade twin provisions alike and match this judge's other runs: the definition links of CC-810.1-5 and CC-810.2-8 went from missing to wrong; the statements of CC-810.1-3.1 and CC-810.2-4 and the conditions of CC-810.1-3.02-h went from ok to contestable; and one bilingual escalation was withdrawn.

## Mechanical layers (run on main `feedec4e`)

- Block tool: 49 rules, 2 override edges (both internal), 74 definition links, 86 prose conditions, 0 typed formulas; the tool exits 0 and regenerates the committed files unchanged.
- `lake build CaLaw.Rules.CcSummaryPeaceBondPersonalInjury` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
