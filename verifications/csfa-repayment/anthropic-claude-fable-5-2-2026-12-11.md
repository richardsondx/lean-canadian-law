# Verification Run — `csfa-repayment` (Anthropic Claude Fable 5.2, Cross-Family Bilingual, 2026-12-11)

- **Block:** `csfa-repayment` (Canada Student Financial Assistance Act, S-22.7, ss. 7-9.4, 20.1 & s. 2 definitions)
- **Statement hash:** `stmt-76d3d9af`
- **Layer:** `cross-family-judge` (Anthropic Claude Fable 5.2 judging xAI Grok 4.7 drafter and Google Gemini 4 Neon second reader (both recorded in docs/rules-blocks.json))
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, independent blind bilingual judge)
- **Date:** 2026-12-11
- **Source version:** laws-lois-xml 855cdfc (S-22.7 EN/FR pit-date 2026-03-26)
- **Raw verdicts:** `verifications/csfa-repayment/anthropic-claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 39 of 39 (30 right on all 8 fields)
- **Fields judged:** 312 (`ok`: 300, `wrong`: 0, `missing`: 0, `contestable`: 12)
- **Anchor verification:** 0 failures (all 12 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 28 agree, 11 diverge-shared-meaning, 0 diverge-escalate (all 39 of 39 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 37 | 0 | 0 | 2 |
| `actor` | 39 | 0 | 0 | 0 |
| `statement` | 37 | 0 | 0 | 2 |
| `conditions` | 34 | 0 | 0 | 5 |
| `amounts` | 39 | 0 | 0 | 0 |
| `formula` | 39 | 0 | 0 | 0 |
| `overrides` | 36 | 0 | 0 | 3 |
| `defLinks` | 39 | 0 | 0 | 0 |

## `wrong` Findings (0 fields)

None.

## `missing` Findings (0 fields)

None.

## `contestable` Findings (12 fields)

- **`CSFA-D-FT-STUDENT` (`2(2)`) — `statement` (`contestable`):** The statement says the term is "Used by subsections 7(2), 8(1) and 20.1(1)". It is also used in 8(2) and 20.1(2) ("whether a part-time or full-time student"), and the block's own 8(2) and 20.1(2) rules link this definition. The usage list is incomplete and inconsistent with those links. Low severity: the operative assigning words are right. Anchor: `"in which the borrower ceases to be a student, whether a part-time or full-time student"`
- **`CSFA-2-3` (`2(3)`) — `overrides` (`contestable`):** For earlier loan years this subsection displaces the meanings fixed by 2(1) and 2(2), including the encoded Minister, lender, prescribed and 2(2) definitions. Error pattern 18 asks for an edge where one provision displaces another. The text has no "despite" or "subject to" words to quote, and the cross-reference convention says nothing is overridden by a definition by reference, so an empty list is defensible; but the displacement of in-slice definitions is real and is recorded nowhere as an edge. Anchor: `"have, when used in respect of a loan year before the loan year in which this section comes into force, the meanings assigned to them by the Canada Student Loans Act"`
- **`CSFA-7-1.1` (`7(1.1)`) — `kind` (`contestable`):** The rule carries kind "saving". docs/rule-shape.md lists seven kinds and says the saving kind does not exist yet: until a proposal adds it, a saving is carried under an existing kind with an exception edge and a saving note. The edge is present and correctly formed, but the kind value is outside the stated contract. If a proposal has since added the kind, this is fine; that cannot be confirmed from the contract as given. Anchor: `"For greater certainty, nothing in this section relieves a borrower from liability"`
- **`CSFA-7-1.1` (`7(1.1)`) — `conditions` (`contestable`):** The third condition ("the borrower is the person who would otherwise be treated as relieved by section 7") is not in the text of either version. The provision attaches two conditions only: the interest accrued before April 1, 2023, and it accrued on a student loan. Anchor: `"nothing in this section relieves a borrower from liability for interest that accrued before April 1, 2023 on a student loan"`
- **`CSFA-7-1.1` (`7(1.1)`) — `overrides` (`contestable`):** The exception edge with its saving note follows the saving convention (target is the thing preserved). The forGreaterCertainty edge, though, clarifies "this section", whose operative rule 7(1) is encoded in the slice; its target is given as the subject matter instead, so no edge in the block resolves to 7(1) and the 7(1) / 7(1.1) interaction cannot be proved as an encoded edge. Anchor: `"nothing in this section relieves"`
- **`CSFA-8-1` (`8(1)`) — `conditions` (`contestable`):** The condition "the day is not later than the last day of the seventh month" makes the last day itself part of the deferral. EN "until the last day" and FR "peut être différé jusqu'au dernier jour" more naturally make that day the day payment falls due, so the relief ends when that day arrives. Compare 7(2), which uses "ending on" for an inclusive period. The boundary day is at least open, and the encoding picks the inclusive reading without saying so. Anchor: `"is required to be paid by the borrower until the last day of the seventh month after the month in which the borrower ceases to be a full-time student"`
- **`CSFA-8-2` (`8(2)`) — `conditions` (`contestable`):** The condition "the day is not later than the last day of the seventh month" makes the last day itself part of the deferral. EN "until the last day" and FR "peut être différé jusqu'au dernier jour" more naturally make that day the day payment falls due, so the relief ends when that day arrives. Compare 7(2), which uses "ending on" for an inclusive period. The boundary day is at least open, and the encoding picks the inclusive reading without saying so. Anchor: `"is required to be paid by the borrower until the last day of the seventh month after the month in which the borrower ceases to be a student"`
- **`CSFA-9-1` (`9(1)`) — `statement` (`contestable`):** The statement says "The marginal note says reservists and the operative text does not". The marginal note of 9(1) is "Agreement to pay interest" (FR "Accords"). The reservist wording is the EN marginal note of 9(2); the FR notes never mention reservists. The remark is attached to the wrong subsection. The operative content of the statement is right. Anchor: `"Payment on behalf of reservist"`
- **`CSFA-9-2` (`9(2)`) — `conditions` (`contestable`):** The second condition ("the interest is interest the Minister may pay on behalf of those borrowers") is circular: it restates the power as its own condition. What "those borrowers" imports from 9(1) is that the borrowers are referred to in a regulation made under paragraph 15(1)(k.2), and that limit appears nowhere in this rule's conditions. Anchor: `"the Minister may pay the interest on behalf of those borrowers"`
- **`CSFA-9.1` (`9.1`) — `conditions` (`contestable`):** The third condition says the text "does not name who makes the request". That is true of the EN passive only. The FR gives the Minister a right of access on request, which reads as the Minister's own request. Under the shared-meaning rule the requester is the Minister, so the stated uncertainty is overstated. Anchor: `"le ministre a droit, sur demande, d’avoir accès aux renseignements personnels"`
- **`CSFA-9.2-2` (`9.2(2)`) — `kind` (`contestable`):** Two problems. First, docs/rule-shape.md says the application-gate kind does not exist yet and a gate is carried as definition with the strain recorded (docs/error-patterns.md entry 13 names applicationGate as a kind, so the two documents disagree). Second, this is doubtful as a gate at all: a gate fixes when another rule applies, and 9.2(2) leaves the reach of 9.2(1) untouched. It fixes the day on which a forgiveness already granted takes effect, which is closer to an effect or timing provision carried as definition. Anchor: `"The forgiveness takes effect on the prescribed day."`
- **`CSFA-9.2-2` (`9.2(2)`) — `overrides` (`contestable`):** If the rule is kept as a gate, the gate convention requires a subjectTo edge on the gate provision pointing at the gated rule, 9.2(1), which is encoded. The list is empty. The text has no override words to quote, which is a further sign that the provision is not a gate. Either the kind or the empty list has to give. Anchor: `"The forgiveness takes effect on the prescribed day."`

## Bilingual Escalations (`diverge-escalate`: 0)

None.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 11)

- **`CSFA-D-PRESCRIBED` (`2(1)`):** The definition exists in the English version only (the EN text itself says "Version anglaise seulement"); the FR article 2(1) has no entry. FR reaches the same result provision by provision with "réglementaires", "prévu par règlement" and "visé par les règlements". No conflict in meaning. The statement does not say the definition is English-only; that would be worth recording but the rule is faithful to the EN text.
- **`CSFA-7-1` (`7(1)`):** EN "no interest is payable by a borrower"; FR "ne portent pas intérêt pour l'emprunteur" (the loans bear no interest for the borrower). EN speaks to payability, FR to accrual. The shared meaning is that no interest runs against the borrower for the stated time. The EN marginal note "No accrual of interest" and 7(1.1) confirm the accrual reading. Date identical: April 1, 2023 / 1er avril 2023.
- **`CSFA-8-1` (`8(1)`):** EN "no amount ... is required to be paid by the borrower until"; FR "le paiement ... peut être différé jusqu'au" (payment may be deferred until). EN removes the requirement, FR permits deferral. Shared meaning: the borrower need not pay before the stated day. Both limit 8(1) to loans under paragraph 15(1)(j) made to a full-time student; seventh month in both.
- **`CSFA-8-2` (`8(2)`):** EN "no amount ... is required to be paid by the borrower until"; FR "le paiement ... peut être différé jusqu'au" (payment may be deferred until). EN removes the requirement, FR permits deferral. Shared meaning: the borrower need not pay before the stated day. Neither version limits 8(2) to loans under paragraph 15(1)(j); seventh month in both.
- **`CSFA-9.1` (`9.1`):** EN states a duty in the passive ("shall, on request, be made available to the Minister"); FR states the Minister's right ("le ministre a droit, sur demande, d'avoir accès"). Right and duty are correlative, so the shared meaning is a duty on the institution to give access on request. FR ties the request to the Minister's entitlement, which the EN passive leaves unstated.
- **`CSFA-9.2-3` (`9.2(3)`):** EN "the purchase of a student loan made by the lender"; FR "le rachat d'une créance correspondant à un prêt d'études" (the purchase of a debt corresponding to a student loan), with no words limiting it to loans that lender made. The shared meaning is the narrower EN one, which the encoding follows.
- **`CSFA-9.3-A` (`9.3(a)`):** EN "no interest is payable by a borrower"; FR "ne portent pas intérêt pour l'emprunteur" (the loans bear no interest for the borrower). EN speaks to payability, FR to accrual. The shared meaning is that no interest runs against the borrower for the stated time. Period identical: March 30, 2020 to September 30, 2020; both limited to loans under paragraph 15(1)(j).
- **`CSFA-9.3-B` (`9.3(b)`):** EN "no amount on account of principal and interest ... is required to be paid by the borrower"; FR "le paiement du principal et des intérêts ... peut être différé". EN removes the requirement for the period, FR permits deferral. Shared meaning: no payment need be made during March 30 to September 30, 2020.
- **`CSFA-9.4` (`9.4`):** EN "no interest is payable by a borrower"; FR "ne portent pas intérêt pour l'emprunteur" (the loans bear no interest for the borrower). EN speaks to payability, FR to accrual. The shared meaning is that no interest runs against the borrower for the stated time. Period identical: April 1, 2021 to March 31, 2023, which runs up to the day before 7(1) starts.
- **`CSFA-20.1-1` (`20.1(1)`):** EN "no interest is payable by them"; FR "ne porte pas intérêt pour lui". Same payable / accrual drafting difference as section 7, same shared meaning. Same look-back ("dans les six mois précédant la date d'entrée en vigueur de l'article 325"), same reference to the paragraph "as it read on November 1, 2019" / "dans sa version au 1er novembre 2019", same period running from the coming-into-force day to the last day of the sixth month.
- **`CSFA-20.1-2` (`20.1(2)`):** EN "no interest is payable by them"; FR "ne porte pas intérêt pour lui". Same payable / accrual drafting difference as section 7, same shared meaning. Same look-back ("dans les six mois précédant la date d'entrée en vigueur de l'article 325"), same reference to the paragraph "as it read on November 1, 2019" / "dans sa version au 1er novembre 2019", same period running from the coming-into-force day to the last day of the sixth month.

## Not Checked

- Canada Student Financial Assistance Regulations (SOR/95-329) — named gap in the block; only the parent Act (S-22.7) XML was checked
- External cross-referenced provisions outside the csfa-repayment slice (e.g., s. 15(1)(k.2), s. 9.2 in csfa-forgiveness-recovery, and pre-2000 loan-year enactments)
- Case law and administrative guidance on Canada Student Loans / Repayment Assistance Plan
- No Lean files or rule encodings were modified by this verification run
