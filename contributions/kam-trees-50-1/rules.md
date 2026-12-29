# City of Kamloops · Tree Protection Bylaw No. 50-1 — Rules review

This source review covers the provisions indexed in the Text file for this block ([`text.md`](text.md), same folder). It states the expected behaviour a Lean implementation must match, provision by provision. The record indexes and describes the provisions only. It reproduces no bylaw text and no table values. The Schedule "A" setback table is described by its structure, and its values are read in the pinned consolidation.

Claim: none yet · Proposed block `kam-trees-50-1`

Reviewer status, stated plainly:
- The drafter is an AI agent (Claude Opus 5.5, via Claude Code).
- Two second readings by separate model runs checked a rule-by-rule implementation against the source: one by Claude, one by GPT-6.3 Astra. Each finding was closed and re-judged by the reader who raised it.
- The twelve points where the source supports two readings (E1–E12, below) went to a Layer 6 adjudication by a third model family: Gemini Helium, via Antigravity. It settled nine. Three (E1, E6, E11) stay open as marked contestable points.
- No human has reviewed this record, and no independent approval is asserted.

## Source versions

| Source | Version used |
| --- | --- |
| Tree Protection Bylaw No. 50-1, 2017, City of Kamloops consolidation | 14 pages, PDF modification date December 30, 2025, includes Bylaws No. 50-2 and 44-13. SHA-256 `5a6fe4e0ab610fb9d9ae8906eb52b179e808e4b9fb88c20a8526ab06b5fc6908`. |

The consolidation states that it is not the legal text. The original bylaw and the two amending bylaws were not consulted. A conclusion in this record that depends on exact wording should be confirmed against them.

## What this layer checks

The Rules layer checks seven things, in order:

1. Where the tree stands: Boulevard, other City Lands, or Private Lands. The route depends on it, and a result records it.
2. Whether the work is City work exempt under § 5.2. The exemption is checked first, but only with its conditions, including Director approval where the City proposes the work.
3. Whether a Division Four prohibition is engaged: Cutting Down or Tree-damaging Activity under § 4.1, and separately §§ 4.2 and 4.3.
4. Which route out of § 4.1 applies, if any: a Division Five exemption, a Tree Cutting Permit complied with strictly, or a Director requirement to cut a Hazardous Tree under Division Seven.
5. The permit path under Division Six, including the separate rule in § 6.5 for trees identified in an issued permit.
6. The hazard path under Division Seven, and reconsideration under Division Eight.
7. What follows a contravention: replacement under Division Ten, root damage costs under Division Eleven, and offences under Division Twelve.

A pass on one check is no evidence for another. In particular, holding a Tree Cutting Permit does not make Boulevard work lawful. An owner exemption does not override the terms of a permit that identifies the tree.

## Typed quantities

An implementation for this block needs these quantities as distinct typed fields. Mixing any two of them is a defect this layer is meant to catch.

| Quantity | Unit or type | Used by |
| --- | --- | --- |
| Land class | one of: Boulevard, other City Lands, Private Lands | Route selection; Division Nine; § 5.1; Schedule "A"; § 10.1 |
| Own land | whether the Person is on their own Private Lands, or acting for that owner there | § 5.1 (E10) |
| City authority | whether the work is done by or under the authority of the City | § 5.2 |
| City work class | one of: work on City Lands; installing, repairing or maintaining public works or services; cutting or removing part of a Hazardous Tree under the bylaw | § 5.2 |
| City proposal and Director approval | two separate facts | § 5.2 proviso |
| Tree height | metres | § 5.1(c) |
| Tree diameter | centimetres, with the measuring point recorded | § 5.1(c) (E6, open); the Schedule "A" setback |
| Parcel area and zoning | hectares; zoning under the City's Zoning Bylaw | § 5.1(d) |
| Exemption ground | one of § 5.1(a) to (h), or none | Recorded before any permit route is applied |
| Permit facts | issued or not; whether it specifically permits the Person to cut the tree; whether every term was complied with; whether the tree is identified in it | § 4.1(ii); § 6.5 |
| Hazard determination and requirement | Director determination; notice served; requirement to cut | § 4.1(iii); §§ 7.1 and 7.2 |
| Notice service | personal service or registered mail, with the posting or service date | § 7.1 deemed receipt (E9) |
| Decision type | permit refusal, § 7.1 notice, or other | § 8.1 (E8) |
| Day counts | whole days, and business days for § 7.1 mail | §§ 7.1, 8.2(a), 10.1, 11.1 |
| Trunk share on Private Lands | percent | §§ 4.3 and 11.1 location rule; § 9.4 cost split |
| Offence days per tree | whole days, at least one per tree | §§ 12.3 and 12.4 |

