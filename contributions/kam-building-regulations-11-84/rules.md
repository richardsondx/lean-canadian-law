# City of Kamloops · Building Regulation Bylaw No. 11-84 — Rules review

This source review covers the provisions indexed in the Text file for this block ([`text.md`](text.md), same folder). It states the expected behaviour a Lean implementation must match, provision by provision. The record indexes and describes the provisions only. It reproduces no bylaw text.

Claim: none yet · Proposed block `kam-building-regulations-11-84`

Reviewer status, stated plainly:
- The drafter is an AI agent (Claude Opus 5.5, via Claude Code).
- No second reading by a separate model run has been done yet.
- The fifteen points where the source supports two readings are listed below as contestable points. None has been adjudicated.
- No human has reviewed this record, and no independent approval is asserted.

## Source versions

| Source | Version used |
| --- | --- |
| Building Regulation Bylaw No. 11-84, 2025, City of Kamloops consolidation | 65 pages, PDF modification date December 1, 2025, includes Bylaw No. 44-13. SHA-256 `2254e86c19db525878743907a6f38e4981cb6a65c4521dbb561b06ff89c5bb35`. |

The consolidation states that it is not the legal text. The original bylaw and the amending bylaw were not consulted. A conclusion in this record that depends on exact wording should be confirmed against them. That applies above all to § 6.10, whose printed sentence is incomplete.

## Slice boundary

In: Parts 1, 3, 4, 5, 6, 7, 8, 9, 12, 32, 33 and 34, and §§ 13.1 and 13.3. That is 85 source sections. Every one carries at least one rule, except the § 8.5 chapeau, whose text is carried by §§ 8.5.1 and 8.5.2. Part 4 is closed over the definitions the slice uses: 26 terms from § 4.6, plus the two § 4.5 groups of terms taken from the Building Code.

Context only, not encoded: Part 2 (table of contents), the unused § 4.6 definitions, Parts 10 and 11, Part 13 apart from §§ 13.1 and 13.3, and Parts 14 to 31. Where an encoded rule points into those Parts (for example § 6.4(a) to Part 19, § 9.11 to §§ 13.38–13.44, § 9.14 to Part 13), the edge or condition is marked as not encoded.

The boundary follows the brief. The bylaw's relationship to the Building Code is set by Parts 4 to 6. The permit gate, the Building Official's powers, the owner's responsibilities and the offences are what that relationship does in practice. The technical Parts 14 to 31 each regulate one kind of work under the same gate, and can be added later as their own blocks.

## What this layer checks

The Rules layer checks eight things, in order:

1. Whether the thing or the work is inside the bylaw at all: the area and subject scope of §§ 6.1, 6.2 and 6.6, then the § 6.4 exemptions. An exemption takes the thing out of this bylaw only. It does not say that the Building Code does not apply, and § 4.3 keeps other enactments in force.
2. Which Building Code applies, and which edition: § 4.2(a) for general references, § 4.5 for the listed terms.
3. The permit gate of § 7.1. Both paragraphs must be met: the work conforms with the Building Code and the bylaw, and a valid Permit has been issued. The permit duty is restated as an owner's duty in §§ 9.1 and 13.1 and as a general requirement in § 12.1.
4. The other Part 7 prohibitions, each its own check: occupancy, false information, plans, notices, variance from accepted plans, entry, address, change of use, covering work, stop work and do-not-occupy notices, debris, municipal works, boundaries, pools, and utility disconnection.
5. Existing buildings: the § 6.5 limit and its exceptions, and the upgrade duties in §§ 6.7 to 6.10.
6. The Building Official's powers in Part 8: refusal grounds, revocation, entry, and the § 8.7 orders. Under § 8.1 these are powers, not duties.
7. The owner's responsibilities in Part 9 and the conditions of permit in Part 12, including the savings that a Permit, plan review or inspection never relieves the owner.
8. Offences under Part 32: the offence, the daily count, the owner's deemed liability, the § 32.5 defence and the § 32.6 saving.

A pass on one check is no evidence for another. In particular, a Permit does not make non-conforming work lawful, and conforming work still needs a Permit.

## Typed quantities

An implementation for this block needs these quantities as distinct typed fields. Mixing any two of them is a defect this layer is meant to catch.

