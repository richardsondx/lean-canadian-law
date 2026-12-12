# Verification Run — `ita-international` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `ita-international` (Income Tax Act, I-3.3, International: Part XIII non-resident withholding (ss. 212-218.3) and foreign affiliates (ss. 90-95, 113))
- **Statement hash:** `stmt-db3056e9`
- **Layer:** `second-reading` (Anthropic Claude Fable 5.2 independent blind bilingual verification (labelled second-reading because docs/rules-blocks.json does not record the drafter's model family))
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, independent blind bilingual judge)
- **Date:** 2026-12-11
- **Source version:** laws-lois-xml 855cdfc (I-3.3 EN/FR pit-date 2026-06-18)
- **Raw verdicts:** `verifications/ita-international/anthropic-claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 32 of 32 (19 right on all 8 fields)
- **Fields judged:** 256 (`ok`: 240, `wrong`: 1, `missing`: 3, `contestable`: 12)
- **Anchor verification:** 0 failures (all 16 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 22 agree, 10 diverge-shared-meaning, 0 diverge-escalate (all 32 of 32 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 30 | 0 | 0 | 2 |
| `actor` | 31 | 0 | 0 | 1 |
| `statement` | 28 | 1 | 0 | 3 |
| `conditions` | 30 | 0 | 0 | 2 |
| `amounts` | 31 | 0 | 0 | 1 |
| `formula` | 32 | 0 | 0 | 0 |
| `overrides` | 30 | 0 | 0 | 2 |
| `defLinks` | 28 | 0 | 3 | 1 |

## `wrong` Findings (1 fields)

- **`ITA-91-4` (`91(4)`) — `statement` (`wrong`):** Both limbs turn on amounts 'deductible' under the subsection, in both languages. The statement recasts limb (a) as 'unclaimed foreign accrual tax' and limb (b) as the excess over 'prior s. 91(4) deductions'. Tax that was deductible in a previous year but not claimed is unclaimed yet falls outside limb (a), and an amount deductible but not deducted still reduces limb (b). The rule's own second condition states the test correctly ('was not deductible'), so the statement contradicts it. Anchor: `"deductible under this subsection in any of the 5 immediately preceding taxation years"`

## `missing` Findings (3 fields)

- **`ITA-212-1` (`212(1)`) — `defLinks` (`missing`):** The rule's own second condition relies on a payer 'deemed resident under Part XIII, e.g. ss. 212(13.1)/(13.2)', and both deeming rules are encoded in this block as valid link targets (ITA-212-13-1, ITA-212-13-2), yet defLinks is empty. Error pattern 17: a quantity another provision deems is used without the link. ITA-214-3 (deemed payments feeding paragraphs such as 212(1)(l) and (m)) is a further candidate. Anchor: `"be deemed to be a person resident in Canada"`
- **`ITA-212-2` (`212(2)`) — `defLinks` (`missing`):** Two in-block deeming rules produce the dividends this rule taxes and neither is linked: ITA-214-3 deems section 15 and 56(2) amounts paid 'as a dividend from a corporation resident in Canada' for Part XIII, and ITA-212.1-1-1 deems a dividend paid by the purchaser or subject corporation (its own statement says it triggers 212(2)). Error pattern 17. Anchor: `"that amount shall be deemed to have been paid to the taxpayer as a dividend from a corporation resident in Canada"`
- **`ITA-212-5` (`212(5)`) — `defLinks` (`missing`):** Condition 2 relies on a payer deemed resident under Part XIII; the deeming rules ITA-212-13-1 and ITA-212-13-2 are encoded in the block and apply 'for the purposes of this Part', but defLinks is empty. Error pattern 17. Anchor: `"the particular non-resident person is deemed to be a person resident in Canada"`

## `contestable` Findings (12 fields)

- **`ITA-212-5` (`212(5)`) — `conditions` (`contestable`):** Condition 2 reads '(or deemed resident by Part I or Part XIII)'. The text's Part I deeming is of the payment ('deemed by Part I to pay or credit'), not of residence, and that deemed-payment limb is absent from the conditions list (it appears only in the statement). Anchor: `"or is deemed by Part I to pay or credit"`
- **`ITA-212-13-1` (`212(13.1)`) — `conditions` (`contestable`):** The conditions list carries only the Part XIII scope. The triggers and extent limits of each paragraph (a partnership paying a non-resident; only 'the portion of that amount that is deductible' or deductible but for section 21; a resident paying a non-Canadian partnership) are in the statement but not in conditions, where the contract places extent limits. ITA-212-13-2 lists the equivalent items. Anchor: `"in respect of the portion of that amount that is deductible"`
- **`ITA-212-13-1` (`212(13.1)`) — `overrides` (`contestable`):** The three deeming edges are right. The exception edge names target '216(1)' and is marked encoded, but the words exclude all of section 216 from the scope of the deeming; nothing in 216(1) is overridden and 216 has other subsections. A scope limit recorded as an override of one subsection. Anchor: `"For the purposes of this Part, other than section 216"`
- **`ITA-212.1-1` (`212.1(1)`) — `kind` (`contestable`):** The two governing documents conflict. docs/rule-shape.md lists seven kinds, says an application gate 'does not exist yet' and must be carried as definition with the strain recorded in the statement; docs/error-patterns.md pattern 13 says such a provision 'must be kind applicationGate'. The text is plainly a gate and the subjectTo edge is placed as the contract requires, so the reading is right; whether the kind value is admissible depends on which document governs. Anchor: `"Subsection (1.1) applies if a non-resident person disposes of shares"`
- **`ITA-214-3` (`214(3)`) — `amounts` (`contestable`):** The statement names the 90-day timing rule, but amounts is empty, while sibling prose rules in this block (216(1), 217(2)) list their periods in amounts. Anchor: `"the day that is 90 days after the end of the taxation year"`
- **`ITA-214-3` (`214(3)`) — `overrides` (`contestable`):** The provision deems in every paragraph from (a) to (l), and only the paragraph (a) deeming has an edge. The contract says every deeming in a provision needs its own edge (pattern 15). The statement does mark paragraphs (b) to (l) as summary-only partial coverage, which is why this is contestable and not missing; the rule's provision is still the whole of 214(3). Anchor: `"that amount shall be deemed to have been paid to the individual under an income-averaging annuity contract"`
- **`ITA-215-1` (`215(1)`) — `defLinks` (`contestable`):** The duty falls on 'a person' who pays, credits or provides; encoded ITA-212-13-1 deems a partnership to be a person (and a resident) for Part XIII, which is what makes a partnership payer a withholding agent. No link is carried. The dependency is real but indirect, so contestable. Anchor: `"the partnership is deemed in respect of the amount to be a person"`
- **`ITA-215-6` (`215(6)`) — `statement` (`contestable`):** The contract asks for one operative statement per rule. This rule joins the payer's liability for the unwithheld tax (kind duty) with a separate entitlement to recover from the non-resident, which the statement itself labels '(permission)'. Nothing is misstated, but two norms of two kinds sit in one record where a suffix-lettered second rule is the contract's form. Anchor: `"and is entitled to deduct or withhold from any amount paid or credited by that person to the non-resident person or otherwise recover"`
- **`ITA-218.3-2` (`218.3(2)`) — `actor` (`contestable`):** The actor names two bearers, 'a non-resident investor ... (and its payer)'. Paragraph (b) puts the tax on the investor and paragraph (c) puts a separate withholding and remittance duty on the payer. The contract's actor is who bears the norm, and one provision yielding several rules takes suffix letters; merging the two bearers blurs who owes what. Anchor: `"the payer shall, notwithstanding any agreement or law to the contrary"`
- **`ITA-91-5` (`91(5)`) — `statement` (`contestable`):** Limb (a) subtracts the amount 'deductible' under 113(1)(b) in both languages; the statement says 'minus any para. 113(1)(b) deduction' and the formula input is named s113bDeduction. A deduction available but not taken still counts under the text. The wording is loose enough to be read either way. Anchor: `"the amount, if any, deductible in respect thereof under paragraph 113(1)(b)"`
- **`ITA-92-1` (`92(1)`) — `kind` (`contestable`):** The provision directs what is added and deducted in computing the adjusted cost base of a share. By the pilot's stated convention computation provisions are carried as definition; here it is a duty borne by the taxpayer. A duty reading is possible ('there shall be added'), but it is a computation of an amount, not conduct. Anchor: `"there shall be added in respect of that share"`
- **`ITA-95-1-RTF` (`95(1)`) — `statement` (`contestable`):** The statement gives A as 38%, B as 13% and the result as 4. None of those figures is in the provision in either language; the text points to 123(1)(a) and 123.4, which the same statement lists as named gaps. The contract says to state what the text states and name what it does not. The figures may be correct law today, but they are imported, and B varies with the corporation's general rate reduction percentage for the year. Anchor: `"A is the percentage set out in paragraph 123(1)(a)"`

## Bilingual Escalations (`diverge-escalate`: 0)

None.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 10)

- **`ITA-212-1` (`212(1)`):** EN 'as, on account or in lieu of payment of, or in satisfaction of' is rendered in FR as 'au titre ou en paiement intégral ou partiel'; the wording differs but both catch full, partial and substitute payment, and the rate, payer and payee tests match. FR 'doit payer un impôt sur le revenu de 25 %' matches the 25% charge.
- **`ITA-212-2` (`212(2)`):** EN 'as, on account or in lieu of payment of, or in satisfaction of' is rendered in FR as 'au titre ou en paiement intégral ou partiel'; the wording differs but both catch full, partial and substitute payment, and the rate, payer and payee tests match. 'deemed by Part I or Part XIV' matches 'réputée, selon les parties I ou XIV'; both list a taxable dividend other than a capital gains dividend, and a capital dividend.
- **`ITA-212-5` (`212(5)`):** EN 'as, on account or in lieu of payment of, or in satisfaction of' is rendered in FR as 'au titre ou en paiement intégral ou partiel'; the wording differs but both catch full, partial and substitute payment, and the rate, payer and payee tests match. FR restructures the sentence (the extent limit 'dans la mesure où la somme se rapporte à cette utilisation ou reproduction' comes before the list) and says 'sauf ceux utilisés uniquement pour une émission d’information produite au Canada' for the news-program exclusion; same rule.
- **`ITA-212-5-1` (`212(5.1)`):** EN taxes amounts 'for the provision in Canada of the acting services of the actor'; FR says 'des services d’acteur qu’il a fournis', where 'il' grammatically reaches the related corporation as well. Read together the services are the actor's. 'Notwithstanding any regulation made under paragraph 214(13)(c)' matches 'Malgré les dispositions réglementaires prises en application de l’alinéa 214(13)c)'; 23% in both.
- **`ITA-212.1-1-1` (`212.1(1.1)`):** EN deems the excess a dividend 'for the purposes of this Act'; FR paragraph a) says only 'est réputé être un dividende', with no scope words. An unqualified deeming in the Act operates for the Act, so the shared meaning is the English one. 'the amount, if any, by which' matches 'l’excédent éventuel'.
- **`ITA-214-3` (`214(3)`):** Paragraph (a) agrees ('est réputé avoir été versé au contribuable à titre de dividende provenant d’une société résidant au Canada'). Paragraph (f) is subdivided differently: EN (f)(i)(A) to (C) and (f)(ii); FR lists (i) to (iii) after 'au premier en date des jours ou du moment ci-après et non à un moment ultérieur'. The statement's cite 'subpara. (f)(i)(B)' is the English numbering; the 90-day rule is the same.
- **`ITA-90-1` (`90(1)`):** EN 'as, on account or in lieu of payment of, or in satisfaction of' is rendered in FR as 'au titre ou en paiement intégral ou partiel'; the wording differs but both catch full, partial and substitute payment, 'there is to be included' matches 'Est à inclure'.
- **`ITA-92-1` (`92(1)`):** FR renders the clause (D) limit as 'si la somme ainsi incluse est supérieure à celle qui l’aurait été par l’effet de l’application de la division 95(2)f.11)(ii)(D)', which omits the English 'otherwise'; the closing words 'celle qui aurait été ainsi incluse en l’absence de cette division' fix the same meaning. FR repeats the year and attribution-rule tail in both b)(i) and b)(ii), where EN prints it once after (ii).
- **`ITA-93-1` (`93(1)`):** EN paragraph (b) deems the 40(3) gain equal to 'the amount, if any, by which' (i) exceeds (ii); FR says 'être égal à l’excédent du montant visé au sous-alinéa (i) sur celui visé au sous-alinéa (ii)' with no 'éventuel'. An 'excédent' cannot be negative, so the shared meaning is the floored English reading. 'sauf pour l’application de l’alinéa 53(1)a)' matches.
- **`ITA-95-4-DEP` (`95(4)`):** EN paragraph (a) asks for 'the proportion of 100' that the person's shares are of the class; FR asks for 'le pourcentage que représente le nombre d’actions' with no mention of 100. A proportion of 100 is a percentage, so the meaning is shared; the amounts entry 100 rests on the English text alone.

## Not Checked

- Unencoded ITA cross-references and Income Tax Regulations Part LIX / para. 214(13)(c) regulations
- Bilateral income tax treaties and the Multilateral Instrument (MLI)
- Case law on de jure control, residency, and beneficial ownership
- No Lean files or rule encodings were modified by this verification run
