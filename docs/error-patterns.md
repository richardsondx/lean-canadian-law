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

### 22. Algebraic formulas missing the general statutory nil floor (ITA s. 257)

An algebraic formula lacking an express `"positive or negative"`
(`"positif ou négatif"`) carve-out was encoded with unfloored
`Expr.sub` instead of `Expr.excess`, omitting the general nil
floor imposed by Income Tax Act s. 257 (and comparable general
statutory floor provisions such as Excise Tax Act s. 125).
Unlike Pattern 16, these provisions write `"the amount determined
by the formula ..."` without `"the amount, if any"` in the local
subsection, so Layer 1 floor accounting (`T4` in
`tools/accounting.py`) and checks that look only for local
floor phrases miss them. Instance: eight formula rules in
`ita-registered-plans` (`ITA-146-8.92`, `ITA-146.3-6.3`,
`ITA-146.2-9-C`, `ITA-146.6-5`, `ITA-146.6-12`, `ITA-204.2-1.2`,
`ITA-207.01-1-EFA-A` outer and inner `D(ii)`, and
`ITA-207.01-1-TPIB`; finding #223), where `ITA-207.01-1-EFA-A`
evaluated to `-8,000` at all-zero inputs in
`tests/boundary/BoundaryRegisteredPlans.lean`; ten algebraic-formula
rules in `ita-non-refundable-credits` (Finding #340, fixed in PR #341
with Lean 4 counterexample proofs) and twelve `ss. 122.5(3.001)-(3.004)`
rules in `ita-gst-credit` (Finding #342, fixed in PR #343). Check: audit all
`Expr.sub` nodes in typed formulas against the Act's general nil
floor section and verify at zero/small inputs in the boundary
suite (`tools/boundary.py`).
### 23. A statement narrows a statutory condition beyond the enacted text

A rule's `statement` paraphrases a statutory condition by
substituting a narrower qualifying phrase than both the rule's
own `conditions` list and the official English and French texts,
silently excluding real cases that satisfy the provision.
Instance: Income Tax Act s. 146(8.1)(a)(ii) (`ITA-146-8.1` in
`ita-registered-plans`, Finding #274, fixed in PR #287), where
`statement` restricted estate property-rights orders or
agreements to `"on marriage or common-law partnership breakdown"`
while `conditions[1]` and the statute cover rights `"in respect
of property as a result of marriage or common-law partnership"` /
`"relatif aux droits d’un époux ou conjoint de fait relativement
aux biens découlant du mariage ou de l’union de fait"` (for
example, surviving-spouse property elections on death without
breakdown). Check: no complete mechanical form. Trigger and
comparator accounting pass because the rule's edges, links, and
`conditions` already match the statute; only a second reading
comparing `statement` against both `conditions` and the bilingual
enacted text catches the paraphrase narrowing.
## Rules layer patterns (from bilingual judging and the finding protocol)

### 24. Silent single-language encoding of a disjoint bilingual divergence

A rule follows only one official language version where the English and
French statutory texts designate irreconcilable, disjoint categories
with no shared meaning under *R. v. Daoust*, without recording the
conflict or the contextual basis for provisionally encoding one text.
Instance: `ITA-207.01-8` (`s. 207.01(8)(c)`) and `ITA-207.01-12`
(`s. 207.01(12)(d)`) in `ita-registered-plans` (Finding #275,
`fix-ita-207-01-bilingual`), where the English Income Tax Act
(`I-3.3.xml`, `lims:pit-date 2026-06-18`) names `"a RRIF or RRSP"` and
the official French text names `"un REEE ou un REEI"` (RESP or RDSP —
disjoint registered plan types), while both rules initially carried
only `"RRIF or RRSP"` with zero mention of the French text. Check:
Step 7 of `docs/lawyer-agent.md` (*R. v. Daoust* bilingual pass)
comparing English and French plan types, actors, cross-references,
dates, and comparators/directions, paired with targeted XML
cross-checks; any irreconcilable divergence must be flagged for
adjudication and explicitly recorded in `statement` and the affected
`conditions` with the Step 2 statutory context (here, `s. 207.05(4)`
agrees across both EN `"RRIF or RRSP"` and FR `"FERR ou un REER"`).
### 25. An adjacent subsection mis-cited in a prose cross-reference

A rule's `statement` (or named-gap parenthetical) cites an
adjacent subsection rather than the subsection that actually
enacts the referenced rule, typically when consecutive
subsections govern the same mechanism and the cited neighbour is
left unencoded. Instance: Employment Insurance Act `s. 23.1(8)`
(`EIA-23.1-8` in `ei-special-benefits`, Finding #271, PR #283):
the statement parenthetically cited `s. 23.1(8.1)` for dividing
weeks per prescribed rules when claimants cannot agree, when
`s. 23.1(8.1)` ("Maximum number of weeks that can be divided" /
"Nombre maximal de semaines pouvant être partagées") only states
the 26-week combined ceiling across `s. 23.1` and `s. 152.06`,
and `s. 23.1(9)` ("Failure to agree" / "Absence d’entente") is
the actual failure-to-agree division rule; and Canada Pension Plan
`s. 2(1)` (`CPP-2-PENSIONABLEEMP` in `cpp-contributions`, Finding #311,
fixed in PR #312), which cited `"section 6"` instead of `"subsection 6(1)"`
for the definition of pensionable employment. Check: no mechanical
form. Layer 0–2 checks verify verbatim `quote` and
`overrides.words` substrings and encoded `overrides.target`
resolution, not parenthetical subsection citations inside prose
`statement` or `conditions` strings; the second reading must
verify every cited unencoded subsection number against both
official English and French statutory texts.
### 26. Statutory deductibility recast as actual claiming

A statement or typed formula variable replaces the statute's
legal eligibility test ("deductible" / "not deductible") with an
actual-claim test ("unclaimed" / "prior deductions"). Under tax
provisions that reduce future relief by amounts that were
*deductible* in earlier years—whether or not the taxpayer actually
claimed them—substituting "unclaimed" or "prior deducted" overstates
what remains available when an earlier deduction went unclaimed, and
a parenthetical gloss in the statement cannot cure misleading input
names in the formula AST. Instance: Income Tax Act s. 91(4)
(`ITA-91-4`, Finding #272), whose statement originally recast
`"not deductible under this subsection in any previous year"`
(`"qui n’était pas déductible ... au cours d’une année antérieure"`)
and `"deductible under this subsection in any of the 5 immediately
preceding taxation years"` (`"montants ... qui sont déductibles"`)
as `"unclaimed foreign accrual tax"` and `"prior s. 91(4)
deductions"`, and whose typed formula retained `unclaimedFat` and
`priorDeducted` until renamed on Gate 4 follow-up. Check: no
mechanical form. Formula checks read operators and literals rather
than variable names, and a prose gloss can mask the mismatch; the
second reading checks formula variable names, conditions, and
statements directly against both English and French texts.
### 27. A statutory exclusion dropped from a parallel branch

A parenthetical exclusion repeated across parallel branches of a
definition or multi-limb rule is preserved in the first branch and
dropped from a later parallel branch, silently widening the second
branch beyond both official texts. Instance: Income Tax Act
s. 146(1) `"earned income"` (`ITA-146-1-EI`, Finding #273, fixed in
PR #286). Inclusion `(a)` (resident employment/business/property
income) retained `"(other than an amount described in paragraph
12(1)(z))"` (`"sauf un montant visé à l’alinéa 12(1)z)"`), while
Inclusion `(c)` (non-resident Canadian employment/business income)
dropped the same `paragraph 12(1)(z)` carve-out, exposing amateur
athlete trust payments already included under Inclusion `(b.2)` to
double counting. Check: no complete mechanical form; section-level
accounting passes because the excluded citation already appears in
the earlier branch. Second-reading checks compare every parallel
branch (resident vs. non-resident, spouse vs. dependant, earlier vs.
later paragraph) individually against both official texts for
repeated parenthetical carve-outs (`"other than..."` / `"sauf..."`).

### 28. A shared subsection chapeau omitted from a nested power

A rule encoding a power in a paragraph inherits the parent subsection's
trigger and duration, but the power record omits one or both limits,
even though sibling paragraph rules carry them. Instance: Bankruptcy
and Insolvency Act s. 176(1), `BIA-176-1-b-X` (Finding #515, draft
fix PR #523): the examination power followed an order granted on terms
or conditions or on the bankrupt consenting to judgment, and operated
until those terms, conditions, or judgment were satisfied. The power's
record had only "The bankrupt is subject to a conditional order of
discharge"; sibling rules `BIA-176-1-a` and `BIA-176-1-b` carried both
the trigger and satisfaction limit. Check: no complete mechanical
form. For every rule nested in a subsection with a shared chapeau,
compare its conditions to the chapeau in English and French, and to
sibling records, including powers encoded from the same subsection.
### 29. Floor-check phrase mismatch silently passes unfloored subtractions in comparator accounting

A mechanical floor check (`C3` in `tools/comparators.py`) tested
unfloored `sub` formulas only against two narrow exact strings
(`"amount, if any, determined by the formula"` and `"somme positive
obtenue par la formule"`), omitted common statutory nil-floor phrasings
— including `"amount, if any, by which"` and `"excédent"` (which the
pre-fix `excess` branch already checked via a separate one-off regex) as
well as `"amount by which ... exceeds"`, `"exceeds ... the/that excess"`,
`"amount, if any, remaining when"`, `"somme positive"`, and `"somme qui
reste/resterait"` — and ignored general statutory nil-floor rules for
algebraic formulas lacking an express `"positive or negative"`
(`"positif ou négatif"`) opt-out (Income Tax Act s. 257 and Excise Tax
Act Part IX s. 125). In French definitions subsections, `packet_element_fr`
also fell back to the whole `<Subsection>`, allowing a sibling
definition's `"positif ou négatif"` to mask an unfloored `sub` rule.
Consequently, unfloored `sub` encodings silently passed `C3` while valid
`excess` rules using omitted statutory phrasings drew false-positive `C3`
flags. Instance: nine sampled Income Tax Act s. 122.5 GST/HST credit
rules (of 12 across ss. `122.5(3.001)`–`(3.004)`) when unfloored under
s. 257 (Finding #224 Gate 3 confirmation, `fix-gh-224-c3-formula-floors`),
`ITA-123.4-1A` and `ITA-123.4-1B` (`"the amount by which ... exceeds"` /
`"l’excédent de ... sur"`), `ITA-146-1-RDL` (FR `146(1)` sibling
definition bleed), and `ITA-146-7` / `ITA-146-8.92` / `RF-228-2.3D-i` /
`ITC-202-1` (`excess` false positives). Check: `tools/comparators.py`
check `C3` uses symmetric bilingual floor patterns (`EN_FLOOR`,
`FR_FLOOR`), `<Definition>` isolation in `packet_element_fr` via
`<DefinedTermEn>`, XML-backed general nil-floor section detection
(`general_floor_sections`) gated against express signed-amount opt-outs
(`EN_SIGNED`, `FR_SIGNED`) evaluated on provision text outside
`<FormulaGroup>` subtrees (`outer_formula_text`, so inner-component
floor or signed phrases cannot mask the outer formula, flagging both
unfloored `sub` on floored provisions and floored `excess` on expressly
signed provisions such as `DIV-89-1-GRIP` while preserving controls such
as `DIV-89-8`), and structural subtrahend-cap preservation
(`is_bounded_sub`, preserving controls such as `ITA-41-2`), verified by
`tests/test_comparators_c3.py`.

### 30. Conditional non-definition rules leaving `conditions` empty

A conditional non-definition rule (`applicationGate`, `duty`,
`exemption`, `permission`, `power`, or `prohibition`) carries
`conditions = []` despite explicit statutory triggers (`"if"`,
`"where"`, `"unless"`, `"lorsque"`, `"si"`), deadlines, internal
carve-outs (`"other than..."` / `"sauf..."`), or extent limits (`"to the
extent that..."` / `"dans la mesure où..."`) in the enacted text,
leaving `conditions` silent while summarizing or compressing those
prerequisites only inside `statement`. Because `quote` and
`overrides.words` match verbatim substrings of the statutory text and
prose rules carry no typed formulas, Layer 0 quote/override checks,
Layer 1 accounting (`tools/accounting.py`, `tools/comparators.py`), and
`edgeExists` combination theorems pass with zero flags. Instance:
Income Tax Act `ss. 82`–`187` in `ita-dividends-integration` (Finding
`#479`, Fix `fix-ita-dividends-integration-empty-conditions`), where
`63` of `64` non-definition rules with `conditions = []` (excluding
unconditional `DIV-187-3`, `s. 187(3)`) carried statutory conditions in
EN `I-3.3.xml` and FR `I-3.3.xml` (`lims:pit-date="2026-06-18"`), such as
`DIV-184-5` (`s. 184(5)`, `"If each person..."` and 30-month validity
limit), `DIV-129-2` (`s. 129(2)`, `"where the corporation is liable or
about to become liable..."`), and `DIV-112-5.5` (`s. 112(5.5)`,
post-October 1994 taxation year and MTM/s. 112(5.2) branches). Check: no
complete mechanical form without bilingual inspection (an unconditional
rule like `s. 187(3)` legitimately has `conditions = []`);
second-reading and lifted-coverage checks (`all_conditional_rules_lifted`)
must verify every non-definition rule with `conditions = []` against
both English and French XML so every trigger, temporal bound,
carve-out, and extent limit appears in `conditions` (and typed
`Cond` predicates where lifted).

### 31. Statutory prerequisites omitted from structured application-gate conditions

An `applicationGate` rule's `conditions` list is empty or incomplete even
though the enacted provision makes the rule's operation depend on a trigger
and/or mandatory prerequisites. Accurate prose in `statement`, `quote`, or an
override note does not supply those structured conditions. Instance: Income
Tax Act s. 89(13) (`DIV-89-13`, Finding #722), where `conditions` was `[]`
despite the prior s. 89(12) revocation trigger, Ministerial written consent,
and compliance with Ministerial conditions in paragraphs (a) and (b). Check:
no complete mechanical form. For every `applicationGate`, the second reading
compares `conditions` individually against the operative trigger and each
conjunctive or disjunctive prerequisite in both official English and French
texts; do not infer structured conditions from prose fields.

### 32. Attached statutory conditions omitted from the structured conditions field

A rule's prose statement may describe a provision's trigger or limits
while its structured `conditions` field remains empty, losing the
conditions from the field whose contract is to record conditions the
provision attaches. Instance: Income Tax Act s. 82(1.1)
(`DIV-82-1.1`, Finding #717), where the statement described a taxable
dividend received as part of a dividend rental arrangement and a share
acquired before receipt and after April 1989, but `conditions` was
`[]`. The statutory trigger and acquisition bounds were therefore not
present in the structured field. Check: no complete mechanical form;
the second reading compares each rule's attached statutory triggers,
time limits, and carve-outs against its structured `conditions` field
in the official English and French texts, even when the statement or
an override also describes some of them.

### 33. A time-indexed proportional deeming flattened into an aggregate statement

A rule paraphrases a statutory look-through or attribution deeming as a
general proportional relationship, dropping the time at which the deemed
ownership is measured, the statutory quantity being apportioned, or the
period that supplies the proportion's numerator and denominator. Instance:
Income Tax Act s. 186(6) (`DIV-186-6`, Finding #691, draft fix PR #695):
paragraph (b) deems each partnership member to own at any time a proportion
of the number of shares held by the partnership at that time, calculated
using the member's share of dividends received in the partnership's fiscal
period that includes that time over the total of those dividends. The
pre-fix statement reduced this to owning shares held by the partnership in
proportion to dividend share “in that fiscal period,” losing the time anchor,
share-count object, and the independently anchored measurement period; its
empty `conditions` field also carried none of these limits. Pattern 32 covers
missing structured conditions when the prose may describe the statutory
limits; it does not cover a statement that itself flattens a time-indexed
ratio. Check: no complete mechanical form. For each multi-clause deeming or
look-through provision, compare every actor, point-in-time property test,
quantity being apportioned, and numerator/denominator period in the rule's
statement and conditions against both official language texts. In particular,
verify that phrases such as “at any time,” “at that time,” and “the period
that includes that time” retain the same temporal anchor throughout the
calculation.

### 34. A numeric eligibility threshold omitted from a typed rule's amounts

A typed rule preserves the calculation operator but omits a numeric
threshold that limits when the calculation applies, so the recorded rule
can be applied without the statutory eligibility floor. Instance: Income
Tax Act s. 125(5)(a) (`ITA-125-5A`, Finding #493): the formula correctly
uses `lesser(blFirst, blPart)`, but `amounts` was empty despite the
statutory requirement that association occur in “2 or more” taxation
years. Pattern 32 covers missing structured applicability conditions;
this pattern tracks the distinct numeric threshold missing from
`amounts` while the typed arithmetic itself is intact. Check: no complete
mechanical form. In a typed rule, the second reading checks numeric
eligibility thresholds in the official text against `amounts` even when
the same number is absent from the formula operands and the comparator
matches.
### 35. A closing carve-out omitted inside a "read-as" replacement provision

A provision that directs another provision to be "read as" or replaced
for a special case (`"shall be read as"` / `"est remplacé par ce qui
suit"`) has its chapeau and replacement lead-in captured by `quote` and
`overrides`, while a closing exception (`"except to the extent that..."`
/ `"sauf dans la mesure où..."`) inside the substituted text is omitted
from both `statement` and `conditions`, turning a conditional offset into
an unconditional reduction. Instance: Income Tax Act `s. 111(2)(b)`
(`ITA-111-2` in `ita-losses`, Finding #564, fixed in PR #571), where
read-as subparagraph `111(1.1)(b)(iii)` offsets prior `ss. 110.6`,
`110.61`, or `110.62` deductions `"except to the extent that, where the
particular year is the year in which the taxpayer died,"` the
immediately preceding year's subparagraph `(i)` amount exceeded its
subparagraph `(ii)` amount (`"sauf dans la mesure où, l’année donnée
étant l’année du décès du contribuable..."`), preventing the same
exemption from reducing deductions in both years; `ITA-111-2` omitted
the carve-out completely. Check: `tools/accounting.py` records zero
findings when the rule already carries `exception` override edges for
the read-as lead-in (`"shall be read as follows:"`), and `quote` checks
only the anchored chapeau; second-reading checks must read every nested
subparagraph inside `"read-as"` / `"remplacé par"` blocks end-to-end
against both English and French XML for closing `"except to the extent"`
(`"sauf dans la mesure où"`) carve-outs.

### 36. A statutory qualifier or date cutoff attached to the wrong antecedent

A rule preserves the statutory words or date threshold but attaches them
to the wrong noun phrase or event in the sentence, silently changing who
or what the cutoff restricts. Instances: Canada Pension Plan `s. 56(5)`
(`CPP-56-5` in `cpp-disability`, Finding #299, fixed in PR #300), which
attached the `"after December 1977"` (`"postérieur à décembre 1977"`)
cutoff to the child-rearing month rather than the month for which the
benefit is payable; and Bankruptcy and Insolvency Act `s. 75` (`BIA-75`
in `bia-property-exemptions`, Finding #328, fixed in PR #330), which
stated `"before the instrument"` instead of `"prior to the registration
of the instrument"` (`"avant l’enregistrement de l’instrument"`). Check:
no mechanical form; the words appear in the rule, so substring and
comparator checks pass. Second-reading checks must trace each temporal
or qualifying modifier back to its grammatical antecedent in both
English and French XML.

### 37. A statutory scope, temporal, or ongoing-status qualifier dropped, misstated, or broadened in prose

A rule simplifies or paraphrases statutory prose by omitting an
ongoing-status verb, a tense pair, a boundary date, a tie-breaker
(`"whichever is earlier"`), or an enumerated-list boundary, by
misstating the referenced weighting or exception content, or by
injecting an ungrounded term, silently altering the rule's reach.
Instances: `CPP-46-2` (Finding #295, PR #296: misstated s. 46(2)
weighting as pre-/post-division contributory months instead of
disability-excluded months and s. 49 contributory months), `CPP-65-1`
(Finding #297, PR #298: misdescribed ss. 65(2)–(3) provincial/municipal
assistance and approved disability-program repayment exceptions as
tax/overpayment recovery), `CPP-4.1E` (Finding #309, PR #310: narrowed
Act-wide `"under this Act"`), `CPP-13-1B` (Finding #307, PR #308: added
ungrounded `"or dying"`), `CPP-17B`/`17.1B`/`19B` (Finding #357, PR
#358: dropped `"whichever is earlier"` and paragraph `13(1)(c)`
citation), `CPP-6-2` (Finding #359, PR #360: compressed `"no cash
remuneration is paid"`), `BIA-69.3-2-b` (Finding #313, PR #314: dropped
ongoing `"is in arrears"` / `"continues to be in default"`), `BIA-81.6-1`
(Finding #315, PR #316: compressed `"participated or participates"` to
present tense), `BIA-84.1-3` (Finding #317, PR #326: dropped `"on or
after the date of the bankruptcy"`), `BIA-95-2` (Finding #361, PR #362:
broadened five enumerated acts to include provision of services), and
`ITA-207.01-1-ADV` (Finding #301, PR #302: omitted `"(determined without
reference to paragraph 82(1)(b))"`). Check: no complete mechanical form;
second-reading and cross-family bilingual checks compare every temporal
phrase, verb tense pair, tie-breaker, cross-referenced mechanism, and
enumerated list item word-for-word against both English and French XML.

### 38. Silent single-language encoding of a scope, direction, or date bilingual divergence

Distinct from Pattern 24 (disjoint categories with no shared meaning),
the English and French texts share a common core but diverge on scope
(e.g., `"spouse"` vs `"époux ou conjoint de fait"`), direction or
comparator (e.g., `"to"` vs `"from"` or opposite distance endpoints),
or an explicit date cutoff present in only one language, yet the rule
silently encodes one language without flagging the divergence.
Instances: `ITA-54.1-2` (Finding #305, PR #306: EN/FR 40-kilometre
distance comparison), `ITA-146.6-12` (Finding #303, PR #304: EN/FR
trigger and `"rentier"` divergence), `ITA-146-5.21` (Finding #348, PR
#349: FR `"après le 8 octobre 1986"` cutoff absent from EN),
`ITA-146.1-7.2-EA` (Finding #350, PR #351: opposite-direction
substituted-RESP rule), `ITA-146-1-RI` (Finding #353, PR #354: EN
`"spouse"` vs FR `"époux ou conjoint de fait"`), and `ITA-146.3-5.4-A`/
`-B` (Finding #355, PR #356: EN `"spouse"` vs FR `"époux ou conjoint de
fait"`). Check: Step 7 of `docs/lawyer-agent.md` specifies the bilingual
comparison and escalation pass against both EN and FR XML. As illustrated
by these fixes, keep editorial *R. v. Daoust* divergence notes in
`statement` while keeping `conditions` focused on statutory prerequisites
(noting that a substantive statutory prerequisite uncovered during the
bilingual pass can still belong in `conditions`). Before flagging a
cross-reference paragraph-letter mismatch (`EN (e)` vs `FR c)`), inspect
the target provision itself in both languages to verify whether French
folded earlier paragraphs into the chapeau rather than citing a
different rule (cf. closed Finding #346).