| Quantity | Unit or type | Used by |
| --- | --- | --- |
| Application date for the Building Permit | date, or none | § 4.2(a) edition (see C2) |
| Adoption date and effective date | two separate dates | § 4.5 freeze; § 6.5 "enactment" (see C3, C4) |
| Code edition list | caller-supplied labels with the date each became current | §§ 4.2(a), 4.5 |
| Exemption ground | one of § 6.4(a) to (l), with (k) in two limbs, or none | § 6.4 |
| Floor area | m² (metric governs, § 6.3) | § 6.4(b) |
| Height above ground or grade | mm | § 6.4(h) decks; § 6.4(d) walls; § 6.4(l) racking; the Structure definition's racking limb |
| Building Official's opinion | yes or no, as a recorded fact | § 6.4(d)(iii) |
| Permit facts | issued or not; valid; for this Work; terms and conditions; expiry date | §§ 7.1(b), 7.2(b), 7.6, 7.20, 8.5.1 |
| Conformity | conforms with the Building Code and the bylaw, or not | § 7.1(a) |
| Notices posted | Stop Work Order; Do Not Occupy Notice; occupancy inspection notice | §§ 7.2, 7.11, 7.12, 9.14 |
| Existing-building facts | built before enactment; under Construction; occupancy Permit; Alteration or Addition | §§ 6.5 to 6.9 |
| Damage and assessed value | the same currency unit | § 6.10 (strictly over 75%) |
| Refusal ground | one of § 8.4(a) to (d), or another reason | § 8.4 (see C9, C10) |
| Hours and days | whole hours (24-hour notices); whole days (30-day invoice, 30-day stop work, 30-day expiry window) | §§ 9.8, 9.9, 9.11, 9.7(a), 32.3, 7.20 |
| Offence days per violation | whole days, at least one per violation | § 32.1 |
| Ownership date | the date the person became Owner, against the date of the work | §§ 32.4 to 32.6 |

Hours and days stay separate fields. Only §§ 9.8, 9.9 and 9.11 count hours.

## Expected behaviour by anchor

