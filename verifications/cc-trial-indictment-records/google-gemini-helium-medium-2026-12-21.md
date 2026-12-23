# Verification run: cc-trial-indictment-records (Google Gemini Helium Medium)

- **Block:** `cc-trial-indictment-records` (Trial indictment records)
- **Act:** Criminal Code (`C-46`)
- **Scope:** Part XIX §§ 566, 566.1, 567, 567.1, 568, 569, 570, 571 and 572
- **Statement hash:** `stmt-a3aea792`
- **Layer:** `second-reading` (`docs/rules-blocks.json` on `upstream/main` does not record the drafter's model family; it lists `holder: "richardsondx"` and a prior `second-reading` by OpenAI Codex GPT-6 Steward)
- **Model family and version:** Google Gemini Helium Medium (`google-gemini`)
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`, `C-46` EN/FR point-in-time `2026-07-18`, current to `2026-07-21`
- **EN XML SHA-256:** `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
- **FR XML SHA-256:** `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Rules JSON SHA-256:** `176dc5095503ddee81f390b68ae593429da698a925f042666b27ad7bcb4c12b2`

## Mechanical checks (Layers 0–2)

All mechanical checks passed before field-by-field judging:

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/rules_cc-trial-indictment-records.py`: `36 rules {'applicationGate': 14, 'duty': 15, 'permission': 2, 'power': 5}, 17 edges (2 resolved, 15 marked unencoded), 42 definition links, 87 prose conditions, 14 Lean golden assertions; all paired quote, override-words, forms, section and section 571 commencement checks pass`
- `python3 tools/accounting.py --rules results/cc-trial-indictment-records-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 36 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-trial-indictment-records-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`
- `lake env lean CaLaw/Rules/CcTrialIndictmentRecords.lean`: exit 0 (`SLICE_LEAN_OK`)
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/`: 0 matches
- `boundary` / `properties`: `not-applicable` (no typed formulas)

## Scope & Verdict Counts

- **Rules judged:** 36
- **Fields judged:** 288 (36 × 8: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Verdicts:** 285 `ok`, 0 `wrong`, 0 `missing`, 3 `contestable`
- **Escalations:** 0
- **Gap calls:** 3 (external Code s. 552 and incorporated Parts XVI/XVIII/XX/XXIII and referenced sections; Part XXVIII Forms 4, 21, 35, 36, 37; appellate case law resolving the bilingual wording differences reserved by the rules)

## Findings (by field and class)

1. **`CC-566.1-4` · `overrides` · `contestable`**
   - Anchor: `"This section, and not section 566, applies in respect of criminal proceedings in Nunavut."`
   - The `exception` edge targets `"566"` with `targetEncoded: false` even though s. 566 is encoded in this slice via `CC-566-1`, `CC-566-2`, and `CC-566-3`. By contrast, `CC-567.1-2` (`"567"`) and `CC-569-2` (`"568"`) resolve with `targetEncoded: true` because their targets carry whole-section provision anchors.
2. **`CC-570-1-DRAW` · `defLinks` · `contestable`**
   - Anchor: `"determined by a judge or provincial court judge to be guilty of an offence"`
   - Links `CC-2-PROSECUTOR`, `CC-2-PO`, and `CC-2-PERSON`, but omits `CC-2-PROVINCIAL-COURT-JUDGE` even though `conditions[1]` explicitly names `"The judge or provincial court judge, as applicable"` (compare sibling `CC-570-1-ENDORSE` and `CC-570-1-DISPOSE`).
3. **`CC-570-1-DELIVER` · `defLinks` · `contestable`**
   - Anchor: `"determined by a judge or provincial court judge to be guilty of an offence"`
   - Same omission of `CC-2-PROVINCIAL-COURT-JUDGE` despite `conditions[1]` naming `"The judge or provincial court judge, as applicable"`.

## Against prior runs

Compared after writing all 36 blind verdicts:

- **Prior run:** `verifications/cc-trial-indictment-records/steward-corrective-reread.md` (OpenAI Codex GPT-6 Steward, 2026-12-18, `second-reading`).
- **Agreements:** Both runs find 0 `wrong` and 0 `missing` defects across the corrected 36-rule export (`176dc5095503ddee81f390b68ae593429da698a925f042666b27ad7bcb4c12b2`), confirm the s. 571(2) July 18, 2026 commencement/transition handling, and confirm the bilingual reservations on ss. 566.1(1), 567, 567.1(1), 570(3)–(5), and 571(2).
- **Disagreements:** This run flags 3 `contestable` field-level items (non-blocking):
  - `CC-566.1-4.overrides`: whole-section anchor mismatch causing `targetEncoded: false` for an in-slice target (noted as an anchor-checker property in `source.md`, not flagged as a verdict in the prior reread).
  - `CC-570-1-DRAW.defLinks` and `CC-570-1-DELIVER.defLinks`: omission of `CC-2-PROVINCIAL-COURT-JUDGE` despite the term appearing in `conditions[1]`.

## Bilingual pass (*R. v. Daoust*)

Both official English and French texts from `C-46.xml` (point-in-time `2026-07-18`, current to `2026-07-21`) were read side-by-side for all 9 sections (`566`, `566.1`, `567`, `567.1`, `568`, `569`, `570`, `571`, `572`). The rules accurately preserve and reserve the bilingual wording nuances on `CC-566.1-1`, `CC-567`, `CC-567.1-1`, `CC-570-3`, `CC-570-4`, `CC-570-5-WARRANT`, and `CC-571-2-VICTIM`.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(Note: French XML text was checked side-by-side; judicial resolution of the reserved bilingual wording differences falls under `case law`.)*

## Bottom line

**Clean pass with 3 minor `contestable` notes (0 `wrong`, 0 `missing`, 0 escalations).** No edits were made to the encoded rules or earlier verification files. Raw per-rule verdicts are recorded in [`google-gemini-helium-medium-2026-12-21.json`](google-gemini-helium-medium-2026-12-21.json).
