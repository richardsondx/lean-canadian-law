# Layer 5 adversarial rereading: ita-capital-gains-definitions

- **Reviewer of record:** Adversarial lawyer-agent reviewer, OpenAI Codex gpt-6-luna
- **Date:** 2026-12-16
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Income Tax Act I-3.3, `lims:pit-date 2026-06-18`, `lims:current-date 2026-10-29`. English SHA-256: `3d5e4fc578c3784e0fc3793c8ad483258d68db528f3954c89fd68365de11bfec`; French SHA-256: `ee681d8b267f8a4d0c42d2fb6d5d5991b847a50844096e5b8fc21c8d9b328b9d`.
- **Scope:** Targeted review of five fields in `ITA-55-2.1` and `ITA-55-3.4`. This is not a completed pass over the block’s 82 rules and 656 fields, and does not satisfy full-block closure.

## Findings

### ITA-55-2.1 — kind: wrong

The rule is typed `definition`, but the provision determines when subsection 55(2) applies. Both versions expressly say “Subsection (2) applies to a taxable dividend” / « Le paragraphe (2) s’applique à un dividende imposable ». Under `docs/rule-shape.md`, this is an `applicationGate`.

### ITA-55-3.4 — statement, overrides, defLinks: unresolved/contestable

The bilingual texts diverge. English replaces the narrower phrase “not less than 10% of the issued shares of any class of the capital stock of the corporation”. French replaces « au moins 10 % des actions émises d’une catégorie donnée du capital-actions de la société ou de toute autre société qui est liée à celle-ci » with wording that includes « et de toute autre société qui est liée à cette société ». The replacement span and conjunction differ. This run records a Daoust escalation and does not choose a shared meaning.

The previous cross-family report also flags an override phrase drawn from the marginal note, missing override edges, and a surplus/missing definition-link issue. The second-reading artifact contains aggregate counts but no quoted per-field evidence for this rule. I therefore leave these fields contestable pending a complete source-path review and an adjudication with quoted evidence from both prior readings.

## Mechanical checks

- `tools/check_golden.py`: passed.
- `tools/check_counts.py`: passed.
- `tools/accounting.py`: 82 rules, 30 unaccounted items. This differs from the prior run’s adjudicated 22-item count and remains to be reconciled; flags are not treated here as legal findings.
- `tools/comparators.py`: 6 formula rules, 0 unaccounted items.
- `tools/boundary.py`: generated 12 theorems over 6 formula rules. The generated Lean file was not executed.
- `lake env lean CaLaw/Rules/CapitalGainsDefinitions.lean`: passed with no output.
- `lake build CaLaw`: started once and reached module 26/151 with no observed failure; interrupted because the throttled full build was taking a long time. Full build status is incomplete.

## Prior-run disagreement

The 2026-12-13 same-family second reading reports 651 fields ok, no wrong or missing fields, and five contestable formulas. The 2026-12-15 cross-family reading reports 41 wrong and 62 missing fields. Since the earlier report’s raw artifact preserves no field-level quoted bases, this run cannot adjudicate that broad disagreement under the quoted-evidence-only rule.

## Error-pattern coverage

This targeted pass examined patterns 10 (marginal-note text), 13 (application gate kind), 18 (missing override edges), 19 (surplus definition link), and 24 (bilingual divergence). The full pattern library was **not** checked. All other patterns remain unreviewed for this run.

## Applicability and limits

The source XML identifies the Act as in force, but this run did not inspect all amending statutes, commencement orders, savings, and transitions or test every effective boundary through 2026-12-16. No current-law conclusion after the pinned `2026-10-29` current-to date is made. Case law, guidance divergence, provisions outside the closure, and later versions were not checked.

See the machine-readable record in [openai-codex-gpt-6-luna-2026-12-16.json](openai-codex-gpt-6-luna-2026-12-16.json).
