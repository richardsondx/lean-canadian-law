# Verification Run — `ita-cwb` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `ita-cwb` (Canada Workers Benefit, Income Tax Act I-3.3, ss. 122.7–122.72 and definition closure)
- **Statement hash:** none (pre-hash Stage 1 maintainer block)
- **Layer:** `second-reading` (independent blind bilingual judge (Anthropic Claude Fable 5.2 via Claude Code CLI); labeled second-reading because docs/rules-blocks.json does not explicitly name the drafter's model family for ita-cwb)
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, Claude Code CLI)
- **Date:** 2026-12-11
- **Source version:** Justice Canada laws-lois-xml snapshot 855cdfc65207a6906c414e09a77d7f93267c5356 (Income Tax Act, I-3.3, EN and FR; lims:pit-date 2026-06-18)
- **Raw verdicts:** `verifications/ita-cwb/claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 42 of 42 (32 right on all 8 fields)
- **Fields judged:** 336 (`ok`: 324, `wrong`: 3, `missing`: 0, `contestable`: 9)
- **Anchor verification:** 0 failures (all 12 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 32 agree, 9 diverge-shared-meaning, 1 diverge-escalate (all 42 of 42 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 34 | 1 | 0 | 7 |
| `actor` | 42 | 0 | 0 | 0 |
| `statement` | 40 | 1 | 0 | 1 |
| `conditions` | 41 | 1 | 0 | 0 |
| `amounts` | 42 | 0 | 0 | 0 |
| `formula` | 41 | 0 | 0 | 1 |
| `overrides` | 42 | 0 | 0 | 0 |
| `defLinks` | 42 | 0 | 0 | 0 |

## `wrong` Findings (3 fields)

- **`CWB-D-ANI` (`122.7(1)`) — `statement` (`wrong`):** The statement turns three separate exclusions into one. The text excludes (1) amounts included under 56(1)(q.1) or 56(6), (2) amounts in respect of any gain from a s. 79 disposition, and (3) amounts in respect of a 40(3.21) gain. The statement reads 'under paragraph 56(1)(q.1) or subsection 56(6) in respect of a gain ...', which limits the 56 inclusions to gains and drops the gains as exclusions of their own. FR lists the three with 'au titre d'un gain' twice, and s. 122.6 'adjusted income' sets the same three out as (i), (ii), (iii). Anchor: `"in respect of any gain from a disposition of property to which section 79 applies or in respect of a gain described in subsection 40(3.21)"`
- **`CWB-D-ANI` (`122.7(1)`) — `conditions` (`wrong`):** The second condition repeats the same misreading: '56(1)(q.1) or 56(6) in respect of a section 79 disposition gain or a 40(3.21) gain'. It should be three exclusions. Anchor: `"in respect of any gain from a disposition of property to which section 79 applies or in respect of a gain described in subsection 40(3.21)"`
- **`CWB-122.72-3b` (`122.72(3)(b)`) — `kind` (`wrong`):** Not a saving. A saving preserves a right, power or liability from another rule's effect. Paragraph (3)(b) does the reverse: it deems the subsection (1) amounts for the later months not to have been paid, to the extent they are in the consolidated payment. The 'except for the purpose of this subsection' clause is a carve-out inside that deeming and is already carried as an exception edge. The rule is a deeming rule (definition by convention). Anchor: `"is deemed, except for the purpose of this subsection, not to have been paid"`

## `missing` Findings (0 fields)

None.

## `contestable` Findings (9 fields)

- **`CWB-D-IIND` (`122.7(1)`) — `statement` (`contestable`):** The statement gives the EN 'total of more than 13 weeks' without recording that FR requires 'une période de plus de treize semaines', which can be read as one period. The divergence changes who is ineligible and should be marked in the statement. Anchor: `"pendant une période de plus de treize semaines comprise dans l’année"`
- **`CWB-122.7-2-single` (`122.7(2)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have paid, at the end of the taxation year, on account of tax payable under this Part for the taxation year"`
- **`CWB-122.7-2-family` (`122.7(2)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have paid, at the end of the taxation year, on account of tax payable under this Part for the taxation year"`
- **`CWB-122.7-3a` (`122.7(3)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have paid, at the end of the taxation year, on account of tax payable under this Part for the taxation year"`
- **`CWB-122.7-3b` (`122.7(3)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have paid, at the end of the taxation year, on account of tax payable under this Part for the taxation year"`
- **`CWB-122.7-3c` (`122.7(3)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have paid, at the end of the taxation year, on account of tax payable under this Part for the taxation year"`
- **`CWB-122.7-3c` (`122.7(3)`) — `formula` (`contestable`):** The value is right (7.5%), and both floors are present. The rate literal is written '7.5/100', a decimal over an integer, while every other rate is an integer ratio ('27/100', '15/100', '1/6') and this rule's own amounts list carries [75, 1000]. An exact-rational reader may reject it (Python's Fraction('7.5/100') raises ValueError). Write it as '75/1000' or '3/40'. Anchor: `"7.5% of the amount, if any, by which the total of the adjusted net incomes of the individual and of the eligible spouse"`
- **`CWB-122.72-1` (`122.72(1)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`CWB-122.72-3a` (`122.72(3)(a)`) — `kind` (`contestable`):** Contestable kind. The provision deems an amount to have been paid on account of tax; nobody is required to do anything, so it does not fit 'duty' (someone must do something). Under the rule-shape convention a deeming or computation provision is carried as 'definition' (deeming rules are 'usually kind definition'). Anchor: `"is deemed to have been paid by the individual on account of their tax payable under this Part for the taxation year"`

## Bilingual Escalations (`diverge-escalate`: 1)

- **`CWB-D-IIND` (`122.7(1)`):** Paragraph (b): EN 'for a total of more than 13 weeks in the taxation year' (cumulative weeks) against FR 'pendant une période de plus de treize semaines comprise dans l'année' (one period of more than 13 weeks). Two separate terms of 7 weeks each make the individual ineligible in EN but arguably not in FR. Paragraph (c) uses 'period'/'période' in both, so the EN 'total' in (b) looks deliberate. The rule encodes EN only.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 9)

- **`CWB-D-COHAB` (`122.7(1)`):** FR 122.7(1) defines 'conjoint visé' by reference to s. 122.6, but s. 122.6 FR defines 'époux ou conjoint de fait visé', not 'conjoint visé'. EN uses the same term in both sections, so the shared meaning is the s. 122.6 definition.
- **`CWB-D-ROI` (`122.7(1)`):** EN excludes returns 'filed under' 70(2), 104(23), 128(2)(e), 150(4); FR excludes those 'à produire aux termes de' the same provisions (to be filed under). Same class of returns in substance.
- **`CWB-D-DEI-1186` (`118.6(1)`):** Paragraph (c): FR 'fasse régulièrement la navette' adds 'regularly' to EN 'commuted'; paragraph (a)(i): FR omits 'as a specified educational institution'. Shared meaning is clear; the statement follows EN.
- **`CWB-D-CHILD-252` (`252(1)`):** Paragraph (e): EN 'a spouse or common-law partner of a child'; FR 'le conjoint d'un enfant du contribuable', without 'époux ou conjoint de fait' as used in paragraph (c). 'Conjoint' read generically covers both.
- **`CWB-122.7-1.2` (`122.7(1.2)`):** EN 'shall not fail to qualify as a parent ... solely because of the receipt'; FR 'demeure le père ou la mère ... même si une prestation ... est versée', without 'solely'. Same result: receipt of the amount alone does not end parent status. Same carve-out for a special allowance.
- **`CWB-122.7-3c` (`122.7(3)`):** D(c): EN 'of the individual and of the eligible spouse'; FR 'du particulier et, le cas échéant, de son conjoint admissible'. FR 'le cas échéant' is surplus because paragraph (c) only applies where there is an eligible spouse. Same 7.5% ('7,5 %') and $42,197.
- **`CWB-122.7-10a` (`122.7(10)(a)`):** FR says the child is deemed to be 'une personne admissible' of one individual, dropping 'à charge' from the defined term 'personne à charge admissible'; EN uses the defined term 'eligible dependant'. A drafting slip; the EN meaning governs.
- **`CWB-122.7-10b` (`122.7(10)(b)`):** Same FR slip as paragraph (a) ('personne admissible' for 'personne à charge admissible'); otherwise the same Minister-designation rule.
- **`CWB-122.72-3b` (`122.72(3)(b)`):** EN 'paid by the eligible individual during those subsequent months'; FR 'par le particulier'. Same person in context.

## Not Checked

- External Income Tax Act sections outside the six-section packet (ss. 118.6, 122.6, 122.7, 122.71, 122.72, 252) and Income Tax Regulations.
- Lean 4 property proofs in CaLaw/Rules/CanadaWorkersBenefitProperties.lean and boundary theorems in tests/boundary/BoundaryCWB.lean (already verified separately by the Lean kernel).
- Rules were not modified by this verification run.
