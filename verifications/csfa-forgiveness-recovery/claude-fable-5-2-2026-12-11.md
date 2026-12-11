# Verification Run — `csfa-forgiveness-recovery` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `csfa-forgiveness-recovery` (Canada Student Financial Assistance Act S-22.7, ss. 10, 10.1, 11, 11.1, 16.01, 16.02, 16.03, 2, 9.2)
- **Statement hash:** stmt-08596f14
- **Layer:** `second-reading` (independent blind bilingual judge (Anthropic Claude Fable 5.2 via Claude Code CLI); cross-contributor and cross-family check on @hanryuken's published csfa-forgiveness-recovery block)
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, Claude Code CLI)
- **Date:** 2026-12-11
- **Source version:** Justice Canada laws-lois-xml snapshot 855cdfc65207a6906c414e09a77d7f93267c5356 (Canada Student Financial Assistance Act, S-22.7, EN and FR; lims:pit-date 2026-03-26)
- **Raw verdicts:** `verifications/csfa-forgiveness-recovery/claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 41 of 41 (39 right on all 8 fields)
- **Fields judged:** 328 (`ok`: 326, `wrong`: 0, `missing`: 0, `contestable`: 2)
- **Anchor verification:** 0 failures (all 2 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 25 agree, 16 diverge-shared-meaning, 0 diverge-escalate (all 41 of 41 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 41 | 0 | 0 | 0 |
| `actor` | 41 | 0 | 0 | 0 |
| `statement` | 41 | 0 | 0 | 0 |
| `conditions` | 41 | 0 | 0 | 0 |
| `amounts` | 41 | 0 | 0 | 0 |
| `formula` | 41 | 0 | 0 | 0 |
| `overrides` | 39 | 0 | 0 | 2 |
| `defLinks` | 41 | 0 | 0 | 0 |

## `wrong` Findings (0 fields)

None.

## `missing` Findings (0 fields)

None.

## `contestable` Findings (2 fields)

- **`CSFA-10-2` (`10(2)`) — `overrides` (`contestable`):** FR 'Toutefois' frames 10(2) as a derogation from 10(1), and the rule's own statement says termination is 'not on the day of death'. An override edge to CSFA-10-1A is arguable, yet overrides is empty. Anchor: `"Toutefois, si le décès de l’emprunteur survient avant la date d’entrée en vigueur du présent paragraphe"`
- **`CSFA-10.1-2` (`10.1(2)`) — `overrides` (`contestable`):** FR 'Toutefois' frames 10.1(2) as a derogation from 10.1(1) on the termination date for earlier deaths. An override edge to CSFA-10.1-1 is arguable, yet overrides is empty. Anchor: `"Toutefois, si le décès survient avant la date d’entrée en vigueur du paragraphe (1)"`

## Bilingual Escalations (`diverge-escalate`: 0)

None.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 16)

- **`CSFA-2-MINISTER` (`2(1)`):** EN 'designated ... as the Minister for the purposes of this Act'; FR 'chargé par le gouverneur en conseil de l'application de la présente loi'. Both mean the Privy Council member the Governor in Council designates for the Act.
- **`CSFA-2-PRESCRIBED` (`2(1)`):** The definition is English-only ('Version anglaise seulement'). FR has no counterpart and uses 'réglementaires' / 'prévu par règlement' in the operative provisions, which gives the same result for s. 9.2.
- **`CSFA-2-QUALIFYING-STUDENT` (`2(1)`):** FR (c) says 'suivre, à temps plein ou partiel, les cours d'un tel établissement, pour cette période d'études'; EN says 'attend a designated educational institution as a full-time student or part-time student'. Both are cumulative ('à la fois' / 'and') and share one meaning.
- **`CSFA-2-DESIGNATED-EDUCATIONAL-INSTITUTION` (`2(1)`):** EN 'means ... and includes'; FR is a plain disjunction ('agréé conformément au paragraphe 3(1) ou au sens de la Loi fédérale sur les prêts aux étudiants'). The disjunctive encoding matches both.
- **`CSFA-9.2-1` (`9.2(1)`):** EN 'forgive an amount in respect of a student loan' / 'begins to work ... as a'; FR 'dispenser du remboursement d'une somme à l'égard de son prêt d'études' / 'commence à occuper ... l'un des postes suivants'. Same discretionary power and the same thirteen occupations.
- **`CSFA-9.2-3` (`9.2(3)`):** EN limits the purchase to 'a student loan made by the lender'; FR says 'tout prêteur' and 'rachat d'une créance correspondant à un prêt d'études' without saying that lender made it. The narrower EN reading is common to both, and the encoding follows it.
- **`CSFA-10-1B` (`10(1)`):** EN names the payee ('shall pay to the lender the amounts referred to in subparagraph 5(a)(iii)'); FR says only 'le ministre effectue le paiement visé au sous-alinéa 5a)(iii)'. The payee follows from 5(a)(iii), so the duty is the same.
- **`CSFA-10-2` (`10(2)`):** FR opens with 'Toutefois', marking (2) as an exception to (1); EN has no such connector and relies on 'such a student loan'. Both fix termination at the coming into force of the subsection for earlier deaths.
- **`CSFA-10.1-1` (`10.1(1)`):** EN 'a loan made under an agreement entered into under section 6.1'; FR 'un prêt consenti sous le régime de l'article 6.1' (no mention of the agreement). Same class of loans.
- **`CSFA-10.1-2` (`10.1(2)`):** EN keys to 'before this section comes into force'; FR keys to 'la date d'entrée en vigueur du paragraphe (1)'. Both subsections were enacted together (2005, c. 30, s. 110), so the date is the same. FR also adds 'Toutefois'.
- **`CSFA-11-A` (`11`):** EN 'by reason of the borrower's severe permanent disability, is unable to repay the student loan and will never be able to repay it'; FR 'en raison d'une invalidité grave et permanente, ne peut et ne pourra jamais rembourser son prêt'. Both terminate the lender's rights ('les droits du prêteur à l'égard de l'emprunteur'), not the borrower's obligations.
- **`CSFA-11-B` (`11`):** EN names the lender as payee; FR says 'le ministre effectue alors le paiement visé au sous-alinéa 5a)(iii)'. Same mandatory payment.
- **`CSFA-11.1` (`11.1`):** FR 'prêt consenti sous le régime de l'article 6.1' against EN 'loan made under an agreement entered into under section 6.1'. Same ministerial-satisfaction test and same termination of the borrower's obligations.
- **`CSFA-16.01` (`16.01`):** EN 'student loan ... is recoverable by the Minister' / 'not of full age'; FR 'Le ministre peut recouvrer un prêt consenti à un emprunteur mineur' ('prêt', not 'prêt d'études'; 'mineur' / 'majeur'). Loans under section 6.1 agreements are student loans, so the meaning is shared. FR confirms the power reading.
- **`CSFA-16.02` (`16.02`):** EN 'waive ... a requirement' / 'form or manner'; FR 'l'exempter de l'obligation' / 'modalités — de forme et autres —'. EN 'undue hardship' = FR 'préjudice injustifié'. Same two waivable classes.
- **`CSFA-16.03` (`16.03`):** EN is ambiguous on whether 'as a result of an error' modifies 'denied' or 'entitled'. FR puts 'en raison d'une erreur commise' first, so the error caused the denial. The statement adopts that shared reading.

## Not Checked

- External Canada Student Financial Assistance Act sections outside the encoded packet and Canada Student Financial Assistance Regulations (SOR/95-329).
- Rules were not modified by this verification run.
