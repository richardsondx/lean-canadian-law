# Historical source evidence for logic lifts

[The comparison](../results/lift-history.json) covers the ten Acts named in
completed registry entries and two regulations, SOR/2002-184 for reporting
and C.R.C., c. 945 for capital cost allowance. Justice Canada supplies the
[earlier XML](https://github.com/justicecanada/laws-lois-xml/tree/c9cac9129b7dd42752ea5b0c62202c283c10a416)
and the [project baseline](https://github.com/justicecanada/laws-lois-xml/tree/855cdfc65207a6906c414e09a77d7f93267c5356).
The earlier consolidation is current to July 24, 2025. Each instrument has
its own baseline date. The date comes from the XML root's LIMS current-date
attribute. A Git commit date cannot substitute for that date.

## Reading the evidence

For each instrument, `laws[code]` contains an earlier observation and the
baseline, in that order. Each includes both source paths, immutable URLs,
uncompressed whole-file SHA-256 digests, dates, and instrument status.
An unknown status means the document lacks a recognized in-force marker.
The reporting regulation has this status.

Each `sections[label]` holds an English and a French digest for the same
top-level body label. The comparison uses the normalization in
[law_history.py](../tools/law_history.py). It preserves element order,
references and in-force attributes, folds whitespace, and excludes XML
identifiers and update metadata. Only unambiguous labels with evidence
in both languages are included. Criminal Code Part XXV and Excise Tax Act
Schedules VIII and IX use whole-schedule comparisons. A change anywhere
in Schedule IX flags all its parts for review. A repeal marker has a
separate key and never supports an operative rule.

Run `python3 tools/rule_history.py` for all 217 blocks. Use
`--block cc-dangerous-offenders --rule CC-752.01-A --date 2025-07-24`
for a single comparison. Dates outside the observations return unobserved.

Of 10,595 records, 7,965 have matching bilingual text at both observations,
2,364 changed, 263 lack an earlier matching label and three carry a repeal
marker. These are counts of records and include shared sections.
A match says nothing about intervening changes, unexamined dependencies,
transitional rules or applicability to a person. The artifact therefore
sets `gateCoverage` to `none`. Do not interpolate observations or treat a
matching digest as independent validation of a historical decision.
See [source versions and legal applicability](law-sources.md).

## Reproduction

Run `python3 tools/lift_history.py` to stream the 48 XML files without
retaining local XML copies. The generator checks baseline digests against
[the existing archive](../results/law-history.json) wherever available.
It rejects malformed XML, conflicting language dates and archive mismatches
before writing the output. Run `python3 tools/lift_history_test.py` offline
to check parsing, exclusions, source identity and the published artifact.
