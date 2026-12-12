# Second reading — ita-capital-gains-dispositions (Income Tax Act)

Independent verification (lawyer-agent style). Inputs used only: the draft data file and its JSON export, the official-XML provision extracts (ss. 38.1, 38.2, 39, 39.1, 40, 42, 43, 44, 44.1), and `docs/rule-shape.md`. The coordinator's closure.md/golden.md, drafting notes, and git history were NOT read. All tallies below are counted from `verdicts.json` in this folder.

## Scope completeness

**Complete: no missing provisions, no extra provisions.**

- Registry scope units all present: s. 38.1 (2 rules: chapeau/(a) and (b)), s. 38.2; s. 39(2), (2.01), (2.02), (2.03), (2.1), (2.2), (2.3), (3)(a), (3)(b), (4), (4.1), (5), (6), (7), (8), (9), (10), (11), (12), (13) (20 rules); s. 39.1(1) (2 definition rules), (2), (3), (4), (6), (7); s. 40(1.01), (1.2), (1.3), (1.4); s. 40(2)(d), (e.1), (e.2), (e.3), (f), (h), (i); s. 40(3), (3.1), (3.11), (3.111), (3.12), (3.13), (3.131), (3.14), (3.15), (3.16), (3.17), (3.18), (3.19), (3.2), (3.21), (3.3), (3.4), (3.5), (3.6), (3.61), (3.7), (4), (6), (6.1), (7), (7.1), (8), (9), (10), (11), (12), (13), (14), (15), (16); s. 42(1) (3 rules: in-text labels, (a), (b)) and (2); s. 43(1)–(3); s. 44(1) (3 rules: chapeau, (e), (f)), (1.01), (1.1), (2)–(8); s. 44.1(1) (the 8 live definitions) and (2)–(13).
- Correctly NOT encoded (repealed, per instructions): s. 39(5) paras. (c)–(e) (the rule encodes only (a), (b), (f), (g)), s. 39.1(5), s. 40(2)(e), s. 40(5), and the repealed s. 44.1(1) definitions ("common share", "qualifying cost", "qualifying portion of a capital gain", "qualifying portion of the proceeds of disposition").
- Correctly NOT re-encoded (already in ita-capital-gains-core): s. 39(1), (1.1), s. 40(1), (1.1), s. 40(2)(a), (b), (c), (g), ss. 41, 46(1), (5), s. 54 core definitions, s. 54.1. No rule in this block encodes any of them.
- One gap-note on completeness of a different kind: ITA-44.1-ESBCS relies on "common share", whose s. 44.1(1) definition is repealed (2026) in the consolidated text; the repeal is rightly not encoded but is also not named as a gap — see the defLinks correction in verdicts.json.

## Defect counts (from verdicts.json)

- Rules judged: **115**
- Rules right on every field: **94**
- Rules with at least one correction: **21**
- Total corrections: **23** (wrong: 3, contestable: 20)

By field:

| Field | Wrong | Contestable |
|---|---|---|
| kind | 0 | 0 |
| actor | 0 | 0 |
| statement | 0 | 6 |
| conditions | 0 | 1 |
| amounts | 0 | 2 |
| formula | 3 | 5 |
| overrides | 0 | 5 |
| defLinks | 0 | 1 |

## Defect classes

