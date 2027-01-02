# Cross-Family Blind Bilingual Verification — `cc-sentencing-procedure-commencement`

- **Block ID:** `cc-sentencing-procedure-commencement`
- **Act & Scope:** *Criminal Code* (R.S.C., 1985, c. C-46), Part XXIII, ss. 716, 718.4, and 719–721 (30 rules)
- **Date:** `2027-01-02`
- **Layer:** `cross-family-judge` (Layer 4 independent blind bilingual Lawyer Agent)
- **Judge Model Family:** Google Gemini (`Gemini 4 Neon`) — independent of drafter (`richardsondx` / OpenAI Codex GPT-6)
- **Statement Hash:** `stmt-a1308510`
- **Verdict:** `PASS` (`clearsJudgementQueue: true`)

## Pinned Packet Digests (LF-Normalized SHA-256)
- EN XML (`src-data/laws-lois-xml/eng/acts/C-46.xml`): `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
- FR XML (`src-data/laws-lois-xml/fra/lois/C-46.xml`): `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- Lean Module (`CaLaw/Rules/SentencingProcedureCommencement.lean`): `a23d8fc954da98b33680569960b64c4bc2a99fdf2a22be2b17a8e7d60089e024`
- JSON Rules (`results/cc-sentencing-procedure-commencement-rules.json`): `7764e211dc0e0591ca6512fac3eefaca67c5ae542709f9268be7d0192a08c0cc`

## Blindness & Scope Attestation
The auditing Lawyer Agent read only the pinned EN and FR statutory XML for *Criminal Code* ss. 716, 718.4, and 719–721, `CaLaw/Rules/SentencingProcedureCommencement.lean`, and `results/cc-sentencing-procedure-commencement-rules.json`. It had no access to `verifications/`, `docs/rules-blocks.json`, `tools/`, or `git log`. No rules were modified by this run.

## Summary Counts
- **Core fields (240 = 30 × 8: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`):**
  - `ok`: **240** | `wrong`: **0** | `missing`: **0** | `contestable`: **0**
- **Combined fields (360 = 30 × 12, adding `id`, `provision`, `sectionLabel`/`section`, `quote`):**
  - `ok`: **360** | `wrong`: **0** | `missing`: **0** | `contestable`: **0**
- **Lean–JSON parity:** **30 / 30** exact match across all 12 fields (including both typed `formula` expressions and all 12 `overrides`)
- **Verbatim quote anchors:** **30 / 30** valid (29/30 EN XML + 1/30 FR-only `<DefinitionFrOnly>` `CC-716-MANDAT`; 12/12 override `words` verbatim in EN XML)
- **Statutory completeness (ss. 716, 718.4, 719–721):** Complete — all live operative definitions, subsections, and paragraphs are encoded; repealed `alternative measures` / `mesures de rechange` in s. 716 (`2026, c. 19, s. 60`) is properly omitted.
- **Bilingual (*R. v. Daoust*) counts (30 rules):**
  - `agree`: **24** | `diverge-shared-meaning`: **6** | `diverge-escalate`: **0**

## Detailed Findings
None (`0 wrong`, `0 missing`, `0 contestable`, `0 diverge-escalate`, `0 parity/anchor failures`).

## Section-by-Section Summary
- **s. 716 (4 rules: `CC-716-ACCUSED`, `CC-716-COURT`, `CC-716-FINE`, `CC-716-MANDAT`):** All 4 live definitions encoded as `definition` (`actor := "the Act"`), including the French-only `mandat d’incarcération` definition.
- **s. 718.4 (5 rules: `CC-718.4-1` to `CC-718.4-5`):** Cleanly encodes the `2026, c. 19, s. 63` shorter-than-minimum duty (`718.4(1)`), life-imprisonment `applicationGate` with `exception` edge (`718.4(2)`), s. 320.23 `saving` rule (`718.4(3)`), reasons duty (`718.4(4)`), and Part XXIII minimum-term `definition`/`deeming` (`718.4(5)`).
- **s. 719 (11 rules: `CC-719-1` to `CC-719-6`):** Splits `719(3)` into discretionary `power` (`CC-719-3A`) and mandatory 1:1 cap `duty` (`CC-719-3B`, `rate 1 eligibleCustodyDays`), pairs with 1.5:1 enhanced cap (`CC-719-3.1`, `notwithstanding` `719(3)`, `rate (3/2) eligibleCustodyDays`), and accurately models reasons (`3.2`), record/warrant-of-committal entries (`3.3`, linking `CC-716-MANDAT`), validity `saving` (`3.4`), arrest/resumption commencement (`4`), fine-default exclusion (`5`), and leave-to-appeal deeming (`6`).
- **s. 720 (2 rules: `CC-720-1`, `CC-720-2`):** Encodes "as soon as practicable" sentencing duty (`720(1)`) and the `2026-07-18` amended court-supervised delay `power` (`720(2)` — provincial treatment programs under `(a)` and restorative justice processes under `(b)`).
- **s. 721 (8 rules: `CC-721-1` to `CC-721-5`):** Encodes probation officer's report duty (`721(1)`, `subjectTo` `721(2)`), provincial regulation-making power (`721(2)`), all four content paragraphs (`721(3)(a)`–`(d)`, with `subjectTo` YCJA s. 119(2) on `(b)`), court-ordered additional matters (`721(4)`, `subjectTo` `721(2)`), and clerk's distribution duty (`721(5)`).

## Bilingual (*R. v. Daoust*) Shared-Meaning Notes (`6 diverge-shared-meaning`, `0 diverge-escalate`)
1. **`CC-716-MANDAT` (`s. 716`):** French-only definition harmonizing *mandat de dépôt* (s. 719(3.3)) and *mandat d’incarcération* (s. 719(5)) with EN *warrant of committal*; captured in statement and linked.
2. **`CC-718.4-1` (`s. 718.4(1)`):** EN `"specified term of imprisonment"` vs. FR `"peine minimale d’emprisonnement"`; converges via s. 718.4(2) life-imprisonment exclusion in both languages.
3. **`CC-718.4-4` (`s. 718.4(4)`):** EN cites `"under subsection (1)"` while FR omits the explicit cross-reference; context establishes identical scope.
4. **`CC-721-3A` (`s. 721(3)(a)`):** EN `"behaviour, attitude"` vs. FR `"le caractère et le comportement"`; harmonized under shared meaning.
5. **`CC-721-3C` (`s. 721(3)(c)`):** EN `"the offender’s response to those measures"` vs. FR `"leurs effets sur lui"`; harmonized under shared meaning.
6. **`CC-721-4` (`s. 721(4)`):** EN `"subject to any contrary regulation made under subsection (2)"` vs. FR `"Sous réserve des règlements d’application du paragraphe (2)"`; narrower EN qualifier controls shared meaning.

## Not Checked
- Case law, sentencing discretion, or judicial interpretations beyond the pinned bilingual statutory text
- External provisions outside ss. 716, 718.4, and 719–721 (e.g., s. 2 definitions, s. 320.23, YCJA s. 119(2)) beyond their cross-references
- Consolidations or amendments after the pinned Justice Canada XML (`855cdfc65207a6906c414e09a77d7f93267c5356`)
