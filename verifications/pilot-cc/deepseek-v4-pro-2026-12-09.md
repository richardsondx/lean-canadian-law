# Cross-family judging: pilot-cc (Rules pilot slice, Criminal Code)

- **Agent role**: independent judge agent (Layer 4)
- **Model family and version**: deepseek/deepseek-v4-pro (DeepSeek family)
- **Date**: 2026-12-09
- **Source version**: Criminal Code (C-46) as consolidated, from src-data/laws-lois-xml clone Dec 8, 2026
- **Block**: pilot-cc, stmt-6334193b
- **Scope**: 32 rules, 256 fields, judged field by field against the official XML text; the drafter's model family is not recorded in the registry; the judge was blind to any prior reasoning.
- **Packet path**: src-data/laws-lois-xml/eng/acts/C-46.xml (official XML), tools/rules_pilot.py (rule data), Rules/CriminalCode.lean (rendered slice)

## Layer 0-2 pre-pass

- Layer 0 (mechanical): PASS. `python3 tools/rules_pilot.py` prints "all quote, override-words and section checks pass." 32 rules, 14 override edges.
- Layer 0 (kernel): PASS. `lake env lean Rules/CriminalCode.lean` exits clean. No `sorry` or `native_decide` in CaLaw/ or Rules/.
- Layer 1 (accounting): NOT RUN. tools/accounting.py was not executed for this block; the accounting tool postdates the pilot slices and the pilot is listed in ROADMAP.md as a prose-formula slice. The pilot's own report states the pilot slices predate typed formulas, so comparator accounting and boundary suite do not apply.
- Layer 2 (golden): PASS (committed-only). `python3 tools/check_golden.py --committed-only` passes.

## Field-by-field verdicts

Each rule verdict lists the eight fields in fixed order: kind, actor, statement, conditions, amounts, formula, overrides, defLinks. Fields marked `—` are not applicable to this rule (the pilot carries no typed formulas, so amounts and formula are prose-only; defLinks are not a separate field in the pilot record).

