# Cross-family verification: cc-mental-disorder-publication-orders

- **Block:** `cc-mental-disorder-publication-orders`, Criminal Code Part XX.1, ss. 672.501 and 672.5011 (claim #1425)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-ebd4af59`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 672.501(1) to (9), 10 rules; ss. 672.501(10) to 672.5011, 13 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (23 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

184 fields judged: **178 ok, 0 wrong, 2 missing, 4 contestable**. 3 escalations.

### Defects that change what a reader would take from the record

- **CC-672.501-8, statement (contestable; patterns 24, 84, 122):** paragraph (h) is "any other factor that the Review Board considers relevant" / "tout autre facteur qu’elle estime pertinent". The statement says "any other relevant factor". Either a fair compression, or the loss of the Board's own judgment in a mandatory duty. Paragraph (d) also loses "encouraging".
- **CC-672.501-3, conditions (contestable; pattern 65):** English lets "a victim or a witness" apply; French has "la victime ou le témoin intéressé". The record follows the English without noting the difference.

### Other defects

- **CC-672.501-1 and CC-672.501-2, amounts (missing x2; pattern 38):** "under the age of eighteen years" is right in the statements but not in amounts.
- **CC-672.501-11, actor (contestable; pattern 114):** "any person subject to the order", where the text has "Every person who fails to comply with an order". It could be confused with "the person who is the subject of an order" in s. 672.5011(1), who is the protected person.
- **CC-672.5011-1, overrides (contestable; no close pattern):** the edge for "unless the Review Board is of the opinion" targets this rule's own duty. That carve-out is already in the conditions, where docs/rule-shape.md puts it.

### Escalations (questions about what the law means)

- **CC-672.501-10-c, s. 672.501(10)(c):** is a person's identity protected apart from their role in the case? "could identify the person to whom the application relates as a victim or witness in the proceedings" against "permettrait d’établir l’identité de la victime ou du témoin". Already reserved in the record.
- **CC-672.5011-1 and CC-672.5011-3, ss. 672.5011(1) and (3) (one question, two rules):** what effect on privacy requires a hearing? "may affect the privacy interests" against "pourrait porter atteinte au droit à la vie privée". Already reserved in both records.

### Bilingual pass

23 of 23 rules read in both languages: 15 rules agree, 5 differ in wording with a shared meaning, 3 are escalated.

### Gap calls

The offences listed in subsection 486.4(1), the meaning of child sexual abuse and exploitation material in s. 163.1, and the general penalty in s. 787(1) are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna reading of 19 December (23 rules x 8 fields). 8 field verdicts differ:

- **We flag, that run passed (4):** CC-672.501-1 and CC-672.501-2 amounts, CC-672.501-11 actor, CC-672.5011-1 overrides.
- **That run flagged, we pass (4), all contestable there:** statements of CC-672.501-10-c, CC-672.5011-1, CC-672.5011-3 and CC-672.5011-4. Each records its EN/FR difference. We escalate the first three as questions of law and read CC-672.5011-4 as having a shared meaning.

Both runs find CC-672.501-3 conditions and CC-672.501-8 statement contestable. On CC-672.501-3 our blind reader noted the point only as guidance, and it was taken up on adjudication with that run in view. On CC-672.501-8 the grounds differ: that run cites paragraphs (b) and (c), this one (h) and (d). The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `be02815d`)

- Block tool: 23 rules, 11 override edges (9 to encoded rules), 49 defLinks, 0 typed formulas, 10 combinations, 8 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderPublicationOrders` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 1 item, not a defect: "subject to any conditions" (CC-672.501-9) describes the terms of an order, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
