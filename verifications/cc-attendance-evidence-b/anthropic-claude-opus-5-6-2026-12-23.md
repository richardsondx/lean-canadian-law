# Cross-family verification: cc-attendance-evidence-b

- **Block:** `cc-attendance-evidence-b`, Criminal Code Part XXII, ss. 714 to 714.8 (claim #1384)
- **Statement hash:** `stmt-bb984339`, the hash in the block's registry entry (child hash `stmt-6c97da41`, also in its note)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. One blind reader (all 11 rules), a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"). Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (11 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

88 fields judged: **81 ok, 0 wrong, 5 missing, 2 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **CC-714.5, conditions (contestable; pattern 112):** the fourth condition treats the French limits as the settled "shared reading" (the oath or affirmation comes before the testimony and through the testimony instrument), while the statement reserves exactly those situations. The limits rest on "Avant de déposer" and "au moyen de l’instrument utilisé pour sa déposition"; the English has only "under oath or affirmation in accordance with Canadian law" or the local law. The record takes both positions, so a reader cannot tell whether they bind (see the escalation).
- **CC-714.4, conditions (contestable; pattern 65):** the condition requires that the court "decides against" the order or the evidence. The English trigger is wider, "does not make an order"; the French is "sa décision de ne pas rendre l’ordonnance". The record states the better shared meaning but does not note the difference.

### Other defects

- **CC-714.1, CC-714.2-1, CC-714.3 and CC-714.8, defLinks (missing x4; pattern 18):** no link to the encoded s. 2 definitions of "audioconference" and "videoconference". CC-2-AUDIO and CC-2-VIDEO are in `cc-jury-trial-participation-procedure`. CC-714.1 and CC-714.8 need both, CC-714.2-1 needs CC-2-VIDEO, CC-714.3 needs CC-2-AUDIO.
- **CC-714.2-2, amounts (missing; pattern 38):** "not less than 10 days" is right in the statement and condition but not in amounts.

### Escalations (questions about what the law means)

- **CC-714.5, s. 714.5:** must an oath or affirmation be taken before the testimony and through the instrument used for it? The French says so expressly; the English is silent. It decides whether an oath given in person before a local official, and not over the link, satisfies paragraph (a) or (b). The record notes the difference but does not settle it consistently.
- **CC-714.2-2, s. 714.2(2):** are the 10 days clear days? Interpretation Act s. 27(1) leaves out both end days for clear days or "at least" a number of days, and in French for "un nombre minimal de jours". The French "au moins dix jours" fits those words; the English "not less than 10 days" does not use them, and s. 27(2) would then count the second day. It decides whether notice given exactly 10 calendar days before the testimony is in time. Not in the record.

### Bilingual pass

11 of 11 rules read in both languages: 7 rules agree, 2 differ in wording with a shared meaning (CC-714.4, CC-714.7), 2 are escalated (CC-714.2-2, CC-714.5).

### Gap calls

Sections 709 to 713.1 (commission evidence), rules of court and provincial civil procedure behind s. 714; the counting rules in Interpretation Act s. 27; who may administer the oath and what counts as another manner under s. 714.5(c); when testimony is contrary to the principles of fundamental justice; and the source of the court's ability to receive remote evidence by consent apart from these sections are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 18 December (11 rules x 8 fields: 78 ok, 3 wrong, 1 missing, 6 contestable). 16 field verdicts differ. No verdict here was changed after the comparison.

- **Flagged here, passed there (6):** the four defLinks above (that run recorded the two terms as unencoded; both records exist in `cc-jury-trial-participation-procedure`), CC-714.2-2 amounts and CC-714.4 conditions.
- **Flagged in both, classed differently (1):** CC-714.5 conditions, contestable here and wrong there. Both runs see the clash between the fourth condition and the statement. That run also objects that the third condition repeats the duty; here that is read as a restatement.
- **Flagged there, passed here (9):**
  - CC-714 kind, actor and statement. "shall, as far as possible, be the same" is mandatory, so duty fits; the text names no actor; the opening exception is carried in the conditions and in both edges.
  - CC-714.1 and CC-714.3 conditions, on paragraph (g). The French "à une partie en raison de l’impossibilité de voir le témoin" is less tied to the parties' own view than "would not be seen by them". The list is open in both languages ("including" / "notamment"), so the court can weigh either point and the result does not change. For CC-714.3, the words about a contemplated order are copied from s. 714.1, but the factor always applies there.
  - CC-714.2-2 conditions. The second entry restates the duty with its deadline, which docs/rule-shape.md allows for a prose rule.
  - CC-714.41 conditions. The two limits on the second power are in the statement; neither decides when the power is available.
  - CC-714.2-1 and CC-714.7 overrides. The edges quote the provision's own "unless" clause in the right direction; the self-described target is a question of convention, not of law.

**Disclosure:** the run agent saw the one-paragraph summary of that reading in the registry entry while checking that the block was free, before adjudicating. The blind reader did not see it. Adjudication made one change to the reader's verdicts: CC-714.2-2 amounts, from contestable to missing, to match how our earlier runs classed deadlines left out of amounts.

## Mechanical layers (run on main `1f4ff0b2`)

- Block tool: 11 rules, 7 override edges (all marked unencoded), 0 defLinks, 37 prose conditions, 0 typed formulas, 6 combinations, 10 golden theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.AttendanceEvidenceB` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