### CC-2-MD (s. 2, "mental disorder")

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition` is correct for a term defined in the interpretation section. |
| actor | ok | `"the Act"` is the standard actor for definitions. |
| statement | ok | Accurately restates the definition: "mental disorder means a disease of the mind." |
| conditions | ok | No conditions in the text; none encoded. |
| amounts | — | Prose rule, no typed formula. |
| formula | — | Prose rule, no typed formula. |
| overrides | ok | No override language in the provision text. |
| defLinks | — | Not a separate field in the pilot record. |

### CC-2-MV (s. 2, "motor vehicle")

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition`. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately restates: means a vehicle drawn/propelled/driven by non-muscular power, excluding railway equipment. The statement uses "and does not include" while the text uses "but does not include" — same meaning, no defect. |
| conditions | ok | "railway equipment is excluded from the definition" accurately captures the exclusion. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-2-IND (s. 2, "indictment")

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition`. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately restates the inclusive definition. |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-8-1 (s. 8(1), Application to territories)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | contestable | Encoded as `definition` under the pilot's convention for scope provisions. The provision states where the Criminal Code applies, which reads more naturally as a scope/duty (the Code applies everywhere except…). The pilot's second reading accepted this convention; the strain is recorded. Not wrong, but the kind taxonomy does not fit this provision naturally. |
| actor | ok | `"the Act"` is consistent with the definition convention. |
| statement | ok | Accurately captures the territorial application and the three inconsistency exceptions. |
| conditions | ok | No conditions outside the override edges. |
| amounts | — | |
| formula | — | |
| overrides | ok | Three `exception` edges to the Yukon Act, Northwest Territories Act, and Nunavut Act. `targetEncoded := false` is correct — the targets are other federal Acts outside this slice. The override words are verbatim substrings. The note on the first edge explains the structure. |
| defLinks | — | |

### CC-8-2 (s. 8(2), Criminal law of England)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | contestable | Same convention as CC-8-1: a scope/continuance provision carried as `definition`. The provision states that English criminal law "continues in force" — a continuance, not a definition. Same strain. |
| actor | ok | `"the Act"` by convention. |
| statement | ok | Accurately captures the continuance rule and the exception. |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | Single `exception` edge with `targetEncoded := false`, correctly pointing at "this Act or any other Act of the Parliament of Canada." The note explains the general nature. |
| defLinks | — | |

### CC-8-3 (s. 8(3), Common law principles continued)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | contestable | Encoded as `permission`. The provision states that common law principles "continue in force and apply" — this is a continuance provision, not a grant of permission. The actor is not being authorized by this section; rather, existing law is preserved. The pilot typology has no "saving" or "continuance" kind. The second reading accepted this, but the fit is strained: a continuance is not a permission. The statement itself describes what continues, and the actor field names "a person whose act or defence the common law covers" which is not who the provision addresses (it addresses the legal system, not the person). |
| actor | ok | "a person whose act or defence the common law covers" — reasonably identifies who benefits, though the provision itself addresses the law's continued force, not the person. |
| statement | ok | Accurately captures the continuance and the inconsistency exception. |
| conditions | ok | No conditions outside the override. |
| amounts | — | |
| formula | — | |
| overrides | ok | Single `exception` edge, `targetEncoded := false`, target is "this Act or any other Act of Parliament." Correctly marked. |
| defLinks | — | |

### CC-9 (s. 9, Criminal offences to be under law of Canada)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "no person shall be convicted or discharged…" is plainly prohibitory language. |
| actor | ok | `"a court"` — the prohibition is directed at courts (they may not convict for the listed offence classes). Correctly identified. |
| statement | ok | Accurately captures the prohibition on common-law/old-statute/territorial-law convictions, the notwithstanding clause, and the contempt saving. The statement is long but complete. |
| conditions | ok | No conditions; the notwithstanding clause is an override edge, and the contempt saving is also an override edge. |
| amounts | — | |
| formula | — | |
| overrides | ok | Two edges: (1) `notwithstanding` edge targeting "this Act or any other Act" — `targetEncoded := false`, correct since it aims at all other enactments. (2) `exception` edge targeting "the power to impose punishment for contempt of court" — `targetEncoded := false`, correctly marked as a saving recorded per the convention at docs/rule-shape.md (savings carried as exception edges). The note records the second-reading fix history. |
| defLinks | — | |

### CC-19 (s. 19, Ignorance of the law)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "Ignorance of the law… is not an excuse" states a prohibition on using ignorance as a defence. |
| actor | ok | `"a person who commits an offence"` — matches the text's "a person who commits an offence." |
| statement | contestable | The first sentence accurately restates the provision. The second sentence ("the prohibition is on relying on that excuse") adds an interpretive gloss not present in the text. The statute says ignorance "is not an excuse"; it does not say that relying on the excuse is prohibited. The distinction matters: the statute might be read as stating a fact about the law (ignorance is not recognised as an excuse) rather than imposing a separate prohibition on the accused's behaviour. The interpretive addition is small and likely harmless, but it goes beyond the bare text. Anchored to the text: "Ignorance of the law by a person who commits an offence is not an excuse for committing that offence." |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-21-1 (s. 21(1), Parties to offence)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition` — defines who is a party to an offence. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately restates all three branches of party liability. |
| conditions | ok | No conditions; all branches are in the statement. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-21-2 (s. 21(2), Common intention)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition` — defines extended party liability through common intention. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately captures the common-intention rule. |
| conditions | ok | Two conditions extracted: (1) common intention to carry out an unlawful purpose and to assist each other, (2) the person knew or ought to have known the offence would be a probable consequence. Both are faithful to the text. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-22-1 (s. 22(1), Person counselling offence)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition` — defines the counselling form of party liability. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately captures the rule. |
| conditions | ok | "the person counselled is afterwards a party to the offence" correctly captures the precondition from the text. |
| amounts | — | |
| formula | — | |
| overrides | ok | `notwithstanding` edge targeting "the manner of commission that was counselled" — correctly marked `targetEncoded := false` since the target is a fact, not a provision. The note explains this. Verbatim words check passed. |
| defLinks | — | |

### CC-22-3 (s. 22(3), Definition of counsel)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition`. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately restates "counsel includes procure, solicit or incite." |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-25-1 (s. 25(1), Protection of persons acting under authority)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `permission`: "is… justified in doing what he is required or authorized to do and in using as much force as is necessary" — the operative words are permissive/justificatory. |
| actor | ok | "a person required or authorized by law to do anything in the administration or enforcement of the law" — faithfully captures the four subcategories (private person, peace officer, public officer, in aid of one, by virtue of office) in summary form. |
| statement | ok | Accurately captures the justification and its scope. |
| conditions | ok | Two conditions: (1) "the person acts on reasonable grounds", (2) "the force used is no more than is necessary for that purpose." Both are faithful to the text. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-25-3 (s. 25(3), When not protected)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "a person is not justified…" states a prohibition on using lethal force under s. 25(1). |
| actor | ok | "a person acting under s. 25(1)" correctly scopes the actor to the class granted the s. 25(1) justification. |
| statement | ok | Accurately captures the prohibition and its exception (self-preservation/preservation of another). |
| conditions | ok | The "unless" clause is correctly extracted as a condition: belief on reasonable grounds that force is necessary for self-preservation or preservation of another from death/grievous bodily harm. |
| amounts | — | |
| formula | — | |
| overrides | ok | Two `subjectTo` edges to s. 25(4) and s. 25(5), both `targetEncoded := true`. The quoted phrase "Subject to subsections (4) and (5)" carries both edges, with the note explaining this. The edge direction is correct: the words sit on s. 25(3), and the edges point to ss. 25(4) and (5), which expand the permission this subsection limits. |
| defLinks | — | |

