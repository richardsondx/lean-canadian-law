# Verification Run — `bia-surplus-income` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `bia-surplus-income` (Bankruptcy and Insolvency Act B-3, s. 68 in full and s. 2 definition)
- **Statement hash:** stmt-2b126e6f
- **Layer:** `second-reading` (independent blind bilingual judge (Anthropic Claude Fable 5.2 via Claude Code CLI); cross-contributor and cross-family check on @FileBay's published bia-surplus-income block)
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, Claude Code CLI)
- **Date:** 2026-12-11
- **Source version:** Justice Canada laws-lois-xml snapshot 855cdfc65207a6906c414e09a77d7f93267c5356 (Bankruptcy and Insolvency Act, B-3, EN and FR; lims:pit-date 2026-06-20)
- **Raw verdicts:** `verifications/bia-surplus-income/claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 28 of 28 (19 right on all 8 fields)
- **Fields judged:** 224 (`ok`: 214, `wrong`: 2, `missing`: 0, `contestable`: 8)
- **Anchor verification:** 0 failures (all 10 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 7 agree, 16 diverge-shared-meaning, 5 diverge-escalate (all 28 of 28 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 27 | 0 | 0 | 1 |
| `actor` | 27 | 0 | 0 | 1 |
| `statement` | 26 | 1 | 0 | 1 |
| `conditions` | 23 | 1 | 0 | 4 |
| `amounts` | 28 | 0 | 0 | 0 |
| `formula` | 28 | 0 | 0 | 0 |
| `overrides` | 27 | 0 | 0 | 1 |
| `defLinks` | 28 | 0 | 0 | 0 |

## `wrong` Findings (2 fields)

- **`BIA-68-11` (`68(11)`) — `statement` (`wrong`):** The statement hedges that the text 'does not settle' whether the related-person condition governs branch (a) (employment) as well as branch (b). The equally authoritative FR resolves it unambiguously with a plural antecedent ('si ces personnes sont liées au failli') covering both branches. Anchor: `"pour les services rendus par le failli à un employeur ou à titre de paiement ou de commission pour services rendus à un tiers si ces personnes sont liées au failli"`
- **`BIA-68-11` (`68(11)`) — `conditions` (`wrong`):** Repeats the hedge that the statute does not settle whether relatedness governs branch (a), when FR s. 68(11) explicitly applies relatedness to both ('si ces personnes sont liées au failli'). Anchor: `"si ces personnes sont liées au failli"`

## `missing` Findings (0 fields)

None.

## `contestable` Findings (8 fields)

- **`BIA-68-3` (`68(3)`) — `conditions` (`contestable`):** Encodes EN 'having regard to the applicable standards' and exhaustive 'whenever' without recording FR 'conformément aux normes applicables' (conformity) and illustrative 'notamment'. Anchor: `"conformément aux normes applicables et compte tenu des charges familiales et de la situation personnelle du failli"`
- **`BIA-68-4-a-i` (`68(4)(a)(i)`) — `conditions` (`contestable`):** Encodes EN 'having regard to the applicable standards' without recording FR 'conformément aux normes applicables' (mandatory conformity). Anchor: `"il fixe, conformément aux normes applicables, la somme"`
- **`BIA-68-5.1` (`68(5.1)`) — `conditions` (`contestable`):** Encodes EN 'having regard to the applicable standards' without recording FR 'conformément aux normes applicables'. Anchor: `"le syndic peut, conformément aux normes applicables, fixer à un autre montant la somme"`
- **`BIA-68-8` (`68(8)`) — `actor` (`contestable`):** Assigns actor 'the parties to a mediation under s. 68', whereas neither EN ('A mediation shall be in accordance with prescribed procedures') nor FR ('La procédure de médiation est fixée par les Règles générales') names an addressee. Anchor: `"A mediation shall be in accordance with prescribed procedures."`
- **`BIA-68-10` (`68(10)`) — `conditions` (`contestable`):** Inverted EN/FR deference: EN requires 'in accordance with the applicable standards' while FR requires only 'compte tenu des normes fixées par le surintendant'. Encodes EN only. Anchor: `"compte tenu des normes fixées par le surintendant et des charges familiales et de la situation personnelle du failli"`
- **`BIA-68-13-b` (`68(13)(b)`) — `statement` (`contestable`):** Encodes the EN quantum ('the amount of money that the estate of the bankrupt would have received had the person complied with the terms of the order') without recording the looser FR ('lui ordonner de verser la somme au syndic'). Anchor: `"le tribunal peut, sur demande du syndic, lui ordonner de verser la somme au syndic"`
- **`BIA-68-15` (`68(15)`) — `kind` (`contestable`):** Classified as 'definition' although s. 68(15) states an enforcement rule ('is enforceable against the bankrupt’s total income' / 'peut être recouvrée par voie d’exécution contre le revenu total du failli'); acceptable only as a schema fallback. Anchor: `"a requirement that a bankrupt pay an amount to the estate is enforceable against the bankrupt’s total income"`
- **`BIA-68-16-S` (`68(16)`) — `overrides` (`contestable`):** The saving edge points to a free-text target (targetEncoded = false) rather than targeting the encoded cessation limb BIA-68-16 ('68(16)'). Anchor: `"but nothing in this subsection precludes the court from determining"`

## Bilingual Escalations (`diverge-escalate`: 5)

- **`BIA-68-3` (`68(3)`):** Quote covers only the first sentence; the two re-determination triggers encoded in the statement and conditions are not quoted. EN 'having regard to the applicable standards' vs FR 'conformément aux normes applicables'. EN 'must also be made' vs FR 'notamment'. EN 'personal and family situation' vs FR 'charges familiales et ... situation personnelle'.
- **`BIA-68-4-a-i` (`68(4)(a)(i)`):** EN 'fix, having regard to the applicable standards' vs FR 'il fixe, conformément aux normes applicables'. The rule encodes the EN wording only. FR 68(4) is one unparagraphed sentence, so the (a)(i) pinpoint exists only in EN.
- **`BIA-68-5.1` (`68(5.1)`):** EN 'may fix, having regard to the applicable standards' vs FR 'peut, conformément aux normes applicables, fixer'. Same divergence as 68(3) and 68(4).
- **`BIA-68-10` (`68(10)`):** EN 'in accordance with the applicable standards, and having regard to the personal and family situation' vs FR 'compte tenu des normes fixées par le surintendant et des charges familiales et de la situation personnelle', the reverse of the 68(3) pattern. FR also says 'le montant du revenu', and its paragraph (c) is 'a omis d’effectuer ses paiements' against EN 'failed to comply with the requirement to pay as determined under this section'. The rule encodes EN only.
- **`BIA-68-13-b` (`68(13)(b)`):** EN fixes the quantum as 'the amount of money that the estate of the bankrupt would have received had the person complied'. FR says only 'lui ordonner de verser la somme au syndic', where 'la somme' most naturally refers back to 'une somme d’argent' owed to the bankrupt. The rule encodes the EN quantum.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 16)

- **`BIA-68-2-SI` (`68(2)`):** Statement has a grammar slip ('The standards are set ... and is not encoded'); the legal content is correct. EN 'portion' / 'established under subsection (1)' vs FR 'montant' / 'mentionnées au paragraphe (1)'. The excess(totalIncome, standardAmount) formula matches both versions.
- **`BIA-68-2-TI` (`68(2)`):** Quote stops at 'the date of the bankrupt’s discharge'; it omits the 'including' list and all of paragraph (b), the windfall exclusion that the statement and conditions encode. EN is an 'includes' definition; FR is a closed definition ('revenus de toute nature ou source'). FR frames the exclusion as 'sommes inattendues ... notamment par donation, legs ou succession'.
- **`BIA-68-4-a-ii` (`68(4)(a)(ii)`):** EN requires informing 'of the amount fixed under subparagraph (i)'; FR requires notice 'de sa conclusion' in every case and does not expressly tie the notice to the amount (FR 68(7) presupposes notice 'qu’un montant a été fixé').
- **`BIA-68-4-a-iii` (`68(4)(a)(iii)`):** EN 'reasonable measures' vs FR 'les mesures indiquées' (appropriate measures).
- **`BIA-68-5` (`68(5)`):** EN 'substantially not in accordance with the applicable standards' vs FR 'diffère sensiblement de celui qu’entraînerait l’application des normes visées au paragraphe (1)'. Same test, different framing.
- **`BIA-68-5.1-b` (`68(5.1)(b)`):** EN 'reasonable measures' vs FR 'les mesures indiquées'.
- **`BIA-68-6` (`68(6)`):** EN 'subsection (4) or (5.1)' vs FR 'des paragraphes (4) et (5.1)'. EN 'a request that the matter be determined by mediation' vs FR 'une demande de médiation'.
- **`BIA-68-8` (`68(8)`):** Neither version names an addressee: EN 'A mediation shall be in accordance with prescribed procedures', FR 'La procédure de médiation est fixée par les Règles générales'. The actor 'the parties to a mediation under s. 68' is supplied by the encoder. FR names the General Rules where EN says 'prescribed'.
- **`BIA-68-9` (`68(9)`):** EN 'Documents contained in a file on the mediation of a matter under this section' vs FR 'Les documents constituant le dossier de médiation'.
- **`BIA-68-11` (`68(11)`):** The rule leaves open whether the related-person condition governs branch (a). FR settles it with a plural: 'pour les services rendus par le failli à un employeur ou ... à un tiers si ces personnes sont liées au failli'. The condition applies to both branches. Quote covers only the order-making limb. FR 'n’ont bénéficié qu’au failli' is slightly narrower than EN 'performed for the benefit of the bankrupt'.
- **`BIA-68-12` (`68(12)`):** EN 'at any time' has no FR counterpart ('le tribunal peut modifier l’ordonnance'). The condition 'At any time' rests on EN alone.
- **`BIA-68-13` (`68(13)`):** The actor is inferred from a passive construction in both versions; that is acceptable. EN 'a person from whom the bankrupt is entitled to receive money' vs FR 'une personne qui doit une somme d’argent au failli'.
- **`BIA-68-13-a` (`68(13)(a)`):** EN 'binds the person to pay to the estate of the bankrupt the amount fixed by the order' vs FR 'elle est tenue de s’y conformer'. FR does not restate the payee or the amount.
- **`BIA-68-14` (`68(14)`):** EN 'is deemed to be' vs FR 'constitue'. The effect for section 38 is the same.
- **`BIA-68-15` (`68(15)`):** This is an enforcement rule, not a definition: EN 'is enforceable against the bankrupt’s total income', FR 'peut être recouvrée par voie d’exécution contre le revenu total du failli'. 'definition' is acceptable only if the schema has no closer kind.
- **`BIA-68-16-S` (`68(16)`):** The override edge points at the preserved power as a free-text target (targetEncoded false). The saving qualifies the cessation in BIA-68-16, which is encoded, so the edge should point there. EN 'determining that the bankrupt is required to pay ... an amount that the court considers appropriate' vs FR 'reconduire l’obligation pour la somme qu’il estime indiquée' (renew the obligation).

## Not Checked

- External Bankruptcy and Insolvency Act sections outside ss. 2 and 68, and BIA General Rules / Superintendent Directives.
- Lean 4 property proofs and boundary theorems (verified separately by the Lean kernel).
- Rules were not modified by this verification run.
