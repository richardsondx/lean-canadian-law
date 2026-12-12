# Verification Run — `cpp-disability` (Anthropic Claude Fable 5.2, Cross-Family Bilingual, 2026-12-11)

- **Block:** `cpp-disability` (Canada Pension Plan, C-8, Part II disability pension & post-retirement disability benefit)
- **Statement hash:** `stmt-207a56b5`
- **Layer:** `second-reading` (Anthropic Claude Fable 5.2 independent blind bilingual verification (labelled second-reading because docs/rules-blocks.json does not record the drafter's model family))
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, independent blind bilingual judge)
- **Date:** 2026-12-11
- **Source version:** laws-lois-xml 855cdfc (C-8 EN/FR pit-date 2024-12-17)
- **Raw verdicts:** `verifications/cpp-disability/anthropic-claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 26 of 26 (14 right on all 8 fields)
- **Fields judged:** 208 (`ok`: 190, `wrong`: 1, `missing`: 3, `contestable`: 14)
- **Anchor verification:** 0 failures (all 18 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 16 agree, 10 diverge-shared-meaning, 0 diverge-escalate (all 26 of 26 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 26 | 0 | 0 | 0 |
| `actor` | 26 | 0 | 0 | 0 |
| `statement` | 21 | 1 | 0 | 4 |
| `conditions` | 23 | 0 | 1 | 2 |
| `amounts` | 24 | 0 | 0 | 2 |
| `formula` | 26 | 0 | 0 | 0 |
| `overrides` | 24 | 0 | 0 | 2 |
| `defLinks` | 20 | 0 | 2 | 4 |

## `wrong` Findings (1 fields)

- **`CPP-56-5` (`56(5)`) — `statement` (`wrong`):** Para. (d) is described as 'post-1977 child-rearing months'. The text limits by the benefit month (benefits payable for any month after December 1977), not by when the family allowance months fell, so earlier months are excluded too. The statement also drops the test that base unadjusted pensionable earnings were equal to or less than the basic exemption. 'Partial coverage' does not cure an affirmative misdescription. Anchor: `"in relation to any benefits payable under this Act for any month after December, 1977, any month for which the contributor was a family allowance recipient in a year for which the contributor’s base unadjusted pensionable earnings were equal to or less than the contributor’s basic exemption for the year"`

## `missing` Findings (3 fields)

- **`CPP-44-2` (`44(2)`) — `conditions` (`missing`):** The provision applies to paragraph (1)(e) only if a disability pension is payable to the contributor. Conditions are empty and the statement says only 'for disability pension and child's benefit' (CPP-44-4 does carry the parallel qualifier). Anchor: `"if a disability pension is payable to a contributor, paragraph (1)(e)"`
- **`CPP-74-2` (`74(2)`) — `defLinks` (`missing`):** Para. (a)(i) consumes the month from which the contributor's disability pension or post-retirement disability benefit is payable. Sections 69 and 70.01 fix that month and are encoded as CPP-69 and CPP-70p01 (both valid in-block targets). No link to either (pattern 17). Anchor: `"the month commencing with which a disability pension is payable to the contributor under this Act or under a provincial pension plan or a post-retirement disability benefit is payable under this Act"`
- **`CPP-76-1` (`76(1)`) — `defLinks` (`missing`):** Para. (c) turns on the contributor's disability pension or post-retirement disability benefit ceasing to be payable. Sections 70(1) and 70.02 fix that, and are encoded as CPP-70-1 and CPP-70p02 (both valid in-block targets). No link to either (pattern 17). Anchor: `"the contributor’s disability pension or post-retirement disability benefit ceases to be payable for any reason other than that the contributor has reached 65 years of age"`

## `contestable` Findings (14 fields)

- **`CPP-44-1-DIS` (`44(1)`) — `overrides` (`contestable`):** The 'Subject to this Part' fan-out is selective. It targets amount rules (56(1), 59(1), 59.2) but not the encoded cessation rules (70(1), 70.02, 76(1)), 70.1 or 75(1), which limit 'shall be paid' at least as directly. The catch-all edge covers only unencoded provisions, so those encoded ones are named by no edge. Anchor: `"Subject to this Part"`
- **`CPP-44-1-DIS` (`44(1)`) — `defLinks` (`contestable`):** Links CPP-44-2-2 but not CPP-44-2-1, though s. 44(2.1) also fixes an input to the minimum qualifying period of the (1)(b)(ii) contributor this rule names. The link may belong on CPP-44-2 instead, so contestable. Anchor: `"For the purpose of determining the minimum qualifying period of a contributor referred to in subparagraph (1)(b)(ii)"`
- **`CPP-44-2` (`44(2)`) — `statement` (`contestable`):** The statement carries (a)(ii) in the English wording ('a previous disability benefit'). The French says disability pension only, and the divergence is not recorded. Anchor: `"pour chaque année subséquente au mois de la cessation de la pension d’invalidité"`
- **`CPP-44-2` (`44(2)`) — `defLinks` (`contestable`):** The rule consumes 'basic exemption', and s. 44(2.1) (CPP-44-2-1, in block) fixes that quantity for the late applicant's disability year. No link (pattern 17). CPP-42-2 is used by para. (b)(ii). Anchor: `"the basic exemption for the year in which they would have been considered to have become disabled"`
- **`CPP-44-4` (`44(4)`) — `statement` (`contestable`):** The test runs over 'their contributory period', which s. 44(5) fixes for this subsection. The statement neither states it nor names it as a gap, unlike CPP-44-2, which notes para. (b). Anchor: `"For the purposes of subsection (4), the contributory period of a contributor is the period"`
- **`CPP-44-4` (`44(4)`) — `defLinks` (`contestable`):** The text of s. 44(4) does not use the s. 42(2) term 'disabled'; it speaks of cessation of a previous pension or benefit. The link to CPP-42-2 looks surplus (pattern 19) unless it is meant to reach s. 44(5), which this rule does not encode. Anchor: `"for each year after the month of cessation of the contributor’s previous disability pension or post-retirement disability benefit"`
- **`CPP-56-2` (`56(2)`) — `statement` (`contestable`):** Paras. (a) and (c) fix the rate by the year the benefit commences to be payable, and the ratio in (c) uses that commencement year. The statement says 'in 1986' and 'in 1988 and subsequent years', which reads as the payment year. Anchor: `"in the case of a flat rate benefit commencing to be payable for a month in the year 1988 or any subsequent year"`
- **`CPP-56-3` (`56(3)`) — `statement` (`contestable`):** Section 56(6) replaces this portion where a division of unadjusted pensionable earnings reduces the pension. It is not encoded and the statement does not name it as a gap (nor s. 56(4.1) for 1997 onsets). Anchor: `"if the division reduces the disability pension otherwise payable, is to be calculated by dividing"`
- **`CPP-69` (`69`) — `conditions` (`contestable`):** Only 'payment approved' is listed. The trigger for the exception branch (in receipt of a disability pension under this Act or a provincial plan within the five years before onset) is in the statement but not in conditions. Anchor: `"at any time during the five year period next before the month in which the applicant became disabled"`
- **`CPP-69` (`69`) — `amounts` (`contestable`):** The provision text carries 15 as the value being replaced. The amounts list has 4, 5 and 12 but not 15, so a number-accounting pass over this text leaves it unmatched. Anchor: `"the reference to “fifteen months” in paragraph 42(2)(b)"`
- **`CPP-70-2` (`70(2)`) — `defLinks` (`contestable`):** The trigger is cessation under s. 70(1)(c), encoded as CPP-70-1 (a definition-kind rule in the block). No link to it. Anchor: `"Where a disability pension ceases to be payable to a person by reason of his having reached sixty-five years of age"`
- **`CPP-70p01` (`70.01`) — `conditions` (`contestable`):** Only 'payment approved' is listed. The exception trigger (in receipt of a disability pension or a post-retirement disability benefit within the five years before onset) is in the statement but not in conditions. Anchor: `"at any time during the five-year period next before the month in which the applicant became disabled"`
- **`CPP-70p01` (`70.01`) — `amounts` (`contestable`):** The provision text carries 15 as the value being replaced. The amounts list has 4, 5 and 12 but not 15. Anchor: `"the reference to “fifteen months” in paragraph 42(2)(b)"`
- **`CPP-70p1-2` (`70.1(2)`) — `overrides` (`contestable`):** The English only incorporates the s. 60 subsections ('apply to the request'), which overrides nothing; the rule shape records a bare cross-reference in the statement. The subjectTo edge rests on the French 'est assujettie'. Defensible, but it is the French reading only. Anchor: `"est assujettie, compte tenu des adaptations nécessaires, aux paragraphes 60(2), (4), (5) et (8) à (12)"`

## Bilingual Escalations (`diverge-escalate`: 0)

None.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 10)

- **`CPP-42-2` (`42(2)`):** EN 'incapable regularly of pursuing any substantially gainful occupation' vs FR 'régulièrement incapable de détenir une occupation véritablement rémunératrice' (adverb attaches to the incapacity in both; 'pursuing' vs 'détenir'), and EN 'long continued and of indefinite duration' vs FR 'longue, continue et indéfinie'. The shared meaning is the one the encoding carries. The 15-month cap agrees: 'earlier than fifteen months before' = 'antérieure de plus de quinze mois'.
- **`CPP-44-1-DIS` (`44(1)`):** EN (b)(iii), (e)(iii), (h)(iii) 'section 55 or 55.1' vs FR 'des articles 55 et 55.1'; the shared meaning is a division under either section. EN (h) 'if' vs FR 'dans les cas ci-après'; same alternatives. Ages (65) and 'after 2018'/'après 2018' agree.
- **`CPP-44-2` (`44(2)`):** EN (a)(ii) 'the contributor’s previous disability benefit' vs FR 'la pension d’invalidité': EN is broader on its face and FR omits 'previous'. The narrower shared meaning is a disability pension (compare s. 44(4)(c), where both versions name both benefits). Counts 4 of 6, 25 and 3 of 6, and 'not less than' / 'au moins égaux' agree.
- **`CPP-44-2-1` (`44(2.1)`):** FR counts 'le nombre de mois dans l’année' that would not have been excluded; EN says 'the number of months' without 'in the year'. The shared meaning is months in that year, which 'of 12' / 'par rapport à douze' confirms. The comparator 'less than' / 'inférieurs' agrees.
- **`CPP-59-1` (`59(1)`):** Para. (b): EN multiplies $113.14 by the ratio in (c)(ii) and adds $35; FR says 'majoré du montant fixé aux termes du sous-alinéa c)(ii) plus trente-cinq dollars', which reads as an addition of an 'amount', though (c)(ii) is a ratio. The only coherent shared meaning is the English multiplication. It affects 1992 only and is outside the typed formula. Para. (c) agrees.
- **`CPP-59-2` (`59(2)`):** EN 'a basic monthly amount equal to 50%' vs FR 'un montant égal à cinquante pour cent' (FR omits 'mensuel de base'). The shared meaning is a basic monthly amount, since it is half of the para. (1)(c) amount. The rate and the reference to (1)(c) agree.
- **`CPP-70-3` (`70(3)`):** EN 'thereafter ineligible ... at any time' vs FR 'n’est en aucun cas admissible ... si elle a commencé à recevoir': FR states it as 'in no case' with no temporal words. The shared meaning is permanent ineligibility once the retirement pension has started. The s. 66.1 exception agrees.
- **`CPP-70p01` (`70.01`):** In (a), EN places 'after December 2018' on the month of onset ('the month after December 2018 in which the applicant became disabled'); FR places 'postérieur à décembre 2018' on the first payment month ('le mois postérieur à décembre 2018 qui suit le mois au cours duquel est survenue l’invalidité'). They differ only for a December 2018 onset. The chapeau ties it to onset in both languages, and the narrower English reading satisfies both.
- **`CPP-70p1-2` (`70.1(2)`):** EN has two sentences: the request 'shall be made to the Minister', and the s. 60 subsections 'apply to the request'. FR has one: the request 'est présentée au ministre ... et est assujettie ... aux paragraphes 60(2), (4), (5) et (8) à (12)'. 'Apply to' vs 'is subject to': the shared meaning is that those subsections govern the request with modifications.
- **`CPP-76-1` (`76(1)`):** Para. (e): EN is conditional ('if the child is a child as defined in subsection 42(1) by reason of the disabled contributor having had that parenting time'); FR uses a descriptive relative clause ('à l’égard de l’enfant, qui est un enfant visé par la définition ... du fait que'). The shared meaning is that (e) reaches only a child who qualifies through parenting time or decision-making responsibility. Paras. (a) to (d) agree.

## Not Checked

- Canada Pension Plan Regulations (C.R.C., c. 385) and external CPP provisions outside the cpp-disability slice (e.g. ss. 44(5), 56(6), 60)
- Case law and ESDC / Social Security Tribunal guidance on severe and prolonged disability
- No Lean files or rule encodings were modified by this verification run
