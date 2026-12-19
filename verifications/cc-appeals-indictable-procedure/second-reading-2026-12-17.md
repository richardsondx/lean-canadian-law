# cc-appeals-indictable-procedure: second reading, 17 Dec 2026

Same-family second reading. The drafter and every reader are Anthropic Claude (claude-opus-5-5, Claude Code). Each reader was a fresh agent given only the draft rules (the results JSON), the English and French text of Criminal Code ss. 679 to 685, docs/rule-shape.md and docs/error-patterns.md, which it worked through as a checklist. Source: Justice Canada laws-lois-xml commit 855cdfc65207a6906c414e09a77d7f93267c5356, eng/acts/C-46.xml and fra/lois/C-46.xml (lims:pit-date 2026-07-18, current-date 2026-07-21).

| Round | Scope | Fields | Wrong | Defensible |
| --- | --- | --- | --- | --- |
| 1 (reader A) | ss. 679, 680 and 682, 24 rules | 216 | 3 | 11 |
| 1 (reader B) | ss. 683 to 685, 28 rules | 252 | 3 | 6 |
| 2 | 6 revised rules, all fields | 54 | 4 | 5 |
| 3 | 3 revised rules, all fields | 27 | 2 | 2 |
| 4 | 2 revised rules, all fields | 18 | 0 | 1 |

## Wrong findings, all applied

| Round | Rule | Field | Correction |
| --- | --- | --- | --- |
| 1 | CC-679-7.1-JUDGE | kind, actor | A power of a judge of the court of appeal, not a definition of the Act (the French grants the powers outright). |
| 1 | CC-679-8 | overrides | subjectTo edge "This section applies" to s. 679 (error pattern 36). |
| 1 | CC-685-1-REFER | statement, conditions | Limited to an appeal against a conviction, as the French says ("un avis d'appel d'une condamnation"). |
| 1 | CC-683-3 | conditions | The process limit ("necessary to enforce the orders or sentences of the court") and the costs carve-out. |
| 2 | CC-685-1-REFER, CC-685-1-DISMISS | statement, conditions | The French-English difference recorded in the statement and the condition (error patterns 24 and 76). |
| 3 | CC-679-7.1-JUDGE | statement, conditions | The English-only "pending the new trial or new hearing" and "as the case may be" recorded; the rule encodes release or detention pending the new trial. The gate rule CC-679-7.1 was changed the same way. |

## Defensible findings taken up

- CC-679-7 carries a subjectTo edge "this section applies" to s. 679, beside its edge to s. 679(1)(a) and its deeming edge.
- CC-679-7.1-JUDGE carries exception edges to ss. 515 and 522; its trigger names the order for a new trial.
- CC-683-3 no longer carries an exception edge to its own provision; the costs bar is its own prohibition rule (CC-683-3-COSTS).
- The s. 683(2) rules are named CC-683-2-EXAMINE and CC-683-2-INQUIRY, so they do not look like paragraphs.

## Defensible findings not taken up

- CC-679-1-a, -b and -c tie "in accordance with this section" to the release test each gateway leads to (s. 679(3) or (4)).
- CC-679-10 keeps both judges in one rule, with a condition for each.
- CC-682-2 and CC-682-2-d are passive in both languages; their actor is inferred, and CC-682-2 carries an exception edge to its own subsection for the dispensing order (CC-682-2-DISPENSE).
- CC-683-4 stays a definition; CC-683-2.2 has one edge to the range ss. 714.1 to 714.8.
- CC-685-1-DISMISS cites s. 685(1) for "this section"; only s. 685(1) refers an appeal to the court of appeal (s. 685(2) refers to a single judge), and the French says "renvoyé devant la cour d'appel".
- The French of the s. 679(7.1) judge clause grants the powers ("dispose ... des pouvoirs conférés au juge de paix et au juge") rather than excepting them; the rule's kind (power) follows it, and the difference is noted on the rule's first edge.

## French version

Encoded on the shared meaning and recorded in the rules:
- s. 685(1): the French limits the referral to "un avis d'appel d'une condamnation"; both s. 685(1) rules carry the limit and say so.
- s. 679(7.1): the French has no "pending the new trial or new hearing" and reads "515 et 522"; both rules say so.

Other recorded differences, none changing a rule:
- s. 679(5): English "the accused", French "l'appelant".
- s. 680(3): the French says only that the decision may be enforced as if original; the English adds "shall have effect".
- s. 682(2)(d): French "exposés et plaidoiries" for "addresses".
- s. 683(6): English "any order it makes", French any order made under s. 683(5); the rule follows the English.
- s. 683(7): English "release order under (5.1)", French any order under (5.1); the rule follows the English.

## After the maintainer review (Steward, 17 Dec 2026)

Steward asked for two changes on PR #1380: split s. 683(3) into its two powers, each with only its own limits, keeping the costs prohibition distinct; and link the s. 673 definitions from cc-appeals-indictable-rights, naming the provider, with a reason for each remaining gap. Both were made, and fresh readers re-read the changed fields in both languages.

| Round | Scope | Fields | Wrong | Defensible |
| --- | --- | --- | --- | --- |
| 5 | the three s. 683(3) rules, all fields; the defLinks of every other rule | 77 | 1 | 6 |
| 6 | the three s. 683(3) rules, all fields; three revised defLinks fields | 30 | 0 | 4 |

The round 5 reader worked from the checklist items in its brief, because the brief did not list the error-patterns file. Round 6 read the file in full.

Wrong, applied: CC-683-5 linked "sentence" (CC-673-1D) only through the words "conditional sentence order". That compound term is not the defined term, and the French ("ordonnance de sursis") has no word for sentence. The link was removed.

Defensible, taken up: CC-683-3-PROCESS now links court of appeal (CC-673-1A), since "the court" in its quote is the court of appeal. CC-679-1-c and CC-682-2 link only the terms their own paragraphs use; their quotes run through other paragraphs.

Defensible, not taken up:
- CC-683-3-COSTS keeps actor "a court of appeal" and the words "under Part XXI", read from the context of s. 683.
- CC-683-3-COSTS has no edge to the civil-powers rule. Steward asked for the costs prohibition to stay distinct, and an edge with target "683(3)" would also resolve to the rule itself.

French, recorded here only: the French chapeau of s. 683(5) ("Lorsqu'un appel ou une demande d'autorisation d'appel ont été déposés") has no counterpart to "in the court of appeal". The French goes on to give the power to the court of appeal or one of its judges, so the cases covered are the same, and the rule is unchanged.

Definition links: 56 links on 41 rules. They go to the s. 673 definitions of court of appeal, indictment, registrar and sentence (cc-appeals-indictable-rights) and to the s. 2 definitions of prosecutor and provincial court judge (cc-appeals-supreme-court) and Attorney General and property (cc-foundations-general). The slice imports those modules and proves every link (def_links_resolve), and the tool checks each id against the landed results file.

Gaps, each with its reason:
- counsel, justice, offender and accused (s. 2 or ordinary words): the Code defines some of them, but no landed block encodes them, so there is nothing to link;
- the s. 515 release order, s. 522 and the provisions the block borrows: provisions, not definitions, recorded as override edges;
- interests of justice, public interest, frivolous or vexatious, sufficient merit, unnecessary hardship, substantial ground of appeal and sufficient means: no statutory definition, so their content is case law;
- rules of court: made by each court of appeal, outside the Code.

The verdict files of this directory hold every finding with its reason.
