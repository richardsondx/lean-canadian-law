# cc-fraud-sentencing-orders — Definition Closure

- **Retained claim issue:** #1671 (Ref #976)
- **Parent statement hash:** `stmt-464bad8c`
- **Child statement hash:** `stmt-072ffc30`, computed from the exact child registry scope in `docs/rules-blocks.json`
- **Defined terms linked (8 total — 1 local + 7 external encoded definitions):**

| Term ID | Term (EN / FR) | Provision | Source module / block |
|---|---|---|---|
| `CC-379` | goods / marchandises | s. 379 (Part X) | `CaLaw.Rules.CcFraudSentencingOrders` (local) |
| `CC-2-PERSON` | every one, person / quiconque, personne | s. 2 | `CaLaw.Rules.CcAppealsSupremeCourt` (`cc-appeals-supreme-court`) |
| `CC-2-PROSECUTOR` | prosecutor / poursuivant | s. 2 | `CaLaw.Rules.CcAppealsSupremeCourt` (`cc-appeals-supreme-court`) |
| `CC-2-OFFENDER` | offender / délinquant | s. 2 | `CaLaw.Rules.CcJuryPriorConvictionsJurisdiction` (`cc-jury-prior-convictions-jurisdiction`) |
| `CC-2-VICTIM` | victim / victime | s. 2 | `CaLaw.Rules.FoundationsGeneral` (`cc-foundations-general`) |
| `CC-2-PROP` | property / biens | s. 2 | `CaLaw.Rules.FoundationsGeneral` (`cc-foundations-general`) |
| `CC-2-VS` | valuable security / valeur | s. 2 | `CaLaw.Rules.FoundationsGeneral` (`cc-foundations-general`) |
| `CC-361-1` | false pretence / faux semblant | s. 361(1) | `CaLaw.Rules.FalsePretences` (`cc-false-pretences`) |

## External statutory referrals (not duplicated)

- **s. 380(1), (1)(a), (1)(b), (1.1):** Already encoded in `pilot-cc` (`CC-380-1`, `CC-380-1A`, `CC-380-1B`, `CC-380-11`). Referenced by `CC-380.1-1`, `CC-380.1-2`, and `CC-380.2-1`.
- **ss. 382, 382.1:** Assigned to sibling block `cc-securities-market-trade-secrets`.
- **s. 400:** Assigned to sibling block `cc-minerals-books-prospectus`.
- **s. 718.2:** General sentencing principles, provided by `cc-sentencing-principles` (`CaLaw/Rules/SentencingPrinciples.lean`, rules `CC-718.2-*`). Preserved by `forGreaterCertainty` edges on `CC-380.1-1` and `CC-380.1-1.1`. Recorded in the registry `dependsOn`.
- **s. 730:** Absolute and conditional discharges, provided by `cc-sentencing-dispositions-discharge` (`CaLaw/Rules/SentencingDischarge.lean`, rules `CC-730-*`). Referenced as the conditional-discharge-on-probation-order predicate route in `CC-380.2-1`. Recorded in the registry `dependsOn`.
- **S.C. 2015, c. 13, ss. 11, 38, 39 (Victims Bill of Rights Act, in force July 23, 2015):** Repeal of ss. 380.3–380.4 and the two narrow transitional savings encoded in `CC-380.3-SAVING` and `CC-380.4-SAVING`.

## Source dependency entry

`docs/law-dependencies.json` records `cc-fraud-sentencing-orders` with the Criminal Code sections outside the block's own scope that its rules refer to: `2`, `361`, `380`, `382`, `382.1`, `400`, `718.2` and `730`.
