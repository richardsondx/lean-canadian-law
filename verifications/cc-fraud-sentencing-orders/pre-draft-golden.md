# cc-fraud-sentencing-orders — Pre-Draft Golden Cases & Savings Record

- **Retained claim issue:** #1671 (Ref #976; Steward sizing decision comment `7854046100`, 2026-12-18)
- **Parent statement hash:** `stmt-464bad8c` · **Child statement hash:** `stmt-072ffc30` (computed from the exact child registry scope)
- **Pinned bilingual source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, `eng/acts/C-46.xml` and `fra/lois/C-46.xml`, `lims:pit-date` 2026-07-18, `lims:current-date` 2026-07-21.
- **Approved scope:** Criminal Code (C-46) Part X, §379, §380(2) (extending `pilot-cc` §380(1), (1)(a), (1)(b) and (1.1)), §§380.1, 380.2 and 381, plus §§380.3–380.4 repeal history and S.C. 2015, c. 13, ss. 38–39 transitional savings.

## Pre-draft golden cases (7 cases, recorded in `results/cc-fraud-sentencing-orders-golden.json`)

1. **`part_x_goods_definition` (`CC-379`):** In Part X, "goods" (FR: "marchandises") means anything that is the subject of trade or commerce.
2. **`public_market_price_manipulation` (`CC-380-2`):** Affecting the public market price of stocks, shares, merchandise or anything offered for sale to the public by deceit, falsehood or other fraudulent means (whether or not a false pretence) with intent to defraud is an indictable offence carrying up to 14 years imprisonment.
3. **`million_dollar_strict_threshold_and_narrow_scope` (`CC-380.1-1.1`):** Strictly greater than $1,000,000 (`> $1,000,000`, not `>= $1,000,000`; EN "exceeded one million dollars", FR "une valeur supérieure à un million de dollars") and applies only to ss. 382, 382.1 and 400 (narrower than s. 380.1(1); excludes s. 380, whose > $1M mandatory minimum is in pilot-cc `CC-380-11`).
4. **`non_mitigating_reputation_and_record_duty` (`CC-380.1-2`, `CC-380.1-3`):** Court must not consider employment, employment skills, or community status/reputation as mitigating where relevant to, contributed to, or used in committing the offence; court must cause aggravating and mitigating circumstances taken into account to be stated in the record.
5. **`prohibition_order_discharge_predicate_and_variation` (`CC-380.2-1`, `CC-380.2-2`, `CC-380.2-3-APPEAR`, `CC-380.2-3-VARY`):** Predicate reaches s. 380(1) offences only, including a conditional discharge on the conditions prescribed in a probation order under s. 730. Order scope (authority over real property, money, or valuable security of another person; subject to conditions/exemptions), duration, appearance, variation for changed circumstances, and hybrid breach penalties (`CC-380.2-4-A`, `CC-380.2-4-B`) are kept distinct.
6. **`repealed_380_3_and_380_4_transitional_savings` (`CC-380.3-SAVING`, `CC-380.4-SAVING`):** Sections 380.3 and 380.4 were repealed by S.C. 2015, c. 13, s. 11 (in force July 23, 2015) and are not general current powers. S.C. 2015, c. 13, s. 38 preserves former s. 380.3 solely for restitution requests made to the court under s. 380.3 before s. 11 came into force; S.C. 2015, c. 13, s. 39 preserves former s. 380.4 solely for community impact statements filed with the court under s. 380.4 before s. 11 came into force.
7. **`using_mails_to_defraud_hybrid` (`CC-381-A`, `CC-381-B`):** Using the mails to transmit or deliver letters or circulars concerning schemes devised or intended to deceive or defraud the public, or to obtain money under false pretences, is a hybrid offence (indictable up to 2 years, or summary conviction).

## Bilingual nuances preserved

- **§380.1(1) & (1.1) framing:** English imposes a mandatory duty ("it shall consider..."); French frames the circumstances declaratively ("les faits ci-après constituent des circonstances aggravantes" / "constitue également une circonstance aggravante").
- **§380.1(1)(c):** English "involved a large number of victims" vs. French "a causé des dommages à un nombre élevé de victimes" (caused harm/damage to a large number of victims).
- **§380.1(1)(d):** English "took advantage of the high regard in which the offender was held in the community" vs. French "a indûment tiré parti de la réputation d'intégrité dont il jouissait dans la collectivité" (unduly took advantage of reputation for integrity).
- **§380.1(1)(e):** English "the activity or conduct that forms the subject-matter of the offence" vs. French "l'activité ou à la conduite qui est à l'origine de la fraude" and "norme de conduite professionnelle".
- **§380.1(3):** English "aggravating and mitigating circumstances" vs. French "circonstances aggravantes ou atténuantes".
- **§380.2(1):** English "having authority over the real property, money or valuable security of another person" vs. French "exerce ou exercerait un pouvoir sur les biens immeubles, l'argent ou les valeurs d'autrui".

## Corrective cases added after Steward's changes request (PR #1681, review 6419408942)

The seven cases above are the pre-draft record and are unchanged. Six corrective cases are recorded in `results/cc-fraud-sentencing-orders-golden.json`:

8. **`saving_380_3_pre_repeal_boundary`** and 9. **`saving_380_3_on_repeal_boundary`** (`CC-380.3-SAVING`): the day before, and the day on which, S.C. 2015, c. 13, s. 11 came into force, for restitution requests made to the court.
10. **`saving_380_4_pre_repeal_boundary`** and 11. **`saving_380_4_on_repeal_boundary`** (`CC-380.4-SAVING`): the same two boundaries for statements filed with the court.
12. **`current_380_1_1_1_versus_2004_predecessor_threshold_routes`** (`CC-380.1-1.1`, `CC-380.1-1`): the current, narrower subsection 380.1(1.1) (sections 382, 382.1 or 400) distinguished from former paragraph 380.1(1)(a) (sections 380, 382, 382.1 and 400), for a section 380 sentence above $1,000,000 and listed offences at and above the strict threshold.
13. **`public_market_price_penalty_text_operative_2004`** (`CC-380-2`): the current subsection 380(2) text was operative by September 15, 2004; the November 1, 2011 XML label is not its first date.