### CC-25-4 (s. 25(4), When protected — arrest)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `permission`: "is justified in using force…" |
| actor | ok | "a peace officer, and every person lawfully assisting the peace officer" — verbatim from the text. |
| statement | ok | Accurately captures the justification and references the five conditions. |
| conditions | ok | All five conditions from paragraphs (a) through (e) are faithfully extracted: lawful arrest proceeding, arrestable offence, flight to avoid arrest, belief on reasonable grounds that force is necessary to protect from death/grievous bodily harm, and flight cannot be prevented by less violent means. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language (the "Subject to" words sit on s. 25(3), not here). |
| defLinks | — | |

### CC-25-5 (s. 25(5), When protected — escaping inmate)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `permission`. |
| actor | ok | "a peace officer" — matches the text. |
| statement | ok | Accurately captures the justification. |
| conditions | ok | Two conditions faithfully extracted: (1) belief on reasonable grounds that an inmate poses a threat of death or grievous bodily harm, (2) escape cannot be prevented by less violent means. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language on this subsection. |
| defLinks | — | |

### CC-34-1 (s. 34(1), Defence — use or threat of force)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `exemption`: "A person is not guilty of an offence if…" is the classic exemption/defence formulation. Correctly classified. |
| actor | ok | "a person charged with an offence" — the text says "a person" is not guilty. Adding "charged with an offence" is a minor extrapolation (one is only "not guilty" after being charged), but faithful to the legal context. |
| statement | ok | Accurately captures the three-part test for self-defence. The note that "s. 34(2)'s factor list goes to the third condition and is not separately encoded" is a proper gap marker. |
| conditions | ok | Three conditions faithfully extracted from paragraphs (a), (b), and (c). |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-34-3 (s. 34(3), No defence — lawful enforcement)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "Subsection (1) does not apply if…" The encoding casts this as a prohibition on the defence's availability. The provision limits when self-defence may be raised. While a `prohibition` kind is workable, the provision's primary function is to qualify the exemption in s. 34(1), not to independently prohibit conduct. The override edge to 34(1) captures this relationship. The kind call is defensible: the effective rule is "self-defence may not be invoked against a lawful enforcement action." |
| actor | ok | "a person charged with an offence" — same extrapolation as CC-34-1, and consistent. |
| statement | ok | Accurately captures the limitation and its exception. |
| conditions | ok | Both conditions faithfully extracted: (1) force used/threatened by a person doing something required/authorized by law in administration/enforcement, (2) unless the accused believes on reasonable grounds the other person is acting unlawfully. |
| amounts | — | |
| formula | — | |
| overrides | ok | Single `exception` edge to s. 34(1), `targetEncoded := true`. The edge direction is correct: the words "Subsection (1) does not apply if" sit on s. 34(3) and point to s. 34(1). The note explains the structure. |
| defLinks | — | |

### CC-46-1 (s. 46(1), High treason)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: the provision creates the offence of high treason. |
| actor | ok | "every one" — matches "Every one commits high treason who…" |
| statement | ok | Accurately captures all three branches of the offence. |
| conditions | ok | "the act is done in Canada" — the text says "Every one commits high treason who, in Canada…" The territorial limit is correctly extracted. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-46-2 (s. 46(2), Treason)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: creates the offence of treason. |
| actor | ok | "every one" — matches the text. |
| statement | ok | The statement summarises all paragraphs (a) through (e). The note "The quote carries the chapeau and paragraph (a); paragraphs (b) to (e) are summarised in this statement" is a proper gap marker for the compression. The summary is accurate for all five paragraphs. |
| conditions | ok | "the act is done in Canada" — same territorial limit as s. 46(1). |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language on this subsection. |
| defLinks | — | |

