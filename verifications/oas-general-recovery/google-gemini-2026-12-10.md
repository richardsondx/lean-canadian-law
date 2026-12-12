# Verification Run — `oas-general-recovery` (Google Gemini, Blind Bilingual, 2026-12-10)

- **Block:** `oas-general-recovery` (*Old Age Security Act*, R.S.C., 1985, c. O-9 — Part IV, ss. 26.1 to 47, closed over live s. 2 definitions)
- **Statement hash:** `stmt-27c1ae7e`
- **Layer:** `second-reading` (independent blind bilingual verification run; filed as `second-reading` rather than `cross-family-judge` because `docs/rules-blocks.json` on `main` records the block's drafter and stage 1 second reader as `Google Gemini (Antigravity)`. Same-family runs cannot alone satisfy Layer 4 cross-family judging.)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen High` runner with isolated `Gemini Pro` statutory/bilingual advisor on 8 borderline/escalated calls; `google/gemini`)
- **Date:** 2026-12-10
- **Source version:** *Old Age Security Act* (O-9), Justice Canada XML snapshot `855cdfc`, `lims:pit-date` `2025-10-01`, `lims:current-date` `2025-10-14`, English and French
- **Raw verdicts:** [`verifications/oas-general-recovery/google-gemini-2026-12-10.json`](google-gemini-2026-12-10.json)
- **No rules were modified by this run.**

## Scope

- **Rules judged:** 120 of 120 (all 30 live Part IV sections ss. 26.1–47 and 15 s. 2 definitions)
- **Fields judged:** 960 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Anchor verification:** 0 failures (all 14 non-`ok` anchors verified mechanically as verbatim normalized substrings of the official EN or FR XML section text)
- **Bilingual pass (*R. v. Daoust*):** 120 of 120 rules checked against both `eng/acts/O-9.xml` and `fra/lois/O-9.xml` (`agree`: 106, `en-only-term`: 2, `diverge-shared-meaning`: 9, `diverge-escalate`: 3)

## Mechanical Layers

- `python3 tools/rules_oas-general-recovery.py`: `O-9 oas-general-recovery: 120 rules (44 definitions), 60 override edges (24 resolved inside the block, 36 marked unencoded), 23 combination theorems` / `all quote, override-words and section checks pass`
- `lake env lean CaLaw/Rules/OasGeneralRecovery.lean`: exits 0 (Lean 4.23.0 / Lake 5.0.0; 0 `sorry`, 0 `native_decide`)
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/comparators.py --rules results/oas-general-recovery-rules.json --xml-en src-data/laws-lois-xml/eng/acts/O-9.xml --xml-fr src-data/laws-lois-xml/fra/lois/O-9.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (exit 0)
- `tools/boundary.py`: not-applicable (0 typed formula rules in Part IV; recovery tax lives in ITA s. 180.2)
- `python3 tools/accounting.py --rules results/oas-general-recovery-rules.json --xml src-data/laws-lois-xml/eng/acts/O-9.xml`: `accounting: 120 rules, 51 unaccounted items` (exit 1; run without `--vars` as there are 0 typed formulas):
  - **2 genuine `defLinks` defects confirmed:** `OGR-26.1B` missing `OGR-2-MINISTER`, and `OGR-44.2-7-THIRD-PARTY` missing `OGR-2-MINISTER`.
  - **49 documented `accounting.py` false positives:** s. 33(1) `"administration"` flagged outside `{33, 33.1, 39}` despite s. 33(2)'s express restriction (13 flags across 13 rules, plus `"Financial Administration Act"` title hits); s. 44.2(1) `"document"` flagged outside s. 44.2 (`OGR-37-2.4`, `OGR-37-2.6`); contrary-intention uses of `"application"` (court/warrant applications in `28-3`, `44.2-4`, `44.2-8`, `44.2-8-GROUP`, `44.2-11`, plus `28.1-4`), `"pension"` (`CPP/provincial pension plan` in `2-INCOME`), `"prescribed"` (ITA-prescribed in `2-INCOME`), `"supplement"` (ordinary `"supplement to benefits"` in `39-1`), `"benefit"` (`provincial benefits` in `39-1.1`), `"survivor"` (foreign `survivors' benefits` in `40-1`), and `"income"` inside `"guaranteed income supplement"` (`2-SUPPLEMENT`); s. 26.1/28(2)/44.2(7)/(8) shared-subsection sibling-branch terms (`28-2B`, `44.2-7-THIRD-PARTY` `judge`, `44.2-8-GROUP`); enabling regulation-making `"deemed"` in `s. 34` (6 flags) and descriptive `"deemed"` in `2-APPLICANT`; MarginalNote `"subject to"` in `36-1.1` (Error Pattern #10); discretionary judicial warrant/order `"subject to the conditions"` in `44.2-4` and `44.2-8`; full-title `"Minister of Employment and Social Development"` in `46`; and `OGR-2-INCOME` N1 `$500`/`$3,500`/`$5,000` (explicitly deferred to `oas-gis` as a marked gap).

## Aggregate Counts

- **Rules right on every field:** **110 of 120** (91.7%)
- **Fields judged:** **960** (`ok`: 946, `wrong`: 2, `missing`: 5, `contestable`: 7)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 115 | 1 | 0 | 4 |
| `actor` | 119 | 1 | 0 | 0 |
| `statement` | 117 | 0 | 1 | 2 |
| `conditions` | 117 | 0 | 2 | 1 |
| `amounts` | 120 | 0 | 0 | 0 |
| `formula` | 120 | 0 | 0 | 0 |
| `overrides` | 120 | 0 | 0 | 0 |
| `defLinks` | 118 | 0 | 2 | 0 |

## `wrong` Findings (2 fields)

- **`OGR-31-4` (`s. 31(4)`) — `kind` (`wrong`):** Encoded as `exemption`, which under `docs/rule-shape.md` applies only where a class is taken out of a charge or duty. Section 31(4) exempts no class from an OAS duty or charge and instead preserves the Minister's s. 31 presumption-of-death authority from being bound by external death certificates (`saving` or `definition` or `permission` under `CaLaw/Rules.lean`).
  - Anchor: `"For the purposes of this section, the Minister is not bound by the issuance or revocation of a death certificate by any other authority."`
- **`OGR-44.1-2` (`s. 44.1(2)`) — `actor` (`wrong`):** Encoded as `"a person subject to a section 44.1 penalty (amount set by the Minister)"`, whereas under `docs/rule-shape.md` `actor` names who bears the norm; in both EN (`"The Minister may set the amount..."`) and FR (`"que peut fixer le ministre"`), the norm-bearer setting the penalty is `"the Minister"` (or `"the Act"` if treated as a statutory cap).
  - Anchor: `"The Minister may set the amount of the penalty for each act or omission at not more than $10,000."`

## `missing` Findings (5 fields)

- **`OGR-26.1B` (`s. 26.1`) — `defLinks` (`missing`, Error Pattern #17 / `accounting.py` D1):** Omits `OGR-2-MINISTER` from `defLinks` (`["OGR-2-APPLICANT", "OGR-2-BENEFIT", "OGR-2-APPLICATION"]`), even though s. 26.1 EN is a single sentence governed by the Ministerial-waiver condition and `OGR-26.1B.conditions[0]` expressly invokes `"waived by the Minister under this Act"`.
  - Anchor: `"When the requirement for an application for a benefit is waived by the Minister under this Act"`
- **`OGR-38-1` (`s. 38(1)`) — `statement` (`missing`):** Omits the explicit French statutory scope limiter `"exigés par l’application de la présente loi ou de ses règlements"` ("required for the application of this Act or its regulations"), which under *R. v. Daoust* Step 1 is strictly narrower and wholly included within the English text.
  - Anchor: `"faire prêter les serments et recevoir les affidavits et les déclarations ou affirmations solennelles exigés par l’application de la présente loi ou de ses règlements"`
- **`OGR-38-1` (`s. 38(1)`) — `conditions` (`missing`):** Lists only Ministerial authorization and course of employment, omitting the shared-meaning French scope qualifier `"exigés par l’application de la présente loi ou de ses règlements"`.
  - Anchor: `"exigés par l’application de la présente loi ou de ses règlements"`
- **`OGR-38-2` (`s. 38(2)`) — `conditions` (`missing`):** `conditions` is empty (`[]`), omitting both the statutory purpose limit (`"for the purposes of the administration of this Act or the regulations"`) and the external-official / commissioner-power qualification (`"of any department in, or other portion of, the federal public administration specified in Schedule I, IV or V to the Financial Administration Act or of any department of the government of a province who has all the powers of a commissioner for taking affidavits"`).
  - Anchor: `"for the purposes of the administration of this Act or the regulations"`
- **`OGR-44.2-7-THIRD-PARTY` (`s. 44.2(7)`) — `defLinks` (`missing`, Error Pattern #17 / `accounting.py` D1):** Links `OGR-44.2-1-DOC` (`"document"`) and its `statement` invokes `"the Minister"` (`"on whom the Minister imposes a requirement under subsection 44.2(6)"`), matching s. 44.2(7)'s single sentence, yet omits `OGR-2-MINISTER`.
  - Anchor: `"The Minister shall not impose on a person, in this section referred to as a “third party”, a requirement under subsection (6)"`

## `contestable` Findings (7 fields) & Escalations (3)

- **`OGR-28.1-4` (`s. 28.1(4)`) — `statement` (`contestable`) & `conditions` (`contestable`) [Bilingual Escalation 1]:** Silently adopts EN (`"persons who were incapacitated on or after January 1, 1995"`), whereas FR (`"personnes devenues incapables le 1er janvier 1995 ou après cette date"`) denotes onset (`became incapacitated` on/after Jan 1, 1995). Under *R. v. Daoust* Step 1, FR is narrower and wholly included in EN.
  - **Reading A (FR narrower Step 1 shared meaning):** Applies only to persons who *became* incapacitated on or after Jan 1, 1995 (FR `"personnes devenues incapables le 1er janvier 1995 ou après cette date"`).
  - **Reading B (EN broader remedial reading):** Applies to persons who *were* incapacitated on or after Jan 1, 1995, including continuous pre-1995 incapacity (EN `"persons who were incapacitated on or after January 1, 1995."`).
  - Anchor: `"Le présent article ne s’applique qu’aux personnes devenues incapables le 1er janvier 1995 ou après cette date."`
- **`OGR-37-2.3A` (`s. 37(2.3)`) — `kind` (`contestable`) [Bilingual Escalation 2]:** EN imposes a mandatory `duty` on the Federal Court upon production (`"On production to the Federal Court, the certificate shall be registered in the Court"`), whereas FR uses permissive `"peut"` (`"Le certificat peut être homologué à la Cour fédérale;"`) without `"On production"`.
  - **Reading A (`duty`):** Mandatory registration by the Court once produced, reading FR `"peut"` as the Minister's option to seek registration parallel to s. 37(2.4) (EN `"On production to the Federal Court, the certificate shall be registered in the Court."`).
  - **Reading B (`power`):** Permissive registration parallel to s. 37(2.4) (FR `"Le certificat peut être homologué à la Cour fédérale;"`).
  - Anchor: `"Le certificat peut être homologué à la Cour fédérale;"`
- **`OGR-38-2` (`s. 38(2)`) — `statement` (`contestable`) [Bilingual Escalation 3]:** Silently encodes EN (`"accept ... any oath administered or affidavit ... given by any officer or employee..."`), whereas FR states a directly incompatible operative act (`"faire prêter les serments et recevoir les affidavits ... de tout agent..."`, literally administering oaths to and receiving affidavits from such officers) and narrows `"all the powers of a commissioner"` to `"habilité à recevoir les affidavits"`.
  - **Reading A (EN + statutory scheme):** The Minister may *accept* oaths/affidavits administered by designated external federal/provincial officials (supported by EN `"The Minister may accept ... any oath administered ... by any officer"` and FR's own trailing `"habilité à recevoir les affidavits"`).
  - **Reading B (literal FR):** The Minister may administer oaths and receive affidavits from such external officials (FR `"Le ministre peut, dans le cadre de l’application de la présente loi ou des règlements, faire prêter les serments et recevoir les affidavits et les déclarations ou affirmations solennelles de tout agent"`).
  - Anchor: `"Le ministre peut, dans le cadre de l’application de la présente loi ou des règlements, faire prêter les serments et recevoir les affidavits et les déclarations ou affirmations solennelles de tout agent"`
- **`OGR-44-1` (`s. 44(1)`) — `kind` (`contestable`):** Encoded as `penalty`, whereas s. 44(1) creates the substantive offence (`"is guilty of an offence punishable on summary conviction"`) and leaves sentencing measures to the *Criminal Code* (compare `C-46` pilot `prohibition` for offence creation vs `penalty` where summary-conviction liability tier is bundled).
  - Anchor: `"is guilty of an offence punishable on summary conviction."`
- **`OGR-44-2` (`s. 44(2)`) — `kind` (`contestable`):** Encoded as `definition` without noting strain in `statement`, whereas barring duplicity objections (`"No information or complaint ... is open to objection..."` / `"ne peuvent être attaquées au motif..."`) also fits `prohibition` or `saving`.
  - Anchor: `"No information or complaint for an offence under this Act is open to objection on the ground that the information or complaint is for more than one matter of complaint or that it relates to more than one offence."`
- **`OGR-44.1-2` (`s. 44.1(2)`) — `kind` (`contestable`):** Encoded as `penalty` (matching maximum-measure framing in FR `"Le montant maximal de la pénalité"`), whereas EN frames s. 44.1(2) as a Ministerial discretionary `power` (`"The Minister may set..."`) and s. 44.1(1.1) states `"not to punish"`.
  - Anchor: `"The Minister may set the amount of the penalty for each act or omission at not more than $10,000."`

## Bilingual Pass Notes (*R. v. Daoust*)

All 120 rules received a full bilingual check against `src-data/laws-lois-xml/eng/acts/O-9.xml` and `src-data/laws-lois-xml/fra/lois/O-9.xml`:
- **Agree:** 106 rules
- **English-only defined terms (`Version anglaise seulement`):** 2 (`OGR-2-APPLICATION`, `OGR-2-PRESCRIBED`)
- **Diverge — shared meaning resolves (`diverge-shared-meaning`):** 9 (`OGR-27.1-2`, `OGR-33-1-ADMIN`, `OGR-36-2`, `OGR-38-1`, `OGR-44-1`, `OGR-44-2`, `OGR-44.2-4`, `OGR-44.2-10`, `OGR-47`)
- **Diverge — escalated (`diverge-escalate`):** 3 (`OGR-28.1-4`, `OGR-37-2.3A`, `OGR-38-2`)

## Against Prior Runs

- **Disagreements with prior runs:** `verifications` array for `oas-general-recovery` in `docs/rules-blocks.json` on `main` is currently `[]` (no prior verification files exist under `verifications/oas-general-recovery/`). `notes` on `main` records that the writer and stage 1 second reader (`Google Gemini (Antigravity)`) re-judged 120/120 clean after fixing 34 items; this fresh blind bilingual second reading disagrees on 10 rules (14 non-`ok` fields: 2 `wrong`, 5 `missing`, 7 `contestable`, plus 3 bilingual escalations).
- **Earlier runs' not-checked items covered:** No prior verification entry in `docs/rules-blocks.json`.

## Not Checked (Fixed Menu from `docs/lawyer-agent.md`)

- **French version:** Checked for 120 of 120 rules (not omitted).
- **Case law:** Not checked (packet-only authority; no case extracts in block).
- **Guidance divergence:** Not checked (ESDC / Service Canada administrative guidance outside packet).
- **Provisions outside the closure:** Not checked (OAS Parts I–III, OAS Regulations, *Department of Employment and Social Development Act*, *Income Tax Act* s. 180.2, *Tax Court of Canada Act*, *Federal Courts Act*, *Financial Administration Act*, *Interpretation Act* s. 39, *Criminal Code*, *Citizenship Act*, *Immigration and Refugee Protection Act*, *Corrections and Conditional Release Act*, *Statistics Act*, *Old Age Pensions Act* 1927).
- **Versions after the pinned date:** Not checked (pinned at `lims:pit-date` `2025-10-01`, snapshot `855cdfc`).

## Bottom Line

110 of 120 rules (946 of 960 fields) are `ok`. Two fields are `wrong` (`OGR-31-4.kind`, `OGR-44.1-2.actor`), five fields are `missing` (`OGR-26.1B.defLinks`, `OGR-38-1.statement`, `OGR-38-1.conditions`, `OGR-38-2.conditions`, `OGR-44.2-7-THIRD-PARTY.defLinks`), and seven fields are `contestable` (including three bilingual *R. v. Daoust* escalations on `OGR-28.1-4`, `OGR-37-2.3A`, and `OGR-38-2`). Because this run is by `Google Gemini` (the same model family recorded for the drafter in `docs/rules-blocks.json`), it is filed as `second-reading`; an independent non-Gemini `cross-family-judge` run and a separate fix PR remain needed.
