# Verification: eta-input-tax-credits

- **Agent role:** independent cross-family lawyer agent
- **Model family and version:** OpenAI Codex
- **Date:** 2026-12-12
- **Layer:** cross-family-judge
- **Drafter family:** Google Gemini (Antigravity), recorded in the block notes on `main`; different from this run.
- **Source version:** Excise Tax Act (E-15), lims:pit-date 2026-10-29, current-date 2026-10-29; src-data/laws-lois-xml snapshot 855cdfc65207a6906c414e09a77d7f93267c5356, English and French
- **Statement hash:** `stmt-bfae3358`
- **Scope:** 205 rules × 8 fields, English field review. Each packet includes full English and French section texts, rule records, linked definitions, override neighbors, the slice golden list, and the error-pattern library. Full French shared-meaning review is not claimed.

## Mechanical checks

- Block checker: PASS, 205 rules and 209 override edges; quote, override-word and section checks pass.
- Golden check (`--committed-only`): PASS.
- Counts: PASS.
- Accounting: not run; no block accounting-vars file exists.
- Comparators: 23 formula rules; five flags match the existing registry note, which records zero substantive defects.
- Boundary suite: 67 theorems; PASS.
- `lake build CaLaw`: PASS (83 jobs).
- Targeted Lean checks for the slice and committed boundary file: PASS after build.
- Tactic scan: no `sorry` or `native_decide` in `CaLaw/` or `Rules/`.

## Findings

No field defects identified in this run. The registry summary contains no prior defects to disagree with. The five comparator flags are previously recorded mechanical flags, not new findings.

Outside-closure gaps named by the registry include ETA s. 141.02; ss. 172.1–172.2, 178–178.6, 179, 200, 203, 206–209; Schedules V–VII; listed ITC/SLFI regulations; and the Income Tax Act, Customs Act, Copyright Act, and Indian Act. No case law or guidance divergence was reviewed.

## Not checked

- French version (full shared-meaning review)
- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

## Artifact

Raw verdicts and per-rule packets: [`openai-codex-2026-12-12.json`](openai-codex-2026-12-12.json).
