# Cross-Family Verification Summary: `cc-part-xi-protected-premises-recording`

- **Block:** `cc-part-xi-protected-premises-recording` (*Protected premises and film recording*)
- **Act & scope:** Criminal Code (C-46), Part XI, ss. 431, 431.1, 431.2, and 432
- **Layer:** `cross-family-judge` (Layer 4)
- **Judge of record:** Google Gemini (Gemini Helium Medium runner + isolated independent statutory advisor subagent)
- **Same family as drafter?** **No** — `docs/rules-blocks.json` on `main` records the drafter as `OpenAI Codex GPT-6 family` (under `verifications[0].who`).
- **Date:** 2026-12-21
- **Source version:** `855cdfc65207a6906c414e09a77d7f93267c5356` (EN/FR `pit-date: 2026-07-18`; `inforce-start-date`: `2003-01-01` for ss. 431, 431.1, 431.2; `2007-06-22` for s. 432)
  - EN `src-data/laws-lois-xml/eng/acts/C-46.xml` SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
  - FR `src-data/laws-lois-xml/fra/lois/C-46.xml` SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Statement hash:** `stmt-efec610f` (child block brief; parent claim #1456 hash in `docs/rules-blocks.json`: `stmt-671411fd`)
- **Raw verdict file:** [`google-gemini-2026-12-21.json`](google-gemini-2026-12-21.json)

## Scope

- **Rules judged:** 23 / 23 (`CC-431-OFFENCE` through `CC-432-4`)
- **Fields judged:** 184 / 184 (23 rules × 8 fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Blindness:** Raw verdicts in `verifications/cc-part-xi-protected-premises-recording/` were **not** read prior to completing this run.

## Mechanical Layers

| Check | Result |
|---|---|
| `python3 tools/check_golden.py --committed-only` | PASS |
| `python3 tools/check_counts.py` | PASS |
| `python3 tools/rules_cc-part-xi-protected-premises-recording.py` | PASS (23 rules, 3 edges [2 resolved, 1 unencoded], 20 defLinks, 38 prose conditions, 3 combinations, 17 golden theorems) |
| `lake env lean CaLaw/Rules/CcPartXiProtectedPremisesRecording.lean` | PASS (exit 0) |
| `grep -rnE '\b(sorry|native_decide)\b' CaLaw/ Rules/` | PASS (none found) |
| `tools/accounting.py` | No `accounting-vars` file exists for this block |
| `tools/comparators.py` / `tools/boundary.py` | `not-applicable` (no typed formulas) |

## Verdict Totals

- **ok:** 176 / 184
- **contestable:** 8 / 184
- **wrong:** 0 / 184
- **missing:** 0 / 184

### Contestable Verdicts (all anchored to official EN/FR XML)

1. **`CC-431.2-1-DEVICE` (`statement`)** — Paraphrases paragraph (b) as *"a hazardous agent or material described in paragraph (b)"*, collapsing the specific categories and three causal verbs (*"release, dissemination or impact of toxic chemicals, biological agents or toxins or similar substances, or radiation or radioactive material"* / FR: *"par l’émission, la dissémination ou l’impact de produits chimiques toxiques, d’agents biologiques ou toxines ou de substances analogues, ou de rayonnements ou de matières radioactives"*).
2. **`CC-431.2-2-HARM` (`conditions`)** — `OFFENCE_CONDUCT` omits the four actus reus verbs (*"delivers, places, discharges or detonates"* / FR: *"livre, pose, ou fait exploser ou détoner"*), hiding a substantive EN/FR divergence where EN *"discharges"* encompasses non-explosive dispersal of para. (b) devices while FR *"fait exploser ou détoner"* connotes explosion or detonation.
3. **`CC-431.2-2-DESTRUCTION` (`statement`)** — Paraphrases *"that results in or is likely to result in major economic loss"* (FR: *"dans le cas où la destruction entraîne ou risque d’entraîner des pertes économiques considérables"*) as *"of a kind resulting in or likely to result in"*, leaning slightly toward the prospective reading before announcing the reservation.
4. **`CC-431.2-2-DESTRUCTION` (`conditions`)** — Shares `OFFENCE_CONDUCT`, omitting *"delivers, places, discharges or detonates"* and the EN *"discharges"* vs FR *"fait exploser ou détoner"* divergence.
5. **`CC-431.2-3-ARMED-CONFLICT` (`overrides`)** — Quotes *"For greater certainty, subsection (2) does not apply"* (FR: *"Il est entendu que le paragraphe (2) ne s’applique pas"*) with only an `exception` edge; no `forGreaterCertainty` edge or edge note explains why `exception` was selected over `forGreaterCertainty`.
6. **`CC-431.2-3-OFFICIAL-DUTIES` (`overrides`)** — Same dual-signal trigger issue as `CC-431.2-3-ARMED-CONFLICT`.
7. **`CC-432-3-DISPOSAL` (`statement`)** — Opens with imperative *"Direct the disposal of a thing after its forfeiture under subsection 432(3)."* on a permissive `power` rule (*"may be disposed of as the Attorney General directs"*).
8. **`CC-432-4` (`overrides`)** — Uses descriptive prose target (`"power to order forfeiture under subsection 432(3)"`, `targetEncoded: false`) even though `432(3)` is encoded in this slice (`CC-432-3-FORFEITURE`, `CC-432-3-DISPOSAL`).

### Gap Calls

- **C-46 s. 2 definitions not encoded in `dependsOn`:**
  - `internationally protected person` (`CC-431-OFFENCE`)
  - `United Nations personnel`, `associated personnel`, nested `United Nations operation` (`CC-431.1-OFFENCE`)
  - `weapon` and undefined `serious bodily injury` (`CC-431.2-1-DEVICE`)
  - `government or public facility` (`CC-431.2-2-HARM`, `CC-431.2-2-DESTRUCTION`)
- **Cross-Act definition:** `Copyright Act` s. 2 `cinematographic work` (`CC-432-1`, `CC-432-2`).
- **General penalty provision:** C-46 s. 787(1) summary conviction maximum (`CC-432-1-b`, `CC-432-2-b`).

## Disagreements with Prior Runs

This run was conducted blind to `verifications/cc-part-xi-protected-premises-recording/second-reading-final.md`. In `docs/rules-blocks.json`, the prior same-family second reading reported `161/161 fields and 23/23 rules passed` (7 fields/rule). This cross-family run finds **0 `wrong` and 0 `missing`** fields, and surfaces **8 `contestable`** points (primarily around paraphrasing of `s. 431.2(1)(b)`, omitted `s. 431.2(2)` actus reus verbs / `"discharges"` vs `"fait exploser ou détoner"`, dual-signal `"For greater certainty ... does not apply"` edge classification, `CC-432-3-DISPOSAL` phrasing, and `CC-432-4` `targetEncoded=false` prose target).

## Not Checked

From the mandatory 5-item menu:
- `French version`: **checked** (official FR `C-46.xml`, `pit-date: 2026-07-18`).
- `case law` — **not checked**.
- `guidance divergence` — **not checked**.
- `provisions outside the closure` — **not checked** (including `Copyright Act` s. 2, C-46 s. 787(1), and unencoded s. 2 definitions listed under Gap Calls).
- `versions after the pinned date` — **not checked** (anything after `2026-07-18`).

## Bottom Line

The encoding is structurally sound, compiles cleanly, and accurately reserves several genuine bilingual divergences (`431`/`431.1` `"such a person"` vs `"cette personne"`; `431.2(2)` `"public transportation system"` vs `"système de transport"`, `"to, into, in or against"` vs `"dans ou contre"`, and economic-loss completion; `432(1)`/`(2)` in-theatre recording vs projection; `432(3)` province of proceedings vs prosecution; `432(4)` `"not a party"` vs `"n’a pas participé"`). No `wrong` or `missing` defects were found. The 8 `contestable` points and gap calls above are recommended for adjudication/follow-up in a separate rules PR; no rules were modified in this verification run.

## Steering Notes

- No direct intersections with Corporate & Business Tax (ITA), GST/HST & Excise Tax (ETA), Bankruptcy & Insolvency (BIA), CBCA, or provincial Securities Acts occur in Criminal Code ss. 431–432 (Part XI protected premises / lethal devices / unauthorized movie recording).
