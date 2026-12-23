# ita-sred: Layer 5 adversarial bilingual review, Dec 16, 2026

**Reviewer of record:** lawyer agent, Layer 5 adversarial bilingual reviewer; OpenAI Codex (GPT-6 Luna).

**Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English I-3.3 SHA-256 `3d5e4fc578c3784e0fc3793c8ad483258d68db528f3954c89fd68365de11bfec`; French I-3.3 SHA-256 `ee681d8b267f8a4d0c42d2fb6d5d5991b847a50844096e5b8fc21c8d9b328b9d`; LIMS point-in-time date `2026-06-18`, current date `2026-10-29`; consolidation `2026-10-30`.

## Scope and limit

This is a Layer 5 pattern sweep across the 60-rule slice, with 18 source-anchored field calls on 15 records and bilingual checks of the examined provisions. It supplements earlier full-scope verifications; it is not a fresh recertification of all 480 fields. The drafter's model family is not recorded in the registry. The full machine-readable record is [openai-codex-gpt-6-luna-2026-12-16.json](openai-codex-gpt-6-luna-2026-12-16.json).

## Findings

- **Wrong, ITA-37-2.statement (Pattern 95):** the final sentence says s. 37(8) interpretation rules “are recorded in the subsection 37(8) rule.” This is internal cross-rule commentary, not operative text in s. 37(2). The same record omits the link to the encoded s. 37(8) interpretation rule (Pattern 17).
- **Contestable, ITA-37-1.conditions:** the review feedback correctly observes that the filing-due-date assistance limit and paragraph (h) loss-restriction trigger are already explicit in conditions; those omission claims are withdrawn. The narrower retained concern is that conditions do not separately state the paragraph (c.1), (c.2), and (c.3) components included in the first total: prior-year 12(1)(v) inclusions, prior-year additions under 127(27), (29), or (34), and the partnership excess under 127(30).
- **Contestable, ITA-37-1-5.conditions:** the sole-support limit is already stated. The narrower retained omission is the direct-performance and business-relation tests for both the outside-Canada expenditure in paragraph (a) and Canadian comparator expenditures in paragraph (b).
- **Contestable, ITA-37-9.conditions:** the field lists paragraph (a) but not paragraph (b)'s reasonable-belief test, which the statement carries. EN: “only if the taxpayer reasonably believes”; FR: « que si le contribuable a des motifs raisonnables de croire ».
- **Wrong, ITA-127-9-POOL.statement (Pattern 95):** “The formula is encoded as written” is an implementation note. The separate nil-floor statement under s. 257 is a legal scope note and is not part of this finding.
- **Wrong, ITA-127-9-SAB.statement (Pattern 95):** the tail beginning “The typed formula states the definition’s formula” describes the encoding and where descriptions were stored, not the statutory rule. The separately named s. 127(18)–(20) gap and s. 257 nil floor are retained as legal scope notes.
- **Contestable, ITA-127-7.kind:** “the trust may … designate” can be classified as permission under the rule-shape definition, while the legal effect of reallocating the credit supports a power reading. Prior reviewers disagreed; the quoted evidence does not resolve the taxonomy boundary.
- **Wrong, ITA-127-13.statement and conditions:** both omit the transferor-payment deadline, the alternative amount added to the transferor’s pool, and the nil deeming on excess agreements. EN: “is paid by the transferor on or before the day that is 180 days” and “or (B) an amount added because of this subsection”; FR: « est payée par le cédant au plus tard le cent-quatre-vingtième jour » and « soit à un montant ajouté, par l’effet du présent paragraphe ».
- **Wrong, ITA-127-27.conditions:** omit the qualified-expenditure and investment-tax-credit inclusion predicates. EN: “was a qualified expenditure” and “is included … in computing the taxpayer’s investment tax credit”; FR: « représente une dépense admissible » and « est comprise … dans le calcul du crédit d’impôt à l’investissement ».
- **Wrong, ITA-127-29.conditions:** the subsection (13) agreement trigger is already stated. The field omits the acquisition window and qualified-expenditure predicate, plus paragraph (c)’s partial-expenditure and reasonable-attribution qualifications (all or part of the expenditure must reasonably be considered subject to the agreement).
- **Wrong, ITA-127-34.conditions:** omit the paragraph (a) acquisition circumstance. EN: “acquired by the purchaser in circumstances described in subsection (33)”; FR: « acquis par l’acheteur dans les circonstances visées au paragraphe (33) ».
- **Wrong, ITA-127.1-1.conditions:** omit the excluded return types. EN: “other than a return filed under subsection 70(2) or 104(23), paragraph 128(2)(f) or subsection 150(4)”; FR: « à l’exception d’une déclaration de revenu produite en vertu des paragraphes 70(2) ou 104(23), de l’alinéa 128(2)f) ou du paragraphe 150(4) ».
- **Escalated bilingual divergence, ITA-127.1-2-01.statement/formula:** EN A excludes current-nature expenditures (“other than expenditures of a current nature”), leaving the capital branch; FR A excludes capital expenditures (« sauf une dépense en capital »), leaving the non-capital branch. C is non-capital in both versions. The rule discloses the conflict in conditions but follows English for A; the shared meaning and resulting refundable-credit allocation remain unresolved under *R. v. Daoust*.

