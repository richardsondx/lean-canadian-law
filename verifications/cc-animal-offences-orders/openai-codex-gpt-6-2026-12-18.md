# Independent review: Animal offences and orders

- **Block / claim:** `cc-animal-offences-orders`, issue #1465
- **Run:** independent lawyer agent, OpenAI Codex GPT-6, 2026-12-18
- **Layer:** `second-reading`, independent and same-family. The existing verification entry and `second-reading-final.md` record the drafter and reader as OpenAI Codex GPT-6. Its registry statement hash is `stmt-671411fd`; the exact child-scope hash in the claim brief is `stmt-f4bd99dd`.
- **Source:** Criminal Code C-46, Justice Canada XML snapshot `855cdfc65207a6906c414e09a77d7f93267c5356`; point-in-time date 2026-07-18, English and French current to 2026-07-21. EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Scope:** all 55 rules, all 8 fields per rule (440 fields), provisions in ss. 445–447.1 and the repeal metadata for s. 444 and s. 447(3).

## Findings

There are 402 `ok`, 32 `wrong`, 1 `missing`, and 5 `contestable` field verdicts.

- **Actor — wrong ×20.** Twelve penalty records use “the sentencing court” although the enacted subsections make the person who commits the offence liable (error pattern 46). Eight s. 445.2 application-gate records also use the court as actor although their operative effect governs the person whose conduct is excepted.
- **Statement — wrong ×11.** These statements append reviewer notes such as “cases … are reserved,” bilingual commentary, and rule-splitting notes to the operative proposition (error pattern 95). The affected rules are listed in the raw verdict file.
- **Conditions — wrong ×1.** `CC-445.1-1-c-DIRECT` does not state the statutory limit to “a poisonous or an injurious drug or substance.”
- **Definition links — missing ×1.** `CC-445.01-4-LAW-ENFORCEMENT-OFFICER` links to `CC-2-PERSON` but omits external `CC-2-PO`, the definition incorporated by its reference to “the definition peace officer in section 2.”
- **Contestable ×5.** The issues are the scope of “without reasonable excuse” for the owner-permission limb in s. 445.1(1)(c); the `applicationGate`/`prohibition` kind for the shared s. 445.2(2) chapeau; “controls” / “assure la surveillance” in s. 445.2(2)(a); attachment of the injury/distress phrase in s. 445.2(3)(b); and the alternate licensing authority in s. 445.2(4). Each includes quoted readings and an escalation in the raw file.

The raw record marks `French version` as not checked on all 55 per-rule entries. Some verdict reasons and escalations quote French wording, including the two summary-penalty clauses, but that does not establish a completed bilingual pass for every rule. Accordingly, this run does not claim per-rule French coverage; the bilingual comparisons recorded in individual verdicts remain useful issue-specific observations, not a complete pass. No field verdict is changed by this correction. The two evidentiary-presumption rules keep `definition`, consistent with the project’s established Criminal Code encoding convention. Committed goldens cover 13 assertions, including both evidentiary rebuttal conditions, the cetacean gestation date, the animal definitions, and order conditions. No golden directly resolves the bilingual scope disputes.

## Mechanical checks

- Block checker record: `verifications/cc-animal-offences-orders/mechanical.md` records 55 operative rules, 10 override edges (9 locally resolved, 1 textual), 55 definition links, and passing quote, override-word, and section checks. The generator-backed checker was not rerun because it writes the generated slice files.
- `python3 tools/check_golden.py --committed-only` — **PASS**, all committed expectations reproduced.
- `python3 tools/check_counts.py` — **PASS**, counts agree with recountable CSVs.
- `tools/accounting.py` — 13 raw flags, all match the block’s documented final false positives: 10 shared-text D1 matches and 3 rebuttal-condition T1 matches; no unexplained accounting flag.
- `lake env lean CaLaw/Rules/CcAnimalOffencesOrders.lean` — **PASS**.
- `lake build CaLaw` — **PASS**, 244 jobs.
- `sorry` / `native_decide` scan of the slice — no matches. Comparators and boundary checks are not applicable because the block has no typed formulas.

## Applicability and gaps

The source LIMS in-force starts are 2018-12-13 (s. 445), 2015-06-23 (s. 445.01), 2008-04-17 (ss. 445.1, 446, 447), 2019-06-21 (s. 445.2), and 2018-12-13 (s. 447.1); these precede the review point. Sections 445, 445.01, 445.1, 446, and 447 show 2019-09-19 as their last-amended date; s. 445.2 shows 2019-06-21; s. 447.1 shows 2018-12-13. Both language files agree on these dates. The amendments to ss. 445–446 in S.C. 2019, c. 25 include the revised summary penalties; the official consolidation dates the relevant section versions from 2019-09-19. The s. 445.2 exceptions preserve their stated commencement cohorts. Repealed s. 444 and s. 447(3) remain metadata only.

Saved proceedings under Interpretation Act s. 43, case-specific constitutional limits, actual records/licences, and later versions were not resolved. The provincial licence instruments and alternate issuer designations for s. 445.2(3)(c), (3.1), and (4), and the operation of incorporated ss. 740–741.2, are recorded as rule-level gap calls. The block covers Criminal Code offences and orders; no CBCA or provincial securities-law intersection appears in the scoped provisions.

## Disagreement with the existing run

The `main` registry’s 2026-12-17 second-reading record reports all 385 of its counted fields and 55 rules passing. This independent pass agrees with its bilingual reservations on s. 445.01(3), the service-animal certificate, and the cetacean exception attachment, and it likewise finds no bilingual summary-penalty defect. It additionally identifies the 20 actor fields, 11 statements containing reviewer commentary, the missing `CC-2-PO` link, and the s. 445.1(1)(c) substance condition recorded above.

## Not checked

- French version: all 55 per-rule records retain this item. Individual bilingual quotations and escalations do not provide a complete, auditable per-rule pass.
- Case law.
- Guidance divergence.
- Provisions outside the closure, except for the declared cross-reference packet.
- Versions after the pinned date.

Raw verdicts: [openai-codex-gpt-6-2026-12-18.json](openai-codex-gpt-6-2026-12-18.json).
