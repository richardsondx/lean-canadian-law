# Verification Summary: `ita-seniors-families` (filed as `second-reading`)

- **Block:** `ita-seniors-families` (`Seniors and families`, Claim `#60`)
- **Act:** Income Tax Act (`I-3.3`)
- **Statement hash:** `stmt-6dae7186`
- **Layer:** `second-reading` (same-family independent blind bilingual verification; a same-family run is labelled and cannot close a block alone)
- **Drafter's model family (on `main`):** `Google Gemini (Antigravity)` — explicitly recorded in `docs/rules-blocks.json` (`ita-seniors-families.notes`: `"Writer: Google Gemini (Antigravity)"` and `ita-seniors-families.verifications[0].who`: `"...judging a Google Gemini (Antigravity) encoding"`).
- **Reviewer of record:** Lawyer agent, independent blind bilingual verification run (3 sittings, EN and FR; same-family `second-reading`), `Google Gemini 4 Neon` (`google/gemini-4-neon`, contributed run, `gdevenyi`)
- **Date:** `2026-12-11`
- **Source version:** Income Tax Act (`I-3.3`), Justice Canada XML snapshot `37bd482` (`2026-12-11`), `lims:pit-date="2026-06-18"` (matches block pin), `lims:current-date="2026-11-12"`, English and French
- **Raw verdict file:** [`verifications/ita-seniors-families/google-gemini-4-neon-2026-12-11.json`](google-gemini-4-neon-2026-12-11.json)

No rules or generated files were modified by this run.

## Scope & Mechanical Layers

- **Rules judged:** `82` of `82` rules (`656` of `656` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), English and French, across 3 independent blind sittings (`0–27`, `28–54`, `55–81`).
- **Anchor verification:** Every `wrong` (`8`), `missing` (`12`), and `contestable` (`3`) verdict (`23` of `23` non-`ok` fields) carries a verbatim substring anchor mechanically verified against the official English or French `I-3.3.xml` text (`0` anchor failures, `0` schema errors, `0` warnings).
- **Mechanical pre-pass (Layers 0–2):**
  - `python3 tools/rules_ita-seniors-families.py` (exit 0): `I-3.3 ita-seniors-families: 82 rules (53 definitions), 57 override edges (36 resolved inside the block, 21 marked unencoded), 317 defLinks, 45 combination theorems; all quote, override-words and section checks pass` (`git diff --stat` empty).
  - `lake build CaLaw` (exit 0): `Build completed successfully (70 jobs).`
  - `lake env lean CaLaw/Rules/SeniorsFamilies.lean` (exit 0): clean.
  - `lake env lean CaLaw/Rules/SeniorsFamiliesProperties.lean` (exit 0): clean (`36` constructive full-range theorems).
  - `lake env lean tests/boundary/BoundarySeniorsFamilies.lean` (exit 0): clean (`49` boundary theorems over `18` formula rules).
  - `python3 tools/check_golden.py --committed-only` (exit 0): `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`.
  - `python3 tools/check_counts.py` (exit 0): `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`.
  - `python3 tools/check_design_rules.py` (exit 0): `design-rules: 9 warning(s), warn-only phase, exiting 0` (all `9` warnings are on unrelated pre-existing files/blocks; `0` warnings on `ita-seniors-families`).
  - `python3 tools/accounting.py --rules results/ita-seniors-families-rules.json --xml src-data/laws-lois-xml/eng/acts/I-3.3.xml` (exit 1): `accounting: 82 rules, 12 unaccounted items` (all `12` `D1` flags verified post-blind as mechanical false positives; see Post-Blind Mechanical L1/L2 Observations).
  - `python3 tools/comparators.py --rules results/ita-seniors-families-rules.json --xml-en src-data/laws-lois-xml/eng/acts/I-3.3.xml --xml-fr src-data/laws-lois-xml/fra/lois/I-3.3.xml` (exit 1): `comparator accounting: 18 formula rules, 8 unaccounted items` (all `8` flags verified post-blind as mechanical).

## Findings Summary

- **Rules clean on all 8 fields:** `66` of `82` (`16` rules carry at least one non-`ok` verdict)
- **Fields judged:** `656` total — **`633` `ok`**, **`8` `wrong`**, **`12` `missing`**, **`3` `contestable`** (`23` non-`ok` fields)
- **Bilingual pass (*R. v. Daoust*):** **`61` `agree`**, **`17` `diverge-shared-meaning`**, **`4` `diverge-escalate`**
- **Escalations:** `4` (`ESC-1` through `ESC-4`) | **Gap calls:** `37` | **Guidance notes:** `1` (`SF-60.03-1-SPA`) | **Anchor failures:** `0`

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 82 | 0 | 0 | 0 |
| `actor` | 82 | 0 | 0 | 0 |
| `statement` | 77 | 3 | 1 | 1 |
| `conditions` | 73 | 3 | 5 | 1 |
| `amounts` | 82 | 0 | 0 | 0 |
| `formula` | 82 | 0 | 0 | 0 |
| `overrides` | 78 | 0 | 3 | 1 |
| `defLinks` | 77 | 2 | 3 | 0 |
| **Total** | **633** | **8** | **12** | **3** |

