# Draft notes: pcmltfr-compliance-program

## Source and scope

Official English source: Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, SOR/2002-184 sections 156 and 157, with P-24.501 subsection 9.6 and the definition sources listed below. The current XML has subsections 156(1) to (4), paragraphs 156(1)(a) to (f), subparagraphs 156(1)(c)(i) to (v), section 157's chapeau, paragraphs 157(a) and (b), and subparagraphs 157(b)(i) and (ii). This matches the issue's operative summary; there are no further subsections in section 156.

The block has 20 rules: 15 operative rules and 5 local definition rules. Count by kind: 14 `duty`, 6 `definition`, and 0 of every other kind. Six definitions are reused from `pcmltfr-msb-vasp-reporting-a` by definition link rather than redefined.

Statement hash: `stmt-PENDING`. The issue states that no statement hash had been issued and directs this placeholder. No hash has been invented.

Golden expectations: `results/pcmltfr-compliance-program-golden.md`, committed before the first rule-data commit; git history records the order. Golden cases cover section 156(3), section 156(4), section 157, and section 156(2).

## Definition closure: 13 terms

Six reused definitions:

- `Act`: PCMLTFR s. 1(2), reused as `PCMLTFR-D-ACT`.
- `person`: PCMLTFA s. 2(1), reused as `PCMLTFR-D-PERSON`.
- `entity`: PCMLTFA s. 2(1), reused as `PCMLTFR-D-ENTITY`.
- `client`: PCMLTFA s. 2(1), reused as `PCMLTFR-D-CLIENT`.
- `prescribed`: PCMLTFA s. 2(1), reused as `PCMLTFR-D-PRESCRIBED`; used directly and in the correspondent banking relationship closure.
- `international electronic funds transfer`: PCMLTFR s. 1(2), reused as `PCMLTFR-D-IEFT`; used in the Act s. 9.4(3) meaning incorporated by the correspondent banking relationship definition.

Five locally encoded definitions:

- `correspondent banking relationship`: PCMLTFR s. 1(2), referring to unencoded Act s. 9.4(3), encoded as `PCMLTFR-D-CORRESPONDENT-BANKING-RELATIONSHIP`.
- `senior officer`: PCMLTFR s. 1(2)(a) to (c), encoded as `PCMLTFR-D-SENIOR-OFFICER` with every listed office and reporting relationship.
- `affiliated`: PCMLTFR s. 4, encoded as `PCMLTFR-D-AFFILIATED` with all three alternatives.
- `money laundering offence`: PCMLTFA s. 2(1), encoded as `PCMLTFR-D-MONEY-LAUNDERING-OFFENCE` for the risk referenced through unencoded Act s. 9.6(2).
- `terrorist activity financing offence`: PCMLTFA s. 2(1), encoded as `PCMLTFR-D-TERRORIST-ACTIVITY-FINANCING-OFFENCE` for that same risk.

Two named gaps:

- `business relationship`: its PCMLTFR s. 1(2) definition is repealed, and there is no current PCMLTFR s. 1 or PCMLTFA s. 2 definition. Used in ss. 156(1)(c)(i), 156(2), and 157(b)(ii).
- `ongoing monitoring`: its PCMLTFR s. 1(2) definition is repealed, and there is no current PCMLTFR s. 1 or PCMLTFA s. 2 definition. Used in s. 157(b)(ii). Section 123.1 is a related unencoded provision, not a current definition of the term.

Unencoded referenced provisions and instruments are named in the affected statements: Act ss. 5, 9.4(3), and 9.6; Act Parts 1 and 1.1; PCMLTFR ss. 123.1 and 138; and the Criminal Code provisions in the two offence definitions. The prescribed foreign entity, prescribed services, and prescribed circumstances are not supplied by this block.

## Overrides and checks

Override edges: 1 total, 1 resolved inside the block, 0 marked unencoded. The edge is `PCMLTFR-156-2` to `156(1)(c)`, kind `subjectTo`, from the verbatim words `in accordance with paragraph (1)(c)`. Other cross-references identify actors, risks, definitions, information, or monitoring duties and are not overrides.

There are no typed formulas or typed conditions. Prose conditions are marked debt under Design Plan v2. Exact amounts carry the two-year review interval and the 30-day review report deadline.

This is the first-pass drafting run. No independent second reading was performed, as required by the issue.

## Judgment calls for the second reader

- `PCMLTFR-156-1C`: subparagraphs (i) to (v) are retained as five separate conditions of the paragraph-level duty rather than separate operative rules; each factor, including both affiliation branches in (iv), is preserved.
- `PCMLTFR-156-2`: `in accordance with paragraph (1)(c)` is encoded as a `subjectTo` edge; the Act s. 9.6(2) reference is not treated as an override.
- `PCMLTFR-156-3`: `every two years` is carried as a review interval amount of 2 years and applies to both conducting the review and documenting its results.
- `PCMLTFR-157`: the chapeau is kind `definition` because it prescribes the special measures; the paragraph and subparagraph components are duties.
- `PCMLTFR-157-A`, `PCMLTFR-157-B`, `PCMLTFR-157-BI`, `PCMLTFR-157-BII`: the high-risk or prescribed-circumstances trigger is imported as a prose condition from unencoded Act s. 9.6(3), because section 157 itself only supplies the special measures for that subsection.
- `PCMLTFR-157-BI`, `PCMLTFR-157-BII`: each subparagraph is a separate duty at its own grain, with the appropriate-frequency condition repeated rather than left only in paragraph (b).
- `PCMLTFR-D-CORRESPONDENT-BANKING-RELATIONSHIP`: the statement reproduces the incorporated Act s. 9.4(3) meaning while the quote anchors the regulation's cross-reference; the Act provision remains unencoded.
- `PCMLTFR-D-MONEY-LAUNDERING-OFFENCE`, `PCMLTFR-D-TERRORIST-ACTIVITY-FINANCING-OFFENCE`: both definitions are included in the closure through the Act s. 9.6(2) risk reference even though that risk subsection itself is outside scope.
