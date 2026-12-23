# Cross-family verification run: `cc-remote-attendance-a` (Google Gemini)

- **Block:** `cc-remote-attendance-a` (`Remote attendance A`)
- **Act & scope:** Criminal Code (`C-46`), Part XXII.01, ss. 715.21 to 715.233
- **Claim issue:** `#1385` (statement hash `stmt-bb984339`; child brief hash `stmt-e12bb86b`)
- **Layer:** `cross-family-judge` (Layer 4)
- **Model family and version:** Google Gemini (Gemini Helium, Medium)
- **Same family as drafter?** No. The block's registry entry on `main` (`docs/rules-blocks.json`, `verifications[0].who`) records the drafter's family as OpenAI Codex GPT-6 family (`"Separate blind Steward reviewer, OpenAI Codex GPT-6 family, same family as drafter"`).
- **Date:** `2026-12-21`
- **Source version:** Justice Canada `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 EN/FR, point-in-time `2026-07-18`, XML current-date `2026-07-21`
  - EN `eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Raw verdicts:** [`verifications/cc-remote-attendance-a/google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 10 (`CC-715.21`, `CC-715.22`, `CC-715.221`, `CC-715.222`, `CC-715.23`, `CC-715.231`, `CC-715.232-a`, `CC-715.232-b`, `CC-715.233-POWER`, `CC-715.233-JURY`)
- **Fields judged:** 80 (10 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Blinding:** Judged blind against the official EN+FR XML, `results/cc-remote-attendance-a-rules.json`, and `CaLaw/Rules/CcRemoteAttendanceA.lean`. Prior reading `steward-second-reading-final.md` was read only after raw verdicts were written.

## Mechanical Layers (Layers 0–2)

| Check | Result |
|---|---|
| `python3 tools/check_golden.py --committed-only` | `GOLDEN CHECK PASSED (committed-only)` |
| `python3 tools/check_counts.py` | `COUNTS CHECK PASSED` |
| `python3 tools/rules_cc-remote-attendance-a.py --check` | `10 rules {'applicationGate': 1, 'definition': 1, 'duty': 2, 'power': 5, 'prohibition': 1}; 2 edges, 1 internal; 7 definition links; 26 prose conditions; 2 combination theorems, 8 golden theorems` — all quote, override-words and section checks pass |
| `python3 tools/accounting.py --rules results/cc-remote-attendance-a-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` | `accounting: 10 rules, 0 unaccounted items` |
| `python3 tools/comparators.py --rules results/cc-remote-attendance-a-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml` | `comparator accounting: 0 formula rules, 0 unaccounted items` |
| `tools/boundary.py` | `not-applicable` (0 typed formula rules) |
| `lake env lean CaLaw/Rules/CcRemoteAttendanceA.lean` | Exit 0 (clean) |
| `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/` | Clean (0 matches) |

## Verdict Summary

| Rule | kind | actor | statement | conditions | amounts | formula | overrides | defLinks |
|---|---|---|---|---|---|---|---|---|
| `CC-715.21` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.22` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.221` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.222` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.23` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.231` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.232-a` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.232-b` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.233-POWER` | ok | ok | ok | ok | ok | ok | ok | ok |
| `CC-715.233-JURY` | ok | ok | ok | ok | ok | ok | ok | ok |

- **Defects by field and class:** none (80/80 fields `ok`, 0 `wrong`, 0 `missing`, 0 `contestable`).
- **Gap calls (2):**
  1. `CC-715.23` (`defLinks`): Criminal Code s. 2 definition of `"offender"` / `"contrevenant"` has no encoded rule record in this slice or its dependencies (already disclosed in `statement`).
  2. `CC-715.233-JURY` (`statement`/scope): Statutory seam between s. 715.233 (`"when evidence is being presented to the jury"` / `"durant la présentation de la preuve au jury"`) and s. 715.241 (`"other than a part in which the evidence of a witness is taken"` / `"sauf durant la présentation de la preuve testimoniale"`) for non-testimonial (e.g., documentary or real) evidence presented to a jury (already disclosed as outside this encoding).
- **Escalations:** none.
- **Minor non-defect observations:**
  - `CC-715.21` override note has a minor lowercase typo (`"the full set of such provisions is outside this slice."`).
  - `CC-715.23(d)` bilingual note: EN uses `"fair and public hearing"` while FR uses `"procès public et équitable"`.
  - `CC-715.222` bilingual note: EN plural `"those technological means"` vs. FR singular `"du moyen en cause"`; shared meaning agrees.

## Against Prior Runs

- **Disagreements with prior runs:** none. Our blind cross-family verdict (10/10 rules, 80/80 fields `ok`) agrees with the final post-fix state of `steward-second-reading-final.md` (10/10 rules, 70/70 fields passed after six initial same-family corrections were applied).
- **Earlier runs' not-checked items this run covered:** Executed the Lean slice check (`lake env lean CaLaw/Rules/CcRemoteAttendanceA.lean`) and `sorry`/`native_decide` grep, which `steward-second-reading-final.md` noted it had not run.

## Steering & Intersections Note

This block covers Criminal Code Part XXII.01 (remote attendance in criminal proceedings). It has no direct intersections with the CBCA or provincial Securities Acts, though Criminal Code s. 2 `"person"` (`CC-2-PERSON`) includes an `"organization"`, encompassing corporations appearing in or participating in criminal proceedings.

## Not Checked

Fixed-menu status:
- **French version:** **CHECKED** directly against `src-data/laws-lois-xml/fra/lois/C-46.xml` (*R. v. Daoust* shared-meaning pass completed for all 10 rules).
- **case law:** NOT CHECKED (no case extracts in packet).
- **guidance divergence:** NOT CHECKED (no practice guidance or local court rules in packet).
- **provisions outside the closure:** NOT CHECKED (only ss. 2 [`person`/`prosecutor`/`offender`], 715.21–715.233, and referenced 715.241–715.242 examined).
- **versions after the pinned date:** NOT CHECKED (pinned to `laws-lois-xml` `855cdfc65207a6906c414e09a77d7f93267c5356`, point-in-time `2026-07-18`).

## Bottom Line

**PASS (cross-family-judge).** All 10 encoded rules (80 fields) accurately reflect the official English and French Criminal Code text at the pinned consolidation (`2026-07-18`), with the two statutory/dependency gaps properly marked in place. No rule edits are recommended.