### Anchored Defects (`wrong` & `missing`), Contestable Findings, and Escalations

All `23` non-`ok` field verdicts across `16` rules (in canonical rule order):

1. **`SF-248-RCA` (`248(1)` `retirement compensation arrangement`) — `statement` (`wrong`), `conditions` (`missing`), `overrides` (`missing`):**
   - `statement` (`wrong`, operative-phrase distortion): Compresses `"by an employer or former employer of a taxpayer, or by a person with whom the employer or former employer does not deal at arm’s length"` to `"by an employer or former employer of a taxpayer, or a non-arm's-length person"`, detaching the non-arm's-length referent from the employer/former employer immediately after `"of a taxpayer"`.
     - Anchor: `"by an employer or former employer of a taxpayer, or by a person with whom the employer or former employer does not deal at arm’s length"`
   - `conditions` (`missing`, operative-phrase omission): `conditions[0]` compresses exclusion para. `(j)` to `"qualifying professional athlete's salary-deferral plan"`, dropping subpara. `(j)(i)` (would be an SDA but for SDA para. `(j)`) and subpara. `(j)(ii)` (Canadian-team custodian fixed place of business in Canada and federal/provincial trustee licensing), and drops para. `(k)`'s explicit scope clause (`"whether or not deferred amounts thereunder are required to be included as benefits under paragraph 6(1)(a) in computing a taxpayer’s income"`).
     - Anchor: `"in the case of a Canadian team, the custodian of the plan or arrangement carries on business through a fixed place of business in Canada and is licensed or otherwise authorized under the laws of Canada or a province to carry on in Canada the business of offering to the public its services as trustee"`
   - `overrides` (`missing`, Pattern 18): Omits a counterfactual `exception` edge (`targetEncoded=false`) for para. `(j)(i)`'s explicit disapplication trigger `"but for paragraph (j) of the definition salary deferral arrangement in this subsection"` (FR: `"compte non tenu de l’alinéa j) de la définition de cette expression"`), parallel to the `"without reference to"` edges on `SF-248-CLP`.
     - Anchor: `"but for paragraph (j) of the definition salary deferral arrangement in this subsection"`

2. **`SF-60.03-1-EPI` (`60.03(1)` `eligible pension income`) — `conditions` (`missing`):**
   - `conditions` (`missing`, operative-phrase omission): `conditions[1]` states para. `(b)(i)(A)` (RCA supplementing a non-IPP RPP) but completely omits the conjunctive statutory condition in clause `(b)(i)(B)` requiring that the RCA payment be `"in respect of a life annuity that is attributable to periods of employment for which benefits are also provided to the individual under the registered pension plan"` (excluding lump-sum/term-certain RCA distributions and RCA benefits for non-RPP service periods). `conditions[2]` also omits `"payable to the individual"` from clauses `(c)(i)(A)–(B)`.
     - Anchor: `"in respect of a life annuity that is attributable to periods of employment for which benefits are also provided to the individual under the registered pension plan"`

3. **`SF-60.03-2` (`60.03(2)` `Effect of pension income split`) — `overrides` (`contestable`):**
   - `overrides` (`contestable`): Keeping `targetEncoded=false` on the four deeming edges conforms to `docs/rule-shape.md` (`"a deeming edge is never marked encoded"`), but edges 2–4 (para. `(b)(i)–(iii)`) quote only the subparagraph clauses and omit the governing deeming words `"the pension transferee is deemed to have received the split-pension amount"` (edge 2 immediately follows that phrase in the XML and could include it verbatim, whereas edges 3–4 cannot include it as a single contiguous substring without spanning earlier subparagraphs).
     - Anchor: `"the pension transferee is deemed to have received the split-pension amount (i) as pension income, to the extent that the split-pension amount was pension income to the pensioner,"`

4. **`SF-56-1-A2` (`56(1)(a.2)`) — `overrides` (`missing`):**
   - `overrides` (`missing`, Patterns 14 & 18): The operative `s. 56(1)` chapeau carries an explicit saving / non-derogation clause (`"Without restricting the generality of section 3"` / `"Sans préjudice de la portée générale de l’article 3"`), yet `overrides` omits a saving/`forGreaterCertainty` edge targeting `"3"` (`targetEncoded=false`) even though `statement` mentions it in prose.
     - Anchor: `"Without restricting the generality of section 3, there shall be included in computing the income of a taxpayer for a taxation year,"`

5. **`SF-118-3` (`118(3)` `Pension credit`) — `defLinks` (`missing`):**
   - `defLinks` (`missing`, Pattern 17 — deemed formula inputs): `SF-118-3`'s formula consumes `s118Epi`, `vetRisb`, and `vetIrb`, whose receipt and non-receipt are expressly deemed `"For the purpose of subsection 118(3)"` by encoded rule `SF-60.03-2` (`kind: "definition"`), yet `SF-118-3.defLinks` omits `SF-60.03-2` (contrast `SF-118-1-A-CARE`/`B-CARE`/`D`/`E`, which link `SF-118-4-A2`).
     - Anchor: `"the eligible pension income of the individual for the taxation year, (ii) the total of all amounts received by the individual in the year on account of a retirement income security benefit under Part 2 of the Veterans Well-being Act"`