Days and business days stay separate fields. Only the § 7.1 registered-mail deeming counts business days.

## Expected behaviour by anchor

| Anchor | Expected behaviour |
| --- | --- |
| Enacting clauses 1–3 | Citation, repeal of the 1998 bylaw, and the division list. No operative rule for a tree. |
| §§ 1.1–1.5 | Interpretation. Enactments and bylaws are read as amended or replaced. Undefined words take their meaning from the Local Government Act, the Community Charter or the Interpretation Act. Headings do not limit scope. Schedule "A" forms part of the bylaw and is enforceable like it. |
| § 2.1 | Definitions. A defined term is read with its definition everywhere it is capitalized. Hazardous Tree requires a Director determination informed by a Certified Arborist. Tree includes roots, branches and any part of a tree. Tree Protection Zone is set by the Director, not by a fixed distance. |
| § 3.1 | Delegation to the Director. The Director carries out and enforces the bylaw. |
| § 4.1 | Prohibition on Cutting Down a Tree, and separately on Tree-damaging Activity, by doing it or by permitting it. Three routes out, each checked and recorded: (i) a Division Five exemption for that tree; (ii) a permit obtained first that specifically permits the Person to cut the tree, with strict compliance with every term and with the bylaw; (iii) compliance with a Director requirement under Division Seven. Read with § 6.5, a permit that covers a Tree-damaging Activity satisfies route (ii) for § 4.1(b) (E7, settled). |
| § 4.2 | A separate prohibition on letting leaves or debris accumulate on a roadway or lane adjoining Private Lands or a Boulevard. Not a § 4.1 matter, and Division Five does not exempt it. |
| § 4.3 | A separate prohibition on letting roots from a Private Lands tree damage or interfere with City or private utility infrastructure on, over or under a Boulevard or City Lands. A tree counts as on Private Lands by the trunk-share rule in the section. |
| § 5.1 | Owner exemption from § 4.1 only, for a Person on their own Private Lands, for trees on those lands that meet one of grounds (a) to (h). Each ground has its own conditions, and the ground relied on is named. Ground (a) needs a Tree Risk Assessor determination. Ground (c) needs both the height limit and the diameter limit. Ground (d) needs both the parcel size and Residential zoning. Ground (e) reaches only as far as the approved development requires trees to be cut. Ground (g) needs a permit under the Watercourses Regulations Bylaw. Ground (h) covers the three listed invasive species only. Never available on City Lands or a Boulevard. |
| § 5.2 | The whole bylaw does not apply to City work of the three listed classes, done by or under City authority. Where the City proposes to cut a tree or carry out a Tree-damaging Activity, the Director must first review and approve the work. Without that approval, the exemption does not apply. It reaches § 9.3, so approved work under City authority need not be done by the Department itself (E3, settled). It does not lift the § 9.4 cost-sharing precondition (E2, settled). |
| § 6.1 | Application to the Director on the Director's form, with the fee set by Fees and Charges Bylaw No. 44-14. No fee for Hazardous Trees under Division Seven. One permit per parcel or property affected. Fee amounts are not part of this layer. |
| § 6.2 | The Director's discretion on a complete application: issue, refuse, or issue with terms and conditions. |
| § 6.3 | Powers when considering an application: inspect the site, require further information at the applicant's cost (the listed plans and reports), or refer the application. Each is optional. |
| § 6.4 | Discretion to refuse for any reason. The four listed grounds are examples and do not limit the discretion. Ground (b) has its own exception for a riparian development permit. |
| § 6.5 | A tree identified in an issued permit may be cut only strictly per that permit, and a Tree-damaging Activity only strictly per it. This binds even a Person who could otherwise rely on § 5.1. |
| § 7.1 | On a Director determination that a Private Lands tree is a Hazardous Tree, the Director must notify the owner in writing at once and require the tree, or part of it, to be cut within the period the section states. Notice is valid by personal service, or by registered mail to the address on the current assessment roll. A mailed notice is deemed received the stated number of business days after posting. For a mailed notice, the deemed receipt date is the delivery date, and the removal period runs from it (E9, settled). |
| § 7.2 | If the owner does not comply in time, the Director may, without further notice, ask Council to impose a remedial action requirement under the Community Charter. This is a request to Council, not a Director order. |
| § 8.1 | A Person subject to a § 6.4 refusal or a § 7.1 notice may request reconsideration by Council, through the Corporate Officer, in accordance with § 8.2. Every permit refusal is a § 6.4 refusal, since § 6.4 covers refusal for any reason, so every refusal is reconsiderable (E8, settled). |
| § 8.2 | Both conditions apply: (a) the request is made in writing within the window after receipt of the notice or refusal; (b) it gives a delivery address, the particulars of the trees, and the reasons. A request missing either is not in accordance with § 8.2. |
| §§ 8.3–8.5 | The Corporate Officer schedules the hearing. The applicant may address Council, and the Director may be questioned. Council may confirm, set aside or alter the decision. |
| § 9.1 | Duty on the owner or occupant of Private Lands adjoining a Boulevard to water the Boulevard trees adjoining their lands. |
| § 9.2 | No Person may cut, plant, prune or spray a Boulevard tree, or carry out a Tree-damaging Activity on a Boulevard. Holding a Tree Cutting Permit does not lift this. |
| § 9.3 | Only the City's Parks, Recreation, and Cultural Services Department may do that work. Requests go to the Department for evaluation. |
| § 9.4 | Where the City is asked to cut a Boulevard tree that it did not plant, that self-seeded, or that straddles the property line, the work waits for a cost-sharing agreement with the adjacent owner. The City calculates the split from the tree's shares on each side, and may obtain a survey at its own cost. This binds the City despite § 5.2 (E2, settled). |
| § 9.5 | Boulevard and City Lands trees near excavation or construction on adjacent Private Lands are protected under Schedule "A". |
| § 10.1 | On written notice from the Director, a Person whose contravention led to a tree being cut must, within the period stated: for Private Lands trees, plant and maintain Replacement Trees on those lands; for City Lands trees, pay the Replacement Cost Amount. This is in addition to any offence. Any contravention that contributes to the cutting is enough, reading "attributes to" as "contributes to" (E5, settled). Whether the City must spend the payment on replacement trees is open (E11). |
| § 11.1 | On written notice, a Person whose Private Lands tree roots damaged City or private infrastructure, where the Director deems repair necessary, pays the City's Actual Cost of repair within the period stated. In addition to any offence. |
| § 12.1 | General prohibition on contravening the bylaw. |
| § 12.2 | Every contravention, permitted contravention, or failure to do a required act is an offence. Liability is a ticket fine under the Municipal Ticket Utilization Bylaw, a Community Charter fine within the stated range plus costs and orders, or both. Amounts are not extracted in this layer. |
| § 12.3 | Each day an offence continues is a separate offence. |
| § 12.4 | A separate offence for each tree cut, damaged, or not replaced or maintained as required. Days and trees combine: a count is per tree, then per day for that tree. |
| § 12.5 | The City may seek court orders under Community Charter s. 263.1 for remedy or compensation, with compensation capped at the Small Claims Act limit. |
| Schedule "A", first part | Guidelines for trees on Boulevards and other City Lands next to construction or development activity: no cutting or Tree-damaging Activity; the builder protects trees at their own expense and posts security; relocation only with the Director's prior written consent; the City draws on the security if protection fails. |
| Schedule "A", second part | Construction-site guidelines: fencing at the drip line before a Building Permit issues, with a setback rule per unit of trunk diameter and a table; no heavy equipment or stockpiling within the drip line; no utility lines interfering; no attachments to trees; precautions against contaminants; careful excavation, tunnelling and backfill; clean cuts on exposed roots above the stated size; approved backfill soil; summer watering. It reaches trees on Boulevards and other City Lands, the opening sentence's scope and the only incorporation § 9.5 makes, not private construction sites (E4, settled). |

