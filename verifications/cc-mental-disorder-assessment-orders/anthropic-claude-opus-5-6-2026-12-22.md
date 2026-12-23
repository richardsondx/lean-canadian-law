# Cross-family verification: cc-mental-disorder-assessment-orders

- **Block:** `cc-mental-disorder-assessment-orders`, Criminal Code Part XX.1, ss. 672.11 to 672.191 (claim #1442)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-1b47217a`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 672.11 to 672.14, 24 rules; ss. 672.15 to 672.191, 17 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (41 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

328 fields judged: **301 ok, 0 wrong, 9 missing, 18 contestable**. 5 escalations.

### Defects that change what a reader would take from the record

- **CC-672.19, statement (missing; patterns 65, 76):** the record notes that French adds "sans son consentement" but not a second difference. English bars an order that would "direct that psychiatric or any other treatment of the accused be carried out"; French bars one that would authorize it, "ne peut autoriser le traitement".
- **CC-672.14-2, conditions (missing; pattern 35):** the agreement to "a longer period not exceeding thirty days" and the count "excluding holidays and the time required for the accused to travel" are in the statement but not the conditions.
- **CC-672.16-3, conditions (missing; patterns 31, 34):** nothing says that an assessment order is being made ("An assessment order made in respect of an accused who is detained"), though the sibling rules do.

### Other defects

- **Time limits not in amounts (missing x6; pattern 38, closest):** CC-672.121-b and CC-672.121-b-ii (twelve months), CC-672.14-1 (thirty days), CC-672.14-2 (five and thirty days), CC-672.14-3 (sixty days), CC-672.15-2 (thirty and sixty days). Every number is right in the prose; a recording gap.
- **Contestable x18:**
  - Conditions of the six s. 672.121 purpose gates (CC-672.121-a, -b, -b-i, -b-ii, -b-iii, -c; pattern 31): each repeats the evidence test but not "found not criminally responsible on account of mental disorder or unfit to stand trial", which the actor field brings in by reference. One question, counted six times.
  - Overrides of the six custody gates (CC-672.16-1-a, -b, -c and CC-672.16-1.1-a, -b, -c; patterns 40, 101, 113): no edge to the encoded bar each one lifts. The bar rules already carry exception edges naming the paragraphs. One question, counted six times.
  - CC-672.12-3 statement (pattern 112): it reserves own-motion and accused applications, but French s. 672.12(1) subjects only "à la demande du poursuivant" to subsection (3), so the two versions appear to agree.
  - CC-672.13-1-c statement (pattern 65): "the period that the order is to be in force" against "la période durant laquelle l’évaluation doit avoir lieu", not recorded.
  - CC-672.16-3 actor: whether subsection (3) reaches Review Board orders, since only subsection (1) is "Subject to subsection (3)".
  - CC-672.191 conditions (patterns 29, 111): completion of the assessment is a condition of the whole duty, though "not later than the last day of the period" can be read as an outer limit in any case.
  - defLinks of CC-672.11-c (CC-2-PERSON) and CC-672.121-c (CC-672.1-COURT, where French says "la cour"; pattern 20).

### Escalations (English and French differ in a way that can change the result)

- **CC-672.14-3, s. 672.14(3):** what threshold supports a sixty-day order? "compelling circumstances exist that warrant it" against "des circonstances exceptionnelles l’exigent". Already reserved in the record.
- **CC-672.16-1-c, s. 672.16(1)(c):** can the third ground in s. 515(10) support custody alone? "either of the grounds set out in subsection 515(10)" against "justifiée au sens du paragraphe 515(10)". Already reserved.
- **CC-672.16-3, s. 672.16(3):** is existing detention required? "who is detained under subsection 515(6) or 522(2)" against "dans les cas et sous réserve des conditions énumérés". Already reserved.
- **CC-672.19, s. 672.19 (two questions):** may an order direct treatment the accused consents to ("sans son consentement" is in the French only; already reserved), and may it authorize treatment without directing it ("may direct" against "ne peut autoriser"; not in the record)?

### Bilingual pass

41 of 41 rules read in both languages: 29 rules agree, 8 differ in wording with a shared meaning, 4 are escalated.

### Gap calls

'Newly-born child' (s. 2) has no encoded record. 'Holiday' and s. 515(10) are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna reading of 19 December (41 rules x 8 fields). 37 field verdicts differ:

- **We flag, that run passed (26):** 6 amounts, 6 custody-gate overrides, conditions on five of the s. 672.121 gates and on CC-672.14-2, CC-672.16-3 and CC-672.191, statements of CC-672.12-3, CC-672.13-1-c and CC-672.19, CC-672.16-3 actor, and 2 definition links.
- **That run flagged, we pass (11):** the actor of CC-672.11 and its six paragraph rules (wrong there), conditions of CC-672.11, CC-672.12-3 and CC-672.18, and statement of CC-672.121-a (contestable there). On the actors: "the offence in section 672.11" is awkward, but it points to the offence the section refers to and does not say that s. 672.11 creates one. On the others: the statement records the EN/FR difference and reserves the cases that turn on it.

The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `130aeec6`)

- Block tool: 41 rules, 14 override edges (8 resolved, 6 marked unencoded), 166 defLinks, 0 typed formulas, 14 combinations, 19 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderAssessmentOrders` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 1 item, not a defect: "currently subject to a disposition" (CC-672.16-1.1-a) describes the accused's status, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
