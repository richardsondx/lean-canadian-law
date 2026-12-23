# Cross-family judge run: `cc-parole-ineligibility-review-application`

- **Block:** `cc-parole-ineligibility-review-application` (`Parole ineligibility review applications`)
- **Act & scope:** Criminal Code (`C-46`), Part XXIII: ss. 745.6 and 745.61
- **Layer:** `cross-family-judge`
- **Model family and version:** Google Gemini (`google/gemini-helium-medium`)
- **Same family as drafter?** No. `docs/rules-blocks.json` on `upstream/main` records the drafter's family in `verifications[0].who` (`"Separate blind Steward review, OpenAI Codex GPT-6 family, same model family as drafter"`).
- **Date:** 2026-12-21
- **Statement hash:** `stmt-eaea42af` (from `docs/rules-blocks.json` / claim issue #1504; child brief hash `stmt-cd16e126`)
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, bilingual Criminal Code `pit-date` `2026-07-18`, `current-date` `2026-07-21`
  - EN `src-data/laws-lois-xml/eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `src-data/laws-lois-xml/fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdicts artifact:** `verifications/cc-parole-ineligibility-review-application/google-gemini-helium-medium-2026-12-21.json` (SHA-256: `8c07c33f154263d2c7997949ab73f5ab54592ef729f27c904a584b0d4f281fcc`)

## Scope

- **Rules judged:** 34 / 34 (`CC-745.6-1` through `CC-745.61-5`; `s. 745.6(3)(c)` is a repealed placeholder, effective `2026-07-15`, `2026, c. 11, s. 44`, rightly excluded as an operative rule).
- **Fields judged:** 272 / 272 (8 fields per rule: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Typed formulas:** 0 (all 34 rules carry prose formulas; `comparators`, `boundary`, and `properties` are `not-applicable`).
- **Override edges:** 8 total, 7 internal (`targetEncoded = true` on `CC-745.6-1`), 1 external (`targetEncoded = false` on `CC-745.6-2.3-SAVING`).
- **Definition links:** 25 links across the block; all external targets (`CC-2-AG`, `CC-2-CLP`, `CC-2-COURT-OF-APPEAL`, `CC-2-PERSON`, `CC-2-VICTIM`) resolve in declared `dependsOn` slices.

## Mechanical Layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/rules_cc-parole-ineligibility-review-application.py --check`: `34 rules ... 8 edges with 7 internal; 25 definition links; 57 prose conditions; zero typed formulas; four Lean golden checks; all bilingual designation, threshold, commencement, repeal, quote, override-words and section checks pass`
- `lake env lean CaLaw/Rules/CcParoleIneligibilityReviewApplication.lean`: exited 0
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: none found
- `python3 tools/accounting.py --rules results/cc-parole-ineligibility-review-application-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 34 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-parole-ineligibility-review-application-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`

## Findings

- **Verdict counts:** 272 `ok`, 0 `wrong`, 0 `missing`, 0 `contestable`.
- **Defects by field and class:** None.
- **Escalations:** None.
- **Gap calls (14 across the block):**
  - `CC-745.61-1`, `CC-745.61-5` (`defLinks`): Criminal Code s. 2 defines `"superior court of criminal jurisdiction"`, which is not encoded in any declared `dependsOn` slice (`pilot-cc`, `cc-foundations-general`, `cc-appeals-supreme-court`).
  - `CC-745.6-1`, `CC-745.6-1-a.1`, `CC-745.6-2`, `CC-745.6-2.1`, `CC-745.6-2.2`, `CC-745.6-2.2-b`, `CC-745.6-2.3-SAVING`, `CC-745.6-2.3-WINDOW`, `CC-745.6-2.6`, `CC-745.61-1`, `CC-745.61-3-a`, `CC-745.61-4`: External amending-Act commencement/transitional provisions (`S.C. 1996, c. 34, s. 6`; `S.C. 2011, c. 2, ss. 7–8`; `SI/2011-108`), pre-2011 historical versions, and cited case law (`Dell, 2018 ONCA 674`; `Joseph, 2026 ONCA 317`) lie outside the consolidated `C-46.xml` packet.
  - `CC-745.6-1-c`, `CC-745.6-2.2-a`, `CC-745.6-2.5-a`, `CC-745.6-2.5-b`, `CC-745.61-1`, `CC-745.61-2`, `CC-745.61-5`: External provisions `ss. 745.63`, `745.64`, and `746` lie outside this block's scope.
  - `CC-745.6-3-d`: Renamed superior court title (`Court of King's Bench`) depends on law outside the consolidated `C-46.xml` wording (`"Court of Queen’s Bench"`).

## Bilingual Notes (*R. v. Daoust* pass — all 34 rules checked in EN and FR)

- `CC-745.6-2.6`: EN `"finally disposed of"` is narrower than FR `"il a été statué"` (no `"définitivement"`); rule encodes the narrower EN wording.
- `CC-745.6-2.8`: EN `"another relative of the victim"` vs FR `"un autre membre de sa famille"`; minor phrasing nuance.
- `CC-745.61-1-c`: EN `"any other written evidence"` vs FR `"tout autre document"`; divergence already explicitly noted and reserved in the rule.
- `CC-745.6-2.3-WINDOW` & `CC-745.6-2.5-a`: EN cites paragraphs `745.61(3)(a)` / `745.63(6)(a)` while FR cites unlettered subsections `745.61(3)` / `745.63(6)` describing the set-time decision.
- `CC-745.6-2.2-a`, `CC-745.6-2.4`, `CC-745.6-2.5-b`: FR explicitly specifies five-year periods begin `"le lendemain"` (the day after); already noted in each rule.
- `CC-745.6-2.7`: Official FR text contains the grammatical typo `"des demandes visée"` with no change in operative meaning.

## Against Prior Runs

- **Disagreements with prior runs:** None (0 disagreements with the Steward final second reading dated 2026-12-17, which passed 34/34 records and 238/238 ordinary fields after resolving its 3 initial findings P1–P3).
- **Earlier runs' not-checked items covered here:** Independent cross-family blind verification against both official EN and FR `C-46.xml` texts; no case-specific eligibility/calendar calculations performed.

## Not Checked

- `case law` (packet-only authority; `Dell` and `Joseph` citations were not independently checked against full reported decisions)
- `guidance divergence`
- `provisions outside the closure` (`ss. 745.63`, `745.64`, `746`, and external amending Acts `S.C. 1996, c. 34` / `S.C. 2011, c. 2`)
- `versions after the pinned date` (after `pit-date` `2026-07-18` / `current-date` `2026-07-21`)

*(Note: `French version` WAS checked for all 34 rules.)*

## Bottom Line

**Pass.** Independent cross-family verification (`Google Gemini`, `google/gemini-helium-medium`) confirms all 34 rules (272 fields) of `cc-parole-ineligibility-review-application` accurately reflect the pinned bilingual Criminal Code `ss. 745.6–745.61` consolidation (`855cdfc65207a6906c414e09a77d7f93267c5356`, `pit-date` `2026-07-18`), with zero defects, zero disagreements with the prior Steward final second reading, and all external dependencies, amending Acts, and case-law references explicitly recorded as gap calls / not-checked limits.
