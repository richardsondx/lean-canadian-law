# Independent Cross-Family Blind Bilingual Verification — `cpp-contributions`

- **Block:** `cpp-contributions` (Canada Pension Plan, `C-8`: Part I contributions, `ss. 2–41`)
- **Statement hash:** `stmt-0774fcfb`
- **Date:** 2026-12-11
- **Layer:** `cross-family-judge` (Google Gemini independent blind bilingual run by `djennings016`, 4 sittings covering all 231 rules).
- **Source version:** Canada Pension Plan (`C-8`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2024-12-17`, `current-date 2026-10-19`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `231 / 231` (`174` ok on all 8 fields)
- **Fields judged:** `1848 / 1848` (`1784 ok`, `12 wrong`, `41 missing`, `11 contestable`; `0` anchor failures)
- **By field:**
  - `kind`: 230 ok, 0 wrong, 0 missing, 1 contestable
  - `actor`: 229 ok, 1 wrong, 0 missing, 1 contestable
  - `statement`: 222 ok, 4 wrong, 2 missing, 3 contestable
  - `conditions`: 229 ok, 0 wrong, 2 missing, 0 contestable
  - `amounts`: 227 ok, 1 wrong, 3 missing, 0 contestable
  - `formula`: 231 ok, 0 wrong, 0 missing, 0 contestable
  - `overrides`: 206 ok, 4 wrong, 15 missing, 6 contestable
  - `defLinks`: 210 ok, 2 wrong, 19 missing, 0 contestable
- **Bilingual pass (*R. v. Daoust*):** `228 agree`, `3 diverge-escalate`.

## Layer 0–2 Mechanical Checks
- `tools/rules_cpp-contributions.py`: `C-8 cpp-contributions: 231 rules (126 definitions), 69 override edges (24 resolved inside the block, 45 marked unencoded), 24 combination theorems; all quote, override-words and section checks pass`.
- `tools/comparators.py` (EN/FR): `26 formula rules, 2 unaccounted items` (EN/FR C1 on `CPP-34-3` amount `40`).
- `lake build CaLaw` & `lake env lean CaLaw/Rules/CppContributions.lean`: clean.

## Anchored Findings (64 total: 12 wrong, 41 missing, 11 contestable)

1. **`CPP-2-2` (`overrides`: `missing`)** — Exception clause excludes 10 provisions (13(1)(c), 13(1)(e), 13(1.2)(c), 17(c), 17.1(c), 19(c), 19(d), 44(3)(a), 70, 72(a)(iii)), but only one exception edge targeting '13(1)(c)' is encoded.
   - Anchor (EN): `"other than a reference in paragraph 13(1)(c) or (e) or (1.2)(c), 17(c), 17.1(c), 19(c) or (d) or 44(3)(a), section 70 or subparagraph 72(a)(iii)"`
2. **`CPP-4-1` (`defLinks`: `wrong`)** — Surplus defLink (Pattern #19): CPP-3-PPP ('provincial pension plan') is linked, but s. 4(1) never uses that term; also omits CPP-2-PENSIONABLEEMP, CPP-2-SE, CPP-4-4, and CPP-4-5.
   - Anchor (EN): `"do not apply in relation to employment in a province providing a comprehensive pension plan; and (b) the provisions of this Act with respect to the making of contributions by persons for any year in respect of self-employed earnings do not apply in relation to persons who on the last day of that year were resident in a province providing a comprehensive pension plan."`
3. **`CPP-4-4` (`overrides`: `missing`)** — Second deeming in one provision missed (Pattern #15): s. 4(4) has two distinct deeming rules (reporting establishment and fallback paying establishment), but only the first has a deeming edge.
   - Anchor (EN): `"where the employee is not required to report for work at any establishment of his employer, he shall be deemed to be employed in the province in which the establishment of his employer from which his remuneration is paid is situated."`
4. **`CPP-4.1E` (`statement`: `wrong`)** — Statement says 'under this Part', whereas both EN ('under this Act') and FR ('sous le régime de la présente loi') confer the power under the entire Act.
   - Anchor (EN): `"The Minister of National Revenue may use electronic means to create, communicate, make available, collect, receive, store or otherwise deal with documents or information under this Act."`
5. **`CPP-6-2` (`overrides`: `missing`)** — Paragraph 6(2)(g) has an explicit external exception ('except as provided by any other Act of Parliament'), but overrides is empty.
   - Anchor (EN): `"except as provided by any other Act of Parliament;"`
6. **`CPP-7-1` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): relies on 'pensionable employment' (CPP-2-PENSIONABLEEMP) and 'excepted employment' (CPP-2-EXCEPTEDEMP), but defLinks is empty.
   - Anchor (EN): `"The Governor in Council may make regulations for including in pensionable employment"`
7. **`CPP-7-1` (`overrides`: `contestable`)** — Paragraph 7(1)(g) carves out employment described in paras. 6(2)(g) and (i), recorded in neither overrides nor conditions.
   - Anchor (EN): `"any excepted employment other than employment described in paragraph 6(2)(g) or (i)."`
8. **`CPP-7-2` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): relies on 'pensionable employment' (CPP-2-PENSIONABLEEMP) and 'Minister' (CPP-5-1), but defLinks is empty.
   - Anchor (EN): `"The Governor in Council may make regulations for excepting from pensionable employment"`
9. **`CPP-7-3` (`defLinks`: `missing`)** — Dropped defLink (Pattern #17): uses 'pensionable employment' (CPP-2-PENSIONABLEEMP), but defLinks is empty.
   - Anchor (EN): `"to include in pensionable employment any employment described in that subsection"`
10. **`CPP-7-4` (`conditions`: `missing`)** — Prohibition omits explicit statutory carve-out ('unless the regulation is made pursuant to an agreement referred to in paragraph (1)(f)').
   - Anchor (EN): `"unless the regulation is made pursuant to an agreement referred to in paragraph (1)(f)."`
11. **`CPP-8-1` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): relies on CPP-2-PENSIONABLEEMP, CPP-3-PPP, and CPP-2-PRESCRIBED.
   - Anchor (EN): `"Every employee who is employed by an employer in pensionable employment shall"`
12. **`CPP-8-1.1` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): omits CPP-2-FIRSTRATE (consumed directly as rateFirstEmp), CPP-2-PENSIONABLEEMP, CPP-3-PPP, and CPP-2-PRESCRIBED.
   - Anchor (EN): `"when the first additional contribution rate for employees for the year is multiplied by the lesser of"`
13. **`CPP-8-1.2` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): omits CPP-2-SECONDRATE (consumed directly as rateSecondEmp), CPP-2-PENSIONABLEEMP, CPP-3-PPP, and CPP-2-PRESCRIBED.
   - Anchor (EN): `"when the second additional contribution rate for employees for the year is multiplied by the amount equal to"`
14. **`CPP-8-2` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): links CPP-8-4 and CPP-8-5 but omits the other six prorated-portion rules it invokes (CPP-8-6 through CPP-8-11) and key defined terms.
   - Anchor (EN): `"minus the prorated portion of the employee’s basic exemption for the year calculated under subsection (6), and (ii) the prorated portion of the employee’s maximum contributory earnings for the year calculated under subsection (7);"`
15. **`CPP-8-4` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): omits CPP-2-MAXPE, CPP-2-ADDLMAXPE, CPP-3-PPP, and CPP-2-PENSIONABLEEMP.
   - Anchor (EN): `"for each year before 2024, the maximum pensionable earnings in respect of each pensionable employment, and (ii) for 2024 and each subsequent year, the additional maximum pensionable earnings in respect of each pensionable employment,"`
16. **`CPP-8-5` (`defLinks`: `missing`)** — Dropped defLinks (Pattern #17): omits CPP-2-MAXPE, CPP-2-ADDLMAXPE, CPP-3-PPP, and CPP-2-PENSIONABLEEMP.
   - Anchor (EN): `"for each year before 2024, the maximum pensionable earnings in respect of each pensionable employment, and (ii) for 2024 and each subsequent year, the additional maximum pensionable earnings in respect of each pensionable employment,"`
17. **`CPP-8-6` (`overrides`: `missing`)** — Missing override edges (Pattern #18): expressly displaces paras. 19(b) and (c) ('determined without taking into account paragraphs 19(b) and (c)'), yet overrides is empty.
   - Anchor (EN): `"determined without taking into account paragraphs 19(b) and (c),"`
18. **`CPP-8-7` (`overrides`: `missing`)** — Expressly displaces paras. 17(b)-(c) and 19(b)-(c), yet overrides is empty (Pattern #18).
   - Anchor (EN): `"determined without taking into account paragraphs 17(b) and (c) and 19(b) and (c)"`
19. **`CPP-8-9` (`defLinks`: `missing`)** — Omits CPP-2-ADDLMAXPE ('additional maximum pensionable earnings', included on sibling CPP-8-8; Pattern #17).
   - Anchor (EN): `"subject to the additional maximum pensionable earnings in respect of each pensionable employment"`
20. **`CPP-8-10` (`overrides`: `missing`)** — Expressly displaces paras. 17.1(b) and (c), yet overrides is empty (Pattern #18).
   - Anchor (EN): `"determined without taking into account paragraphs 17.1(b) and (c)"`
21. **`CPP-8-11` (`overrides`: `missing`)** — Expressly displaces paras. 17(b) and (c), yet overrides is empty (Pattern #18).
   - Anchor (EN): `"determined without taking into account paragraphs 17(b) and (c)"`
22. **`CPP-9-2` (`overrides`: `contestable`)** — Elective deeming ('as if they had been paid, deducted, remitted or contributed by the successor employer') carries no deeming edge.
   - Anchor (EN): `"as if they had been paid, deducted, remitted or contributed by the successor employer"`
23. **`CPP-11-1` (`overrides`: `missing`)** — Expressly switches off s. 10 ('section 10 does not apply'), whose subsections are encoded in this slice, yet omits an exception edge targeting s. 10 (Pattern #18).
   - Anchor (EN): `"section 10 does not apply with respect to any year in respect of any individual"`
24. **`CPP-11.1-1` (`defLinks`: `missing`)** — Defines 1966-1986 rates in terms of contributory salary/wages and self-employed earnings, yet defLinks is empty (omits CPP-2-CSW, CPP-2-CSE, CPP-2-CONTRIBRATE; Pattern #17).
   - Anchor (EN): `"1.8% of contributory wages and salaries; (b) for employers, 1.8% of contributory wages and salaries; and (c) for self-employed persons, 3.6% of contributory self-employed earnings."`
25. **`CPP-12-2.1` (`conditions`: `missing`)** — Omits explicit extent limit and regulatory condition ('to the extent provided by regulations pursuant to subsection 7(1) and subject to any conditions prescribed by those regulations').
   - Anchor (EN): `"to the extent provided by regulations pursuant to subsection 7(1) and subject to any conditions prescribed by those regulations"`
26. **`CPP-13-1B` (`statement`: `wrong`)** — Falsely asserts that paras. 13(1)(b)-(e) subtract 'the months after reaching seventy or dying'; neither 13(1)(c) nor 13(1)(e) mentions death/dying in EN or FR.
   - Anchor (EN): `"minus the number of months after they reach seventy years of age — is of 12"`
27. **`CPP-13-1B` (`overrides`: `wrong`)** — Override edge for 'despite paragraph (a)' ('malgré l’alinéa a)') is encoded as 'exception' instead of 'notwithstanding'.
   - Anchor (EN): `"despite paragraph (a), for a year in which a retirement pension is payable"`
28. **`CPP-13-3.1` (`defLinks`: `missing`)** — Omits CPP-2-REPRESENTATIVE ('representative', included on sibling CPP-13-3; Pattern #17).
   - Anchor (EN): `"if a person or their representative makes an election under subsection (3)"`
29. **`CPP-13-3.2` (`defLinks`: `missing`)** — Omits CPP-2-REPRESENTATIVE as well as CPP-13-3 and CPP-13-3.1 (Pattern #17).
   - Anchor (EN): `"if a person or their representative makes an election under subsection (3)"`
30. **`CPP-15.3` (`overrides`: `missing`)** — Substitutes a computed amount in calculating encoded ss. 15(1), 15.1(1), and 15.2(1), yet overrides is empty (Pattern #18).
   - Anchor (EN): `"be substituted for the amount shown in the return as the aggregate of the amounts deducted by that employer on account of the employee’s contributions for the year under this Act, in calculating the amount to be determined under subsection 15(1), 15.1(1) or 15.2(1)."`
31. **`CPP-17B` (`overrides`: `wrong`)** — Override edge for 'despite paragraph (a)' ('malgré l’alinéa a)') is encoded as 'exception' instead of 'notwithstanding'.
   - Anchor (EN): `"despite paragraph (a), for a year in which an election referred to in subparagraph 12(1)(c)(ii) is made"`
32. **`CPP-17.1B` (`overrides`: `wrong`)** — Override edge for 'despite paragraph (a)' ('malgré l’alinéa a)') is encoded as 'exception' instead of 'notwithstanding'.
   - Anchor (EN): `"despite paragraph (a), for a year in which an election referred to in subparagraph 12(1)(c)(ii) is made"`
33. **`CPP-18-1` (`defLinks`: `missing`)** — Dropped defLink (Pattern #17): paras. 18(1)(b)-(c) rely on 'Wage Measure' (CPP-18-5), omitted from defLinks.
   - Anchor (EN): `"the average for the twelve month period ending on June 30, 1987 of the Wage Measure for each month in that period"`
34. **`CPP-18-5` (`defLinks`: `wrong`)** — Surplus defLink (Pattern #19): CPP-2-YMPE is listed, but s. 18(5) defines 'Wage Measure' and never uses YMPE.
   - Anchor (EN): `"The Wage Measure for a month is the average weekly wages and salaries of (a) the Industrial Aggregate in Canada for the month as published by Statistics Canada under the authority of the Statistics Act ;"`
35. **`CPP-18-6` (`defLinks`: `missing`)** — Dropped defLink (Pattern #17): s. 18(6) expressly uses 'Year’s Maximum Pensionable Earnings' twice, yet omits CPP-2-YMPE.
   - Anchor (EN): `"For the purpose of calculating the amount of a Year’s Maximum Pensionable Earnings"`
36. **`CPP-18-8` (`overrides`: `missing`)** — Missing override edge (Pattern #18): s. 18(8) terminates s. 18(7), yet overrides is empty.
   - Anchor (EN): `"Subsection (7) shall cease to apply when the Industrial Aggregate or the other measure referred to in paragraph (5)(b) for a month has been calculated on the new time or content basis referred to in that subsection for a period of twenty-four consecutive months ending on June 30 of a year."`
37. **`CPP-18-8` (`kind`: `contestable`)** — Subsection 18(8) is a sunset/application gate terminating s. 18(7), encoded as definition while the slice already uses applicationGate.
   - Anchor (EN): `"Subsection (7) shall cease to apply"`
38. **`CPP-19B` (`overrides`: `contestable`)** — Override edge for 'despite paragraph (a)' ('malgré l’alinéa a)') uses 'exception' rather than 'notwithstanding'.
   - Anchor (EN): `"despite paragraph (a), for a year in which an election referred to in subparagraph 12(1)(c)(ii) is made"`
39. **`CPP-19D` (`overrides`: `missing`)** — Overrides 'paragraphs (a) to (c)', yet carries only a single edge targeting '19(a)', omitting '19(b)' and '19(c)'.
   - Anchor (EN): `"despite paragraphs (a) to (c), for a year in which a retirement pension becomes payable to them under this Act or under a provincial pension plan"`
40. **`CPP-19D` (`defLinks`: `missing`)** — Dropped defLink (Pattern #17): uses 'Year’s Maximum Pensionable Earnings' twice, yet omits CPP-2-YMPE.
   - Anchor (EN): `"exceeds the amount, adjusted by that proportion, of the Year’s Maximum Pensionable Earnings"`
41. **`CPP-21.01-2` (`amounts`: `wrong`)** — amounts contains ['amount deducted by the employer', 0, 1], encoding an input variable as a fabricated literal constant 0/1.
   - Anchor (EN): `"the amount that is deemed not to have been deducted is the amount that was deducted by the employer or, if the amount determined by the following formula is less than the amount that was deducted by the employer, the amount determined by the formula A − B"`
42. **`CPP-21.01-2` (`statement`: `contestable`)** — Statement note claims 'The typed formula carries A minus B; the lesser-of comparison ... is stated here', contradicting the typed formula which already encodes lesser(amtDeducted, sub(...)).
   - Anchor (EN): `"the amount that was deducted by the employer or, if the amount determined by the following formula is less than the amount that was deducted by the employer, the amount determined by the formula A − B"`
43. **`CPP-23-2` (`overrides`: `missing`)** — Missing override edge (Pattern #18): para. 23(2)(b) explicitly makes ITA s. 224(1.2) subject to BIA ss. 69(1)/69.1(1) and CCAA s. 11.09, yet overrides is empty.
   - Anchor (EN): `"subject to subsections 69(1) and 69.1(1) of the Bankruptcy and Insolvency Act and section 11.09 of the Companies’ Creditors Arrangement Act"`
44. **`CPP-23-4` (`overrides`: `missing`)** — Missing second notwithstanding edge overriding security interests in deemed-trust property and proceeds.
   - Anchor (EN): `"and is property beneficially owned by Her Majesty notwithstanding any security interest in such property or in the proceeds thereof, and the proceeds of such property shall be paid to the Receiver General in priority to all such security interests."`
45. **`CPP-23-4` (`statement`: `missing`)** — Omits that deemed-trust property is 'beneficially owned by Her Majesty', and live in-scope s. 23(4.1) (prescribed security interest carve-out) is silently dropped from the slice.
   - Anchor (EN): `"For the purposes of subsections (3) and (4), a security interest does not include a prescribed security interest."`
46. **`CPP-24-2.2` (`actor`: `wrong`)** — actor is 'an employer or class of employers exempted by the Minister', whereas the exemption power belongs to 'the Minister'.
   - Anchor (EN): `"The Minister may, on such terms and conditions as are acceptable to the Minister, exempt an employer or a class of employers from the requirement in subsection (2.1)."`
47. **`CPP-24-3` (`actor`: `contestable`)** — actor narrows trigger by omitting the case where the employer itself is subject to a ruling under s. 26.1.
   - Anchor (EN): `"If the employer or an employee of the employer is subject to a ruling under section 26.1 or has made an appeal to the Minister under section 27 or 27.1, the employer shall retain every record"`
48. **`CPP-25-4` (`statement`: `wrong`)** — Legally overbroad: paras. (d)-(e) apply specifically where the judge is not satisfied of para. (b) (necessity of entry), not where (a) or (c) fails, and statement drops the extent condition.
   - Anchor (EN): `"where the judge is not satisfied that entry into that dwelling-house is necessary for any purpose relating to the administration or enforcement of this Act, the judge shall (d) order the occupant of the dwelling-house to provide an authorized person with reasonable access to any document that is or should be kept therein, and (e) make such other order as is appropriate in the circumstances to carry out the purposes of this Act to the extent that access has been or may be expected to be refused and that the document is or may be expected to be kept in the dwelling-house."`
49. **`CPP-25-5` (`defLinks`: `missing`)** — Dropped defLink (Pattern #17): para. 25(5)(b) uses 'document' (CPP-25-1), yet defLinks is empty.
   - Anchor (EN): `"require that any person provide, within such reasonable time as is stipulated in the notice, (a) any information or additional information, including a return of income or a supplementary return; or (b) any document."`
50. **`CPP-25-7` (`statement`: `contestable`)** — Three live in-scope subsections (ss. 25(8), 25(9), 25(10)) are omitted as rules and only noted as a gap inside CPP-25-7.
   - Anchor (EN): `"Where an authorization is granted under subsection (7), a third party on whom a notice is served under subsection (5) may, within 15 days after the service of the notice, apply to the judge who granted the authorization or, where the judge is unable to act, to another judge of the same court for a review of the authorization."`
51. **`CPP-26.1-4` (`defLinks`: `missing`)** — Uses 'pensionable employment', yet defLinks is empty (Pattern #17).
   - Anchor (EN): `"Unless a ruling has been requested with respect to a person in pensionable employment"`
52. **`CPP-27.2-1` (`statement`: `contestable`)** — Bilingual divergence (R. v. Daoust): EN limits notification of Minister of ESD to s. 27 ruling appeals, whereas FR requires notification 'dans les cas visés aux articles 27 ou 27.1'.
   - Anchor (FR): `"y compris le ministre de l’Emploi et du Développement social dans les cas visés aux articles 27 ou 27.1;"`
53. **`CPP-27.3` (`overrides`: `wrong`)** — Override edge note erroneously cites 'subsection 26.1(3)' instead of 'subsection 26.1(2)'.
   - Anchor (EN): `"or to make an assessment after the date mentioned in subsection 26.1(2)."`
54. **`CPP-27.3` (`statement`: `wrong`)** — Statement says 'carried as a power with the saving recorded in this statement', contradicting its own kind field ('saving').
   - Anchor (EN): `"Nothing in sections 26.1 to 27.2 restricts the authority of the Minister to make a decision under this Part on the Minister’s own initiative"`
55. **`CPP-28-1` (`statement`: `missing`)** — Purports to carry s. 28(1.2) ('application of s. 167 ITA') but omits the explicit carve-out 'except paragraph 167(5)(a)'.
   - Anchor (EN): `"Section 167, except paragraph 167(5)(a), of the Income Tax Act applies, with such modifications as the circumstances require, in respect of applications made under subsection (1)."`
56. **`CPP-33-3` (`amounts`: `missing`)** — Paragraph 33(3)(b)(ii) specifies 'one half' twice, but amounts records only 1/4 and omits 1/2.
   - Anchor (EN): `"an amount equal to one half of the amount, if any, by which (A) the contributions required in respect of the person’s self-employed earnings for the preceding year exceeds (B) one half of the contributions required in respect of the person’s self-employed earnings for the second preceding year."`
57. **`CPP-33-4` (`overrides`: `missing`)** — Second sentence carves out post-death instalments from paras. 33(2)(a)-(b) and 33(3)(a)-(b), yet overrides is empty (Pattern #18).
   - Anchor (EN): `"However, paragraphs (2)(a) and (b) and (3)(a) and (b) do not require the payment of any amount in respect of the person that would otherwise become due after the person’s death."`
58. **`CPP-36` (`overrides`: `contestable`)** — Statutory fiction ('as though that amount were an amount paid or payable as or on account of tax under that Act') carries no deeming edge.
   - Anchor (EN): `"as though that amount were an amount paid or payable as or on account of tax under that Act."`
59. **`CPP-38-4.1` (`overrides`: `contestable`)** — Bilingual divergence (R. v. Daoust): FR opens with 'Malgré toutes autres dispositions de la présente loi', absent from EN; overrides is empty.
   - Anchor (FR): `"Malgré toutes autres dispositions de la présente loi,"`
60. **`CPP-38-6` (`overrides`: `contestable`)** — Authorizes set-off 'Instead of making a refund that might otherwise be made under this section', displacing s. 38(1)/(2)/(4)(b), yet overrides is empty (Pattern #18).
   - Anchor (EN): `"Instead of making a refund that might otherwise be made under this section,"`
61. **`CPP-38-7` (`overrides`: `missing`)** — Has two explicit 'except that' carve-outs including para. (b) for encoded s. 38(4.1), yet overrides is empty.
   - Anchor (EN): `"except that (a) no interest shall be paid or applied if the amount of the interest is less than one dollar; and (b) no interest shall be paid or applied on an amount that is refundable under subsection (4.1)."`
62. **`CPP-40-1` (`defLinks`: `missing`)** — Paragraph 40(1)(f) uses 'pensionable employment', omitted from defLinks (Pattern #17).
   - Anchor (EN): `"remuneration of an employee in respect of pensionable employment is paid either wholly or in part"`
63. **`CPP-41-1` (`amounts`: `missing`)** — Paragraph 41(1)(b) sets maximum imprisonment of 'six months', omitted from amounts.
   - Anchor (EN): `"imprisonment for a term not exceeding six months."`
64. **`CPP-41-4` (`amounts`: `missing`)** — Paragraphs 41(4)(f)-(g) set additional fine cap of 'double the amount of the contribution' and imprisonment 'not exceeding six months', both omitted from amounts.
   - Anchor (EN): `"an amount not exceeding double the amount of the contribution that should have been shown to be payable or that was sought to be evaded, or (g) both the fine described in paragraph (f) and imprisonment for a term not exceeding six months."`

## Bilingual Statutory Divergences Escalated (3)

- **`CPP-27.2-1`:** EN limits mandatory notification of Minister of ESD to s. 27 ruling appeals, whereas FR requires notification 'dans les cas visés aux articles 27 ou 27.1'.
- **`CPP-30-5`:** One-day boundary divergence: EN deems contribution zero if return not filed 'before the day that is four years after' (<), whereas FR uses 'au plus tard quatre ans après' (<=).
- **`CPP-38-4.1`:** FR opens with 'Malgré toutes autres dispositions de la présente loi' (explicit notwithstanding clause), completely absent from EN.

## Explicitly Not Checked
- Case law (outside the packet by design).
- CRA / ESDC administrative guidance.
- CPP Parts II–III (`cpp-retirement`, `cpp-disability`, `cpp-survivor-death`, `cpp-adjustments-admin`), CPP Regulations, Québec Pension Plan, and external statutes (`Income Tax Act`, `BIA`, `CCAA`, `Statistics Act`).
- Legislative versions after the pinned date (`lims:pit-date 2024-12-17`).