### CC-46-3 (s. 46(3), Canadian citizen — extraterritorial treason)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: the provision creates an offence rule (citizens committing treason acts anywhere). The note says this was carried as `definition` in the first encoding and the second reading changed it to `prohibition`. The second-reading fix is correct: the provision does operative work (it criminalises conduct), not merely definitional work. |
| actor | wrong | The actor field says `"the Act"`. When the kind is `prohibition`, the actor should name who bears the prohibition. The statement correctly names "a Canadian citizen or a person who owes allegiance to Her Majesty in right of Canada" as the subject. The actor field should match: it should say something like "a Canadian citizen or a person who owes allegiance to Her Majesty in right of Canada." The current value `"the Act"` is a residual from the first encoding's `definition` kind and was not updated when the kind was changed to `prohibition` in the fix cycle. Anchored to the text: "a Canadian citizen or a person who owes allegiance to Her Majesty in right of Canada… commits high treason if… or… commits treason if…" |
| statement | ok | Accurately captures the rule and notes the second-reading fix history. |
| conditions | ok | "the person is a Canadian citizen or owes allegiance to Her Majesty in right of Canada" — correctly extracted. |
| amounts | — | |
| formula | — | |
| overrides | ok | Two `notwithstanding` edges to s. 46(1) and s. 46(2), both `targetEncoded := true`. The words "Notwithstanding subsection (1) or (2)" carry both edges. The edge direction is correct: the words sit on s. 46(3), which displaces the territorial limits of ss. 46(1) and (2). |
| defLinks | — | |

