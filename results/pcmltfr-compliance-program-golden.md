# Golden expectations: pcmltfr-compliance-program

These expectations were fixed from the official English XML before any rule data was drafted. Source: SOR/2002-184 sections 156 and 157, with P-24.501 subsections 9.6(1) to (3) read for the referenced actors, risk, and high-risk trigger. Act subsection 9.6 is outside this block and remains unencoded.

## Definition closure fixed before drafting

The closure has 13 terms: 6 reused definitions, 5 local definition rules, and 2 named gaps.

| Term | Definition source | Treatment |
| --- | --- | --- |
| Act | PCMLTFR s. 1(2) | Reuse `PCMLTFR-D-ACT` from `pcmltfr-msb-vasp-reporting-a` |
| person | PCMLTFA s. 2(1) | Reuse `PCMLTFR-D-PERSON` from block A |
| entity | PCMLTFA s. 2(1) | Reuse `PCMLTFR-D-ENTITY` from block A |
| client | PCMLTFA s. 2(1) | Reuse `PCMLTFR-D-CLIENT` from block A |
| prescribed | PCMLTFA s. 2(1), used by the correspondent banking relationship definition | Reuse `PCMLTFR-D-PRESCRIBED` from block A |
| international electronic funds transfer | PCMLTFR s. 1(2), used by Act s. 9.4(3) through the correspondent banking relationship definition | Reuse `PCMLTFR-D-IEFT` from block A |
| correspondent banking relationship | PCMLTFR s. 1(2), referring to Act s. 9.4(3) | Encode locally as a cross-reference definition; Act s. 9.4(3) remains unencoded |
| senior officer | PCMLTFR s. 1(2), paragraphs (a) to (c) | Encode locally without merging any listed office or reporting relationship |
| affiliated | PCMLTFR s. 4 | Encode locally with all three alternatives: wholly owned by the other, both wholly owned by the same entity, or consolidated financial statements |
| money laundering offence | PCMLTFA s. 2(1), used by the risk referenced through Act s. 9.6(2) | Encode locally; the Criminal Code offences remain unencoded |
| terrorist activity financing offence | PCMLTFA s. 2(1), used by the risk referenced through Act s. 9.6(2) | Encode locally with every listed Criminal Code offence; those offences remain unencoded |
| business relationship | The PCMLTFR s. 1(2) definition is repealed; no current PCMLTFR s. 1 or PCMLTFA s. 2 definition | Named gap, used in ss. 156(1)(c)(i), 156(2), and 157(b)(ii) |
| ongoing monitoring | The PCMLTFR s. 1(2) definition is repealed; no current PCMLTFR s. 1 or PCMLTFA s. 2 definition | Named gap, used in s. 157(b)(ii); s. 123.1 is an unencoded related provision, not a current definition |

The high-risk trigger is in unencoded Act s. 9.6(3): the person or entity considers the s. 9.6(2) risk high, or prescribed circumstances apply. Section 157 supplies the prescribed special measures, not a different trigger.

## Golden case 1: two-year effectiveness review, s. 156(3)

Expected rule ID: `PCMLTFR-156-3`.

Expected kind: `duty`.

Expected actor and conditions:

- the review is the review referred to in s. 156(1)(f), testing compliance program effectiveness;
- an internal or external auditor of the person or entity carries out the review, or the person or entity carries it out if they do not have an auditor;
- the review is carried out every two years;
- the results are documented every two years.

Expected exact amount: `("review interval in years", 2, 1)`.

Expected override edges: none. The reference to paragraph (1)(f) identifies the review and does not state an override.

## Golden case 2: written report to a senior officer, s. 156(4)

Expected rule ID: `PCMLTFR-156-4`.

Expected kind: `duty`.

Expected actor and conditions:

- an entity makes the report to a senior officer;
- the report is in writing;
- the report contains the findings of the review;
- the report contains any updates made to the policies and procedures within the reporting period;
- the report contains the status of implementation of those updates;
- the report is made within 30 days after the day on which the review is completed.

Expected exact amount: `("review report deadline in days", 30, 1)`.

Expected override edges: none.

## Golden case 3: special measures for high risk, s. 157

Expected chapeau rule ID and kind: `PCMLTFR-157`, `definition`, because it prescribes what the required special measures are.

Expected component rule IDs and kinds: `PCMLTFR-157-A`, `PCMLTFR-157-B`, `PCMLTFR-157-BI`, and `PCMLTFR-157-BII`, each `duty`.

Expected conditions:

- the actor is a person or entity referred to in Act s. 9.6(1), acting for the purposes of Act s. 9.6(3);
- the triggering condition imported from unencoded Act s. 9.6(3) is that the person or entity considers the s. 9.6(2) risk high, or prescribed circumstances apply;
- the person or entity develops and applies written policies and procedures for the special measures;
- paragraph (a) requires enhanced measures, based on an assessment of the risk, to verify the identity of any person or entity;
- paragraph (b) requires any other enhanced measure to mitigate the risks, including both listed measures;
- paragraph (b)(i) requires ensuring that client identification information and information collected under s. 138 are up to date, at a frequency appropriate to the level of risk;
- paragraph (b)(ii) requires ongoing monitoring of business relationships referred to in s. 123.1, at a frequency appropriate to the level of risk.

Expected override edges: none. Sections 138 and 123.1 and Act s. 9.6 remain unencoded references. The repealed definitions of business relationship and ongoing monitoring remain named gaps.

## Golden case 4: risk assessment before new developments or technology, s. 156(2)

Expected rule ID: `PCMLTFR-156-2`.

Expected kind: `duty`.

Expected conditions:

- the person or entity intends to carry out a new development or introduce a new technology;
- the development or technology may have an impact on their clients, business relationships, products, services or delivery channels, or the geographic location of their activities;
- they assess and document the Act s. 9.6(2) risk before carrying out the development or introducing the technology;
- the assessment and documentation are in accordance with s. 156(1)(c).

Expected override edge: one `subjectTo` edge from `PCMLTFR-156-2` to encoded target `156(1)(c)`, using the verbatim words `in accordance with paragraph (1)(c)`. This edge must resolve inside the block. The Act s. 9.6(2) risk provision itself remains unencoded.
