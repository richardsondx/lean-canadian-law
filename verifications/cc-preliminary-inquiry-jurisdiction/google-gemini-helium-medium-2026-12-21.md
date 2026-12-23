# Independent Verification: `cc-preliminary-inquiry-jurisdiction`

- **Block**: `cc-preliminary-inquiry-jurisdiction` (`Preliminary inquiry jurisdiction`, Criminal Code C-46, Part XVIII ss. 535, 536, 536.1, 536.2)
- **Statement hash**: `stmt-b7244971`
- **Layer**: `second-reading` (conservatively filed as `second-reading` because `docs/rules-blocks.json` on `main` has no explicit top-level drafter model field; `verifications[0]` says `"(same family; not cross-family credit)"` for `openai-codex-gpt-6-luna`, indicating the drafter was OpenAI Codex — a different model family from Google Gemini)
- **Reviewer of record**: Independent lawyer agent (bilingual source-first verifier), Google Gemini (Gemini Helium Medium)
- **Date**: 2026-12-21
- **Source version**: Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, Criminal Code C-46 EN/FR, `pit-date` 2026-07-18 (`current-date` 2026-07-21); EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdicts JSON**: [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json) (SHA-256 `d115950256a22296a8f7957c1f6f8574f3170db089f26b3f4827daf26701771c`)

## Summary of Verdicts

- **Rules judged**: 25 rules × 8 fields = **200 fields** (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Counts**: **196 `ok`**, **0 `wrong`**, **0 `missing`**, **4 `contestable`**
- **By field**:
  - `kind`: 25 ok
  - `actor`: 24 ok, 1 contestable (`CC-536.1-4.01`)
  - `statement`: 24 ok, 1 contestable (`CC-536.1-4.01`)
  - `conditions`: 23 ok, 2 contestable (`CC-535`, `CC-535-OTHER`)
  - `amounts`: 25 ok
  - `formula`: 25 ok
  - `overrides`: 25 ok
  - `defLinks`: 25 ok

## Contestable Findings

1. **`CC-535` (`conditions`) & `CC-535-OTHER` (`conditions`)**: Both include `"applying the maximum legally applicable to the accused"`, which does not appear in s. 535 EN (`"punishable by 14 years or more of imprisonment"`) or FR (`"passible d’un emprisonnement de quatorze ans ou plus"`). Flagged as `contestable` so packet-only statutory text is kept distinct from external interpretive gloss.
2. **`CC-536.1-4.01` (`actor` & `statement`)**: Bilingual EN/FR divergence (Error Pattern 25 family): EN says `"the justice or judge shall endorse"`, while FR says `"le juge de paix inscrit"` (omitting `"ou le juge"`). `actor` notes `(English wording)` without stating the FR wording or *R. v. Daoust* shared-meaning analysis; `statement` states `"The justice or judge must endorse..."` without mentioning the FR divergence.

## Mechanical Checks

- `python3 tools/rules_cc-preliminary-inquiry-jurisdiction.py`: `25 rules; 7 edges (0 resolved, 7 marked unencoded); 14 definition links; 28 prose conditions` — all quote, override-words and section checks pass.
- `lake env lean CaLaw/Rules/PreliminaryInquiryJurisdiction.lean`: exited 0 clean.
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: 0 matches.
- `python3 tools/check_golden.py --committed-only`: PASSED.
- `python3 tools/check_counts.py`: PASSED.
- `python3 tools/accounting.py --rules results/cc-preliminary-inquiry-jurisdiction-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `25 rules, 7 unaccounted items` — all 7 match the previously documented back-references to deemed-election status in ss. 536(2), 536(4.1), 536(4.12), 536.1(2), 536.1(4), 536.1(4.02), and 536.1(4.2).
- `comparators` / `boundary` / `properties`: `not-applicable` (no typed formulas).

## Disagreements with Prior Runs

Compared only after writing the blind JSON verdicts above:

- Prior OpenAI Codex runs (`steward-corrective-reread.md`, `second-reading-final.md`) passed `CC-535`/`CC-535-OTHER` `conditions` and `CC-536.1-4.01` `actor`/`statement`.
  - On `CC-535`/`CC-535-OTHER`, this run flags `"applying the maximum legally applicable to the accused"` as `contestable` under packet-only authority (the Steward reread relied on external case-law/transition context).
  - On `CC-536.1-4.01`, this run flags the unrecorded FR actor restriction (`le juge de paix`) as `contestable` on both `actor` and `statement` for *R. v. Daoust* adjudication.
- Agreement: both agree there are 0 `wrong` and 0 `missing` rules/fields, the 7 accounting flags are back-references, and `CC-536.1-6` cleanly gates Nunavut away from s. 536.

## Gap Calls & Not-Checked Menu

- **Gap calls**: `CC-2-JUSTICE` lives outside this block's `dependsOn` (in `cc-jury-prior-convictions-jurisdiction`); `CC-536.1-6` `overrides` targets whole section `"536"` (`targetEncoded = false`) rather than encoded subsections `536(1)`–`(5)`.
- **Not checked** (from the 5-item menu; `French version` **was** checked in this run):
  - `case law`
  - `guidance divergence`
  - `provisions outside the closure`
  - `versions after the pinned date`
- **Priority-area note**: Criminal Code (procedural/jurisdictional preliminary inquiry block); no direct intersections with CBCA or provincial Securities Acts.
