# NBC 2020 · Part 3 · Exposure protection and spatial separation

**Text scope** — Division B, Subsection 3.2.3, Articles 3.2.3.1 through 3.2.3.22. Volume 1, PDF pages EN 217–231 (3-78 to 3-92), FR 229–243 (3-82 to 3-96). Page numbers below count from the first page of the combined PDF, starting at 1.

[Claim #1678](https://github.com/richardsondx/lean-canadian-law/issues/1678) · [Registered block](../../docs/claim-catalog.json) `nbc-part3-fire-protection` · [Task draft](https://github.com/richardsondx/lean-canadian-law-site/blob/f38f5c4fbdaccfca7228c7c7cb7a741388338166/data/building.json).

The registered draft state is `claimed` at [catalogue revision 4e5d634](https://github.com/richardsondx/lean-canadian-law/blob/4e5d634fc521d710c8d0101f909cc8df55b2f704/docs/claim-catalog.json). This review identifies the source for the independent Rules review. The catalogue pins no Lean implementation revision. The draft status supplies no evidence of rule correctness.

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
| 3.2.3.1 | 217 | 229 |
| 3.2.3.2 | 224 | 236 |
| 3.2.3.3–6 | 225 | 237 |
| 3.2.3.7 | 225 | 238 |
| 3.2.3.8–9 | 227 | 239 |
| 3.2.3.10–13 | 228 | 240 |
| 3.2.3.14 | 228 | 241 |
| 3.2.3.15–16 | 229 | 241 |
| 3.2.3.17–19 | 230 | 242 |
| 3.2.3.20 | 230 | 243 |
| 3.2.3.21–22 | 231 | 243 |

## Table locations

| Table | EN | FR | Subject |
| --- | ---: | ---: | --- |
| 3.2.3.1.-A | 218 | 230 | Concentration limit for individual openings |
| 3.2.3.1.-B | 220–221 | 232–233 | Unsprinklered, groups A, C, D and F3 |
| 3.2.3.1.-C | 222–223 | 234–235 | Unsprinklered, groups E, F1 and F2 |
| 3.2.3.1.-D | 224 | 236 | Sprinklered, groups A, B, C, D and F3 |
| 3.2.3.1.-E | 224 | 236 | Sprinklered, groups E, F1 and F2 |
| 3.2.3.7. | 226 | 238 | Face construction |

## Scope checks for the next reviewer

- Both Part 9 opening provisions, 9.10.14.4.(1)(b) and 9.10.15.4.(1)(b), refer to this subsection. This is the shared exposure block within Section 3.2. Stop before 3.2.4 on the final page. Fire alarms, evacuation and the rest of Part 3 need separate scoping.
- Read 3.2.3.1.(1) with 3.2.3.2 and the exceptions in 3.2.3.10–12. Preserve the sprinkler and occupancy branches when selecting B/C or D/E. Keep the continued pages of B and C with their headings.
- Keep the individual area test in 3.2.3.1.(5) separate from the aggregate limits. Distinguish square metres, percentages and distances. Carry the construction requirements of 3.2.3.7 separately from opening limits.

### Boundary checks for 3.2.3.1.(5)–(8)

The English (PDF pp. 217–218) and French (PDF p. 230) first-printing text separate three checks at the start of this subsection:

| Sentence | What to preserve in the later Rules review |
| --- | --- |
| (5) | The individual-opening limit is distinct from the aggregate opening limit. It applies at a limiting distance of **2 m or less**, with an exception for sprinklered buildings. The formula alternative requires a limiting distance of **at least 1.2 m**. |
| (6)–(7) | Do not encode one undifferentiated spacing rule. The horizontal rule refers to the same face and the same single room or space. The vertical rule also includes another room or space on the same storey. For this purpose (7) defines what counts as a single room or space; its adjacent-space branch requires the separation wall to extend **less than 1.5 m**. |
| (8) | The fire-response half-distance input is for **Tables 3.2.3.1.-B and -C**. Do not apply it to Table -A, -D or -E under this sentence. It requires more than 10 minutes to first vehicle arrival for at least 10% of all calls to the building, and at least one unsprinklered storey. |

Source transcription controls: exactly 2 m falls inside the distance condition in (5), whereas a distance above 2 m does not. Exactly 1.2 m satisfies its formula threshold. Ten of 100 calls taking 11 minutes meet the response threshold in (8); ten taking exactly 10 minutes do not, assuming all other calls take at most 10 minutes. The table and scope distinctions are national baseline Text evidence, not an Ontario or project compliance result.

## Reproduction

Download both linked PDFs and run `shasum -a 256` on each. Confirm the printing on the publication page. Use `pdftotext -layout -f N -l N file.pdf -` with the PDF page numbers above to locate each heading. Check column groups, notes and continuation pages visually in the PDF before transcribing any cells. This record indexes the text and tables without reproducing them or evaluating a building plan.
