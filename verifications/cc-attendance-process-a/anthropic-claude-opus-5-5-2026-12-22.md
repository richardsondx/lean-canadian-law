# Cross-family verification: cc-attendance-process-a

- **Block:** `cc-attendance-process-a`, Criminal Code Part XXII, ss. 697-703.2 (claim #1221, statement hash `stmt-bb984339`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.5 (`claude-opus-5-5`), Claude Code, local, for FileBay. Two blind readers (ss. 697-699, 12 rules; ss. 700-703.2, 10 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex (gpt-6-luna), recorded in the registry entry ("Separate independent second reading by OpenAI Codex gpt-6-luna, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-5-2026-12-22.json` (22 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

176 fields judged: **132 ok, 7 wrong, 32 missing, 5 contestable**. No escalations.

### Coverage: two sections in scope have no rule

Sections 700.1 and 701.1 are in force on the pinned text and inside the registry scope (ss. 697 to 703.2), but no rule in this block, or anywhere in `results/`, encodes them. The registry note mentions only s. 701(3) as omitted.

- s. 700.1(1): "a subpoena shall be issued out of the court to order the person to give that evidence at that place" when evidence is given by video link under s. 714.1, s. 46(2) of the Canada Evidence Act or an order under s. 22.2 of the Mutual Legal Assistance in Criminal Matters Act. s. 700.1(2) applies "Sections 699, 700 and 701 to 703.2" to that subpoena.
- s. 701.1: "Despite section 701, in any province, service of a document may be made in accordance with the laws of the province relating to offences created by the laws of that province." This would carry a notwithstanding edge to CC-701-1.

### Defects that change what a reader would take from the record

- **CC-700-1, actor and statement (wrong; pattern 30).** The actor is "the subpoena", which cannot bear a duty. "A subpoena shall require the person to whom it is directed to attend ... to give evidence" binds the issuing court, justice or judge. The statement drops the order to attend and give evidence and keeps only the time and place.
- **CC-699-5.1, statement (wrong; pattern 102).** "issued by a judge and signed by a judge or court clerk". The text says "issued by a judge and signed by the judge or the clerk of the court" (FR "porter sa signature ou celle du greffier"). The signer is the issuing judge, not any judge.
- **CC-703-1-SUMMONS, actor (wrong; pattern 114).** "the issuing authority" appears in s. 703(1) only as the one whose "territorial jurisdiction" is overridden. It is not the person who serves the summons. Kind is contestable (pattern 43): "may be served anywhere in Canada" is a permission, while "if served, is effective notwithstanding the territorial jurisdiction" is an effect.
- **CC-703-2, overrides (wrong; patterns 54, 7).** "subject to subsections 487.0551(2), 490.03121(3) and 705(3)" is carried as one edge with a combined target string. It should be three subjectTo edges, each with targetEncoded false.
- **CC-697, overrides (missing; patterns 113, 40, 80).** The application gate "this Part applies where a person is required to attend to give evidence" has no subjectTo edges to the Part XXII rules it governs. Its only edge is the s. 527 exception.
- **CC-699-5.1, overrides (missing; pattern 53).** "Despite anything in subsections (1) to (5)" is one edge to the range "699(1) to (5)" with targetEncoded false. All five subsections are encoded in this block, so each needs its own edge with targetEncoded true.
- **CC-702-1, statement (missing; pattern 30).** It says "one of the listed courts" but never names "a superior court of criminal jurisdiction, a court of appeal, an appeal court or a court of criminal jurisdiction".

### Other defects

- **Definition records exist but are not linked (defLinks, missing; pattern 18), 17 rules.** CC-2-PERSON, CC-2-JUSTICE, CC-2-PROVINCIAL-COURT-JUDGE, CC-2-SUPERIOR-CRIMINAL-COURT, CC-2-COURT-OF-APPEAL and CC-2-CLERK are encoded in other blocks. The registry note lists several of these terms as gaps, and some of the records may have landed after this block was drafted. The verdicts judge the record against main today.
- **Definition rules' actor (wrong), CC-702-1 and CC-702-2.** docs/rule-shape.md: "Definition rules carry 'the Act'". These carry the subpoena. This is a convention point; the legal content is unaffected.
- **Triggers stated only in the statement (conditions, missing; patterns 33, 35, 36, 46), 12 rules:** CC-699-1, -699-2, -699-4, -699-5, -700-1, -700-2, -702-1, -702-2, -703-1, -703-2, -703-1-SUMMONS and -703-2-ORG. Examples: "other than a provincial court judge acting under Part XIX", "unless he is excused by the presiding judge", "issued by a justice or provincial court judge", "if served".
- **Contestable:**
  - CC-699-2 statement (patterns 65, 112). In s. 699(2)(b) the English puts "of the province in which the proceedings were instituted" after the superior court, and the French puts it after the provincial court judge ("un juge de la cour provinciale de la province où elles ont été engagées"). The meaning both versions share is that both issuers belong to that province. The statement ties the province to the superior court only and records neither the divergence nor the shared meaning. A reader escalated this; on adjudication the shared meaning settles it, so it is not escalated. The statement also adds "authorized", which is not in the text.
  - CC-698-3 overrides: the exception edge on "Except where paragraph (2)(a) applies" targets "paragraph 698(2)(a)" with targetEncoded false; CC-698-2 encodes s. 698(2).
  - CC-703-1 and CC-703-2 actor: "may be executed" names no executor. The warrant (as recorded) and the person executing it are both arguable.
  - CC-703-1-SUMMONS kind, above.

### Bilingual pass

22 of 22 rules read in both languages. Besides s. 699(2)(b): s. 699(1) English lists "an appeal court" and French does not. Every appeal court under s. 812 or s. 829 is a superior court of criminal jurisdiction or a court of appeal, so the shared meaning gives the same result. CC-699-1 records this as "unresolved"; it could record the shared meaning instead. s. 699(3) English "paragraph (2)(b)" against French "paragraphe (2)" has the same result.

### Gap calls

Court of criminal jurisdiction (s. 2), appeal court (ss. 812, 829), summary conviction court (s. 785), summons, municipality, "record" and the s. 278.11 offence list, s. 509(2), s. 527, ss. 487.0551(2), 490.03121(3) and 705(3), Part XIX, and Forms 16, 16.1 and 17 have no encoded record or are outside the block.

## Against prior runs

Compared after adjudication with the two registered runs on the same rule export:

- **Grok Bot, 19 December:** 47 field verdicts differ. In 33 we flag what that run passed: 17 definition links, 9 conditions, CC-697 overrides, CC-699-2 statement, CC-699-5.1 statement, CC-700-1 actor and statement, CC-703-2 overrides and CC-703-1-SUMMONS kind. In 6 that run flagged what we passed: CC-698-1, CC-699-1, CC-699-5 and CC-703-2 statements (contestable) and CC-698-3 and CC-699-3 conditions (missing); our readers held that the "unless" release in ss. 698(3) and 699(3) is the content of the bar, not a trigger. The other 8 differ in class only: the CC-702-1 and CC-702-2 actors and the CC-702-1 statement, CC-699-1 and CC-699-2 conditions and CC-699-5.1 overrides (that run contestable, here wrong or missing), and the CC-703-1 and CC-703-2 actors (that run wrong, here contestable).
- **OpenAI Codex, 17 December:** 45 field verdicts differ. In 44 we flag what that run passed: 17 definition links, 12 conditions, and the actor, statement, kind and overrides items listed above (including CC-698-3 and CC-699-5.1 overrides and CC-703-1-SUMMONS actor). In 1 that run flagged what we passed (CC-699-1 statement, contestable).
- The blind second reading of 16 December (same family as the drafter) recorded one issue, CC-699-1 statement; we pass that statement because it records the divergence.
- Neither earlier run mentions ss. 700.1 and 701.1.

Earlier runs' not-checked items this run covered: none.

## Mechanical layers (run on main `07696e8f`)

- Block tool: 22 rules, 9 override edges; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.AttendanceProcessA` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/accounting.py`: 22 rules, 0 unaccounted items. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
