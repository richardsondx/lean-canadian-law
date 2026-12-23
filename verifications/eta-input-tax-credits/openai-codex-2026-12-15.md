# Layer 5 adversarial verification: eta-input-tax-credits

- **Agent role:** Layer 5 adversarial lawyer agent
- **Model family and version:** OpenAI Codex
- **Date:** 2026-12-15
- **Source version:** E-15, EN and FR, 2026-10-29 consolidation; pinned commit `855cdfc65207a6906c414e09a77d7f93267c5356`; file hashes match `results/law-history.json`.
- **Claim ID and statement hash:** claim #77; `stmt-bfae3358` (recorded in the registry and claim issue). The live block brief currently displays `stmt-1f637e25`; the mismatch is noted for maintainers.
- **Packet:** rules data in `results/eta-input-tax-credits-rules.json`; official XML in `src-data/laws-lois-xml/{eng/acts,fra/lois}/E-15.xml`.

## Scope and result

Jurisdiction: Federal (Canada). Priority: GST/HST and Excise Tax Act compliance. No CBCA or provincial Securities Act intersection was identified in the three provisions reviewed.

This is a targeted adversarial pass on `ITC-225.1-11`, `ITC-141-5`, and `ITC-169-1.1C`, with bilingual reading and focused application of the relevant error-pattern checks. It is not a full field-by-field review of all 205 rules. An isolated same-family OpenAI Codex reader reviewed ss. 141.01 and 225.1 in depth and sampled ss. 169, 202, 225.2 and 178.8; that reader also did not complete a full block pass. No clean block-wide Layer 5 verdict is claimed.

### Findings

- **ITC-225.1-11 — overrides: wrong.** The rule disapplies all of section 225.1 for a charity designated under section 178.7, but its edges omit encoded subsections (7) and (8): the election-filing duty and revocation permission. The English says “This section does not apply”; the French says « Les dispositions du présent article ne s’appliquent pas ». Both support edges to those provisions.
- **ITC-141-5 — quote span incomplete.** The statement correctly includes subsection 141(5)(b)’s limit to the non-residential part, but the quote ends after paragraph (a). The omitted text is “only to the extent that it relates to the part of the real property that is not part of the residential complex” / « seulement dans la mesure où il se rapporte à la partie de l’immeuble qui n’est pas une unité d’habitation ».
- **ITC-169-1.1C — formula contestable.** The data encodes paragraph (c)’s difference as bare subtraction. ETA s. 125’s algebraic-formula nil floor may govern; applicability to this specific statutory “difference” needs adjudication.

**Escalation:** Does ETA s. 125 require a nil floor for the s. 169(1.1)(c) amount? Reading A applies s. 125 to the difference as an algebraic formula. Reading B notes that paragraph (c) does not call it a formula and the allocation may constrain the inputs. Both readings are recorded with the bilingual statutory text in the JSON report.

### Mechanical checks

- `check_golden.py`: passed.
- `check_counts.py`: passed.
- `accounting.py`: 205 rules, 484 flags; not individually adjudicated in this targeted review.
- `comparators.py`: 23 formula rules, 10 flags (5 per language); known mechanical flags plus the s. 169(1.1)(c) floor question.
- `boundary.py`: generated 67 theorems across 23 formula rules. The targeted Lean check completed without reported theorem failures.

### Not checked

Full review of the other 202 rules, complete rule-by-rule application of every error pattern, case law, guidance divergence, provisions outside the closure, versions after the pinned date, and full `lake build CaLaw`.

The prior raw verification files were absent from `verifications/eta-input-tax-credits/`; the registry summarizes one prior second-reading run, so direct field-by-field disagreement comparison was not possible.

## Registry

This verification is recorded in `docs/rules-blocks.json`. The PR carries verification artifacts and registry metadata only.

## Evidence

- Machine-readable verdicts: [`openai-codex-2026-12-15.json`](openai-codex-2026-12-15.json)
- PR template: `.github/PULL_REQUEST_TEMPLATE/verification.md`
