# Cross-family verification: cc-attendance-evidence-a

- **Block:** `cc-attendance-evidence-a`, Criminal Code Part XXII, ss. 709 to 713.1 (claim #1319)
- **Statement hash:** `stmt-bb984339`, the hash in the block's registry entry
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. One blind reader (all 11 rules), a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** Google Gemini (`google/gemini-4-neon`), recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("blind bilingual second reading (same family): Google Gemini (google/gemini-4-neon) subagent reading Google Gemini (google/gemini-4-neon) draft"). The rules were corrected on 17 December in an OpenAI Codex GPT-6 context, recorded in the second entry. Neither is Anthropic. Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (11 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

88 fields judged: **75 ok, 0 wrong, 8 missing, 5 contestable**. 0 escalations.

### Defects that change what a reader would take from the record

- **AEA-711, statement and conditions (missing x2; patterns 24, 119):** both leave out "as the case may be" / "selon le cas". The Act asks whether the side entitled to cross-examine had the chance: "the accused or his counsel, or the prosecutor or his counsel, as the case may be, had or might have had full opportunity to cross-examine the witness". As recorded, the chance given to the side that applied for the evidence would be enough.
- **AEA-710-1, conditions (missing; patterns 35, 87):** the two situations that allow an application to a provincial court judge are only in the statement: "the accused is before a provincial court judge presiding over a preliminary inquiry under Part XVIII", or "is to be tried by a provincial court judge acting under Part XIX or XXVII". The typed condition does not test them either. They limit that one forum, not the whole rule.
- **AEA-712-1, conditions (missing; patterns 35, 87):** the same gap for witnesses out of Canada, along with "before which the accused is to be tried" in paragraph (a).

### Other defects

- **Definition links (missing x4; pattern 18):** CC-2-COUNSEL and CC-2-PROSECUTOR on AEA-711; CC-2-COUNSEL on AEA-713-1 and AEA-713-1-SAVING; CC-2-SUPERIOR-CRIMINAL-COURT on AEA-712-1.
- **AEA-710-2, defLinks (contestable; pattern 20):** the link to provincial court judge may be surplus; s. 710(2) says only "may be granted".
- **AEA-713-1-SAVING and AEA-713.1, overrides (contestable x2; pattern 75):** the edges name the exclusion that is set aside. docs/rule-shape.md has a saving name what it preserves, here admission under ss. 711 and 712(2), both encoded in this block.
- **AEA-709-2, kind (contestable; patterns 14, 103):** a deeming rule ("is deemed to have been made at the trial") recorded as a gate; docs/rule-shape.md says these are usually definitions.
- **AEA-713-2, actor (contestable; pattern 48):** the order is named as the one who owes the duty ("An order for the taking of evidence by commission shall indicate"). The person bound is the judge who makes it.

### Escalations (questions about what the law means)

None.

### Bilingual pass

11 of 11 rules read in both languages: 7 rules agree, 4 differ in wording with a shared meaning, 0 are escalated.

### Gap calls

Which rules about decisions made at trial, such as appeal rights, attach to a decision deemed made there (s. 709(2)); the s. 2 definitions of court of criminal jurisdiction and territorial division, which have no record in the repository; whether "before which the accused is to be tried" in s. 712(1)(a) also limits the superior court; what counts as reasonable notice, a full opportunity to cross-examine and a registered medical practitioner; and foreign evidence law are outside the block.

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **OpenAI Codex GPT-6 (Steward), 17 December:** 11 rules, all passed. It shares six fields with this run (kind, actor, statement, conditions, overrides, defLinks), and all 13 verdicts here that are not ok differ from it. On s. 711 it read the rule as keeping the opportunity of "the applicable party or counsel"; the words of the record do not say that, though the comment on the typed condition does. On s. 710(1) the lift reading of the same day notes that the forum limits "remain in the statements".
- **Google Gemini 4 Neon, 16 December (same family as the drafter):** 10 rules, before s. 713(1) was split in two; no substantive finding. Its two wording notes on ss. 710(1)(a) and 713.1 match the shared-meaning notes here.

Both versions of the statute were read at the pinned date, 18 July 2026, as in the Steward reading. The Gemini reading gives 29 October 2026 as its source date; whether the text changed between those dates was not checked.

No reader verdict was changed in adjudication.

## Mechanical layers (run on main `d299c329`)

- Block tool: 11 rules, 3 override edges (0 internal), 4 definition links, 17 prose conditions, 0 typed formulas, 3 combinations; all quote, override-words, section and link checks pass.
- `lake build CaLaw.Rules.CcAttendanceEvidenceA` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
