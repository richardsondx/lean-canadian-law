# Verification summary: `cc-assaults` (`Uttering threats and assault`)

- **Block:** `cc-assaults` (Criminal Code, C-46, Part VIII, ss. 264.1 to 270.1)
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `main` does not record the drafter's model family, so per `docs/judge-prompt.md` this run is filed as `second-reading` rather than `cross-family-judge`)
- **Reviewer of record:** independent lawyer agent; Google Gemini, Gemini Helium (Medium)
- **Date:** 2026-12-21
- **Source version:** Justice Canada Criminal Code (C-46), consolidation `2026-07-22`; LIMS `pit-date` `2026-07-18`, `current-date` `2026-07-21`
  - EN SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
  - Local `src-data/laws-lois-xml` HEAD: `855cdfc65207a6906c414e09a77d7f93267c5356` (C-46 EN/FR files byte-identical by SHA-256 to snapshot `37bd482b1bbcff2da542853f6b14c7cf5b6f836f`)
- **Statement hash:** `stmt-fc509f1b` (in `docs/rules-blocks.json` on `main`); note `block agent.txt` lists `stmt-2004bbed`
- **Raw verdicts:** [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json)

## Scope

- **Rules judged:** 40 (all rules in `results/cc-assaults-rules.json`)
- **Fields judged:** 320 (40 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Mechanical pre-pass:**
  - `python3 tools/rules_cc-assaults.py check` — pass (40 rules, 15 definitions, 6 override edges [4 resolved, 2 unencoded], 39 defLinks, 3 combination theorems; all quote, override-words and section checks pass)
  - `python3 tools/check_golden.py --committed-only` — pass
  - `python3 tools/check_counts.py` — pass
  - `sorry` / `native_decide` scan in `CaLaw/` and `Rules/` — clean
  - `python3 tools/accounting.py --rules results/cc-assaults-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — 4 flags (`CC-265-1`, `CC-265-2`, `CC-267`, `CC-270.01-1` inferring `CC-270.1-2`), all 4 confirmed as documented false positives because s. 270.1(2) applies strictly `"For the purpose of subsection (1)"`.
  - `comparators`, `boundary`, `properties`: `not-applicable` (0 typed formulas).

## Findings

- **Counts across 320 fields:** `311 ok`, `6 contestable`, `2 wrong`, `1 missing`
- **By field and class:**
  - `statement` (`contestable` × 5):
    - `CC-264.1-1`: omits `"in any manner"` (`"de quelque façon"`).
    - `CC-268-1`: named-gap note mentions only `s. 268(3)` extension of `"wounds"`/`"maims"`, omitting in-force `s. 268.1(1)` sterilization extension (`2026, c. 10, s. 1`).
    - `CC-269.1-4`: follows EN exception (`"except as evidence that the statement was so obtained"`) without noting divergent FR (`"sauf à titre de preuve de cette infraction"`).
    - `CC-270.02`: labels offence `"aggravated assault of a peace officer"` (echoing marginal note) rather than any `"assault referred to in section 270"`.
    - `CC-270.03`: follows EN `"arising out of the same event or series of events"` without noting divergent FR (`"basée sur les mêmes faits"`).
  - `overrides` (`contestable` × 1):
    - `CC-269.1-3`: single `exception` edge quotes only the superior-orders defence bar, stopping before the exceptional-circumstances bar.
  - `defLinks` (`wrong` × 2):
    - `CC-270.02`: surplus `CC-2-PO` link (`"peace officer"` is in the marginal note and `s. 270(1)(a)`, not in enacted text of `s. 270.02`, which also covers public officers and non-officer victims).
    - `CC-270.02-P`: surplus `CC-2-PO` link on the penalty clause.
  - `conditions` (`missing` × 1):
    - `CC-270.03`: qualifying conditions (`law enforcement officer, as defined in subsection 445.01(4)`, and another punishment for an offence arising out of the same event/series of events) are omitted from `conditions`.
- **Gap calls:** 7 (external statutes referenced in s. 2 `"peace officer"`, case-law mental elements for `s. 264.1(1)` and `s. 269`, ordinary meanings in `ss. 268(1)` and `270.02`, summary conviction measure `s. 787`, and `s. 445.01(4)` definition of `"law enforcement officer"`).
- **Escalations:** 2 bilingual divergences (`s. 269.1(4)` admissibility exception; `s. 270.03` same-event vs `mêmes faits` trigger).

## Against prior runs

Compared after completing blind verdicts against `verifications/cc-assaults/openai-codex-gpt-6-luna-2026-12-15.json`:

- **Shared non-`ok` findings (6):** `CC-269.1-3.overrides` (`contestable`), `CC-269.1-4.statement` (`contestable`), `CC-270.02.statement` (`contestable`), `CC-270.02-P.defLinks` (`wrong`), `CC-270.03.statement` (`contestable`), `CC-270.03.conditions` (`missing`).
- **Additional findings flagged here (3):** `CC-264.1-1.statement` (`contestable`), `CC-268-1.statement` (`contestable`), `CC-270.02.defLinks` (`wrong`).
- **Disagreements (24 total, including the 3 above):**
  - 13 diffs on definition/scope rules where Codex marked `conditions: missing` for scope qualifiers (`"In this Act"`, `"For the purposes of this section"`) and this run marked `ok` because the qualifiers live in `statement`.
  - Remaining 8 diffs: `CC-2-BH.statement`, `CC-268-4.overrides`, `CC-269.1-1.actor`, `CC-269.1-1P.actor`, `CC-269.1-4.conditions`, `CC-270-1.conditions`, `CC-270.03.actor`, and `CC-270.1-2.statement`.

## Not checked

- French version
- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

*(All five fixed-menu items are listed per run instructions. Targeted EN/FR XML comparisons were performed during judging and surfaced the two bilingual escalations recorded above.)*

## Bottom line

The block passes all Layer 0–2 mechanical checks (with the 4 documented `s. 270.1(2)` accounting false positives confirmed). Nine anchored field findings (2 `wrong`, 6 `contestable`, 1 `missing`) and 2 bilingual escalations are recorded for a separate fix/adjudication PR. No rules were edited in this verification run.

*Note: Intersections with CBCA or provincial Securities Acts — none in this Criminal Code Part VIII block.*