6. **`SF-118-1-B-CARE` (`118(1)(b)` wholly dependent person caregiver component) — `conditions` (`missing`):**
   - `conditions` (`missing`, operative-phrase omission): `conditions[1]` omits four operative statutory prerequisites of `s. 118(1)(b)(ii)`: (1) actual support `"in that establishment"` (also compressed in `statement`), (2) clause `(A)` Canadian residency unless a child of the individual, (3) clause `(B)`'s joint-dependency limb `"or the individual and the other person or persons, as the case may be"` (also dropped in `statement`), and (4) clause `(D)` under age 18 or infirm unless a parent or grandparent.
     - Anchor: `"actually supports in that establishment a person who, at that time, is (A) except in the case of a child of the individual, resident in Canada, (B) wholly dependent for support on the individual, or the individual and the other person or persons, as the case may be, (C) related to the individual, and (D) except in the case of a parent or grandparent of the individual, either under 18 years of age or so dependent by reason of mental or physical infirmity"`

7. **`SF-118-4-B` (`118(4)(b)`) — `statement` (`missing`), `conditions` (`missing`):**
   - `statement` (`missing`, unrecorded bilingual divergence): EN reads `"the same domestic establishment"` (undefined), whereas FR uses the `s. 248(1)` defined term `"le même établissement domestique autonome"` (`self-contained domestic establishment`, matching `s. 118(1)(b)(ii)`). Although `defLinks` links `SF-248-SCDE`, `statement` says only `"same domestic establishment"` without recording either `"self-contained"` or the EN/FR divergence.
     - Anchor: `"pour la même personne ou pour le même établissement domestique autonome"`
   - `conditions` (`missing`, operative-phrase omission): Omits the mandatory statutory trigger for total disallowance to all claimants — that the two or more otherwise-entitled individuals `"fail to agree as to the individual by whom the deduction may be made"` (`"ne s’entendent pas sur celui d’entre eux qui la fait"`) (contrast sibling `SF-118-4-D-ii`, which carries the parallel disagreement condition).
     - Anchor: `"where two or more individuals otherwise entitled to such a deduction fail to agree as to the individual by whom the deduction may be made, no such deduction for the year shall be allowed to either or any of them"`

8. **`SF-118-4-B1` (`118(4)(b.1)`) — `conditions` (`missing`):**
   - `conditions` (`missing`, operative-phrase omission): Exact twin omission to `SF-118-4-B`: omits the statutory disagreement trigger (`"fail to agree as to the individual by whom the deduction may be made"` / `"ne s’entendent pas sur celui d’entre eux qui la fait"`) required for total disallowance to all claimants.
     - Anchor: `"where two or more individuals otherwise entitled to such a deduction fail to agree as to the individual by whom the deduction may be made, no such deduction for the year shall be allowed to either or any of them"`

9. **`SF-118-4-D-ii` (`118(4)(d)`) — `defLinks` (`missing`):**
   - `defLinks` (`missing`, Pattern 17): The operative chapeau of `s. 118(4)(d)` governing subpara. `(ii)` applies `"in respect of the same person"` (`"relativement à la même personne"`), reflected in `SF-118-4-D-ii`'s own `statement` and `conditions` and linked on sibling `SF-118-4-D-i`, yet `SF-118-4-D-ii.defLinks` omits `SF-248-PERSON`.
     - Anchor: `"if more than one individual is entitled to a deduction under subsection (1) because of paragraph (d) of the description of B in subsection (1) for a taxation year in respect of the same person,"`

10. **`SF-118-5` (`118(5)` `Support`) — `conditions` (`contestable`, Escalation `ESC-2`):**
    - `conditions` (`contestable`, unrecorded bilingual divergence): Para. `(b)` silently adopts the broader EN indefinite wording (`"a support amount paid to them"`) without recording FR's definite article (`"au titre de la pension alimentaire versée à son époux..."`), which admits a narrower anaphoric reading restricted to the support amount payable for `"the person"`. Silently picking one side of a genuine bilingual divergence is contestable and escalated (`ESC-2`).
      - Anchor: `"au titre de la pension alimentaire versée à son époux ou conjoint de fait ou ex-époux ou ancien conjoint de fait"`

11. **`SF-118.01-1-EAE` (`118.01(1)` `eligible adoption expense`) — `defLinks` (`wrong`):**
    - `defLinks` (`wrong`, Pattern 19 — surplus/contrary-intention link): Includes `SF-252-2A` (`s. 252(2)(a)`, extended meaning of `"a parent of a taxpayer"` including parents-in-law), whereas para. `(c)` refers to `"the adoptive parents"` of the adopted child in their ordinary sense rather than a parent of the taxpayer.
      - Anchor: `"reasonable and necessary travel and living expenses of that child and the adoptive parents"`

