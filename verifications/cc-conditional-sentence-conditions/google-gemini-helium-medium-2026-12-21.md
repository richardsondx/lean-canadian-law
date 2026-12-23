# Second Reading — `cc-conditional-sentence-conditions`

- **Block:** `cc-conditional-sentence-conditions` (`Conditional sentence conditions`, *Criminal Code*, R.S.C., 1985, c. C-46, Part XXIII, ss. 742.3 and 742.31)
- **Layer:** `second-reading` (per `docs/judge-prompt.md`, filed as `second-reading` because `docs/rules-blocks.json` on `main` does not explicitly record the drafter's model family in a dedicated field; original contribution by `djennings016`, corrective review by OpenAI Codex GPT-6 Steward)
- **Model family and version:** `Google Gemini` (`google/gemini-helium-medium`)
- **Date:** `2026-12-21`
- **Statement hash:** `stmt-eaea42af` (from `docs/rules-blocks.json` on `main`; `agent.txt` listed `stmt-54a3152d`)
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`
  - EN `C-46.xml`: `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `C-46.xml`: `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
  - EN `SOR-2014-304.xml`: `lims:pit-date="2018-11-23"`, SHA-256 `dee05360f4d9ec62b7f6a3743508a61f2572b64110057df6926f9e371e5377ba`
  - FR `DORS-2014-304.xml`: `lims:pit-date="2018-11-23"`, SHA-256 `f628473b7c263748321e305dad3510a2a38db8573905dce96242de1e18e48b76`
- **Raw verdicts:** [google-gemini-helium-medium-2026-12-21.json](google-gemini-helium-medium-2026-12-21.json)

## Scope

- **Rules judged:** 22 (`CC-742.3-1` through `CC-742.3-10`, `CC-742.31-1` through `CC-742.31-4`)
- **Fields judged:** 176 (22 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Repealed provisions checked:** `742.3(1.1)`, `(1.2)`, `(1.3)` (`2019, c. 25, s. 303`) properly excluded as operative rules.

## Mechanical Layers (Layers 0–2)

- `python3 tools/check_golden.py --committed-only`: PASS (`every committed-file golden expectation reproduced (0 fault(s) moved to the table class)`)
- `python3 tools/check_counts.py`: PASS (`counts.json agrees with every recountable CSV`)
- `python3 tools/rules_cc-conditional-sentence-conditions.py`: PASS (regenerated 22 rules identically to committed files; working tree unchanged)
- `python3 tools/accounting.py --rules results/cc-conditional-sentence-conditions-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: PASS (`accounting: 22 rules, 0 unaccounted items`)
- `lake env lean CaLaw/Rules/CcConditionalSentenceConditions.lean`: PASS (exit 0)
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/Rules/CcConditionalSentenceConditions.lean`: 0 matches
- `comparators` / `boundary`: `not-applicable` (no typed formulas)

## Findings

- **Defects by field and class:** None (`0` wrong, `0` missing, `0` contestable across 176 fields).
- **Gap calls (3):**
  - `CC-742.3-1`: Definition of `"offender"` (`Criminal Code` s. 2 / external dependency).
  - `CC-742.3-2-a.1`: Prescribed bodily substances (`SOR/2014-304`).
  - `CC-742.3-2-a.2`: Form 51 content and service rules (`Criminal Code` Part XXVIII).
- **Escalations (3 — all already reserved in rule statements):**
  - `CC-742.3-1`: EN `"in advance"` vs. FR `"prévenir"` (no express advance qualifier) for name/address changes.
  - `CC-742.3-2-a.3`: EN `"the justice"` vs. FR `"le tribunal"` (the court) for exception conditions.
  - `CC-742.3-2-c`: EN `"support or care"` (disjunctive) vs. FR `"prendre soin ... et de subvenir"` (conjunctive).
- **Minor bilingual note:** `CC-742.3-3` EN `"take reasonable measures"` vs. FR `"prend les mesures voulues"`.
- **Cross-check of external regulation:** `SOR/2014-304` / `DORS/2014-304` s. 15 matches `CC-742.3-9` verbatim (destruction within one year after the day the sample is provided).

## Against Prior Runs

- **Disagreements with prior runs:** None. Both prior runs (`google-gemini-4-neon-2026-12-17.md` and `corrective-steward-final.md`) also returned `pass` across all 22 rules.
- **Note on prior runs' scope:** Our blind reading independently flagged the same EN/FR wording differences (`CC-742.3-1`, `CC-742.3-2-a.3`, `CC-742.3-2-c`) and verified `SOR/2014-304` s. 15 directly from the pinned EN/FR XML.

## Not Checked

- French version (fixed 5-item menu retained; targeted EN/FR XML comparison was performed for ss. 742.3, 742.31, and SOR/2014-304 s. 15, with unresolved bilingual readings reserved above)
- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

## Bottom Line

**PASS** — All 22 rules and 176 fields accurately reflect the pinned English and French statutory text of *Criminal Code* ss. 742.3 and 742.31 and the cited destruction period in `SOR/2014-304` s. 15, with zero defects found.
