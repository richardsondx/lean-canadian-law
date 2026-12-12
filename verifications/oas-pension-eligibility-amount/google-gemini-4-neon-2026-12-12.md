# Independent Blind Bilingual Verification — `oas-pension-eligibility-amount`

- **Block:** `oas-pension-eligibility-amount` (Old Age Security Act, `O-9`, Part I in part: `ss. 3–7.1`, closed over live `s. 2` [14 terms] and `s. 2.1(1)` definitions; `s. 2.2` repealed; split from `oas-pension` per Steward decision on Claim `#756`, remainder registered as `oas-pension-payment` `ss. 8–9.3`)
- **Claim issue / Statement hash:** `#756` / `stmt-cbe338fd`
- **Date:** `2026-12-12`
- **Layer:** `second-reading` (independent blind bilingual Layer 3 second reading run by two isolated read-only shard judges with strict packet-only authority and post-fix re-judgment; filed as `second-reading` because drafter and blind judges share the Google Gemini model family — Layer 4 cross-family verification by a distinct model family remains open)
- **Who:** Two isolated blind read-only shard judges (`p3-judge-1` rules `0..23`, `p3-judge-2` rules `24..47` + post-fix re-judgment of all 4 changed rules), Google Gemini (`google-gemini-4-neon` / Antigravity)
- **Source version:** Old Age Security Act (`O-9`), Justice Canada `laws-lois-xml` (`src-data/laws-lois-xml/eng/acts/O-9.xml` and `src-data/laws-lois-xml/fra/lois/O-9.xml`, `lims:pit-date="2025-10-01"`, `lims:lastAmendedDate="2025-10-01"`, `lims:current-date="2025-10-14"`), English and French
- **Raw verdict JSON:** `verifications/oas-pension-eligibility-amount/google-gemini-4-neon-2026-12-12.json` (validated clean under `validate_verdicts.py --strict-missing-anchors`: `VALID: True`, `schemaErrors=0`, `anchorFailures=0`, `warnings=0`)

---

## 1. Summary Tallies (Derived Mechanically from `google-gemini-4-neon-2026-12-12.json`)

### Round 1 — Initial Blind Second Reading (Before Fix Cycle)
- **Rules judged:** `48 / 48` (`44` clean on all 8 fields: Shard 1 `24/24`, Shard 2 `20/24`)
- **Fields judged:** `384 / 384` — **`379 ok`**, **`3 wrong`**, **`0 missing`**, **`2 contestable`** (`0` anchor failures)
- **By field (Round 1):**
  - `kind`: `48 ok`
  - `actor`: `48 ok`
  - `statement`: `45 ok`, `2 wrong` (`OASP-4.1`, `OASP-6`), `1 contestable` (`OASP-5-4`)
  - `conditions`: `47 ok`, `1 contestable` (`OASP-5-4`)
  - `amounts`: `48 ok`
  - `formula`: `48 ok` (`10 / 10` typed `Expr` formulas verified exact across EN & FR)
  - `overrides`: `47 ok`, `1 wrong` (`OASP-5-1B`)
  - `defLinks`: `48 ok`
- **Bilingual pass (*R. v. Daoust*):** `35 agree`, `12 diverge-shared-meaning`, `1 diverge-escalate` (`OASP-5-4`)
- **Sustained / applied / not sustained:** `5` non-ok findings across `4` rules (`OASP-4.1`, `OASP-5-1B`, `OASP-5-4`, `OASP-6`) — **5 sustained and applied, 0 not sustained**.

### Round 2 — Post-Fix Blind Re-Judgment (Final State on PR Branch)
All 4 changed rules (`OASP-4.1`, `OASP-5-1B`, `OASP-5-4`, `OASP-6`) were re-judged blindly against refreshed `packets_shard2.json`:
- **Rules judged:** `48 / 48` (**`47` clean on all 8 fields**: Shard 1 `24/24`, Shard 2 `23/24`)
- **Fields judged:** `384 / 384` — **`382 ok`**, **`0 wrong`**, **`0 missing`**, **`2 contestable`** (`0` anchor failures, `0` schema errors, `0` warnings under `--strict-missing-anchors`)
- **By field (Round 2):**
  - `kind`: `48 ok`
  - `actor`: `48 ok`
  - `statement`: `47 ok`, `0 wrong`, `0 missing`, `1 contestable` (`OASP-5-4`, Layer 6 escalation)
  - `conditions`: `47 ok`, `0 wrong`, `0 missing`, `1 contestable` (`OASP-5-4`, Layer 6 escalation)
  - `amounts`: `48 ok`
  - `formula`: `48 ok` (`10 / 10` typed `Expr` formulas verified exact across EN & FR)
  - `overrides`: `48 ok`
  - `defLinks`: `48 ok`
- **Bilingual pass (*R. v. Daoust*):** `35 agree`, `12 diverge-shared-meaning`, `1 diverge-escalate` (`OASP-5-4`)
- **Gap calls / Escalations / Guidance notes:** `28` gap calls across `28` rules, `1` Layer 6 escalation (`ESC-1` on `OASP-5-4`), `0` guidance notes.

