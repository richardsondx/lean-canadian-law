# Cross-family verification: cc-attendance-process-b

- **Block:** `cc-attendance-process-b`, Criminal Code Part XXII, ss. 704 to 708.1 (claim #1335)
- **Statement hash:** `stmt-bb984339`, the hash in the block's registry entry (the 18 December OpenAI run reports that the block's brief on the site showed `stmt-b003ed18`; not checked here)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (A: 11 rules, ss. 704 to 705.1(1); B: 14 rules, ss. 705.1(2) to 708.1), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** Google Gemini (`google/gemini-4-neon`), recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("blind bilingual second reading (same family): Google Gemini (google/gemini-4-neon) subagent reading Google Gemini (google/gemini-4-neon) draft") and in its notes. The 18 December OpenAI run read the entry as not recording the drafter's family; a maintainer who agrees with that should relabel this run as a second reading. Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (25 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

200 fields judged: **161 ok, 4 wrong, 26 missing, 9 contestable**. 0 escalations.

### Defects that change what a reader would take from the record

- **APB-707-3, kind and conditions (wrong and missing; patterns 93, 33):** a duty and a power are recorded as one power with no conditions. If the judge "is not satisfied that the continued detention of the witness is justified, the judge shall order them to be discharged or to be released"; only if satisfied "the judge may order their continued detention". The French is as clear: "il ordonne", then "il peut ordonner". Read by kind alone, release looks optional.
- **APB-707-1, conditions (missing; patterns 35, 46):** the trigger "for any period exceeding thirty days" is not a condition. The conditions as listed bar holding a witness for any length of time.
- **APB-707-2, actor (wrong; pattern 43):** two duties on two people are joined: the judge "shall fix a time", and "the person having custody of the witness shall cause the witness to be brought before a judge of the court".
- **APB-708-2, actor (wrong; patterns 48, 43):** the court comes first in a penalty rule, with the person who is punished in brackets. The text: "that person is liable to a fine".
- **APB-708-2, conditions (missing; pattern 106):** the current maximums apply only to contempt committed on or after 15 July 2026. Subsection 708(2) was amended by 2026, c. 11, s. 37, and s. 58(1) of that Act says the provisions enacted by that section "apply only with respect to an offence that is committed on or after the day on which those sections come into force". No field says so.
- **APB-705-3, kind (wrong; pattern 82):** "may be executed anywhere in Canada" / "peut être exécuté partout au Canada" is a permission, not an application gate. The parallel rules under s. 703 are recorded as permissions.
- **APB-705.1-7, conditions (missing; patterns 33, 34):** empty, though the whole rule is a time limit: "until they are cancelled or changed or until the person appears and remains in attendance".
- **APB-704-1, conditions (missing; pattern 35):** the information must be made before the justice who issues the warrant: "information being made before him in writing and under oath" / "faite devant lui par écrit et sous serment". No field says so.

### Other defects

- **APB-704-2, overrides (missing; patterns 40, 101, 113):** the gate applies another provision ("Section 528 applies") but has no edge to it.
- **APB-705.1-6, overrides (missing; patterns 15, 19):** a saving with no edge naming what it preserves, which docs/rule-shape.md asks for: "does not invalidate the undertaking".
- **Definition links (missing x15; pattern 18):** the block has none. CC-2-JUSTICE and CC-2-PROVINCIAL-COURT-JUDGE on APB-704-1, 705-1 to 705-6, 705.1-4, 706 and 708-2; CC-2-RECOGNIZANCE on APB-704-1, 705-2, 705.1-2, 706 and 707-3; CC-2-PO on APB-704-1 and 705.1-1; CC-2-SUPERIOR-CRIMINAL-COURT on APB-707-1 and 707-2.
- **Amounts (missing x4; pattern 38):** thirty days on APB-707-1 and APB-707-2, 90 days on APB-707-3 and two years less a day on APB-708-2 are stated in the rules but are not in amounts. The $5,000 fine is there.
- **APB-707-3, statement (contestable; pattern 122):** leaves out the purpose of release, "so that the witness will appear and give evidence when required".
- **APB-707-1, overrides (contestable; pattern 124):** whether "under the authority of any provision of this Act" calls for an edge to the detention powers, such as s. 706.
- **APB-705.1-2, 705.1-3 and 705.1-4, actor (contestable x3):** the undertaking is named as the one who owes the duty ("The undertaking must set out"). The person bound is the peace officer who releases the witness, as APB-705.1-5 has it.
- **APB-705-7, kind and overrides (contestable x2; pattern 108):** a deeming rule recorded as a gate, with an edge to s. 705.1(1) where the text says "section 705.1".
- **APB-708-2, kind (contestable; pattern 93):** "may deal summarily with a person" is a power inside a penalty rule.
- **APB-708.1, kind (contestable; pattern 14):** "has the same probative force as the original" could be a definition rather than a gate.

### Escalations (questions about what the law means)

None.

### Bilingual pass

25 of 25 rules read in both languages: 19 rules agree, 6 differ in wording with a shared meaning, 0 are escalated.

### Gap calls

Sections 528 (endorsing a warrant), 550 (what a witness must do) and 703(2) (which is subject to s. 705(3)); the s. 2 definitions of undertaking, summons and writing, which have no record in the repository; what court and judge mean in Part XXII; and the penalty for contempt committed before 15 July 2026. The transitional clause for ss. 705(4) to (7) and 705.1 (2026, c. 11, s. 58(3)) extends them to matters already under way, so no limit is missing from those rules.

## Against prior runs

Compared after adjudication. One verdict was added after the comparison: APB-708-2 conditions, from ok to missing. It came from reading the 2026 amending Act, not from an earlier run; none of them judged or raised it. No other verdict changed.

- **Google Gemini 4 Neon, 16 December (same family as the drafter):** the registry reports all 200 fields clean, with no verdict file. So all 39 verdicts here that are not ok differ from it. Its two notes, on s. 707(3) and s. 708.1, match two of the shared-meaning notes here.
- **OpenAI Codex GPT-6 Luna, 16 and 18 December:** both runs stopped before judging any field, because the Gemini reading gives its source date as 29 October 2026 and the pinned text is dated 18 July 2026. This run went ahead on the pinned text, for three reasons: the registry entry itself names no source version; the block tool confirms every quotation against the pinned text; and Steward judged the sibling block cc-attendance-evidence-a, which has the same 29 October date on its first reading, on the July text. Whether the text changed between those two dates was not checked.

The run agent saw the registry's one-line summary of the Gemini reading while confirming the drafter, before adjudicating. It names no rule in detail. The readers did not see it.

One other reader verdict was changed, in adjudication: APB-708.1 conditions, from missing to ok. The actor field carries that limit in full, as it does on APB-704-2 and APB-705-3 to 705-7, which the other reader passed. Our 22 December run on cc-attendance-process-a was stricter on one similar rule, CC-703-2.

## Mechanical layers (run on main `d299c329`)

- Block tool: 25 rules, 1 override edge (internal), 0 definition links, 17 prose conditions, 0 typed formulas, 1 combination; all quote, override-words, section and link checks pass.
- `lake build CaLaw.Rules.CcAttendanceProcessB` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
