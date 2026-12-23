# Cross-family verification: eta-admin-privilege-confidentiality

- **Block:** `eta-admin-privilege-confidentiality`, Excise Tax Act Part IX, Division VIII, Subdivision C, ss. 293-295 (claim #1192)
- **Statement hash:** `stmt-b88b577b`, the hash in the block's registry note (claim #1192 carries the parent's `stmt-6032caf3`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Two blind readers (ss. 293-294, 21 rules; s. 295, 28 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** Google Gemini (gemini-4-neon), recorded in the block's registry entry on main, in the second-reading `verifications` entry ("Google Gemini (google/gemini-4-neon) subagent reading Google Gemini (google/gemini-4-neon) draft"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, E-15 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-22.json` (49 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

392 fields judged: **317 ok, 16 wrong, 55 missing, 4 contestable**. 4 escalations.

### Defects that change what a reader would take from the record

- **APC-293-7, statement (wrong; pattern 52, closest): a double negative reverses the test.** "neither the client nor the lawyer applied ... or (having applied) failed to apply" says they did apply under (5)(c). The Act: "neither the client nor the lawyer has made an application under paragraph (5)(c)". The conditions have it right.
- **Confidentiality permissions stated too widely (wrong x3; patterns 41, 50, 107, 119):**
  - APC-295-5.04 and APC-295-5.05, paragraph (b): drop "to the extent that any such grounds rely on information referred to in that paragraph". Conditions missing on both for the same limit.
  - APC-295-5: the "solely for that purpose" limits are not stated; paragraph (l) drops "any person related to that official" and the link to administration or enforcement; paragraph (d) omits (v.1) and (v.2).
- **APC-295-7, statement and conditions (wrong; pattern 24):** "in legal proceedings" for "in the course of or in connection with any legal proceedings" narrows the right of appeal.
- **APC-295-1-GE, statement (wrong; patterns 24, 89):** drops the fourth permitted owner, "a corporation described in this paragraph".
- **APC-294, conditions (wrong):** the six-month filing deadline is listed as a condition, so the duty would bind only a corporation that had already filed on time.
- **Two norms in one record (kind wrong x3; patterns 43, 93):** APC-293-4 ("no officer shall inspect", "the lawyer shall"; actor wrong too), APC-293-6 (the judge "may ... inspect", and mandatory duties), APC-293-16 ("No person shall hinder", "every person shall").
- **Qualifiers dropped from statements (missing x4):** APC-293-3 ("in which the seizure was made", "at the same time"), APC-293-4 ("together with any other document"), APC-293-5 (the 14 days has no starting point; pattern 77), APC-293-11 ("in the judge’s opinion").
- **Overrides:** APC-295-2 missing (pattern 19), no edges to the encoded provisions behind "Except as authorized under this section"; APC-293-1-SCP wrong, a deeming edge aimed at its own provision and marked encoded (docs/rule-shape.md).

### Other defects

- **Conditions missing x13 (patterns 33-36, 45, 77, 107):** APC-293-2, -293-5, -293-6, -293-8, -293-13, APC-295-1-CI, -295-1-RG, -295-2, -295-4, -295-5, -295-5.02, -295-5.04, -295-5.05. In most the limit is in the statement only.
- **Repository notes in statements (wrong x3; pattern 95):** APC-293-1-OF, APC-293-1-SCP, APC-295-1-OF. The legal content is right.
- **Numbers not in amounts x3 (pattern 38):** APC-293-5 (14, 3, 21 and 6 days), APC-294 (six months), APC-295-5.04 (10 and 14 years). The numbers of days and months are right in the prose; a recording gap.
- **defLinks missing x34 (pattern 18):** the block links no s. 123(1) record. The links that matter most: municipality (APC-295-1-MU), registrant (APC-295-1-BN), Minister, and non-resident and prescribed (APC-294); also APC-293-1-SCP on APC-293-13. The generic person and province links are one block-wide point.
- **Contestable x4:** APC-293-11 conditions ("no express direction" for "no direction"), APC-295-4 kind (exemption or applicationGate) and statement ("tax/duty statute"), APC-295-8 kind.

### Escalations (English and French differ in a way that can change the result)

- **APC-295-4, s. 295(4)(b):** does it reach a law that provides only for collection? "provides for the imposition of a tax or duty" against "l’imposition ou la perception d’un impôt, d’une taxe ou d’un droit".
- **APC-295-5, s. 295(5)(l)(i):** relevance or necessity for disclosure to police? "relevant for the purpose of ascertaining the circumstances" against "nécessaire pour confirmer les circonstances".
- **APC-295-5, s. 295(5)(b):** are non-monetary obligations covered? "any liability or obligation of the person" against "tout montant dont la personne est redevable".
- **APC-295-5, s. 295(5)(d)(ii):** first implementation only? "initial implementation of a fiscal policy" against "mise à exécution de la politique fiscale".

### Bilingual pass

49 of 49 rules read in both languages: 39 rules agree, 8 differ in wording with a shared meaning, 2 (APC-295-4, APC-295-5) are escalated.

### Gap calls

'Commissioner', 'document' and 'listed international agreement' (s. 123(1)) have no encoded record. Provincial court of appeal designations, tax treaties and the Criminal Code, CSIS Act and Security of Canada Information Disclosure Act definitions are outside the block.

## Against prior runs

The OpenAI Codex GPT-6 Luna adversarial run of 16 December gave field verdicts for four rules (APC-293-1-SCP, APC-293-12, APC-294, APC-295-5). On those four, 8 field verdicts differ:

- **We flag, that run passed (6):** APC-293-1-SCP overrides, APC-295-5 statement, definition links on APC-293-1-SCP, APC-294 and APC-295-5, APC-294 amounts.
- **That run flagged, we pass (2):** APC-294 statement (contestable there; "prescribed information" and "les renseignements déterminés par celui-ci" share a meaning), APC-295-5 overrides (wrong there; we record the Minister's conditions as a missing condition, not an edge).
- **Same verdict, different ground:** APC-293-12 defLinks. That run wanted the s. 293(1) 'officer' record; "any officer or servant of the custodian" means the custodian's own staff, so we ask only for 'person'. On APC-293-1-SCP we treat EN "oral or documentary" and FR "une communication" as a shared meaning; our wrong is for the embedded note.
- **Taken from that run on adjudication:** APC-294 conditions (wrong).

The same-family reading of 16 December noted the EN/FR differences in ss. 295(4)(b) and 295(5)(l)(i) as nuances; we escalate them because they can change the result.

## Mechanical layers (run on main `2f4b3ae6`)

- Block tool: 49 rules (17 definitions), 17 override edges (15 resolved inside the block, 2 marked unencoded), 88 defLinks, 0 typed formulas, 12 combination theorems; all quote, override-words, section and defLink checks pass.
- `lake build CaLaw.Rules.EtaAdminPrivilegeConfidentiality` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 13 items, none a defect. 'officer' (8): s. 293(1) defines it for s. 293 only, so it does not reach s. 295, and in APC-293-12 it means the custodian's own staff. 'government entity' (4): used only inside 'representative of a government entity', which is linked. APC-295-5 'subject to such conditions' sets a condition, not a displaced provision.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