---

## 2. Fix Cycle Record (Round 1 Findings -> Fixes Applied -> Round 2 Verdicts)

1. **`OASP-4.1` (`statement`: `wrong -> ok`; all 8/8 fields `ok`)**
   - **Round 1 defect (Pattern #23 narrowing):** `statement` narrowed para. `(a)` to `"residence-duration requirements"` (echoed in `overrides[0].note`), omitting `s. 3(2)(b)` day-before-approval residence for 10–19 year residents and `s. 3(1)(b)(iii)` 3-for-1 presence/prior-year limbs, and omitted `"with respect to that person"`.
   - **Verbatim anchor (EN):** `"the person is presumed, in the absence of evidence to the contrary, to have met the requirements of (a) subparagraph 3(1)(b)(iii) or (c)(iii) or paragraph 3(2)(b)"`
   - **Fix & Round 2 result:** Broadened para. `(a)` to cover all residence requirements of `subpara. 3(1)(b)(iii)/(c)(iii)` and `para. 3(2)(b)`, restored `"in respect of a person"` / `"with respect to that person"`, and aligned `overrides[0].note`. Re-judged `8/8 ok`.

2. **`OASP-5-1B` (`overrides`: `wrong -> ok`; all 8/8 fields `ok`)**
   - **Round 1 defect (Pattern #25-adjacent citation error):** `overrides[0].note` cited `s. 26.1` alongside `ss. 8(1)–(2)` as a retroactivity-granting exception, whereas `s. 26.1` deems a waived application made on the waiver day and confirms an 11-month payment cap; Part IV's retroactivity-granting incapacity provision is `s. 28.1`.
   - **Verbatim anchor (EN, s. 26.1):** `"the applicant shall not be paid that benefit for any month that is more than 11 months before the month in which the application is deemed to have been made."`
   - **Fix & Round 2 result:** Updated `overrides[0].note` to cite `ss. 8(1)–(2)` and `s. 28.1` (incapacity backdating) as statutory retroactivity exceptions and accurately distinguish `s. 26.1`. Re-judged `8/8 ok`.

3. **`OASP-6` (`statement`: `wrong -> ok`; all 8/8 fields `ok`)**
   - **Round 1 defect (*R. v. Daoust* inversion + omitted divergences):** Embedded bilingual note adopted broader FR `"relevant age-verification records from censuses"` instead of narrower EN `"contained in the returns of any census"` (contradicting sentence 1), and omitted two further EN-narrowing divergences (`"any applicant for a pension"` confirmed by `s. 26(1)` vs unqualified FR `"d’un demandeur"`, and `"date of the request"` vs ambiguous FR `"date de la demande"`).
   - **Verbatim anchor (EN):** `"any information respecting the age of a pensioner or applicant that is contained in the returns of any census taken more than thirty years before the date of the request."`
   - **Fix & Round 2 result:** Corrected embedded *R. v. Daoust* bilingual note to resolve all three divergences to the narrower and clearer EN text. Re-judged `8/8 ok`.

4. **`OASP-5-4` (`statement` & `conditions`: `contestable -> contestable`, `diverge-escalate`, Layer 6 escalation `ESC-1`)**
   - **Round 1 defect:** Operative first sentence adopted FR's temporal placement alone while omitting EN's express restriction on the act of waiving, and `conditions[0]` blurred the split with an ambiguous slash (`"time of waiver / Ministerial satisfaction"`).
   - **Verbatim anchors:** EN `"The Minister may, on the day on which a person attains 65 years of age, waive the requirement referred to in subsection (1) for an application"` | FR `"si, le jour où la personne atteint l’âge de soixante-cinq ans, il est convaincu"`.
   - **Fix & Round 2 result:** Resolved drafting flaws cleanly to the narrower *R. v. Daoust* Step 1 conjunctive intersection (waiver exercised on the 65th birthday AND Ministerial satisfaction on the 65th birthday) with two crisp conditions and an explicit neutral Layer 6 escalation in `statement`. Because the underlying EN vs FR syntactic conflict is irreducible without judicial or legislative resolution, `statement` and `conditions` remain honestly marked `contestable` (`diverge-escalate`) as a published Layer 6 escalation end state per `docs/lawyer-agent.md`.

---

## 3. Bilingual Audit Summary (*R. v. Daoust*) & Escalation `ESC-1`

- **`agree` (35 rules):** `OASP-2-ALLOWANCE`, `OASP-2-APPLICATION` (EN-only defined term), `OASP-2-BENEFIT`, `OASP-2-CPI`, `OASP-2-FIRST-ADJ-Q`, `OASP-2-MINISTER`, `OASP-2-PAYMENT-PERIOD`, `OASP-2-PAYMENT-QUARTER`, `OASP-2-PENSION`, `OASP-2-PENSIONER`, `OASP-2-PRESCRIBED` (EN-only defined term), `OASP-2-SECOND-ADJ-Q`, `OASP-2-SUPPLEMENT`, `OASP-2.1-1`, `OASP-4-1`, `OASP-4.1`, `OASP-5-1A`, `OASP-5-2`, `OASP-5-3`, `OASP-5-5`, `OASP-5-6`, `OASP-5-7`, `OASP-5-8`, `OASP-5.1-1`, `OASP-5.1-2`, `OASP-7-1`, `OASP-7-2`, `OASP-7-3`, `OASP-7-4`, `OASP-7-5`, `OASP-7.1-1`, `OASP-7.1-2`, `OASP-7.1-3`, `OASP-7.1-5`, `OASP-7.1-6`.
- **`diverge-shared-meaning` (12 rules, all reconciled and documented in `statement`):** `OASP-2-APPLICANT`, `OASP-3-1A`, `OASP-3-1B`, `OASP-3-1C`, `OASP-3-2`, `OASP-3-3`, `OASP-3-4`, `OASP-3-5`, `OASP-4-2`, `OASP-5-1B`, `OASP-6`, `OASP-7.1-4`.
- **`diverge-escalate` (1 rule — Layer 6 Escalation `ESC-1`):**
  - **`OASP-5-4` (s. 5(4)):** Must the Minister exercise the waiver power on the day the person attains age 65 (in addition to being satisfied on that day — EN text, `s. 26.1` deemed waiver-day application date, pre-65 deadlines in `ss. 5(6)–(8)`), or does age 65 govern only when the Minister must be satisfied, permitting waiver execution before or after the 65th birthday (FR text, paralleling EN/FR `s. 11(3.1)` for GIS)? Encoded conservatively at the narrower *R. v. Daoust* Step 1 intersection; both readings and bases are published in `google-gemini-4-neon-2026-12-12.json`.

---

## 4. Layer 0–2 Mechanical Verification Summary (Post-Fix)

- `python3 tools/rules_oas-pension-eligibility-amount.py`: `O-9 oas-pension-eligibility-amount: 48 rules (26 definitions, 10 formulas), 27 override edges (12 resolved inside the block, 15 marked unencoded), 16 combination theorems, 33 golden theorems, 8 interaction theorems (92 prose conditions across 36 rules)` — `all quote, override-words and section checks pass`.
- `lake build CaLaw`: `Build completed successfully (80 jobs)` (0 warnings on block files).
- `lake env lean` on `CaLaw/Rules/OasPensionEligibilityAmount.lean`, `CaLaw/Rules/OasPensionEligibilityAmountProperties.lean` (`73` constructive full-range theorems covering `10/10` formulas and `19/19` M2 candidates), and `tests/boundary/BoundaryOasPensionEligibilityAmount.lean` (`19` boundary theorems): all exit `0`, zero `sorry`/`admit`/`native_decide`.
- `python3 tools/comparators.py` (EN + FR): `comparator accounting: 10 formula rules, 0 unaccounted items` (`verifications/oas-pension-eligibility-amount/comparators-2026-12-12.json`).
- `python3 tools/accounting.py` (with `tools/accounting-vars-oas-pension-eligibility-amount.json`): `accounting: 48 rules, 3 unaccounted items` — all 3 adjudicated mechanical false positives (`OASP-2-APPLICANT [T1]`, `OASP-3-5 [D1]` non-enacted marginal note, `OASP-5-3 [T1]` factual status `"subject to a sentence of imprisonment"`; `verifications/oas-pension-eligibility-amount/accounting-2026-12-12.json`).
- `python3 tools/check_design_rules.py`: `design-rules: 9 warning(s), 0 error(s)` (0 errors, 0 new warnings); `check_golden.py --committed-only` & `check_counts.py`: both PASS.

---

## 5. Explicitly Not Checked

1. Case law (outside the statutory packet by design).
2. Guidance divergence (ESDC / Service Canada administrative guidance was not consulted).
3. Provisions outside the closure (OAS Part I remainder `ss. 8–9.3` in sibling sub-block `oas-pension-payment`, Parts II–IV in `oas-gis`/`oas-allowance`/`oas-general-recovery`, repealed `s. 2.2`, OAS Regulations `C.R.C., c. 1246`, and external statutes: *Statistics Act*, *Citizenship Act*, *IRPA*, *CCRA*, *Prisons and Reformatories Act*, *DESDA*, *Interpretation Act*).
4. Legislative versions after the pinned date (`lims:pit-date 2025-10-01`).
5. Cross-family model independence (drafter and blind second-reading judges share the Google Gemini model family; Layer 4 cross-family audit by a distinct model family remains open).

---

## 6. Bottom Line

**PASS (with 1 documented Layer 6 bilingual escalation on `OASP-5-4`).** All 3 Round 1 factual/legal defects (`OASP-4.1.statement`, `OASP-5-1B.overrides`, `OASP-6.statement`) and the `OASP-5-4` drafting ambiguities were fixed and independently re-judged cleanly (`47/48` rules all-ok, `382/384` fields `ok`, `0 wrong`, `0 missing`, `2 contestable` on `OASP-5-4` escalation, `0` anchor failures under `--strict-missing-anchors`). Ready for PR submission and open to an independent Layer 4 cross-family judge run.
