# Cross-family verification: `cc-summary-appeal-procedure` (`Google Gemini`)

- **Block:** `cc-summary-appeal-procedure` (Summary appeal procedure)
- **Act:** Criminal Code (C-46), Part XXVII, ss. 821–828 (including s. 823 repeal marker and 2 s. 2 closure definitions)
- **Statement hash:** `stmt-c796e0dd` (claim issue #1628)
- **Layer:** `cross-family-judge` (Layer 4)
- **Reviewer of record:** Independent cross-family lawyer agent, Google Gemini (Gemini Helium Medium), `2026-12-21`
- **Same family as drafter?** No. `docs/rules-blocks.json` on `main` records the drafter as the same model family as the OpenAI Codex GPT-6 Luna second reader (`notes`: `"Independent blind second reader: OpenAI Codex GPT-6 Luna, 2026-12-18, same model family as drafter"`).
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code `C-46` English (`eng/acts/C-46.xml`, `sha256: acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, `sha256: b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `current-to` `2026-07-21`
- **Raw verdicts:** [google-gemini-2026-12-21.json](google-gemini-2026-12-21.json)

## Mechanical layers (Layers 0–2)

All mechanical checks passed before judging:

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`
- `lake env lean CaLaw/Rules/CcSummaryAppealProcedure.lean`: exited `0` (clean)
- Forbidden token scan (`sorry`, `native_decide` in `CaLaw/` and `Rules/`): `0` hits
- `python3 tools/accounting.py --rules results/cc-summary-appeal-procedure-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 29 rules, 0 unaccounted items`
- `python3 tools/comparators.py`: `comparator accounting: 0 formula rules, 0 unaccounted items` (no typed formulas; `comparators`, `boundary`, and `properties` are `not-applicable`)

## Scope and aggregate verdicts

- **Rules judged:** 29 (26 operative rules, 2 `s. 2` definitions, 1 repeal marker `CC-823`)
- **Fields judged:** 232 (29 × 8)
- **Field verdicts:** `226 ok`, `6 missing`, `0 wrong`, `0 contestable`
- **Escalations:** None
- **Gap calls:** 3 (external incorporated procedures in `CC-822-1` ss. 683–689, `CC-822-3` s. 515/Part XVI, and `CC-822-4` ss. 482/482.1 and 793–809)

## Findings (by field and class)

All 6 findings are minor `defLinks` omissions (`missing`); substantive legal norms (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`) are all `ok`:

| Rule | Field | Class | Missing link | Statutory anchor |
| --- | --- | --- | --- | --- |
| `CC-821-3` | `defLinks` | `missing` | `CC-785-SUMMARY-CONVICTION-COURT` | EN: `"Where the evidence on a trial before a summary conviction court has been taken"` / FR: `"lors d’un procès devant une cour des poursuites sommaires"` (paraphrased as `"trial evidence"`, missed by generator regex) |
| `CC-822-4` | `defLinks` | `missing` | `CC-785-SUMMARY-CONVICTION-COURT` | EN: `"because of the condition of the record of the trial in the summary conviction court"` / FR: `"en raison de l’état du dossier de l’affaire établi par la cour des poursuites sommaires"` (paraphrased as `"the trial record's condition"`) |
| `CC-827-3` | `defLinks` | `missing` | `CC-812-2` | Links `CC-812-1` (appeal court) without companion Nunavut extension `CC-812-2` |
| `CC-828-2` | `defLinks` | `missing` | `CC-812-2` | EN: `"Where an appeal taken against a conviction or order adjudging payment of a sum of money is dismissed"` — links `CC-812-1` without companion Nunavut extension `CC-812-2` |
| `CC-2-RECOGNIZANCE` | `defLinks` | `missing` | `CC-2-JUSTICE` | EN: `"means a recognizance in Form 32 entered into before a judge or justice"` |
| `CC-2-RELEASE-ORDER` | `defLinks` | `missing` | `CC-2-JUSTICE` | EN: `"means an order in Form 11 made by a judge as defined in section 493 or a justice"` |

## Bilingual review (*R. v. Daoust*)

Both official XML files were checked directly for every rule:

- **ss. 827(1)–(2):** Known wording divergence — EN `"clerk of the court"` vs FR `"greffier de la cour d’appel"` (appeal court clerk). Shared meaning resolves to the appeal court clerk; both rules already record both wordings and link both `CC-2-CLERK` and `CC-785-CLERK-OF-APPEAL-COURT`.
- **s. 824(2):** Minor nuance — EN `"readily available"` vs FR `"à sa disposition"` (at its disposal / available to it). Effective `2026-07-18` in both EN and FR XML.
- **s. 822(6):** Minor terminology difference — FR uses `"l’accusé"` in `(b)` and `"le défendeur"` in the closing clause; EN uses `"defendant"` in both.
- **s. 822(7)(a)(iv):** Minor paraphrase compression — EN `"had deceived or misled the appellant"` / FR `"ait trompé ou induit l’appelant en erreur"` is summarized as `"having misled the appellant"`.

## Disagreements with prior runs

Prior runs were inspected only after this run's blind verdicts were written to `google-gemini-2026-12-21.json`:

- `openai-codex-gpt-6-luna-round-6-2026-12-18.json` (same-family `second-reading`): sustained all 29 rules.
- `steward-corrective-reread.md` (same-family `second-reading`): cleared all 26 changed records.
- **Disagreements:** On 6 rules (`CC-821-3`, `CC-822-4`, `CC-827-3`, `CC-828-2`, `CC-2-RECOGNIZANCE`, `CC-2-RELEASE-ORDER`), this run marks `defLinks` as `missing` (table above), whereas prior runs cleared those records.

## Priority intersections

No CBCA or provincial Securities Act intersection identified. This block encodes Criminal Code Part XXVII summary conviction appeal procedure.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

(`French version` was checked directly against the pinned official French XML `fra/lois/C-46.xml`.)
