# Cross-family verification: cc-mental-disorder-interprovincial-transfers

- **Block:** `cc-mental-disorder-interprovincial-transfers`, Criminal Code Part XX.1, ss. 672.86 to 672.89 (claim #1424)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-d2b08ef3`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. One blind reader (all 16 rules), a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (16 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

128 fields judged: **120 ok, 0 wrong, 0 missing, 8 contestable**. 4 escalations.

### Defects that change what a reader would take from the record

- **CC-672.87-b, conditions (contestable; pattern 65):** the record requires an "operative" s. 672.54(c) disposition. That follows the French, "qui est en cours de validité"; the English has only "any disposition made in respect of the accused under paragraph 672.54(c)". The record does not note the difference (see escalations).

### Other defects

- **CC-672.88-1-JURISDICTION and CC-672.89-1-JURISDICTION, kind (contestable x2; pattern 82):** applicationGate, though "has exclusive jurisdiction over the accused" reads as a direct grant of authority.
- **CC-672.88-1-JURISDICTION, overrides (contestable; pattern 113):** if it stays a gate, edges to ss. 672.5 and 672.81 to 672.84 are arguably needed.
- **CC-672.88-1-POWERS and CC-672.88-1-DUTIES, overrides (contestable x2; pattern 49):** both rely on "as if that Review Board had made the disposition", but only the sibling jurisdiction rule carries the deeming edge.
- **CC-672.87-a and CC-672.87-b, defLinks (contestable x2; pattern 18):** no link to CC-2-PERSON for "any person who is responsible for the custody of an accused" and "the person specified in the warrant". French uses "le responsable" in the first and "la personne désignée" in the second.

### Escalations (questions about what the law means)

- **CC-672.87-b, s. 672.87(b):** does the warrant authorize detention when no s. 672.54(c) order is in force, for example after a s. 672.58 treatment disposition? "any disposition made in respect of the accused" against "qui est en cours de validité". Not in the record.
- **CC-672.86-2.1, s. 672.86(2.1):** can an accused who is not in custody be transferred for custody alone? French adds "de garde"; English does not. Already reserved.
- **CC-672.88-1-DUTIES, s. 672.88(1):** "shall perform the duties" against "peut exercer toutes les attributions". Already reserved.
- **CC-672.89-1-DUTIES, s. 672.89(1):** "shall continue to perform the duties" against "peut continuer à exercer les attributions". Already reserved.

### Bilingual pass

16 of 16 rules read in both languages: 8 rules agree, 4 differ in wording with a shared meaning, 4 are escalated.

### Gap calls

The powers and duties in ss. 672.5 and 672.81 to 672.84 are outside the block. Whether an organization can hold the custody roles in s. 672.87 may turn on case law.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna reading of 19 December (16 rules x 8 fields). 16 field verdicts differ:

- **We flag, that run passed (8):** every field listed above.
- **That run flagged, we pass (8), all contestable there:** statement and conditions of CC-672.86-1, CC-672.86-2.1, CC-672.88-1-DUTIES and CC-672.89-1-DUTIES. Each statement reserves the EN/FR difference concerned. We escalate three of the four as questions of law; on CC-672.86-1 the statement reserves the officer wording, and we did not escalate it.

The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `be02815d`)

- Block tool: 16 rules, 5 override edges (2 resolved, 3 marked unencoded), 50 defLinks, 0 typed formulas, 3 combinations, 13 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderInterprovincialTransfers` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 2 items, neither a defect: "subject to any conditions" in s. 672.86(3)(b), flagged on CC-672.86-3 and CC-672.86-3-b, describes the terms of the order, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
