# City of Kamloops · Building Regulation Bylaw No. 11-84 — Rules review

This source review covers the provisions indexed in the Text file for this block ([`text.md`](text.md), same folder). It states the expected behaviour a Lean implementation must match, provision by provision. The record indexes and describes the provisions only. It reproduces no bylaw text.

Claim: none yet · Proposed block `kam-building-regulations-11-84`

Reviewer status, stated plainly:
- The drafter is an AI agent (Claude Opus 5.5, via Claude Code).
- Two second readings by separate model runs checked a rule-by-rule implementation against the source on December 23, 2026: one by Claude (17 findings), one by GPT-6.3 Astra (57 findings). Each reader re-judged the fixes. All of Claude's findings are closed. Astra closed all but two, which are carried here as open items: whether "existing" in § 6.2 carries the defined term (a marked gap), and contestable point C14.
- The twelve points where the source supports two readings (C3 to C8, C12, C14 and C16 to C19, below) went to a Layer 6 adjudication by a third model family: Gemini Helium, via Antigravity. It settled seven (C3, C5, C6, C7, C16, C17, C19). Five (C4, C8, C12, C14, C18) stay open as marked contestable points. The list also records two marked gaps and five points closed as clear on the text.
- No human has reviewed this record, and no independent approval is asserted.

## Source versions

| Source | Version used |
| --- | --- |
| Building Regulation Bylaw No. 11-84, 2025, City of Kamloops consolidation | 65 pages, PDF modification date December 1, 2025, includes Bylaw No. 44-13. SHA-256 `2254e86c19db525878743907a6f38e4981cb6a65c4521dbb561b06ff89c5bb35`. |

The consolidation states that it is not the legal text. The original bylaw and the amending bylaw were not consulted. A conclusion in this record that depends on exact wording should be confirmed against them. That applies above all to § 6.10, whose printed sentence is incomplete.

## Slice boundary

In: Parts 1, 3, 4, 5, 6, 7, 8, 9, 12, 32, 33 and 34, and §§ 13.1 and 13.3. That is 85 source sections. Every one carries at least one rule, except the § 8.5 chapeau, whose text is carried by §§ 8.5.1 and 8.5.2. Part 4 is closed over the definitions the slice uses: 28 terms from § 4.6, "alternative solutions" from § 4.5(a), and the 28 terms adopted from the Building Code by § 4.5(b), each with its own rule.

Context only, not encoded: Part 2 (table of contents), the unused § 4.6 definitions, Parts 10 and 11, Part 13 apart from §§ 13.1 and 13.3, and Parts 14 to 31. Where an encoded rule points into those Parts (for example § 6.4(a) to Part 19, § 9.11 to §§ 13.38–13.44, § 9.14 to Part 13), the edge or condition is marked as not encoded.

The boundary follows the brief. The bylaw's relationship to the Building Code is set by Parts 4 to 6. The permit gate, the Building Official's powers, the owner's responsibilities and the offences are what that relationship does in practice. The technical Parts 14 to 31 each regulate one kind of work under the same gate, and can be added later as their own blocks.

## What this layer checks

The Rules layer checks eight things, in order:

1. Whether the thing or the work is inside the bylaw at all: the area and subject scope of §§ 6.1, 6.2 and 6.6, then the § 6.4 exemptions. An exemption takes the thing out of this bylaw only. It does not say that the Building Code does not apply, and § 4.3 keeps other enactments in force.
2. Which Building Code applies, and which edition: § 4.2(a) for general references, § 4.5 for the listed terms.
3. The permit gate of § 7.1. Both paragraphs must be met: the work conforms with the Building Code and the bylaw, and a valid Permit has been issued. The permit duty is restated as an owner's duty in §§ 9.1 and 13.1 and as a general requirement in § 12.1.
4. The other Part 7 prohibitions, each its own check: occupancy, false information, plans, notices, variance from accepted plans, entry, address, change of use, covering work, stop work and do-not-occupy notices, debris, municipal works, boundaries, pools, and utility disconnection.
5. Existing buildings: the § 6.5 limit and its exceptions, portion by portion; the upgrade duties in §§ 6.7 and 6.8; the compliance rule for Alterations in § 6.9; and the § 6.10 threshold.
6. The Building Official's powers in Part 8: refusal grounds, revocation, entry, and the § 8.7 orders. Under § 8.1 these are powers, not duties.
7. The owner's responsibilities in Part 9 and the conditions of permit in Part 12, including the savings that a Permit, plan review or inspection never relieves the owner.
8. Offences under Part 32: the offence, the daily count, the owner's deemed liability, the § 32.5 defence and the § 32.6 saving.