## Feedback response, Dec 21, 2026

**Reviewer of record for this response and second reading:** lawyer agent, Layer 5 verification reviewer; OpenAI Codex (GPT-6 Luna); 2026-12-21. **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, English/French I-3.3 listed above.

The review comment was checked against the PR head and pinned source. ITA-37-1’s cited (d) and (h) conditions and ITA-37-1-5’s sole-support condition were present; those explanations have been narrowed. ITA-127-29 already named the qualified expenditure and agreement, but omitted the acquisition window and the partial-expenditure/reasonable-attribution language. The source-anchor corrections are recorded in the machine-readable review: ASCII hyphen in the A + B - C formula anchor and “return of income filed” for s. 127.1(1)(a). The reviewer also noted that upstream #456 added the paragraph (b) reasonable-belief condition to ITA-37-9.conditions; the original review was against PR head 50d24e58 and that later change is not a finding against that head.

A fresh isolated second reading checked the three revised fields against the draft data, Justice Canada I-3.3, and the rule-shape guide. It independently identified the same narrower issues and additionally flagged that ITA-37-1.conditions does not separately list paragraphs (c.1)–(c.3); that is retained as contestable.

## Prior-run adjudications

For ITA-127-7.kind, Gemini 4 Hydrogen called the `power` classification contestable and pointed to the rule-shape distinction between a power and something that “may be … done”; Google Gemini and Claude Fable accepted power because the designation legally reallocates credit. This run leaves the point contestable because the quoted source and taxonomy support both readings.

Earlier Gemini verdicts called the year scope in ITA-127.1-2-01 wrong. Their own quoted anchor includes “for the year or a preceding taxation year” and the s. 127.1(3) exception; the current statement carries both. That claim is not sustained. The distinct EN/FR A-branch divergence remains escalated.

## Pattern sweep

All 100 numbered library entries were considered for applicability. Relevant checks included patterns 13, 15, 17, 18, 24, 94–100. Pattern 13 supports the application-gate treatment of ITA-127.1-2-3; pattern 15 did not reveal a missing s. 127(13) deeming edge; pattern 96's year-or-prior-year limits and s. 127.1(3) carve-out are present in the checked refundable-credit rules; pattern 97's former B/C variable misattribution is corrected; pattern 98's closing (l)/(m) triggers remain; pattern 99's reviewed excess formulas use excess operations; pattern 100 was not triggered in the reviewed rules. The apparent Pattern 95 tail in ITA-37-7-APPR is not a finding: the EN/FR XML marks the SR&ED definition repealed in 1996, and the rule-shape guide permits a named gap for its current definition in s. 248(1).

No direct CBCA or provincial Securities Act intersection was identified in the reviewed ITA provisions. The CCPC definition in ITA s. 125(7) remains a named external gap.

## Mechanical checks

- Block checker: 60 rules, 25 override edges, 94 definition links; quote, edge-word, section, definition-link and formula checks pass.
- `check_golden.py --committed-only`: passed.
- `check_counts.py`: passed.
- Accounting: 23 flags, matching the current adjudicated items; the two historical N1 fraction-format limitations are in the Dec 12 artifact.
- Comparators: 23 formula rules, 8 currently unaccounted flags; registry status remains `run-with-findings`.
- Boundary generator: 61 theorems over 23 formulas; signed-input discrimination gap for ITA-127-9-SAB remains noted.
- `lake build CaLaw`: passed (182 jobs). Targeted Lean checks for the slice, properties and boundary suite passed. No `sorry` or `native_decide` occurs under `CaLaw/` or `Rules/`.

## Not checked

- Per-field French parity for fields outside the source-anchored findings above.
- Case law beyond the bilingual method in *R. v. Daoust*.
- CRA guidance divergence.
- Provisions outside the closure.
- Versions after the pinned date.
- Full applicability interval, commencement, savings and transition reconstruction from amending Acts; the consolidated XML alone does not establish those points.

No rule files or generated files were modified.
