# Cross-family verification: `cc-property-instruments`

- **Block:** `cc-property-instruments` (Criminal Code, `C-46`, Part IX, ss. 351–353.1; Claim #1826, Ref #976)
- **Statement hash:** `stmt-6f9f8b01` (verified in `docs/rules-blocks.json` on `main`; live `agent.txt` brief displayed `stmt-3c82d298`)
- **Layer:** `cross-family-judge` (drafter recorded on `main` as `Grok Bot`; judge is `Google Gemini`)
- **Model family and version:** `Google Gemini` (Helium Medium)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `C-46` EN/FR PIT `2026-07-18` (`current-date` `2026-07-21`), `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`
  - EN XML (`src-data/laws-lois-xml/eng/acts/C-46.xml`): SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR XML (`src-data/laws-lois-xml/fra/lois/C-46.xml`): SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
  - Export (`results/cc-property-instruments-rules.json`): SHA-256 `b4882ce17ccf4c589ca2d76b68483b7545b371c993903f13d34a6fbddd2a4ec7`
- **Raw verdicts:** [google-gemini-2026-12-21.json](google-gemini-2026-12-21.json)

## Scope

All 26 rules (208 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`) were judged independently against the official English and French `C-46` XML text, blind to prior runs' reasoning until verdicts were finalized.

## Mechanical checks

- `python3 tools/rules_cc-property-instruments.py --check`: `C-46 cc-property-instruments: 26 rules, 4 sections, 2 override edges (2 encoded), 9 definitions, export SHA-256 b4882ce17ccf4c589ca2d76b68483b7545b371c993903f13d34a6fbddd2a4ec7`
- `lake env lean CaLaw/Rules/CcPropertyInstruments.lean`: passed (exit 0)
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: clean
- `python3 tools/check_golden.py --committed-only`: passed
- `python3 tools/check_counts.py`: passed
- `python3 tools/accounting.py --rules results/cc-property-instruments-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 26 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-property-instruments-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`not-applicable`)
- `boundary` / `properties`: `not-applicable` (no typed formulas)

## Findings

- **Defects by field and class:** None (`0 wrong`, `0 missing`, `0 contestable` across 208 fields).
- **Bilingual observations confirmed as properly documented in the encoding:**
  - `CC-352`: EN includes past intention (`"is or was intended to be used for that purpose"`) while FR omits it (`"est destiné à être utilisé à cette fin"`). Both texts are surfaced in `statement` and `conditions`.
  - `CC-353-1.1`: EN includes `"by reason only"` while FR omits it and ties `"pour l’accomplissement de ses fonctions"` to the chief's authorization. Documented in `statement`.
  - `CC-353-2.1` and `CC-353-5-LICENCE`: minor FR wording nuances documented verbatim.
- **Named external gaps confirmed:** Criminal Code s. 2 `motor vehicle` and s. 787(1) general summary conviction penalty ceiling.
- **Intersections note:** No direct CBCA or provincial Securities Acts intersections in ss. 351–353.1; provincial Attorney General licensing powers under s. 353(1)–(2.1) interact with provincial licensing regimes.
- **Escalations:** None.

## Against prior runs

- **Disagreements with prior runs:** None. Both prior reviews (`Grok Bot` bilingual second reading and `OpenAI Codex GPT-6` cross-family review) passed the final export (`b4882ce17ccf4c589ca2d76b68483b7545b371c993903f13d34a6fbddd2a4ec7`) after the `CC-353-2.1` and `CC-353-3-b` condition corrections.
- **Earlier runs' not-checked items covered:** Re-verified both official EN and FR texts independently across all 26 rules and ran `tools/accounting.py` and `tools/comparators.py`.

## Not checked

From the fixed 5-item menu in `docs/lawyer-agent.md` (`French version` **was** checked directly against `src-data/laws-lois-xml/fra/lois/C-46.xml`):

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

All 26 rules (208 fields) pass independent cross-family bilingual review on `Google Gemini`.
