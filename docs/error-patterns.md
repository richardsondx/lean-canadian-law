# The error-pattern library

The distilled record of every way this project's encodings have
actually been wrong, kept as a checklist. The falsifier agent
(Layer 5) is briefed with this file; the accounting tool
(tools/accounting.py) mechanizes the patterns that have a
mechanical form; the second reading works through the rest.

**Standing rule: every new verified finding, from any source
(audit, second reading, cross-family judge, outside reader),
becomes a new entry in this file before its unit closes.** Each
human or audit discovery is purchased once and then runs free.

Each entry: what the pattern is, one real instance with its
citation, and the mechanical check that catches it where one
exists.

## Contributor credit patterns

### Verification work dropped by a title classifier

The site assigns verification credit from pull-request titles.
A classifier that recognized `Verification` missed merged records
with titles beginning `Verify` or `Adjudication:`. The affected
rows appeared as `other` and were omitted from contributor check
counts. Instance: [finding #602](https://github.com/richardsondx/lean-canadian-law/issues/602)
and its [independent determination](https://github.com/richardsondx/lean-canadian-law/issues/602#issuecomment-7627540732).
Check: replay actual merged verification rows with each supported
title form and confirm that their blocks appear in `checksRun`.
Use a rules-block title and an infrastructure title as controls.

## Structural layer patterns (from CORRECTIONS.md and the model audit)

### 1. Reprint blocks charged to the host Act

Blocks that reprint another Act's provisions (Related Provisions,
Amendments Not in Force) were read as the host Act's own text, so
their references were charged to the host. Instance: Employment
Insurance Act, schedule 8, section 226 pointing at section 224 is
S.C. 2009, c. 2, s. 226(2) pointing at its own s. 224; it was
published as a dangling reference of the Employment Insurance Act.
Check: block-aware attribution in the generator, with golden
corpus cases per block type (CHARTER.md verification standard).

### 2. Combined and ranged labels compared as strings

A label naming two or more sections was compared whole between
the languages. Instance: "154 and 155" (English) against "154 et
155" (French) produced two false "section only in one language"
rows; 819 of the 948 English-only rows in the first publication
were this one pattern. Check: labels are split into the
designations they name before any cross-language comparison;
a golden case carries a combined label with an expected
divergence count of zero.

### 3. Adapted "as read" texts counted as host sections

Sections presented inside ReadAsText and AmendedText elements
(an adapted or amended form of a section) were counted as the
host Act's own sections and collided with the real ones.
Instance: Employment Insurance Act ss. 153.1301 to 153.1309
present ss. 44, 50, 112 and others "as read" for the emergency
benefit; the fix removed 98 false duplicate designations.
Check: ReadAsText and AmendedText content is classed as block
sections, never as host sections.

### 4. Definitions in a section's own text missed

A term counted as defined only inside a Definition element.
Instance: Employment Insurance Act s. 58 defines "insured
participant" in its own words, its term element sitting directly
in the section text; the first model published the term as
undefined in its own Act, one of 2,077 false definition faults
from this pattern. Check: term harvesting reads DefinedTermEn
elements wherever they sit, including directly in section text.

### 5. French definition terms read from the English element

The French files' definition lists were read from the English
term element, so a French file's own French definitions were
invisible to the check. Check: each language's terms are read
from that language's term element.

### 6. Annexed texts charged to the host instrument

Treaties annexed to the orders that bring them into force were
charged to the host order (1,942 references). Check: quoted and
annexed text is classed separately (results/quoted-refs.csv).

### 7. Combined reference targets compared whole

A reference target naming two designations was checked as one
string. Instance: "317(1) and (2)" was checked as a single
target. Check: targets are split into the designations they
name, including "or" forms, before resolution.

### 8. Numbering restarts at Parts inside a schedule

Section identity was (schedule, label) with no Part component,
so Parts inside one schedule that restart numbering collided.
Instance: the Radiation Emitting Devices Regulations bind a
dozen product regulations into one schedule, each Part starting
at section 1. Check: section identity carries its Part.

### 9. References re-attributed on a naming in the wrong provision

An internal-tagged reference sometimes belongs to another Act
that the citing provision itself names; an early fix attributed
on a naming anywhere in the enclosing section. Instance: two
French references in the Marine Personnel Regulations, s. 332,
were sent to the Canada Labour Code by a section-level naming,
when their own provision's "la Loi" is a defined term for the
Canada Shipping Act, 2001. Check: attribution only on a naming
in the reference's own provision, or in a provision the citing
provision points back to; the split is published as a heuristic
with its margin (host count an upper bound, cross count a floor).

### 10. References in marginal notes counted as enacted text

References sitting in marginal notes, headings, and forms were
counted as ordinary references of the enacted text. Instance:
231 of the 5,631 definition faults sit in marginal notes, which
are not part of the enacted text (Interpretation Act, s. 14).
Check: every reference records the element it sits in, and the
fault files carry the context as a column.

### 11. Repealed placeholders resolved as live targets

References resolving only to a repealed placeholder (a section
whose whole text is a repeal note) were counted as resolving.
Instance: 149 references resolve only to placeholders, of the
38,739 placeholders in the corpus. Check: tombstones are their
own class in the headline counts and in fault reporting.

### 12. Tagging differences counted as language divergences

One version tags a reference and the other prints it untagged;
the row was published as an English/French divergence.
Instance: 1,232 of the first publication's divergence rows were
this pattern. Check: tagging gaps are filed separately
(results/tagging-gaps.csv) and never counted as divergences.

## Rules layer patterns (from the F6 pilot)

### 13. A gate encoded as an exemption

A provision that fixes when another rule applies at all was
encoded as an exemption, inventing an exempt class that does not
exist. Instance: the GAAR application gate, Income Tax Act
s. 245(4), in the pilot's first pass; caught on second reading.
Check: no complete mechanical form. A provision whose text fixes
the application of another provision must be kind
applicationGate; the second reading checks kind against text
first, before any other field.

### 14. A saving encoded as a condition

A provision that preserves a right or power from another rule's
effect was encoded as a condition of the rule it saves from.
Instance: the pilot's first pass; caught on second reading.
Check: no complete mechanical form. Trigger accounting (Layer 1)
confirms the saving's edge exists; the kind call is the second
reading's.

### 15. A second deeming in one provision missed

A provision with two deeming sentences carried one deeming edge.
Instance: Income Tax Act s. 104(2) in the pilot; the second
deeming was found on second reading. Check: trigger accounting
counts deeming occurrences in the provision text against
deeming edges (Layer 1, T1 family).

## Rules layer patterns (from stage 1, Canada Workers Benefit)

### 16. The dropped formula floor

A benefit formula whose statute deems paid "the amount, if any"
was drafted as a bare subtraction, which can go negative.
Instance: all five benefit formulas of Income Tax Act
ss. 122.7(2) and (3) in the stage 1 draft; every number, rate,
and threshold was right, and the missing words were the law.
Check: Layer 1 floor accounting (T4 in tools/accounting.py):
where the floor words appear, a formula whose top operation is
a bare subtraction is flagged. The lawyer agent's step 4
(operative-phrase accounting) is the reading-level form.

### 17. Dropped definition links

A rule used a defined term, or a quantity another provision
deems, without linking the definition. Instance: 10 of stage 1's
17 defects; six were the one link to the s. 122.72(4)
specified-months definition, repeated across s. 122.72, and
three rules missed both s. 122.7(1.3) deeming rules for the
spouse-adjusted net income their formulas consume. Check:
Layer 1 definition-closure accounting (D1 and D3 in
tools/accounting.py).

### 18. Missing override edges

A provision that replaces or displaces another provision's
amounts carried no edge. Instance: s. 122.71 (replaces the
s. 122.7(2) and (3) amounts where a provincial agreement is in
force) and s. 122.72(5) (displaces eligibility under
s. 122.72(1)), both with empty override lists in the draft.
Check: Layer 1 replacement and displacement accounting (T2 and
T3 in tools/accounting.py).

### 19. A surplus definition link

The mirror of pattern 17: a link to a definition the rule does
not use. Instance: the stage 1 re-read found the s. 122.7(3)(c)
rule's link to the eligible-dependant definition unused (that
branch turns on the spouse's disability deduction, not on a
dependant) and removed it. Check: no mechanical form. The
accounting tool flags missing links, not surplus ones; on the
fixed rules it flags the (3)(c) rule's missing eligible-dependant
link as a false positive, which is this limit seen from the
other side: inside one shared provision text, a machine cannot
attribute a mention to the branch that uses it. The re-reading
is the check.

