# Independent Blind Bilingual Verification — `ita-registered-plans`

- **Block:** `ita-registered-plans` (Income Tax Act, `I-3.3`: RRSP, RRIF, TFSA, FHSA, RESP, Part X, Part X.1, Part XI.01)
- **Statement hash:** `stmt-c7efa553`
- **Date:** 2026-12-10
- **Reviewer:** Lawyer agent, five independent blind bilingual (EN/FR) sittings (80 rules each, 400 rules total), Google Gemini (contributed run, `djennings016`). Filed as `second-reading` because `docs/rules-blocks.json` does not record the drafter's model family (if not drafted by Google Gemini, qualifies as `cross-family-judge`).
- **Source version:** Income Tax Act (`I-3.3`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2026-06-18`, `current-date 2026-10-29`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `400 / 400` (`322` ok on all 8 fields)
- **Fields judged:** `3200 / 3200` (`3120 ok`, `3 wrong`, `71 missing`, `6 contestable`; `0` anchor failures)
- **By field:**
  - `kind`: 400 ok, 0 wrong, 0 missing, 0 contestable
  - `actor`: 400 ok, 0 wrong, 0 missing, 0 contestable
  - `statement`: 399 ok, 0 wrong, 0 missing, 1 contestable
  - `conditions`: 399 ok, 0 wrong, 0 missing, 1 contestable
  - `amounts`: 400 ok, 0 wrong, 0 missing, 0 contestable
  - `formula`: 400 ok, 0 wrong, 0 missing, 0 contestable
  - `overrides`: 395 ok, 0 wrong, 1 missing, 4 contestable
  - `defLinks`: 327 ok, 3 wrong, 70 missing, 0 contestable
- **Bilingual pass (*R. v. Daoust*):** `386 agree`, `14 diverge-escalate`.

## Layer 0–2 Mechanical Checks
- `tools/rules_ita-registered-plans.py`: `400 rules (240 definitions), 211 override edges (57 resolved inside the block, 154 marked unencoded), 10 combination theorems; all quote, override-words and section checks pass`.
- `tools/comparators.py` (EN/FR): `60 formula rules, 14 unaccounted items` (reproduces the 14 floor/shared-text/judgement flags previously adjudicated in `docs/rules-blocks.json`).
- `lake build CaLaw` & `lake env lean CaLaw/Rules/RegisteredPlans.lean`: clean.

## Anchored Findings (80 total: 3 wrong, 71 missing, 6 contestable)

1. **`ITA-146-1-ANN` (`defLinks`: `missing`)** — The definition of 'annuitant' uses the s. 146(1) defined terms 'benefit' ('benefits') and 'retirement income', neither of which is linked in defLinks (missing ITA-146-1-BEN and ITA-146-1-RI; Error Pattern #17).
   - Anchor (EN): `"to receive benefits to be paid out of or under the plan, the individual referred to in paragraph (a) or (b) of the definition retirement savings plan in this subsection for whom, under a retirement savings plan, a retirement income is to be provided"`
2. **`ITA-146-1-BEN` (`defLinks`: `missing`)** — Paragraph (b) of the definition of 'benefit' uses the s. 146(1) defined term 'premium', which is omitted from defLinks (missing ITA-146-1-PREM; Error Pattern #17).
   - Anchor (EN): `"as a premium under the plan"`
3. **`ITA-146-1-NQI` (`defLinks`: `missing`)** — Defines 'non-qualified investment' solely by cross-reference to subsection 207.01(1), which is encoded in this slice (referenced as ITA-207.01-1-NQI in ITA-146-8.93), but defLinks is empty (missing ITA-207.01-1-NQI; Error Pattern #17).
   - Anchor (EN): `"non-qualified investment has the same meaning as in subsection 207.01(1)"`
4. **`ITA-146-1-PREM` (`defLinks`: `missing`)** — Paragraph (a) of the definition of 'premium' uses the s. 146(1) defined term 'retirement income', which is omitted from defLinks (missing ITA-146-1-RI; Error Pattern #17).
   - Anchor (EN): `"as consideration for any contract referred to in paragraph (a) of the definition retirement savings plan to pay a retirement income"`
5. **`ITA-146-1-QI` (`defLinks`: `missing`)** — Clause (c.2)(vi)(B) uses the s. 146(1) defined term 'retirement savings plan', which is omitted from defLinks (missing ITA-146-1-RSP; Error Pattern #17).
   - Anchor (EN): `"if the contract were an annuity under a retirement savings plan"`
6. **`ITA-146-1-SCP` (`defLinks`: `missing`)** — Subparagraph (a)(ii) and paragraph (b) use the defined term 'registered retirement income fund' (encoded in this slice as ITA-146.3-1-RRIF), which is omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"a registered retirement income fund that has received a payment out of or a transfer from a spousal or common-law partner plan in relation to the taxpayer"`
7. **`ITA-146-1-TPA` (`defLinks`: `missing`)** — Uses the s. 146(1) defined terms 'registered retirement savings plan' and 'annuitant', both omitted from defLinks (missing ITA-146-1-RRSP and ITA-146-1-ANN; Error Pattern #17).
   - Anchor (EN): `"required to be included in computing the income of any person (other than the annuitant)"`
8. **`ITA-146-2` (`defLinks`: `missing`)** — Paragraphs (a), (b), and (b.3) use the s. 146(1) defined terms 'benefit' and 'premium', both omitted from defLinks (missing ITA-146-1-BEN and ITA-146-1-PREM; Error Pattern #17).
   - Anchor (EN): `"the plan does not provide for the payment of any benefit before maturity"`
9. **`ITA-146-3` (`defLinks`: `missing`)** — Paragraph (a) uses the s. 146(1) defined terms 'benefit' and 'maturity', both omitted from defLinks (missing ITA-146-1-BEN and ITA-146-1-MAT; Error Pattern #17).
   - Anchor (EN): `"provides for the payment of a benefit after maturity by way of dividend"`
10. **`ITA-146-5.1` (`defLinks`: `wrong`)** — Surplus definition link (Error Pattern #19): ITA-146-1-SCP ('spousal or common-law partner plan') is linked, but the enacted text of s. 146(5.1) never uses that defined term.
   - Anchor (EN): `"under a registered retirement savings plan under which the taxpayer’s spouse or common-law partner"`
11. **`ITA-146-5.201` (`defLinks`: `missing`)** — Uses the s. 146(1) defined term 'premium', which is omitted from defLinks (missing ITA-146-1-PREM; Error Pattern #17).
   - Anchor (EN): `"a premium paid by a taxpayer before 2013 is deemed to have been paid"`
12. **`ITA-146-5.21` (`defLinks`: `missing`)** — Uses the s. 146(1) defined terms 'premium' and 'registered retirement savings plan', both omitted from defLinks (missing ITA-146-1-PREM and ITA-146-1-RRSP; Error Pattern #17).
   - Anchor (EN): `"in respect of premiums paid to registered retirement savings plans"`
13. **`ITA-146-8.2` (`defLinks`: `missing`)** — Paragraph (b) uses the defined term 'registered retirement income fund' (ITA-146.3-1-RRIF), omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"received a payment from a registered retirement savings plan or a registered retirement income fund"`
14. **`ITA-146-8.21` (`defLinks`: `missing`)** — Uses the defined term 'registered retirement income fund' (ITA-146.3-1-RRIF), omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"received a payment from a registered retirement savings plan or a registered retirement income fund"`
15. **`ITA-146-8.7` (`defLinks`: `missing`)** — Paragraph (d) uses the defined term 'registered retirement income fund' (ITA-146.3-1-RRIF), omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"in full or partial commutation of a registered retirement income fund or a registered retirement savings plan"`
16. **`ITA-146-16` (`defLinks`: `missing`)** — Paragraph (a.2) uses the s. 146(1) defined term 'benefit' (ITA-146-1-BEN), omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"received by the transferor as a benefit out of or under the registered retirement savings plan"`
17. **`ITA-146-21.2` (`defLinks`: `missing`)** — Explicitly references 'the definition excluded premium in subsection 146.01(1)' and 'subsection 146.02(1)' (ITA-146.01-1-EP, ITA-146.02-1-EP), both omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"paragraph (b) of the definition excluded premium in subsection 146.01(1), paragraph (c) of the definition excluded premium in subsection 146.02(1)"`
18. **`ITA-146.01-1-EP` (`defLinks`: `missing`)** — Paragraph (b) uses 'FHSA' (ITA-146.6-1-FHSA) and 'registered retirement income fund' (ITA-146.3-1-RRIF), both omitted from defLinks (Error Pattern #17).
   - Anchor (EN): `"was an amount transferred directly from a FHSA, registered retirement savings plan, registered pension plan, registered retirement income fund or deferred profit sharing plan"`
19. **`ITA-146.01-1-EXW` (`defLinks`: `wrong`)** — Surplus definition link (Error Pattern #19): ITA-146-1-BEN ('benefit') is linked, but 'benefit' ('prestation') does not appear anywhere in the definition of 'excluded withdrawal' in s. 146.01(1).
   - Anchor (EN): `"excluded withdrawal of an individual means (a) an eligible amount received by the individual,"`
20. **`ITA-146.01-1-REA` (`defLinks`: `missing`)** — Paragraphs (e) and (f) rely on 'owner-occupied home' (defined by deeming in 146.01(2)(a.1), ITA-146.01-2-A.1), omitted from defLinks.
   - Anchor (EN): `"the individual did not have an owner-occupied home in the period"`
21. **`ITA-146.01-2.1-A` (`defLinks`: `missing`)** — Clause (a)(iii)(A) uses 'qualifying home' (ITA-146.01-1-QH), omitted from defLinks.
   - Anchor (EN): `"the home is not the qualifying home referred to in that definition"`
22. **`ITA-146.01-2.1-B` (`defLinks`: `missing`)** — Paragraph (b) deems the individual to have acquired a 'qualifying home' (ITA-146.01-1-QH), omitted from defLinks.
   - Anchor (EN): `"is deemed for the purposes of paragraphs (c) and (d) of that definition to have acquired a qualifying home on the date"`
23. **`ITA-146.02-1-EP` (`defLinks`: `missing`)** — Paragraph (c) of 'excluded premium' uses 'registered retirement savings plan' (ITA-146-1-RRSP), omitted from defLinks.
   - Anchor (EN): `"was an amount transferred directly from a FHSA, registered retirement savings plan, registered pension plan, registered retirement income fund or deferred profit sharing plan"`
24. **`ITA-146.1-1-QI` (`defLinks`: `missing`)** — Uses 'trust' (defined for s. 146.1 in ITA-146.1-1-TRU), omitted from defLinks.
   - Anchor (EN): `"qualified investment for a trust governed by a registered education savings plan means"`
25. **`ITA-146.1-2` (`defLinks`: `missing`)** — Paragraph (2)(n) uses 'revocable' (defined for paras. (2)(n) and (12.1)(d) in ITA-146.1-2.1), omitted from defLinks.
   - Anchor (EN): `"the Minister has no reasonable basis to believe that the plan will become revocable"`
26. **`ITA-146.1-5` (`defLinks`: `missing`)** — Applies to 'a trust that is governed by a RESP' using 'trust' (ITA-146.1-1-TRU), omitted from defLinks.
   - Anchor (EN): `"No tax is payable under this Part by a trust that is governed by a RESP on its taxable income for a taxation year"`
27. **`ITA-146.1-6.1-B` (`defLinks`: `missing`)** — Chapeau of s. 146.1(6.1) refers to 'a trust governed by a registered education savings plan' (ITA-146.1-1-TRU), omitted from defLinks.
   - Anchor (EN): `"Where property irrevocably held by a trust governed by a registered education savings plan"`
28. **`ITA-146.1-6.1-C` (`defLinks`: `missing`)** — Chapeau of s. 146.1(6.1) refers to 'a trust governed by a registered education savings plan' (ITA-146.1-1-TRU), omitted from defLinks.
   - Anchor (EN): `"Where property irrevocably held by a trust governed by a registered education savings plan"`
29. **`ITA-146.1-12.1` (`defLinks`: `missing`)** — Paragraph (d) relies on 'revocable' (ITA-146.1-2.1) and para. (c) uses 'contributions' (ITA-146.1-1-CON); neither is linked in defLinks (Pattern 17).
   - Anchor (EN): `"a day on which a registered education savings plan is revocable"`
30. **`ITA-146.3-1-ANN` (`defLinks`: `missing`)** — Uses defined term 'carrier' (ITA-146.3-1-CAR), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"the first individual to whom the carrier has undertaken to make payments described in the definition retirement income fund"`
31. **`ITA-146.3-1-DB` (`statement`: `contestable`)** — Statement asserts that para. (b) uses 'refunds of premiums' with 'no such direction' to s. 146(1); while EN says 'in this paragraph', FR expressly applies the 146(1) meaning to the entire definition ('à la présente définition').
   - Anchor (FR): `"(cette expression s’entendant, à la présente définition, au sens du paragraphe 146(1))"`
32. **`ITA-146.3-1-DB` (`defLinks`: `missing`)** — Uses defined terms 'annuitant' (ITA-146.3-1-ANN) and 'registered retirement savings plan' (ITA-146-1-RRSP), both omitted from defLinks (Pattern 17).
   - Anchor (EN): `"after the death of the last annuitant thereunder to the legal representative of that annuitant"`
33. **`ITA-146.3-1-MIN` (`defLinks`: `missing`)** — Uses 'retirement income fund' (ITA-146.3-1-RIF), 'property held in connection with a retirement income fund' (ITA-146.3-1-PHC), and 'carrier' (ITA-146.3-1-CAR), all omitted from defLinks (Pattern 17).
   - Anchor (EN): `"the total fair market value of all properties held in connection with the fund at the beginning of the year"`
34. **`ITA-146.3-1-QI` (`defLinks`: `missing`)** — Paragraph (b.2)(iii) uses 'annuitant' (ITA-146.3-1-ANN), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"if the annuitant under the fund"`
35. **`ITA-146.3-1.1` (`overrides`: `contestable`)** — Replaces the s. 146.3(1) 'minimum amount' computation for 2008 ('in the absence of this subsection'), but carries no override edge to 146.3(1) (Pattern 18).
   - Anchor (EN): `"75 per cent of the amount that would, in the absence of this subsection, be the minimum amount under the fund for the year"`
36. **`ITA-146.3-1.2` (`defLinks`: `missing`)** — Paragraph (b) uses 'annuitant' (ITA-146.3-1-ANN), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"if the individual who was the annuitant under the fund on January 1, 2008 attained 70 years of age in 2007"`
37. **`ITA-146.3-1.3` (`overrides`: `contestable`)** — Replaces the s. 146.3(1) 'minimum amount' computation for 2015 for specified purposes, but carries no override edge to 146.3(1) (Pattern 18).
   - Anchor (EN): `"the minimum amount under a retirement income fund for 2015 is the amount that would be the minimum amount under the fund for the year if it were determined using the prescribed factors under subsection 7308(3) or (4)"`
38. **`ITA-146.3-1.4` (`overrides`: `contestable`)** — Replaces the s. 146.3(1) 'minimum amount' computation for 2020 ('in the absence of this subsection'), but carries no override edge to 146.3(1) (Pattern 18).
   - Anchor (EN): `"75% of the amount that would, in the absence of this subsection, be the minimum amount under the fund for the year"`
39. **`ITA-146.3-2-E1` (`defLinks`: `missing`)** — Uses 'carrier' (ITA-146.3-1-CAR), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"directs that the carrier transfer all or part of the property held in connection with the fund"`
40. **`ITA-146.3-2-E2` (`defLinks`: `missing`)** — Uses 'carrier' (ITA-146.3-1-CAR), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"directs that the carrier transfer all or part of the property held in connection with the fund"`
41. **`ITA-146.3-3` (`defLinks`: `missing`)** — Paragraph (3)(b) refers to a RRIF 'under which the individual is the annuitant' (ITA-146.3-1-ANN), missing from defLinks (Pattern 17).
   - Anchor (EN): `"a transfer from a registered retirement income fund under which the individual is the annuitant"`
42. **`ITA-146.3-5` (`defLinks`: `missing`)** — Paragraph (5)(d) uses 'annuitant' (ITA-146.3-1-ANN), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"an amount in respect of which the annuitant pays a tax under Part XI.01"`
43. **`ITA-146.3-5.4-B` (`defLinks`: `missing`)** — Uses 'premium' (ITA-146-1-PREM, linked in sibling ITA-146.3-5.4-A), but defLinks is empty (Pattern 17).
   - Anchor (EN): `"an amount equal to the premium or part thereof, as the case may be, may be deducted in computing the income of the spouse for the year"`
44. **`ITA-146.3-6.1-A` (`defLinks`: `missing`)** — Uses 'annuitant' (ITA-146.3-1-ANN), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"received by the legal representative of the last annuitant under the fund"`
45. **`ITA-146.3-6.1-B` (`defLinks`: `missing`)** — Shared preamble of s. 146.3(6.1) uses 'annuitant' (ITA-146.3-1-ANN), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"received by the legal representative of the last annuitant under the fund"`
46. **`ITA-146.3-9-B` (`defLinks`: `missing`)** — Shared chapeau of s. 146.3(9) applies to a 'registered retirement income fund' (ITA-146.3-1-RRIF), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"If a trust that is governed by a registered retirement income fund holds, at any time in a taxation year, a property that is not a qualified investment"`
47. **`ITA-146.2-1-DIST` (`defLinks`: `missing`)** — Uses 'holder' (ITA-146.2-1-HOLDER), but defLinks is empty (Pattern 17).
   - Anchor (EN): `"distribution under an arrangement of which an individual is the holder means a payment out of or under the arrangement in satisfaction of all or part of the holder’s interest in the arrangement"`
48. **`ITA-146.2-1-QA` (`defLinks`: `missing`)** — Paragraph (e) incorporates 'the conditions in subsection (2)' (ITA-146.2-2), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"complies with the conditions in subsection (2)"`
49. **`ITA-146.2-2` (`defLinks`: `missing`)** — Paragraphs (2)(b) and (2)(d) use 'distributions' (ITA-146.2-1-DIST), omitted from defLinks (Pattern 17).
   - Anchor (EN): `"the arrangement permits distributions to be made to reduce the amount of tax otherwise payable by the holder under section 207.02 or 207.03"`
50. **`ITA-146.6-1-MPP` (`defLinks`: `missing`)** — Missing defLink ITA-146.6-1-FHSA: subparagraph (b)(iii) uses 'FHSA'.
   - Anchor (EN): `"the individual first makes a qualifying withdrawal from a FHSA"`
51. **`ITA-146.6-1-QA` (`defLinks`: `missing`)** — Missing defLink ITA-146.6-1-FHSA: paragraph (d) uses 'FHSA'.
   - Anchor (EN): `"an election to register the arrangement as a FHSA"`
52. **`ITA-146.6-2` (`defLinks`: `missing`)** — Missing defLink ITA-146.3-1-RRIF: paragraph (e) refers to a 'RRIF'.
   - Anchor (EN): `"to another FHSA of the holder or to an RRSP or a RRIF under which the holder is the annuitant"`
53. **`ITA-146.6-7` (`defLinks`: `missing`)** — Missing defLink ITA-146.3-1-RRIF: subparagraph (b)(ii) refers to a 'RRIF'.
   - Anchor (EN): `"an RRSP or a RRIF under which the individual is the annuitant"`
54. **`ITA-146.6-9` (`defLinks`: `missing`)** — Missing defLinks ITA-146.3-1-RRIF (chapeau and para. (c)) and ITA-146-1-PREM ('premium' in paras. (b) and (c)).
   - Anchor (EN): `"in the case that the transferee plan is a RRIF, for the purposes of subsection 146(5) and Part X.1, the annuitant of the transferee plan is deemed to have paid the amount at the time of the transfer as a premium under a RRSP"`
55. **`ITA-146.6-10` (`defLinks`: `missing`)** — Missing defLink ITA-146.3-1-RRIF: chapeau refers to a 'RRIF'.
   - Anchor (EN): `"If an amount is transferred from a FHSA to another FHSA, or to a RRSP or RRIF"`
56. **`ITA-146.6-12` (`conditions`: `contestable`)** — Statutory EN/FR divergence (R. v. Daoust): EN triggers deduction when property 'ceases to be used as security for a loan' for 'the holder of the relevant FHSA', whereas FR triggers it only when the loan 'cesse d’exister' and names 'le rentier en vertu du régime'. Rule encodes EN only without noting the FR divergence.
   - Anchor (FR): `"un prêt pour lequel une fiducie régie par un CELIAPP a utilisé ou a permis que soient utilisés des biens de la fiducie comme garantie cesse d’exister, et que la juste valeur marchande des biens ainsi utilisés a été incluse, en vertu du paragraphe (11), dans le calcul du revenu du contribuable qui est le rentier en vertu du régime"`
57. **`ITA-146.6-13` (`defLinks`: `missing`)** — Missing defLink ITA-146.3-1-RRIF: subparagraph (a)(iii) and para. (b) refer to a 'RRIF'.
   - Anchor (EN): `"the balance of the FHSA is transferred to a RRSP or RRIF of the survivor"`
58. **`ITA-146.6-15` (`defLinks`: `missing`)** — Missing defLink ITA-146.3-1-RRIF: paragraph (a) refers to a 'RRIF'.
   - Anchor (EN): `"if a payment is made from the estate to a FHSA, RRSP or RRIF of the survivor"`
59. **`ITA-146.6-16` (`defLinks`: `missing`)** — Missing defLink ITA-146.6-1-FHSA: chapeau uses 'FHSA'.
   - Anchor (EN): `"An arrangement that was filed with the Minister as a FHSA ceases to be a FHSA at"`
60. **`ITA-146.6-18` (`defLinks`: `missing`)** — Missing defLink ITA-146.6-1-FHSA: provision uses 'FHSAs'.
   - Anchor (EN): `"The Governor in Council may make regulations requiring issuers of FHSAs to file information returns in respect of FHSAs."`
61. **`ITA-199-1-A` (`defLinks`: `missing`)** — Missing defLink ITA-204-RP: s. 199(1) chapeau applies to a 'revoked plan'.
   - Anchor (EN): `"Every trust governed by a deferred profit sharing plan or revoked plan shall pay a tax"`
62. **`ITA-199-1-B` (`defLinks`: `missing`)** — Missing defLink ITA-204-RP: s. 199(1) chapeau applies to a 'revoked plan'.
   - Anchor (EN): `"Every trust governed by a deferred profit sharing plan or revoked plan shall pay a tax"`
63. **`ITA-199-1-C` (`defLinks`: `missing`)** — Missing defLink ITA-204-RP: s. 199(1) chapeau applies to a 'revoked plan'.
   - Anchor (EN): `"Every trust governed by a deferred profit sharing plan or revoked plan shall pay a tax"`
64. **`ITA-199-1-D` (`defLinks`: `missing`)** — Missing defLink ITA-204-RP: s. 199(1) chapeau applies to a 'revoked plan'.
   - Anchor (EN): `"Every trust governed by a deferred profit sharing plan or revoked plan shall pay a tax"`
65. **`ITA-204.1-2.1` (`defLinks`: `missing`)** — Missing defLink ITA-146-1-RRSP: provision uses 'registered retirement savings plans'.
   - Anchor (EN): `"an individual has a cumulative excess amount in respect of registered retirement savings plans"`
66. **`ITA-204.1-4` (`defLinks`: `missing`)** — Missing defLinks ITA-204.2-1 ('excess amount') and ITA-204.2-1.1 ('cumulative excess amount'), both used in para. (a).
   - Anchor (EN): `"the excess amount or cumulative excess amount on which the tax is based arose as a consequence of reasonable error"`
67. **`ITA-204.2-1.1` (`defLinks`: `missing`)** — Missing defLink ITA-146-1-RRSP: provision uses 'registered retirement savings plans'.
   - Anchor (EN): `"The cumulative excess amount of an individual in respect of registered retirement savings plans at any time in a taxation year"`
68. **`ITA-204.2-1.32` (`defLinks`: `missing`)** — Provision refers to 'registered retirement savings plans' (ITA-146-1-RRSP), but defLinks is empty.
   - Anchor (EN): `"remitted to registered retirement savings plans on behalf of two or more individuals"`
69. **`ITA-207.01-1-CI` (`defLinks`: `missing`)** — Definition applies 'of a registered plan' (ITA-207.01-1-RP), omitted from defLinks.
   - Anchor (EN): `"controlling individual , of a registered plan, means"`
70. **`ITA-207.01-1-PI` (`defLinks`: `missing`)** — Paragraph (b)(i) relies on 'significant interest' (ITA-207.01-4), omitted from defLinks (Error Pattern 17).
   - Anchor (EN): `"a corporation, partnership or trust in which the controlling individual has a significant interest"`
71. **`ITA-207.01-1-QI` (`defLinks`: `wrong`)** — Surplus defLink (Error Pattern 19): ITA-207.01-1-RP ('registered plan') is linked even though the definition never uses 'registered plan' (applies only to FHSA or TFSA); conversely ITA-146.6-1-FHSA is used and omitted.
   - Anchor (EN): `"qualified investment for a trust governed by a FHSA or TFSA means"`
72. **`ITA-207.01-1-QI` (`overrides`: `missing`)** — Paragraph (a) contains a second reading-in deeming dropped from the single deeming edge (Error Pattern 15).
   - Anchor (EN): `"and if that definition were read without reference to the words “with the exception of excluded property in relation to the trust”"`
73. **`ITA-207.01-1-TPP` (`defLinks`: `missing`)** — Paragraph (b) refers to a trust governed by a RDSP or RESP; defLinks omits ITA-146.1-1-RESP.
   - Anchor (EN): `"on March 22, 2017 by a trust governed by a RDSP or RESP of the controlling individual"`
74. **`ITA-207.01-8` (`defLinks`: `missing`)** — Provision uses 'registered plan' (ITA-207.01-1-RP) and 'RRIF or RRSP' (ITA-146.3-1-RRIF, ITA-146-1-RRSP), all omitted from defLinks.
   - Anchor (EN): `"for a trust governed by a registered plan (other than a TFSA) of a controlling individual"`
75. **`ITA-207.01-9` (`defLinks`: `missing`)** — Provision uses 'registered plan' (ITA-207.01-1-RP) and 'controlling individual' (ITA-207.01-1-CI), omitted from defLinks.
   - Anchor (EN): `"for every trust governed by a registered plan (other than a TFSA) of the controlling individual referred to in paragraph (8)(a)"`
76. **`ITA-207.01-12` (`defLinks`: `missing`)** — Provision uses 'registered plan' (ITA-207.01-1-RP), omitted from defLinks.
   - Anchor (EN): `"governed by a registered plan (other than a TFSA) of a controlling individual"`
77. **`ITA-207.01-13` (`defLinks`: `missing`)** — Provision uses 'registered plan' (ITA-207.01-1-RP), 'controlling individual' (ITA-207.01-1-CI), RRIF, RRSP, and RESP, omitted from defLinks.
   - Anchor (EN): `"for every trust governed by a registered plan (other than a TFSA) of the controlling individual"`
78. **`ITA-207.04-7` (`defLinks`: `missing`)** — Paragraphs (d) and (g) use 'registered plan' (ITA-207.01-1-RP), omitted from defLinks.
   - Anchor (EN): `"the controlling individual of the registered plan that governs the trust"`
79. **`ITA-207.06-2` (`defLinks`: `missing`)** — Paragraph (c) uses 'registered plan' (ITA-207.01-1-RP), but defLinks is empty.
   - Anchor (EN): `"the extent to which payments have been made from the person’s registered plan"`
80. **`ITA-207.062` (`overrides`: `contestable`)** — Section 207.062 reduces tax payable under s. 207.05 by tax payable under s. 207.02 or 207.03 for the same contribution and year, yet overrides is empty (Error Pattern 18).
   - Anchor (EN): `"the tax payable under section 207.05 for the year shall be reduced by the amount of the tax payable under section 207.02 or 207.03, as the case may be, for the year"`

## Bilingual Statutory Divergences Escalated (14)

- **`ITA-146-1-RI`:** EN paras. (a)(ii), (b), (b)(ii) refer only to 'spouse', whereas FR uses 'époux ou conjoint de fait' throughout.
- **`ITA-146-1.1`:** Cross-reference divergence: EN cites 'subparagraph 104(27)(e)(i)', whereas FR cites 'sous-alinéa 104(27)c)(i)'.
- **`ITA-146-5.1`:** EN subpara. (a)(iv) excludes eligible amounts under s. 146.01(1) or 146.02(1) (HBP and LLP); FR cites only s. 146.01(1) and omits 146.02(1).
- **`ITA-146-5.21`:** FR para. b) restricts application to a DPSP amended/administered 'après le 8 octobre 1986'; EN has no date restriction.
- **`ITA-146.1-1-EAP`:** EN defines EAP as paid 'to or for an individual'; FR uses defined term 'bénéficiaire' ('à un bénéficiaire, ou pour son compte').
- **`ITA-146.3-1-ANN`:** EN defines 'annuitant under a retirement income fund' (unregistered or registered RIF); FR defines 'rentier en vertu d’un fonds enregistré de revenu de retraite' (registered RRIF only).
- **`ITA-146.3-1-DB`:** EN restricts s. 146(1) cross-reference for 'refunds of premiums' to 'in this paragraph' (para. (a)); FR applies it to 'à la présente définition' (including para. (b)).
- **`ITA-146.3-5.4-A`:** EN s. 146.3(5.4) says 'spouse' only; FR consistently says 'époux ou conjoint de fait'.
- **`ITA-146.3-5.4-B`:** Same EN/FR divergence as ITA-146.3-5.4-A ('spouse' vs 'époux ou conjoint de fait').
- **`ITA-146.6-12`:** EN triggers deduction when property ceases to be used as security for the FHSA holder; FR triggers it only when the loan 'cesse d’exister' and names 'le rentier en vertu du régime'.
- **`ITA-204-QI`:** In s. 204 'qualified investment' clause (e)(ii)(B), EN counts shares outstanding 'immediately after the acquisition' vs FR 'immédiatement avant cette acquisition' (opposite timing).
- **`ITA-207.01-8`:** In s. 207.01(8)(c), EN says 'RRIF or RRSP' whereas FR XML says 'REEE ou un REEI' (RESP or RDSP).
- **`ITA-207.01-12`:** In s. 207.01(12)(d), EN says 'RRIF or RRSP' whereas FR XML says 'REEE ou un REEI' (RESP or RDSP).
- **`ITA-207.07-1.1`:** In s. 207.07(1.1)(b), EN says 'each other holder, or each other subscriber' whereas FR XML says 'chacun des autres titulaires' (omitting 'ou souscripteurs').

## Explicitly Not Checked
- Case law (outside the packet by design).
- CRA administrative guidance and folios.
- External referenced ITA provisions (`ss. 104(27), 108(1), 118.6(1), 146.5(1), 147.1(1), 147.5(1), 248(1)`, etc.) and Income Tax Regulations (`s. 7308`).
- Legislative versions after the pinned date (`lims:pit-date 2026-06-18`).
- Whether this run is cross-family (`docs/rules-blocks.json` does not record the drafter's model family).
