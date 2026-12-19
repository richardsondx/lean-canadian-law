# Second Reading Verification Summary: `cc-attendance-evidence-b`

- **Block:** `cc-attendance-evidence-b` (`Attendance evidence B`, Criminal Code ss. 714–714.8)
- **Claim issue:** `#1384`
- **Statement hash:** `stmt-bb984339` (from claim issue `#1384` and `docs/rules-blocks.json`; child brief hash `stmt-6c97da41`)
- **Layer:** `second-reading` (Layer 3; `upstream/main` does not record the drafter model family)
- **Model family and version:** OpenAI Codex GPT-6 (relay continuation; carried findings reviewed against the pinned packet)
- **Same family as drafter?** Yes. The `upstream/main` registry records the prior reviewer as OpenAI Codex GPT-6, the same family as the drafter.
- **Date:** `2026-12-18`
- **Source version:** Criminal Code (`C-46`) as consolidated `2026-07-22` (`lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`), `justicecanada/laws-lois-xml` snapshot `855cdfc65207a6906c414e09a77d7f93267c5356`, English and French:
  - EN: `src-data/laws-lois-xml/eng/acts/C-46.xml` (`sha256: acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, `in-force="yes"`)
  - FR: `src-data/laws-lois-xml/fra/lois/C-46.xml` (`sha256: b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`, `in-force="yes"`)
- **Applicability preflight:**
  - `s. 714`: `[2003-01-01, open-to-2026-07-21)` (`R.S., c. C-34, s. 642`; no repeal notice in EN or FR XML).
  - `ss. 714.2–714.8`: `[2019-09-19, open-to-2026-07-21)` (`S.C. 2019, c. 25, s. 290`, enacted `2019-06-21`, in force 90th day after royal assent under `s. 406`: `2019-09-19`).
  - `s. 714.1`: `[2023-01-14, open-to-2026-07-21)` (`S.C. 2019, c. 25, s. 290` as amended in EN `714.1(b)` by `S.C. 2022, c. 17, s. 44(E)`, enacted `2022-12-15`, in force 30th day after royal assent under `s. 79`: `2023-01-14`; immediate application to ongoing proceedings under `s. 76`).
- **Scope:** `11` of `11` rules (`CC-714`, `CC-714.1`, `CC-714.2-1`, `CC-714.2-2`, `CC-714.3`, `CC-714.4`, `CC-714.41`, `CC-714.5`, `CC-714.6`, `CC-714.7`, `CC-714.8`), `88` of `88` fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), full EN+FR bilingual pass (*R. v. Daoust*); `CaLaw/Rules/AttendanceEvidenceB.lean` and `CaLaw/Rules.lean` (`RemoteWitnessCond`) inspected for context. No rules or Lean files were edited.
- **Steering note:** No intersections with the CBCA or provincial Securities Acts (`s. 714` incorporates provincial superior-court civil practice and procedure for Part XXII commissioners).
- **Raw verdict file:** [`verifications/cc-attendance-evidence-b/openai-codex-gpt-6-2026-12-18.json`](openai-codex-gpt-6-2026-12-18.json)

---

## Mechanical Layers (Layers 0–2)

- `python3 tools/rules_cc-attendance-evidence-b.py`: `C-46 cc-attendance-evidence-b: 11 rules {'definition': 1, 'duty': 6, 'power': 3, 'saving': 1}; 7 edges (0 resolved, 7 marked unencoded); 0 definition links; 37 prose conditions; 6 combinations; 10 golden theorems` / `all quote, override-words and section checks pass`
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/accounting.py --rules results/cc-attendance-evidence-b-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 11 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-attendance-evidence-b-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (registry `comparators`, `boundary`, `properties`: `not-applicable`)
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/AttendanceEvidenceB.lean`: PASS (exit 0; acquired the Lake slot after queue wait).
- `"$LEANLAWBAR_LAKE_SHIM" build CaLaw`: PASS, all 250 jobs completed successfully.
- `grep -rnE 'sorry|native_decide' CaLaw/ Rules/`: clean (0 matches)
- Anchor check over raw verdicts JSON: `0` anchor failures (`10/10` non-`ok` fields verified verbatim against EN/FR XML)

---

## Defect Counts by Field and Class

- **Rules clean on all 8 fields:** `3` of `11` (`CC-714.4`, `CC-714.6`, `CC-714.8`)
- **Fields judged (`88`):** `78` `ok`, **`3` `wrong`**, **`1` `missing`**, **`6` `contestable`** (`0` anchor failures)

| Field | `ok` | `wrong` | `missing` | `contestable` | Rules affected |
|---|---:|---:|---:|---:|---|
| `kind` | 10 | 0 | 0 | 1 | `CC-714` (`contestable`) |
| `actor` | 10 | 1 | 0 | 0 | `CC-714` (`wrong`) |
| `statement` | 10 | 0 | 0 | 1 | `CC-714` (`contestable`) |
| `conditions` | 6 | 2 | 1 | 2 | `CC-714.2-2` (`wrong`), `CC-714.5` (`wrong`, with `[3]` `contestable`), `CC-714.41` (`missing`), `CC-714.1` (`contestable`), `CC-714.3` (`contestable`) |
| `amounts` | 11 | 0 | 0 | 0 | — (`CC-714.2-2` 10-day deadline tracked as prose-threshold debt) |
| `formula` | 11 | 0 | 0 | 0 | — |
| `overrides` | 9 | 0 | 0 | 2 | `CC-714.2-1` (`contestable`), `CC-714.7` (`contestable`) |
| `defLinks` | 11 | 0 | 0 | 0 | — (unencoded s. 2 `audioconference`/`videoconference` logged as gap calls) |

### Substantive Findings Summary

1. **`CC-714.actor` (`wrong`) / `kind` (`contestable`) / `statement` (`contestable`):**
   - `actor` (`"the court and commissioners acting under Part XXII"`) is under-inclusive: s. 714 governs `"the appointment of commissioners under this Part, the taking of evidence by commissioners, the certifying and return thereof and the use of the evidence in the proceedings"`, binding the **parties** and court officers as well as the court and commissioners (and if `kind` is `definition` per `docs/rule-shape.md`'s scope-provision convention, given the inanimate grammatical subject `"the practice and procedure ... shall, as far as possible, be the same"`, `actor` would be `"the Act"`).
   - `statement` omits `"Except where otherwise provided by this Part or by rules of court"` from the standalone text and converts the impersonal equivalence rule into an imperative (`"use..."`).
2. **`CC-714.2-2.conditions` (`wrong`) and `CC-714.5.conditions` (`wrong`, plus `[3]` `contestable`):**
   - Both rules place the **operative duty itself** inside `conditions`: `CC-714.2-2.conditions[1]` (`"Give notice at least 10 days before the witness is scheduled to testify to the court before which the evidence will be given and to the other parties."`) duplicates `statement`, whereas `RemoteWitnessCond.noticeDuty` in `CaLaw/Rules.lean` triggers solely on intention to call (`intendsToCallUnder714TwoOne`); `CC-714.5.conditions[2]` (`"Give the evidence under oath or affirmation..."`) similarly duplicates `statement` into `conditions` (introduced by the prior `B3` edit).
   - In addition, `CC-714.5.conditions[3]` asserts `"the shared reading uses the testimony instrument before the witness gives evidence"`, contradicting `CC-714.5.statement`'s own reservation (`"Situations turning on an oath or affirmation given at a different time or through a different instrument are reserved"`) and overlooking *R. v. Daoust* Step 2 tension with s. 714.5(b) (foreign local-law oaths taken before testifying or off-instrument).
3. **`CC-714.41.conditions` (`missing`):**
   - Carries only the technology-in-use trigger (`[0]`) and omits both explicit statutory constraints on the second-limb power (`"take any measure that the court considers appropriate in the circumstances to have the witness give evidence"` / FR `"qu’il estime indiquée dans les circonstances afin que le témoin puisse faire sa déposition"`), unlike sibling power rules `CC-714.1` and `CC-714.3` which lift appropriateness and factor limits into `conditions`.
4. **`CC-714.1.conditions` (`contestable`) and `CC-714.3.conditions` (`contestable`):**
   - `CC-714.1.conditions[8]` copies only EN s. 714.1(g) (`"to the parties from their inability to see the witness"` / `"witness would not be seen by them"`) without recording FR `"à une partie en raison de l’impossibilité de voir le témoin"`, which covers prejudice to any single party and impersonal inability (including the court / trier of fact) to see the witness.
   - `CC-714.3.conditions[8]` inherits that EN/FR divergence and copies `"If the contemplated order is for audioconference..."` unadapted from s. 714.1(g), even though s. 714.3 authorizes **receiving** foreign audioconference evidence rather than making an order and applies only to audioconference.
5. **`CC-714.2-1.overrides` (`contestable`) and `CC-714.7.overrides` (`contestable`):**
   - Both carry self-referential prose `exception` edges (`target: "duty to receive foreign videoconference testimony"` / `"default duty to pay the technology costs"`) marked `targetEncoded: false` for internal `"unless..."` provisos already recorded in `conditions`, contrary to `docs/rule-shape.md`'s convention (`targetEncoded: false` marks targets outside the slice) and reversing the target direction used in `CC-714`.

---

## Bilingual Pass (*R. v. Daoust*), Gap Calls, and Escalations

- **Bilingual pass (`11/11` provisions):**
  - `6` agree (`CC-714`, `CC-714.2-1`, `CC-714.4`, `CC-714.41`, `CC-714.6` [FR witness-centred vs EN evidence-centred, same legal effect], `CC-714.8`).
  - `2` diverge with clear shared meaning (`CC-714.2-2` EN scheduled-testimony anchor and `"other parties"` clarify FR `"préavis d’au moins dix jours"` / `"aux parties"`; `CC-714.7` EN `"costs associated with the use of the technology"` narrows FR `"coûts ainsi exposés"`).
  - `3` diverge and are escalated (`CC-714.1` and `CC-714.3` on s. 714.1(g) `"parties ... by them"` vs FR `"à une partie ... l’impossibilité de voir le témoin"`; `CC-714.5` on FR `"Avant de déposer ... au moyen de l’instrument utilisé pour sa déposition"` vs EN silence).
- **Gap calls (`12` across rules):**
  - Unencoded Criminal Code s. 2 definitions of `audioconference` (`CC-714.1`, `CC-714.3`, `CC-714.8`) and `videoconference` (`CC-714.1`, `CC-714.2-1`, `CC-714.8`) — absent from both `pilot-cc` and `cc-attendance-evidence-b` and omitted from block gap notes (contrasting with `day` in `CC-714.2-2`, which is displaced by contrary intention).
  - External Part XXII commissioner provisions (`ss. 709–713.1`, block `cc-attendance-evidence-a`), rules of court (`ss. 482, 482.1`, provincial superior-court civil rules), external statutes/sections applying or modifying `ss. 714.1–714.8` (`ss. 131, 136(1.1), 502.1(2)–(3), 683(2.2), 700.1, 708, 715.22, 810.21(2)`), `Canada Evidence Act` and foreign local oath formalities (`s. 714.5(b)`), and case-law standards (`"principles of fundamental justice"`, `"all the circumstances"`, and `s. 714.8` consent scope).
- **Escalations (`5`):**
  1. `CC-714`: `kind` (`duty` vs `definition` / procedural-incorporation rule) and `actor`.
  2. `CC-714.1`: s. 714.1(g) EN `"parties ... seen by them"` vs FR `"à une partie ... l’impossibilité de voir le témoin"`.
  3. `CC-714.2-1` (paired with `CC-714.7`): whether internal `"unless..."` provisos belong only in `conditions` or also carry self-targeting `exception` edges marked `targetEncoded: false`.
  4. `CC-714.3`: s. 714.1(g) bilingual scope and unadapted `"contemplated order"` wording in `conditions[8]`.
  5. `CC-714.5`: *R. v. Daoust* Step 1 vs Step 2 on whether FR `"Avant de déposer ... au moyen de l’instrument utilisé pour sa déposition"` binds routes `(a)` and `(b)` as `"the shared reading"` (`conditions[3]`) or stays reserved (`statement`).

---

## Disagreements with Prior Runs (`second-reading-final.md` and `second-reading-initial.md`)

In `verifications/cc-attendance-evidence-b/second-reading-final.md`, the same-family reviewer (`OpenAI Codex GPT-6`) reported `77/77` fields passing across `11` rules × `7` fields (treating `amounts`/`formula` as outside its table). This relay-continuation reading disagrees on **`10` fields across `8` rules**:

| Rule | Field | Our verdict | Prior final verdict | Basis of disagreement |
|---|---|---|---|---|
| `CC-714` | `kind` | `contestable` | `Pass` | Inanimate subject `"the practice and procedure ... shall ... be the same"` supports `definition` (procedural incorporation) alongside `duty`. |
| `CC-714` | `actor` | `wrong` | `Pass` | `"the court and commissioners acting under Part XXII"` omits parties and court officers governed by civil practice for taking, returning, and using commissioner evidence. |
| `CC-714` | `statement` | `contestable` | `Pass` | Omits opening `"Except where otherwise provided by this Part or by rules of court"` qualifier. |
| `CC-714.1` | `conditions` | `contestable` | `Pass` | `conditions[8]` adopts EN `"the parties from their inability to see the witness"` without FR `"à une partie ... l’impossibilité de voir le témoin"`. |
| `CC-714.2-1` | `overrides` | `contestable` | `Pass` | Prior `B1` fix left a self-targeting prose `exception` edge marked `targetEncoded: false` duplicating `conditions[2]`, opposite `CC-714`'s edge direction. |
| `CC-714.2-2` | `conditions` | `wrong` | `Pass` | `conditions[1]` (`"Give notice at least 10 days..."`) embeds the imperative duty inside `conditions` instead of only the intention-to-call trigger. |
| `CC-714.3` | `conditions` | `contestable` | `Pass` | `conditions[8]` retains unadapted `"contemplated order"` wording from s. 714.1(g) and its EN-only visual-prejudice scope. |
| `CC-714.41` | `conditions` | `missing` | `Pass` | Omits `"that the court considers appropriate in the circumstances"` and `"to have the witness give evidence"`. |
| `CC-714.5` | `conditions` | `wrong` | `Pass` | Prior `B3` fix inserted the imperative duty (`conditions[2]`) into `conditions`, and `conditions[3]` asserts FR's instrument/timing restriction as `"the shared reading"` while `statement` reserves those cases. |
| `CC-714.7` | `overrides` | `contestable` | `Pass` | Prior `B1` fix left a self-targeting prose `exception` edge marked `targetEncoded: false` duplicating `conditions[1]`, opposite `CC-714`'s edge direction. |

- **Earlier runs' not-checked items covered by this run:**
  - `second-reading-final.md` did not record a Lean or CI result; this run executed `rules_cc-attendance-evidence-b.py`, `accounting.py`, `comparators.py`, `check_golden.py --committed-only`, and `check_counts.py`; The targeted Lean check passed (exit 0).
  - `second-reading-final.md` reserved cases turning on the s. 714.5 bilingual timing/instrument asymmetry; this run specifically analyzed the internal clash between `CC-714.5.statement`'s reservation and `CC-714.5.conditions[3]`'s `"shared reading"` assertion under *R. v. Daoust* and filed Escalation #5.
  - Checked Criminal Code s. 2 definitions (`audioconference`, `videoconference`, `day`) and annual-statute commencement/transitional provisions (`S.C. 2019, c. 25, ss. 290, 406`; `S.C. 2022, c. 17, ss. 44(E), 76, 79`) in both English and French XML.

---

## Not Checked

- **French version:** Checked for all `11` encoded provisions (`R. v. Daoust` bilingual pass completed); French texts of unencoded Part XXII sections (`ss. 709–713.1`), s. 2 terms beyond `audioconference`/`videoconference`/`day`, and external referenced provisions outside the closure were not systematically audited.
- **Case law:** Outside the packet by design; needed for constitutional `"principles of fundamental justice"` (`s. 714.2(1)`), judicial weighing (`ss. 714.1`, `714.3`, `714.41`), `s. 714.8` consent scope, and resolution of the `s. 714.5` and `s. 714.1(g)` bilingual issues.
- **Guidance divergence:** None consulted (Criminal Code has no administrative guidance counterpart comparable to CRA folios).
- **Provisions outside the closure:** Part XXII commissioner provisions `ss. 709–713.1` (`cc-attendance-evidence-a`), rules of court (`ss. 482, 482.1`, provincial superior-court civil rules), external provisions referencing `ss. 714.1–714.8` (`ss. 131, 136(1.1), 502.1(2)–(3), 683(2.2), 700.1, 708, 715.22, 810.21(2)`), unencoded s. 2 definitions (`audioconference`, `videoconference`), and `S.C. 2022, c. 17, ss. 76–78.1`.
- **Versions after the pinned date:** Not checked (`lims:pit-date 2026-07-18`, `lims:current-date 2026-07-21`, consolidation `2026-07-22`, snapshot `855cdfc65207a6906c414e09a77d7f93267c5356`).

---

## Bottom Line

`cc-attendance-evidence-b` passes all mechanical Layers 0–2 cleanly (`0` quote/section/accounting/comparator errors, `10` golden theorems and the targeted `AttendanceEvidenceB.lean` Lean check passing), and `3` of `11` rules (`CC-714.4`, `CC-714.6`, `CC-714.8`) are clean across all `8` fields. However, this second-reading review identifies **`10` non-`ok` fields (`3` `wrong`, `1` `missing`, `6` `contestable`)** missed by the prior same-family second reading—most notably misplaced duty content inside `conditions` (`CC-714.2-2`, `CC-714.5`), an under-inclusive `actor` on `CC-714`, omitted second-limb limits on `CC-714.41.conditions`, an unresolved *R. v. Daoust* clash in `CC-714.5` and `s. 714.1(g)` (`CC-714.1`, `CC-714.3`), self-targeting `exception` edges (`CC-714.2-1`, `CC-714.7`), and unrecorded s. 2 definition gaps (`audioconference`, `videoconference`). Per project rules, no rules were edited by this verification PR; fixes belong in a separate drafter PR.
