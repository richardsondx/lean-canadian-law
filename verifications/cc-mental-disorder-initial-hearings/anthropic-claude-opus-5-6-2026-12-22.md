# Cross-family verification: cc-mental-disorder-initial-hearings

- **Block:** `cc-mental-disorder-initial-hearings`, Criminal Code Part XX.1, ss. 672.45 to 672.49 (claim #1431)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-915bad14`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. One blind reader (all 17 rules), a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (17 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

136 fields judged: **132 ok, 0 wrong, 2 missing, 2 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

None. No field is wrong, and all five time limits in s. 672.47 are recorded in amounts.

### Other defects

- **CC-672.46-1 and CC-672.46-2, defLinks (missing x2; pattern 18):** both use "release order" / "ordonnance de mise en liberté", a s. 2 term with an encoded record, CC-2-RELEASE-ORDER (cc-summary-appeal-procedure), and neither links it.
- **CC-672.46-2, statement (contestable; pattern 84):** "make an appropriate detention or release order" drops whose judgment that is. The text has "that the court considers to be appropriate in the circumstances" / "qu’il juge indiquée".
- **CC-672.45-1.1, conditions (contestable; patterns 31, 35):** no condition states the qualifying verdict ("following the verdict" / "après le prononcé du verdict"), though the two s. 672.45(1) rules do. It may come in through "a hearing under subsection (1)".

### Escalations (English and French differ in a way that can change the result)

- **CC-672.46-2, s. 672.46(2):** what must be shown before the court may replace the continued instrument? "on cause being shown" against "si la nécessité lui en est démontrée". Already reserved in the record.
- **CC-672.49-2, s. 672.49(2):** which document must be copied? "a disposition made pursuant to section 672.47" against "une ordonnance de renvoi en vertu de l’article 672.47". Already reserved in the record.

### Bilingual pass

17 of 17 rules read in both languages: 13 rules agree, 2 differ in wording with a shared meaning, 2 are escalated.

### Gap calls

The s. 2 definitions of appearance notice, summons and undertaking had no encoded record in the packet's list. Whether the French s. 672.49(2) was meant to reach orders under s. 672.48 is a question of enactment history, outside the packet.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 19 December (17 rules x 8 fields). 9 field verdicts differ:

- **We flag, that run passed (3):** CC-672.45-1.1 conditions, and the definition links of CC-672.46-1 and CC-672.46-2.
- **That run flagged, we pass (6), all contestable there:** statements of CC-672.45-1.1, CC-672.48-2-COURT-VERDICT and CC-672.49-2; conditions of CC-672.46-2, CC-672.49-1 and CC-672.49-2. Five concern an EN/FR difference that the record reserves or that leaves a shared meaning. On CC-672.49-1, "continue to be detained in a hospital" supports the existing detention that the record states.

Both runs find the CC-672.46-2 statement contestable, on different grounds. The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `e03dc7ee`)

- Block tool: 17 rules, 8 override edges (6 to encoded rules), 76 defLinks, 0 typed formulas, 8 combinations, 10 golden theorems; all bilingual deadline, quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderInitialHearings` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