1. **Silent zero-floors on bare statutory formulas (the main class).** Three wrong, all the same shape: the provision states a bare subtraction/excess with no floor words, the encoded formula floors at zero via `excess(...)`, and no s. 257 or other basis is recorded — ITA-39.1-2 (text: bare "A - B - C"), ITA-40-3.11 (text: bare "A - B"; the draft's justification, that the amount "feeds the deemed gain of s. 40(3.1)", is not a basis found in the text), ITA-44-1F (the "amount, if any" floor attaches only to clause (ii); the outer operation is a bare "minus"). Five further formula items are contestable on the same accounting: ITA-38.1-A (floor inside a supplied input, basis unstated), ITA-40-6.1 (converse case: text says "the amount, if any, determined by the formula A + B − C" but the formula is a bare `sub`), ITA-44.1-2 (bare "amount by which … exceeds", floored silently), ITA-40-12 and ITA-40-2I (computable lesser/nested-excess provisions left in prose with no formula and no stated reason). By contrast, ITA-39.1-1ECGB correctly encodes the bare "A - B - C - F" as an unfloored subtraction chain and says so — the model the three wrong rules should have followed.
2. **Override-edge target discipline.** ITA-40-10 and ITA-43-2 carry `forGreaterCertainty` edges whose targets are subject matter, not provisions; the contract reserves subject-matter targets for deeming edges. ITA-44-1.1 and ITA-44-7 target "44(1)" as a whole where the text rewrites/disapplies only subpara. 44(1)(e)(iii) (contrast the precise "40(1)(a)(iii)" targets in ITA-40-1.2/-1.3/-1.4). ITA-39-4.1's "apply as if" deemings carry no deeming edges at all. All other edges sit on the provision whose text contains the override words and point at the right target; all deeming edges target subject matter, never a provision.
3. **Statement compression / misnamed gaps.** ITA-40-3.16 merges the four distinct branches of para. (a); ITA-40-3.3 compresses the excluded-property carve-out's scope; ITA-39-2.2 flattens the recursive para. (a)(ii) structure; ITA-40-2I and ITA-44.1-ABC name the gap term "taxable Canadian property" where the provisions use "taxable Canadian corporation"; ITA-44.1-ESBCS asserts an explanation ("earlier rendering left by the 2026 amendment") for the duplicated definition text that the text alone does not establish.
4. **Amounts buried in supplied totals.** ITA-39-9 and ITA-39-10: the statutory 2×, 3/2 (or reciprocal-of-38(a)) and 4/3 multipliers appear in neither the amounts list nor the formula literals, only inside the supplied `creditsGross` total.
5. **Conditions asymmetry.** ITA-39-3A omits from its conditions the s. 39(3) closing-words extent limit that applies to para. (a) as much as to para. (b) (ITA-39-3B carries it).

## Kind discipline

No kind defects. All 115 rules are kind "definition", which is the contract's stated convention for the computations, deemings, purpose/interpretation rules and definitions that make up this block. The four application gates (ITA-40-3.3, ITA-40-10, ITA-40-13, ITA-40-15) are carried as definitions with the strain recorded in the statement and a `subjectTo` edge sitting on the gate provision — exactly as rule-shape.md requires; **no gate is carried as an exemption, and no rule invents an exempt class**. The one saving (ITA-40-3.61) is recorded as exception edges, not as a condition, as the contract requires. Exception/non-application provisions (ITA-39-5, ITA-39-2.3, ITA-40-2E3, ITA-40-3.19, ITA-40-3.2, ITA-44-3, ITA-44-7, ITA-44.1-10) are carried as definitions of the reach of the disapplied rule with exception edges on the disapplying provision — a consistent, disclosed convention; none was judged wrong, though ITA-44-7's edge target is too broad (see class 2). Actor is "the Act" on every rule, as the contract prescribes for definition rules.

## Definition pass

Every defined term the block's provisions use is either encoded in this block (the s. 39.1, s. 40(3.111), s. 42, s. 44 and s. 44.1 definitions, plus in-text labels), encoded in an earlier slice (the statements say so where relied on, e.g. s. 54 superficial loss / proceeds of disposition, s. 40(1), para. 40(2)(b)), or named as a gap in the statement of a rule that uses it (arm's length / s. 251, taxation year / s. 249, foreign affiliate and excluded property / s. 95(1), depreciable property and capital cost / s. 13(21), the s. 14(5) amounts, taxable Canadian property / s. 248(1), former business property, etc.). Two exceptions, both flagged in verdicts.json: the misnamed "taxable Canadian property" gaps in ITA-40-2I and ITA-44.1-ABC (the term used is "taxable Canadian corporation"), and the silently dropped repealed "common share" definition in ITA-44.1-ESBCS.

## Golden spot-checks (recomputed by hand from the provision text)

Eight of the draft's golden theorems (FP1–FP12 series in the data file) were recomputed independently from the statutory text; **all eight agree** with the draft's claimed results:

