# Independent Blind Bilingual Verification — `oas-general-recovery`

- **Block:** `oas-general-recovery` (Old Age Security Act, `O-9`: Part IV general provisions, appeals, and repayment, `ss. 26.1–47`)
- **Statement hash:** `stmt-27c1ae7e`
- **Date:** 2026-12-10
- **Layer:** `second-reading` (same model family as drafter `muzammilrahimi`, independent blind bilingual contributed run by `djennings016`).
- **Source version:** Old Age Security Act (`O-9`), Justice Canada XML snapshot `855cdfc` (`lims:pit-date 2026-06-18`), English and French.
- **No rules were modified by this run.**

## Summary Tally
- **Rules judged:** `120 / 120` (`113` ok on all 8 fields)
- **Fields judged:** `960 / 960` (`949 ok`, `1 wrong`, `5 missing`, `5 contestable`; `0` anchor failures)
- **By field:**
  - `kind`: 120 ok, 0 wrong, 0 missing, 0 contestable
  - `actor`: 120 ok, 0 wrong, 0 missing, 0 contestable
  - `statement`: 116 ok, 1 wrong, 0 missing, 3 contestable
  - `conditions`: 114 ok, 0 wrong, 4 missing, 2 contestable
  - `amounts`: 120 ok, 0 wrong, 0 missing, 0 contestable
  - `formula`: 120 ok, 0 wrong, 0 missing, 0 contestable
  - `overrides`: 120 ok, 0 wrong, 0 missing, 0 contestable
  - `defLinks`: 119 ok, 0 wrong, 1 missing, 0 contestable
- **Bilingual pass (*R. v. Daoust*):** `117 agree`, `3 diverge-escalate`.

## Layer 0–2 Mechanical Checks
- `tools/rules_oas-general-recovery.py`: `O-9 oas-general-recovery: 120 rules (44 definitions), 60 override edges (24 resolved inside the block, 36 marked unencoded), 23 combination theorems; all quote, override-words and section checks pass`.
- `tools/comparators.py` (EN/FR): `0 formula rules, 0 unaccounted items`.
- `lake build CaLaw` & `lake env lean CaLaw/Rules/OasGeneralRecovery.lean`: clean.

## Anchored Findings (11 total: 1 wrong, 5 missing, 5 contestable)

1. **`OGR-26.1B` (`statement`: `wrong`)** — The statement says 'where the requirement for an application for a benefit is waived under s. 26.1', but s. 26.1 does not confer any waiver power; it applies when the requirement 'is waived by the Minister under this Act'.
   - Anchor (EN): `"When the requirement for an application for a benefit is waived by the Minister under this Act"`
2. **`OGR-26.1B` (`defLinks`: `missing`)** — Omits OGR-2-MINISTER, even though s. 26.1 is conditioned on waiver 'by the Minister'.
   - Anchor (EN): `"When the requirement for an application for a benefit is waived by the Minister under this Act"`
3. **`OGR-26.2` (`conditions`: `missing`)** — conditions is empty, omitting the statutory purpose and scope limits ('for that purpose' and 'available to him or her under this Act') attached to the Minister's power.
   - Anchor (EN): `"and may, for that purpose, collect personal information and make available or use personal information available to him or her under this Act."`
4. **`OGR-28.1-4` (`statement`: `contestable`)** — Bilingual divergence (R. v. Daoust): EN ('persons who were incapacitated on or after January 1, 1995') covers ongoing incapacity predating 1995, whereas FR ('personnes devenues incapables le 1 er janvier 1995 ou après cette date') covers only onset on/after Jan 1, 1995. Statement encodes EN only without flagging the narrower FR text.
   - Anchor (FR): `"Le présent article ne s’applique qu’aux personnes devenues incapables le 1 er janvier 1995 ou après cette date."`
5. **`OGR-28.1-4` (`conditions`: `contestable`)** — Encodes only the broader EN temporal gate without reflecting the narrower FR onset requirement ('devenues incapables le 1 er janvier 1995 ou après cette date').
   - Anchor (FR): `"Le présent article ne s’applique qu’aux personnes devenues incapables le 1 er janvier 1995 ou après cette date."`
6. **`OGR-38-1` (`conditions`: `missing`)** — Under R. v. Daoust, FR narrows s. 38(1) to oaths/affidavits/declarations/affirmations 'exigés par l’application de la présente loi ou de ses règlements', whereas EN omits that scope limit; conditions omits this narrower shared bilingual limit.
   - Anchor (FR): `"faire prêter les serments et recevoir les affidavits et les déclarations ou affirmations solennelles exigés par l’application de la présente loi ou de ses règlements."`
