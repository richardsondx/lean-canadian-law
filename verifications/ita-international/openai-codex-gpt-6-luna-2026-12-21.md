# Layer 5 Adversarial Verification — `ita-international`

- **Reviewer of record:** Layer 5 adversarial bilingual verifier; OpenAI Codex GPT-6 Luna
- **Date:** 2026-12-21
- **Block / statement hash:** `ita-international` / `stmt-db3056e9`
- **Source:** Justice Canada I-3.3 XML, `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, pit-date 2026-06-18, English and French
- **Scope:** 37 rule records, adversarial pattern review and targeted EN/FR adjudication. Raw evidence: [JSON verdict](openai-codex-gpt-6-luna-2026-12-21.json).

## Findings

- `ITA-113-1-C.actor` is **wrong**: the statute says “non-business-income tax paid by the corporation” / “l'impôt sur le revenu ne provenant pas d'une entreprise payé par la société”; the encoded actor narrows this to foreign withholding tax. The rule itself names s. 126(7) as an external dependency, which confirms that the statutory category is broader. The formula is sound.
- `ITA-212.1-1` is **contestable** on quote and edge: `applicationGate` is supported by “Subsection (1.1) applies if” / “Le paragraphe (1.1) s'applique si”, but its stored quote stops before the arm's-length and connectedness limbs. The `subjectTo` edge is not clearly expressed by “applies if”; keep that edge question open for a separate fix/review.
- `ITA-92-1.kind` is **contestable**, resolved toward `definition`: both texts introduce a computation of adjusted cost base and prescribe additions/deductions. The computation convention in `docs/rule-shape.md` places such rules under `definition`.

The targeted independent reading resolved prior disagreements on `ITA-91-4` (statutory “deductible” does not mean actually claimed), `ITA-91-5` (same distinction), `ITA-95-1-RTF` (external statutory inputs are disclosed dependencies), `ITA-95-1-FAPI` (the quoted top-level formula is accurate as a partial summary), `ITA-95-4-EP` (Canadian-resident exclusion is correctly in the statement), and formulas in `ITA-113-1-A1/B/C` (the paired English and French formulas support the encoded half/excess/lesser structure).

## Deterministic checks

- Golden corpus: passed.
- Counts: passed.
- Accounting: **37 rules, 131 unaccounted items**. Many arise from broad subsection scans against partial rules; the scan is not clean, and items need phrase-level attribution. It did not by itself determine the findings above.
- Comparator accounting: **13 formula rules, 4 findings**, the documented English/French word-form false positives for one-half and one.
- Boundary suite: **53 theorems over 13 formula rules**. The `ITA-113-1-A1` half-threshold comparator flip is value-inert at generated cases; this is a known test discrimination limit, while statutory reading supports the encoded formula.

## Pattern and bilingual coverage

Reviewed the current error-pattern index against all 37 records, focusing on applicable rule-encoding classes: scope and extent limits, branch-specific conditions, gate/override edges, statutory deductibility, definitions, deemings, floors, comparators, thresholds, and bilingual differences. Corpus attribution, schedule numbering, marginal-note, and unrelated-instrument patterns do not apply to these rule records. The targeted independent reader compared relevant English and French clauses directly. Full per-pattern notes and adjudications are in the JSON record.

## Limits

Not checked: case law; guidance divergence; provisions outside the closure (including ITR Part LIX, treaties/MLI, and external ITA definitions/rates beyond the quoted dependencies); versions after the pinned date. This verification records findings only. Rule changes belong in a separate fix PR.
