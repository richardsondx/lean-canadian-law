# Review of the ten original unmatched quotations

Each reviewed section matched the bilingual digest in the [source index](../results/meaning-pins.json).
The eight underlying XML files matched their pinned full-file digests.
For each citation, exactly one subsection in each language matched within
the selected section. This review does not award a semantic verdict.

## Five CPP records corrected

The [English CPP](https://raw.githubusercontent.com/justicecanada/laws-lois-xml/855cdfc65207a6906c414e09a77d7f93267c5356/eng/acts/C-8.xml)
uses **4.95%** and the [French CPP](https://raw.githubusercontent.com/justicecanada/laws-lois-xml/855cdfc65207a6906c414e09a77d7f93267c5356/fra/lois/C-8.xml)
uses **4,95** in the body of section 113.1, subsections (11.07), (11.08)
and (11.09). The English XML also contains 4.75% in amended text inside
`Schedule/BillPiece/RelatedOrNotInForce/Section` 41. The correction targets
the consolidated body at the pin. It makes no inference about commencement
of the alternate wording.

The [generator](../tools/rules_cpp-admin-review.py) now indexes body sections.
All five quotations, statements, thresholds and amount records follow the
body. For (11.09) use the entire subsection when evaluating each paragraph
so that the common introductory condition stays attached.

| Rule | Corrected effect |
|---|---|
| `CPP-113.1-11.07` | Threshold for A and D. The sum A + C remains unchanged. |
| `CPP-113.1-11.08` | Threshold and half-step formula. |
| `CPP-113.1-11.09-A` | Threshold and first-year one-sixth formula. |
| `CPP-113.1-11.09-B` | Threshold and second-year one-third formula. |
| `CPP-113.1-11.09-C` | Threshold and subsequent-year half-step formula. |

The [lift tests](../tools/lifts/cpp-admin-review.tsv) use millionths. At
A = 49500 and D = 49499, (11.07) applies and (11.08) does not. At
A = 51500 and D = 49500, the half-gap equals 0.1% so (11.08) still
applies. Increasing A by one millionth selects the (11.09) comparison.
The revised generator passes its XML quote checks. The provider's separate
whole-section substring check records one exact match and four matches
after whitespace removal for these five records.

## Remaining five quoted excerpts

| Rule | Observed difference and recommended selection |
|---|---|
| `CC-715.32-1` | The excerpt joins paragraphs without labels (a) through (d). Select the full subsection including labels. |
| `CC-715.33-1` | The excerpt drops labels (a) through (j). Select the full subsection. |
| `EI-126-15` | Straight double quotes replace the typographic pair around the defined expression. Preserve the original subsection punctuation. |
| `EI-126-16` | Straight double quotes replace a typographic pair. The excerpt ends before the lettered conditions. Use the full subsection with conditions and repeal notice. |
| `ITA-91-4` | Straight double quotes replace a typographic pair. Preserve the subsection with its original punctuation. |

## Exact span selectors

Call `subsection_text(root, lang, act, section, sub_label)` from the
[source provider](../tools/semantics/source_provider.py) with the last
three arguments below. The digests are SHA-256 over normalized UTF-8 text,
including any marginal notes, labels and embedded paragraphs.

| Act | Section | Subsection | English SHA-256 | French SHA-256 |
|---|---|---|---|---|
| C-46 | 715.32 | (1) | `f4de5469e2b16cb55e3eb025353e742bd810562d3b2db35cb57383c9d2da7db7` | `75b6469e4d14185836eab67a521f3b8f30e2026f8ea857e0c03a3a42411771d5` |
| C-46 | 715.33 | (1) | `d4e878eb8f8e69463f0791b3cb1a6584f8e0c1aa3c8a5dc0ea07654bf7ed6ece` | `cb601a9e1b1e1b1d98d7599b1656098b445eb22b3d46df46040ca03987c75e55` |
| E-5.6 | 126 | (15) | `c44690859ef4dfa8fee6779a8aba7fcf8dc6b01e59f12e6574b94cf22cea8b9d` | `22583d0afff5689ec8dce715f8782602b94b7ead2b9804e26135511cd40481c9` |
| E-5.6 | 126 | (16) | `a7cdb31b79d43b4f41d1d523a135c9b9d89fa3b44405acfaaaa7ff5ae13c7930` | `b2c5c4823b93aa9f0466520b7bd850b3d74a6d857b31104912e3434ff68e583c` |
| I-3.3 | 91 | (4) | `9b544ab060b3907dd927d2e277706d1b643f774cd7d6a414a5dcee6b364f4299` | `7892cf1a0a97fc491e57241e591c4b481b20f69b20e9e9cb36610d249a230418` |
| C-8 | 113.1 | (11.07) | `f4575a51fa2d3b5c0cb7601297fc4b61f67b9b6f9a2afbe469b9bff15b325e6e` | `8477bca8b22b1ffa6008bbd83a0f1df2d44f321daa9649f7d182ee464dcd4981` |
| C-8 | 113.1 | (11.08) | `ad071b6c833cec2228d9f6551d62ef47af96b48c927fdf1bc74a70245e2d3e71` | `183934e86684e27246e60a0104c814c48939ade0b9926375b6b7be095c9bb9ff` |
| C-8 | 113.1 | (11.09) | `723843db97d5c1f84eb19b1bdb2a4720e8ce245fc655de037b8e8a1560f78273` | `427797d884d77a34e14336b3d9ad09d13bee415390fea922cef396a296cc661c` |
