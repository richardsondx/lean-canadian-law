# Cross-family verification: cc-appeals-miscarriages

- **Block:** `cc-appeals-miscarriages`, Criminal Code Part XXI.1, ss. 696.1 to 696.6 (claim #1392)
- **Statement hash:** `stmt-e0f39e28`, the hash in the block's registry entry (child hash `stmt-61dbe6ed`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. One blind reader (all 17 rules), a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (17 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

136 fields judged: **129 ok, 0 wrong, 4 missing, 3 contestable**. 1 escalations.

### Defects that change what a reader would take from the record

- **CC-696.3-1, defLinks (missing; pattern 18):** the text defines the court of appeal "as defined by the definition court of appeal in section 2" / "au sens de l’article 2". That definition is encoded as CC-2-COURT-OF-APPEAL and is not linked. CC-2-PERSON is also missing here.
- **CC-696.3-1, statement (contestable; pattern 65):** the English fixes the province by where "the person to whom an application under this Part relates was tried"; the French by the case, "de la province où a été instruite l’affaire pour laquelle une demande est présentée". The record follows the English without noting the difference (see the escalation).
- **CC-696.3-2-REFER, conditions (contestable; pattern 24):** "is dealing with an application" can be read as requiring a live application. The text asks only for a question "in relation to an application under this Part", "at any time".

### Other defects

- **CC-696.1-1 and CC-696.3-3-a-ii, defLinks (missing x2; pattern 18):** no link to CC-2-PERSON for "a person who has been convicted of an offence" and "the convicted person". Under s. 2 that includes an organization, which can be convicted and can apply.
- **CC-696.5, amounts (missing; patterns 38, 123 are the closest):** "within six months after the end of each financial year" is right in the statement and condition but not in amounts.
- **CC-696.6-b, statement (contestable; pattern 112, false indeterminacy):** the record reserves whether a named review stage may be omitted. "which may include the following stages" is permissive, and "notamment les étapes suivantes" can bear the same sense, so the shared meaning arguably settles it.

### Escalations (questions about what the law means)

- **CC-696.3-1, s. 696.3(1):** which province's court of appeal is meant if the person was tried in more than one province, or if the Part XXIV finding was made in a different province from the conviction? The English looks to where the person was tried, the French to where the case under application was heard. It decides which court receives a reference under ss. 696.3(2) and 696.3(3)(a)(ii). Not in the record.

### Bilingual pass

17 of 17 rules read in both languages: 11 rules agree, 5 differ in wording with a shared meaning, 1 is escalated.

### Gap calls

What the application regulations (SOR/2002-416) require, the powers in Part I and s. 11 of the Inquiries Act, the court's powers on a reference heard as an appeal, and judicial review of the Minister's decision are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 18 December (17 rules x 8 fields), which passed all 136 fields. 7 field verdicts differ: the 7 listed above, all flagged here and passed there. The 16 December same-family reading also passed all fields on its final round.

## Mechanical layers (run on main `d9dd9420`)

- Block tool: 17 rules, 2 override edges (both marked unencoded), 3 defLinks, 21 prose conditions, 0 typed formulas, 2 combinations, 9 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.MiscarriagesOfJustice` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 1 item, not a defect: "is not subject to appeal" (CC-696.3-4) is the operative bar itself, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
