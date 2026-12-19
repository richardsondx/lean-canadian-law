# ita-sred: Layer 5 adversarial bilingual review, Dec 16, 2026

**Reviewer of record:** lawyer agent, Layer 5 adversarial bilingual reviewer; OpenAI Codex (GPT-6 Luna).

**Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English I-3.3 SHA-256 `3d5e4fc578c3784e0fc3793c8ad483258d68db528f3954c89fd68365de11bfec`; French I-3.3 SHA-256 `ee681d8b267f8a4d0c42d2fb6d5d5991b847a50844096e5b8fc21c8d9b328b9d`; LIMS point-in-time date `2026-06-18`, current date `2026-10-29`; consolidation `2026-10-30`.

## Scope and limit

This is a Layer 5 pattern sweep across the 60-rule slice, with 18 source-anchored field calls on 15 records and bilingual checks of the examined provisions. It supplements earlier full-scope verifications; it is not a fresh recertification of all 480 fields. The drafter's model family is not recorded in the registry. The full machine-readable record is [openai-codex-gpt-6-luna-2026-12-16.json](openai-codex-gpt-6-luna-2026-12-16.json).

## Findings

- **Wrong, ITA-37-2.statement (Pattern 95):** the final sentence says s. 37(8) interpretation rules “are recorded in the subsection 37(8) rule.” This is internal cross-rule commentary, not operative text in s. 37(2). The same record omits the link to the encoded s. 37(8) interpretation rule (Pattern 17).
- **Contestable, ITA-37-1.conditions:** the field omits the filing-due-date assistance limit and paragraph (h) loss-restriction trigger, although the statement carries them. EN: “at the filing-due date” / FR: « à la date d’échéance de production »; EN: “if the taxpayer has been subject to a loss restriction event” / FR: « si le contribuable a été assujetti à un fait lié à la restriction de pertes ».
- **Contestable, ITA-37-1-5.conditions:** the field omits the direct-performance, business-relation and sole-support limits that the statement carries. EN: “directly undertaken by the taxpayer,” “related to a business,” “solely in support”; FR: « menées directement par le contribuable », « en rapport avec son entreprise », « servent uniquement à appuyer ».
- **Contestable, ITA-37-9.conditions:** the field lists paragraph (a) but not paragraph (b)'s reasonable-belief test, which the statement carries. EN: “only if the taxpayer reasonably believes”; FR: « que si le contribuable a des motifs raisonnables de croire ».
- **Wrong, ITA-127-9-POOL.statement (Pattern 95):** “The formula is encoded as written” is an implementation note. The separate nil-floor statement under s. 257 is a legal scope note and is not part of this finding.
- **Wrong, ITA-127-9-SAB.statement (Pattern 95):** the tail beginning “The typed formula states the definition’s formula” describes the encoding and where descriptions were stored, not the statutory rule. The separately named s. 127(18)–(20) gap and s. 257 nil floor are retained as legal scope notes.
- **Contestable, ITA-127-7.kind:** “the trust may … designate” can be classified as permission under the rule-shape definition, while the legal effect of reallocating the credit supports a power reading. Prior reviewers disagreed; the quoted evidence does not resolve the taxonomy boundary.
- **Wrong, ITA-127-13.statement and conditions:** both omit the transferor-payment deadline, the alternative amount added to the transferor’s pool, and the nil deeming on excess agreements. EN: “is paid by the transferor on or before the day that is 180 days” and “or (B) an amount added because of this subsection”; FR: « est payée par le cédant au plus tard le cent-quatre-vingtième jour » and « soit à un montant ajouté, par l’effet du présent paragraphe ».
- **Wrong, ITA-127-27.conditions:** omit the qualified-expenditure and investment-tax-credit inclusion predicates. EN: “was a qualified expenditure” and “is included … in computing the taxpayer’s investment tax credit”; FR: « représente une dépense admissible » and « est comprise … dans le calcul du crédit d’impôt à l’investissement ».
- **Wrong, ITA-127-29.conditions:** omit the acquisition period, qualified-expenditure predicate and s. 127(13) agreement trigger. EN: “in any of the 10 preceding taxation years” / FR: « de l’une des dix années d’imposition précédentes »; EN: “the subject of an agreement made under subsection (13)” / FR: « a fait l’objet d’une convention conclue aux termes du paragraphe (13) ».
- **Wrong, ITA-127-34.conditions:** omit the paragraph (a) acquisition circumstance. EN: “acquired by the purchaser in circumstances described in subsection (33)”; FR: « acquis par l’acheteur dans les circonstances visées au paragraphe (33) ».
- **Wrong, ITA-127.1-1.conditions:** omit the excluded return types. EN: “other than a return filed under subsection 70(2) or 104(23), paragraph 128(2)(f) or subsection 150(4)”; FR: « à l’exception d’une déclaration de revenu produite en vertu des paragraphes 70(2) ou 104(23), de l’alinéa 128(2)f) ou du paragraphe 150(4) ».
- **Escalated bilingual divergence, ITA-127.1-2-01.statement/formula:** EN A excludes current-nature expenditures (“other than expenditures of a current nature”), leaving the capital branch; FR A excludes capital expenditures (« sauf une dépense en capital »), leaving the non-capital branch. C is non-capital in both versions. The rule discloses the conflict in conditions but follows English for A; the shared meaning and resulting refundable-credit allocation remain unresolved under *R. v. Daoust*.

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
