# Cross-family verification: cc-custody-administration

- **Block:** `cc-custody-administration`, Criminal Code Part XXIII, ss. 746 to 751.1 (claim #1462)
- **Statement hash:** `stmt-eaea42af`, the hash in the block's registry entry (child hash `stmt-cd0bab9a`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: 16 rules, ss. 746 to 748; B: 16 rules, ss. 748.1 to 751.1), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 17 December second-reading `verifications` entry ("Separate blind Steward review, OpenAI Codex GPT-6 family, same model family as drafter"). Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (32 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

256 fields judged: **235 ok, 0 wrong, 7 missing, 14 contestable**. 5 escalations.

### Defects that change what a reader would take from the record

- **CC-746-a and CC-746-b, conditions (missing x2; patterns 31, 73):** the limit "for the purposes of section 745, 745.1, 745.4, 745.5, 745.52 or 745.6" is in neither the conditions nor the statement, so read alone each rule counts the time for any purpose. The paragraph rules under s. 746.1(2) and (3) do repeat their opening words.
- **CC-746.1-2-c and CC-746.1-3-c, statement (contestable x2; patterns 65, 76):** the record follows "in order to attend judicial proceedings or a coroner’s inquest" and does not mention the French "pour comparution dans le cadre de procédures judiciaires ou d’enquêtes du coroner", which is narrower (see the escalation).
- **CC-750-2, statement (contestable; pattern 65):** the record has the disability end on serving the punishment or on a free pardon, as in the English. The French repeats the negative, "Tant qu’elle n’a pas subi la peine" and "ou qu’elle n’a pas reçu de Sa Majesté un pardon absolu", which can be read as needing both. The record does not note it (see the escalation).
- **CC-748.1-2-PROCEEDING-COSTS, conditions (missing; pattern 35):** "but no costs to which a private prosecutor is entitled shall be remitted" is in the statement but not in the conditions.
- **CC-750-4, conditions (contestable; pattern 29):** "at any time before a record suspension for which he or she has applied is ordered" is an outer time limit; the condition reads as something that must be met (see the escalation).
- **CC-750-6, overrides (missing; pattern 19):** "any disability imposed by this section is removed" ends the disabilities in ss. 750(2) and (3), both encoded here, with no edge to either.

### Other defects

- **Definition links (missing x3; pattern 18):** CC-2-PROSECUTOR on both rules under s. 748.1(2) ("private prosecutor"), and CC-231-1 on CC-746.1-3 ("first degree murder or second degree murder").
- **CC-750-3-a, -b and -c, actor (contestable x3; pattern 114):** "the authority determining statutory capacity" is not in the text; the incapacity falls on the "person who is convicted".
- **CC-748.1-2-PRIVATE-COSTS, overrides (contestable; pattern 124):** the target is given in words and marked unencoded, though the power it limits is encoded here under the same designation, 748.1(2).
- **CC-750-5, overrides (contestable; patterns 19, 108):** whether restoring "the capacities lost by the applicant by virtue of subsection (3)" needs an edge to s. 750(3).
- **CC-751.1-ENTRY, conditions (contestable; pattern 35):** "in any civil court of the province in which the trial was held that has jurisdiction" is only in the statement.
- **CC-746-a and CC-746-b, kind (contestable x2; patterns 40, 101):** each paragraph can be a gate or part of a computation (definition).
- **CC-746-b, statement (contestable; pattern 112):** it reserves cases on which offence is meant; the two versions arguably name the same one.
- **CC-746, statement (contestable; pattern 95):** two sentences of amendment history sit in the operative statement.
- **For the maintainer, not counted as defects:** the seven applicationGate rules carry no edge to the rules they gate. None of these provisions uses words that expressly apply another provision, so the field was passed.

### Escalations (questions about what the law means)

- **CC-746.1-2-c and CC-746.1-3-c, ss. 746.1(2)(c) and (3)(c):** does an escorted absence to be present at a proceeding or inquest, without appearing in it, need Parole Board approval? "attend" suggests no; "comparution" suggests yes. An inquest into a relative's death is an example. Not in the record.
- **CC-750-2, s. 750(2):** does serving the punishment end the disability without a free pardon? The English says yes; the literal French can be read to need both. The shared meaning is probably the English, as the record has it.
- **CC-750-4, s. 750(4):** can a person who never applied for a record suspension apply for restoration? The two versions agree in wording; the question is whether the time limit presupposes an application. The statement already reserves it.
- **CC-751.1-ENTRY, s. 751.1:** what is filed, and where? "filing the order in any civil court of the province in which the trial was held" / "le dépôt du jugement" at the "tribunal civil compétent". The statement already reserves it.

### Bilingual pass

32 of 32 rules read in both languages: 20 rules agree, 8 differ in wording with a shared meaning, 4 are escalated (CC-746.1-2-c, CC-746.1-3-c, CC-750-2, CC-751.1-ENTRY).

### Gap calls

Sections 745 to 745.6; the Corrections and Conditional Release Act, the Prisons and Reformatories Act, the Criminal Records Act and the Financial Administration Act; the scope of the royal prerogative; Charter and electoral law behind s. 750(2); and the amending Acts of 2026 cited in the CC-746 statement (not confirmed here) are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna reading of 19 December (32 rules x 8 fields: 237 ok, 1 wrong, 18 contestable). 25 field verdicts differ. No verdict here was changed after the comparison.

- **Flagged here, passed there (13):** CC-746-a kind and conditions; CC-746-b kind; CC-746.1-2-c statement; CC-746.1-3 defLinks; the four fields on the two s. 748.1(2) rules; CC-750-4 conditions; CC-750-5 overrides; CC-750-6 overrides; CC-751.1-ENTRY conditions.
- **Flagged in both, same class (7):** the statements of CC-746, CC-746-b, CC-746.1-3-c and CC-750-2, and the three CC-750-3 actors. The reasons match on the actors and largely on CC-746-b; on the other three statements they differ.
- **Flagged in both, classed differently (1):** CC-746-b conditions, missing here (the opening limit) and contestable there (which offence is meant).
- **Flagged there, passed here (11):**
  - CC-746.1-1 actor, statement and overrides. The bodies that consider parole or release are the ones bound; the statement carries the express-reference exception; the edge quotes the right words and its target names the prohibition being limited.
  - CC-746.1-3, CC-746.1-3-a and CC-746.1-3-b statements, on "être admissible" against "may be granted" or "may be authorized". The release cannot be given before the last fifth either way, and the parent rule records the difference.
  - CC-750-3-a, -b, -c and CC-750-6, kind. These fit the project's own categories for gates and scope provisions.
  - CC-751.1-ENTRY statement. It records the difference and reserves it, which is what the project asks for.

That run quotes the French of s. 746 as "a été déclarée coupable". The pinned text reads "a été condamnée", which bears on its two points about which offence is meant.

Changes made in adjudication: the three CC-750-3 actors and CC-748.1-2-PRIVATE-COSTS overrides, from wrong to contestable; the three CC-750-3 overrides, from missing to ok; CC-748-4 overrides, from contestable to ok. The reasons are in the verdict file.

## Mechanical layers (run on main `145eb4a6`)

- Block tool: 32 rules, 9 override edges (1 internal), 19 definition links, 57 prose conditions, 0 typed formulas, 5 golden checks; all designation, threshold, quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcCustodyAdministration` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 5 items, none a defect: "is deemed to have been commuted" in s. 746 describes a commutation deemed elsewhere (4), and "subject to such conditions" in s. 750(5) describes the terms of an order (1).

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
