# Re-judgment — ita-capital-gains-dispositions (corrected rules only)

Scope: the 21 rules on which the first second reading filed corrections, plus the 4 rules edited only to record a floor basis in the statement (ITA-39.1-4, ITA-40-3, ITA-40-14, ITA-40-16). Each rule was judged fresh, field by field (kind, actor, statement, conditions, amounts, formula, overrides, defLinks), against the provision text (ss. 38.1, 38.2, 39, 39.1, 40, 42, 43, 44, 44.1, official XML extracts) and the encoding contract in docs/rule-shape.md. The first reading's verdicts were used only to identify the corrected rules and what each correction required.

## Counts (derived from verdicts-rejudged.json)

- Rules re-judged: 25
- Field verdicts: 198 right, 2 contestable, 0 wrong (of 200)
- Rules now right on every field: 23 of 25
- Rules not right on every field: 2 — ITA-39-2.2, ITA-44.1-2
- First-reading corrections re-judged: 23; applied correctly and completely: 23 of 23
- New corrections filed by this re-judgment: 2

## New corrections

1. **ITA-39-2.2 — statement (contestable).** The first-reading correction (the recursive para. (a)(ii) description) was applied correctly. New defect: para. (a)(iii)(A)(II) permits each share to be owned by a corporation described in subpara. (iii) itself, but the statement's "owned by the borrowing party or by such a corporation" does not state that owner class. Anchor: "(A) each share of the capital stock of which is owned by (I) the borrowing party, or (II) a corporation that is described in this subparagraph or subparagraph (ii)".
2. **ITA-44.1-2 — statement (contestable).** The floor basis required by the first-reading correction is recorded and the excess formula is right on the "amount by which … exceeds" wording. New defect: the statement's additional s. 257 limb is inapposite — s. 44.1(2)(a) states no algebraic formula, so s. 257 does not supply the floor; the basis is the "amount by which … exceeds" phrasing alone (as ITA-40-14 and ITA-40-16 record). The s. 257 limb should be dropped or qualified.

## Floor-basis-only edits (no correction had been filed)

All four statements were judged fresh and are right:

- ITA-39.1-4: bare A − B formula amount; recorded s. 257 basis is a real basis for an algebraic formula amount.
- ITA-40-3: floor rests on the provision's own gating words (paras. (c)–(e) apply only where the para. (a) total exceeds the para. (b) total; the amount deemed is "the amount of the excess").
- ITA-40-14 and ITA-40-16: caps stated as "the amount by which" (a) exceeds (b); the recorded basis is the text's own words and the excess encoding states it exactly.

## Not checked

- French version (this re-judgment is English-only; the French text was not compared for any rule).
- The other 90 rules of the block (only the 25 rules in scope were re-judged).
- The text of s. 257 itself and of ITA-257 in ita-capital-gains-core (outside the supplied inputs); the s. 257 floor bases recorded on ITA-39.1-2, ITA-39.1-4 and ITA-40-3.11 were assessed as algebraic-formula amounts on the face of ss. 39.1(2), 39.1(4) and 40(3.11), not against s. 257's own text.
- Mechanical layers: checker/kernel runs, comparator accounting, boundary suites and property files (including the property file ITA-44-1F's statement refers to) were not re-run or re-read.
- Golden cases.
- Whether the rendered Lean slice matches the Python data beyond a spot check (ITA-44-1F, consistent).