| Anchor | Expected behaviour |
| --- | --- |
| §§ 1.1–1.2 | Citation, and repeal of Bylaw No. 11-80, 2006. No transitional rule. No operative rule for a building. |
| § 3.1 | Severability. |
| § 4.1 | A reference to this bylaw is to it as amended to the date of the reference. |
| § 4.2 | (a) A Building Code reference is to the edition current on the date of application for the Building Permit. (b) A section reference is to its successor sections. The instrument itself is not named (C1), and the date rule needs a Building Permit application (C2). |
| § 4.3 | Complying with this bylaw does not relieve the Owner or Agent of other provincial or City requirements. |
| § 4.4 | Undefined words take their meaning in context, with regard to trade and professional usage. |
| § 4.5 | Twenty-nine terms take the Building Code's meaning as of adoption (March 4, 2025): "alternative solutions" from Section 1.2.1.1, and 28 terms from Section 1.4.1.2. The conflict with § 4.2(a) is C3. |
| § 4.6 | Definitions. Construction is broad: it includes repairing, moving, demolishing, excavating and shoring, and Work means the same. Owner includes a written-authorized Agent and, where the context requires, life tenants, purchasers, holders under the Community Charter and lessees. Permit covers both permission for Work and an occupancy inspection notice. Existing means built before the Permit application. |
| §§ 5.1–5.4 | Part 5 governs interpretation, despite any other provision. Every Permit is subject to it. The purpose is regulation in the public interest. It does not extend to protection from economic loss, City responsibility for owners' compliance, warranties of design, workmanship or freedom from defects, or protection of adjacent property. |
| §§ 6.1–6.3 | The bylaw applies throughout the City, to new and existing buildings and structures, including Farm Buildings "as regulated by the National Farm Code" (C7). Metric measurements govern. |
| § 6.4 | This bylaw does not apply to the twelve listed things. Each paragraph has its own conditions, and strict limits where a measurement is given. (a) Fences, except as Part 19 provides. (b) Accessory buildings under 10 m² with no electrical or plumbing. (d) Low retaining walls, sequences of low walls, or walls the Building Official considers not potentially unsafe (C6). (h) Low, detached, open decks and patios. (i) Certified manufactured homes, but not their foundations, anchorage, service connections or appliances. (j) Repair and maintenance of lawfully conforming structures that does not reduce life safety or performance. (k) Two limbs: heating and ventilation cleaning and repair (not commercial ventilation), and minor plumbing repairs and fixture swaps that need no rearrangement. (l) Low, non-machine-loaded storage racking (C15). The exemption reaches every provision of the bylaw, including the permit requirements. |
| § 6.5 | Enacting the bylaw does not require an Existing Building built before enactment to be reconstructed or altered. Four exceptions: the Building Code provides otherwise; the building is under Construction; it has no occupancy Permit; or this or another enactment expressly requires the work. Within the slice, §§ 6.7 to 6.10 are such express provisions. The date of "enactment" is C4. |
| § 6.6 | The bylaw applies to an Existing Building moved within or into the City. |
| §§ 6.7–6.9 | An Alteration or Addition to an Existing Building must comply with the bylaw and the Building Code. For §§ 6.7 and 6.8, the rest of the building must be upgraded, but only to the extent needed for new health and safety issues the work creates. § 6.9 (plumbing and fire suppression) has no whole-building upgrade. Every Addition is also an Alteration, so § 6.7 applies alongside § 6.8. |
| § 6.10 | A building damaged to more than 75% of its assessed value upon its Foundations. The consequence is missing from the printed text (C5). |
| § 7.1 | No person may commence or continue Construction, Alteration, excavation, reconstruction, demolition, removal, relocation or change of use or occupancy except (a) in conformity with the Building Code and the bylaw, and (b) under a valid Permit issued by a Building Official. Both are needed. |
| § 7.2 | No person may occupy, or permit occupancy, (a) without a valid occupancy inspection notice, or (b) contrary to a Permit or notice. Two separate bars. |
| §§ 7.3–7.12 | Separate prohibitions: knowingly giving false or misleading information; changing filed plans except under the bylaw; tampering with posted notices, Permits or certificates without written authorization; work substantially at variance with Accepted plans without written authorization; obstructing entry (see C12); construction without a posted civic address; change of use without a Building Permit; covering work that must be inspected without written acceptance; continuing work under a posted Stop Work Order, except the remedial work it requires; occupying under a posted Do Not Occupy Notice. |
| §§ 7.13–7.15 | Debris and dust control; damage to municipal works or property; work outside the property, and adverse effect on adjacent properties. Each section holds a prohibition and, for 7.13 and 7.15, a duty. They parallel §§ 9.5(d) and 12.4. |
| §§ 7.16–7.18 | Pools: no water before an Accepted fence or barrier; no direct sewer or drainage connection; no direct domestic water connection below the flood level without an approved backflow preventer. |
| § 7.19 | After a disconnection for a hazardous situation: no occupancy, no reconnection, and no use, until a Building Official allows it. Relation to § 33.1 is C13. |
| § 7.20 | Cease work or request an extension within 30 days of the Permit expiration date (C8). |
| §§ 8.1–8.2 | Building Official powers are administrative powers, not duties. The Building Official owes no public duty to enforce. Powers to keep records, require proof of compliance, and direct tests at the Owner's expense. |
| § 8.3 | A covenant may be required where land has no access to a City-approved water supply. |
| § 8.4 | Refusal of a Permit on four grounds: work that will contravene the Building Code or a City bylaw; unsatisfactory test results; a parcel without vehicular access or not meeting other bylaws; an unremedied notified violation. Written reasons are required under (a). Whether the grounds are exhaustive is C9. Whether the reasons duty reaches (b) to (d) is C10. |
| § 8.5 | Revocation on six grounds, delivered by written notice to the Owner. The chapeau speaks of "a violation of", which does not fit grounds (c) to (f); they are read as grounds. |
| § 8.6 | Entry onto any property at any time, subject to Community Charter § 16, to check compliance or where an unsafe condition is suspected. |
| §§ 8.7–8.9 | Written orders, subject to applicable enactments, in ten listed cases: comply; stop work; remove encroachments; remove contravening construction; inspection before covering; uncover and replace; cease contravening use; cease unsafe use of incomplete work; correct unsafe conditions; correct contravening work. In § 8.7, "owner" includes the owner's agent or constructor. A person served must comply at issue or by the date on the order. |
| § 9.1 | Every Owner must apply for and obtain a Permit before any of fifteen listed classes of work, "subject to Part 12" (C11). |
| §§ 9.2–9.4 | The owner must comply with the Building Code, the bylaw and permit conditions, keep documents on site and post Permits, and give an undertaking where required. A Permit, plan review or inspection never relieves the owner (§ 9.3, restated in § 12.5(a)). The owner must allow entry at any reasonable time (C12). |
| §§ 9.5–9.7 | During construction, the owner to whom a Permit is issued posts the address and placard, gives safe access, and controls debris and dust. The owner pays for damage to municipal works. Under § 9.7(a), payment is due within 30 days of the City's invoice and before Occupancy. Under § 9.7(b), an unpaid cleanup invoice is added to property taxes (C14). |
| §§ 9.8–9.14 | Notices, with their own periods: start of work, 24 hours before; a change of registered professional, within 24 hours; stopping work until a replacement is engaged and new letters of assurance are delivered; 24-hour notices before correction, covering and occupancy inspection; a change of ownership or address before occupancy, with fee; any other notice required; written permission before occupancy. |
| § 12.1 | A Permit is required for Work regulated under the bylaw. |
| § 12.2 | A Building Permit, or an application in process, cannot be transferred until written notice, written authorization and the fee. A transfer is not an extension. |
| § 12.3 | Plan review and permit issuance do not prevent later correction orders or prohibition of contravening construction or occupancy. |
| § 12.4 | The owner confines the work to the property and avoids adverse effect on neighbours. |
| § 12.5 | Issuance, review and inspection do not relieve the owner, and are not a representation or warranty of compliance or of workmanship. |
| § 12.6 | An owner proposing an alternative solution submits certified evidence of equivalent performance and pays the fee. |
| § 13.1 | Every Owner must apply for and obtain a Permit before constructing, altering, repairing, demolishing or moving a Building or Structure. Repair is listed; §§ 6.4(j) and (k) take some repairs out of the bylaw. |
| § 13.3 | Separate permits and inspections may be required for twelve listed kinds of work, each governed by its own Part. |
| § 32.1 | A person who violates the bylaw, permits, suffers or allows a violation, or neglects a requirement commits an offence. On summary conviction, the fine is at most $10,000, imprisonment at most three months, or both, plus costs. No minimum is stated. Each day a violation continues is a separate offence. Without limiting Part 7. |
| § 32.2 | Failing to comply with an order or notice, or allowing a violation to continue, contravenes the bylaw. |
| § 32.3 | Work begun without a required Building Permit attracts an additional charge, set by unnamed City bylaws, if a Stop Work Order stays outstanding for 30 days. |
| §§ 32.4–32.6 | An Owner is deemed to know of, and be liable for, violations concerning construction or change of use on their parcel. The deemed liability is defeated if the Owner proves, on a balance of probabilities, that the work came before their ownership. That defence does not touch correction orders, the need for a Permit to correct, or the duty otherwise to comply. |
| § 32.7 | Ticketing offences in the Municipal Ticket Information Bylaw are designated under Community Charter § 264. |
| § 33.1 | After a hazardous disconnection, no reconnection and no occupancy until four steps are done: an application with fees, an inspection, the required Permits, and completed works bringing the building into compliance. |
| § 34.1 | Effective April 1, 2025. |

