# Independent Blind Bilingual Verification — `oas-allowance`

- **Block:** `oas-allowance` (Old Age Security Act, `O-9`: Part III Allowance and Allowance for the Survivor, `ss. 19–26`)
- **Statement hash:** `stmt-b3476f9c`
- **Date:** 2026-12-10
- **Layer:** `second-reading` (filed as `second-reading` because `docs/rules-blocks.json` does not record the drafter's model family; holder `jfparent` — if not drafted by Google Gemini, qualifies as `cross-family-judge`).
- **Source version:** Old Age Security Act (`O-9`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2026-06-18`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `127 / 127` (`124` ok on all 8 fields)
- **Fields judged:** `1,016 / 1,016` (`1,013 ok`, `0 wrong`, `1 missing`, `2 contestable`; `0` anchor failures)
- **By field:**
  - `kind`, `actor`, `amounts`, `formula`, `defLinks`: all `127 / 127 ok` (`28 / 28` typed formulas verified exact across EN & FR)
  - `statement`: `126 ok`, `1 contestable` (`OAS-21-9.1`)
  - `conditions`: `126 ok`, `1 missing` (`OAS-24-1B`)
  - `overrides`: `126 ok`, `1 contestable` (`OAS-22.1-4`)
- **Bilingual pass (*R. v. Daoust*):** `127 / 127 agree` (`0` diverge-escalate).

## Layer 0–2 Mechanical Checks
- `tools/rules_oas-allowance.py`: `O-9 Allowance block: 127 rules, 55 override edges (38 encoded, 17 not), 345 definition links, 28 formula rules; all quote, override-words, section, defLink and formula checks pass`.
- `tools/comparators.py` (EN/FR): `28 formula rules, 10 unaccounted items` (reproduces the same flags previously recorded in `docs/rules-blocks.json`).
- `lake build CaLaw` & `lake env lean CaLaw/Rules/OasAllowance.lean`: clean.

## Anchored Findings (0 `wrong`, 1 `missing`, 2 `contestable`)

1. **`OAS-21-9.1` (`statement`: `contestable`)**
   - **Reason:** Says `'immediately before the paragraph came into force'`, pointing back to `21(9)(c)`, whereas both EN (`'this paragraph'`) and FR (`'du présent alinéa'`) refer to `21(9.1)(a)` itself.
   - **Anchor (EN):** `"Paragraph (9)(c) does not apply to a survivor (a) who was qualified to receive an allowance immediately before the day on which this paragraph comes into force"`

2. **`OAS-22.1-4` (`overrides`: `contestable`)**
   - **Reason:** Replaces the fixed `A` amounts (`$35` / `$50`) in `ss. 22.1(1)–(3)` after September 30, 2011 without replacement `exception` override edges (Error Pattern 18; encoder documented no explicit cue and linked `22.1(1)–(3)` in `defLinks`).
   - **Anchor (EN):** `"for the purpose of calculating the amount payable under any of subsections (1) to (3) for any month in a payment quarter beginning after September 30, 2011, the amount to be determined for A in that subsection is the amount obtained by multiplying"`

3. **`OAS-24-1B` (`conditions`: `missing`)**
   - **Reason:** Leaves `conditions` empty despite sharing the `s. 24(1)` opening receipt/waiver trigger clause with `OAS-24-1A`.
   - **Anchor (EN):** `"after receiving an application for an allowance under subsection 19(4) or 21(4) or after waiving the requirement for an application for an allowance under subsection 19(4.1) or 21(5.1), as the case may be"`

## Explicitly Not Checked
- Case law (outside the packet by design).
- ESDC / Service Canada administrative guidance.
- OAS Parts I, II, and IV (`oas-pension`, `oas-gis`, `oas-general-recovery`), OAS Regulations, and external statutes (`Income Tax Act`, `CCRA`, `Prisons and Reformatories Act`, `Citizenship Act`, `IRPA`).
- Legislative versions after the pinned date (`lims:pit-date 2026-06-18`).
- Whether this run is cross-family (`docs/rules-blocks.json` does not record the drafter's model family).
