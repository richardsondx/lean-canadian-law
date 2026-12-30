# cc-arson-false-alarms: cross-family judging, Anthropic Claude Fable 5.2, 2026-12-28

An independent run over all 21 rules of the block, eight fields each, with every rule read against both the English and the French text. It judges only. No rule, generated file or earlier run's file is changed.

## Run

| | |
|---|---|
| Block | cc-arson-false-alarms (Arson and false fire alarms, Criminal Code ss. 433 to 437) |
| Layer | cross-family-judge, with clearsJudgementQueue false |
| Why that layer | The block's registry entry on main records the drafter's family in verifications[0].who: 'OpenAI Codex GPT-6 family, same family as drafter'. This run's family is Anthropic Claude. clearsJudgementQueue is set false because the run leaves 11 wrong fields, one contestable field and one escalation. |
| Model family and version | Anthropic Claude Fable 5.2 (claude-fable-5-2), run in Claude Code |
| Same family as the drafter? | No. The registry names the drafter's family as OpenAI Codex GPT-6. |
| Date | 2026-12-28 |
| Source | Justice Canada laws-lois-xml commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code EN `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, FR `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679` (SHA-256 of the files as stored in git); lims:pit-date 2026-07-18, lims:current-date 2026-07-21 |
| Statement hash | stmt-671411fd (claim issue 1471) and child hash stmt-025a0ec2, both as the block's registry notes record them |
| Repository commit | `cf2b4ce251fa9190bb8df7034e15755ec8bf11ff` |
| Raw verdicts | `verifications/cc-arson-false-alarms/anthropic-claude-fable-5-2-2026-12-28.json` |
| Packet | `verifications/cc-arson-false-alarms/anthropic-claude-fable-5-2-2026-12-28-packet.json` |

## Result

168 fields: 156 ok, 11 wrong, 0 missing, 1 contestable. 12 of the 21 rules have a non-ok field.

Every non-ok verdict is anchored to quoted text. All 146 anchors in the verdict file were checked by script to be verbatim in the official English or French text of the packet.

| Rule | Field | Verdict | Finding |
|---|---|---|---|
| CC-433 | actor | wrong | The statute places the liability on the person who commits the offence, not on a sentencing court; error pattern 48. |
| CC-434-PENALTY | actor | wrong | The person liable is the offender, not a sentencing court; error pattern 48. |
| CC-434.1-PENALTY | actor | wrong | The person liable is the offender, not a sentencing court; error pattern 48. |
| CC-435-1-a | actor | wrong | The person liable is the offender, not a sentencing court; error pattern 48. |
| CC-435-1-b | actor | wrong | The person made guilty and punishable is the offender, not a sentencing court; error pattern 48. |
| CC-436-1 | statement | contestable | The statement records two French differences ('responsable', 'contribue à provoquer') but not a third in the same sentence: English 'prevent or control the spread of fires' against French 'prévoir ou limiter la propagation des incendies'. One reading: 'prévoir' (to foresee or provide for) sets a different standard from 'prevent', so error pattern 65 requires the difference to be recorded, as the other two are. The other: it is a drafting variant with the same standard of care, as subsection (2) speaks of 'la prévention' in both languages, and nothing needs recording. |
| CC-436-1-a | actor | wrong | The person liable is the offender, not a sentencing court; error pattern 48. |
| CC-436-1-b | actor | wrong | The person made guilty and punishable is the offender, not a sentencing court; error pattern 48. |
| CC-436.1-a | actor | wrong | The person liable is the offender, not a sentencing court; error pattern 48. |
| CC-436.1-b | actor | wrong | The person made guilty and punishable is the offender, not a sentencing court; error pattern 48. |
| CC-437-a | actor | wrong | The person liable is the offender, not a sentencing court; error pattern 48. |
| CC-437-b | actor | wrong | The person made guilty and punishable is the offender, not a sentencing court; error pattern 48. |

## Where the two sittings differed

| Rule | Field | Sitting b1 | Sitting b2 | Consolidated | Basis |
|---|---|---|---|---|---|
| CC-434-PENALTY | amounts | ok | missing | ok | Sitting b2 marked the empty amounts list missing. docs/rule-shape.md says amounts a prose rule uses still live in conditions or the statement as text, and the statement carries the term with the right value and comparator, so the field is ok. The uneven practice across blocks is recorded as a block note. |
| CC-434.1-PENALTY | amounts | ok | missing | ok | Sitting b2 marked the empty amounts list missing. docs/rule-shape.md says amounts a prose rule uses still live in conditions or the statement as text, and the statement carries the term with the right value and comparator, so the field is ok. The uneven practice across blocks is recorded as a block note. |
| CC-435-1-a | amounts | ok | missing | ok | Sitting b2 marked the empty amounts list missing. docs/rule-shape.md says amounts a prose rule uses still live in conditions or the statement as text, and the statement carries the term with the right value and comparator, so the field is ok. The uneven practice across blocks is recorded as a block note. |
| CC-436-1 | statement | ok | missing | contestable | Sitting b1: ok (noted in its bilingual pass only). Sitting b2: missing. Consolidated as contestable so both readings are on the record. |
| CC-436-1-a | amounts | ok | missing | ok | Sitting b2 marked the empty amounts list missing. docs/rule-shape.md says amounts a prose rule uses still live in conditions or the statement as text, and the statement carries the term with the right value and comparator, so the field is ok. The uneven practice across blocks is recorded as a block note. |
| CC-436.1 | bilingual | diverge-escalate | diverge-shared-meaning | diverge-escalate | Both sittings found the same difference ('an offence' against 'un acte criminel'). b1 escalated it because whether a hybrid target offence is covered turns on law outside the packet; b2 treated the rule's own reservation as enough. Kept as escalated: a difference that can change the outcome is escalated with both readings. |
| CC-436.1-a | amounts | ok | missing | ok | Sitting b2 marked the empty amounts list missing. docs/rule-shape.md says amounts a prose rule uses still live in conditions or the statement as text, and the statement carries the term with the right value and comparator, so the field is ok. The uneven practice across blocks is recorded as a block note. |
| CC-437-a | amounts | ok | missing | ok | Sitting b2 marked the empty amounts list missing. docs/rule-shape.md says amounts a prose rule uses still live in conditions or the statement as text, and the statement carries the term with the right value and comparator, so the field is ok. The uneven practice across blocks is recorded as a block note. |

## Block notes

- **How the run was made.** Two sittings, each a fresh context of the same model (Claude Fable 5.2), each judging all 21 rules independently from the sitting brief, docs/lawyer-agent.md, docs/rule-shape.md, docs/error-patterns.md and the packet, without opening earlier runs. A consolidating pass by the same model took sitting b1 as the base and ruled on each of the 8 points where sitting b2 differed; every ruling is recorded under sittingDifferences. The consolidating context had read the block's registry record (layer, who, scope) but not its findings, and had not read pull requests 1683 or 2157, before the verdicts were hashed.
- **Amounts kept in the statement.** All 21 rules have an empty amounts list. The six numeric imprisonment terms (14, 14, 10, 5, 5 and 2 years) are in the statements with the right value and comparator. docs/rule-shape.md permits that for prose rules, so the fields are ok; but the sibling block cc-assaults records such terms in amounts (11 of its 12 penalty rules), so practice across blocks is uneven.
- **Limits.** Each sitting read the headings of the whole error-pattern library and, in full, the patterns bearing on its rules. The quote field is outside the eight fields and was checked mechanically only. The packet printed two theorems of CC-436-1 under CC-436.1 (the two ids map to the same Lean name pattern); both sittings noticed and neither relied on them.
- **Statement hash.** The registry notes record stmt-671411fd (from claim issue 1471, the published parent) and a separately computed child hash stmt-025a0ec2.

## Bilingual pass

17 rules agree, 3 differ in wording with a shared meaning, 1 differs and is escalated.

| Rule | Result | Note |
|---|---|---|
| CC-434.1-OFFENCE | diverge-shared-meaning | English uses one verb, seriously threatens, for health, safety and property; French splits it into a grave threat to health or safety and a serious risk to the property of another. The shared meaning is a serious danger to any of the three interests of another person, and the record notes the difference accurately. |
| CC-436-1 | diverge-shared-meaning | French says 'responsable' for one who controls and 'contribue à provoquer' for is a cause, both noted by the record; it also says 'prévoir' (foresee) where English says prevent the spread of fires, which the record does not note. The shared meaning is an owner or person in charge whose marked departure from prudent fire-safety conduct is a contributing cause. |
| CC-436-2 | diverge-shared-meaning | French adds laws on limiting the consequences of explosions, which English does not name; the shared, narrower meaning is a law on the prevention or control of fires or explosions for the property, and the record notes the difference and reserves the mitigation-only case. |
| CC-436.1 | diverge-escalate | English reaches the purpose of committing any offence under sections 433 to 436; French reaches only an 'acte criminel' (indictable offence) under those sections. Two of the target sections create offences that may also be prosecuted summarily, so the difference could matter; the record notes it and reserves the case. |

## Escalations

1. **CC-436.1.** Does section 436.1 cover possession for the purpose of committing a section 435 or 436 offence, which may be prosecuted either by indictment or on summary conviction?
   - Reading A: English: any offence under the named sections is enough, whatever the mode of prosecution: 'for the purpose of committing an offence under any of sections 433 to 436'.
   - Reading B: French: only an indictable offence under those sections is a qualifying target: 'dans l’intention de commettre un acte criminel visé aux articles 433 à 436'; whether an offence that may also be 'une infraction punissable sur déclaration de culpabilité par procédure sommaire' counts as an acte criminel before any election is not settled by the packet.
   - What turns on it: Whether a person who possesses incendiary material intending a section 435(1) or 436(1) offence is guilty under section 436.1; the packet does not contain the Interpretation Act rule on offences triable either way.

## Gap calls

- **CC-435-1-b.** The general summary conviction penalty provision the statement refers to (maximum fine and term on summary conviction) Where it lives: Another section of the Criminal Code, not printed in the packet. Limits: statement, amounts.
- **CC-436-1-b.** The general summary conviction penalty provision the statement refers to (maximum fine and term on summary conviction) Where it lives: Another section of the Criminal Code, not printed in the packet. Limits: statement, amounts.
- **CC-436.1.** The official text of the section 2 definition of explosive substance; no encoded definition rule exists in the blocks this block depends on Where it lives: Criminal Code s. 2 (the term is in the list of section 2 names but its text is not in the packet). Limits: statement, conditions, defLinks.
- **CC-436.1.** Paragraph 34(1)(a) of the Interpretation Act, which the statement cites for the classification of offences Where it lives: Interpretation Act, another Act not printed in the packet. Limits: statement.
- **CC-436.1-b.** The general summary conviction penalty provision the statement refers to (maximum fine and term on summary conviction) Where it lives: Another section of the Criminal Code, not printed in the packet. Limits: statement, amounts.
- **CC-437-b.** The general summary conviction penalty provision the statement refers to (maximum fine and term on summary conviction) Where it lives: Another section of the Criminal Code, not printed in the packet. Limits: statement, amounts.

## Applicability

The encoded text states the law from 2019-09-19, the latest amendment date on any section in scope, as far as the pinned consolidation shows. Later versions were not checked. No section in scope is a repeal placeholder, and the English and French section attributes agree for every section. S.C. 2019, c. 25 is not in the pinned source as enacted. Its commencement and transitional provisions could not be read, so no conclusion is offered on offences that straddle 2019-09-19.

| Section | In force from (record) | Last amended | Historical note |
|---|---|---|---|
| 433 | 2003-01-01 | 2003-01-01 | R.S., 1985, c. C-46, s. 433; 1990, c. 15, s. 1 |
| 434 | 2003-01-01 | 2003-01-01 | R.S., 1985, c. C-46, s. 434; 1990, c. 15, s. 1 |
| 434.1 | 2003-01-01 | 2003-01-01 | 1990, c. 15, s. 1 |
| 435 | 2003-01-01 | 2019-09-19 | R.S., 1985, c. C-46, s. 435; 1990, c. 15, s. 1; 2019, c. 25, s. 163 |
| 436 | 2003-01-01 | 2019-09-19 | R.S., 1985, c. C-46, s. 436; 1990, c. 15, s. 1; 2019, c. 25, s. 164 |
| 436.1 | 2019-09-19 | 2019-09-19 | 1990, c. 15, s. 1; 2019, c. 25, s. 165 |
| 437 | 2003-01-01 | 2003-01-01 | R.S., c. C-34, s. 393; 1972, c. 13, s. 31 |

2003-01-01 is the start of the LIMS record, not a commencement date.

## Mechanical layers

- **Block checker (python tools/rules_cc-arson-false-alarms.py):** pass, exit 0

  ```
  C-46 cc-arson-false-alarms: 21 rules {'penalty': 11, 'permission': 2, 'prohibition': 8}; 0 edges (0 resolved, 0 marked unencoded); 21 definition links; 34 prose conditions; 0 combinations; 17 golden theorems
  all quote, override-words and section checks pass
  ```
- **Golden check (python tools/check_golden.py --committed-only):** pass, exit 0

  ```
  GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)
  ```
- **Counts check (python tools/check_counts.py):** pass, exit 0

  ```
  COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)
  ```
- **Accounting (python tools/accounting.py):** exit 0

  ```
  accounting: 21 rules, 0 unaccounted items
  ```
- **Kernel check (lake env lean CaLaw/Rules/CcArsonFalseAlarms.lean, Lean 4.23.0):** exit 0, no output; 0 occurrences of sorry or native_decide
- **Full lake build CaLaw:** not run in this session; it last passed on this machine on 2026-12-26 (414 jobs, with a 64 MB thread stack for an unrelated file)
- **Anchor check on this run's verdicts:** 146 anchors, 0 not found in the official English or French text of the packet

## Against earlier runs

Compared only after this run's verdict set was written and hashed (2026-12-28T21:06:29Z); nothing was changed afterwards.

- Registry, 2026-12-17 (OpenAI Codex GPT-6, same family as drafter): 147 of 147 fields pass (seven fields per rule, no amounts or formula column). Files under verifications/cc-arson-false-alarms/ on main.
- Draft pull request 1683 (Google Gemini 4 Hydrogen High, 2026-12-18): not on main; read from the pull request description after the freeze.
- Pull request 2157 (Google Gemini 4 Neon, 2026-12-25): not on main; read from the pull request description after the freeze.

Agreements:

- Actor wrong on all 11 penalty rules: this run and the Hydrogen run (which cites the same defect under another pattern number).
- CC-436-1 statement contestable on 'prevent' against 'prévoir': this run and the Hydrogen run.
- Gap calls on s. 2 'explosive substance', the general summary conviction penalty and Interpretation Act s. 34(1)(a): this run and the Hydrogen run.
- Bilingual: this run finds four provisions differing (ss. 434.1, 436(1), 436(2), 436.1); the Hydrogen run raises the same four, and the Neon run also counts four without this run having read which.

| Rule | Field | This run | Earlier | Note |
|---|---|---|---|---|
| the 11 penalty rules | actor | wrong | Codex: pass. Neon: ok. | The statute places liability on 'Every person' / 'Every one'; the records name the sentencing court (error pattern 48). |
| CC-434-PENALTY, CC-434.1-PENALTY, CC-435-1-a, CC-436-1-a, CC-436.1-a, CC-437-a | amounts | ok | Neon: missing (6). | One of this run's two sittings also marked these missing. Ruled ok because docs/rule-shape.md lets a prose rule keep its amounts in the statement; the uneven practice is a block note. |
| CC-436.1 | defLinks | ok, with a gap call | Neon: contestable. Hydrogen: contestable (one of 3). | No rule in the block or its dependencies encodes the s. 2 definition of explosive substance, so there is nothing to link; recorded as a gap call. |
| six rules | conditions | ok | Hydrogen: contestable (6). | Not raised by either sitting of this run. The Hydrogen raw verdicts were not read field by field. |
| two further rules | defLinks | ok | Hydrogen: contestable. | Not raised by either sitting of this run. |
| CC-433-a, CC-434.1-OFFENCE, CC-436-2 | bilingual | agree or shared meaning | Hydrogen: escalated (5 escalations in all). | This run escalates s. 436.1 only; it records ss. 434.1 and 436(2) as differing with a shared meaning that the records already note. |

## Not checked

- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

The French version was checked for every rule and is therefore not on this list. Sections 428 and 429 and eight s. 2 definitions are outside the block but were in the packet and were read.

## Bottom line

The offences, their elements and the maximum terms hold against both languages. One defect repeats across the block: all 11 penalty rules name the sentencing court as actor where the statute places liability on the offender. One French difference in s. 436(1) ('prévoir' against 'prevent') is not recorded beside the two that are, and the 'offence' against 'acte criminel' difference in s. 436.1, which the rule already reserves, is escalated because it can decide whether possession aimed at a hybrid offence is covered.
