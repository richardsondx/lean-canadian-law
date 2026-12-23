# Cross-Family Blind Bilingual Audit — `cc-summary-conviction-information-defects`

- **Block:** `cc-summary-conviction-information-defects` (*Criminal Code*, R.S.C., 1985, c. C-46, Part XXVII, ss. 791–797)
- **Original Drafter:** `richardsondx` (OpenAI Codex GPT-6 family)
- **Independent Cross-Family Judge:** Google Gemini (`google/gemini-4-neon`, Antigravity, independent blind bilingual Lawyer Agent; operated by `@djennings016`)
- **Date:** 2026-12-21
- **Overall Verdict:** **PASS** (clears judgement queue)

---

## 1. Verified Packet Integrity (LF-Normalized SHA-256)
Strict packet-only blindness enforced (no prior verification files, registry notes, or git history were read by the judge). All four packet files matched their expected LF-normalized SHA-256 digests:
1. `src-data/laws-lois-xml/eng/acts/C-46.xml`: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518` (**MATCH**, `pit-date` 2026-07-18 / `current-date` 2026-07-21)
2. `src-data/laws-lois-xml/fra/lois/C-46.xml`: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679` (**MATCH**, `pit-date` 2026-07-18 / `current-date` 2026-07-21)
3. `CaLaw/Rules/CcSummaryConvictionInformationDefects.lean`: `5292e18a8733e8bcebfadd423c9cce8f1d7e341dc929f3533f12badfadd58033` (**MATCH**)
4. `results/cc-summary-conviction-information-defects-rules.json`: `78754226c99cb16dcd36a052fc7f0a5de83b52841f203f042498a8b8e42a13cf` (**MATCH**)

---

## 2. Completeness Across `ss. 791–797`
- `s. 791`, `s. 792`, `s. 793`: Repealed (`R.S., 1985, c. 27 (1st Supp.), ss. 173–175`) — properly excluded.
- `s. 794(1)`: Live — covered by `CC-794-1`. `s. 794(2)`: Repealed (`2018, c. 29, s. 68`) — properly excluded.
- `s. 795`: Live — all 6 incorporated Parts across all 3 incorporation branches covered (`CC-795-XVI`, `CC-795-XVIII`, `CC-795-XVIII.1`, `CC-795-XX`, `CC-795-XX.1`, `CC-795-XXII.01`).
- `ss. 796 and 797`: Repealed (`R.S., 1985, c. 27 (1st Supp.), s. 176`) — properly excluded.
- `sectionLabels := ["794", "795"]` accurately reflects the live sections in the range.

---

## 3. Summary Counts
- **Core 8 fields** (`provision`, `section`, `kind`, `actor`, `statement`, `conditions`, `overrides`, `quote` — 56 checks): **56 `ok`**, **0 `wrong`**, **0 `missing`**, **0 `contestable`**.
- **Extended fields** (`summaryConvictionInformationCond`, `defLinks`, `amounts`, `formula` — 28 checks): **28 `ok`**, **0 `wrong`**, **0 `missing`**, **0 `contestable`**.
- **Total field checks (12 fields × 7 rules = 84 checks):** **84 `ok`**, **0 `wrong`**, **0 `missing`**, **0 `contestable`**.
- **Lean–JSON 1-to-1 Parity:** **7 / 7 exact match**.
- **Override Edges:** **3 / 3 `ok`** (`CC-795-XVIII.1`, `CC-795-XX`, `CC-795-XX.1`, verbatim `"insofar as they are not inconsistent with this Part"` / `"dans la mesure où elles ne sont pas incompatibles avec la présente partie"`).
- **Bilingual (*R. v. Daoust*) Counts:** **6 `agree`**, **1 `diverge-shared-meaning`** (`CC-794-1`), **0 `diverge-escalate`**.

| Rule ID | Prov. | Core (8) | Extra (4) | Parity | Overrides | Bilingual (*Daoust*) |
|---|---|---|---|---|---|---|
| `CC-794-1` | `794(1)` | 8 `ok` | 4 `ok` | `ok` | `[]` (`ok`) | `diverge-shared-meaning` |
| `CC-795-XVI` | `795` | 8 `ok` | 4 `ok` | `ok` | `[]` (`ok`) | `agree` |
| `CC-795-XVIII` | `795` | 8 `ok` | 4 `ok` | `ok` | `[]` (`ok`) | `agree` |
| `CC-795-XVIII.1` | `795` | 8 `ok` | 4 `ok` | `ok` | 1 `ok` | `agree` |
| `CC-795-XX` | `795` | 8 `ok` | 4 `ok` | `ok` | 1 `ok` | `agree` |
| `CC-795-XX.1` | `795` | 8 `ok` | 4 `ok` | `ok` | 1 `ok` | `agree` |
| `CC-795-XXII.01` | `795` | 8 `ok` | 4 `ok` | `ok` | `[]` (`ok`) | `agree` |

---

## 4. Bilingual (*R. v. Daoust*) Note (No Escalations)
- **`CC-794-1`** (`diverge-shared-meaning`, non-failing): EN `proviso`/`qualification` vs. FR `limitation`/`réserve` resolve cleanly to the shared core of legal carve-outs/qualifiers not required to be pleaded or negatived in a Part XXVII information; the rule `statement` expressly recites both lists and reserves any edge case turning on a difference between them.
- **`CC-795-*`** (all 6 rules: `agree`): Complete syntactic and substantive equivalence across all three incorporation branches.

---

## 5. Concrete Findings
None (`0 wrong`, `0 missing`, `0 contestable`, `0 diverge-escalate`).

---

## 6. Mandatory `notChecked` List
- `CaLaw.Rules.CcSummaryConvictionCommencement` Lean definitions of `rule_CC_785_INFORMATION` and `rule_CC_785_PROCEEDINGS` (underlying statutory definitions in `s. 785` were verified directly in EN/FR `C-46.xml`).
- `CaLaw.Rules` core schema, `SummaryConvictionInformationCond` evaluator, helper proof predicates, and live `lake build` execution.
- Generator script `tools/rules_cc-summary-conviction-information-defects.py`.
- `docs/rules-blocks.json`, `verifications/`, git log, and prior review notes (excluded per strict packet-only blindness).
- Substantive provisions inside the six incorporated Parts (Parts XVI, XVIII, XVIII.1, XX, XX.1, XXII.01) beyond their Part titles in `C-46.xml`, and judicial case law interpreting `ss. 794–795`.
