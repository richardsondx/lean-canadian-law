# Independent Cross-Family Blind Bilingual Judgement: `bia-surplus-income`

- **Block:** `bia-surplus-income` — Bankruptcy and Insolvency Act (`B-3`), s. 68 in full + s. 2 (`date of the bankruptcy`)
- **Statement hash:** `stmt-2b126e6f`
- **Date:** 2026-12-11
- **Layer:** `cross-family-judge` (Google Gemini `google/gemini-4-neon` judging an Anthropic Claude `claude-opus-5-5` encoding by `FileBay`; contributed run by `djennings016`)
- **Source version:** Justice Canada XML snapshot `855cdfc`, `eng/acts/B-3.xml` & `fra/lois/B-3.xml` (`lims:pit-date="2026-06-20"`, `lims:current-date="2026-06-21"`)
- **Method:** 1 independent blind bilingual (EN/FR) sitting covering all 28 rules (224 fields), blind to prior verification runs and drafting notes. Every non-`ok` verdict is mechanically verified as a contiguous verbatim substring of the official EN or FR `<Body>` XML packet (**0 anchor failures**, **0 ellipses**). No Lean files or rule encodings were modified by this run.

## Summary

- **Rules judged:** 28 / 28 (**18** right on all 8 fields; **10** rules with at least one non-`ok` field)
- **Fields judged:** 224 / 224 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Field tally:** **213** `ok`, **2** `wrong`, **2** `missing`, **7** `contestable` (**11** non-`ok` findings total; **0** anchor failures)
- **Bilingual pass (*R. v. Daoust*):** 16 `agree`, 7 `diverge-shared-meaning`, 5 `diverge-escalate` (5 escalations)
- **Layer 0–1 checks:** `tools/rules_bia-surplus-income.py` clean (28 rules, 7 override edges, 9 definition links); `tools/comparators.py` clean (1 formula rule, 0 unaccounted items EN/FR); `lake build CaLaw` & Lean slice/boundary/property checks clean.

### Breakdown by Field

| Field | `ok` | `wrong` | `missing` | `contestable` |
|---|---:|---:|---:|---:|
| `kind` | 27 | 0 | 0 | 1 |
| `actor` | 27 | 0 | 0 | 1 |
| `statement` | 27 | 1 | 0 | 0 |
| `conditions` | 21 | 1 | 2 | 4 |
| `amounts` | 28 | 0 | 0 | 0 |
| `formula` | 28 | 0 | 0 | 0 |
| `overrides` | 27 | 0 | 0 | 1 |
| `defLinks` | 28 | 0 | 0 | 0 |

## Non-`ok` Findings (11)

### `wrong` (2)

- **`BIA-68-11`** (`68(11)`) — **`statement`** (`wrong`): The statement claims that 'the text does not settle whether that condition governs the employment branch as well as the payment branch', relying only on the English text and marginal note. In the equally authoritative French text, the plural phrase 'si ces personnes sont liées au failli' unambiguously governs both the employer ('un employeur') and the third party ('un tiers'), resolving any English ambiguity under R. v. Daoust.
  - *Verbatim anchor (FR):* `"si ces personnes sont liées au failli"`
- **`BIA-68-11`** (`68(11)`) — **`conditions`** (`wrong`): The second condition erroneously states that 'the text layer does not settle whether they also govern paragraph (a)'. The French statutory text ('si ces personnes sont liées au failli') uses the plural to refer to both the employer and the third party, settling that the related-person condition governs both branches.
  - *Verbatim anchor (FR):* `"pour les services rendus par le failli à un employeur ou à titre de paiement ou de commission pour services rendus à un tiers si ces personnes sont liées au failli"`

### `missing` (2)

- **`BIA-68-2-SI`** (`68(2)`) — **`conditions`** (`missing`): Subsection 68(2) restricts the definition of 'surplus income' to section 68 only, but neither conditions nor statement records this section-only scope limitation (unlike BIA-68-14 and BIA-68-15, which record their scope words).
  - *Verbatim anchor (EN):* `"The following definitions apply in this section."`