A pass on one check is no evidence for another. In particular, a Permit does not make non-conforming work lawful, and conforming work still needs a Permit.

## Typed quantities

An implementation for this block needs these quantities as distinct typed fields. Mixing any two of them is a defect this layer is meant to catch.

| Quantity | Unit or type | Used by |
| --- | --- | --- |
| Application date for the Building Permit | date, or none | § 4.2(a) edition (see gap C2) |
| Adoption date and effective date | two separate dates | § 4.5 freeze; § 6.5 enactment date (see C3, C4) |
| Code edition list | caller-supplied labels with the date each became current | §§ 4.2(a), 4.5 |
| Exemption ground | one of § 6.4(a) to (l), with (k) in two limbs, or none | § 6.4 |
| Floor area | m² (metric governs, § 6.3) | § 6.4(b) |
| Height above ground or grade | mm | § 6.4(h) decks; § 6.4(d) walls; § 6.4(l) racking; the Structure definition's racking limb |
| Building Official's opinion | yes or no, as a recorded fact | § 6.4(d)(iii) |
| Permit facts | issued or not; valid; for this Work; terms and conditions; expiry date | §§ 7.1(b), 7.2(b), 7.6, 7.20, 8.5.1 |
| Conformity | conforms with the Building Code and the bylaw, or not | § 7.1(a) |
| Notices posted | Stop Work Order; Do Not Occupy Notice; occupancy inspection notice | §§ 7.2, 7.11, 7.12, 9.14 |
| Existing-building facts, per portion | Existing (built before the Permit application); built before enactment; under Construction; occupancy Permit; Alteration or Addition | §§ 6.5 to 6.9 |
| Damage and assessed value | the same currency unit | § 6.10 (strictly over 75%) |
| Refusal ground | one of § 8.4(a) to (d), or another provision that authorizes withholding; and whether the application is complete | § 8.4, § 13.28 (C9, C10) |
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
| § 4.2 | (a) A Building Code reference is to the edition current on the date of application for the Building Permit. (b) A section reference is to its successor sections. The instrument itself is not named (gap C1), and the date rule needs a Building Permit application (gap C2). |
| § 4.3 | Complying with this bylaw does not relieve the Owner or Agent of other provincial or City requirements. |
| § 4.4 | Undefined words take their meaning in context, with regard to trade and professional usage. |
| § 4.5 | Twenty-nine terms take the Building Code's meaning as it stood at adoption (March 4, 2025): "alternative solutions" from Section 1.2.1.1, and 28 terms from Section 1.4.1.2, each its own rule. The meaning is read at the cited section of that edition; § 4.2(b) does not carry the citation to a successor section (C3, settled). |
| § 4.6 | Definitions. Construction is broad: it includes repairing, moving, demolishing, excavating and shoring, and Work means the same. Owner includes a written-authorized Agent and, where the context requires, life tenants, purchasers, holders under the Community Charter and lessees. Permit covers both permission for Work and an occupancy inspection notice. Existing means the portion built before the Permit application. A Project is any Construction operation. Pool and Hot Tub each include the other; the Hot Tub definition carries a 7.5 m² area limit in its closing inclusion. A definition displaces the common meaning only to the extent it changes, modifies or expands it. |
| §§ 5.1–5.4 | Part 5 governs interpretation, despite any other provision. Every Permit is subject to it. The purpose is regulation in the public interest. It does not extend to protection from economic loss, City responsibility for owners' compliance, warranties of design, workmanship or freedom from defects, or protection of adjacent property. |
| §§ 6.1–6.3 | The bylaw applies throughout the City, to new and existing buildings and structures, including Farm Buildings, which it describes by reference to the National Farm Code. That reference describes scope only and adds no standard (C7, settled). Whether the lower-case "existing buildings" in § 6.2 carries the defined term Existing is not settled (marked gap). Metric measurements govern. |
| § 6.4 | This bylaw does not apply to the twelve listed things. Each paragraph has its own conditions, and strict limits where a measurement is given. (a) Fences, except as Part 19 provides. (b) Accessory buildings under 10 m² with no electrical or plumbing. (d) Low retaining walls, sequences of low walls, or walls the Building Official considers not potentially unsafe. Limb (iii) suffices on its own; a wall not in a sequence may rely on limb (i); a wall in a sequence must meet limb (ii) or (iii) (C6, settled). (h) Low, detached, open decks and patios. (i) Certified manufactured homes, but not their foundations, anchorage, service connections or appliances. (j) Repair and maintenance of lawfully conforming structures that does not reduce life safety or performance. (k) Two limbs: heating and ventilation cleaning and repair (not commercial ventilation), and minor plumbing repairs and fixture swaps, each only where the Work needs no rearrangement (C16, settled: the condition qualifies all three activities). (l) Low, non-machine-loaded storage racking; racking from 2.4 m to 2.6 m is not exempt (C15, closed). The exemption reaches every provision of the bylaw. The encoding names edges to every encoded permit requirement (§§ 7.1(b), 7.9, 9.1, 12.1, 13.1), the occupancy gates (§§ 7.2(a), 9.14) and § 7.1(a). |
| § 6.5 | Enacting the bylaw does not require an Existing Building built before enactment to be reconstructed or altered. Four exceptions: the Building Code provides otherwise; the building is under Construction, to that extent; it has no occupancy Permit, to that extent; or this or another enactment expressly requires the work. The limit is applied portion by portion. Within the slice, §§ 6.7 and 6.8 are such express provisions. Section 6.9 is not: it orders no work. Section 6.10 has no edge: as printed it requires nothing (C5, settled). The date of enactment is C4, left open. |
| § 6.6 | The bylaw applies to an Existing Building moved within or into the City. |
| §§ 6.7–6.9 | An Alteration or Addition to an Existing Building must comply with the bylaw and the Building Code. For §§ 6.7 and 6.8, the rest of the building must be upgraded, but only to the extent needed for new health and safety issues the work creates. § 6.9 (plumbing and fire suppression) has no whole-building upgrade. Every Addition is also an Alteration, so § 6.7 applies alongside § 6.8. |
| § 6.10 | A fragment. Only the threshold is recorded: a building damaged to more than 75% of its assessed value upon its Foundations. The consequence, and who bears it, are a marked gap. As printed, the section requires nothing (C5, settled). The original bylaw should be checked for an omitted clause. |
| § 7.1 | No person may commence or continue Construction, Alteration, excavation, reconstruction, demolition, removal, relocation or change of use or occupancy except (a) in conformity with the Building Code and the bylaw, and (b) under a valid Permit issued by a Building Official. Both are needed. |
| § 7.2 | No person may occupy, or permit occupancy, (a) without a valid occupancy inspection notice, or (b) contrary to a Permit or notice. Two separate bars. |
| §§ 7.3–7.12 | Separate prohibitions: knowingly giving false or misleading information; changing filed plans except under the bylaw (C18, open, on the closing clause); tampering with posted notices, Permits or certificates without written authorization; work substantially at variance with Accepted plans without written authorization; obstructing entry (C12, open); construction without a posted civic address; change of use without a Building Permit; covering work that must be inspected without written acceptance; continuing work under a posted Stop Work Order, except the remedial work it requires; occupying under a posted Do Not Occupy Notice. |
| §§ 7.13–7.15 | Debris and dust control for every project; damage to municipal works or property; work outside the property, and adverse effect on adjacent properties. Each section holds a prohibition and, for 7.13 and 7.15, a duty. The § 7.15 duty binds any person, not only whoever does the work. They parallel §§ 9.5(d) and 12.4. |
| §§ 7.16–7.18 | Pools: no water before an Accepted fence or barrier, read with Part 19, so the bar does not apply where § 19.7 relieves the fence requirement, and a § 19.10 locking cover takes a fence's place (C19, settled); no direct sewer or drainage connection; no direct domestic water connection below the flood level without an approved backflow preventer. |
| § 7.19 | After a disconnection for a hazardous situation: no allowing occupancy; and no reconnection and no use or occupancy until a Building Official allows it. The first clause has no release term of its own. Section 33.1 is a second bar, and both apply (C13, closed). Both bars forbid reconnecting the supply to a Building or Structure; § 7.19 alone reaches use, and occupancy of a Structure. |
| § 7.20 | Cease work or request an extension within 30 days of the date the Permit expires (C8, open: before or after that date). |
| §§ 8.1–8.2 | Building Official powers are administrative powers, not duties. The Building Official owes no public duty to enforce. Powers to keep records; to establish, or require the Owner to establish, compliance of a method or material used in construction; and to direct tests, or direct that sufficient evidence or proof be submitted by the Owner or at the Owner's sole expense, where needed to determine compliance. The Owner's sole expense attaches to the evidence or proof, not to the tests (C17, settled). |
| § 8.3 | A covenant may be required where land has no access to a City-approved water supply. |
| § 8.4 | Refusal of a Permit on four grounds: work that will contravene the Building Code or a City bylaw; unsatisfactory test results; a parcel without vehicular access or not meeting other bylaws; an unremedied notified violation. Written reasons are required under (a). A reason outside the list needs another provision that authorizes refusal; none is identified in the slice, and an unmet § 13.31 condition removes the duty to issue without being shown to be a power to refuse (C9, closed). Section 13.28 is a separate duty: written confirmation, on a completed application, that the City will issue or refuse with reasons for the denial (C10, closed). |
| § 8.5 | Revocation on six grounds, delivered by written notice to the Owner. The chapeau frames the list as violations, which does not fit grounds (c) to (f); they are read as grounds. Ground (f) refers to tests carried out under an authority it does not name (marked gap). |
| § 8.6 | Entry onto any property at any time, subject to Community Charter § 16, to check compliance or where an unsafe condition is suspected. |
| §§ 8.7–8.9 | Written orders, subject to applicable enactments, in ten listed cases: comply; stop work on a building, structure or part of one, with a separate power to enter property to post the order; remove or prevent encroachments; remove contravening construction; inspection before covering; uncover and replace; cease contravening use; cease unsafe use of incomplete work; correct unsafe conditions; correct contravening work. In § 8.7, "owner" includes the owner's agent or constructor. A person served must comply at issue or by the date on the order. |
| § 9.1 | Every Owner must apply for and obtain a Permit before any of fifteen listed classes of work, read with Part 12, which does not narrow the duty (C11, closed). |
| §§ 9.2–9.4 | The owner must comply with the Building Code, the bylaw and permit conditions, and must not omit required work (a separate prohibition); keep the Permit documents on site during the Building Official's working hours and post Permits for the whole of the work; and give an undertaking where required. A Permit, plan review or inspection never relieves the owner (§ 9.3, overlapping § 12.5(a)). The owner must allow entry at any reasonable time (C12, open, on whether § 7.7 reaches declining entry outside one). |
| §§ 9.5–9.7 | During construction, the owner to whom a Permit is issued posts the address and placard, gives safe access, and controls debris and dust. The owner pays for damage to municipal works. Under § 9.7(a), payment is due within 30 days of the City's invoice and before Occupancy. Under § 9.7(b), an unpaid cleanup invoice is added to property taxes, as an automatic consequence (C14, open, on whether a repair invoice also qualifies; the start of its 30 days is not stated). |
| §§ 9.8–9.14 | Notices, with their own periods: start of work, 24 hours before; a change of registered professional, within 24 hours; stopping work until a replacement is engaged and new letters of assurance are delivered; 24-hour notices before correction, covering and occupancy inspection; a change of ownership or address before occupancy, with fee; any other notice required; written permission before occupancy. |
| § 12.1 | A Permit is required for Work regulated under the bylaw. |
| § 12.2 | A Building Permit, or an application in process, cannot be transferred or assigned, by anyone, until the Owner's written notice, the Building Official's written authorization of that transfer, and the Owner's fee. A transfer is not an extension. |
| § 12.3 | Plan review and permit issuance do not prevent later correction orders or prohibition of contravening construction or occupancy. |
| § 12.4 | The owner confines the work to the property and avoids adverse effect on neighbours. |
| § 12.5 | Issuance, review and inspection by or on behalf of the City do not relieve the owner of responsibility for the permitted work, and are not a representation or warranty of compliance or of workmanship. |
| § 12.6 | An owner proposing an alternative solution submits certified evidence of equivalent performance and pays the fee. |
| § 13.1 | Every Owner must apply for and obtain a Permit before constructing, altering, repairing, demolishing or moving a Building or Structure. Repair is listed; §§ 6.4(j) and (k) take some repairs out of the bylaw. |
| § 13.3 | Separate permits and inspections may be required for twelve listed kinds of work, each governed by its own Part. |
| § 32.1 | A person who violates the bylaw, permits, suffers or allows a violation, or neglects a requirement commits an offence. On summary conviction, the fine is at most $10,000, imprisonment at most three months, or both, plus costs. No minimum is stated. Each day a violation continues is a separate offence. Without limiting Part 7. |
| § 32.2 | Failing to comply with an order or notice, or allowing a violation to continue, is declared a contravention of the bylaw, so § 32.1 reaches it. Encoded as a deeming. |
| § 32.3 | Work begun without a required Building Permit attracts an additional charge, set by unnamed City bylaws, if a Stop Work Order stays outstanding for 30 days. |
| §§ 32.4–32.6 | An Owner is deemed to know of, and be liable for, violations concerning Construction on their parcel, or a change in the use or occupancy (or both) of a Building or Structure, or part of one, on it. With no such violation there is no deemed liability. The deemed liability is defeated if the Owner proves, on a balance of probabilities, that the work came before their ownership. That defence does not touch correction orders or the need for a Permit to correct work done in violation before the ownership, or the duty otherwise to comply. |
| § 32.7 | Ticketing offences in the Municipal Ticket Information Bylaw are designated under Community Charter § 264. |
| § 33.1 | After a hazardous disconnection, no reconnection of the supply to the Building or Structure, and no occupancy of the Building, until four steps are done: an application with fees, an inspection, the required Permits, and completed works bringing the building into compliance. |
| § 34.1 | Effective April 1, 2025. |

