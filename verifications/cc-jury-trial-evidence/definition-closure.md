# Definition closure and gaps — pre-draft inventory

Reviewer of record: drafting agent, OpenAI Codex, gpt-6-luna, 2026-12-17.

Source version: Justice Canada paired XML commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code source current-to 2026-07-18, XML `current-date` 2026-07-21. English SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; French SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf6c91831a679`. Review date: 2026-12-17. Target interval: [2026-07-18, open), for the new s. 657.4; other provisions in scope have been in force since 2003-01-01, subject to any separately applicable historical version. Current Justice Laws states the Code current to 2026-10-29, last amended 2026-07-18.

## Closure estimate

The #1510 approved source inventory counts 9 printed/live sections and 27 live structural units for ss. 655–659 (including 657.1–657.4). Preliminary closure estimate: 20–30 distinct term/dependency candidates, under the 40-term sizing trigger. The following are in scope or likely relied on and require precise use/scope review against s. 2 and the linked section:

- `accused`, `affidavit`, `solemn declaration`, `court`, `prosecutor`, `proceeding`, `evidence`, `trial`, `offence`, `indictable offence`, `person`, `property`, `lawful owner`, `possession`, `specialized knowledge`, `credit card`, `false document`, `expert`, `expert witness`, `judge`, `justice`, `provincial court judge`, `jury`, `parent`, `child`, `young person`, and `identity information`.
- Cross-referenced dependencies include s. 541(3), s. 342, s. 321, ss. 402.1–403, and the definitions and scope in s. 2. Each provision reference will be checked against the paired XML; dependencies outside the registry scope will be cited in statements or recorded as named gaps, not treated as if they were rules in this slice.

## Planned provider reuse and gaps

Reuse the existing Code s. 2 definition records where actually used: `CC-2-IND` (indictment) and `CC-2-PERSON` (person); use `CC-2-PROSECUTOR` only where the provision actor/party requires it. The s. 657.4(5) term `identity information` cross-refers to s. 402.1; no landed rule provider for this term was found at preflight. Encode the scoped s. 657.4(5) definition and preserve the cross-reference in its statement; if a full s. 402.1 term record is required for definition-link closure, it remains a named external gap pending provider availability. Other named gaps: no case-law definition of evidentiary thresholds; no rule encoding of judicial discretion in `reasonable notice`, whether evidence is `contrary`, or what counts as `reliable`; no treatment of law outside these sections that affects admissibility; and any bilingual interpretive question beyond the express divergences recorded in the source packet.

No amount formula is present. Prose predicates, discretion and standards remain marked debt in the rule records.
