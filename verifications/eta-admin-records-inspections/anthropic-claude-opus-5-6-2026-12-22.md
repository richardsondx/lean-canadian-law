# Cross-family verification: eta-admin-records-inspections

- **Block:** `eta-admin-records-inspections`, Excise Tax Act Part IX, Division VIII, Subdivision C, ss. 286-292 (claim #1192)
- **Statement hash:** `stmt-07e03f41`, the hash in the block's registry note (claim #1192 carries the parent's `stmt-6032caf3`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 286-289.1, 25 rules; ss. 289.2-292, 24 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** Google Gemini (gemini-4-neon), recorded in the block's registry entry on main, in the second-reading `verifications` entry ("Google Gemini (google/gemini-4-neon) subagent reading Google Gemini (google/gemini-4-neon) draft"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, E-15 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (49 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

392 fields judged: **305 ok, 15 wrong, 61 missing, 11 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **ARI-288-3, statement and conditions (wrong; patterns 24, 67): the warrant test for a dwelling-house is set too low.** The record puts all of (a) to (c) under "reasonable grounds". The Act uses that standard for (a) and for an expected refusal in (c). For (b) the judge must be satisfied that "entry into the dwelling-house is necessary" (FR "il est nécessaire d’y pénétrer").
- **ARI-289.2, statement (missing) and conditions (wrong) (patterns 24, 35):** the text stops the clock for "an assessment of a person" only "if the person is served or sent a notice". The statement does not say whose assessment. The condition also makes the served person the applicant for judicial review, where the text is passive: "an application for judicial review in respect of the requirement is made".
- **ARI-288-1, statement (wrong; pattern 24):** "may be relevant in determining the obligations or entitlements of that or any other person" becomes "relevant to determining"; the limit on questions, "relating to the administration and enforcement of this Part", is dropped.
- **Two norms in one record (kind wrong x5; patterns 43, 93):** ARI-286-2 (Minister "may require", person "shall thereafter keep"), ARI-289.1-5 (appeal, and "does not suspend the execution of the order"), ARI-290-5 ("may seize", "shall ... bring"), ARI-291-1 (copying power, and "is evidence of the nature and content"), ARI-291-2 ("No person shall", "every person shall"). Actor wrong x2 for the same reason: ARI-286-2, ARI-290-6.
- **Limits dropped from statements (missing x4; patterns 35, 85, 119):** "where that judge is unable to act" (ARI-290-1, ARI-290-5), "into the offence in relation to which the document or thing was seized" (ARI-290-6), "seized under subsection (1) or (5)" (ARI-290-7).
- **Overrides:** ARI-289.1-1 wrong (pattern 94): an exception edge to s. 293(1), which "within the meaning of subsection 293(1)" only borrows as a definition. Missing x4 (patterns 40, 101, 113): ARI-290.2-1 to 290.2(2), ARI-292-6 to 292(5), ARI-292-7 to 292(3), 296 and 297, ARI-289.2 to 296 and 297.

### Other defects

- **Conditions missing x9 (patterns 33-35, 45, 50, 87, 119):** ARI-289-1.1 and ARI-292-3.1 (written consent for electronic notice), ARI-289-3 ("by the person or persons in the group"), ARI-290-7, ARI-290-8, ARI-290.1-1, ARI-290.2-1, ARI-291-1 and ARI-292-5. In most the limit is in the statement only.
- **Repository notes in statements (wrong x3; pattern 95):** ARI-289-3, ARI-289.1-1, ARI-291-2. The legal content is right.
- **Time limits not in amounts x5 (pattern 38):** ARI-286-3 (six years), ARI-289.1-2 (five clear days), ARI-290-7 (three clear days), ARI-292-3 and ARI-292-4 (90 days). The numbers are right in the prose; a recording gap.
- **defLinks missing x38 (pattern 18):** encoded s. 123(1) terms the block never links (Minister, person, record, assessment, non-resident, bank and others), and the sibling block's records APC-293-1-SCP (on ARI-289.1-1) and APC-295-1-OF (on ARI-291-2). Those two and 'assessment' on ARI-289.2 and ARI-292-7 matter most; the generic Minister and person links are one block-wide point.
- **Contestable x11:** kind of ARI-289.1-4, ARI-289.2, ARI-292-6 and ARI-292-7; actor of ARI-290-4, ARI-290.1-2 and ARI-292-3 (the warrant or notice itself, pattern 114); conditions of ARI-290-5 and ARI-292-6; statements of ARI-292-1 and ARI-292-6 (see escalations).

### Escalations (English and French differ in a way that can change the result)

- **ARI-292-1, s. 292(1):** is a document located in Canada but available abroad a foreign-based document? Reading A, yes: "any information or document that is available or located outside Canada". Reading B, no: "un renseignement accessible, ou d’un document situé, en dehors du Canada".
- **ARI-292-6, s. 292(6):** may the non-resident's control count together with other facts toward unreasonableness? Reading A, no: "shall not be considered to be unreasonable because". Reading B, yes: "n’est pas de ce seul fait déraisonnable".

### Bilingual pass

49 of 49 rules read in both languages: 32 rules agree, 15 differ in wording with a shared meaning, 2 are escalated.

### Gap calls

'Document', 'credit union' and 'listed international agreement' (s. 123(1)) have no encoded record. ss. 276, 296, 297 and 326(2) and Criminal Code ss. 487.01, 487.11 and 489 are outside the block.

## Against prior runs

Compared after adjudication with the OpenAI Codex GPT-6 Luna adversarial run of 16 December (full 49-rule matrix). 89 field verdicts differ:

- **We flag, that run passed (66):** 35 definition links, 5 amounts and 26 others, including ARI-288-1 statement, ARI-289.1-1 statement and overrides, ARI-289.2 (kind, statement, conditions, overrides), ARI-290-1, -290-6 and -290-7 statements, ARI-292-7 overrides, and the missing conditions listed above.
- **That run flagged, we pass (14):** ARI-286-2 statement and conditions, ARI-286-6 overrides, ARI-289.1-2 actor, ARI-289.1-4 statement, ARI-289.1-5 actor, statement and conditions, ARI-290-1 conditions, ARI-290.1-1 overrides, ARI-291-1 statement, ARI-291-2 conditions, ARI-292-3.1 actor, ARI-292-8 kind. All but ARI-286-2 statement were contestable there.
- **Class only (9):** ARI-288-3 statement and conditions, ARI-289-3 statement, ARI-289.1-5 kind and ARI-291-1 kind (contestable there, wrong here); ARI-290-5 statement (wrong there, missing here); ARI-292-1 statement and ARI-292-6 statement and conditions (wrong there, contestable here).
- **Taken from that run on adjudication:** ARI-286-2 actor (wrong) and ARI-292-6 conditions (as contestable).

## Mechanical layers (run on main `2f4b3ae6`)

- Block tool: 49 rules (4 definitions), 18 override edges (13 resolved inside the block, 5 marked unencoded), 26 defLinks, 0 typed formulas, 10 combination theorems; all quote, override-words, section and defLink checks pass.
- `lake build CaLaw.Rules.EtaAdminRecordsInspections` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 6 items. One is a defect recorded here (ARI-292-6, no edge to 292(5)). Five are not: 'subject to' in ARI-288-3, ARI-289-3, ARI-289.1-4 and ARI-290-8 introduces terms, not a displaced provision, and ARI-289-3 names 'A judge of the Federal Court' expressly, so the s. 287 'judge' link adds nothing.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
