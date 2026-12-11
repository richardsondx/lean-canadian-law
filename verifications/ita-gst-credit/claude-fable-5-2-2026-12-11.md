# Verification Run — `ita-gst-credit` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `ita-gst-credit` (Income Tax Act I-3.3, ss. 122.5, 122.6, 252)
- **Statement hash:** none recorded in registry
- **Layer:** `second-reading` (independent blind bilingual judge (Anthropic Claude Fable 5.2 via Claude Code CLI); cross-contributor and cross-family check on @jfparent's published ita-gst-credit block (post PR #343 s. 257 floor fix))
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, Claude Code CLI)
- **Date:** 2026-12-11
- **Source version:** Justice Canada laws-lois-xml snapshot 855cdfc65207a6906c414e09a77d7f93267c5356 (Income Tax Act, I-3.3, EN and FR; lims:pit-date 2026-06-18)
- **Raw verdicts:** `verifications/ita-gst-credit/claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 51 of 51 (29 right on all 8 fields)
- **Fields judged:** 408 (`ok`: 385, `wrong`: 0, `missing`: 0, `contestable`: 23)
- **Anchor verification:** 0 failures (all 23 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 21 agree, 30 diverge-shared-meaning, 0 diverge-escalate (all 51 of 51 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 31 | 0 | 0 | 20 |
| `actor` | 51 | 0 | 0 | 0 |
| `statement` | 50 | 0 | 0 | 1 |
| `conditions` | 50 | 0 | 0 | 1 |
| `amounts` | 51 | 0 | 0 | 0 |
| `formula` | 51 | 0 | 0 | 0 |
| `overrides` | 50 | 0 | 0 | 1 |
| `defLinks` | 51 | 0 | 0 | 0 |

## `wrong` Findings (0 fields)

None.

## `missing` Findings (0 fields)

None.

## `contestable` Findings (23 fields)

- **`ITA-252-1-CHILD` (`252(1)`) — `conditions` (`contestable`):** The conditions list carries only the scope ('throughout the Act'). The operative tests of paragraphs (a) to (e), notably the whole-dependency and custody-and-control test in (b), appear only in the statement, unlike the other definitions in the block. Anchor: `"a person who is wholly dependent on the taxpayer for support and of whom the taxpayer has, or immediately before the person attained the age of 19 years had, in law or in fact, the custody and control"`
- **`ITA-122.5-3-single` (`122.5(3)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3-couple` (`122.5(3)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3-parent` (`122.5(3)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.001-single` (`122.5(3.001)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.001-couple` (`122.5(3.001)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.001-parent` (`122.5(3.001)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.002-single` (`122.5(3.002)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.002-couple` (`122.5(3.002)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.002-parent` (`122.5(3.002)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.003-single` (`122.5(3.003)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.003-couple` (`122.5(3.003)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.003-parent` (`122.5(3.003)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.004-single` (`122.5(3.004)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.004-couple` (`122.5(3.004)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.004-parent` (`122.5(3.004)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.005-single` (`122.5(3.005)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.005-couple` (`122.5(3.005)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.005-parent` (`122.5(3.005)`) — `kind` (`contestable`):** The text deems a payment in the individual's favour and imposes no obligation on the eligible individual. 'duty' with the individual as actor is a doubtful classification for a deemed-payment computation. Anchor: `"is deemed to have paid during the specified month on account of their tax payable under this Part for the taxation year"`
- **`ITA-122.5-3.1` (`122.5(3.1)`) — `statement` (`contestable`):** Both versions test the amount deemed by 'that subsection' (3.2). The statement substitutes the amounts that subsections (3) and (3.005) would otherwise deem paid, a reading the text does not state in either language. The departure is disclosed but is still interpretive. Anchor: `"the amount deemed by that subsection to have been paid by the eligible individual during the particular month specified for the taxation year is less than $50"`
- **`ITA-122.5-3.1` (`122.5(3.1)`) — `overrides` (`contestable`):** The edge is labelled 'subjectTo', but the provision has no subject-to wording. It is an application condition already expressed by kind applicationGate, so the label is doubtful. Anchor: `"Subsection (3.2) applies in respect of an eligible individual in relation to a particular month specified for a taxation year"`
- **`ITA-122.5-3.2A` (`122.5(3.2)`) — `kind` (`contestable`):** This is a deeming of when the consolidated amount is paid. It puts no obligation on the eligible individual, so 'duty' is a doubtful classification. Anchor: `"is deemed to have been paid by the eligible individual on account of their tax payable under this Part for the taxation year during the particular specified month for the taxation year"`
- **`ITA-122.5-5` (`122.5(5)`) — `kind` (`contestable`):** The provision settles who is the eligible individual, a definitional tie-breaker like subsection (6), which the block carries as 'definition'. It does not gate another provision's application, so 'applicationGate' is doubtful and inconsistent with 6a to 6c. Anchor: `"only the individual that the Minister designates is the eligible individual in relation to the specified month"`

## Bilingual Escalations (`diverge-escalate`: 0)

None.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 30)

- **`ITA-122.5-1-AI` (`122.5(1)`):** FR 'de son proche admissible par rapport à ce mois' omits EN 'if any'; the exclusions in (a)(i)-(iii) and (b) are identical. Shared meaning: the relation's income counts only where a qualified relation exists.
- **`ITA-122.5-1-EI` (`122.5(1)`):** EN has (a) and (b)(i)-(ii); FR has three flat paragraphs a) to c) under 'avant ce mois, selon le cas' and does not repeat 'at any time'. Same three alternatives; shared meaning.
- **`ITA-122.5-1-QD` (`122.5(1)`):** FR 'est à sa charge' and 'vit avec' are looser than EN 'dependent for support' and 'resides with'. The five cumulative conditions are the same; shared meaning.
- **`ITA-122.5-1-QR` (`122.5(1)`):** FR omits EN 'if any'; otherwise identical. Shared meaning.
- **`ITA-122.6-COHAB` (`122.6`):** FR uses the present tense ('que si elle vit séparée ... pendant une période d’au moins 90 jours') where EN has 'were living separate and apart'. Same 90-day breakdown test; shared meaning.
- **`ITA-252-1-CHILD` (`252(1)`):** FR e) says only 'le conjoint d’un enfant du contribuable' where EN (e) says 'a spouse or common-law partner'. FR 'est considéré comme un enfant' also reads less clearly as inclusive than EN 'include'. The shared meaning is the EN reading: 'conjoint' covers both statuses and the list extends the ordinary meaning.
- **`ITA-122.5-3-single` (`122.5(3)`):** FR 'au quart du montant obtenu par la formule' omits EN 'if any'. Amounts, rates and thresholds are identical; shared meaning is a non-negative quarter of A - B.
- **`ITA-122.5-3-couple` (`122.5(3)`):** FR b) '213 $ pour son proche admissible' and the formula lead-in omit EN 'if any'. Same amounts; shared meaning.
- **`ITA-122.5-3-parent` (`122.5(3)`):** FR c) cites 'par l’effet de l’alinéa 118(1)b)' where EN cites paragraph (b) of the description of B in subsection 118(1). FR also omits 'if any'. Both point to the eligible-dependant credit; shared meaning.
- **`ITA-122.5-3.001-single` (`122.5(3.001)`):** FR C says 'la personne admissible' where EN says 'eligible individual' (elsewhere 'particulier admissible'). Formula A − B − C and all figures are identical; shared meaning.
- **`ITA-122.5-3.001-couple` (`122.5(3.001)`):** FR b) omits 'if any' and FR C says 'la personne admissible'. Same formula and figures; shared meaning.
- **`ITA-122.5-3.001-parent` (`122.5(3.001)`):** FR c) cites 'alinéa 118(1)b)' where EN cites paragraph (b) of the description of B in subsection 118(1); FR C says 'la personne admissible'. Shared meaning.
- **`ITA-122.5-3.002-couple` (`122.5(3.002)`):** FR b) '918 $ pour son proche admissible' omits EN 'if any'. Same formula and figures; shared meaning.
- **`ITA-122.5-3.002-parent` (`122.5(3.002)`):** FR c) cites 'alinéa 118(1)b)' where EN cites paragraph (b) of the description of B in subsection 118(1). Shared meaning.
- **`ITA-122.5-3.003-couple` (`122.5(3.003)`):** FR b) omits EN 'if any' for the qualified relation. Same formula and figures; shared meaning.
- **`ITA-122.5-3.003-parent` (`122.5(3.003)`):** FR c) cites 'alinéa 118(1)b)' where EN cites paragraph (b) of the description of B in subsection 118(1). Shared meaning.
- **`ITA-122.5-3.004-couple` (`122.5(3.004)`):** FR b) omits EN 'if any' for the qualified relation. Same formula and figures; shared meaning.
- **`ITA-122.5-3.004-parent` (`122.5(3.004)`):** FR c) cites 'alinéa 118(1)b)' where EN cites paragraph (b) of the description of B in subsection 118(1). Shared meaning.
- **`ITA-122.5-3.005-single` (`122.5(3.005)`):** FR 'au quart du montant obtenu par la formule' omits EN 'if any'. Figures 445 $, 234 $, 2 %, 11 564 $, 5 % and 46 432 $ are identical; shared meaning.
- **`ITA-122.5-3.005-couple` (`122.5(3.005)`):** FR b) and the formula lead-in omit EN 'if any'. Same figures; shared meaning.
- **`ITA-122.5-3.005-parent` (`122.5(3.005)`):** FR c) cites 'alinéa 118(1)b)' where EN cites paragraph (b) of the description of B in subsection 118(1); FR omits 'if any'. Shared meaning.
- **`ITA-122.5-3.02` (`122.5(3.02)`):** FR 'au début du mois' and 'au cours d’un mois déterminé' against EN 'at the beginning of a month' and 'during the specified month'. Articles differ; with a single specified month (4.1), the shared meaning is that month.
- **`ITA-122.5-3.03` (`122.5(3.03)`):** Both versions leave the parenthesis unclosed after 'subsection (1)' / 'paragraphe (1)'. FR 'au début du mois' and 'd’un mois déterminé' against EN 'a month' and 'the specified month'. Shared meaning as in (3.01).
- **`ITA-122.5-3.04` (`122.5(3.04)`):** FR 'au début du mois' and 'd’un mois déterminé' against EN 'a month' and 'the specified month'. Same formula; shared meaning.
- **`ITA-122.5-3.05` (`122.5(3.05)`):** FR 'au cours d’un mois déterminé' against EN 'during the specified month'. Same formula and same cross-reference to the subsection (1) definition; shared meaning.
- **`ITA-122.5-3.06` (`122.5(3.06)`):** FR 'au cours d’un mois déterminé' against EN 'during the specified month'. Same formula; shared meaning.
- **`ITA-122.5-4.5` (`122.5(4.5)`):** FR lists the same twenty months but joins the taxation-year rule with a bare comma ('avril 2031, si le mois déterminé est juillet ou octobre') where EN has ', and if'. Grammatical slip only; shared meaning.
- **`ITA-122.5-4.6` (`122.5(4.6)`):** EN attaches 'under subsection (3)' to the amount deemed paid. FR attaches it to the year ('pour l’année d’imposition visée au paragraphe (3)') and uses 'versé' instead of 'payé'. Read with 'Malgré le paragraphe (3)', the shared meaning is that the subsection (3) amount is nil for the (4.5) months.
- **`ITA-122.5-6a` (`122.5(6)(a)`):** EN 'if this Act were read without reference to this subsection' and 'two or more individuals' against FR 'en l’absence du présent paragraphe' and 'plusieurs particuliers'. Shared meaning.
- **`ITA-122.5-6b` (`122.5(6)(b)`):** FR b) omits EN 'if any' after 'the individuals'; the section 122.6 cross-reference is the same. Shared meaning, with c) covering the case where no such individual exists.

## Not Checked

- External Income Tax Act sections outside ss. 122.5, 122.6, and 252(1) and Income Tax Regulations.
- Lean 4 property proofs in CaLaw/Rules/GstHstCreditProperties.lean (verified separately by the Lean kernel).
- Rules were not modified by this verification run.
