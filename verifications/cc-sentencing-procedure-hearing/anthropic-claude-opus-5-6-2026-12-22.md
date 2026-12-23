# Cross-family verification: cc-sentencing-procedure-hearing

- **Block:** `cc-sentencing-procedure-hearing`, Criminal Code Part XXIII, ss. 723 to 726.3 (claim #1300)
- **Statement hash:** `stmt-ecbed150`, the hash in the block's registry entry
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 723 and 724, 14 rules; ss. 725 to 726.3, 22 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** OpenAI Codex GPT-6, recorded in the block's registry entry on main, in the 16 December second-reading `verifications` entry ("Separate OpenAI Codex GPT-6 family bilingual Steward reader, same family as drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (36 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

288 fields judged: **257 ok, 0 wrong, 20 missing, 11 contestable**. 7 escalations.

### Defects that change what a reader would take from the record

- **CC-725-1B.1, conditions (contestable; pattern 65):** the separate-prosecution exception is limited to "the charge in question". That follows the French, "à l’exception de celle qui, à son avis, devrait". Read literally, the English lifts the whole duty if a separate prosecution is needed for "one or more of the other offences". The record notes other EN/FR differences in this rule but not this one.
- **CC-725-1B, conditions (contestable; pattern 67):** the same exception is placed on the duty to consider a charge. The text may attach it only to sentencing: "shall determine the sentence to be imposed for each charge unless the court is of the opinion that a separate prosecution for the other offence is necessary in the public interest".
- **CC-726.21-ENDORSE and CC-726.21-PROOF, conditions (contestable x2; no close pattern):** the record states as settled that an offence brought in by s. 3.01(1) must be against the offender's intimate partner. Section 3.01(1) extends a reference to violence "against any person or class of persons" to the listed offences and does not say so.
- **CC-723-4 and CC-724-2B, conditions (contestable x2; patterns 65, 76):** both follow the English without noting the French. In s. 723(4), "necessary in the interests of justice" against "dans l’intérêt de la justice". In s. 724(2)(b), "disclosed by evidence at the trial" against "révélés lors du procès".
- **CC-725-1C, statement (contestable; pattern 65):** "forming part of the circumstances of the offence" against "liés à la perpétration de l’infraction", also not noted.

### Other defects

- **defLinks (missing x20; pattern 18):** encoded definitions the text uses are not linked.
  - CC-2-OFFENDER on 19 rules: CC-723-1, CC-723-2, CC-723-3, CC-724-1, CC-724-3E, CC-725-1A, CC-725-1A-SENTENCE, CC-725-1B, CC-725-1B-SENTENCE, CC-725-1B.1, CC-725-2-BAR, CC-726-ALLOCUTION, CC-726.1-CONSIDER, CC-726.11-ENDORSE, CC-726.11-PROOF, CC-726.21-ENDORSE, CC-726.21-PROOF, CC-726.22-ENDORSE and CC-726.22-PROOF.
  - CC-2-PROSECUTOR on 7 rules: CC-723-1, CC-723-2, CC-723-3, CC-724-1, CC-724-3E, CC-726.1-CONSIDER and CC-726.3-INQUIRE.
  - CC-2-INTIMATE-PARTNER on CC-726.21-ENDORSE and CC-726.21-PROOF; CC-716-COURT on CC-725-2-BAR and CC-726.21-PROOF; CC-2-COUNSEL on CC-723-1, whose statement takes up the French "son avocat".
- **defLinks (contestable x2; pattern 18):** CC-725-2A and CC-725-2B do not link CC-2-IND for "on the information or indictment". The text names the two documents separately, so the s. 2 meaning may not be engaged.
- **CC-723-1, statement (contestable; pattern 24):** "the proposed sentence" for "the sentence to be imposed".
- **CC-723-5-COMPEL, statement (contestable; pattern 116):** it refers to "the separate interests-of-justice test in subsection (5)" and does not say who may be compelled. The conditions are complete.

### Escalations (questions about what the law means)

- **CC-723-4, s. 723(4):** must compelling the witness be necessary, or only in the interests of justice? Not in the record.
- **CC-723-5-COMPEL, s. 723(5)(b):** "is reasonably available" against "est normalement disponible pour comparaître". Both wordings are in the record.
- **CC-724-2B, s. 724(2)(b):** must the other fact have come out by evidence, or is it enough that it was revealed at trial? Not in the record.
- **CC-725-1B.1, s. 725(1)(b.1)(iii):** must each charge be described, or is a public hearing enough? "each charge has been described in open court" against "la procédure s’est déroulée dans le cadre d’une audience publique". Both wordings are in the record.
- **CC-725-1B.1, s. 725(1)(b.1):** if one charge needs a separate prosecution, does the duty to consider the others survive? Not in the record.
- **CC-725-1C, s. 725(1)(c):** how closely must uncharged facts be tied to the offence? Not in the record.
- **CC-726.21-ENDORSE, ss. 3.01(1) and 726.21:** must a listed offence, such as criminal harassment, be against the intimate partner, and what fact is endorsed if no violence was used? The question is the same in both languages. The record adopts the partner limit.

### Bilingual pass

36 of 36 rules read in both languages: 24 rules agree, 7 differ in wording with a shared meaning, 5 are escalated for an EN/FR difference.

### Gap calls

Section 3.01 has no encoded record. The meaning of compellable witness, the facts essential to a general verdict and aggravating facts depend on provisions or case law outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 reading of 18 December (36 rules x 8 fields). 31 field verdicts differ:

- **We flag, that run passed (30):** every field listed above except CC-725-1B.1 conditions. 22 of the 30 are definition links.
- **That run flagged, we pass (1):** CC-723-5-COMPEL conditions, contestable there for "reasonably available" against "normalement disponible". The record gives both wordings, so we pass the field and escalate the question.

Both runs find CC-725-1B.1 conditions contestable, on different grounds: that run cites conditions (iii) and (iv), this one the separate-prosecution exception. The 16 December same-family reading passed all fields on its final round.

## Mechanical layers (run on main `be02815d`; the block is unchanged on the branch base `d9dd9420`)

- Block tool: 36 rules, 1 override edge (resolved in the block), 34 defLinks, 94 prose conditions, 0 typed formulas, 1 combination, 9 golden kind theorems; all quote, override-words and section checks pass.
- `lake build CaLaw.Rules.SentencingHearings` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 7 items, none a defect: "subject to the following conditions" (CC-725-1B.1), whose five conditions are all recorded, and "in the absence of evidence to the contrary" (the six rules of ss. 726.11, 726.21 and 726.22), which is a condition of each proof rule. Neither displaces another provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