## Expected behaviour, the Schedule "A" setback

- The stated rule sets the setback from the base of the tree in proportion to trunk diameter, at a fixed setback for each fixed step of diameter. Diameter is dbh, measured at 1.4 m above ground, per the Schedule's footnote.
- The table prints a metric column and an imperial column side by side. The imperial column follows the stated rule on every row. Three metric rows print a setback that differs from the rule applied to the printed metric diameter. The last row is printed open-ended.
- Whether the rule or the printed row governs, and whether the last row caps the setback, is contestable point E1. An implementation records which reading it applies and never silently mixes the two.
- The fence goes at the drip line. The footnote defines the drip line as the ground under the canopy, out to the tips of the longest branches. The setback rule and the drip line are separate measures.

## Contestable points

Each point below has two readings that the source supports. They were raised by the drafter or by one of the second readers. They went to a Layer 6 adjudication by a third model family (Gemini Helium, via Antigravity), which grounded each verdict in the text and the modern principle of statutory interpretation. The implementation follows the nine settled verdicts. The three open points are marked: the rule states the open question as a `Contestable point` in its conditions or statement, and no reading is chosen.

| Point | Question | Reading A | Reading B | Adjudication | Implementation |
| --- | --- | --- | --- | --- | --- |
| E1 | Setback table rows that depart from the stated rule, and trees above the last row | The stated rule governs, and the table illustrates it | The printed rows govern, and the last row caps the setback | Open: the rule and the table conflict directly, and neither reading accounts for all the enacted text | Contestable point on the setback rule. A generator check reports the off-rule rows. |
| E2 | Does § 5.2 lift the § 9.4 cost-sharing precondition? | Yes, literally: § 5.2 reaches the whole bylaw | No: § 9.4 is the specific rule for City Boulevard work | B: the literal reading would leave § 9.4 nothing to govern | No § 5.2 edge to § 9.4. In the properties, City Boulevard work that § 9.4 covers waits for the agreement. |
| E3 | Does § 5.2 lift the § 9.3 rule that only the Department may do Boulevard work? | Yes, literally | No: § 9.3 allocates the work within the City | A: § 5.2 expressly exempts City-authorized work; § 9.3 still binds everyone else | § 5.2 edge to § 9.3 |
| E4 | Does the second part of Schedule "A" reach private construction sites? | Boulevard and City Lands trees only, the only incorporation § 9.5 makes | Any tree protected on a construction site | A: the opening scope clause matches § 9.5, and § 1.5 enforces that scope without widening it | Scope condition on each construction-site guideline |
| E5 | The causal link for § 10.1 ("attributes to or results in") | Any contribution to the cutting | Only a contravention that results in the cutting | A: "attributes to" is a slip for "contributes to", and the reading avoids surplusage | Condition on both § 10.1 rules |
| E6 | Measuring point for the § 5.1(c) diameter | dbh, the bylaw's only stated measure | Ordinary meaning, unsettled | Open: dbh appears only in a Schedule "A" footnote | Contestable point on § 5.1(c) |
| E7 | Can a permit authorize a Tree-damaging Activity under § 4.1(ii)? | No: route (ii) names only Cutting Down | Yes, read with § 6.5 | B: a harmonious reading gives § 6.5's second clause effect | § 4.1(b) condition and edge note |
| E8 | Is a refusal under § 6.2 alone open to reconsideration? | Yes: every refusal is a § 6.4 refusal | No: § 8.1 lists § 6.4 only | A: otherwise the Director could defeat reconsideration by citing § 6.2 | § 8.1 condition. The properties have one refusal case, which is reconsiderable. |
| E9 | When does the § 7.1 removal period start for mailed notice? | From deemed receipt | From actual delivery | A: read with § 8.2(a), deemed receipt fixes one clock for mail | Deeming edge, and the removal deadline in the properties |
| E10 | Does "any Person on their own Private Lands" cover a contractor acting for the owner? | Only the owner | Anyone acting on the owner's authority | B: Reading A gives absurd results; § 5.1(a)–(h) describe trees and lands, not the cutter's title | § 5.1 actor and condition |
| E11 | Does § 10.1(b) bind the City's use of the payment? | A binding restriction on use | A statement of purpose | Open: no "shall" weighs against a duty, and the purpose text weighs against unrestricted use | Encoded as a City duty, carrying a contestable point |
| E12 | Modifier scope in the backfill guideline | Both modifiers qualify both kinds of soil | Each qualifies one | A: one unpunctuated coordination, so both modifiers distribute | Rule statement |

