# Cross-family verification: `cc-summary-appeal-initiation-release`

- **Block:** `cc-summary-appeal-initiation-release` (*Summary appeal initiation and release*, Criminal Code Part XXVII, ss. 812–820)
- **Statement hash:** `stmt-3bc612ef`
- **Layer:** `cross-family-judge` (Layer 4)
- **Reviewer of record:** Independent cross-family lawyer agent, Google Gemini (Gemini Helium Medium), `2026-12-21`
- **Same family as drafter?** No. `docs/rules-blocks.json` on `main` records the drafter's model family under `verifications[0].who` as `"Independent blind second reader, OpenAI Codex GPT-6 Luna (same model family as drafter)"`.
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code `C-46` English (`eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18` / `current-date` `2026-07-21`.
- **Raw verdicts:** [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json)

## Scope

- **Rules judged:** 34 / 34 (`CC-812-1` through `CC-820-2`)
- **Fields judged:** 272 / 272 (34 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Priority / corporate-law intersection:** None. This is a Criminal Code summary conviction appellate-procedure block with no CBCA, provincial Securities Act, ITA, ETA, or BIA intersection.

## Mechanical layers run

- `python3 tools/rules_cc-summary-appeal-initiation-release.py --check`: `34 rules {'applicationGate': 1, 'definition': 4, 'duty': 15, 'exemption': 1, 'permission': 8, 'power': 4, 'saving': 1}; 7 edges (5 resolved); 100 definition links; 60 prose conditions; 8 golden theorems; 4 worked golden cases. All paired scope, repeal, version, quote and override-words checks passed.`
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/accounting.py` (EN): `accounting: 34 rules, 0 unaccounted items`
- `python3 tools/accounting.py` (FR): `CC-813 [quote/T0] quote not found in the official XML; packet text unavailable` (1 expected English-only `Rule.quote` flag)
- `python3 tools/comparators.py` (EN+FR): `comparator accounting: 0 formula rules, 0 unaccounted items` (`not-applicable`)
- `lake env lean CaLaw/Rules/CcSummaryAppealInitiationRelease.lean`: passed (`LEAN_OK`)
- `sorry` / `native_decide` grep on `CaLaw/Rules/CcSummaryAppealInitiationRelease.lean`: 0 matches

## Findings

Field-level verdict totals (272 fields):

| Verdict | Count |
|---|---:|
| `ok` | 245 |
| `missing` | 11 |
| `wrong` | 7 |
| `contestable` | 9 |

### Defects by field and class

- **`defLinks` — `missing` ×10 (Pattern 18: dropped definition links):**
  - `CC-812-2`: omits `CC-785-SUMMARY-CONVICTION-COURT` (encoded in dependency `CcSummaryConvictionCommencement.lean`, linked on `CC-819-1`).
  - `CC-813-b-ORDER`, `CC-813-b-SENTENCE`, `CC-813-b-VERDICT`: omit `CC-785-INFORMANT` (encoded in `CcSummaryConvictionCommencement.lean`).
  - `CC-816-1`: omits `CC-785-SUMMARY-CONVICTION-COURT`.
  - `CC-817-1`: omits `CC-785-SUMMARY-CONVICTION-COURT` and `CC-785-PROCEEDINGS`.
  - `CC-817-2`: omits `CC-785-PROSECUTOR` (linked on sibling rules `CC-817-1` and `CC-817-1-RECOGNIZANCE`).
  - `CC-817-3`: omits `CC-2-AG` (encoded in `CcFoundationsGeneral.lean`).
  - `CC-819-2`: omits `CC-785-PROSECUTOR`.
  - `CC-820-2`: omits `CC-785-ORDER` and `CC-785-SENTENCE`.
- **`defLinks` — `wrong` ×7 (Pattern 20: surplus definition links):**
  - `CC-813-a-CONVICTION-ORDER`, `CC-813-a-SENTENCE`, `CC-813-a-VERDICT`, `CC-813`: copy-pasted section-wide `defLinks` list carries definitions unused by each individual branch (e.g., `CC-2-PERSON`, `CC-2-PROSECUTOR`, `CC-2-MENTAL-DISORDER`, `CC-2-UNFIT-TO-STAND-TRIAL`, `CC-785-INFORMATION`).
  - `CC-814-2`, `CC-814-3`, `CC-815-1`: link `CC-785-PROCEEDINGS`, though those provisions do not use the term `"proceedings"` / `"procédures"`.
- **`overrides` — `contestable` ×8:**
  - All 7 s. 813 rules (`CC-813-a-*`, `CC-813-b-*`, `CC-813`) encode `"Except where otherwise provided by law"` only in `conditions` (or omit it on `CC-813`) without an `exception` override edge (`targetEncoded: false`).
  - `CC-820-1`: edge target `"813"` resolves to rule `CC-813` (the Attorney General of Canada appeal rights clause) rather than the defendant's appeal right rules (`CC-813-a-CONVICTION-ORDER` / `CC-813-a-SENTENCE`).
- **`conditions` — `missing` ×1, `contestable` ×1:**
  - `CC-813`: omits `"No other law provides otherwise."` from the shared chapeau `"Except where otherwise provided by law"`, unlike all six sibling s. 813 rules (Pattern 31).
  - `CC-812-2`: includes EN-only `"verdict"` while FR lists only `"condamnation, ordonnance ou sentence"`.

### Gap calls & escalations

- **Gap calls:** Successor-court name mapping for s. 812(1) (e.g., Court of King's Bench in NB, MB, SK, AB); provincial/territorial court rules for s. 815(1) notice manner/period; Criminal Code s. 515 release-order mechanics (s. 816(1)); outside-slice incorporated provisions ss. 495.1, 512.3, and 524 (s. 816(2)).
- **Escalation (1):** `CC-812-2` EN/FR divergence — EN lists `"a conviction, order, sentence or verdict"`, whereas FR lists `"une condamnation, ordonnance ou sentence"` only (narrower shared meaning under *R. v. Daoust* omits `"verdict"`).

## Against prior runs

Compared **after** writing our blind verdicts against `openai-codex-gpt-6-luna-round-4-2026-12-18.json` (which sustained all 34 rules with 0 outstanding corrections):

- Disagreements on **18 rules / 27 field verdicts**: `defLinks` (10 `missing`, 7 `wrong`), `overrides` (8 `contestable`), `conditions` (1 `missing`, 1 `contestable`).
- Agreement: `kind`, `actor`, `statement`, `amounts`, and `formula` are all `ok` across all 34 rules; both runs also flag the s. 812(2) EN/FR `"verdict"` divergence and s. 812(1) successor-court gap.
- Earlier runs' not-checked items covered here: none of the four external items (case law, guidance, post-pin versions, successor courts) could be closed from the packet alone; inline EN/FR comparison notes are recorded per rule.

## Not checked

- French version (fixed menu retained; EN/FR XML compared inline per rule, no formal judicial bilingual adjudication claimed)
- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

## Bottom line

Core substantive rules (`kind`, `actor`, `statement`, `amounts`, `formula`) are accurate across all 34 rules, and mechanical layers pass. However, cross-family review surfaced **11 missing**, **7 wrong (surplus)**, and **9 contestable** field verdicts — primarily systematic `defLinks` inconsistencies (missing encoded dependency links and copy-pasted blanket s. 813 lists), a missing chapeau condition on `CC-813`, an ambiguous `overrides` target `"813"` on `CC-820-1`, and the s. 812(2) EN/FR `"verdict"` divergence. Per role separation, no rules are edited in this PR; fixes should travel in a separate PR.