### 20. A flipped comparator in a typed formula

A cap encoded with the wrong direction: the formula takes the
greater of the cap and the computed amount where the text
takes the lesser, so the benefit grows past its ceiling
instead of stopping at it. Instance: seeded, not live. In the
2026-12-09 seeded-defect run (tests/seeded/), the s. 122.7(2)
single rule's 1,395 cap was encoded with `greater` in place of
`lesser`, in both the rule data and the Lean slice copy.
Check: comparator accounting (tools/comparators.py), which
reads the comparator phrase attached to each amount in the
official text, English and French, and compares it with the
formula; and the generated boundary suite (13 of its theorems
fail on the seeded copy). Number accounting does not catch
this class: every number is present and correct, only the
direction is wrong.

### 21. A threshold corrupted inside the formula only

The formula's literal threshold diverges from the text while
the rule's amounts list still carries the correct number, so
text-to-encoding number checks pass over a wrong computation.
Two seeded instances, 2026-12-09, both on the s. 122.7(2)
single rule: an off-by-one shift (the phase-out threshold
22,944 encoded as 22,945 in the formula), and a units slip
(the phase-in threshold 3,000 encoded as 300,000, a factor of
100). Check: comparator accounting, which reads the formula's
own literals against the text's amounts, catches both; the
generated boundary suite catches both (1 and 4 failing
theorems). Number accounting misses both, for two distinct
reasons worth remembering: it checks the text against the
amounts list, not against the formula's literals, and its
reverse check groups rules by shared provision text, so a
sibling rule carrying the correct number masks the corrupted
one. A number check that never reads the formula is not a
check of the computation.