## Contestable points

Each point below has two readings that the source supports. All were raised by the drafter and none has been adjudicated. An implementation must not settle them silently. The last column says how the implementation carries each one. "Marked" means the rule states the open question in its statement, conditions or edge note, and no reading is chosen. "Both modelled" means the properties module takes the reading as an input and proves what each gives.

| Point | Question | Reading A | Reading B | Implementation |
| --- | --- | --- | --- | --- |
| C1 | Which instrument is "the Building Code"? | The British Columbia Building Code only, as the long title and the Step Code definition suggest | The provincial building code family, including the separate British Columbia Plumbing Code, since the bylaw regulates plumbing under the same reference | Marked on K1184-4.2-a. The instrument is an unencoded external term, recorded as a closure gap. |
| C2 | Which edition applies where there is no Building Permit application: unpermitted work, enforcement, or a permit of another kind? | The edition current when the application was, or should have been, made | The edition current at the date of the work or of enforcement | Marked on K1184-4.2-a. In the properties module the edition function returns none without an application date. |
| C3 | Do the § 4.5 terms freeze at the adoption-date edition, or float with § 4.2(a)? | Frozen: § 4.5 is the specific rule | Floating: § 4.2(a) governs "every reference" | Marked on K1184-4.5-a and -b. Both modelled; a theorem shows where they diverge. |
| C4 | Does "the enactment of this bylaw" in § 6.5 mean adoption (March 4, 2025) or the effective date (April 1, 2025)? | Adoption | Effective date | Marked on K1184-6.5. The date is a caller input. |
| C5 | What does § 6.10 require? Its sentence has no main clause. | The whole building must be made to comply with the Building Code before it is repaired or used | The section is inoperative as printed until the City corrects it | Marked on K1184-6.10. Only the strict 75% threshold is modelled. |
| C6 | Is § 6.4(d)(iii), the Building Official's opinion, an independent alternative? | Yes: any wall the Building Official considers not potentially unsafe is exempt, whatever its height | No: the opinion qualifies limbs (i) and (ii) | Marked on K1184-6.4-d. Both modelled; Reading B is proved narrower. |
| C7 | Which code governs Farm Buildings, which § 6.2 brings in "as regulated by the National Farm Code"? | The National Farm Code, so the § 7.1(a) conformity test is read against it for farm buildings | The Building Code, as for every other building, with the farm code as context | Marked on K1184-6.2 |
| C8 | Does § 7.20's "within 30-days of the Permit expiration date" run before or after expiry? | Before expiry | After expiry | Marked on K1184-7.20. Both modelled; the windows share only the expiry day. |
| C9 | Are the § 8.4 refusal grounds exhaustive? | Yes: a refusal needs a listed ground | No: § 8.1 makes the power discretionary and administrative | Marked on every § 8.4 power. Both modelled. |
| C10 | Does the § 8.4(a) duty to give written reasons reach refusals on grounds (b) to (d)? | No: the words sit in paragraph (a) | Yes: it is a general refusal requirement misplaced in the list | Marked on K1184-8.4-a-R. Both modelled. |
| C11 | What does "Subject to Part 12" qualify in § 9.1? | The permit duty is read with the Part 12 conditions (transfer, later correction, no relief), which do not narrow it | A cross-reference intended for another Part, such as Part 13 on applications | Subject-to edges to every encoded Part 12 provision, with the question in the first edge note |
| C12 | Is the owner's duty to allow entry limited to a reasonable time (§ 9.4), when the power to enter (§ 8.6) is "at any time" and § 7.7 bars any obstruction? | The duty and the obstruction offence reach only entry at a reasonable time | § 8.6 and § 7.7 apply at any time; § 9.4 adds a positive duty without limiting them | Marked on K1184-7.7, -8.6 and -9.4 |
| C13 | How do § 7.19 ("until allowed by a Building Official") and § 33.1 (four steps) relate? | Separate bars: both must be cleared | The § 33.1 steps are what "allowed" consists of | Marked on K1184-7.19-A and -33.1. Both modelled; Reading A is proved stricter. |
| C14 | Does § 9.7(b) (tax roll for an unpaid "cleanup" invoice) reach an unpaid repair invoice under § 9.7(a)? | No: (b) names cleanup only | Yes: (b) is the collection rule for every § 9.7 invoice | Marked on K1184-9.7-b |
| C15 | Is non-machine-loaded storage racking from 2.4 m to 2.6 m regulated? It is outside § 6.4(l), and outside the Structure definition's racking limb (over 2.6 m). | Yes: it is not exempt, and racking Alterations need a Permit under § 9.1(c) | No: it is not a Structure, so it is not Construction the bylaw reaches | Marked on K1184-6.4-l. A theorem shows the band exists. |