- **`BIA-68-2-TI`** (`68(2)`) — **`conditions`** (`missing`): Subsection 68(2) restricts the definition of 'total income' to section 68 only, but neither conditions nor statement records this section-only scope limitation.
  - *Verbatim anchor (EN):* `"The following definitions apply in this section."`

### `contestable` (7)

- **`BIA-68-3`** (`68(3)`) — **`conditions`** (`contestable`): Under R. v. Daoust, the English text requires the trustee to act 'having regard to the applicable standards' (discretionary consideration), whereas the equally authoritative French text requires the trustee to decide 'conformément aux normes applicables' (mandatory compliance). The encoding adopts only the English phrasing without flagging the bilingual divergence.
  - *Verbatim anchor (FR):* `"conformément aux normes applicables"`
- **`BIA-68-4-a-i`** (`68(4)(a)(i)`) — **`conditions`** (`contestable`): Under R. v. Daoust, the English text directs the trustee to fix the payment amount 'having regard to the applicable standards', whereas the equally authoritative French text requires fixing it 'conformément aux normes applicables' (in accordance with the applicable standards). The encoding adopts only the English phrasing without flagging the bilingual divergence.
  - *Verbatim anchor (FR):* `"il fixe, conformément aux normes applicables"`
- **`BIA-68-5.1`** (`68(5.1)`) — **`conditions`** (`contestable`): Under R. v. Daoust, the English text permits the trustee to fix another amount 'having regard to the applicable standards', whereas the equally authoritative French text requires doing so 'conformément aux normes applicables' (in accordance with the applicable standards). The encoding adopts only the English phrasing without noting the bilingual divergence.
  - *Verbatim anchor (FR):* `"peut, conformément aux normes applicables, fixer à un autre montant"`
- **`BIA-68-8`** (`68(8)`) — **`actor`** (`contestable`): Subsection 68(8) states impersonally that a mediation shall be in accordance with prescribed procedures (and the French version states that the mediation procedure is fixed by the General Rules). Naming the actor solely as 'the parties to a mediation under s. 68' narrows the norm and excludes the mediator or official receiver who conducts the mediation.
  - *Verbatim anchor (EN):* `"A mediation shall be in accordance with prescribed procedures."`
- **`BIA-68-10`** (`68(10)`) — **`conditions`** (`contestable`): Under R. v. Daoust, subsection 68(10) inverts the bilingual divergence in subsections 68(3), (4)(a)(i), and (5.1): the English text requires the court to fix the amount 'in accordance with the applicable standards', whereas the French text uses the broader, more discretionary 'compte tenu des normes fixées par le surintendant' (having regard to the standards established by the Superintendent). The encoding adopts only the stricter English phrasing without noting the divergence.
  - *Verbatim anchor (FR):* `"compte tenu des normes fixées par le surintendant"`
- **`BIA-68-15`** (`68(15)`) — **`kind`** (`contestable`): Subsection 68(15) states that a payment requirement is enforceable against the bankrupt's total income (FR: 'peut être recouvrée par voie d’exécution contre le revenu total du failli'), conferring enforceability rather than defining a term or computing an amount. Carrying it as 'definition' without noting the kind strain in the statement is contestable against 'permission' or 'power'.
  - *Verbatim anchor (EN):* `"a requirement that a bankrupt pay an amount to the estate is enforceable against the bankrupt’s total income."`
- **`BIA-68-16`** (`68(16)`) — **`overrides`** (`contestable`): The rule encodes exception edges for 'the bankrupt’s obligation under this section ceases' targeting 68(4)(a)(i), 68(5.1), and 68(10), but omits 68(11), under which the court may also order payment to the trustee under section 68. Whether the cessation reaches orders made under 68(11) (or amended under 68(12)) is unaddressed.
  - *Verbatim anchor (EN):* `"the bankrupt’s obligation under this section ceases"`

## Bilingual Escalations (*R. v. Daoust*) (5)

