# Cross-family verification: Animal offences and orders

- **Block / claim:** `cc-animal-offences-orders`, issue #1465
- **Run:** Independent cross-family lawyer agent, `Google Gemini`, 2026-12-21
- **Layer:** `cross-family-judge` (`docs/rules-blocks.json` on `main` records the drafter's family as **OpenAI Codex GPT-6 family** in `verifications[0].who`; `Google Gemini` is a different model family).
- **Statement hash:** `stmt-671411fd` (child scope hash `stmt-f4bd99dd`)
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code `C-46` EN and FR XML; `lims:pit-date="2026-07-18"`, `lims:lastAmendedDate="2026-07-18"`, `lims:current-date="2026-07-21"`.
- **Scope:** 55 rules × 8 fields = **440 fields** (Part XI, ss. 445–447.1; repeal metadata for ss. 444 and 447(3)).
- **Raw verdict file:** [google-gemini-2026-12-21.json](google-gemini-2026-12-21.json) (`sha256: 5795ee9404bd5ab881986658ce3564e0ee3b6376e43f794651a7976e05bcd1b1`)

## Findings

Totals across 440 fields: **431 `ok`, 0 `wrong`, 3 `missing`, 6 `contestable`**, **2 escalations**. All quotes were verified verbatim against official EN `C-46.xml` (0 failures).

- **`defLinks` — `missing` ×2 (Pattern 18)**
  - `CC-445.01-4-LAW-ENFORCEMENT-OFFICER`: directly references `"the definition peace officer in section 2"` / `"la définition de agent de la paix à l’article 2"`, and `CC-2-PO` exists in the repo (`CaLaw/Rules/CcAssaults.lean`, `CcPropertyInstruments.lean`), yet `defLinks` carries only `["CC-2-PERSON"]`.
  - `CC-445.2-2`: the chapeau states `"every person commits an offence who"`, yet `defLinks` is `[]` (omits `CC-2-PERSON`, unlike child rules `CC-445.2-2-a`, `-b`, and `-c`).
- **`conditions` — `missing` ×1, `contestable` ×2**
  - `CC-445.1-1-c-DIRECT` (`missing`): `conditions[1]` omits the statutory qualifier `"a poisonous or an injurious drug or substance"` (`"une drogue ou substance empoisonnée ou nocive"`), referring only to `"a substance described in paragraph (1)(c)"`.
  - `CC-445.1-1-c-PERMISSION` (`contestable`): `conditions[1]` refers to `"the administration described in paragraph (1)(c)"` without spelling out `"poisonous or an injurious drug or substance"`.
  - `CC-445-1-b` (`contestable`): `conditions[2]` paraphrases `"places poison in such a position that it may easily be consumed"` as `"places the hazard ... readily consumed"`.
- **`statement` — `contestable` ×1**
  - `CC-445.1-1-c-DIRECT`: uses `"a substance of the kind prohibited in paragraph (1)(c)"` rather than naming `"poisonous or injurious drug or substance"` directly.
- **`overrides` — `contestable` ×3**
  - `CC-445.1-3`, `CC-445.1-4`, `CC-446-3`: rebuttable evidentiary presumptions (`"is, in the absence of any evidence to the contrary, proof"`) carry `overrides: []` and are flagged by `tools/accounting.py` (`T1: 'in the absence of'`). Defensible under the pilot convention because no other provision is overridden, but flagged `contestable` for whether a `deeming` edge should record the presumption.

### Escalations (2)

1. **`CC-445.1-1-c-PERMISSION` (`s. 445.1(1)(c)`):** Does `"without reasonable excuse"` / `"sans excuse raisonnable"` apply to the owner-permission branch as well as direct administration?
2. **`CC-446-1-b-CARE` (`s. 446(1)(b)`):** Does `"wilfully"` / `"volontairement"` modify `"fails to provide"` / `"omet de lui fournir"` as well as `"neglects"` / `"néglige"`?

## Mechanical checks

- `python3 tools/check_golden.py --committed-only` — **PASS**.
- `python3 tools/check_counts.py` — **PASS**.
- `python3 tools/rules_cc-animal-offences-orders.py --check` — **PASS** (55 rules, 10 edges [9 resolved, 1 unencoded], 55 definition links, 97 prose conditions, 10 combinations, 13 golden theorems; all quote, override-words, and section checks pass).
- `python3 tools/accounting.py --rules results/cc-animal-offences-orders-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — 55 rules, 13 raw unaccounted items (9 shared-subsection/paragraph D1 false positives; 1 chapeau D1 false positive on `CC-445.2-2`; 3 T1 `'in the absence of'` flags on `CC-445.1-3`, `CC-445.1-4`, `CC-446-3`).
- `python3 tools/comparators.py --rules results/cc-animal-offences-orders-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml` — **not-applicable** (0 formula rules, 0 unaccounted items).
- `lake env lean CaLaw/Rules/CcAnimalOffencesOrders.lean` — **PASS** (exit 0).

## Bilingual pass (*R. v. Daoust*) and steering notes

A complete per-rule bilingual pass was executed against `src-data/laws-lois-xml/fra/lois/C-46.xml` (`lims:pit-date="2026-07-18"`), so `French version` is **not** in `notChecked`. The block accurately discloses the bilingual divergences on ss. `445.01(3)`, `445.01(4)` (`service animal`), `445.2(2)(a)`, `445.2(4)`, `446(1)(b)`, and `447.1(1)(a)`. Additionally noted: FR `446(1)(a)` uses `"blessure ou lésion"` while FR `446(3)` uses `"dommages ou des blessures"` (EN uses `"damage or injury"` in both).

**Steering note (CBCA / Securities Acts):** Criminal Code ss. 444–447.1 have no direct intersections with the CBCA or provincial Securities Acts (`CC-447.1-1-b` links `CC-2-ORGANIZATION` only as a potential animal-care payee).

## Against prior runs (compared only after blind verdicts were written)

- **Convergences with 2026-12-18 OpenAI Codex GPT-6 second reading:** Both independently caught `CC-445.01-4-LAW-ENFORCEMENT-OFFICER` missing `CC-2-PO`, `CC-445.1-1-c-DIRECT` omitting `"poisonous or an injurious drug or substance"` in `conditions`, and the `s. 445.1(1)(c)` `"without reasonable excuse"` escalation.
- **Disagreements:**
  - `actor` ×20 (Codex: `wrong`; Gemini: `ok`): Codex objected to `"the sentencing court"` / `"the court determining guilt"` on 12 penalty rules and 8 `s. 445.2` gates. Gemini accepts them as intelligible institutional actors under the schema while noting the statutory grammatical subject.
  - `statement` ×11 (Codex: `wrong` for reviewer/bilingual commentary; Gemini: `ok`, with `CC-445.1-1-c-DIRECT` marked `contestable`): Gemini treated inline bilingual-reserve notes as transparency rather than encoding errors.
  - Additional Gemini calls not flagged by Codex: `CC-445.2-2` (`defLinks`: `missing` `CC-2-PERSON`), `CC-445-1-b` (`conditions`: `contestable`), `CC-445.1-1-c-PERMISSION` (`conditions`: `contestable`), and `CC-445.1-3`/`CC-445.1-4`/`CC-446-3` (`overrides`: `contestable` on T1 `'in the absence of'`).
- **Earlier run's `notChecked` item covered here:** `French version` (complete per-rule pass against `C-46.xml`).

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`
