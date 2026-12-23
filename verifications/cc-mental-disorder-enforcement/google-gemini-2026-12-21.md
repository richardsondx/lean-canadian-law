# Independent bilingual verification — `cc-mental-disorder-enforcement`

- **Block:** `cc-mental-disorder-enforcement` (*Enforcement and regulations*, Criminal Code C-46, Part XX.1, ss. 672.9 to 672.95)
- **Layer:** `second-reading` (docs/rules-blocks.json on `main` does not record the drafter's model family; it records only prior `second-reading` and `source-first-expectations` reviewers `OpenAI Codex (GPT-6 Luna)`)
- **Role / model family and version:** Independent lawyer agent — Google Gemini
- **Date:** 2026-12-21
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 EN/FR, PIT `2026-07-18`, XML `current-date` `2026-07-21`
  - EN XML SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR XML SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
  - Rules export SHA-256: `fb33944d089f10e18dc90c01063de69dcb1acebf98eabcff5bc0f7414e2f4f5c`
- **Statement hash:** `stmt-1ef89170` on `main` (`docs/rules-blocks.json`, inherited from parent claim `#1404` / claim `#1419`); brief endpoint `https://law.nshipyard.com/b/cc-mental-disorder-enforcement/agent.txt` lists `stmt-7b1017f3`.
- **Raw verdicts:** [`verifications/cc-mental-disorder-enforcement/google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 15 (all rules in `results/cc-mental-disorder-enforcement-rules.json`)
- **Fields judged:** 120 (15 × 8 core fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Bilingual check:** Official English and French C-46 XML read directly for all six sections (`ss. 672.9–672.95`), plus cross-check against dependency block `cc-mental-disorder-definitions`.

## Mechanical layers run

- `python3 tools/rules_cc-mental-disorder-enforcement.py --check`: `15 rules {'duty': 7, 'permission': 2, 'power': 5, 'prohibition': 1}; 6 edges (2 internal); 38 definition links; 17 prose conditions; 0 combination theorems, 4 Lean golden checks — all bilingual quote and section checks pass`
- `lake env lean CaLaw/Rules/CcMentalDisorderEnforcement.lean`: exited 0 (clean)
- `grep -rnE '\bsorry\b|\bnative_decide\b' CaLaw/ Rules/`: clean (no matches)
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `python3 tools/accounting.py` (EN): 4 raw T1 `'subject to'` triggers on `CC-672.92-1`, `CC-672.92-2`, `CC-672.92-4` (×2), all adjudicated as status-condition uses rather than override clauses.
- `python3 tools/accounting.py` (FR): 4 `quote/T0` selection failures (`CC-672.9`, `CC-672.91`, `CC-672.94`, `CC-672.94-DUTY`) because English quotes do not select French XML text inside `accounting.py`.
- `comparators`, `boundary`, `properties`: `not-applicable` (prose-only block, no typed formulas).

## Findings (114 ok, 0 wrong, 4 missing, 2 contestable)

### Missing (`defLinks`, 4 — Error Pattern 18)

Four rules expressly reference `court` (`FR: tribunal`), which is defined in Part XX.1 `s. 672.1(1)` and encoded as `CC-672.1-COURT` in dependency block `cc-mental-disorder-definitions`. Each already links `CC-672.1-REVIEW-BOARD` right beside it, leaving `CC-672.1-COURT` omitted:

1. `CC-672.92-2` (`s. 672.92(2)(b)`): `"a court, or Review Board, of another province"` / `"d’un tribunal ou de la commission d’examen d’une autre province"`
2. `CC-672.93-1.1` (`s. 672.93(1.1)`): `"the court or Review Board, as the case may be, that made the disposition or assessment order"` / `"au tribunal ou à la commission d’examen"`
3. `CC-672.93-2` (`s. 672.93(2)`): `"a hearing of a court or Review Board with respect to the assessment order"` / `"l’audience du tribunal ou de la commission d’examen"`
4. `CC-672.93-2-NOTICE` (`s. 672.93(2)`): `"to the court or Review Board, as the case may be, that made the disposition or assessment order"` / `"à la commission d’examen ou au tribunal"`

### Contestable (`statement`, 2 — unreserved EN/FR divergences)

1. `CC-672.92-2` (`s. 672.92(2)(a)(iii)–(iv)`): EN reads `"prevent the commission of an offence"` whereas FR reads `"d’empêcher qu’une autre infraction soit commise"` (*another* offence), not reserved in `statement`. `statement` also compresses `(a)(iv)` to `"prevent non-compliance"` (whereas `conditions[1]` preserves `"prevent contravention or non-compliance"`).
2. `CC-672.94-DUTY` (`s. 672.94`): EN reads `"may exercise the powers and shall perform the duties"` (mandatory duty), whereas FR reads only `"peut exercer à l’égard de l’accusé les attributions"` (permissive modal with umbrella noun `attributions`, no separate `doit`/`est tenue de`). `statement` reserves FR `"à l’égard de l’accusé"` but not the EN mandatory vs FR permissive modal difference.

## Disagreements with prior runs

Compared against `verifications/cc-mental-disorder-enforcement/second-reading-final.json` (OpenAI Codex (GPT-6 Luna), 2026-12-17, which reported 210/210 pass, 0 defects, and explicitly listed *"Definition closure beyond exported links, referenced definition-rule contents"* as not checked):

| Rule | Field | Google Gemini (2026-12-21) | OpenAI Codex (2026-12-17) |
|---|---|---|---|
| `CC-672.92-2` | `defLinks` | `missing` (`CC-672.1-COURT`) | `pass` |
| `CC-672.93-1.1` | `defLinks` | `missing` (`CC-672.1-COURT`) | `pass` |
| `CC-672.93-2` | `defLinks` | `missing` (`CC-672.1-COURT`) | `pass` |
| `CC-672.93-2-NOTICE` | `defLinks` | `missing` (`CC-672.1-COURT`) | `pass` |
| `CC-672.92-2` | `statement` | `contestable` (EN `"an offence"` vs FR `"une autre infraction"`; `(a)(iv)` compression) | `pass` |
| `CC-672.94-DUTY` | `statement` | `contestable` (EN `"shall perform the duties"` vs FR `"peut exercer … les attributions"`) | `pass` |

## Gap calls

- Criminal Code `s. 2` definitions outside Part XX.1 closure: `peace officer`, `justice`, `territorial division`.
- Provisions outside block scope: `ss. 672.5`, `672.54(b)/(c)`, `672.81–672.83`.
- Regulations enacted under `s. 672.95` (outside statutory XML).

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

*(French version was checked directly against `src-data/laws-lois-xml/fra/lois/C-46.xml`.)*

## Bottom line

All mechanical checks pass and no rule's core legal norm (`kind`, `actor`, `conditions`, `overrides`, `amounts`, `formula`) is wrong. This independent run identifies **4 missing cross-block definition links** (`CC-672.1-COURT` on `CC-672.92-2`, `CC-672.93-1.1`, `CC-672.93-2`, and `CC-672.93-2-NOTICE`, Error Pattern 18) and **2 unreserved EN/FR divergences** in `statement` (`CC-672.92-2(a)(iii)` and `CC-672.94-DUTY`). Fixes should travel in a separate PR.
