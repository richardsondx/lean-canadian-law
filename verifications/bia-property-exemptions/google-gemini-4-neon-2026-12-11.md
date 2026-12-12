# Independent Cross-Family Blind Bilingual Judgement: `bia-property-exemptions`

- **Block:** `bia-property-exemptions` — Bankruptcy and Insolvency Act (`B-3`), Part IV (ss. 67–101.2 less s. 68)
- **Statement hash:** `stmt-88031f46`
- **Date:** 2026-12-11
- **Layer:** `cross-family-judge` (Google Gemini `google/gemini-4-neon` judging an Anthropic Claude `claude-opus-5-5` encoding by `FileBay`; contributed run by `djennings016`)
- **Source version:** Justice Canada XML snapshot `855cdfc`, `eng/acts/B-3.xml` & `fra/lois/B-3.xml` (`lims:pit-date="2026-06-20"`, `lims:current-date="2026-06-21"`)
- **Method:** 4 independent blind bilingual (EN/FR) sittings (rules 1–60, 61–120, 121–179, 180–238), blind to prior verification runs and drafting notes. Every non-`ok` verdict is mechanically verified as a contiguous verbatim substring of the official EN or FR `<Body>` XML packet (**0 anchor failures**, **0 ellipses**). No Lean files or rule encodings were modified by this run.

## Summary

- **Rules judged:** 238 / 238 (**210** right on all 8 fields; **28** rules with at least one non-`ok` field)
- **Fields judged:** 1,904 / 1,904 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Field tally:** **1875** `ok`, **1** `wrong`, **19** `missing`, **9** `contestable` (**29** non-`ok` findings total; **0** anchor failures)
- **Bilingual pass (*R. v. Daoust*):** 230 `agree`, 8 `diverge-escalate` (8 escalations)
- **Layer 0–1 checks:** `tools/rules_bia-property-exemptions.py` clean (238 rules, 180 override edges, 72 definition links); `tools/comparators.py` clean (12 formula rules, 0 unaccounted items EN/FR); `lake build CaLaw` & Lean slice/boundary checks clean.

### Breakdown by Field

| Field | `ok` | `wrong` | `missing` | `contestable` |
|---|---:|---:|---:|---:|
| `kind` | 236 | 0 | 0 | 2 |
| `actor` | 238 | 0 | 0 | 0 |
| `statement` | 233 | 1 | 1 | 3 |
| `conditions` | 236 | 0 | 2 | 0 |
| `amounts` | 238 | 0 | 0 | 0 |
| `formula` | 238 | 0 | 0 | 0 |
| `overrides` | 230 | 0 | 4 | 4 |
| `defLinks` | 226 | 0 | 12 | 0 |

## Non-`ok` Findings (29)

### `wrong` (1)

- **`BIA-67-1-c-i`** (`67(1)(c)(i)`, Sitting 1) — **`statement`** (`wrong`): Statement says 'The portion of the property in paragraph (c) that is not subject to the operation of the Act', misstating the antecedent. Under both EN ('any refund owing to the bankrupt under the Income Tax Act ... except the portion that') and explicitly FR ('à l’exclusion de la partie de ces remboursements qui'), subparagraph (i) carves out only the portion of the Income Tax Act refund, not of all property in paragraph (c).
  - *Verbatim anchor (FR):* `"mais à l’exclusion de la partie de ces remboursements qui : (i) soit sont des sommes soustraites à l’application de la présente loi,"`

### `missing` (19)

