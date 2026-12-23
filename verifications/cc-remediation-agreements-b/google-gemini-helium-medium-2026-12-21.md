# Cross-family judge — cc-remediation-agreements-b

- **Block:** `cc-remediation-agreements-b` (`Remediation agreements B`, Criminal Code C-46, Part XXII.1, ss. 715.3(1) definitions and ss. 715.38–715.43)
- **Layer:** `cross-family-judge` (drafter recorded on `main` in `docs/rules-blocks.json` notes: `OpenAI Codex, gpt-6-luna`; this run is `Google Gemini`)
- **Model family and version:** Google Gemini (Gemini Helium, Medium)
- **Date:** 2026-12-21
- **Source version:** Justice Canada Criminal Code (C-46), `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, `pit-date` `2026-07-18` (EN sha256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR sha256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`)
- **Statement hash:** `stmt-bb984339` in `docs/rules-blocks.json` (`claimIssue: #1360`); note that `https://law.nshipyard.com/b/cc-remediation-agreements-b/agent.txt` lists `stmt-adbcbecc`
- **Scope:** 26 rules, 208 fields (26 × 8)

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: **passed**
- `python3 tools/check_counts.py`: **passed**
- `python3 tools/rules_cc-remediation-agreements-b.py`: `26 rules (9 definitions), 9 override edges; quotes, edges, sections and defLinks checked`
- `lake env lean CaLaw/Rules/CcRemediationAgreementsB.lean`: **exited 0**
- `sorry` / `native_decide` grep across `CaLaw/Rules/`: **none found**
- `python3 tools/accounting.py --rules results/cc-remediation-agreements-b-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `26 rules, 1 unaccounted items` (`CC-715.42-4` T1 flag for `"subject to any conditions"` — independently confirmed as a checker false positive describing conditions attached to the court's own discretionary decision, not an override of another rule)

## Verdict counts

- **206 `ok`**, **2 `missing`**, **0 `wrong`**, **0 `contestable`** (208 fields total across 26 rules).
- Defects by field and class:
  1. `CC-715.38-2` — `conditions`: `missing` (Error pattern 36). Structured `conditions` is `[]` despite the explicit statutory trigger `"On approval, the modification is deemed to form part of the agreement."` (FR `"dès leur approbation"`). Sibling deeming rule `CC-715.4-2B` records its predicate order in `conditions`.
  2. `CC-715.4-2B` — `defLinks`: `missing` (Error pattern 18). Omits `CC-715.3-REMEDIATION` even though `conditions` refers to `"the agreement’s terms"` and the subsection applies to `"any offence to which the agreement applies"` (both siblings `CC-715.4-2A` and `CC-715.4-2C` link `CC-715.3-REMEDIATION`).

## Bilingual EN/FR notes

All 26 rules were compared against both EN and FR `C-46.xml` text (`French version` is checked, not on `notChecked`). Minor phrasing nuances noted without escalating to defects:
- `CC-715.39-1`: EN `"breached a term of the agreement"` (singular) vs FR `"a fait défaut de respecter les conditions de l’accord"` (plural).
- `CC-715.4-2A`: FR adds `"immédiat"` (`"l’arrêt immédiat des poursuites"`).
- `CC-715.4-2C`: EN `"for the same offence"` (singular) vs FR `"relativement à ces infractions"` (plural, matching `"aux infractions visées à l’accord"`).
- `CC-715.41-1B`: EN `"any of these orders"` vs FR `"l’une de ces ordonnances"`.
- `CC-715.42-5B`: EN active `"it must publish"` vs FR passive `"sont publiés"`.
- `CC-715.43-3`: EN `"was sent to the organization"` vs FR `"lui ait été donné"` (sent vs given/delivered).

## Disagreements with prior runs

Against the prior same-family blind second reading (`verifications/cc-remediation-agreements-b/blind-second-reading.{md,json}`, OpenAI Codex `gpt-6-luna`, 2026-12-16, which reported 26/26 rules right with zero remaining findings and did not perform a bilingual-equivalence determination):
- `CC-715.38-2`, `conditions`: **this run `missing`** vs prior run `ok`.
- `CC-715.4-2B`, `defLinks`: **this run `missing`** vs prior run `ok`.

## CBCA / provincial Securities Acts intersection note

Part XXII.1 ss. 715.38–715.43 contains no direct statutory cross-references to the CBCA or provincial Securities Acts. In practice, remediation agreements apply to accused organizations (including CBCA-incorporated corporations) for scheduled offences such as fraud or CFPOA offences, where collateral corporate governance or securities disclosure obligations may arise outside this block's text.

## Gap calls

- `s. 715.3(2)` (third party acting on a victim's behalf) is outside the 26-rule encoding.
- Statutory definitions outside the closure: `prosecutor`, `superior court of criminal jurisdiction`, `court of appeal`, `Minister of Justice`, `Governor in Council`.
- Unencoded cross-referenced provisions: `ss. 715.33`, `715.34(1)(p)`, `715.37(6)`, `715.37(7)`, and the Schedule to Part XXII.1.

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

## Bottom line

Two minor completeness findings (`CC-715.38-2` `conditions: missing` and `CC-715.4-2B` `defLinks: missing`) and six EN/FR phrasing nuances are filed for a separate fix PR. Zero substantive errors (`wrong: 0`) or escalations (`contestable: 0`) were found across the 26 rules, and the `CC-715.42-4` accounting T1 flag is independently confirmed as a false positive.