## Scope checks that bind this layer

- Fee amounts come from Fees and Charges Bylaw No. 44-14, pinned to its own version. Ticket fines come from the Municipal Ticket Utilization Bylaw No. 43-6. Neither is extracted here.
- The Zoning Bylaw (§ 5.1(d)), the Watercourses Regulations Bylaw (§ 5.1(g)), the Urban/Wildland Interface Policy (§ 5.1(f)), the Riparian Areas Regulation and its development permit guidelines (§ 6.4(b)), and the Assessment Act definition of managed forest land (§ 5.1(b)) enter as caller-supplied facts. Each must be pinned before a result relies on it. `kam-zoning-55` is a prerequisite for this reason.
- The Guide for Plant Appraisal and ANSI A300 are standards by reference with floating editions. A result that depends on them names the edition used.
- Community Charter remedial action (§ 7.2) and sentencing powers (§ 12.5) are provincial procedures outside this block.

## Checks for the implementation revision

These checks use test inputs supplied by the reviewer. A day count or dimension in a check is a test input, not a value read from the bylaw.

| Input | Expected reading |
| --- | --- |
| City-proposed cutting on City Lands, no Director approval | § 5.2 does not apply, and the rest of the bylaw does. |
| Same work, Director approved | § 5.2 applies. |
| City work on Private Lands that is not public works and not hazard removal | § 5.2 does not apply. It needs one of the listed classes. |
| Owner on their own Private Lands, § 5.1 ground recorded, tree identified in an issued permit, cut outside the permit's terms | Unlawful under § 6.5. The owner exemption does not override the permit. |
| Private Person with a permit, Boulevard tree | Unlawful under §§ 9.2 and 9.3. A permit does not open a Boulevard. |
| Permit holder on Private Lands, every term complied with | § 4.1(ii) route satisfied. |
| Permit holder, one term breached | Route (ii) fails. Strict compliance is part of the route. |
| Owner relying on § 5.1 on City Lands | Defect. § 5.1 is limited to the Person's own Private Lands. |
| Request for reconsideration on the last day of the § 8.2(a) window, and on the day after | The first is in time, the second is not. |
| Two trees cut, one offence continuing for several days | Separate offences per tree, and per day for the continuing one. A tree cut on a single day still counts once. |
| Mailed § 7.1 notice posted on a Friday | Deemed receipt counts business days only. Weekends do not count. |

## Implementation

The rule-by-rule implementation of this block is in this PR and was checked against this review:
- `tools/rules_kam-trees-50-1.py`, the generator. It checks every rule's quote against the source, every override's trigger words, section coverage, and the Schedule "A" setback rows against the stated rule.
- `CaLaw/Rules/KamTrees501.lean`, the rendered rules: 96 rules (30 of them definitions) and 81 override edges, with kernel theorems proved `by decide`.
- `CaLaw/Rules/KamTrees501Properties.lean`, hand-written properties: the cutting order, the § 5.2 proviso, the § 6.5 override, notice timing in business days, reconsideration windows, and offence counts.
- `results/kam-trees-50-1-rules.json`, the generated rule data.

`lake build CaLaw` passes on Lean 4.23.0, with no `sorry` and no `native_decide`. The block is not yet in `docs/rules-blocks.json`, because it has no claim.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/8156 and run `shasum -a 256` on it. The hash must match the source table above. Read the Schedule "A" setback table on PDF page 13 for any setback value. This record states the table's structure only. Record the access date with any extraction.
