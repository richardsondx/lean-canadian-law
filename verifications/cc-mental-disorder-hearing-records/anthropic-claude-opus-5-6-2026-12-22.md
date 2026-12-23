# Cross-family verification: cc-mental-disorder-hearing-records

- **Block:** `cc-mental-disorder-hearing-records`, Criminal Code Part XX.1, ss. 672.51 to 672.53 (claim #1416)
- **Statement hash:** `stmt-1ef89170`, the hash in the block's registry entry (child hash `stmt-8d08cd81`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 672.51(1) to (9), 11 rules; ss. 672.51(9)(a) to 672.53, 11 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (22 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

176 fields judged: **150 ok, 0 wrong, 13 missing, 13 contestable**. 7 escalations.

### Defects that change what a reader would take from the record

- **CC-672.53, statement (missing; patterns 42, 122):** "procedural" is dropped from "Any procedural irregularity" / "une irrégularité procédurale". On its own the statement would save a hearing from any irregularity. The condition keeps the word.
- **CC-672.53, conditions (missing; pattern 35):** the carve-out "unless it causes the accused substantial prejudice" is in the statement and the edge but not the conditions.
- **CC-672.51-11-a and CC-672.51-11-b, statement (contestable x2; patterns 65, 76):** English bars anyone to "publish in any document or broadcast or transmit in any way"; French has "publier ou de diffuser de quelque façon que ce soit". The records follow the English without marking the difference (see escalations).
- **CC-672.51-3, statement (contestable; pattern 65):** "would be likely to endanger" against "risquerait de mettre en danger", which may be a lower threshold. Not recorded.

### Other defects

- **CC-2-PERSON not linked (missing x10; pattern 18):** CC-672.51-7-a, -7-b, -8, -9, -9-a, -9-b, -9-c, -10, -11-a and -11-b. Each turns on "any person", "A person to whom" or "No person", and the s. 2 term includes an organization, such as a research body or a publisher. One recording gap, counted ten times.
- **CC-672.51-2, defLinks (missing; pattern 18):** "any counsel representing the accused" uses a s. 2 term with an encoded record, CC-2-COUNSEL (cc-jury-qualifications-empanelling).
- **Other contestable x10:**
  - CC-672.51-7-a, -7-b and -8 actor (pattern 114): "the person responsible for providing or disclosing the material" for a passive text that names no one. It could be read as an official custodian only.
  - CC-672.51-9-a, -9-b and -9-c overrides (pattern 49): no edges of their own for "Notwithstanding subsections (7) and (8)". CC-672.51-9 carries all three.
  - CC-672.51-9 statement (pattern 95): its last sentence, on record segments, is interpretation (see escalations).
  - CC-672.51-2 overrides (pattern 53): one umbrella edge for "Subject to this section", though the limits in subsections (3) and (5) are encoded here.
  - CC-672.51-12 and CC-672.53 overrides (pattern 75): each edge names the preserved status but quotes the clause that ends the protection. docs/rule-shape.md allows an exception edge naming the preserved power.

### Escalations (questions about what the law means)

- **CC-672.51-11-a and CC-672.51-11-b, s. 672.51(11) (one question, two rules):** is a private transmission to one person barred? "transmit in any way" against "diffuser de quelque façon que ce soit". Not in the records.
- **CC-672.51-9, s. 672.51(9):** does the power reach the record segments protected by subsection (8), or only disposition information? "Notwithstanding subsections (7) and (8)" against "any disposition information, or a copy of it". The record takes the second view.
- **CC-672.51-8, s. 672.51(8):** is telling someone the contents barred? "made available for inspection" against "son contenu ne peut leur être communiqué". Already reserved.
- **CC-672.51-9-c, s. 672.51(9)(c):** must the accused's own request be in writing? "requests or authorizes in writing" against "autorisées par écrit par l’accusé ou à l’intention de qui celui-ci fait une demande en ce sens". Already reserved.
- **CC-672.52-2, s. 672.52(2):** "a transcript of the hearing" against "le procès-verbal de l’audience". Already reserved.
- **CC-672.53, s. 672.53:** "the validity of the hearing" against "la validité des procédures". Already reserved.

### Bilingual pass

22 of 22 rules read in both languages: 10 rules agree, 6 differ in wording with a shared meaning, 6 are escalated.

### Gap calls

The grounds of exclusion in s. 672.5(10), when a hearing is held under s. 672.45(1), a court's powers apart from s. 672.51, and what counts as substantial prejudice are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna reading of 19 December (22 rules x 8 fields). 32 field verdicts differ:

- **We flag, that run passed (26):** every field listed above.
- **That run flagged, we pass (6), all contestable there:** statement and conditions of CC-672.51-7-b, CC-672.51-8 and CC-672.52-2. Each concerns an EN/FR difference that the record states or reserves. We escalate two of the three points, ss. 672.51(8) and 672.52(2), and read s. 672.51(7)(b) as having a shared meaning.

The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `e11f1337`)

- Block tool: 22 rules, 7 override edges (4 to encoded rules), 78 defLinks, 0 typed formulas, 8 combinations, 8 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.CcMentalDisorderHearingRecords` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
