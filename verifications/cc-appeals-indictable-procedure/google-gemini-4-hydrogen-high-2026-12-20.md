# cc-appeals-indictable-procedure: cross-family verification, 2026-12-20

- **Block:** `cc-appeals-indictable-procedure` (*Indictable offence appeals: procedure*, Criminal Code Part XXI, ss. 679 to 685)
- **Claim issue / Statement hash:** `#1378` / `stmt-e0f39e28` (verified in `docs/rules-blocks.json`)
- **Layer:** `cross-family-judge` (Layer 4)
- **Reviewer of record:** lawyer agent, `Google Gemini` (Gemini 4 Hydrogen High runner, with isolated `Orchestrator (Neon)` advisor on 7 hard statutory/rule-shape calls)
- **Same family as drafter?** No. `docs/rules-blocks.json` on `main` (`verifications[0].who`) records the drafter as `Anthropic Claude (claude-opus-5-5)`.
- **Date:** `2026-12-20`
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English `src-data/laws-lois-xml/eng/acts/C-46.xml` (`sha256: acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French `src-data/laws-lois-xml/fra/lois/C-46.xml` (`sha256: b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date 2026-07-18`, `lims:current-date 2026-07-21`.
- **Applicable interval:** `[2026-07-15, open)` at pinned `pit-date 2026-07-18` (ss. 679, 682–685 in force across `2003-01-01` to `2019-12-18`; s. 680(1) amended by `2026, c. 11, s. 34.1` `inforce-start-date 2026-07-15`; s. 681 repealed `1991, c. 43, s. 9` and properly unencoded).
- **Scope:** All 52 rules, all 8 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`) — 416 rule-fields total, checked field-by-field against official English and French XML.
- **Raw verdicts:** [google-gemini-4-hydrogen-high-2026-12-20.json](google-gemini-4-hydrogen-high-2026-12-20.json)

## Verdict Summary

| Field | ok | wrong | missing | contestable |
| --- | --- | --- | --- | --- |
| `kind` | 52 | 0 | 0 | 0 |
| `actor` | 52 | 0 | 0 | 0 |
| `statement` | 48 | 0 | 0 | 4 |
| `conditions` | 45 | 1 | 0 | 6 |
| `amounts` | 52 | 0 | 0 | 0 |
| `formula` | 52 | 0 | 0 | 0 |
| `overrides` | 46 | 2 | 1 | 3 |
| `defLinks` | 52 | 0 | 0 | 0 |
| **Total** | **399** | **3** | **1** | **13** |

### Defects (`wrong` and `missing`)

1. **`CC-682-2.overrides` (`wrong`), `CC-682-2-d.overrides` (`wrong`), and `CC-682-2-DISPENSE.overrides` (`missing`)** — Anchored to `"except in so far as it is dispensed with by order of a judge of that court"` (FR: `"sauf dans la mesure où dispense en est accordée par ordonnance d’un juge de ce tribunal"`). Under `docs/rule-shape.md` (`"target: the provision designation overridden"`, `"The edge sits on the provision whose text contains the words, never on the provision they describe"`) and `docs/lawyer-agent.md` Step 5 (`"points the way the words point"`), the dispensing power (`CC-682-2-DISPENSE`) overrides/relieves the furnishing duties (`CC-682-2` at `"682(2)"` and `CC-682-2-d` at `"682(2)(d)"`). Instead, `CC-682-2-DISPENSE` has `overrides: []` while both duties carry reversed `exception -> "682(2)"` edges (and `CC-682-2-d` quotes closing words from s. 682(2) rather than `(2)(d)`).
2. **`CC-683-3.conditions` (`wrong`)** — Anchored to `"any powers not mentioned in subsection (1) that may be exercised by the court on appeals in civil matters, and may issue any process that is necessary to enforce the orders or sentences of the court"` (FR repeats subject + modal: `"et elle peut décerner"`). Putting `"the powers are not mentioned in s. 683(1) and may be exercised by the court on appeals in civil matters"` and `"the process issued is necessary to enforce the orders or sentences of the court"` as unqualified sibling elements in one conjunctive `conditions` list falsely makes both required simultaneously across two independent powers (Patterns 43 and 67).

### Contestable / Escalated Fields

