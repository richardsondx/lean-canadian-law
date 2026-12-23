# Cross-family verification: cc-mental-disorder-disposition-terms

- **Block:** `cc-mental-disorder-disposition-terms`, Criminal Code Part XX.1, ss. 672.54 to 672.57 (claim #1446)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-7d9e1826`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 672.54 to 672.542, 12 rules; ss. 672.55 to 672.57, 10 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (22 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

176 fields judged: **167 ok, 1 wrong, 2 missing, 6 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **CC-672.54-a, conditions (contestable; pattern 31):** the chapeau limit "necessary and appropriate in the circumstances" / "nécessaire et indiquée dans les circonstances" is absent, though CC-672.54-b and CC-672.54-c both carry it. Reading A: it governs all three paragraphs and belongs here too. Reading B: where the accused is not a significant threat, an absolute discharge is itself the necessary disposition. Which is right may turn on case law, which this run did not check.

### Other defects

- **CC-672.55-1-CONDITION, overrides (wrong; no close pattern):** the edge targets a description marked targetEncoded false. The bar it excepts from, "No disposition made under section 672.54 shall direct that any psychiatric or other treatment of the accused be carried out", is s. 672.55(1), encoded in this block as CC-672.55-1-DIRECTION. The kind and direction are right.
- **Quantities not in amounts (missing x2; pattern 38):** CC-672.5401 ("under the age of 18 years") and CC-672.56-2-b-BOARD ("for a period exceeding seven days"). Both are right in the prose.
- **Other contestable x5:**
  - CC-672.57-FORM kind: permission follows "which may be in Form 49"; French "selon la formule 49" reads as part of the duty.
  - CC-672.56-1.1 overrides (patterns 113, 124): no edge back to the encoded delegation power in s. 672.56(1).
  - CC-672.5401 defLinks (pattern 20): CC-2-PERSON adds Her Majesty and organizations, which have no age.
  - CC-672.542-a-PLACE and CC-672.542-b defLinks (pattern 18): terms in the chapeau ("any person, particularly a victim") that the parent record links and these branches do not.

### Escalations (questions about what the law means)

- **CC-672.56-1.1, s. 672.56(1.1):** do the s. 672.64(3) restrictions apply to a direction that only increases restrictions? "any direction" against "Le pouvoir d’assouplir". Already reserved in the record.
- **CC-672.57-FORM, s. 672.57:** must the warrant follow Form 49? "which may be in Form 49" against "selon la formule 49". Already reserved in the record.

### Bilingual pass

22 of 22 rules read in both languages: 11 rules agree, 9 differ in wording with a shared meaning, 2 are escalated.

### Gap calls

'Justice system participant' (s. 2) has no encoded record that we found. The restrictions in s. 672.64(3), the general rule on forms in s. 849(1), and case law on whether an absolute discharge is compulsory are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 19 December, which passed all 176 fields. 9 field verdicts differ, all flagged here and passed there: every field listed above.

That run also reserved the point on s. 672.56(1.1), and the point on s. 672.542 ("or" against "tout ou partie"), which we read as having a shared meaning. The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `e11f1337`)

- Block tool: 22 rules, 4 override edges (0 resolved, 4 marked unencoded), 101 defLinks, 0 typed formulas, 4 combinations, 17 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderDispositionTerms` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 4 items, none a defect: "subject to such conditions" in s. 672.54(b) and (c), flagged on three rules, describes the terms of the disposition, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