## Scope checks that bind this layer

- C1's Reading B rests on the province publishing its plumbing code as a separate book from the building code. That was not checked against a pinned provincial source in this layer.
- The Building Code is outside this block. Whether Work conforms to it is a caller-supplied fact. Its definitions for the § 4.5 terms, and the provisions § 4.5 cites, are to be read from the pinned `bc-building-code-2024` source. That task is a prerequisite for this reason.
- Fee and deposit amounts come from Fees and Charges Bylaw No. 44-14, pinned to its own version. The § 32.3 additional charge comes from an unnamed City bylaw. Ticket offences come from the Municipal Ticket Information Bylaw. None is extracted here.
- The National Farm Code (§ 6.2), the CSA and NFPA standards, Community Charter §§ 16 and 264, and the Homeowner Protection Act enter as caller-supplied facts. Each must be pinned before a result relies on it.
- Parts 10, 11, 13 (apart from §§ 13.1 and 13.3) and 14 to 31 are not encoded. An edge into them is marked as not encoded.

## Checks for the implementation revision

These checks use test inputs supplied by the reviewer. A date or dimension in a check is a test input, not a value read from a code edition.

| Input | Expected reading |
| --- | --- |
| Conforming work, no Permit | Unlawful under § 7.1(b). |
| Permitted work that does not conform | Unlawful under § 7.1(a). A Permit does not cure non-conformity. |
| A detached 500 mm deck with no walls or roof; the same deck at 600 mm | Exempt under § 6.4(h); not exempt. The limit is strict. |
| An accessory building of 9.9 m² with a light circuit | Not exempt under § 6.4(b). The electrical condition fails. |
| A 2 m retaining wall the Building Official considers not unsafe | Exempt under Reading A of C6, not under Reading B. Both are reported. |
| Building Permit application after a new code edition becomes current | The new edition for general references (§ 4.2(a)). For § 4.5 terms, the adoption-date edition under Reading A of C3 and the new edition under Reading B. |
| Unpermitted work, no application | No edition fixed by § 4.2(a). C2 is reported. |
| Existing building with no occupancy Permit | The § 6.5 limit does not apply. |
| Existing building with an occupancy Permit, and an Alteration | § 6.7 applies, so the limit gives way to the extent of new health and safety issues. |
| Damage of exactly 75% of assessed value; and of 76% | Threshold not met; met. The consequence is C5. |
| Refusal for failed tests | Authorized. Written reasons are required only under Reading B of C10. |
| Refusal for an unlisted reason | Authorized only under Reading B of C9. |
| Stop Work Order posted; remedial work only | Lawful under § 7.11, if the other gates pass. |
| Owner proves the unpermitted work came before purchase | No deemed liability under § 32.4. A correction order and the need for a Permit to correct remain (§ 32.6). |
| One violation continuing four days, and one on a single day | Five offences. Maximum fine $50,000, before costs. |