- BIA-68-3: EN 'having regard to the applicable standards' vs FR 'conformément aux normes applicables' — whether the trustee has discretion to depart from Superintendent standards or is strictly bound by them under R. v. Daoust.
- BIA-68-4-a-i: EN 'having regard to the applicable standards' vs FR 'il fixe, conformément aux normes applicables' — same trustee compliance vs discretion divergence as s. 68(3).
- BIA-68-5.1: EN 'having regard to the applicable standards' vs FR 'peut, conformément aux normes applicables, fixer à un autre montant' — same trustee compliance vs discretion divergence as s. 68(3).
- BIA-68-10: EN 'in accordance with the applicable standards' vs FR 'compte tenu des normes fixées par le surintendant' — inverted from ss. 68(3)/(4)(a)(i)/(5.1); whether the court is strictly bound by the standards (EN) or retains discretion to take them into account (FR).
- BIA-68-10-D: Shares the s. 68(10) EN/FR divergence ('in accordance with the applicable standards' vs 'compte tenu des normes fixées par le surintendant') governing the court's order on a trustee's mandatory application.

## Bilingual Pass Notes (28 / 28 rules)

- **`BIA-2-DOB`** (`agree`): EN 'date of the bankruptcy' and FR 'date de la faillite' match across all three alternative events (a)-(c).
- **`BIA-68-1`** (`agree`): EN and FR agree on the Superintendent's duty to establish standards by directive for surplus income and required estate payments.
- **`BIA-68-2-SI`** (`agree`): EN 'surplus income' and FR 'revenu excédentaire' agree on the excess over the amount necessary for a reasonable standard of living, having regard to / compte tenu des applicable standards.
- **`BIA-68-2-TI`** (`diverge-shared-meaning`): EN uses non-exhaustive 'includes' and 'as a gift, a legacy or an inheritance or as any other windfall', while FR uses direct definitional form and 'les sommes inattendues que le failli reçoit entre ces dates, notamment par donation, legs ou succession'. Shared meaning: all revenues of whatever nature/source earned or received between bankruptcy and discharge are included, excluding unexpected windfalls such as gifts, legacies, or inheritances.
- **`BIA-68-3`** (`diverge-escalate`): EN requires determining surplus income 'having regard to the applicable standards' (discretionary), whereas FR requires deciding 'conformément aux normes applicables' (mandatory compliance). Inverted relative to s. 68(10); requires adjudication under R. v. Daoust.
- **`BIA-68-4-a-i`** (`diverge-escalate`): EN directs the trustee to fix the amount 'having regard to the applicable standards', whereas FR directs 'il fixe, conformément aux normes applicables'. Substantive divergence over whether the trustee is strictly bound by the standards or retains discretion.
- **`BIA-68-4-a-ii`** (`diverge-shared-meaning`): EN explicitly requires informing the official receiver and requesting creditors 'of the amount fixed under subparagraph (i)', while FR s. 68(4) says 'de sa conclusion'. Shared meaning under R. v. Daoust is that the trustee must inform them of the amount fixed, confirmed by FR s. 68(7) ('l’avise qu’un montant a été fixé').
- **`BIA-68-4-a-iii`** (`agree`): EN 'take reasonable measures' and FR 'prend les mesures indiquées' agree on the trustee's compliance duty.
- **`BIA-68-4-b`** (`agree`): EN and FR agree on informing the official receiver and requesting creditors of a no-surplus-income determination.
- **`BIA-68-5`** (`agree`): EN ('substantially not in accordance with the applicable standards') and FR ('diffère sensiblement de celui qu’entraînerait l’application des normes visées au paragraphe (1)') agree.
- **`BIA-68-5.1`** (`diverge-escalate`): EN permits fixing another amount 'having regard to the applicable standards', whereas FR states 'peut, conformément aux normes applicables, fixer à un autre montant'. Substantive divergence on binding force of standards.
- **`BIA-68-5.1-a`** (`agree`): EN ('every creditor') and FR ('les créanciers') agree on informing the official receiver and all creditors.
- **`BIA-68-5.1-b`** (`agree`): EN and FR agree on taking reasonable/appropriate measures to ensure compliance.
- **`BIA-68-6`** (`diverge-shared-meaning`): EN says 'under subsection (4) or (5.1)', while FR says 'en application des paragraphes (4) et (5.1)'. Shared meaning is clearly disjunctive (either subsection (4) or (5.1)).
- **`BIA-68-7`** (`agree`): EN and FR agree on the 30-day creditor request window, the 5-day trustee sending window, and the copy recipients.
- **`BIA-68-8`** (`agree`): EN 'prescribed procedures' (defined in s. 2(b) as prescribed by the General Rules) and FR 'fixée par les Règles générales' agree.
- **`BIA-68-9`** (`agree`): EN and FR agree that mediation file documents form part of the records referred to in subsection 11.1(2).
- **`BIA-68-10`** (`diverge-escalate`): EN directs the court to fix the amount 'in accordance with the applicable standards', whereas FR uses the broader, discretionary 'compte tenu des normes fixées par le surintendant'. Directly inverts the EN/FR divergence in ss. 68(3), (4)(a)(i), and (5.1).
- **`BIA-68-10-D`** (`diverge-escalate`): Shares the s. 68(10) operative clause containing the EN ('in accordance with the applicable standards') vs FR ('compte tenu des normes fixées par le surintendant') divergence regarding the court's standard of review.
- **`BIA-68-11`** (`diverge-shared-meaning`): EN 'where the person is related to the bankrupt' is ambiguous if read alone as to whether it governs (a) as well as (b), whereas FR 'si ces personnes sont liées au failli' (plural) unambiguously governs both the employer and the third party. Under R. v. Daoust, the clear French text settles the shared meaning across both branches.
- **`BIA-68-12`** (`agree`): EN ('at any time') and FR (omitting 'en tout temps', implied by 'peut modifier') agree substantively.
- **`BIA-68-13`** (`diverge-shared-meaning`): EN 'a person from whom the bankrupt is entitled to receive money' is broader in phrasing than FR 'une personne qui doit une somme d’argent au failli' (owes a sum of money). Shared meaning covers persons legally obligated to pay money to the bankrupt.
- **`BIA-68-13-a`** (`agree`): EN ('binds the person to pay to the estate of the bankrupt the amount fixed by the order') and FR ('elle est tenue de s’y conformer') agree.
- **`BIA-68-13-b`** (`diverge-shared-meaning`): EN specifies 'the amount of money that the estate of the bankrupt would have received had the person complied with the terms of the order', whereas FR says 'verser la somme au syndic'. Shared meaning is the more precise EN measure.
- **`BIA-68-14`** (`agree`): EN ('is deemed to be a proceeding for the benefit of the estate') and FR ('constitue... une procédure à l’avantage de l’actif de la faillite', marginal note 'Présomption') agree.
- **`BIA-68-15`** (`agree`): EN ('is enforceable against the bankrupt’s total income') and FR ('peut être recouvrée par voie d’exécution contre le revenu total du failli') agree.
- **`BIA-68-16`** (`agree`): EN and FR agree on the cessation of the bankrupt individual's s. 68 payment obligation upon filing an opposition to automatic discharge.
- **`BIA-68-16-S`** (`diverge-shared-meaning`): EN preserves the court's power to determine 'that the bankrupt is required to pay to the estate an amount that the court considers appropriate', while FR speaks of 'reconduire l’obligation pour la somme qu’il estime indiquée' (renewing/continuing the obligation). Shared meaning is that the court may continue/require payment of an amount it considers appropriate despite the cessation.

## Not Checked

- Superintendent of Bankruptcy Directive No. 11R2 (Surplus Income) and annual Superintendent standards tables
- Bankruptcy and Insolvency General Rules (C.R.C., c. 368) governing s. 68(8) mediation procedures
- Case law on s. 68 surplus income discretion, s. 68(10) court applications, and s. 68(11) related-person orders
- Provisions outside the closure: unencoded BIA sections (e.g. ss. 4, 11.1(2), 43, 49, 50.4, 57, 61, 66.11-66.4, 67, 168.1)
- Versions after the pinned Justice Canada XML date (lims:pit-date 2026-06-20, lims:current-date 2026-06-21)
