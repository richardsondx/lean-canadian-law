# Layer 5 Adversarial Review: `bia-proposals`

- **Block:** `bia-proposals` (*Proposals, including consumer proposals*), BIA Part III, ss. 50–66.4
- **Layer:** Adversarial re-reading (Layer 5)
- **Reviewer of record:** OpenAI Codex, GPT-6
- **Date:** 2026-12-15
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English B-3 SHA-256 `4dabd032b1bfda6cd942834ce46732d7a7cbb74845d9058377bb93c2cb58dcc8`; French B-3 SHA-256 `f28367fe27d210f48d3d2c499b762e7ab691cda45c0e856661d57693b98532f0`; `lims:pit-date` 2026-06-20, consolidation 2026-06-22.
- **Statement hash:** `stmt-25b352e1`.

## Scope and status

The sectioned adversarial readings covered all 271 rules in ss. 50–66.4 against the full English and French texts and the error-pattern library. The report itemizes anchored non-ok calls rather than manufacturing routine `ok` verdicts across fields. It found six definite field defects and five contestable calls. This is a Layer 5 review and does not replace statutory applicability research, case-law review, or adjudication that requires missing prior-run quotations.

Independent sectioned readings covered ss. 50–59, 60–64.2, and 65–66.4. I checked the exact paired statutory anchors for each reported finding. Mechanical pattern scans were reviewed separately from the legal calls.

## Findings

1. **`BIA-50-1.6.overrides` — wrong.** The existing edge to s. 124 records a procedural incorporation as `subjectTo` and omits the secured-creditor procedure. EN provides the manner “in (a) sections 124 to 126, in the case of unsecured creditors; or (b) sections 124 to 134, in the case of secured creditors.” FR gives “a) aux articles 124 à 126, dans le cas des créanciers non garantis; b) aux articles 124 à 134, dans le cas des créanciers garantis.” The rule-shape contract defines override edges for provisions that override or displace another rule, not for procedural references.

2. **`BIA-60-1.1.statement` — wrong.** The statement narrows the provincial-claims branch and omits its extent limit and related amounts. EN says “to the extent that it provides for the collection of a sum, and of any related interest, penalties or other amounts”; FR says “dans la mesure où elle prévoit la perception d’une somme, et des intérêts, pénalités ou autres montants y afférents.” Both versions distinguish withheld/deducted sums from sums of the same nature as a CPP contribution.

3. **`BIA-65.12-5.statement` — wrong.** The statement omits the responding person's possession/control limit and the court's power to set terms. EN: “subject to any terms and conditions it specifies” and “in the person’s possession or control.” FR: “aux conditions qu’il précise” and “en leur possession ou à leur disposition.”

4. **`BIA-65.12-5.conditions` — wrong.** The conditions say the bargaining agent applies “on notice” without identifying who receives notice. EN requires “on notice to the person to whom the application relates”; FR says “sur avis aux personnes intéressées.”

5. **`BIA-65.13-7.kind` — wrong (pattern 93).** One `power` rule combines the court's discretion to approve a sale free and clear with a separate mandatory duty. EN first says “The court may authorize a sale or disposition free and clear of any security, charge or other restriction,” then “if it does, it shall order”; FR says “Le tribunal peut autoriser la vente ou la disposition libre de toute sûreté, charge ou autre restriction,” then “le cas échéant, il ordonne.” The mandatory consequence should be represented as a duty.

6. **`BIA-65.13-7.statement` — wrong.** The paraphrase omits “other assets of the insolvent person” / “les autres biens de la personne insolvable” from the alternative replacement-security description.

7. **`BIA-50.4-4` bilingual pass — earlier divergence claim unsupported.** The prior report attributed “ou encore” to French s. 50.4(4), but that phrase is not in the pinned official XML. EN states (a) “such release would unduly prejudice the insolvent person” and (b) “non-release would not unduly prejudice the creditor or creditors in question”; FR states “a) la communication […] causerait un préjudice indu à la personne insolvable; b) la non-communication […] ne causerait pas de préjudice indu au créancier ou aux créanciers en question.” The paired conditions are conjunctive; no EN/FR conditions divergence is supported by this text.

8. **`BIA-66.35-1.kind` — contestable.** The prior report calls the kind `definition`; the parallel reading finds `prohibition` defensible. EN says an assignment “is of no effect in respect of wages earned after the filing”; FR says it “est sans effet sur les salaires gagnés après cette date.” The current kind convention does not clearly settle this invalidity formulation.

9. **`BIA-65.22.formula` and `BIA-66.32-2.formula` — contestable.** EN says the s. 65.22 claim “shall be reduced by the amount of compensation paid” and FR says “est réduite du montant de l’indemnité […] payée”; neither expressly states a zero floor. For s. 66.32(2), EN says “the amount of their claims less any dividends received” and FR says “jusqu’à concurrence du montant de leurs réclamations, déduction faite toutefois des dividendes reçus.” A zero floor is plausible as legal semantics, but is not explicit in either language.

10. **`BIA-64.2-3.conditions` — contestable.** The field lists only “The person is an individual,” while EN also says “the court may not make the order unless the individual is carrying on a business” and “only property acquired for or used in relation to the business may be subject to a security or charge”; FR says “il ne peut faire la déclaration que si la personne exploite une entreprise” and “seuls les biens acquis ou utilisés dans le cadre de l’exploitation de l’entreprise peuvent être grevés.” The statement carries both controls, so the legal content is not lost; the question is whether repeating those controls in `conditions` is required.

The earlier cross-family report also identified FR supremacy language in ss. 65.1(5) and 66.34(5), and kind questions at ss. 65.1(5), 65.11(10), and 66(1.4). The prior second-reading summary records zero wrong fields, but its detailed quoted evidence was not committed. Under the instruction to adjudicate only from both sides' quoted evidence, these prior disagreements remain unresolved here rather than being silently resolved from the summary alone.

## Mechanical pre-pass

- `python3 tools/check_golden.py --committed-only`: passed; 0 faults moved to table class.
- `python3 tools/check_counts.py`: passed.
- `python3 tools/rules_bia-proposals.py`: passed (271 rules, 161 edges, 166 definition links; quote, edge-word, section, definition-link and formula checks passed). The checker rewrote the generated `CaLaw/Rules/BiaProposals.lean`; I restored that generated-file change immediately.
- `tools/accounting.py`: 20 raw flags; the registry records their adjudications. The raw flags were not treated as defects.
- `tools/comparators.py`: five flags across 13 formula rules; the four C3 zero-floor items remain contestable and the s. 66.11 eligibility amount is an encoded threshold.
- Boundary suite: 26 theorems are recorded as passing in the registry; this run did not regenerate or evaluate the suite.
- `lake build CaLaw`: passed (150 jobs; existing linter warnings only).

## Not checked

- Routine `ok` verdicts for every individual field are not reproduced in this findings-focused artifact.
- Layer 6 adjudication where prior detailed quoted evidence is unavailable.
- Case law or guidance divergence.
- Provisions outside the block's encoded closure.
- Versions after the pinned source date.
- Commencement, savings, transitions, interval-boundary cases, and external dependencies required for a current-law applicability conclusion under `docs/law-sources.md`.

The complete machine-readable record is [openai-codex-gpt-6-2026-12-15.json](openai-codex-gpt-6-2026-12-15.json).
