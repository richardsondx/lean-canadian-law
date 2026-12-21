# Layer 5 adversarial bilingual verification — BIA claims, priorities and distribution

- **Reviewer of record:** Lawyer agent, OpenAI Codex gpt-6-luna (OpenAI Codex model family and version)
- **Date:** 2026-12-21
- **Layer:** adversarial (Layer 5)
- **Source:** BIA (B-3), Justice Canada XML snapshot `855cdfc`, Laws Site Update 2026-11-16; lims point-in-time date 2026-06-20. English `eng/acts/B-3.xml` and French `fra/lois/B-3.xml` were compared.
- **Scope:** 167 current rules, eight fields each; error-pattern library screened; EN/FR pass under *R. v. Daoust*.

## Finding

**BIA-155 — `overrides: missing` (patterns 80 and 101).** The gate says “The following provisions apply to the summary administration of estates under this Act”; French says “Dans l’administration sommaire des actifs sous l’autorité de la présente loi, les dispositions suivantes s’appliquent”. The current gate has no edges to child provisions encoded in this block. Add `subjectTo` edges from BIA-155 to 155(a), (b), (c), (d), (d.1), and (e)–(k); omit repealed 155(b.1). The current `conditions` field already contains “The estate is under summary administration” and passes. An independent reader initially misstated this as empty; that claim was checked against the actual rules JSON and corrected.

The independent pass also checked the current split rules BIA-105-1A/B and BIA-152-4A/B against both languages. The separate chair/appeal norms and Superintendent-comment/trustee-submission norms are supported by the text. Earlier verdict artifacts cover 165 rules and do not contain these four current IDs; the current report therefore treats them as newly reviewed, not prior verdicts.

## Mechanical checks

- `check_golden.py`: passed.
- `check_counts.py`: passed.
- `accounting.py`: reported 17 unaccounted trigger/number items; these are mechanical flags and are not automatically adopted as legal defects. The 25% amount under s. 155 and several `subject to` phrases require separate interpretation.
- `comparators.py`: reported four C3 floor flags for BIA-127-1 and BIA-128-2 in English and French. The block notes that these floor expressions are not explicit in the text; no floor defect is asserted from the checker output alone.
- `boundary.py`: 22 theorems generated; block registry says the suite passes.
- Full `lake build CaLaw` was requested but remained queued behind LeanLawBar’s shared single-build throttle for more than five minutes; it was canceled while still queued and did not run.

## Against prior runs

The 2026-12-10 prior reports cover 165 rules, while the current draft JSON and renderer contain 167. The new BIA-155 gate-edge finding was not recorded in those runs. No rules were changed by this verification; any fix must be submitted separately.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

Corporate insolvency and tax-priority intersections were reviewed. The BIA equity-claim rules intersect with CBCA and provincial corporate statutes and Securities Acts; those external Acts were not included in the checked closure.