1. **`CC-683-3.statement` (`contestable`)** — Bundles two independent powers (residual civil-appeal powers and enforcement-process power) in one rule, straining `docs/rule-shape.md`'s `"one operative statement"` rule; splitting into two `power` rules resolves both `statement` and `conditions`.
2. **`CC-679-7.overrides` & `CC-679-8.overrides` (`contestable`)** — Both carry `subjectTo -> "679"` (`targetEncoded: false`) even though every live subsection of s. 679 (`679(1)(a)`–`679(10)`) is encoded inside this slice (`docs/rule-shape.md` Marked Gaps #1; Pattern 80). `CC-679-7`'s `"679(1)(a)"` edge also quotes `"as though that person were an appellant..."` rather than `"this section applies"`.
3. **`CC-682-2.conditions`, `CC-682-2-d.conditions`, `CC-682-2-DISPENSE.conditions` (`contestable`)** — Each imports `"an appeal is taken or an application for leave to appeal is made under Part XXI"` from s. 682(1) without attribution, though s. 682(2) omits `"application for leave to appeal"` and `(2)(d)` refers only to `"a ground for the appeal"`.
4. **`CC-683-3-COSTS.overrides` (`contestable`)** — Whether `"but no costs shall be allowed..."` (`"mais aucuns frais ne peuvent être accordés..."`) requires an `exception` edge to `"683(3)"` targeting `CC-683-3` or is adequately handled as a standalone prohibition + condition 4 on `CC-683-3`.
5. **`CC-683-6.statement` & `CC-683-6.conditions` (`contestable`, Layer 6 escalation)** — EN `"any order it makes under subsection (5)"` restricts revocation to orders made by the court of appeal itself, whereas FR `"une ordonnance rendue en vertu du paragraphe (5)"` covers any s. 683(5) order (including single-judge orders under s. 683(5) `"that court, or a judge of that court"`). Encoding `"the order was made by the court of appeal under s. 683(5)"` silently adopts EN without recording the FR divergence (`docs/lawyer-agent.md` Steps 7 & 11).
6. **`CC-685-1-REFER.statement`, `CC-685-1-REFER.conditions`, `CC-685-1-DISMISS.statement`, `CC-685-1-DISMISS.conditions` (`contestable`, Layer 6 escalation)** — Treating FR `"un avis d’appel d’une condamnation"` (`"against a conviction"`) as settled *R. v. Daoust* shared meaning over EN `"a notice of appeal"` ignores both Part XXI's s. 673 definition (`"sentence, peine ou condamnation"` = `"sentence"`, while s. 675(1)(a) uses `"déclaration de culpabilité"` for `"conviction"`) and *Daoust* Step 2 appeal symmetry with Crown acquittal appeals on a question of law alone under s. 676(1)(a) (echoed by party-neutral `"respondent"` / `"intimé"` in s. 685(1)).

## Disagreements with Prior Runs

Prior runs (`verifications/cc-appeals-indictable-procedure/second-reading-2026-12-17.md`, same-family Anthropic Claude; and `openai-codex-gpt-6-luna-2026-12-17.json`, Layer 5 OpenAI Codex) closed with 0 remaining defects (`wrong: 0, missing: 0, contestable: 0` in the Codex run), and the second-reading summary explicitly left `CC-682-2` overrides, `CC-683-6` EN/FR scope, and `CC-685-1` shared meaning untouched. This run disagrees on the **17 non-`ok` fields** listed above (`3 wrong`, `1 missing`, `13 contestable` across 10 rules):

- `CC-682-2.overrides` (`wrong` vs prior `ok`), `CC-682-2-d.overrides` (`wrong` vs prior `ok`), `CC-682-2-DISPENSE.overrides` (`missing` vs prior `ok`)
- `CC-683-3.conditions` (`wrong` vs prior `ok`), `CC-683-3.statement` (`contestable` vs prior `ok`)
- `CC-679-7.overrides`, `CC-679-8.overrides` (`contestable` vs prior `ok`)
- `CC-682-2.conditions`, `CC-682-2-d.conditions`, `CC-682-2-DISPENSE.conditions` (`contestable` vs prior `ok`)
- `CC-683-3-COSTS.overrides` (`contestable` vs prior `ok`)
- `CC-683-6.statement`, `CC-683-6.conditions` (`contestable` vs prior `ok`)
- `CC-685-1-REFER.statement`, `CC-685-1-REFER.conditions`, `CC-685-1-DISMISS.statement`, `CC-685-1-DISMISS.conditions` (`contestable` vs prior `ok`)

**Earlier runs' not-checked items covered:** Like prior runs, this run checked the official French version for all 52 rules (and cross-checked `s. 673`, `s. 675`, `s. 676`, `s. 2`, and `C-46.xml` `RelatedProvs`/`RecentAmendments` for `s. 680(1)`'s `2026-07-15` amendment); the other four fixed-menu items remain unchecked.

## Mechanical Checks

- `python3 tools/rules_cc-appeals-indictable-procedure.py`: `C-46 cc-appeals-indictable-procedure: 52 rules, 22 override edges (7 encoded, 15 unencoded), 0 definition links, 0 typed formulas, rendered CcAppealsIndictableProcedure.lean` — `all quote, override-words, section, defLink, amount, formula and golden-value checks pass`.
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only)`.
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED`.
- `python3 tools/accounting.py --rules results/cc-appeals-indictable-procedure-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: 52 rules, 1 flagged item (`CC-683-7 [overrides/T1] trigger 'subject to'`), independently confirmed non-defect (`"is subject to a release order"` / `"est visé par une ordonnance"` describes offender status, not an override).
- `comparators.py` / `boundary.py`: `not-applicable` (0 typed formulas).
- `grep -rn "sorry\|native_decide" CaLaw/ Rules/`: 0 matches.
- `$LEANLAWBAR_LAKE_SHIM env lean CaLaw/Rules/CcAppealsIndictableProcedure.lean` & `lake build CaLaw`: exited 0.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

`399 ok / 3 wrong / 1 missing / 13 contestable` across 52 rules (416 fields). All Layer 0–2 mechanical checks pass (with the `CC-683-7` accounting flag confirmed non-defect), while Layer 4 cross-family judging finds 3 structural encoding errors (`CC-682-2`/`CC-682-2-d` reversed dispensation `exception` edges and `CC-683-3` falsely conjunctive `conditions`), 1 missing dispensation `overrides` edge (`CC-682-2-DISPENSE`), and 13 contestable/escalation points (notably Layer 6 bilingual adjudications on `CC-683-6` and `CC-685-1`). Rules were not edited in this verification-only PR.