## Contestable points

Each point below has two readings that the source supports. C3 to C8 were raised by the drafter, and C16 to C19 by the second readers; C3, C6, C7 and C12 were reframed after the second readings. The twelve went to a Layer 6 adjudication by a third model family (Gemini Helium, via Antigravity), which grounded each verdict in the text and the modern principle of statutory interpretation. The implementation follows the seven settled verdicts: the affected rule says "(Cn, settled by the Layer 6 adjudication)" in its statement or conditions. The five open points are marked: the rule states the open question as a "Contestable point (Cn, left open by the Layer 6 adjudication)" in its statement or conditions, and no reading is chosen.

| Point | Question | Reading A | Reading B | Adjudication | Implementation |
| --- | --- | --- | --- | --- | --- |
| C3 | Does § 4.2(b) carry a § 4.5 section citation, and so the meaning, forward to its successor sections? The edition of meaning is not in question: § 4.5 fixes it at adoption. | No: § 4.5's express adoption-date anchor governs, and the meaning is read at the cited section of that edition | Yes: § 4.2(b) reaches every section citation, so the meaning is read at the successor section as amended; the text fixes no date for that reading | A: § 4.5's express anchor is specific and displaces the general successor rule, which keeps its effect for the bylaw's other code references; Reading B leaves no reading date | Statement and condition on K1184-4.5-a and each § 4.5(b) term rule, and an exception edge from each to § 4.2(b). In the properties, the § 4.5 source is the cited section of the adoption-date edition; a theorem shows a later edition does not move it. Reading B is no longer modelled. |
| C4 | Does the enactment of the bylaw, in § 6.5, mean adoption (March 4, 2025) or the effective date (April 1, 2025)? | Adoption | Effective date | Open: "enactment" literally fits adoption, while § 4.5's different word ("adoption") and the gap it would leave for buildings finished between the two dates favour the effective date | Contestable point on K1184-6.5. The built-before-enactment fact is a caller input, and a theorem shows the window between the two dates. |
| C5 | What, if anything, does § 6.10 require? Its sentence has no main clause. | It expressly requires the whole building to be made to comply with the Building Code once the threshold is passed, so § 6.5 yields to it | With no main clause, it requires nothing as printed | B: a fragment without its main clause is not the express provision § 6.5 needs and cannot ground an offence; Reading A would also supply an obligation the text does not state. The original bylaw should be checked for an omitted clause. | K1184-6.10 is recorded as a fragment that, as printed, requires nothing: the threshold only, with no trigger, obligation or obligor. No § 6.5 edge to § 6.10 (a combination theorem checks this). Only the strict 75% threshold is modelled. |
| C6 | May a wall under 1.2 m that belongs to a sequence failing the spacing test of § 6.4(d)(ii) rely on limb (i)? | Yes: limb (i) covers every wall under 1.2 m, and limb (ii) is then surplus | No: a wall in a sequence must meet limb (ii), or limb (ii) would have no work to do | B: Reading A makes limb (ii) surplus and conflicts with § 20.3(b), which requires professional design for closely spaced sequences regardless of height | Statement and condition on K1184-6.4-d. In the properties, a wall in a sequence must meet limb (ii) or (iii); theorems show a member of a failing sequence is never exempt without a favourable opinion. The opinion limb (iii) stands alone. |
| C7 | What does the farm-code reference in § 6.2 do? | It adds the National Farm Code as a standard for farm buildings, alongside the § 7.1(a) conformity test | It only describes which farm buildings are in scope, and adds no standard | B: § 6.2 is an application section with no incorporating verb, unlike the bylaw's express adoptions of other standards | Statement on K1184-6.2; the closure gap and instrument list record the reference as a scope description. |
| C8 | Does the 30-day period in § 7.20 run before or after the Permit's expiry date? | Before expiry | After expiry | Open: "within N days of" means after elsewhere in the bylaw, but both readings collide with Part 13's expiry and extension rules | Contestable point on K1184-7.20. Both modelled; the windows are proved to share only the expiry day, for every day. Compliance with § 7.20 is distinct from eligibility for an extension (§§ 13.59(a) and 13.60(a)) and from § 13.57 (Part 13, not encoded). |
| C12 | Is declining a Building Official access outside a reasonable time an obstruction under § 7.7? | No: § 9.4 limits the Owner's duty to allow entry to a reasonable time, and § 7.7 is read with it | Yes: § 7.7 bars obstruction of any entry made under § 8.6 or § 8.7(b), which the bylaw's own words do not limit, and § 9.4 only adds a positive duty | Open: neither reading reflects Community Charter § 16, which limits entry under § 8.6 (expressly) and § 8.7(b) (through its opening words on applicable enactments) to a reasonable time except in an emergency. That limit is external and not encoded. | Contestable point on K1184-7.7, -8.6, -8.7-b-E and -9.4. Both modelled in the properties: the readings agree for an entry at a reasonable time and differ outside it. |
| C14 | Does § 9.7(b) (tax roll for an unpaid invoice) reach an unpaid repair invoice under § 9.7(a)? | No: (b) names the invoice for the cleanup, and (a)'s invoice is for the cost to repair | Yes: (b) refers back with a definite article, the only invoice the section introduces is (a)'s, and the chapeau joins repairing and cleaning up | Open: the definite article and the shared clock favour B; (b)'s own words, § 9.6 and § 15.5, and the need for clear authority for tax-roll collection favour A | Contestable point on K1184-9.7-b, with both readings stated. Both modelled in the properties. The start of the 30 days in (b) is not stated. |
| C16 | In the second limb of § 6.4(k), does the no-rearrangement condition qualify clearing stoppages and repairing leaks, or only the replacement of fixtures? | All three activities | Only fixture replacement, its nearest antecedent | A: the condition repeats the first clause's pipes, valves and fixtures and speaks of the Work; Reading B would exempt leak repairs that relocate pipes | Statement and condition on K1184-6.4-k-2. Hot water tanks appear only as a thing not to be rearranged. |
| C17 | In § 8.2(d), does the phrase about the Owner's sole expense reach the tests, or only the evidence or proof? | Only the evidence or proof: it may be submitted by the Owner, or by someone else at the Owner's expense | The tests too | A: the phrase sits inside the evidence-or-proof clause, and the bylaw says so expressly when tests are at the Owner's expense (§ 13.25) | Statement and condition on K1184-8.2-d. |
| C18 | What does the closing clause of § 7.4, on acceptance of revised plans after acceptance or issuance, do? | It extends the bar to changes made after the plans are accepted or a Permit is issued | It describes the lawful route (acceptance of revised plans) that the opening exception refers to | Open: the clause appears scrambled, so neither reading fits as printed; the original bylaw should be checked | Contestable point on K1184-7.4. Not modelled in the properties. |
| C19 | Does § 7.16 bar filling a pool where Part 19 relieves the fence requirement (§ 19.7) or lets a locking cover replace the fence (§ 19.10)? | Yes: § 7.16 applies as written | No: § 7.16 is read with Part 19 | B: read harmoniously with Part 19, which restates the filling rule in § 19.6; Reading A would make §§ 19.7 and 19.10 nugatory | Statement and condition on K1184-7.16. Part 19 is not encoded. |

