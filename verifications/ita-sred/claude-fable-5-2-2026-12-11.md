# Verification Run — `ita-sred` (Anthropic Claude Fable 5.2, Blind Bilingual, 2026-12-11)

- **Block:** `ita-sred` (Income Tax Act I-3.3, ss. 127, 127.1, 37)
- **Statement hash:** stmt-92c024c0
- **Layer:** `second-reading` (independent blind bilingual judge (Anthropic Claude Fable 5.2 via Claude Code CLI); cross-contributor and cross-family check on @richardsondx's published ita-sred block)
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, Claude Code CLI)
- **Date:** 2026-12-11
- **Source version:** Justice Canada laws-lois-xml snapshot 855cdfc65207a6906c414e09a77d7f93267c5356 (Income Tax Act, I-3.3, EN and FR; lims:pit-date 2026-06-18)
- **Raw verdicts:** `verifications/ita-sred/claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 60 of 60 (34 right on all 8 fields)
- **Fields judged:** 480 (`ok`: 437, `wrong`: 8, `missing`: 7, `contestable`: 28)
- **Anchor verification:** 0 failures (all 43 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 38 agree, 19 diverge-shared-meaning, 3 diverge-escalate (all 60 of 60 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 57 | 0 | 0 | 3 |
| `actor` | 59 | 0 | 0 | 1 |
| `statement` | 49 | 4 | 0 | 7 |
| `conditions` | 53 | 2 | 5 | 0 |
| `amounts` | 57 | 0 | 0 | 3 |
| `formula` | 58 | 2 | 0 | 0 |
| `overrides` | 57 | 0 | 0 | 3 |
| `defLinks` | 47 | 0 | 2 | 11 |

## `wrong` Findings (8 fields)

- **`ITA-127-9-QE` (`127(9)`) — `statement` (`wrong`):** The paragraph (f) paraphrase tests arm's length against the performer ('another person or partnership with which the taxpayer does not deal at arm's length'). The text tests it between the taxpayer and the payee, and only 'to the extent' the work is performed by another person 'at a time when' that relationship exists. Both limits are dropped. Anchor: `"at a time when the taxpayer and the person or partnership to which the expenditure is paid or payable do not deal with each other at arm’s length"`
- **`ITA-127-9-SAB` (`127(9)`) — `statement` (`wrong`):** The closing sentence says variable B has a 'two-branch computation (including the 0.1 factor in the paragraph (b) branch)'. B has no branches, and no 0.1 factor appears anywhere in the definition. The two branches, paragraphs (a) and (b), belong to variable C. Anchor: `"C is (a) where the corporation’s expenditure limit for the particular year is nil"`
- **`ITA-127-9-ITC` (`127(9)`) — `statement` (`wrong`):** The statement calls paragraphs (a.2) to (a.4) 'flow-through amounts'. Only (a.2) and (a.21) are flow-through mining amounts; (a.3) is pre-production mining expenditure and (a.4) is apprenticeship expenditure. It also attaches the paragraph (l) and (m) limits to the consuming side, but they restrict the earning-side inclusions. Anchor: `"an apprenticeship expenditure of the taxpayer for the taxation year in respect of an eligible apprentice"`
- **`ITA-127-9-ITC` (`127(9)`) — `conditions` (`wrong`):** The first condition states the exclusion for outlays determined without subsections 127(26) and 78(4) as unconditional. In the text that exclusion applies only if paragraph (l) or (m) is met, the same as the paragraph (b) limb. Anchor: `"if (l) any of the income is exempt income or is exempt from tax under this Part"`
- **`ITA-127-9-ITC-A1` (`127(9)`) — `formula` (`wrong`):** A plain subtraction gives a negative paragraph (a.1) amount when the super-allowance total exceeds the pool, which would reduce the other earning amounts. The text describes an excess, which is nil when there is none, so the operator should be excess(pool, super). Anchor: `"15% of the amount by which the taxpayer’s SR&ED qualified expenditure pool at the end of the year exceeds"`
- **`ITA-127-10-1` (`127(10.1)`) — `formula` (`wrong`):** Paragraph (b) is an excess (FR 'l’excédent'), which is nil when the pool does not exceed the super-allowance total. With a plain subtraction a negative component becomes the least of the three and produces a negative addition. It should be excess(pool, super). Anchor: `"the amount by which the corporation’s SR&ED qualified expenditure pool at the end of the year exceeds"`
- **`ITA-127.1-2-3` (`127.1(2.3)`) — `statement` (`wrong`):** Statement says the Minister must be satisfied about 'the cross-shareholding'. Paragraph (b) is about the existence of a shareholder of one corporation who is not a shareholder of the other, which is the opposite of shared or cross shareholding. Anchor: `"the existence of one or more shareholders of the particular corporation who is not a shareholder of the other corporation"`
- **`ITA-127.1-2-3` (`127.1(2.3)`) — `conditions` (`wrong`):** The second condition repeats 'cross-shareholding'; the text refers to the non-common shareholder. Anchor: `"the existence of one or more shareholders of the particular corporation who is not a shareholder of the other corporation"`

## `missing` Findings (7 fields)

- **`ITA-37-8` (`37(8)`) — `defLinks` (`missing`):** The proxy election depends on subsection 37(10), encoded as ITA-37-10, which is not linked. Anchor: `"where a taxpayer has elected in prescribed form and in accordance with subsection 37(10) for a taxation year"`
- **`ITA-37-9` (`37(9)`) — `conditions` (`missing`):** The paragraph (b) reasonable-belief condition is not listed in conditions. Anchor: `"only if the taxpayer reasonably believes that the salary or wages is not subject to an income or profits tax imposed"`
- **`ITA-127-10-22` (`127(10.22)`) — `conditions` (`missing`):** The common-shareholder requirement is one of the three cumulative conditions. It is in the statement but not in the conditions list. Anchor: `"the particular corporation has issued shares to one or more persons who have been issued shares by the other corporation"`
- **`ITA-127-13` (`127(13)`) — `conditions` (`missing`):** The conditions give the transferee's 180-day payment and the non-arm's-length timing, but not the transferor's own 180-day payment requirement in (iii)(A)(II). Anchor: `"is paid by the transferor on or before the day that is 180 days after the end of the particular year"`
- **`ITA-127-27` (`127(27)`) — `conditions` (`missing`):** Paragraphs (a) to (d) are cumulative. The conditions list covers only (a) and (d), and omits (b) (cost was a qualified expenditure) and (c) (cost included in an amount that earned investment tax credit). Anchor: `"the cost, or a portion of the cost, of the particular property was a qualified expenditure"`
- **`ITA-127-29` (`127(29)`) — `conditions` (`missing`):** The conditions list covers only (c) and (d). It omits (a) (acquired in the year or any of the 10 preceding years) and (b) (cost was a qualified expenditure to the taxpayer). Anchor: `"the cost of the particular property was a qualified expenditure to the taxpayer"`
- **`ITA-127-29` (`127(29)`) — `defLinks` (`missing`):** Variable C is the amount added under subsection 127(27), encoded as ITA-127-27, which is not linked. Anchor: `"added to the taxpayer’s tax payable under subsection (27) in respect of the particular property"`

## `contestable` Findings (28 fields)

- **`ITA-37-1` (`37(1)`) — `amounts` (`contestable`):** Paragraph (g) carries a numeric multiplier (twice) that the statement mentions but amounts leaves out. Sibling rules record comparable factors (25%, 50%, 1/4). Anchor: `"an amount equal to twice the amount claimed under subparagraph 194(2)(a)(ii)"`
- **`ITA-37-1` (`37(1)`) — `defLinks` (`contestable`):** Paragraphs (c.2) and (c.3) depend on the encoded rules ITA-127-27, ITA-127-29, ITA-127-34 and ITA-127-30. Those rules say they feed 37(1), but this rule does not link to them. Anchor: `"all amounts added because of subsection 127(27), (29) or (34)"`
- **`ITA-37-1-1` (`37(1.1)`) — `overrides` (`contestable`):** targetEncoded is false although paragraph 37(8)(c) is carried in encoded rule ITA-37-8 (other edges to 37(8) are marked true). The note also paraphrases 37(8)(c) loosely: it says prosecution of SR&ED is not itself a business to which SR&ED is related. Anchor: `"Notwithstanding paragraph 37(8)(c)"`
- **`ITA-37-1-5` (`37(1.5)`) — `defLinks` (`contestable`):** Paragraph (b) depends on subsection 37(1.4) (encoded ITA-37-1-4), and paragraph 37(9)(b) qualifies paragraph (a), yet defLinks is empty. Anchor: `"if this Act were read without reference to subsection (1.4)"`
- **`ITA-37-2` (`37(2)`) — `defLinks` (`contestable`):** The statement defers to the 37(8) rule for the subsection (2) reading rules, but ITA-37-8 is not linked. Anchor: `"where the references occur in subsection 37(2), include only"`
- **`ITA-37-8` (`37(8)`) — `statement` (`contestable`):** Statement calls the clause (a)(ii)(B) items 'the listed current expenditures', but subclause (B)(III) brings in the capital expenditure of (A)(III), and (B)(II) (contract SR&ED) is not mentioned. Anchor: `"an expenditure described in subclause (A)(III), other than an expenditure in respect of general purpose office equipment or furniture"`
- **`ITA-37-8` (`37(8)`) — `overrides` (`contestable`):** 'despite' is the modern form of 'notwithstanding', and the block records 'Notwithstanding' words as kind notwithstanding elsewhere (37(1.1), 127(10.21)). Kind 'exception' is inconsistent here. Anchor: `"despite paragraph (a), references to expenditures on or in respect of scientific research and experimental development must not include"`
- **`ITA-37-9` (`37(9)`) — `actor` (`contestable`):** Actor is limited to a taxpayer paying a specified employee, but paragraph (b) applies to salary or wages of any employee for 37(1.5)(a). Anchor: `"includes, for the purpose of paragraph (1.5)(a), an amount paid in respect of an expense incurred for salary or wages paid to an employee"`
- **`ITA-37-9` (`37(9)`) — `statement` (`contestable`):** Statement reproduces all of paragraph (b) and then says only its head is encoded; the self-description contradicts the content. Anchor: `"by a government of that other country"`
- **`ITA-37-11-1` (`37(11.1)`) — `defLinks` (`contestable`):** The rule depends on the subsection 37(11) form (encoded ITA-37-11), but defLinks is empty; sibling rules link their referenced subsections. Anchor: `"is not contained in the form referred to in subsection (11)"`
- **`ITA-37-12` (`37(12)`) — `defLinks` (`contestable`):** The rule depends on subsection 37(11) (encoded ITA-37-11), but defLinks is empty. Anchor: `"in accordance with subsection 37(11)"`
- **`ITA-127-9-CP` (`127(9)`) — `statement` (`contestable`):** The statement drops 'on all or part of the person's taxable income'. Without it, paragraph (b) can be read as covering only fully exempt persons, but the text also covers partly exempt ones. Anchor: `"from tax under this Part on all or part of the person’s taxable income"`
- **`ITA-127-9-TS` (`127(9)`) — `statement` (`contestable`):** The definition's own text is not in the supplied EN or FR XML; the term appears only where other definitions use it. The statement and quote, including whether (i) and (ii) attach only to paragraph (b), could not be checked against the source. It matches my recollection of the provision, but that is not verification. Anchor: `"by a taxable supplier in respect of the amount"`
- **`ITA-127-9-QE` (`127(9)`) — `defLinks` (`contestable`):** The definition is built on the expenditure classes in paragraphs 37(1)(a) and (b), which are encoded as ITA-37-1, but there is no link to that rule. Anchor: `"an expenditure described in subparagraph 37(1)(a)(i)"`
- **`ITA-127-9-POOL` (`127(9)`) — `amounts` (`contestable`):** The 12-month filing period is a numeric limit that amounts does not record. ITA-127-13 records its 180-day deadline as an amount. Anchor: `"by the day that is 12 months after the taxpayer’s filing-due date for the year"`
- **`ITA-127-9-SAB` (`127(9)`) — `amounts` (`contestable`):** The value is right, but the label attributes it to a 'subsection 127(11.1) rate computation'. The $200,000 assumption sits in subparagraph (b)(ii) of variable C in this definition. Anchor: `"its taxable income for the year were less than $200,000"`
- **`ITA-127-9-ITC` (`127(9)`) — `defLinks` (`contestable`):** Paragraph (e) depends on subsection 127(10.1), encoded as ITA-127-10-1. That rule links here, but this rule does not link back. Anchor: `"an amount required by subsection 127(10.1) to be added in computing the taxpayer’s investment tax credit"`
- **`ITA-127-9-ITC-A1` (`127(9)`) — `statement` (`contestable`):** The statement infers from the missing 'if any' that the amount can be negative. An 'amount by which X exceeds Y' (FR 'excédent') exists only when X exceeds Y, so the usual reading is nil otherwise. Anchor: `"15% of the amount by which the taxpayer’s SR&ED qualified expenditure pool at the end of the year exceeds"`
- **`ITA-127-6` (`127(6)`) — `defLinks` (`contestable`):** Paragraph (b) depends on subsection 127(5), encoded as ITA-127-5, which is not linked. Anchor: `"the amount deducted under subsection 127(5) from its tax otherwise payable under this Part for the immediately preceding taxation year"`
- **`ITA-127-10-1` (`127(10.1)`) — `kind` (`contestable`):** The subsection is a mandatory computation rule ('there shall be added'), not a definition of a term. Anchor: `"there shall be added in computing the corporation’s investment tax credit at the end of the year"`
- **`ITA-127-10-2` (`127(10.2)`) — `defLinks` (`contestable`):** The limit exists only for subsection 127(10.1), encoded as ITA-127-10-1, but defLinks is empty. Anchor: `"For the purpose of subsection (10.1), a particular Canadian-controlled private corporation’s expenditure limit"`
- **`ITA-127-10-22` (`127(10.22)`) — `kind` (`contestable`):** The subsection is a deeming rule, not a definition. The deeming is captured only in overrides. Anchor: `"the particular corporation is deemed not to be associated with the other corporation"`
- **`ITA-127-10-6` (`127(10.6)`) — `defLinks` (`contestable`):** The limit exists only for subsection 127(10.1), encoded as ITA-127-10-1, which is not linked. Anchor: `"For the purpose of subsection (10.1), a particular eligible Canadian public corporation’s expenditure limit"`
- **`ITA-127-13` (`127(13)`) — `kind` (`contestable`):** The subsection is a deeming rule that moves pool amounts between taxpayers, not a definition. Anchor: `"is deemed to be (d) an amount determined in respect of the transferor"`
- **`ITA-127-13` (`127(13)`) — `statement` (`contestable`):** The paragraph (c) paraphrase gives only branch (iii)(A). It omits the alternative branch (iii)(B), the requirement in (A)(II) that the transferor pay the expenditure within 180 days, and the reading without subsections 127(26) and 78(4). Anchor: `"an amount added because of this subsection to the transferor’s SR&ED qualified expenditure pool at the end of the particular year"`
- **`ITA-127.1-2-QC` (`127.1(2)`) — `defLinks` (`contestable`):** The statement relies on the subsection 127.1(4) short-year gross-up, encoded as ITA-127.1-4, but does not link it. Anchor: `"For the purpose of the definition of qualifying corporation in subsection (2)"`
- **`ITA-127.1-2-01` (`127.1(2.01)`) — `statement` (`contestable`):** Statement follows EN: A covers expenditures 'other than expenditures of a current nature' (capital). FR element A reads 'sauf une dépense en capital', the same words as element C, which makes A non-capital. The rule adopts the EN reading without recording the conflict. Anchor: `"au titre d’une dépense admissible (sauf une dépense en capital) engagée par la société au cours de l’année"`
- **`ITA-127.1-2-3` (`127.1(2.3)`) — `overrides` (`contestable`):** The edge reads as 127.1(2.3) being subject to 127.1(2.2). The text makes (2.2) conditional on (2.3), so the direction is inverted. Anchor: `"Subsection (2.2) applies to the particular corporation and the other corporation referred to in that subsection only if the Minister is satisfied that"`

## Bilingual Escalations (`diverge-escalate`: 3)

- **`ITA-127-9-TS` (`127(9)`):** No EN/FR divergence was observed. The definition of 'taxable supplier' / 'fournisseur imposable' is absent from the supplied XML in both languages, so no bilingual reading was possible. Escalated so the source text can be supplied.
- **`ITA-127-9-SAB` (`127(9)`):** No EN/FR divergence was observed. The FR definition 'avantage relatif à la superdéduction' is absent from the supplied FR XML; the term appears only inside other provisions. The second reading was done on EN alone. Escalated so the FR text can be supplied.
- **`ITA-127.1-2-01` (`127.1(2.01)`):** EN A(a) is 'other than expenditures of a current nature' (capital expenditures). FR A a) is 'sauf une dépense en capital' (non-capital), identical to FR C a). The two versions cover opposite classes, so there is no shared meaning. The FR reading makes A and C the same, which points to a FR drafting error, but that needs a purposive (step two) resolution.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 19)

- **`ITA-37-1` (`37(1)`):** FR chapeau says 'peut déduire ... un montant qui ne dépasse pas l’excédent éventuel' and has no express counterpart to 'such amount as the taxpayer claims'. FR f.1)(ii) says 'montant déduit' where EN says 'amount claimed'. The supplied FR e)(i) is truncated ('à un montant de remplacement visé par'). The operative meaning is the same in both versions.
- **`ITA-37-3` (`37(3)`):** EN describes agencies 'carrying on activities in the field of scientific research'; FR says 'qui se livre à des activités de recherche scientifique et de développement expérimental'. EN 'Defence Research Board' is rendered 'Conseil national de recherches pour la défense'. The power to seek advice is the same.
- **`ITA-37-6` (`37(6)`):** EN 'an amount claimed under subsection (1)' against FR 'la somme déduite en application du paragraphe (1)'. An amount claimed under 37(1) is the amount deducted, so the meaning is shared.
- **`ITA-37-8` (`37(8)`):** Paragraph (b): EN 'extension of that business' against FR 'croissance de cette entreprise'. EN 'include only' against FR 'se limitent'. Both read as SR&ED that may lead to or facilitate the business expanding.
- **`ITA-37-9` (`37(9)`):** EN 'reasonably believes' against FR 'a des motifs raisonnables de croire'. Shared meaning: a belief held on reasonable grounds.
- **`ITA-37-9-2` (`37(9.2)`):** EN condition (a) requires that the corporation 'employs an individual who is a specified employee'; FR says only 'le particulier est l’employé déterminé de la société'. A specified employee is necessarily an employee, so the meaning is shared.
- **`ITA-37-9-3` (`37(9.3)`):** EN 'all of the members' and 'may be claimed' against FR 'les membres' and 'peut être déduit'. The allocation cap is the same.
- **`ITA-37-9-4` (`37(9.4)`):** EN 'is deemed not to have been filed' against FR 'n’est considérée comme présentée au ministre que si'. Deeming and 'considered' have the same effect here.
- **`ITA-127-9-GA` (`127(9)`):** FR says 'Aide reçue d’un gouvernement' (received) where EN says 'assistance from a government'. FR says 'autre administration' where EN says 'other public authority'. The scope and the exclusions are the same.
- **`ITA-127-9-CP` (`127(9)`):** FR paragraph b) lists 'le gouvernement fédéral, un gouvernement provincial, une municipalité ou une autre administration canadienne' where EN says 'a Canadian government or municipality or other Canadian public authority'. FR adds 'à la fois' to make (i) and (ii) cumulative. The meaning is the same.
- **`ITA-127-9-QE` (`127(9)`):** FR g) says 'ou pour le compte d’une telle personne' where EN says 'to or for the benefit of'. FR h) says 'aux termes des paragraphes (18) à (20)' where EN says 'any of subsections 127(18) to 127(20)'. The supplied FR c) is garbled ('une dépense prévue par r contribuable a engagée'). The meaning is the same.
- **`ITA-127-9-ITC` (`127(9)`):** FR uses 'dépense' alone for 'outlay, expense or expenditure' and 'des 10 années d’imposition précédentes' without 'immediately'. FR l) says 'le revenu, en tout ou en partie' where EN says 'any of the income'. The structure (excédent éventuel, paragraphs a) to k), the closing exception with l) and m)) is the same.
- **`ITA-127-10-3` (`127(10.3)`):** FR says 'le montant qui lui est ainsi attribué' (allocated to it), which is more explicit than EN 'the amount so allocated'. FR 'si le total des montants ne dépasse pas' drops 'so allocated'. The meaning is the same.
- **`ITA-127-10-6` (`127(10.6)`):** FR uses 'revenu annuel' for EN 'annual revenue'; 'revenu' can also mean income, but the reference to financial statements gives the same sense. FR says 'se terminant immédiatement avant' where EN says 'ending before'. The formula and thresholds are identical.
- **`ITA-127-13` (`127(13)`):** FR defines both 'cédant' and 'cessionnaire' for subsections (13), (15) and (16); EN limits 'transferee' to (13) and (15). FR (iii)(A)(I) says 'est engagée' where EN says 'would be incurred'. The least-of test, both deemings and the nil rule match.
- **`ITA-127-27` (`127(27)`):** FR is restructured ('Un montant est ajouté ... si les conditions suivantes sont réunies') and uses the present tense 'acquiert'. FR c) says 'a été inclus, selon ce qu’il est raisonnable de considérer' where EN says 'can reasonably be considered to be included'. The lesser-of and the 25% and 50% bases match.
- **`ITA-127-30` (`127(30)`):** EN says 'the amount, if any, by which'; FR says 'l’excédent de la somme visée à l’alinéa a) sur la somme visée à l’alinéa b)' without 'éventuel'. Both describe a non-negative excess.
- **`ITA-127.1-2-EC` (`127.1(2)`):** EN (iii) 'any combination of persons each of whom is a person referred to in subparagraph (i) or (ii)' against FR 'par des personnes visées aux sous-alinéas (i) et (ii)'. Shared meaning: control by any mix of the listed persons.
- **`ITA-127.1-2-RITC` (`127.1(2)`):** FR letters the four totals a) to d) where EN uses (d) to (g), so EN 'paragraph (f)' corresponds to FR 'alinéa c)'. FR c)(i) says 'le montant à ajouter' where EN says 'the portion of the amount'. The computation is the same.

## Not Checked

- External Income Tax Act sections outside ss. 37, 127, and 127.1 and Income Tax Regulations Part XXIX.
- Lean 4 property proofs and boundary suites (verified separately by the Lean kernel).
- Rules were not modified by this verification run.
