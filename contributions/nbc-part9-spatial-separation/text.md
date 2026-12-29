# NBC 2020 · Part 9 · Spatial separation for buildings and houses

**Text scope** — Division B, Subsections 9.10.14 and 9.10.15, Articles .1 through .5 in each. Volume 2, PDF pages EN 880–889 (9-64 to 9-73), FR 921–932 (9-67 to 9-78). Page numbers below count from the first page of the combined PDF, starting at 1.

[Claim #1677](https://github.com/richardsondx/lean-canadian-law/issues/1677) · [Registered block](../../docs/claim-catalog.json) `nbc-part9-spatial-separation` · [Task draft](https://github.com/richardsondx/lean-canadian-law-site/blob/f38f5c4fbdaccfca7228c7c7cb7a741388338166/data/building.json).

The registered draft state is `done` at [catalogue revision 4e5d634](https://github.com/richardsondx/lean-canadian-law/blob/4e5d634fc521d710c8d0101f909cc8df55b2f704/docs/claim-catalog.json). This review identifies the source for the independent Rules review. The catalogue pins no Lean implementation revision. The draft status supplies no evidence of rule correctness.

## Source fingerprints

National Research Council Canada, 15th edition, 2020, first printing, published 2022. Both PDF title and publication pages identify the edition and printing. SHA-256 covers the entire downloaded file.

- [English](https://nrc-publications.canada.ca/eng/view/ft/?id=515340b5-f4e0-4798-be69-692e4ec423e8) · NRCC-CONST-56435E · [NR24-28/2020E-PDF](https://publications.gc.ca/site/eng/9.897526/publication.html)
  `77c5b044fa90817d852eb5382eb7890179753125b11a9dbf7299609ee256b1a0`
- [Français](https://publications-cnrc.canada.ca/fra/voir/td/?id=2dccbff0-9027-4f1d-9c8b-63d0f9713863&dsl=fr) · NRCC-CONST-56435F · [NR24-28/2020F-PDF](https://publications.gc.ca/site/eng/9.897529/publication.html)
  `5048e84b8cb3393cbd6e53178ad7b076d2aba0ff64fcc39e81d415c0491147a5`

[Ontario Regulation 163/24](https://www.ontario.ca/laws/regulation/240163) identifies the English first printing together with Ontario amendments. This index covers the national baseline only. Check provincial amendments, effective dates and local requirements separately before applying it to a project.

## Article start pages

| Article or range | EN | FR |
| --- | ---: | ---: |
| 9.10.14.1 | 880 | 921 |
| 9.10.14.2–4 | 880 | 922 |
| 9.10.14.5 | 882 | 924 |
| 9.10.15.1–2 | 885 | 928 |
| 9.10.15.3–4 | 886 | 928 |
| 9.10.15.5 | 887 | 930 |

## Table locations

| Table | EN | FR | Subject |
| --- | ---: | ---: | --- |
| 9.10.14.4.-A | 881 | 923 | Aggregate unprotected openings |
| 9.10.14.4.-B | 881 | 923 | Concentration limit for individual openings |
| 9.10.14.5.-A | 883 | 925 | Face construction |
| 9.10.14.5.-B | 884 | 926 | Face area and aspect ratio |
| 9.10.15.4. | 887 | 930 | Glazed openings in houses |

## Scope checks for the next reviewer

- Start with 9.10.15.1.(1). Check the dwelling-only configuration and vertical arrangement, and the separate secondary-suite case including common spaces. Apply 9.10.14.1 to the remaining buildings, preserving the detached-carport exclusion in Sentence (2).
- Both subsections address face geometry in .2 and response time in .3. Article 9.10.14.4 addresses unprotected openings, while 9.10.15.4 addresses glazed openings. Their tables are distinct. Each Sentence (1) also includes a route through Subsection 3.2.3 and a conditional calculation route. Retain exceptions and units.
- Keep the final construction provisions of 9.10.14.5 on EN 885 with the buildings block. The houses block starts partway down that page. Stop before 9.10.16 on FR 932. Carry table notes and cross-references with their parent provisions.

### Fire department response: boundary and exception crosswalk

Read 9.10.14.3.(1) at EN PDF p. 880 / FR p. 922 and 9.10.15.3.(1) at EN p. 886 / FR p. 928. Both first-printing texts distinguish **strictly more than 10 minutes** from **at least 10% of all calls to that building**. The interval starts when the fire department receives notice and ends when its first vehicle arrives at the building. At least one storey must lack sprinkler protection. When both triggers hold, use half the actual limiting distance as input **only** where the respective sentence applies.

| Subsection | Provisions excluded from the half-distance rule |
| --- | --- |
| 9.10.14 | 9.10.14.4.(2), (3), (8), (9); 9.10.14.5.(3), (8), (13) |
| 9.10.15 | 9.10.15.2.(2); 9.10.15.4.(3); 9.10.15.5.(13) |

Useful transcription checks for the later Rules review, not real-building determinations:

- For an in-scope provision, 10 of 100 calls take 11 minutes and at least one storey is unsprinklered: use half the actual limiting distance.
- If those 10 calls take exactly 10 minutes instead, or only 9 of 100 take longer than 10 minutes, this clause does not halve the distance (assuming all other calls take at most 10 minutes).
- Even when the call threshold is met, this clause does not halve the distance if all storeys are sprinklered, or when applying a provision in the corresponding exclusion row.
- The detached-carport exclusion in 9.10.14.1.(2) is conditional: the structure must conform to Section 9.35 and serve at most one dwelling unit or a house with a secondary suite (EN p. 880 / FR p. 921). Do not encode all detached carports as excluded.

## Reproduction

Download both linked PDFs and run `shasum -a 256` on each. Confirm the printing on the publication page. Use `pdftotext -layout -f N -l N file.pdf -` with the PDF page numbers above to locate each heading. Check column groups, notes and continuation pages visually in the PDF before transcribing any cells. This record indexes the text and tables without reproducing them or evaluating a building plan.