- **`BIA-69.31-2`** (`69.31(2)`, Sitting 1) — **`defLinks`** (`missing`): Uses the term 'director' three times, and s. 69.31(3) (BIA-69.31-3) deems de facto managers to be directors 'for the purposes of this section' ('pour l’application du présent article'). BIA-69.31-1 links BIA-69.31-3, but BIA-69.31-2 drops the link (error pattern #17).
  - *Verbatim anchor (EN):* `"Subsection (1) does not apply in respect of an action against a director on a guarantee given by the director relating to the corporation’s obligations or an action seeking injunctive relief against a director in relation to the corporation."`
- **`BIA-72.1-2`** (`72.1(2)`, Sitting 2) — **`statement`** (`missing`): The statement omits the licensee's explicit statutory right to enforce an exclusive use ('including the other party’s right to enforce an exclusive use' / 'ni d’en faire respecter l’utilisation exclusive'), which is included in sibling rule BIA-72.1-1.
  - *Verbatim anchor (EN):* `"including the other party’s right to enforce an exclusive use"`
- **`BIA-81-5`** (`81(5)`, Sitting 2) — **`overrides`** (`missing`): Section 81(5) contains an explicit internal exception ('except as provided in this section' / 'sauf disposition contraire du présent article') that is omitted from overrides (and conditions); cf. BIA-72-2 which encodes 'except as otherwise provided in this Act' as an exception override edge (Error Pattern 18).
  - *Verbatim anchor (EN):* `"except as provided in this section."`
- **`BIA-81.1-4`** (`81.1(4)`, Sitting 2) — **`overrides`** (`missing`): Section 81.1(4) replaces/modifies the 30-day delivery period in s. 81.1(1)(b) when an NOI or proposal is filed—and the French version explicitly frames it as a deeming ('la date visée à l’alinéa (1)b) est réputée être celle du dépôt de l’avis ou de la proposition')—but overrides is empty (Error Pattern 18).
  - *Verbatim anchor (EN):* `"the 30-day period referred to in paragraph (1)(b) is the 30-day period before the filing of the notice of intention"`
- **`BIA-81.2-5`** (`81.2(5)`, Sitting 2) — **`defLinks`** (`missing`): Section 81.2(5) uses all six defined terms from s. 81.2(2) ('farmer', 'fisherman', 'aquaculturist', 'products of agriculture', 'products of the sea, lakes and rivers', 'products of aquaculture'), but defLinks is empty (Error Pattern 17). Should link BIA-81.2-2-FARMER, BIA-81.2-2-FISHERMAN, BIA-81.2-2-AQUACULTURIST, BIA-81.2-2-PAGR, BIA-81.2-2-PSEA, and BIA-81.2-2-PAQ.
  - *Verbatim anchor (EN):* `"Nothing in this section precludes a farmer, fisherman or aquaculturist from exercising (a) the right that that person may have under section 81.1 to repossess products of agriculture, products of the sea, lakes and rivers, or products of aquaculture"`
- **`BIA-81.4-5`** (`81.4(5)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses the section-defined term 'receiver' (s. 81.4(9), BIA-81.4-9-R), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"If the receiver takes possession or in any way disposes of current assets covered by the security, the receiver is liable"`
- **`BIA-81.4-6`** (`81.4(6)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses the section-defined term 'person who is subject to a receivership' (s. 81.4(9), BIA-81.4-9-PSR), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"No officer or director of the person who is subject to a receivership is entitled to have a claim secured under this section."`
- **`BIA-81.4-7`** (`81.4(7)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses two section-defined terms from s. 81.4(9), 'person who is subject to a receivership' (BIA-81.4-9-PSR) and 'receiver' (BIA-81.4-9-R), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"was not dealing at arm’s length with a person who is subject to a receivership is not entitled to have a claim arising from that transaction secured by this section unless, in the opinion of the receiver"`
- **`BIA-81.4-8`** (`81.4(8)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses the section-defined term 'receiver' (s. 81.4(9), BIA-81.4-9-R), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"A claim referred to in this section is proved by delivering to the receiver a proof of claim in the prescribed form."`
- **`BIA-81.4-9-PSR`** (`81.4(9)`, Sitting 3) — **`defLinks`** (`missing`): Definition of 'person who is subject to a receivership' relies on the defined term 'receiver' in the same subsection (BIA-81.4-9-R), but defLinks is empty (contrast BIA-81.7-7-STR, which links BIA-81.7-7-R) (Error Pattern #17).
  - *Verbatim anchor (EN):* `"person who is subject to a receivership means a person any of whose property is in the possession or under the control of a receiver."`
- **`BIA-81.5-2`** (`81.5(2)`, Sitting 3) — **`overrides`** (`missing`): Paragraph 81.5(2)(c) excepts 'securities under sections 81.3 and 81.4', which covers both wage securities (ss. 81.3(1), 81.4(1)) and travelling salesperson disbursement securities (ss. 81.3(3), 81.4(3)), all encoded in this slice. Overrides includes exception edges for 81.3(1) and 81.4(1) but omits 81.3(3) and 81.4(3) (Error Pattern #18).
  - *Verbatim anchor (EN):* `"securities under sections 81.3 and 81.4."`
- **`BIA-81.6-2`** (`81.6(2)`, Sitting 3) — **`overrides`** (`missing`): Subsection 81.6(2) excepts 'securities under sections 81.3 and 81.4', which covers both wage securities (ss. 81.3(1), 81.4(1)) and travelling salesperson disbursement securities (ss. 81.3(3), 81.4(3)), all encoded in this slice. Overrides includes exception edges for 81.3(1) and 81.4(1) but omits 81.3(3) and 81.4(3) (Error Pattern #18).
  - *Verbatim anchor (EN):* `"except rights under sections 81.1 and 81.2 and securities under sections 81.3 and 81.4."`
- **`BIA-81.6-3`** (`81.6(3)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses the section-defined term 'receiver' (s. 81.6(4), BIA-81.6-4-R), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"If the receiver disposes of assets covered by the security, the receiver is liable for the amounts referred to in subsection (1)"`
- **`BIA-81.6-4-PSR`** (`81.6(4)`, Sitting 3) — **`defLinks`** (`missing`): Definition of 'person who is subject to a receivership' relies on the defined term 'receiver' in the same subsection (BIA-81.6-4-R), but defLinks is empty (contrast BIA-81.7-7-STR, which links BIA-81.7-7-R) (Error Pattern #17).
  - *Verbatim anchor (EN):* `"person who is subject to a receivership means a person any of whose property is in the possession or under the control of a receiver."`
- **`BIA-81.7-3`** (`81.7(3)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses the section-defined term 'receiver' (s. 81.7(7), BIA-81.7-7-R), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"The purchaser, trustee or receiver may apply to the court for directions in relation to any matter relating to this section"`
- **`BIA-81.7-4`** (`81.7(4)`, Sitting 3) — **`defLinks`** (`missing`): Provision uses the section-defined term 'receiver' (s. 81.7(7), BIA-81.7-7-R), but defLinks is empty (Error Pattern #17).
  - *Verbatim anchor (EN):* `"If a supplier is aggrieved by any act, omission or decision of the purchaser, trustee or receiver"`
- **`BIA-84.2-8`** (`84.2(8)`, Sitting 4) — **`conditions`** (`missing`): Section 84.2(8) applies only to an individual bankrupt ('individual bankrupt' / 'failli qui est une personne physique'), as reflected in BIA-84.2-3 and BIA-84.2-9, but neither conditions nor statement in BIA-84.2-8 restricts the bankrupt to an individual.
  - *Verbatim anchor (EN):* `"the netting or setting off or compensation of obligations between the individual bankrupt and the other parties to the eligible financial contract;"`
- **`BIA-85-1`** (`85(1)`, Sitting 4) — **`conditions`** (`missing`): The rule encodes both the application of the Act to limited partnerships and the vesting of limited partnership property in the trustee, but conditions omits the statutory trigger for vesting ('on all the general partners of a limited partnership becoming bankrupt').
  - *Verbatim anchor (EN):* `"on all the general partners of a limited partnership becoming bankrupt, the property of the limited partnership vests in the trustee."`
- **`BIA-95-3-CH`** (`95(3)`, Sitting 4) — **`defLinks`** (`missing`): The definition of 'clearing house' relies on the term 'clearing members', which is defined in the same subsection and encoded as BIA-95-3-CM, but defLinks is empty (error pattern 17: dropped definition link).
  - *Verbatim anchor (EN):* `"clearing house means a body that acts as an intermediary for its clearing members in effecting securities transactions;"`

### `contestable` (9)

- **`BIA-67-1-c-ii`** (`67(1)(c)(ii)`, Sitting 1) — **`statement`** (`contestable`): Statement omits that subparagraph (c)(ii) is specifically a carve-out of the portion of the Income Tax Act refund (explicit in FR 'à l’exclusion de la partie de ces remboursements qui'), framing it as garnishable money payable to the bankrupt generally.
  - *Verbatim anchor (FR):* `"mais à l’exclusion de la partie de ces remboursements qui : (i) soit sont des sommes soustraites à l’application de la présente loi, (ii) soit sont des sommes qui lui sont dues et qui sont saisissables en vertu d’un bref de saisie-arrêt signifié à Sa Majesté"`
- **`BIA-69.2-2`** (`69.2(2)`, Sitting 1) — **`kind`** (`contestable`): Encoded as 'exemption' with actor 'the Act', but s. 69.2(2) fixes when the stay in s. 69.2(1) applies at all (barring repeat consumer proposals filed within six months from triggering the stay) rather than exempting a class of creditors; compare BIA-69-3, BIA-69.1-3, and BIA-69.1-4, which are encoded as 'applicationGate'.
  - *Verbatim anchor (EN):* `"Subsection (1) does not apply where the consumer proposal, other than an amendment to a consumer proposal referred to in section 66.37, is filed within six months after the filing of a previous consumer proposal in respect of the same debtor."`
- **`BIA-69.2-3`** (`69.2(3)`, Sitting 1) — **`kind`** (`contestable`): Encoded as 'exemption' with actor 'the Act', but s. 69.2(3) fixes when the stay in s. 69.2(1) applies at all (barring repeat amendments filed within six months from triggering the stay) rather than exempting a class of creditors; compare BIA-69-3, BIA-69.1-3, and BIA-69.1-4 ('applicationGate').
  - *Verbatim anchor (EN):* `"Subsection (1) does not apply where an amendment to a consumer proposal is filed within six months after the filing of a previous amendment to the same consumer proposal."`
- **`BIA-69.4`** (`69.4`, Sitting 1) — **`overrides`** (`contestable`): Encodes 'sections 69 to 69.31' as a single unencoded target (targetEncoded=false), even though all five sections (69, 69.1, 69.2, 69.3, 69.31) are encoded in this slice. Under docs/rule-shape.md, unencoded string targets are for targets outside the slice; keeping the range unsplit disconnects s. 69.4 from the encoded stay rules.
  - *Verbatim anchor (EN):* `"A creditor who is affected by the operation of sections 69 to 69.31 or any other person affected by the operation of section 69.31 may apply to the court for a declaration that those sections no longer operate in respect of that creditor or person"`
- **`BIA-69.41-1`** (`69.41(1)`, Sitting 1) — **`overrides`** (`contestable`): Encodes 'sections 69 to 69.31' as a single unencoded target (targetEncoded=false), even though all five sections (69, 69.1, 69.2, 69.3, 69.31) are encoded in this slice; keeping the range unsplit disconnects s. 69.41(1) from the encoded stay rules.
  - *Verbatim anchor (EN):* `"Sections 69 to 69.31 do not apply in respect of a claim referred to in subsection 121(4)."`
- **`BIA-70-1`** (`70(1)`, Sitting 2) — **`overrides`** (`contestable`): Section 70(1) expressly preserves the rights of a secured creditor ('and except the rights of a secured creditor' / 'et sauf les droits d’un créancier garanti'), but overrides is empty and the saving is carried only in conditions (Error Pattern 14; cf. BIA-71 which encodes 'subject to this Act and to the rights of secured creditors' as an override edge).
  - *Verbatim anchor (EN):* `"and except the rights of a secured creditor."`
- **`BIA-81.4-7`** (`81.4(7)`, Sitting 3) — **`statement`** (`contestable`): Bilingual divergence (R. v. Daoust): EN s. 81.4(7) vests the arm's-length exception opinion in 'the receiver', whereas FR s. 81.4(7) names 'le syndic' (the trustee, likely a statutory drafting copy-paste error from s. 81.3(7)). The statement adopts EN ('the receiver') without noting the EN/FR statutory divergence.
  - *Verbatim anchor (FR):* `"le syndic peut raisonnablement conclure que la transaction en cause est en substance pareille"`
- **`BIA-84.2-2`** (`84.2(2)`, Sitting 3) — **`statement`** (`contestable`): Statement paraphrases the prohibition as 'terminate, amend or accelerate it', omitting 'forfeiture of the term' ('claim an accelerated payment or forfeiture of the term under, the lease'; FR carries s. 84.2(1)'s 'se prévaloir d’une clause de déchéance du terme'), which in lease law is legally distinct from accelerating payment.
  - *Verbatim anchor (EN):* `"the lessor may not terminate or amend, or claim an accelerated payment or forfeiture of the term under, the lease"`
- **`BIA-97-3`** (`97(3)`, Sitting 4) — **`overrides`** (`contestable`): First, 'in the same manner and to the same extent as if the bankrupt were plaintiff or defendant' is a deeming/equivalence clause analogous to BIA-85-1 and BIA-101.1-3, but carries no deeming edge. Second, the exception for 'frauds or fraudulent preferences' targets only 95(1)(a) and 95(1)(b), omitting 96(1) (fraudulent transfers at undervalue) or an unencoded fraud-provisions target.
  - *Verbatim anchor (EN):* `"in the same manner and to the same extent as if the bankrupt were plaintiff or defendant, as the case may be, except in so far as any claim for set-off or compensation is affected by the provisions of this Act respecting frauds or fraudulent preferences."`

## Bilingual Escalations (*R. v. Daoust*) (8)

- BIA-69-3: R. v. Daoust bilingual divergence — EN 'in respect of Her Majesty in right of Canada and every province' vs FR 'à Sa Majesté du chef du Canada ou de la province en cause'.
- BIA-69.1-3: R. v. Daoust bilingual divergence — EN 'in respect of Her Majesty in right of Canada and every province' vs FR 'à Sa Majesté du chef du Canada ou de la province en cause'.
- BIA-81.2-2-FISH: Potential EN/FR scope divergence under R. v. Daoust: EN 'marine animals' vs FR 'les animaux aquatiques' in the definition of 'fish' / 'poisson' (s. 81.2(2)).
- BIA-81.4-7: EN/FR statutory divergence in BIA s. 81.4(7): EN designates 'the receiver' to form the arm's-length opinion, whereas FR designates 'le syndic' (the trustee).
- BIA-85-1: Substantive EN/FR statutory divergence ('all the general partners' vs 'tous les membres'); requires R. v. Daoust reconciliation note.
- BIA-96-1: Substantive EN/FR statutory divergence (order against party/privy vs order against 'le débiteur' alone or with parties/privies); requires R. v. Daoust reconciliation note.
- BIA-96-3: Substantive EN/FR statutory divergence ('not dealing at arm’s length' vs 'liée' / related); requires R. v. Daoust reconciliation note.
- BIA-98-2: Substantive EN/FR statutory divergence ('he' = initial transferee vs 'le failli' = the bankrupt); requires R. v. Daoust reconciliation note.

## Additional Bilingual Notes

- **`BIA-67-1-c-i`** (`agree`, Sitting 1): FR ('mais à l’exclusion de la partie de ces remboursements qui') explicitly confirms the EN antecedent ('any refund ... except the portion'), exposing the misreading in BIA-67-1-c-i's statement.
- **`BIA-74-3`** (`agree`, Sitting 2): FR 'est réputé détenir' translates EN 'is believed to have' (reputed/believed to hold), not a statutory deeming rule; both versions agree in substance.
- **`BIA-81.1-4`** (`agree`, Sitting 2): EN redefines the 30-day period directly while FR uses explicit deeming ('est réputée être celle du dépôt de l’avis ou de la proposition, selon la première des deux éventualités à survenir'); both agree in substance and confirm a missing override/deeming edge targeting s. 81.1(1).
- **`BIA-81.2-2-PAQ`** (`agree`, Sitting 2): EN uses inclusive phrasing ('includes all cultivated aquatic plants and animals') while FR uses exhaustive phrasing ('Tout organisme animal ou végétal aquatique, élevé ou cultivé'); substantively coextensive.
- **`BIA-84.1-2-a`** (`agree`, Sitting 3): FR ('la demande de cession ne peut être présentée que si celui-ci exploite une entreprise') clarifies EN's ambiguous pronoun ('they may not make an application under subsection (1) unless they are carrying on a business'); the encoding harmonizes both versions accurately with actor='trustee'.

## Not Checked

- Case law and OSB directives on Part IV property of the estate, stays, preferences, and transfers at undervalue
- Bankruptcy and Insolvency General Rules (C.R.C., c. 368) and provincial exemption, trust, and personal property security statutes
- Provisions outside the closure: unencoded BIA sections (e.g. ss. 2, 4, 34, 37, 68, 121, 243-244) and external federal Acts (Income Tax Act, CPP, EI Act, PBSA, WURA, Patent Act)
- Versions after the pinned Justice Canada XML date (lims:pit-date 2026-06-20, lims:current-date 2026-06-21)
