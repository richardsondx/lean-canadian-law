# Cross-family verification: cc-forgery-documents

- **Block:** `cc-forgery-documents`, Criminal Code Part IX, ss. 366 to 378 (claim #1244)
- **Statement hash:** `stmt-6f9f8b01`, the hash in the block's registry entry
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. Three blind readers (A: 17 rules, ss. 366 to 368; B: 16 rules, ss. 368.1 to 375; C: 22 rules, ss. 376 to 378), each a fresh agent working from the packet, then adjudicated by the run agent. The operator's project notes, which load automatically, told the readers how earlier runs by this judge grade editorial sentences; they say nothing about this block's verdicts.
- **Drafter's family:** OpenAI Codex (GPT-6 Luna), recorded in the block's registry note on main ("drafting agent and reviewer of record; model family and version: OpenAI Codex (GPT-6 Luna)") and again in its 16 December `verifications` entry. Different family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (55 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

440 fields judged: **311 ok, 56 wrong, 60 missing, 13 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **CC-377-1-B, conditions and statement (wrong x2; patterns 67, 24, 35):** the condition "the entry is known to be false" covers the whole rule, but the text ties "that he knows is false" to the inserted entry only. Someone who "erases any material part from that register or copy" commits the offence with no false entry. The typed condition has this right, so it does not match the prose. The statement also drops "causes to be inserted" / "fait insérer".
- **CC-377-1-A, conditions (wrong; patterns 83, 87):** two tests are merged into one. A register must be "required or authorized by law to be kept in Canada"; a copy must be "required by law to be transmitted to a registrar or other officer". As recorded, a copy whose transmission is only authorized would count.
- **CC-378-A and CC-378-B, actor and conditions (wrong x4; patterns 24, 114):** both say "to issue" where the text says "to make or issue". Paragraph (a) then leaves out a person authorized only to make certified copies, and paragraph (b) catches one.
- **CC-368-1-A to CC-368-1-D, statement (wrong x4; pattern 24):** each speaks of dealing with "a forged document". The text turns on the state of mind, "knowing or believing that a document is forged" / "sachant ou croyant qu’un document est contrefait", so on its words a mistaken believer is covered too.
- **CC-376-2-B, statement (wrong; pattern 24):** "offering for sale" where the text says "exposes for sale" / "expose en vente". Displaying goods and offering them are different acts.
- **CC-376-1-C, statement (wrong; pattern 24):** leaves out a die for part of a stamp: "of a stamp or part of a stamp".
- **CC-376-3-MARK, statement (wrong; pattern 89):** leaves out that the body must be "established by a government mentioned in paragraph (a) or (b)".
- **CC-374-A and CC-374-B, conditions (missing x2; pattern 35):** the document must be made "in the name or on the account of another person". That is in the statement only, and the typed conditions do not test it.
- **CC-376-2-C and CC-376-2-D, conditions (missing x2; pattern 35):** the thing must be one "that is required by law to be marked, branded, sealed or wrapped", and for paragraph (c) "other than the thing to which the mark was originally affixed or was intended to be affixed".
- **CC-378-C, conditions (missing; pattern 35):** the declaration must be one "concerning any particular required for the purpose of making entries".
- **CC-366-5, conditions (missing; pattern 35):** the exemption works "by reason only" of the good-faith request / "du seul fait". That limit is in the statement only.
- **CC-368.2, overrides and statement (missing and wrong; patterns 53, 95):** the only edge goes to a worded target, "offences under ss. 366 to 368.1", though the seven offence rules in that range are encoded in this block. The statement also says the definition of public officer is not encoded; it is outside this slice, but CC-25.1-1-PO in cc-authority-peace-officers encodes it.

### Other defects

- **49 statements (wrong; pattern 95):** they end with "Prose conditions marked debt (Design Plan v2)." That is a drafting note, not law, and has no legal effect. In 39 of the 49 it is the only defect. It is also out of date, since those rules now carry a typed condition.
- **CC-378-B and CC-377-1-A, statement (patterns 89, 95):** besides that sentence, the first leaves out "a register, record or document", and the second leaves out "any part of a register" and "any part of a copy".
- **Definition links (missing x53; pattern 18):** the block links only its own definitions, 13 times. Missing are CC-2-PERSON (46 rules: "Every one", "Everyone", "Every person", "person"), CC-321-DOCUMENT (17), CC-321-FALSE-DOCUMENT (7), CC-4-3 on possession (7), CC-366-2-A to C on the two forgery offences, CC-321-EXCHEQUER-BILL-PAPER and CC-321-REVENUE-PAPER on CC-369-A, CC-2-CF on CC-366-5 and CC-25.1-1-PO on CC-368.2. All are encoded in other blocks or this one.
- **CC-366-3 and CC-366-4, overrides (contestable x2; pattern 94):** "notwithstanding that the person who makes it does not intend" / "bien que" concedes a fact; it does not displace subsection (1), which still supplies the knowledge and intent.
- **CC-372-1, conditions (contestable; pattern 65):** see the escalation below.
- **CC-376-1-B and 376-1-B2, conditions (contestable x2; pattern 35):** "fraudulently mutilated" and "fraudulently erased, removed or concealed" are in the statement only. They may simply describe the thing possessed.
- **CC-366-4, 369-B, 372-3, 375-CONDUCT and 377-1-PENALTY, conditions (contestable x5):** loose wording that can be read correctly: "use" for "acted on as genuine"; "public seal" for seals that also include those "of a court of law"; "the person" for both sender and target; the link "under, on or by virtue of any instrument" left to the statement; and a note about election documents listed as a condition.
- **CC-366-2-A, 366-2-B and 377-2, statement (contestable x3; patterns 24, 65):** "materially altering" for "altering a genuine document in any material part"; "or other thing that is material" left out; and the French wording escalated below not recorded.

### Escalations (questions about what the law means)

- **CC-372-1:** does the limit to "letter or any means of telecommunication" apply to someone who conveys the false information directly, or only to someone who causes it to be conveyed? English: "conveys information that they know is false, or causes such information to be conveyed by letter or any means of telecommunication". French: "transmet ou fait en sorte que soient transmis par lettre ou tout moyen de télécommunication". The record limits only the second branch. If the limit covers both, false information passed on in person is not caught.
- **CC-377-2:** must the election be held under the same Act as the one the document was issued under? English: "held pursuant to the authority of that Act". French: "tenue sous l’autorité d’une telle loi", an Act of that kind.

### Bilingual pass

55 of 55 rules read in both languages: 40 rules agree, 13 differ in wording with a shared meaning, 2 are escalated (CC-372-1, CC-377-2).

### Gap calls

The punishment on summary conviction, which comes from the general provision (s. 787) and not from these sections; and the meaning of telecommunication (Interpretation Act). The last amendments to these sections date from 2019, so no 2026 transitional clause applies.

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **Google Gemini 4 Neon, 16 December (also a different family from the drafter; filed as a second reading):** 14 points on 11 rules, with no verdict file. Twelve were found here independently: the edges of CC-366-3, 366-4 and 368.2; the conditions of CC-372-1, 377-1-A and 377-1-B; the statements of CC-376-2-B and 377-1-B; and the actor and conditions of CC-378-A and 378-B. The classes differ on some of them.
  - On s. 372(1) it calls the French unambiguous and the record wrong. This run escalates instead: "par lettre ou tout moyen de télécommunication" directly follows "soient transmis", so the French can also be read with the limit on the second branch only.
  - Its two other points are the short quotation on CC-366-1-A, which is not one of the eight fields, and the statement of CC-368.1, which drops the words Canada in "exports from Canada, imports into Canada". This run did not raise the second point.
  - The other 117 verdicts here that are not ok go beyond those twelve. Most are the closing sentence and the definition links.
- **OpenAI Codex GPT-6 Luna, 15 December (same family as the drafter):** the final reread passed all 55 rules, so every verdict here that is not ok differs from it.
- **Lift notes:** they already record the mismatch between the prose and typed conditions of CC-377-1-B. This run reached it without them.

The Gemini reading gives 29 October 2026 as its source date; this run used the pinned text of 18 July 2026. Whether the text changed between those dates was not checked.

No reader verdict was changed in adjudication.

## Mechanical layers (run on main `7b852423`)

- Block tool: 55 rules, 7 override edges (6 encoded, 1 unencoded), 13 definition links, 0 typed formulas; all quote, override-words, section and definition link checks pass.
- `lake build CaLaw.Rules.ForgeryDocuments` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
