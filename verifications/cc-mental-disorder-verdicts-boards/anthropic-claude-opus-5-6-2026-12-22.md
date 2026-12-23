# Cross-family verification: cc-mental-disorder-verdicts-boards

- **Block:** `cc-mental-disorder-verdicts-boards`, Criminal Code Part XX.1, ss. 672.34 to 672.44 (claim #1437)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-4fabaa31`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 672.34 to 672.38, 13 rules; ss. 672.39 to 672.44, 13 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (26 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

208 fields judged: **198 ok, 1 wrong, 2 missing, 7 contestable**. 3 escalations.

### Defects that change what a reader would take from the record

- **CC-672.38-3, overrides (wrong; pattern 75):** the exception edge targets the member's own "protected status". "No member of a Review Board is personally liable" creates that protection; it is not an exception to it. If an edge is kept, its target should be the personal liability that would otherwise attach.
- **CC-672.44-3-REGULATE, overrides (missing; pattern 53):** "Notwithstanding anything in this section" reaches s. 672.44(1) and (2), both encoded in this block. The only edge has a prose target marked targetEncoded false.
- **CC-672.37-1, defLinks (missing; pattern 18):** "enrolment in the Canadian Forces" uses a s. 2 term with an encoded record, CC-2-CF (cc-foundations-general).

### Other defects

- **Contestable x7:**
  - CC-672.4-2 and CC-672.43 conditions (pattern 74): each follows the narrower English with no flag, so the field excludes the case the statement reserves (see escalations).
  - CC-672.44-3-PRIORITY conditions (pattern 24): "apply to the same matter" is not in the text, "all regulations made under this subsection prevail over any rules made under subsection (1)".
  - CC-672.44-2-APPLICATION overrides (patterns 40, 101, 113): no edge, though what it applies is subordinate rules, not an encoded provision.
  - CC-672.4-1 actor (pattern 114): an appointing or selecting authority that "the chairperson of a Review Board shall be a judge of the Federal Court" does not name.
  - CC-672.35-b defLinks (patterns 20, 65): the link to CC-672.1-DISPOSITION, where French says "des mesures à prendre", not "décision".
  - CC-672.38-1-MEMBERS amounts (pattern 38): "not fewer than five members" is in the statement only.

### Escalations (English and French differ in a way that can change the result)

- **CC-672.4-2, s. 672.4(2):** can the legacy chairperson's own bar membership meet the test? "at least one other member of the Review Board" against "au moins un membre de la commission d’examen". Already reserved in the statement.
- **CC-672.43, s. 672.43:** does the chairperson have the Inquiries Act powers at a hearing that is not about a disposition? "to make a disposition or review a disposition in respect of an accused" against "Lors d’une audience de la commission d’examen". Already reserved in the statement.
- **CC-672.35-b, s. 672.35(b):** is "what dispositions to make" limited to the s. 672.1 orders? French says "des mesures à prendre". Not in the record.

### Bilingual pass

26 of 26 rules read in both languages: 19 rules agree, 4 differ in wording with a shared meaning, 3 are escalated.

### Gap calls

The coming into force date behind the transitional rules in ss. 672.4(2) and 672.41(2), ss. 4 and 5 of the Inquiries Act, the Financial Administration Act definitions and the test for exemption from criminal responsibility are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 19 December (26 rules, on the eight fields judged here). 17 field verdicts differ:

- **We flag, that run passed (5):** CC-672.35-b and CC-672.37-1 definition links, CC-672.38-1-MEMBERS amounts, CC-672.44-3-REGULATE overrides, CC-672.44-3-PRIORITY conditions.
- **That run flagged, we pass (10), all contestable there:** statements of CC-672.35-b, CC-672.37-1, CC-672.37-2, CC-672.4-2 and CC-672.43; conditions of CC-672.35-b; actors of CC-672.37-2, CC-672.38-1-ESTABLISH and CC-672.44-2-PUBLICATION; overrides of CC-672.4-2. On the statements: we read a sentence that reserves cases turning on an EN/FR difference as a gap marked in the statement, which docs/rule-shape.md allows, not as pattern 95 commentary.
- **Class only (2):** CC-672.38-3 overrides (contestable there, wrong here), CC-672.44-2-APPLICATION overrides (wrong there, contestable here).

The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `130aeec6`)

- Block tool: 26 rules, 8 override edges (3 resolved, 5 marked unencoded), 47 defLinks, 0 typed formulas, 4 combinations, 13 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderVerdictsBoards` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 1 item, not a defect: "no longer subject to any disposition" (CC-672.37-2) describes the applicant's status, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