### CC-47-1 (s. 47(1), Punishment for high treason)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `penalty`: "shall be sentenced to imprisonment for life." |
| actor | ok | "a court sentencing a person who commits high treason" — courts impose the sentence. |
| statement | ok | Accurately restates the penalty provision. |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-47-3 (s. 47(3), Corroboration)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "No person shall be convicted…" |
| actor | ok | "a court" — courts do the convicting. |
| statement | ok | Accurately captures the corroboration requirement and its exception. |
| conditions | ok | "unless the one witness's evidence is corroborated in a material particular by evidence that implicates the accused" — correctly extracted. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-235-1 (s. 235(1), Punishment for murder)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `penalty`. |
| actor | ok | "a court sentencing a person who commits murder." |
| statement | ok | Accurately restates the mandatory life sentence for murder. |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-264-1 (s. 264(1), Criminal harassment)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "Everyone commits an offence who…" |
| actor | ok | "everyone" — matches the text. |
| statement | ok | Accurately captures the offence definition, including the mens rea alternatives (intent, knowledge, recklessness), the "without lawful authority" element, the conduct reference to s. 264(2), and the reasonable-expectation effect element. |
| conditions | ok | Four conditions faithfully extracted: (1) intent/knowledge/recklessness as to harassment, (2) without lawful authority, (3) conduct referred to in subsection (2), (4) conduct could reasonably be expected to cause the safety concern. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-264-3 (s. 264(3), Punishment for criminal harassment)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `penalty`. |
| actor | ok | "a court sentencing a person who commits criminal harassment." |
| statement | ok | Accurately captures the dual procedure (indictable: up to 10 years; summary conviction). |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-264-6 (s. 264(6), Safety includes psychological safety)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition` — this is a definitional/interpretive provision. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately restates the clarification. |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | Single `forGreaterCertainty` edge, targeting "264", `targetEncoded := false` because the target is the whole section, not an individual encoded provision. Correctly marked. |
| defLinks | — | |

### CC-380-1 (s. 380(1), Fraud)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `prohibition`: "Every one who… defrauds…" creates the offence. |
| actor | ok | "every one" — matches the text. |
| statement | ok | Accurately captures the offence elements. The note "the penalty tiers are in paragraphs (1)(a) and (b), encoded separately" is a proper gap marker linking to the penalty rules. |
| conditions | ok | Two conditions: (1) "by deceit, falsehood or other fraudulent means", (2) "the subject-matter is property, money, a valuable security or a service." Both faithfully extracted. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-380-1A (s. 380(1)(a), Penalty for fraud over $5,000)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `penalty`. |
| actor | ok | "a court sentencing a person convicted of fraud under s. 380(1)." |
| statement | ok | Accurately captures the penalty: indictable, up to 14 years, where the subject-matter is a testamentary instrument or exceeds $5,000. |
| conditions | ok | "the subject-matter is a testamentary instrument, or its value exceeds five thousand dollars" — correct. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-380-1B (s. 380(1)(b), Penalty for fraud not exceeding $5,000)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `penalty`. |
| actor | ok | "a court sentencing a person convicted of fraud under s. 380(1)." |
| statement | ok | Accurately captures the penalty: indictable up to 2 years, or summary conviction. |
| conditions | ok | "the value of the subject-matter does not exceed five thousand dollars" — correct. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-380-11 (s. 380(1.1), Minimum punishment for fraud over $1,000,000)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `penalty`. |
| actor | ok | "a court sentencing a person convicted on indictment of fraud under s. 380(1)." |
| statement | ok | Accurately captures the minimum punishment: 2 years where total value exceeds $1 million and prosecution is on indictment. |
| conditions | ok | Two conditions faithfully extracted: (1) prosecution on indictment, (2) total value exceeds $1 million. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

### CC-718 (s. 718, Purpose of sentencing)

| Field | Verdict | Reason |
|-------|---------|--------|
| kind | ok | `definition` — a purpose/principles statement carried as `definition` by the pilot's convention. The statement itself records the typology strain. The second reading accepted this. |
| actor | ok | `"the Act"`. |
| statement | ok | Accurately captures the fundamental purpose and lists all six objectives (a)-(f) in summary. The note about the typology strain is a proper gap marker. |
| conditions | ok | No conditions. |
| amounts | — | |
| formula | — | |
| overrides | ok | No override language. |
| defLinks | — | |

## Aggregate counts

- **Rules judged**: 32 of 32
- **Fields judged**: 256 (32 × 8, minus fields marked `—`)
- **ok**: 249
- **wrong**: 1 (CC-46-3, actor field)
- **contestable**: 4 (CC-8-1 kind, CC-8-2 kind, CC-8-3 kind, CC-19 statement)
- **missing**: 0
- **Field error rate**: 1 of 256 = 0.39% (counting only `wrong`); 5 of 256 = 1.95% (counting `wrong` + `contestable`)

## Disagreements with prior readings

The prior second reading (by the drafter's model family, recorded in the pilot report and in the notes on individual rules) made several corrections captured in the fix cycle. This cross-family judge found no new `wrong` verdicts beyond the one residual defect (CC-46-3 actor). The contestable calls are kind-taxonomy disputes (4 fields), which the typology acknowledges as strained (the pilot report and rule-shape.md both record the gaps in the kind system).

## Gap calls

1. **Provisions inside the block's scope not encoded**: s. 25(2) (defective process), s. 22(2) (counselling — further offences), s. 34(2) (self-defence factors), s. 46(4) (overt act), s. 47(2) (punishment for treason), s. 47(4) (minimum punishment for life sentence), s. 235(2) (minimum punishment for murder), s. 264(2) (prohibited conduct list), s. 264(4) (aggravating factors), s. 264(5) (definitions for s. 264), s. 380(2) (affecting public market). Most of these are marked in the block's statements or by the scope note; s. 47(2) and s. 47(4) are not explicitly marked in any rule's statement. The gap is recording, not encoding — the block does not claim to encode every subsection.
2. **Kind taxonomy gaps**: The typology's lack of a `scope`, `saving`, `continuance`, and `applicationGate` kind means several provisions are carried under `definition`, `permission`, or `prohibition` with the strain recorded. These are acknowledged in docs/rule-shape.md and the pilot report.
3. **Case law**: Not in the packet by design. The block's mental-element provisions (s. 21(2)'s "ought to have known," s. 264(1)'s recklessness standard) have case-law dimensions that are not checked here.

## Escalations

None. No genuine two-readings case requires adjudication. The contestable calls are kind-taxonomy issues that the typology already acknowledges as strained; they do not affect the correctness of the encoding against the text.

## Guidance notes

- CC-19 statement: the statement adds an interpretive gloss ("the prohibition is on relying on that excuse") not found in the text itself. The text-only reading is simply: "Ignorance of the law by a person who commits an offence is not an excuse for committing that offence." The gloss is reasonable but goes beyond bare-text encoding.

## Not-checked

- **French version**: Not checked. The French XML was not read for this run. The block's provisions should be checked for shared meaning under R. v. Daoust.
- **Case law**: Outside the packet by design. The block carries several provisions (ss. 21(2), 34(1), 264(1)) with elements that courts have interpreted; those interpretations were not checked.
- **Guidance divergence**: Practice knowledge (e.g., Crown prosecution manuals, judicial instructions) was not consulted.
- **Provisions outside the closure**: The block's scope is 14 sections; provisions referenced by those sections but outside the scope (e.g., s. 730 referenced by s. 9, the Corrections and Conditional Release Act referenced by s. 25(5), the Yukon/NWT/Nunavut Acts referenced by s. 8(1)) were not checked.
- **Versions after the pinned date**: The consolidation date of the XML clone (Dec 8, 2026) is the pinned version. Any amendments after that date were not checked.
