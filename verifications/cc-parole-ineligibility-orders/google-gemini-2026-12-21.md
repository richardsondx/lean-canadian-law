# Cross-family judge verification — `cc-parole-ineligibility-orders` (Google Gemini)

- **Block:** `cc-parole-ineligibility-orders` (`Parole ineligibility orders`, Criminal Code, R.S.C. 1985, c. C-46, ss. 745–745.52)
- **Claim issue:** `#1604`
- **Statement hash:** `stmt-ac0610ae`
- **Layer:** `cross-family-judge`
- **Reviewer of record:** independent cross-family lawyer agent; Google Gemini (Gemini Helium, Medium)
- **Same family as drafter?** No. `docs/rules-blocks.json` on `main` records the drafter in `cc-parole-ineligibility-orders.notes` as `OpenAI Codex (GPT-6 Luna)`.
- **Date:** `2026-12-21`
- **Source version:** Justice Canada Criminal Code XML commit `855cdfc65207a6906c414e09a77d7f93267c5356`; point-in-time `2026-07-18`; XML current-date `2026-07-21`; bilingual EN/FR.
  - EN SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdict file:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)
- **Blindness:** Raw verdicts were written before reading `blind-second-reading*.{md,json}`.
- **CBCA / provincial Securities Act intersection:** None identified (federal criminal sentencing law).

## Mechanical layers (Layers 0–2)

All deterministic checks passed before judging:

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- `python3 tools/rules_cc-parole-ineligibility-orders.py`: `C-46 cc-parole-ineligibility-orders: 27 rules; 65 prose conditions; 5 override edges; 12 golden theorems` / `all quote, override-words, bilingual section and scope checks pass`
- `lake env lean CaLaw/Rules/ParoleIneligibilityOrders.lean`: exit `0`
- `grep -rnE '\b(sorry|native_decide)\b' CaLaw/Rules/ParoleIneligibilityOrders.lean`: none found
- `accounting.py`: not applicable (no `tools/accounting-vars-cc-parole-ineligibility-orders.json` exists)
- `comparators` / `boundary` / `properties`: `not-applicable` (no typed formulas)

## Scope and aggregate counts

- **Rules judged:** 27 (`CC-745` through `CC-745-52-2`)
- **Fields judged:** 216 (27 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Verdict counts:** `ok`: 211 | `wrong`: 2 | `missing`: 0 | `contestable`: 3
- **Defects by field and class:**
  - `statement`: `wrong` × 1, `contestable` × 1
  - `conditions`: `wrong` × 1
  - `overrides`: `contestable` × 2

## Findings and escalations

### Wrong (2 fields across 1 rule)

1. **`CC-745-b` (`s. 745(b)`) — `statement` (`wrong`) and `conditions` (`wrong`)**
   - Encoded `statement`: *"French refers to a prior conviction for causing death and culpable homicide equivalent to murder."*
   - Encoded `conditions[1]`: *"French: the person was previously convicted of causing death and culpable homicide equivalent to murder."*
   - Official French XML (`fra/lois/C-46.xml`, s. 745(b)): `"dans le cas d’une personne qui a été reconnue coupable d’avoir causé la mort et qui a déjà été condamnée pour homicide coupable équivalant à meurtre, peu importe sa qualification dans la présente loi"`
   - Reason: The encoding collapses the first relative clause (`qui a été reconnue coupable d’avoir causé la mort`) into the prior conviction. In French, `qui a été reconnue coupable d’avoir causé la mort` modifies `personne` alongside the separate prior-conviction clause `et qui a déjà été condamnée pour homicide coupable équivalant à meurtre`.

### Contestable / Escalations (3 fields across 3 rules)

1. **`CC-745-21-1` (`s. 745.21(1)`) — `statement` (`contestable`)**
   - Unlike `s. 745.2` (`CC-745-2-rec`) and `s. 745.3` (`CC-745-3-rec`), `s. 745.21(1)` has no separate `-rec` `permission` rule for the jury, and `CC-745-21-1.statement` omits the explicit optionality sentence EN `"You are not required to make any recommendation, but if you do, your recommendation will be considered by me when I make my determination"` / FR `"comme vous avez la faculté de le faire"`.
2. **`CC-745-21-2` (`s. 745.21(2)`) — `overrides` (`contestable`)**
   - Encoded as `applicationGate` with `overrides: []` despite EN `"Subsection (1) applies to an offender who is convicted of murders..."` / FR `"Le paragraphe (1) s’applique aux meurtres..."` targeting encoded `745.21(1)`. Tension between Error Pattern 40 (application gate omits edge to gated rule) and `CaLaw.Rules.OverrideKind` lacking a `positiveApplication` kind (only `subjectTo`, `notwithstanding`, `forGreaterCertainty`, `exception`, `deeming`).
3. **`CC-745-51-3` (`s. 745.51(3)`) — `overrides` (`contestable`)**
   - Same `applicationGate` / `overrides: []` tension for EN `"Subsections (1) and (2) apply to an offender who is convicted of murders..."` / FR `"Les paragraphes (1) et (2) s’appliquent aux meurtres..."` targeting encoded `745.51(1)` and `745.51(2)`. Also minor note: unlike `CC-745-21-2`, `CC-745-51-3` does not note FR `"présent paragraphe"` (subsection) vs EN `"this section"`.

### Non-defect minor notes

- `CC-745-01-1.statement` slightly compresses `"If the jury hearing the application reduces the period of parole ineligibility"` to `"at the end of a reduced period"`.
- `CC-745-1-a` and `CC-745-1-c` abbreviate `"manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d)"` as `"qualifying manslaughter"` (cross-referenced in `definition-closure.md` item 9).
- `CC-745-4`: FR `"porter ... compris entre dix et vingt-cinq"` aligns under *R. v. Daoust* with EN `"substitute for ten years ... (being more than ten but not more than twenty-five)"`.
- `CC-745-52-1-a` and `CC-745-52-1-b`: `"fit in the circumstances"` and `s. 745.52(2)` factors sit on parent chapeau `CC-745-52-1` and `CC-745-52-2`.

## Comparison with prior runs

Prior run (`verifications/cc-parole-ineligibility-orders/blind-second-reading.md`, OpenAI Codex `gpt-6-luna`, same family as drafter, `2026-12-18`) reported **0 remaining rule-field findings** on its final reread and did **not** sustain the proposed `s. 745.21(2)` override edge.

| Rule | Field | Google Gemini (this run) | Prior Codex final reread |
| --- | --- | --- | --- |
| `CC-745-b` | `statement` | `wrong` (FR clause structure misread) | `ok` |
| `CC-745-b` | `conditions` | `wrong` (FR clause structure misread) | `ok` |
| `CC-745-21-1` | `statement` | `contestable` (no `-rec` rule / optionality omitted) | `ok` |
| `CC-745-21-2` | `overrides` | `contestable` (Error Pattern 40 vs `OverrideKind`) | `ok` (edge suggestion not sustained) |
| `CC-745-51-3` | `overrides` | `contestable` (Error Pattern 40 vs `OverrideKind`) | `ok` |

## Not checked

From the fixed menu in `docs/lawyer-agent.md` (**French version WAS checked**):

- `case law` (including current constitutional validity / retroactive effect of s. 745.51 under *R. v. Bissonnette*, which is outside the XML packet)
- `guidance divergence`
- `provisions outside the closure` (e.g., s. 745.6(2), s. 236(2)(a)–(d), CCRA, YCJA, NDA, CAHWCA)
- `versions after the pinned date` (after `pit-date` `2026-07-18` / XML `current-date` `2026-07-21`)
