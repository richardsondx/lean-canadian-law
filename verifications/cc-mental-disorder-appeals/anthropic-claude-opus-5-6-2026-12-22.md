# Cross-family verification: cc-mental-disorder-appeals

- **Block:** `cc-mental-disorder-appeals`, Criminal Code Part XX.1, ss. 672.72 to 672.78 (claim #1441)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-a7bd0cdd`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 672.72 to 672.76(1), 14 rules; ss. 672.76(2) to 672.78, 14 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (28 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

224 fields judged: **214 ok, 1 wrong, 2 missing, 7 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **CC-672.76-1, conditions (missing; patterns 57, 65):** the condition follows the English, where the prescribed time and manner govern the notice ("who gives notice to each of the other parties, within the time and in the manner prescribed"). In French they govern the application ("peut, dans le délai et de la manière réglementaires, demander"). The record does not mention the difference (see escalations).

### Other defects

- **CC-672.73-2, overrides (missing; patterns 40, 101, 113):** an applicationGate with no edges, though "subsections 683(1) and (2) apply". It should point to both, marked as outside the slice.
- **CC-672.76-2-e, defLinks (wrong; pattern 20):** surplus links to CC-672.1-DISPOSITION and CC-672.1-PLACEMENT. Neither term is in the chapeau of s. 672.76(2), in "give any directions that the judge considers necessary for expediting the appeal", or in the record's statement or conditions.
- **Contestable x7:**
  - CC-672.74-2-TRANSMIT statement (pattern 74): "before the time that the appeal is to be heard" against "avant la date où l’appel doit être entendu", not recorded. It matters only for material sent on the hearing day.
  - CC-672.74-4 overrides (pattern 75): the edge for "Unless it is contrary to an order of the court of appeal or any applicable rules of court" targets the rule's own duty, not the order or rules it yields to.
  - CC-672.74-5 kind (patterns 82, 110): saving, or prohibition on "shall not be dismissed by the court of appeal by reason only that".
  - CC-672.74-5 defLinks (pattern 18): no link to CC-2-PERSON for "a person other than the appellant".
  - CC-672.75 kind (pattern 14, closest): definition, or applicationGate, for "suspends the application of the disposition".
  - CC-672.78-1 statement (pattern 24): it ties ground (c) to the decision; the text has only "there was a miscarriage of justice".
  - CC-672.78-2-b conditions (pattern 31): the first condition omits "where the court is of the opinion", which CC-672.78-2-a carries. The French supports leaving it out.

### Escalations (English and French differ in a way that can change the result)

- **CC-672.76-1, s. 672.76(1):** do the prescribed time and manner govern the notice, the application, or both? A party with a timely notice and a late application, or the reverse, could get a different result. Not in the record.
- **CC-672.76-2-e, s. 672.76(2)(e):** does the power reach a direction needed for the hearing that does not speed it up? "necessary for expediting the appeal" against "nécessaires pour que l’appel soit entendu". The record states both versions.

### Bilingual pass

28 of 28 rules read in both languages: 15 rules agree, 11 differ in wording with a shared meaning, 2 are escalated.

### Gap calls

The content of subsections 683(1) and (2) as adapted, certification under subsection 540(6), and the prescribed time and manner under s. 672.76(1) are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 19 December (28 rules x 8 fields). 13 field verdicts differ:

- **We flag, that run passed (10):** every field listed above.
- **That run flagged, we pass (3):** statements of CC-672.74-1 and CC-672.74-2-TIME (contestable there): each records the EN/FR difference and reserves the cases that turn on it. Overrides of CC-672.75 (missing there, for an edge to the s. 672.58 disposition): what is suspended is an order made under s. 672.58, not a rule, and the statement and conditions carry it.

The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `e03dc7ee`)

- Block tool: 28 rules, 7 override edges (2 to encoded rules), 95 defLinks, 0 typed formulas, 4 combinations, 11 golden theorems; all bilingual deadline, quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderAppeals` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