12. **`SF-118.041-1-EI` (`118.041(1)` `eligible individual`) — `overrides` (`missing`), `defLinks` (`missing`):**
    - `overrides` (`missing`, Pattern 18): While `SF-118.041-1-EI` encodes counterfactual `exception` edges for para. `(c)(ii)` targeting `118(1)(b)` and `118(1)(d)` (and sibling `SF-118.041-1-QI` encodes counterfactual disapplication of `118.3(1)(c)`), it omits the parallel counterfactual disapplication edges in para. `(b)` disregarding claims under `118.8` (encoded in this block as `SF-118.8`, `targetEncoded=true`) and `118.3(1)` (outside block, `targetEncoded=false`).
      - Anchor: `"or would be if no amount was claimed for the year by the qualifying individual under subsection 118.3(1) or by the qualifying individual’s spouse or common-law partner under section 118.8"`
    - `defLinks` (`missing`, Pattern 17): Omits `SF-118.041-7`, whose `"For the purpose of this section"` age-65 deeming on death (`s. 118.041(7)(a)`) applies directly to para. `(c)` (and IS linked on sibling `SF-118.041-1-QI` for the identical age-65 clause).
      - Anchor: `"in the case of a qualifying individual who has attained the age of 65 before the end of the year"`

13. **`SF-118.041-1-QE` (`118.041(1)` `qualifying expenditure`) — `conditions` (`wrong`):**
    - `conditions` (`wrong`, operative-phrase omission + over-broad carve-out): Two substantive defects: (1) `conditions[0]` omits the mandatory timing/delivery limb `"and that is the cost of goods acquired or services received during the year"` (barring prepayments for next year's work); and (2) `conditions[1]` compresses para. `(j)`'s carve-out `"otherwise than as assistance from the federal or a provincial government"` to `"(non-government)"`, erroneously exempting municipal, foreign, or Indigenous government reimbursements from exclusion.
      - Anchor: `"otherwise than as assistance from the federal or a provincial government including a grant, subsidy, forgivable loan or a deduction from tax"`

14. **`SF-118.041-1-QR` (`118.041(1)` `qualifying renovation`) — `statement` (`contestable`, Escalation `ESC-4`):**
    - `statement` (`contestable`, unrecorded bilingual divergence): Silently adopts only the broader English phrases `"functional within"` and `"reduce the risk of harm"` without recording the narrower French text `"accomplir les tâches de la vie quotidienne"` (tasks of daily living) in `(b)(i)` and `"ne se blesse"` (bodily injury) in `(b)(ii)`. Escalated (`ESC-4`).
      - Anchor: `"d’y accomplir les tâches de la vie quotidienne, (ii) réduire le risque que le particulier déterminé ne se blesse à l’intérieur du logement admissible ou en y accédant."`

15. **`SF-118.041-2A` (`118.041(2)(a)` condominium / co-op share) — `statement` (`wrong`), `conditions` (`wrong`), `defLinks` (`wrong`):**
    - `statement` (`wrong`, dropped extent limit + omitted notice recipient): (1) Drops the statutory extent limit `"to the extent of the share of that outlay or expense that is reasonably attributable to the eligible dwelling"`, substituting `"the particular individual's share"`; and (2) narrows subpara. `(ii)` to written notice to `"the particular individual"`, omitting the alternative recipient `"or, if the particular individual is an eligible individual in respect of a qualifying individual, the qualifying individual"` (and `"attributable to the eligible dwelling"`).
      - Anchor: `"to the extent of the share of that outlay or expense that is reasonably attributable to the eligible dwelling"`
    - `conditions` (`wrong`, dropped extent limit + omitted notice recipient): Drops the `"reasonably attributable to the eligible dwelling"` extent limit entirely and omits written notice to `"the qualifying individual"` in condition `(ii)`.
      - Anchor: `"either the particular individual or, if the particular individual is an eligible individual in respect of a qualifying individual, the qualifying individual, of the share of the outlay or expense that is attributable to the eligible dwelling"`
    - `defLinks` (`wrong`, Pattern 19 — surplus link): Links `SF-248-AMOUNT`, but `s. 118.041(2)(a)` never uses `"amount"` in EN (nor `"montant"`/`"somme"` in FR), speaking solely of `"outlay or expense"` (`"amount"` appears only in sibling `s. 118.041(2)(b)`).
      - Anchor: `"includes an outlay or expense made or incurred by a cooperative housing corporation, a condominium corporation (or, for civil law, a syndicate of co-owners) or a similar entity"`

16. **`SF-118.041-2B` (`118.041(2)(b)` trust share) — `statement` (`wrong`), `conditions` (`wrong`):**
    - `statement` (`wrong`, fabricated statutory criterion + omitted notice recipient): (1) Replaces the statutory `"having regard to"` criterion with a fabricated common-areas accessibility test (`"having regard to the amount of the outlay or expense that is for the purpose of gaining access to, or being mobile or functional within, common areas or reducing risk of harm in common areas"`), whereas official EN/FR `118.041(2)(b)` actually states `"having regard to the amount of the outlays or expenses made or incurred in respect of the eligible dwelling (including, for this purpose, common areas relevant to more than one eligible dwelling)"`; and (2) omits the alternative written-notice recipient (`"the qualifying individual"`) in subpara. `(ii)`.
      - Anchor: `"having regard to the amount of the outlays or expenses made or incurred in respect of the eligible dwelling (including, for this purpose, common areas relevant to more than one eligible dwelling)"`
    - `conditions` (`wrong`, fabricated statutory criterion + omitted notice recipient): Repeats both errors — substituting `"outlays for access/mobility/functionality/harm-reduction in common areas"` (omitting outlays in respect of the eligible dwelling itself) and omitting written notice to `"the qualifying individual"` in condition `(ii)`.
      - Anchor: `"having regard to the amount of the outlays or expenses made or incurred in respect of the eligible dwelling (including, for this purpose, common areas relevant to more than one eligible dwelling)"`

### Escalations (4 Bilingual Escalations for Layer 6 Adjudication)

1. **`ESC-1` — `SF-118-7-PI` (`118(7)` `pension income`, subpara. `(a)(iii.1)`):**
   - **Question:** Under `s. 118(7)` `pension income` subpara. `(a)(iii.1)`, do non-periodic (lump-sum) payments under a money purchase provision of an RPP or under a specified pension plan qualify as pension income?
   - **Reading A:** No (*R. v. Daoust* Step 2 narrower shared meaning): FR `"à titre de paiement périodique (sauf le versement visé au sous-alinéa (i)) prévu par la disposition à cotisations déterminées , au sens du paragraphe 147.1(1), d’un régime de pension agréé ou dans le cadre d’un régime de pension déterminé"` is unambiguous and narrower than EN `"a payment"`, restricting `(a)(iii.1)` to periodic payments (e.g., variable benefits).
   - **Reading B:** Yes (broader EN / contextual parity under *Daoust* Step 3): EN `"a payment (other than a payment described in subparagraph (i)) under a money purchase provision (as defined in subsection 147.1(1)) of a registered pension plan or under a specified pension plan"` contains no periodicity restriction and parallels RRIF payments in `(a)(iii)` (`"a payment"`) and PRPP inclusions in `(a)(iii.2)` (`"an amount"`), neither of which requires periodicity in either language.
   - **Turns on:** Whether lump-sum DC RPP or SPP withdrawals by taxpayers aged 65+ qualify for the `s. 118(3)` pension credit and `s. 60.03` pension income splitting; requires extrinsic legislative history / case law not in this packet. *(Already noted in `SF-118-7-PI`, so its field verdicts remain `ok`.)*

2. **`ESC-2` — `SF-118-5` (`118(5)` `Support`, para. `(b)`):**
   - **Question:** Under `s. 118(5)(b)`, in the year of separation (where para. `(a)` `"throughout the year"` does not apply), does claiming a `s. 60` deduction for spousal support paid to a former spouse bar a `s. 118(1)(b)/(b.1)` credit for a child for whom the taxpayer is required to pay non-deductible child support?
   - **Reading A:** No (narrower anaphoric FR reading under *R. v. Daoust* Step 2): FR switches from indefinite `"une pension alimentaire ... pour la personne"` in the chapeau to definite `"au titre de la pension alimentaire versée à son époux ou conjoint de fait ou ex-époux ou ancien conjoint de fait"` in para. `(b)`, pointing back to the support amount payable for `"the person"` (so a `s. 60` deduction for spousal support does not bar a child credit where the child support itself is not deducted under `s. 60`).
   - **Reading B:** Yes (broader EN / generic FR reading): EN para. `(b)` deliberately uses the indefinite article (`"in respect of a support amount paid to the spouse or common-law partner or former spouse or common-law partner"`) in contrast to the definite `"the spouse"`, barring any `s. 118(1)` credit in respect of the child whenever the payor is required to pay child support for the child and claims a `s. 60` deduction for any support amount (including spousal support) paid to that recipient.
   - **Turns on:** Year-of-separation eligibility for `s. 118(1)(b)`, `(b.1)`, `(d)`, or `(e)` credits in respect of a child when a taxpayer pays both non-deductible child support and `s. 60`-deductible spousal support to the same former spouse/CLP. *(Unrecorded in `SF-118-5`; `conditions` marked `contestable`.)*

3. **`ESC-3` — `SF-118.01-2` (`118.01(2)` `Adoption expenses`, variable `D`):**
   - **Question:** Under `s. 118.01(2)` variable `D`, how is the bilingual divergence between EN `"is or was entitled to receive"` and FR `"a reçu ou pouvait recevoir"` resolved?
   - **Reading A:** EN text-driven entitlement reading: `D` includes reimbursements/assistance to which any individual has a present or past legal entitlement (`"is or was entitled to receive"`), excluding purely gratuitous/voluntary reimbursements received with no entitlement.
   - **Reading B:** FR receipt/capacity reading: `D` includes reimbursements/assistance actually received (`"a reçu"`, even if voluntary/ex gratia) or that an individual could have received (`"pouvait recevoir"`), but uses past/imperfect tense rather than explicit present entitlement.
   - **Turns on:** Whether voluntary ex gratia employer/family reimbursements actually received reduce the adoption credit base `C − D`, and whether an unpaid present legal entitlement reduces `C − D`. *(Already noted in `SF-118.01-2`, so its field verdicts remain `ok`.)*

4. **`ESC-4` — `SF-118.041-1-QR` (`118.041(1)` `qualifying renovation`, para. `(b)`):**
   - **Question:** Under `s. 118.041(1)` `qualifying renovation` paragraph `(b)`, do the narrower French phrases `"accomplir les tâches de la vie quotidienne"` and `"ne se blesse"` control over the broader English phrases `"functional within"` and `"risk of harm"`?
   - **Reading A:** FR narrower shared meaning (*R. v. Daoust* step 1): `(b)(i)` requires enabling tasks of daily living and `(b)(ii)` is limited to reducing risk of physical bodily injury (`"se blesser"`), excluding renovations aimed only at non-injury health harms or general functionality.
   - **Reading B:** EN broader purposive reading (*R. v. Daoust* step 2): remedial accessibility credit purpose favors `"functional within"` and `"risk of harm"`, encompassing non-injury health/environmental safety hazards (e.g., thermal, respiratory, or cognitive-safety hazards) within or accessing the dwelling.
   - **Turns on:** Whether home renovations addressing non-traumatic health harms or general functionality qualify for the Home Accessibility Tax Credit. *(Unrecorded in `SF-118.041-1-QR`; `statement` marked `contestable`.)*

### Bilingual Pass (*R. v. Daoust*, all 82 rules)

- **`61` `agree`**
- **`17` `diverge-shared-meaning`:**
  - `SF-248-DEATH-BENEFIT` (`248(1)`): FR `(a)(ii)` missing comma before `"au décès"` and FR `(a)` `"la seule personne"` resolve to clear EN meaning.
  - `SF-248-PERSON` (`248(1)`): EN `"or any word or expression descriptive of a person"` vs FR separate second sentence covering impersonal/indefinite formulations (same shared scope; recorded).
  - `SF-248-PRESCRIBED` (`248(1)`): EN `"prescribed by regulation"` vs narrower FR `"visé par règlement du gouverneur en conseil"` (recorded).
  - `SF-252-1` (`252(1)`): Inclusive EN vs deeming-style FR chapeau; `(b)` `"wholly dependent ... for support"` vs `"entièrement à la charge"`; `(e)` `"spouse or common-law partner"` vs vestigial `"conjoint"` (recorded).
  - `SF-257` (`257`): Narrower EN `"Except as specifically otherwise provided"` governs over FR `"Sauf disposition contraire"` (recorded).
  - `SF-60.03-1-EPI` (`60.03(1)`): EN `(b)(ii)`/`(c)(ii)` explicit `"the amount, if any"` floor resolves bare FR `"l’excédent"`.
  - `SF-60.03-2` (`60.03(2)`): Coherent FR `"pour une année d’imposition"` governs over literal EN `"in a taxation year"` (recorded); minor FR lexical slip `"le cessionnaire de la pension"` in `(b)(iii)`.
  - `SF-118-3` (`118(3)`): Narrower FR `(b)(ii)` `"qui lui est à verser"` (`payable to the individual`) governs over EN omission (recorded).
  - `SF-118-1-B-CARE` (`118(1)(b)`): Narrower EN `"significantly more assistance"` vs FR `"dans une mesure plus importante"` (recorded); conjunctive EN `"unmarried and ..."` resolves FR `(b)(i)` `"ou"`.
  - `SF-118-1-B1` (`118(1)(b.1)`): Narrower EN `"significantly more assistance"` vs FR `"dans une mesure plus importante"` (recorded).
  - `SF-118-1-D` (`118(1)(d)`): Clear FR `"du revenu de la personne"` resolves EN loose `"the dependant’s income"` in element `E` (recorded).
  - `SF-118-4-A` (`118(4)(a)`): EN `"paragraphs (a) and (b)"` vs FR `"l’alinéa (1)a) ou b)"` share the same combined one-person cap (recorded).
  - `SF-118-4-B` (`118(4)(b)`): Narrower FR defined term `"le même établissement domestique autonome"` governs over EN `"the same domestic establishment"` (**unrecorded**; `statement` marked `missing`).
  - `SF-118-6` (`118(6)`): EN `"dependent on the individual for support"` vs FR `"aux besoins de laquelle le particulier subvient"` combine into actual support provided to a reliant person (recorded).
  - `SF-118.01-1-AP` (`118.01(1)`): Narrower FR `"la requête en adoption"` governs over EN `"related to the adoption"` / `"if any"` (recorded).
  - `SF-118.041-1-EI` (`118.041(1)`): Manifest FR drafting error `"du particulier déterminé"` in `(c)(i)(B)` resolves to EN `"of the individual"` (recorded); conjunctive EN resolves FR `(c)(ii)(B)` `"ou"`.
  - `SF-118.041-1-QE` (`118.041(1)`): Narrower EN `(d)` `"electronic home-entertainment device"` governs over FR `"appareil électronique de divertissement"` (recorded).
- **`4` `diverge-escalate`:** `SF-118-7-PI` (`ESC-1`), `SF-118-5` (`ESC-2`), `SF-118.01-2` (`ESC-3`), `SF-118.041-1-QR` (`ESC-4`).

### Guidance Notes & Gap Calls

- **Guidance notes (`1`):** On `SF-60.03-1-SPA` (`formula`), modeling `"the amount elected ... not exceeding 0.5A × B/C"` as `lesser(electedAmount, cap)` assumes an over-elected amount is clamped to the statutory cap rather than invalidating the election, consistent with standard administrative practice (CRA Form T1032) and `CaLaw.Rules.Expr`'s lack of preconditions.
- **Gap calls (`37` across `37` rules):** Full structured `{what, where, limits}` entries are recorded per rule in the raw JSON, covering external Acts (Veterans Well-being Act, EI Act, QPIP, CPP, OAS Act, Judges Act, Lieutenant Governors Superannuation Act), Income Tax Regulations (`s. 8500(1)`, `s. 600`, Part LXXXIII), unencoded ITA sections (`ss. 3, 6(1)(a), 20(1)(ww), 56.1(4), 60(b)/(e)/(g), 104(2), 117(2), 117.1, 118(1)(c)/(1.1)/(2)/(10), 118.2, 118.3, 118.5, 118.61, 128(2), 146–147.5, 149(1), 150, 220(3.2), 250, 251`), case-law standards (`cohabits in a conjugal relationship`, `gross negligence`, `custody and control`), and `CaLaw.Rules.Expr` variable-division limits.

## Disagreements with Prior Runs

Compared against `verifications[0]` in `docs/rules-blocks.json` (the pre-PR Anthropic Claude Fable 5.2 blind audit and v2 re-judgment summary, which reported `PASS (0 HIGH, 0 MEDIUM remaining)` over all `82` rules with no committed JSON/MD artifact):

1. **Substantive defects missed in `verifications[0]`:** This blind run identifies **`8` `wrong`, `12` `missing`, and `3` `contestable`** field verdicts across `16` rules that `verifications[0]` accepted — most notably the fabricated common-areas accessibility test in `SF-118.041-2B` (`statement`/`conditions`), the dropped `"reasonably attributable"` extent limit and omitted qualifying-individual written-notice recipient in `SF-118.041-2A`/`2B`, the four dropped `s. 118(1)(b)(ii)` prerequisites in `SF-118-1-B-CARE`, the dropped conjunctive `(b)(i)(B)` life-annuity condition in `SF-60.03-1-EPI`, the dropped failure-to-agree trigger in `SF-118-4-B` and `SF-118-4-B1`, the dropped delivery-year limb and over-broad `"(non-government)"` carve-out in `SF-118.041-1-QE`, the detached arm's-length referent and compressed `(j)`/`(k)` exclusions in `SF-248-RCA`, missing counterfactual `118.8`/`118.3(1)` edges and `SF-118.041-7` link on `SF-118.041-1-EI`, missing `SF-60.03-2` link on `SF-118-3`, missing `SF-248-PERSON` link on `SF-118-4-D-ii`, missing `s. 3` saving edge on `SF-56-1-A2`, and Pattern 19 surplus links on `SF-118.01-1-EAE` (`SF-252-2A`) and `SF-118.041-2A` (`SF-248-AMOUNT`).
2. **Unrecorded bilingual divergences missed in `verifications[0]`:** This run flags three EN/FR divergences not recorded in the rules: `SF-118-5` (`ESC-2`, EN `"a support amount"` vs FR `"au titre de la pension alimentaire"`), `SF-118.041-1-QR` (`ESC-4`, EN `"functional within"`/`"risk of harm"` vs narrower FR `"accomplir les tâches de la vie quotidienne"`/`"ne se blesse"`), and `SF-118-4-B` (EN `"the same domestic establishment"` vs FR defined term `"le même établissement domestique autonome"`).
3. **Coverage of `verifications[0].notChecked[3]` (the 3 post-re-judgment rule-shape edits):**
   - *Restoring `targetEncoded = false` on all 16 `deeming` edges:* Confirmed compliant with `docs/rule-shape.md` (`"a deeming edge is never marked encoded"`, consistent with `0` `deeming` edges marked `targetEncoded = true` repo-wide and `132` with `targetEncoded = false` on in-slice provision targets). However, on `SF-60.03-2`, edges `(b)(i)–(iii)` are marked `contestable` because their `words` omit the governing deeming phrase `"the pension transferee is deemed to have received the split-pension amount"`.
   - *Adding `s. 118.041(5)(c)` deeming edge on `SF-118.041-6`:* Verified `ok` (`s. 118.041(5)` contains only paras. `(a)–(c)`, all three deeming edges plus `s. 128(2)` `notwithstanding` are present and accurate).
   - *Clarifying comma in `SF-118.041-1-EI`:* `statement` verified `ok` (including EN-followed handling of FR `(c)(i)(B)` `"du particulier déterminé"` anomaly), while `overrides` (`missing` para. `(b)` `118.8`/`118.3(1)` edges) and `defLinks` (`missing` `SF-118.041-7`) carry defects.
4. **Committed raw artifacts:** `verifications/ita-seniors-families/` did not previously exist on `main`; this run commits the first machine-readable `.json` and human-readable `.md` verification artifacts for the block.

## Post-Blind Mechanical L1/L2 Observations

> Kept strictly separate from the blind Layer 3 verdicts above; none of these post-blind observations altered any blind field verdict.

- **Layer 1 (`tools/accounting.py` & `tools/comparators.py`) confirmation:**
  - All `12` `accounting.py` `[defLinks/D1]` flags are confirmed mechanical false positives (`SF-252-2E`/`2F`/`2G` sibling-branch `'person'` in `252(2)(a)–(d)`; `SF-60.03-1-PENSIONER`/`QPI`/`SPA`, `SF-56-1-A2`, `SF-60-C` compound-term/marginal-note `'pension income'` hits; `SF-118-7-EPI` sibling-definition hits inside `s. 118(7)`; `SF-118.01-3-CAP` sibling-clause `'Minister'` hit).
  - All `8` `comparators.py` flags (`EN` + `FR`) are confirmed mechanical (`SF-257` uses words `"nil"`/`"zéro"` instead of numeral `0`; `SF-118-1-A-CARE`/`B-CARE` inherit the Act-wide `s. 257` floor; `SF-118-1-D` `$16,163` is verified verbatim in EN `"exceeds $16,163"` and FR `"sur 16 163 $"`).
- **Layer 2 boundary suite (`tests/boundary/BoundarySeniorsFamilies.lean` & `tools/boundary.py`):**
  - Reproduces all `49` kernel-proved boundary theorems over `18` formula rules (`results/boundary-ita-seniors-families.json` is not committed on `main`).
  - Confirmed `boundary.py` suite gap on `SF-118.01-2` (`lesser 15000`: `shift_discriminated: false`, `flip_discriminated: true`): because `15000` compares against `excess(adoptionExpenses, reimbursements)`, the two symmetric generated cases (all-`0` and all-`250000`) evaluate `excess(250000, 250000) = 0` and never reach or cross the `$15,000` cap. Similarly, `15` of `18` formula rules receive only `2` symmetric-input cases (where equal inputs collapse `excess(x, x) = 0` on `SF-118-1-E`, `SF-118.01-2`, `SF-118.81`, and `SF-248-DEATH-BENEFIT`).
- **Layer 2 full-range properties (`CaLaw/Rules/SeniorsFamiliesProperties.lean` vs Machinery M2 `tools/candidate_invariants.py`):**
  - Existing `36` constructive Lean 4 kernel proofs cover `13` of `18` formula rules cleanly, while M2 generates `47` candidate invariants across all `18` formula rules (`18 Floor`, `21 Monotone`, `4 Antitone`, `2 UpperBound`, `1 ClawbackBound`, `1 NoNetting`).
  - `5` of `18` formula rules have `0` theorems in `SeniorsFamiliesProperties.lean`: non-trivial nested `SF-60.03-1-EPI` (no floor, monotonicity, or total-cap theorem, and omitted from `propertiesNote` limits), `SF-118-1-B-CARE` (structurally parallel to proved `SF-118-1-A-CARE`), and `3` single-variable identity formulas (`SF-56-1-A2`, `SF-60-C`, `SF-118.9`). Additional unproved M2 candidates remain on `SF-118.8` (`Antitone`/`ClawbackBound` in `spouseTaxBase`), `SF-118.81` (`Floor`/`Antitone`/`Monotone`), `SF-118.7` (QPIP/CPP monotonicity and combined cap), and `SF-248-DEATH-BENEFIT` (monotonicity in `priorDeathBenefitsReceived` and `$10,000` exemption plateau).

## Not Checked

- **French version:** Checked across all `82` encoded rules (`61 agree`, `17 diverge-shared-meaning`, `4 diverge-escalate`); French texts of unencoded provisions outside the closure were not checked.
- **Case law:** Outside the packet by design.
- **Guidance divergence:** CRA Income Tax Folios and administrative guidance were not consulted.
- **Provisions outside the closure:** Base credits in `ita-non-refundable-credits`, `s. 117(2)` brackets, `s. 117.1` indexation, `s. 20(1)(ww)`, `ss. 56.1(4)/60(b)/(e)/(g)`, `s. 128(2)`, registered plans (`ita-registered-plans`), `ss. 149(1)/150`, *Income Tax Regulations*, and external Acts (*Veterans Well-being Act*, *Employment Insurance Act*, *Act respecting parental insurance* (QPIP), *Canada Pension Plan*, *Old Age Security Act*, *Judges Act*).
- **Versions after the pinned date:** Not checked (`lims:pit-date 2026-06-18`).

## Bottom Line

Layer 0–2 mechanical builds and kernel checks pass on `ita-seniors-families` (`stmt-6dae7186`), with `12` `accounting.py` and `8` `comparators.py` flags confirmed mechanical post-blind. Independent blind bilingual (EN+FR) field-by-field judging across all `82` rules (`656` fields, `0` anchor failures) finds **`66` rules clean on all 8 fields and `16` rules with findings (`633 ok`, `8 wrong`, `12 missing`, `3 contestable`)**, plus **`4` bilingual escalations (`ESC-1`–`ESC-4`)** and **`37` `gapCalls`**. Highest-severity defects are the fabricated common-areas accessibility criterion in `SF-118.041-2B`, the omitted `"reasonably attributable"` extent limit and qualifying-individual written-notice recipient in `SF-118.041-2A`/`2B`, four omitted `s. 118(1)(b)(ii)` prerequisites in `SF-118-1-B-CARE`, the omitted conjunctive `(b)(i)(B)` life-annuity clause in `SF-60.03-1-EPI`, the omitted failure-to-agree trigger in `SF-118-4-B`/`B1`, and the omitted delivery-year timing limb and over-broad `"(non-government)"` carve-out in `SF-118.041-1-QE`. Because `docs/rules-blocks.json` on `main` records the drafter as `Google Gemini (Antigravity)`, this run is filed as same-family `second-reading`. No encoded rules or generated files were modified by this verification run.