## Implementation

The rule-by-rule implementation of this block is in this branch, and was checked against this review by its drafter only:
- `tools/rules_kam-building-regulations-11-84.py`, the generator. It checks every rule's quote against its section of the source, every override's trigger words, coverage of all 85 in-scope sections, the adoption, amendment and commencement facts, the absence of a "Building Code" definition, the two mentions of the British Columbia Building Code, and that every rule relying on the Building Code links the § 4.2(a) edition rule.
- `CaLaw/Rules/KamBuilding1184.lean`, the rendered rules: 170 rules (55 of them definitions) and 134 override edges (95 resolved in the slice, 39 marked as pointing outside it), with kernel theorems proved `by decide`.
- `CaLaw/Rules/KamBuilding1184Properties.lean`, hand-written properties: edition selection under C2 and C3, the § 7.1 gate, the measured exemptions and C6 and C15, the existing-building limit and the § 6.10 threshold, refusal readings C9 and C10, reconnection C13, the § 7.20 windows (C8), offence counts and fines, and the owner's deemed liability.
- `results/kam-building-regulations-11-84-rules.json`, the generated rule data.

`lake build CaLaw` passes on Lean 4.23.0, with no `sorry` and no `native_decide`. The block is not yet in `docs/rules-blocks.json`, because it has no claim.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/204248/ and run `shasum -a 256` on it. The hash must match the source table above. Run `python3 tools/rules_kam-building-regulations-11-84.py`. It re-verifies every quote and source fact and regenerates the slice. Record the access date with any extraction.
