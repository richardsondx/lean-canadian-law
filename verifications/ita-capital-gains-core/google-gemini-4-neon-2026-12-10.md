# Independent Blind Bilingual Verification — `ita-capital-gains-core`

- **Block:** `ita-capital-gains-core` (Income Tax Act, `I-3.3`: capital gains core and principal residence)
- **Statement hash:** `stmt-a8aae5f6`
- **Date:** 2026-12-10
- **Reviewer:** Lawyer agent, two independent blind bilingual (EN/FR) sittings (rules 1–23 and 24–46), Google Gemini (contributed run, `djennings016`). Filed as `second-reading` because `docs/rules-blocks.json` does not record the drafter's model family (prior fix-cycle review was Anthropic Claude Sonnet 5.5; if not drafted by Google Gemini, this run qualifies as `cross-family-judge`).
- **Source version:** Income Tax Act (`I-3.3`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2026-06-18`, `current-date 2026-10-29`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `46 / 46` (`41` ok on all 8 fields)
- **Fields judged:** `368 / 368` (`363 ok`, `0 wrong`, `5 missing`, `0 contestable`; `0` anchor failures)
- **By field:**
  - `kind`: 46 ok
  - `actor`: 46 ok
  - `statement`: 46 ok
  - `conditions`: 45 ok, 1 missing (`ITA-54-PR`)
  - `amounts`: 46 ok
  - `formula`: 46 ok (18/18 typed formulas verified exact across EN & FR)
  - `overrides`: 46 ok
  - `defLinks`: 42 ok, 4 missing (`ITA-38-A3`, `ITA-39-1.1B`, `ITA-39-1.1C`, `ITA-40-1A3`)
- **Bilingual pass (*R. v. Daoust*):** `46 / 46` agree on encoded rules (`0` diverge-escalate).

## Layer 0–2 Mechanical Checks
- `tools/rules_ita-capital-gains-core.py`: `46 rules (44 definitions), 31 override edges (13 resolved inside the block, 18 marked unencoded), 10 combination theorems; all quote, override-words and section checks pass`.
- `tools/comparators.py` (EN/FR): `18 formula rules, 9 unaccounted items` — reproduces the exact 7 C3 floor flags (ss. 39(1.1)(b)-(c) and 40(2)(b) governed by s. 257 `ITA-257`; s. 40(1)(b) EN phrasing) and 2 FR C1 greater-of flags on s. 46(1) already adjudicated in `verifications/ita-capital-gains-core/comparators-2026-12-10.json`.
- `tests/boundary/BoundaryCapitalGains.lean` and `lake build CaLaw`: clean.

## Anchored Findings (5 `missing`, 0 `wrong`, 0 `contestable`)

1. **`ITA-54-PR` (`conditions`: `missing`)**
   - **Reason:** The `conditions` list explicitly enumerates para. `(c)` individual designation/family-unit conditions and paras. `(d)` and `(e)`, and mentions personal trusts in condition 3, but omits the parallel para. `(c.1)` personal-trust designation and post-2016 eligible-trust conditions.
   - **Anchor (EN):** `"(c.1) where the taxpayer is a personal trust, unless (i) the particular property was designated by the trust in prescribed form and manner to be the taxpayer’s principal residence for the year,"`

2. **`ITA-38-A3` (`defLinks`: `missing`)**
   - **Reason:** Formula input `tcgUnadjusted` consumes s. 38(a) (`ITA-38-AF`), omitted from `defLinks` (error pattern #17).
   - **Anchor (EN):** `"that taxable capital gain determined without reference to this paragraph"`

3. **`ITA-39-1.1B` (`defLinks`: `missing`)**
   - **Reason:** Chapeau defines the FX losses entering `B` (`fxLosses`) as losses otherwise described under s. 39(1), so `ITA-39-1.1B` consumes `ITA-39-1B` as well as `ITA-39-1A`, but `defLinks` omits `ITA-39-1B` (error pattern #17).
   - **Anchor (EN):** `"would, in the absence of this subsection, be capital gains or losses described under subsection (1)"`

4. **`ITA-39-1.1C` (`defLinks`: `missing`)**
   - **Reason:** Symmetric to `ITA-39-1.1B`: chapeau defines the FX gains entering `E` (`fxGains`) as gains otherwise described under s. 39(1), so `ITA-39-1.1C` consumes `ITA-39-1A` as well as `ITA-39-1B`, but `defLinks` omits `ITA-39-1A` (error pattern #17).
   - **Anchor (EN):** `"would, in the absence of this subsection, be capital gains or losses described under subsection (1)"`

5. **`ITA-40-1A3` (`defLinks`: `missing`)**
   - **Reason:** Formula input `dispositionGain` refers directly to `"the amount determined under subparagraph 40(1)(a)(i) in respect of the property"` (`ITA-40-1A`), omitted from `defLinks` (contrast `ITA-40-1.1`, which includes it; error pattern #17).
   - **Anchor (EN):** `"the amount determined under subparagraph 40(1)(a)(i) in respect of the property"`

## Notable Bilingual Statutory Observations (Non-Defect)
- **s. 54 `principal residence` para. (c.1)(iv):** FR XML omits `"vivant en union de fait"` for a specified beneficiary's child (present in EN `"or a person who is in a common-law partnership"`, and in FR `(c)(ii)(C)` and the following clause of `(c.1)(iv)`). Under *R. v. Daoust*, the shared meaning matches EN.
- **s. 39(1)(a)(i.1):** EN cites `"paragraph 29(3)(b)"` while FR cites `"paragraphe 29(3)"` of the Cultural Property Export and Import Act.
- **s. 40(1)(a)(iii):** EN uses clauses `(A)/(B)` for filing manner and `(C)/(D)` for reserve ceilings; FR places filing manner inline and uses `(A)/(B)` for reserve ceilings.

## Explicitly Not Checked
- Case law (outside the packet by design).
- CRA administrative guidance and folios.
- Unencoded sibling sub-blocks (`ita-capital-gains-dispositions`, `ita-capital-gains-acb`, `ita-capital-gains-definitions`) and external referenced provisions (`ss. 3, 13, 39(9)-(10), 40(1.2)-(1.4), 45(2)-(3), 50, 53, 55, 66, 70, 79, 84, 84.1, 85, 87, 88, 95(1), 104, 108, 110.1, 110.6, 118.1, 118.3, 122(3), 125(7), 131, 132, 138.1, 142.4, 142.5, 144-149.1, 212.1, 212.2, 249, 251, 251.1, 252, 256(5.1)`, Income Tax Regulations, Cultural Property Export and Import Act).
- Legislative versions after the pinned date (`lims:pit-date 2026-06-18`).
- Whether this run is cross-family (`docs/rules-blocks.json` does not record the drafter's model family).
