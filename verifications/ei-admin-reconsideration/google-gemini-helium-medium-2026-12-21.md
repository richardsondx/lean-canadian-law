# Verification Summary: `ei-admin-reconsideration`

- **Block:** `ei-admin-reconsideration` — Administration: rescission, reconsideration and appeals
- **Act:** Employment Insurance Act (`E-5.6`), Part VI, ss. 111–125 (ss. 116–123 and s. 125(15) repealed)
- **Layer:** `second-reading` (the block's registry entry on `main` does not record the drafter's model family; per `docs/judge-prompt.md` and `docs/lawyer-agent.md`, this run is filed as `second-reading`, not `cross-family-judge`)
- **Model family and version:** Google Gemini (Gemini Helium, Medium)
- **Date:** 2026-12-21
- **Source version:** Justice Canada bilingual XML snapshot `855cdfc65207a6906c414e09a77d7f93267c5356` (`docs/source-commit.txt`); `lims:pit-date` `2026-06-18`; `lims:current-date` `2026-06-21`; EN SHA-256 `21335cfa7e2ffbbced2e84a092d59b59dd4b78bd80c0a8c831caaf81091f15e0`; FR SHA-256 `3e725dea0a2f5a36a2cf49c593fe63372c12089ff9884fa13009ddd64ee0e3f6`
- **Statement hash:** `stmt-4718e36e`
- **Raw verdicts:** [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json)

## Scope

- **Rules judged:** 32 (all rules in `results/ei-admin-reconsideration-rules.json`)
- **Fields judged:** 256 (all 8 semantic fields per rule: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual pass:** Performed for all 32 rules against official EN and FR `E-5.6.xml` (host sections, excluding ReadAsText adaptations for COVID-19 emergency benefit s. 153.1306).

## Mechanical layers run

- `python3 tools/rules_ei-admin-reconsideration.py --check`: `E-5.6 ei-admin-reconsideration: 32 rules (3 definitions), 9 override edges (4 resolved inside the block, 5 marked unencoded), 0 defLinks, 3 combination theorems; all quote, override-words and section checks pass`
- `lake env lean CaLaw/Rules/EiAdminReconsideration.lean`: exited 0
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: 0 matches
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/accounting.py --rules results/ei-admin-reconsideration-rules.json --xml src-data/laws-lois-xml/eng/acts/E-5.6.xml`: `32 rules, 1 unaccounted items` — the single documented false positive (`EIA-125-1-AUTH [overrides/T1] trigger 'deemed'`), carried on sibling rule `EIA-125-1-DEEM`
- `python3 tools/comparators.py --rules results/ei-admin-reconsideration-rules.json --xml-en src-data/laws-lois-xml/eng/acts/E-5.6.xml --xml-fr src-data/laws-lois-xml/fra/lois/E-5.6.xml`: `0 formula rules, 0 unaccounted items` (prose-only block; `comparators`, `boundary`, and `properties` are `not-applicable`)

## Findings

- **Counts:** `226 ok`, `0 wrong`, `29 missing`, `1 contestable` (256 total fields)
- **Defects by field and class:**
  - `defLinks` `missing` × 27: s. 2(1) defined terms used in the provision text (`Commission`, `benefits`, `claimant`, `employer`, `Minister`, `affidavit`, `prescribed`, `overpayment of benefits`) have no `EIA-2-*` rules in `ei-regular-benefits` or this slice; `EIA-125-2`, `EIA-125-3`, `EIA-125-11`, `EIA-125-14`, and `EIA-125-17` contain no E-5.6 s. 2(1) defined terms.
  - `overrides` `missing` × 2: `EIA-125-12` and `EIA-125-13` encode their `deeming` edge but omit an `exception` edge for the challenge carve-out (`"unless it has been called into question by the Commission or by a person acting for it or for Her Majesty"` / `"unless called into question..."`), unlike sibling `EIA-125-1-DEEM`.
  - `kind` `contestable` × 1: `EIA-125-2` combines a permissive multi-offence charging rule (`"may be for one or more offences"`) and a saving rule (`"no information ... is objectionable or insufficient"`) under a single `saving` kind (Pattern 43).

### Escalations & Bilingual Notes

1. **`EIA-125-16` (irreconcilable EN/FR divergence, already preserved in rule statement):** EN names `"fines, penalties, interest and repayment of overpayments of benefits"`; FR names `"au titre des cotisations"` (contributions). Avoids Pattern 25 by explicitly recording both and marking the divergence unresolved.
2. **`EIA-125-14` (bilingual drafting defect):** FR `"requis en vertu de cette partie ou d’un règlement"` literally points back to `"la partie IV"` just excluded at the start of the sentence, whereas EN says `"required by or under this Act, other than Part IV, or the regulations"`. Escalated for adjudication; coherent EN/shared non-Part-IV reading retained.
3. **`EIA-125-2` (rule kind):** Should the rule remain `saving` or be split into `permission` + `saving`?
4. **Minor EN/FR phrasing notes:** `EIA-125-5` EN adds `"and without any other proof"` (absent in FR); `EIA-125-17` EN includes `"acquiesced in"` (no separate verb in FR).
5. **Typed condition boundary note (`EIA-112-1`):** `CaLaw/Rules.lean` line 11279 enforces `communicationDay < requestDay` inside `EiReviewCond.requestEligible`, which rejects a same-day request (`requestDay = 100` for `communicationDay = 100`).

### Corporate / Business Compliance Note

- Section `125(17)` (`EIA-125-17`) directly imposes party-to-offence liability on corporate **officers, directors, and agents** for non-Part-IV Employment Insurance Act offences, whether or not the corporation is prosecuted or convicted — paralleling officer/director liability provisions in the ITA (s. 242), ETA (s. 330), CBCA, and provincial Securities Acts.

## Against prior runs

Compared **after** this run's raw verdicts JSON was finalized and validated:

- **Prior run:** `openai-codex-gpt-6-luna-2026-12-15.json` (`225 ok`, `0 wrong`, `29 missing`, `2 contestable`)
- **Disagreements (1 of 256 fields):**
  - `EIA-125-17.kind`: This run judged `ok` (`penalty` — `"is a party to and guilty of the offence and is liable on conviction to the punishment provided for the offence"` fits `penalty` under `docs/rule-shape.md`). The prior run judged `contestable` (imposes derivative guilt and liability to punishment without itself stating the punishment measure).
- **Additional notes surfaced in this run:** `EIA-125-14` FR `"cette partie"` drafting defect, `EIA-112-1` `communicationDay < requestDay` same-day boundary in `EiReviewCond.requestEligible`, and minor EN/FR phrasing notes on `EIA-125-5` and `EIA-125-17`.
- **Earlier runs' `notChecked` items covered by this run:** French version was checked directly for all 32 rules (matching the prior Codex run).

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

All 32 rules (256 fields) were genuinely read and checked against official bilingual Justice Canada XML (`E-5.6.xml`, `lims:pit-date` `2026-06-18`). No `wrong` verdicts were found. The block carries 27 missing `defLinks` (no `EIA-2-*` definitions in `ei-regular-benefits`), 2 missing `exception` override edges (`EIA-125-12`, `EIA-125-13`), 1 contestable `kind` (`EIA-125-2`), and 2 bilingual escalations (`EIA-125-16` unresolved, `EIA-125-14` FR drafting glitch).