7. **`OGR-38-1` (`statement`: `contestable`)** — Statement tracks the broader EN text and omits the narrower FR scope limit ('exigés par l’application de la présente loi ou de ses règlements') without noting the divergence.
   - Anchor (FR): `"faire prêter les serments et recevoir les affidavits et les déclarations ou affirmations solennelles exigés par l’application de la présente loi ou de ses règlements."`
8. **`OGR-38-2` (`statement`: `contestable`)** — Genuine EN/FR divergence: EN empowers the Minister to 'accept' oaths administered or affidavits/declarations/affirmations 'given by' an FAA Sched I/IV/V or provincial officer with commissioner powers, whereas FR empowers the Minister to administer/receive ('faire prêter les serments et recevoir ... de') from an officer of 'un autre ministère ou d’un autre secteur'. Statement encodes only an interpolated EN reading without flagging the divergence.
   - Anchor (FR): `"Le ministre peut, dans le cadre de l’application de la présente loi ou des règlements, faire prêter les serments et recevoir les affidavits et les déclarations ou affirmations solennelles de tout agent d’un autre ministère ou d’un autre secteur de l’administration publique fédérale mentionné à l’une des annexes I, IV ou V de la Loi sur la gestion des finances publiques ou d’un ministère d’un gouvernement provincial habilité à recevoir les affidavits."`
9. **`OGR-38-2` (`conditions`: `missing`)** — conditions is empty, omitting the explicit statutory purpose limit ('for the purposes of the administration of this Act or the regulations') and officer qualification ('who has all the powers of a commissioner for taking affidavits').
   - Anchor (EN): `"The Minister may accept, for the purposes of the administration of this Act or the regulations, any oath administered or affidavit, declaration or solemn affirmation given by any officer or employee of any department in, or other portion of, the federal public administration specified in Schedule I, IV or V to the Financial Administration Act or of any department of the government of a province who has all the powers of a commissioner for taking affidavits."`
10. **`OGR-44.1-4` (`conditions`: `contestable`)** — Conditions omits the statutory subjective satisfaction standard ('on being satisfied that' / 'il est convaincu que') attached to paras. (b), (c), and (d), flattening them into objective-fact phrasing indistinguishable from para. (a).
   - Anchor (EN): `"(b) on being satisfied that the penalty was imposed without knowledge of, or on the basis of a mistake as to, some material fact; (c) on being satisfied that the penalty cannot be collected within the reasonably foreseeable future; or (d) on being satisfied that payment of the penalty would cause undue hardship to the debtor."`
11. **`OGR-44.2-11` (`conditions`: `missing`)** — Conditions lists only the procedural trigger ('hearing a review application under s. 44.2(10)') and omits the two substantive judicial-satisfaction conditions governing cancellation vs confirmation/variation.
   - Anchor (EN): `"if the judge is not then satisfied that the conditions in paragraphs (8)(a) to (d) have been met, and the judge may confirm or vary the authorization if the judge is satisfied that those conditions have been met."`

## Bilingual Statutory Divergences Escalated (3)

- **`OGR-28.1-4`:** Genuine R. v. Daoust divergence: EN 'persons who were incapacitated on or after January 1, 1995' (ongoing state) vs FR 'personnes devenues incapables le 1 er janvier 1995 ou après cette date' (onset on/after Jan 1, 1995).
- **`OGR-38-1`:** FR limits oaths/affidavits/declarations/affirmations to those 'exigés par l’application de la présente loi ou de ses règlements', absent from EN.
- **`OGR-38-2`:** Substantive EN/FR divergence: EN 'accept ... administered or ... given by' vs FR 'faire prêter les serments et recevoir ... de tout agent d’un autre ministère'.

## Explicitly Not Checked
- Case law (outside the packet by design).
- ESDC / Service Canada administrative guidance.
- OAS Parts I–III, `s. 2` first/second adjustment quarter (`oas-gis`), OAS Regulations, `ITA s. 180.2` recovery tax, and external statutes (`DESDA`, `Tax Court of Canada Act`, `Federal Courts Act`, `FAA`, `Interpretation Act`, `Criminal Code`, `Citizenship Act`, `IRPA`, `CCRA`, `Statistics Act`, `Old Age Pensions Act 1927`).
- Legislative versions after the pinned date (`lims:pit-date 2026-06-18`).
