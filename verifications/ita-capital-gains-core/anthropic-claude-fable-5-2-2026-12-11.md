# Verification Run — `ita-capital-gains-core` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `ita-capital-gains-core` (Income Tax Act, I-3.3, Capital gains core (ss. 38, 39(1)/(1.1), 40(1)/(1.1)/(2)(a)-(c),(g), 41, 46(1)/(5), 54 core defs, 54.1, 248(1) core defs, 257))
- **Statement hash:** `stmt-a8aae5f6`
- **Layer:** `second-reading` (Anthropic Claude Fable 5.2 independent blind bilingual verification (labelled second-reading because docs/rules-blocks.json does not explicitly name the drafter's model family))
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, independent blind bilingual judge)
- **Date:** 2026-12-11
- **Source version:** laws-lois-xml 855cdfc (I-3.3 EN/FR pit-date 2026-06-18)
- **Raw verdicts:** `verifications/ita-capital-gains-core/anthropic-claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 46 of 46 (35 right on all 8 fields)
- **Fields judged:** 368 (`ok`: 357, `wrong`: 0, `missing`: 2, `contestable`: 9)
- **Anchor verification:** 0 failures (all 11 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 35 agree, 10 diverge-shared-meaning, 1 diverge-escalate (all 46 of 46 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 46 | 0 | 0 | 0 |
| `actor` | 46 | 0 | 0 | 0 |
| `statement` | 45 | 0 | 0 | 1 |
| `conditions` | 44 | 0 | 0 | 2 |
| `amounts` | 46 | 0 | 0 | 0 |
| `formula` | 45 | 0 | 0 | 1 |
| `overrides` | 44 | 0 | 0 | 2 |
| `defLinks` | 41 | 0 | 2 | 3 |

## `wrong` Findings (0 fields)

None.

## `missing` Findings (2 fields)

- **`ITA-38-A3` (`38(a.3)`) — `defLinks` (`missing`):** The rule depends on two in-block rules it does not link. Its condition is an exchange 'described in subparagraph (a.1)(iii)', carried by ITA-38-A1, and its formula input tcgUnadjusted is 'that taxable capital gain determined without reference to this paragraph', which is the para. (a) amount carried by ITA-38-AF. Both are valid in-block targets (error pattern 17). Anchor: `"that would be an exchange described in subparagraph (a.1)(iii) if the interest were a share in the capital stock of a corporation"`
- **`ITA-40-1A3` (`40(1)(a)(iii)`) — `defLinks` (`missing`):** The formula input dispositionGain is 'the amount determined under subparagraph 40(1)(a)(i)', which ITA-40-1A carries and which is a valid in-block target. ITA-40-1.1, which re-reads the same ceiling, links ITA-40-1A; this rule does not (error pattern 17). Anchor: `"1/5 of the amount determined under subparagraph 40(1)(a)(i) in respect of the property"`

## `contestable` Findings (9 fields)

- **`ITA-248-TNG` (`248(1)`) — `statement` (`contestable`):** The rule's source entry ('taxable net gain from dispositions of listed personal property has the meaning assigned by section 41') does not appear in the s. 248(1) text of either packet, so the cross-reference and its quote could not be verified against the text supplied. This is a packet-coverage limit, not a demonstrated error; the term itself is confirmed only in s. 41(1). Anchor: `"taxable net gain for a taxation year from dispositions of listed personal property is 1/2 of the amount determined under subsection 41(2)"`
- **`ITA-54-ACB` (`54`) — `defLinks` (`contestable`):** Para. (c) turns on property 'previously disposed of', which is the defined term disposition in verb form, and ITA-248-DISP is in the block. Other rules in the block link it when they use the term; this one links only property. Anchor: `"reacquired by the taxpayer after having been previously disposed of by the taxpayer"`
- **`ITA-54-PR` (`54`) — `conditions` (`contestable`):** The conditions list carries the para. (c) designation test for individuals, para. (d) and para. (e), but not the para. (c.1) test for personal trusts (designation, named specified beneficiaries, no corporate or partnership beneficiary, the post-2016 trust types, no other designation). Those conditions appear only in the statement. Anchor: `"(c.1) where the taxpayer is a personal trust, unless"`
- **`ITA-54-POD` (`54`) — `conditions` (`contestable`):** Only the para. (f) extent limit is listed. Paras. (j) and (k) each exclude an amount only 'to the extent that' it is deemed a dividend, and rule-shape.md puts extent limits in conditions. The statement keeps the limit loosely for (j) and drops it for (k). Anchor: `"to the extent that the amount is deemed by subsection 84(2) or (3) to be a dividend received"`
- **`ITA-54.1-1` (`54.1(1)`) — `overrides` (`contestable`):** The deeming edge gives a provision ('54') as its target and marks it not encoded, while provision 54 is encoded in this block (ITA-54-PR). rule-shape.md gives a deeming edge a subject matter as target and has the checker, not the author, compute the encoded flag. A target naming the subject (a relocation year, deemed not a previous year for para. (d)) would fit the contract; the link to ITA-54-PR is already carried by defLinks and by the subjectTo edge on ITA-54-PR. Anchor: `"is deemed not to be a previous taxation year referred to in paragraph (d) of the definition principal residence in section 54"`
- **`ITA-39-1.1B` (`39(1.1)`) — `defLinks` (`contestable`):** The chapeau turns on gains and losses that 'would ... be capital gains or losses described under subsection (1)', and each formula consumes both the particular gains and the particular losses. ITA-39-1.1B links only ITA-39-1A and ITA-39-1.1C links only ITA-39-1B, so each rule leaves one of the two s. 39(1) definitions its formula relies on unlinked. Anchor: `"be capital gains or losses described under subsection (1)"`
- **`ITA-39-1.1C` (`39(1.1)`) — `defLinks` (`contestable`):** The chapeau turns on gains and losses that 'would ... be capital gains or losses described under subsection (1)', and each formula consumes both the particular gains and the particular losses. ITA-39-1.1B links only ITA-39-1A and ITA-39-1.1C links only ITA-39-1B, so each rule leaves one of the two s. 39(1) definitions its formula relies on unlinked. Anchor: `"be capital gains or losses described under subsection (1)"`
- **`ITA-40-1B` (`40(1)(b)`) — `overrides` (`contestable`):** The opening words of s. 40(1) govern para. (b) as much as para. (a), but this rule's override list is empty and the edge is carried only on ITA-40-1A. The block repeats the shared s. 40(2) chapeau edge on each of ITA-40-2A, 2B, 2C and 2G, so the treatment of shared chapeau words is inconsistent. The statement does say where the edge sits, so nothing is hidden. Anchor: `"Except as otherwise expressly provided in this Part"`
- **`ITA-40-2C` (`40(2)(c)`) — `formula` (`contestable`):** The formula is a bare subtraction that goes negative when the $1,000 amounts exceed the land gain. The text has no 'if any' words here and is not set out as a formula, so the choice follows the words and the statement records the reasoning. The other reading is that the result is the taxpayer's 'gain', which s. 40(1)(a) defines as 'the amount, if any', so a negative result would not be a gain. The statement's view that s. 257 does not reach this computation is a legal conclusion the text does not settle. Anchor: `"less the total of (A) $1,000, and (B) $1,000 for each taxation year ending after the acquisition date"`

## Bilingual Escalations (`diverge-escalate`: 1)

- **`ITA-54.1-2` (`54.1(2)`):** The two versions measure the 40 kilometres differently. EN: the unit was 'at least 40 kilometres farther from the ... new place of employment than was the taxpayer’s subsequent place or places of residence', which compares the unit's distance to the workplace with the later residence's distance to the workplace. FR: 'plus éloigné d’au moins 40 kilomètres de son nouveau lieu d’emploi ... que de son ou ses lieux ultérieurs de résidence', which on its grammar compares the unit's distance to the workplace with the unit's distance to the later residence. These give different results on the same facts and no narrower common reading covers both. The encoded statement follows EN.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 10)

- **`ITA-248-DISP` (`248(1)`):** Same structure and content. Minor drafting differences: para. (l) EN lists 'bond, debenture, note, certificate, mortgage or hypothecary claim' while FR omits a debenture; para. (d) EN 'paragraph (h) or (i)' against FR 'alinéas h) et i)'. Neither affects the encoded inclusions.
- **`ITA-248-PROP` (`248(1)`):** EN para. (a) reads 'a right of any kind whatever, a share or a chose in action'; FR reads 'les droits de quelque nature qu’ils soient, les actions ou parts' (no chose in action, adds parts). The shared meaning is carried by the opening words 'a right of any kind whatever', so the divergence does not change the reach of the definition.
- **`ITA-257` (`257`):** EN 'Except as specifically otherwise provided' against FR 'Sauf disposition contraire' (no 'specifically'); EN 'shall be deemed to be nil' against FR 'doit être considéré comme égal à zéro'; EN 'but for this section' has no FR counterpart. The shared meaning is the narrower EN reading: a negative formula result is nil unless a provision says otherwise.
- **`ITA-54-CP` (`54`):** FR para. a) carries stray words ('disposition de biens tous biens amortissables') and para. b) folds EN's 'if the property were disposed of' into 'dont la disposition se traduirait'. The meaning is the same.
- **`ITA-54-PR` (`54`):** Structure and substance match. Differences found: in (c.1)(iv) EN excludes a child who is 'a married person or a person who is in a common-law partnership or a person 18 years or over' while FR excludes only 'un enfant marié ou âgé de 18 ans ou plus'; in (c.1)(iii.1)(C)(II)2 EN requires that the trust 'arose before the beginning of the year' and FR does not; in para. (e) EN 'contributing to the use and enjoyment' against FR 'facilitant l’usage'. None of these sits in a part the rule encodes in detail, and the encoded summary holds under either version.
- **`ITA-54-SL` (`54`):** Para. (b): EN 'owns or had a right to acquire' against FR present tense 'est propriétaire ... ou a le droit de l’acquérir'. Para. (i): EN 'mortgage, hypothec, agreement for sale' against FR 'une hypothèque, une convention de vente'. The meaning is the same.
- **`ITA-38-A3` (`38(a.3)`):** EN subpara. (ii) reads '½ of the amount, if any, by which (A) ... exceeds (B)'; FR reads 'la moitié de l’excédent de la somme visée à la division (A) sur celle visée à la division (B)' without 'éventuel'. An excédent is not negative, so both floor the difference at zero.
- **`ITA-39-1A` (`39(1)(a)`):** Subpara. (i.1): EN refers to 'the criterion set out in paragraph 29(3)(b) of the Cultural Property Export and Import Act'; FR refers to 'critère d’intérêt énoncé au paragraphe 29(3)' without the paragraph. The shared meaning is the narrower EN reference. The rule does not encode the cross-reference at that level, so it is unaffected.
- **`ITA-40-1A3` (`40(1)(a)(iii)`):** The clause labels differ: EN uses (A) and (B) for the filing method and (C) and (D) for the two limbs of the ceiling; FR runs the filing method into the opening words and labels the two limbs (A) and (B). The content is the same. The statement's '(C)' and '(D)' are EN labels.
- **`ITA-46-5` (`46(5)`):** EN 'an arrangement, plan or scheme' against FR 'un arrangement, un mécanisme, un plan ou un régime' (four nouns for three). EN 'does not deal at arm’s length' and FR 'a un lien de dépendance' match. The meaning is the same.

## Not Checked

- s. 248(1) definition entry for 'taxable net gain from dispositions of listed personal property' (ITA-248-TNG), omitted from the filtered s. 248(1) XML packet
- Capital gains sub-blocks outside ita-capital-gains-core (ita-capital-gains-dispositions, ita-capital-gains-acb, ita-capital-gains-definitions)
- External ITA provisions (ss. 13, 53, 95(1), 249, 251, 251.1, 252) and Income Tax Regulations
- No Lean files or rule encodings were modified by this verification run
