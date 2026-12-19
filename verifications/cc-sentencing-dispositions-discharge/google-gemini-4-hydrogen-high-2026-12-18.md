# Verification run: cc-sentencing-dispositions-discharge, cross-family judge, Google Gemini

- **Block:** `cc-sentencing-dispositions-discharge` (Criminal Code, C-46, Part XXIII: ss. 730, 731, 731.1 and 732 — discharge, probation orders and intermittent sentences)
- **Statement hash:** `stmt-7f28dbe9` (from `docs/rules-blocks.json` on `main`, claim issue `#1280`)
- **Layer:** `cross-family-judge` (Layer 4). `docs/rules-blocks.json` on `main` records the prior run as `"Separate OpenAI Codex GPT-6 family run, same family as the drafter"`, and this judge is `Google Gemini`.
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen (High)` runner + isolated fresh runner subagent for borderline calls)
- **Same family as drafter?** No
- **Date:** 2026-12-18
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, Criminal Code (`C-46`) `eng/acts/C-46.xml` (`sha256: acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and `fra/lois/C-46.xml` (`sha256: b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`; applicable interval `[2019-12-18, open)` at the pinned consolidation (`s. 731(3.1)` is a repealed placeholder `[Repealed, 1997, c. 17, s. 1]` and properly excluded).
- **Scope:** 17 of 17 rules, 136 of 136 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`) in `results/cc-sentencing-dispositions-discharge-rules.json`, judged blindly against both official EN and FR XML texts before inspecting prior runs' raw verdicts.
- **Corporate/statutory intersections:** No CBCA or provincial Securities Act intersection identified; this block concerns only the Criminal Code.

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: PASSED (`0 fault(s) moved to the table class`)
- `python3 tools/check_counts.py`: PASSED (`counts.json` agrees with every recountable CSV)
- `python3 tools/rules_cc-sentencing-dispositions-discharge.py`: PASSED (`17 rules (1 definitions; kinds: {'applicationGate': 1, 'definition': 1, 'duty': 2, 'permission': 4, 'power': 7, 'prohibition': 1, 'saving': 1}), 12 override edges (3 resolved inside the block, 9 marked unencoded), 2 defLinks, 36 prose conditions, 3 combination theorems, 6 golden theorems`, `all quote, override-words and section checks pass`)
- `lake env lean CaLaw/Rules/SentencingDischarge.lean`: exited 0 (`0 sorry`, `0 native_decide` in `CaLaw/` and `Rules/`)
- `python3 tools/accounting.py --rules results/cc-sentencing-dispositions-discharge-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: PASSED (`accounting: 17 rules, 0 unaccounted items`)
- `python3 tools/comparators.py --rules results/cc-sentencing-dispositions-discharge-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`comparators`, `boundary`, and `properties` are `not-applicable` in the registry for this prose-only block)

## Counts

- **Raw field verdicts:** `130 ok`, `3 wrong`, `0 missing`, `3 contestable` of `136` fields (`12` of `17` rules `ok` on all `8` fields).
- **By field (`ok` / `wrong` / `missing` / `contestable`):**
  - `kind`: `16 / 1 / 0 / 0`
  - `actor`: `15 / 0 / 0 / 2`
  - `statement`: `17 / 0 / 0 / 0`
  - `conditions`: `14 / 2 / 0 / 1`
  - `amounts`: `17 / 0 / 0 / 0`
  - `formula`: `17 / 0 / 0 / 0`
  - `overrides`: `17 / 0 / 0 / 0`
  - `defLinks`: `17 / 0 / 0 / 0`

## Defects and contestable findings (6)

### Wrong (3)

1. **`CC-730-2 / kind`** (`applicationGate` -> should be `saving` or `definition`): Under `docs/rule-shape.md`, `applicationGate` is for a provision that `"fixes when another rule applies"` (e.g., `DIV-83-2.2` gating `s. 83(2.1)`). Section 730(2) does not gate another rule's application; its operative clause states `"the appearance notice, summons, undertaking or release order issued to, given or entered into by the accused continues in force, subject to its terms, until a disposition in respect of the accused is made under subsection (1)"` (FR: `"demeure en vigueur, sous réserve de ses dispositions, jusqu'à ce qu'une décision soit rendue à son égard en vertu du paragraphe (1)"`), preserving the continuing status/force of an existing Part XVI instrument (`saving`, matching `CC-672.46-1` and `CC-732.2-2-A`, or `definition` fixing temporal legal status).
2. **`CC-732-1B / conditions`**: Two anchored defects:
   - `conditions[2]` states `"Two alternatives govern the timing"`, flipping the conjunctive connective in EN (`"when not in confinement during the period that the sentence is being served and, if the court so orders, on release from prison after completing the intermittent sentence"`) and FR (`"pendant toute période où il purge sa peine hors de la prison et de s'y conformer dès sa sortie de prison"`) into disjunction/`alternatives` (Error Patterns 37/51) and contradicting `statement`'s `"also"`.
   - `conditions` omits the prerequisite that the sentence is ordered served intermittently under `s. 732(1)(a)` (`"order (a) that the sentence be served intermittently ...; and (b) ... after completing the intermittent sentence"` / FR `"ordonner : a) ...; b) ... hors de la prison"`), mentioning `"the intermittent sentence"` only incidentally inside `conditions[2]`.
3. **`CC-732-2 / conditions`**: `conditions[1]` states `"The offender gives notice to the prosecutor."`, omitting the explicit prior-notice timing requirement in FR `"À la condition d'en informer au préalable le poursuivant"` (`"au préalable"` = beforehand/in advance) and EN's condition-precedent phrasing `"on giving notice to the prosecutor, apply"`.

### Contestable / escalations (3)

1. **`CC-730-2 / actor`**: The grammatical subject of `"continues in force"` (`"demeure en vigueur"`) is `"the appearance notice, summons, undertaking or release order"`, while the custody exception belongs to `"the court, judge or justice"` (`"le tribunal, le juge ou le juge de paix"`). Naming `"the accused subject to the appearance notice, summons, undertaking or release order"` as sole `actor` is contestable against `"the Act"` (under `saving`/`definition`) or naming both accused and court/judge/justice.
2. **`CC-730-4A / conditions`**: `conditions[2]` paraphrases `"at any time when it may take action under that subsection"` (`"à tout moment où il peut prendre une mesure en vertu de ce paragraphe"`) strictly via the timing triggers in `s. 732.2(5)(a)–(c)`, without addressing or flagging whether `s. 730(4)` also inherits `s. 732.2(5)`'s procedural prerequisites (`"on application by the prosecutor, require the offender to appear before it and, after hearing the prosecutor and the offender"` / `"à la demande du poursuivant, ordonner au délinquant de comparaître devant lui et, après audition du poursuivant et du délinquant"`).
3. **`CC-731.1-2 / actor`**: Neither EN (`"For greater certainty, a condition of a probation order referred to in paragraph 732.1(3)(d) does not affect the operation of section 109 or 110"`) nor FR (`"Il est entendu que l'adjonction de la condition visée à l'alinéa 732.1(3)d) à une ordonnance de probation ne porte pas atteinte à l'application des articles 109 ou 110"`) names `"the court assessing the effect of a probation order"`. Narrowing this actorless statutory saving to that actor is contestable against `"the Act"` or `"any court or authority applying section 109 or 110"`.

## Definition closure & gap calls

- **Linked from `dependsOn`:** `CC-2-ORG` (`organization`, linked on `CC-730-1`) and `CC-2-AG` (`Attorney General`, linked on `CC-730-3B`).
- **Named unencoded closure gaps (`s. 2` and `s. 716`):** `accused`, `court`, and `fine` (`s. 716`, now encoded in sibling block `cc-sentencing-procedure-commencement`, outside this block's declared `dependsOn`); `appearance notice`, `justice`, `offender` (`contrevenant`, while Part XXIII uses `délinquant`), `person`, `prison`, `prosecutor`, `release order`, `summons`, and `undertaking` (`s. 2`, outside `dependsOn`).
- **External referenced provisions outside block closure:** `Part XVI` (ss. 493–529.5), `s. 109`, `s. 110`, `s. 732.1(3)(d)`, `s. 732.2(5)`, and `s. 733.1`.

## Comparison with prior runs

Prior run in `verifications/cc-sentencing-dispositions-discharge/steward-second-reading-final-2026-12-16.json` (same-family OpenAI Codex GPT-6 second reading, post-fix): judged `136 of 136` fields `ok` across `kind, actor, statement, conditions, overrides, quote, formula, defLinks` (evaluating `amounts` via golden checks rather than as a separate field). After writing our blind verdicts, comparison shows **6 field-level disagreements** (`CC-730-2/kind`, `CC-730-2/actor`, `CC-730-4A/conditions`, `CC-731.1-2/actor`, `CC-732-1B/conditions`, `CC-732-2/conditions`) where this cross-family run judged `wrong` (`3`) or `contestable` (`3`) and the prior same-family final run judged `ok`. The prior run already checked both English and French. This run supplies the deferred Layer 4 cross-family judgement; its six disagreements remain open for third-family adjudication.

## Not checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom line

130 of 136 fields are sound (with bilingual divergences in ss. 730(1), 730(4)/732.2(5)(a), 731(1), 732(1), 732(2), and 732(3) explicitly documented in the rule data), while 3 `wrong` defects (`CC-730-2/kind`, `CC-732-1B/conditions`, `CC-732-2/conditions`) and 3 `contestable` escalations (`CC-730-2/actor`, `CC-730-4A/conditions`, `CC-731.1-2/actor`) require a separate fix/adjudication PR. No rules were edited by this verification run.