- **FP1, s. 40(3):** deductions 120,000 − (cost 100,000 + additions 10,000) = **10,000** deemed gain. Agrees.
- **FP2, s. 40(3.11):** A 90,000 − B (40,000 + 20,000) = **30,000**. Agrees (on these positive inputs; the golden does not test the A < B case where the draft's contested floor bites). **FP2, s. 40(3.12):** elected 25,000 ≤ lesser of (30,000 − 0) and ACB 28,000 → **25,000**. Agrees.
- **FP3, s. 44(1)(e):** lesser of (500,000 − 300,000) and (500,000 − 450,000) = 50,000, less reserve 20,000 = **30,000**. Agrees. **FP3, s. 44(1)(f):** 430,000 − (200,000 − 50,000) = **280,000**. Agrees arithmetically; again the inputs do not test the contested outer floor.
- **FP4, s. 44.1:** permitted deferral (G/H = 3/4) × 120,000 = **90,000**; deferred gain 120,000 − 90,000 = **30,000**; ACB reduction 90,000 × 2/5 = **36,000**. All agree.
- **FP5, s. 39(3):** (a) 100,000 − 70,000 = **30,000** gain; (b) 120,000 − greater(100,000 principal, 100,000 issued) = **20,000** loss. Agree.
- **FP6, s. 39(11):** ½ × 10,000 − 2,000 = **3,000** taxable capital gain. Agrees.
- **FP10, s. 39(8):** 147% × 10,000 = **14,700** (individual case). Agrees.
- **FP11, s. 40(6.1):** 20,000 + 15,000 − 5,000 = **30,000**. Agrees on these inputs (does not test A + B < C, where the "amount, if any" floor question arises).
- **FP12, s. 39.1(4):** ½ × 80,000 − 15,000 = **25,000** cap. Agrees.

Note the pattern: every golden case uses inputs on which the contested floors never bind, so the goldens pass whether or not the three wrong formulas are fixed. The boundary cases that would discriminate (A < B under s. 40(3.11); clause (ii) exceeding replacement cost under s. 44(1)(f); B + C exceeding the balance under s. 39.1(2)) are untested by the draft's goldens.

## Rules right on every field (94)

ITA-38.1-B, ITA-38.2, ITA-39-2, ITA-39-2.01, ITA-39-2.02, ITA-39-2.03, ITA-39-2.1, ITA-39-2.3, ITA-39-3B, ITA-39-4, ITA-39-5, ITA-39-6, ITA-39-7, ITA-39-8, ITA-39-11, ITA-39-12, ITA-39-13, ITA-39.1-1ECGB, ITA-39.1-1FTE, ITA-39.1-3, ITA-39.1-4, ITA-39.1-6, ITA-39.1-7, ITA-40-1.01, ITA-40-1.2, ITA-40-1.3, ITA-40-1.4, ITA-40-2D, ITA-40-2E1, ITA-40-2E2, ITA-40-2E3, ITA-40-2F, ITA-40-2H, ITA-40-3, ITA-40-3.1, ITA-40-3.111, ITA-40-3.12, ITA-40-3.13, ITA-40-3.131, ITA-40-3.14, ITA-40-3.15, ITA-40-3.17, ITA-40-3.18, ITA-40-3.19, ITA-40-3.2, ITA-40-3.21, ITA-40-3.4, ITA-40-3.5, ITA-40-3.6, ITA-40-3.61, ITA-40-3.7, ITA-40-4, ITA-40-6, ITA-40-7, ITA-40-7.1, ITA-40-8, ITA-40-9, ITA-40-11, ITA-40-13, ITA-40-14, ITA-40-15, ITA-40-16, ITA-42-1DEF, ITA-42-1A, ITA-42-1B, ITA-42-2, ITA-43-1, ITA-43-3, ITA-44-1, ITA-44-1E, ITA-44-1.01, ITA-44-2, ITA-44-3, ITA-44-4, ITA-44-5, ITA-44-6, ITA-44-8, ITA-44.1-ACBR, ITA-44.1-CV, ITA-44.1-EPA, ITA-44.1-PD, ITA-44.1-QD, ITA-44.1-RS, ITA-44.1-3, ITA-44.1-4, ITA-44.1-5, ITA-44.1-6, ITA-44.1-7, ITA-44.1-8, ITA-44.1-9, ITA-44.1-10, ITA-44.1-11, ITA-44.1-12, ITA-44.1-13

## Not checked

- **The French version** of any provision — this is an English-only reading; no comparator accounting against the French text was done.
- The draft tool's mechanical checks (quote/override-words substring verification against the XML, Lean kernel compilation of the rendered slice, boundary suites, combination properties) — outside this reading's inputs; field verdicts rest on the provision extracts and the JSON export only.
- Whether terms the draft says are "encoded in ita-capital-gains-core / ita-losses" are in fact encoded there — the core slice was not among the permitted inputs; those reliance statements were taken as marked gaps/reliances, not verified.
- The duplicated first rendering under "eligible small business corporation share" in s. 44.1(1): whether it is an XML consolidation artefact or a genuine amending-Act remnant could not be determined from the English extract alone.
