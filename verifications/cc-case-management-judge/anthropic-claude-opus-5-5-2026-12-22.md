# Cross-family verification: cc-case-management-judge

- **Block:** `cc-case-management-judge`, Criminal Code Part XVIII.1, ss. 551.1-551.7 (claim #1639, statement hash `stmt-a847547d`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.5 (`claude-opus-5-5`), Claude Code, local, for FileBay. Two blind readers (ss. 551.1-551.6, 13 rules; s. 551.7, 12 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6 Luna, recorded in the registry entry's notes ("Reviewer of record: rules-block drafter, OpenAI Codex GPT-6 Luna"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French, point in time 18 July 2026.
- **Raw verdicts:** `anthropic-claude-opus-5-5-2026-12-22.json` (25 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

200 fields judged: **165 ok, 22 wrong, 11 missing, 2 contestable**. No escalations.

### The defect that changes the result

**CC-551.1-1, statement and conditions (wrong; patterns 24, 114).** The record limits the own-motion route to the chief: "on the chief's own motion" and "on the chief justice's or chief judge's own motion". The provision gives the own-motion route to whoever holds the appointment power, including the designated judge: "On application by the prosecutor or the accused or on his or her own motion, the Chief Justice or the Chief Judge ... or the judge that the Chief Justice or the Chief Judge designates may ... appoint"; French "Sur demande du poursuivant ou de l'accusé ou de sa propre initiative, le juge en chef ... ou le juge qu'il désigne peut ... nommer". A designated judge who appoints on their own motion fails the encoded condition although the statute allows it. The sibling rule for s. 551.7(1) (CC-551.7-1) states the parallel route correctly as "on own motion" by the chief or designate.

### Other defects

- **Structure of s. 551.7(8) (CC-551.7-8 actor, wrong; pattern 43).** One record carries two operative clauses with different bearers: the order as "sufficient warrant, justification and authority to all sheriffs, keepers of prisons and peace officers", and "the sheriff may appoint and authorize any peace officer to convey the accused". The actor field names "the order", an instrument. Two records would fit the text.
- **Missing edge (CC-551.7-4 overrides, missing; patterns 40, 101).** "However, the order may only be made ... if the indictment has been preferred" limits the s. 551.7(3) order, which is encoded in this block (CC-551.7-3), but the gate has no edge to it.
- **Paragraph 551.3(1)(h) (CC-551.3-1).** The statement cuts "in a territorial division in the same province other than that in which the offence would otherwise be tried" to "a territorial-division change" (wrong; pattern 89), and its gate "in each case set out in subsection 599(1)" is not in the conditions (missing; patterns 35, 90).
- **Triggers stated only in the statement (conditions, missing; patterns 35, 36):** CC-551.3-2, CC-551.3-3, CC-551.7-1 (the application or own-motion route), CC-551.7-9 ("for the purpose of adjudicating the issue at the joint hearing"), CC-551.7-10, CC-551.7-11 (the return duty applies only "in the case of a trial for which an indictment, information or writings were transmitted by an officer under subsection (6)"; this trigger belongs to the return duty only, not the whole record, pattern 67).
- **Reviewer marker in statements (statement, wrong; pattern 95), 16 rules.** The sentence "The prose conditions are marked debt under Design Plan v2." ends the statements of CC-551.1-1, -551.1-2, -551.3-1, -551.3-4, -551.4-1, -551.4-2, -551.6-1, -551.6-2, -551.7-1, -551.7-2, -551.7-2B, -551.7-3, -551.7-4, -551.7-6, -551.7-8 and -551.7-11. It is editorial and changes no legal content; on 11 of these rules it is the only defect.
- **Definition links.** Surplus (wrong; pattern 20): CC-2-PERSON on CC-551.1-1, -551.1-2, -551.3-1 and -551.3-4, where "person" / "every one" / "personne" does not appear; CC-2-PROVINCIAL-COURT-JUDGE on CC-551.3-1, where "provincial court judge" does not appear in s. 551.3(1). Missing (pattern 18): CC-2-PROSECUTOR on CC-551.7-1; CC-2-PO and CC-2-PRISON on CC-551.7-8 ("peace officers", "prison"; both encoded in other blocks); CC-2-IND on CC-551.7-11.
- **Contestable.** CC-551.3-1 overrides: the subjectTo edge on "subject to section 551.7" targets the whole section with targetEncoded false, which matches the words, but s. 551.7 is encoded in this block. CC-551.4-2 kind: encoded as applicationGate ("This section does not apply"); an exemption reading is also reasonable because a class is taken out of the s. 551.4(1) duty. The exception edge is right either way.

### Bilingual pass

25 of 25 rules read in both languages. No divergence changes a result. Differences with shared meaning, not recorded in the records: s. 551.1(1) "necessary" / "cela servirait" and "jury selection" / "constitution du jury" (English is the narrower shared meaning); s. 551.4(1) "shall ensure" / "vérifie". On s. 551.2 the record's note implies the French "favorise" carries no duty; the French present indicative is mandatory (pattern 111), so the real difference is "assist in promoting" / "favorise". s. 551.7: "between the prosecutor and the accused or counsel" / "entre les parties ou leurs avocats", "some or all" / "plusieurs des procès", "a copy of the order" / "l'ordonnance", "disposal" / "prendre à son égard les mesures prévues".

### Gap calls

- s. 2 "territorial division" and "writing" have no encoded definition record anywhere in the corpus (used in ss. 551.3(1)(h), 551.7(3)(d), (6), (8), (11)).
- The s. 599(1) cases that gate para. 551.3(1)(h) are outside the block.
- The content of "the powers of a trial judge", the adjournment power, and the standards "proper administration of justice" and "interests of justice" are outside the packet.

## Against prior runs

Compared after adjudication with the registered Google Gemini 4 Hydrogen adversarial run of 18 December (same rule export). 30 field verdicts differ:

- **New here:** the own-motion narrowing in CC-551.1-1 (Gemini: statement and conditions ok) and the pattern 95 marker in 16 statements (Gemini: ok).
- **Same defect, different field:** CC-551.7-8 (Gemini: kind wrong; here: actor wrong, kind ok). Both runs say the record bundles two clauses. CC-551.7-9 (Gemini: statement wrong for omitting "as a trial judge"; here: statement ok, conditions missing).
- **Severity:** CC-2-PERSON on CC-551.1-1, -551.1-2, -551.3-4 (Gemini: contestable; here: wrong, the term is not used). CC-551.3-1 overrides (Gemini: wrong; here: contestable, the edge matches the words). CC-551.7-8 defLinks (Gemini: wrong for a surplus CC-2-PERSON; here: missing CC-2-PO and CC-2-PRISON).
- **Not sustained here:** Gemini's missing conditions on CC-551.7-3, its contestable overrides on CC-551.3-3 and CC-551.7-10 (deeming edge), its contestable conditions on CC-551.5 and its contestable defLinks on CC-551.7-2B. **Sustained by adjudication:** Gemini's missing conditions on CC-551.3-2 and CC-551.7-10, for consistency with CC-551.3-3 and CC-551.7-9.

Earlier runs' not-checked items this run covered: none beyond the French version, which this run read in full.

## Mechanical layers (run on main `aada25ad`)

- Block tool: 25 rules, 3 override edges (1 resolved inside the block, 2 marked unencoded), 18 definition links, 0 formulas; all quote, override-words and section checks pass.
- `lake env lean CaLaw/Rules/CcCaseManagementJudge.lean` exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/accounting.py`: 25 rules, 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