Marked gaps and closed points:
- C1 (marked gap): the bylaw does not name the instrument its "Building Code" refers to. Its long title and the Step Code definition point to the British Columbia Building Code. Marked on K1184-4.2-a and recorded as a closure gap.
- C2 (marked gap): the text fixes no edition where there is no Building Permit application. Marked on K1184-4.2-a; the properties return none without an application date.
- C9 (closed): a refusal under § 8.4 needs a listed ground or another provision that authorizes it; none is identified in the slice, and an unmet § 13.31 condition is not shown to be one. Modelled.
- C10 (closed): the § 8.4(a) duty to give written reasons attaches to ground (a) only; the § 13.28 confirmation duty is separate. Both modelled.
- C11 (closed): Part 12 contains nothing that narrows the § 9.1 permit duty.
- C13 (closed): § 7.19 and § 33.1 are both bars, so reconnection needs both. Modelled.
- C15 (closed): non-machine-loaded racking from 2.4 m to 2.6 m is not exempt and needs a Permit; a theorem shows the band exists.
- Marked gap (second reading, item 12): whether the lower-case "existing buildings" in § 6.2 carries the defined term Existing is not settled. Marked on K1184-6.2 and recorded as a closure gap.

What changed in this revision: the seven settled verdicts are encoded (C3 adds an exception edge from each § 4.5 rule to § 4.2(b); C6 replaces the two-reading wall model with the settled one; C3's Reading B is no longer modelled); the five open points carry marked contestable points, and C12 and C14 are now modelled under both readings. The § 6.2 "existing buildings" note became a marked gap. In earlier revisions: C3 was reframed to separate the edition of meaning from the successor citation; C5 recorded § 6.10 as a fragment; C1 and C2 became marked gaps; C3, C6, C7 and C12 were reframed; C9, C10, C11, C13 and C15 were closed as clear on the text; C16 to C19 were added. The numbering is unchanged.

## Scope checks that bind this layer

- Which provincial instrument the bylaw's "Building Code" names (gap C1) was not checked against a pinned provincial source in this layer.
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
| A 2 m retaining wall the Building Official considers not unsafe | Exempt under § 6.4(d)(iii), on both readings of C6. |
| A 1 m wall in a sequence spaced closer than two horizontal to one vertical, with no opinion | Not exempt (C6, settled). |
| A leak repair that requires moving a pipe | Not exempt (C16, settled). |
| Non-machine-loaded racking 2.5 m high | Not exempt. A Permit is needed (§ 9.1(c), § 24.1). |
| Building Permit application after a new code edition becomes current | The new edition for general references (§ 4.2(a)). For § 4.5 terms, the cited section of the adoption-date edition (C3, settled). |
| Unpermitted work, no application | No edition fixed by § 4.2(a). Gap C2 is reported. |
| Existing building with no occupancy Permit | The § 6.5 limit does not apply. |
| Existing building where only a new wing is under Construction | The limit still applies to the other Existing portions that have an occupancy Permit. |
| Existing building with an occupancy Permit, and an Alteration | § 6.7 applies, so the limit gives way to the extent of new health and safety issues. |
| Damage of exactly 75% of assessed value; and of 76% | Threshold not met; met. As printed, nothing follows (C5, settled). |
| Refusal for failed tests | Authorized. Section 8.4(a)'s reasons duty does not apply. If the application was complete, § 13.28's separate confirmation duty applies. |
| Refusal for an unlisted reason with no other provision behind it | Not authorized (C9, closed). |
| Stop Work Order posted; remedial work only | Lawful under § 7.11, if the other gates pass. |
| Disconnection after a hazard; all § 33.1 steps done; no Building Official allowance | Reconnection still barred by § 7.19 (C13, closed). |
| A pool on an Agricultural property, 50 m from every property line, with no fence | Filling not barred, if § 19.7 relieves the fence requirement there (C19, settled). |
| Declining a Building Official entry outside a reasonable time, no emergency | Obstruction under Reading B of C12, not under Reading A. Both are reported (C12, open). |
| An unpaid repair invoice under § 9.7(a) | Added to the tax roll under Reading B of C14, not under Reading A. Both are reported (C14, open). |
| Owner proves the unpermitted work came before purchase | No deemed liability under § 32.4. A correction order and the need for a Permit to correct remain (§ 32.6). |
| One violation continuing four days, and one on a single day | Five offences. Maximum fine $50,000, before costs. |

## Implementation

The rule-by-rule implementation of this block is in this branch. It was checked against this review by its drafter, revised after the two second readings, and revised again to apply the Layer 6 adjudication:
- `tools/rules_kam-building-regulations-11-84.py`, the generator. It checks every rule's quote against its section of the source, every override's trigger words, coverage of all 85 in-scope sections, the adoption, amendment and commencement facts, the absence of a "Building Code" definition, the two mentions of the British Columbia Building Code, and that every rule relying on the Building Code links the § 4.2(a) edition rule.
- `CaLaw/Rules/KamBuilding1184.lean`, the rendered rules: 201 rules (86 of them definitions) and 204 override edges (162 resolved in the slice, 42 marked as pointing outside it), with kernel theorems proved `by decide`. The definition closure has 72 terms: 59 encoded in the block and 13 recorded as gaps.
- `CaLaw/Rules/KamBuilding1184Properties.lean`, hand-written properties: edition selection with gap C2 and the settled reading of C3, the § 7.1 gate and the separate § 7.11 check, the measured exemptions with C6 settled and the C15 band, the per-portion existing-building limit and the § 6.10 threshold, refusal, the § 8.4(a) reasons duty and the separate § 13.28 confirmation duty (C9, C10), reconnection under both bars (C13), the open points under both readings (the § 7.20 windows proved for every day (C8), obstruction of entry (C12) and the tax-roll reach (C14)), offence counts and fines, and the owner's deemed liability with the § 32.6 saving.
- `results/kam-building-regulations-11-84-rules.json`, the generated rule data.

`lake build CaLaw` passes on Lean 4.23.0, with no `sorry` and no `native_decide`. The block is not yet in `docs/rules-blocks.json`, because it has no claim.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/204248/ and run `shasum -a 256` on it. The hash must match the source table above. Run `python3 tools/rules_kam-building-regulations-11-84.py`. It re-verifies every quote and source fact and regenerates the slice. Record the access date with any extraction.
