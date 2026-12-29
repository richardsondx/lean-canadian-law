# Second reading: cc-conditional-sentence-conditions

- **Block:** `cc-conditional-sentence-conditions`, Criminal Code Part XXIII, ss. 742.3 and 742.31 (claim #1488)
- **Statement hash:** `stmt-eaea42af`, the hash in the block's registry entry
- **Layer:** second-reading
- **Judge of record:** Anthropic Claude Opus 5.6 (`claude-opus-5-6`), Claude Code, local, for FileBay. One blind reader (all 22 rules), a fresh agent working from the packet, then adjudicated by the run agent. The operator's project notes, which load automatically, describe how earlier runs by this judge graded some recurring points; they say nothing about this block's verdicts.
- **Drafter's family:** not named in the block's registry entry on main, so this run is filed as a second reading. Two reports on main do record it: `google-gemini-4-neon-2026-12-17.md`, which the entry lists, gives the drafting model as `google/gemini-4-neon`, and `corrective-steward-final.md` refers to the contributing Gemini and the corrective Codex contexts. Both families differ from Anthropic, so a maintainer who accepts those reports as the record can relabel this run as cross-family.
- **Date:** 23 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-6-2026-12-23.json` (22 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

176 fields judged: **155 ok, 2 wrong, 15 missing, 4 contestable**. 2 escalations.

### Defects that change what a reader would take from the record

- **CC-742.3-5, kind and actor (wrong x2; patterns 43, 93):** two norms on two people are recorded as one duty of "the supervisor and any person taking samples under paragraph 742.3(6)(a)". "The notice referred to in paragraph (2)(a.2) must specify the places and times" is a duty of the supervisor, who issues the notice. "The first sample may not be taken earlier than 24 hours after the offender is served with the notice" / "ne peut être prélevé moins de vingt-quatre heures après la signification de l’avis" is a prohibition on whoever takes the sample. The matching probation provision, s. 732.1(7), is encoded as three rules, with the 24-hour sentence as a prohibition.
- **CC-742.3-2-a.1, statement (missing; pattern 42):** two limits are lost. The text requires "a sample of a bodily substance prescribed by regulation" / "désignée par règlement"; the statement says "a prescribed bodily-substance sample" right after "The court may prescribe", so it can be read as a substance the court chooses. The suspected breach must be of "a condition of the order that requires them to abstain"; the statement says "an abstention condition", which could be one in another order. CC-742.3-2-a.2 keeps the words for both.
- **CC-742.3-2-a.1, conditions (contestable; pattern 35):** "if that person has reasonable grounds to suspect that the offender has breached a condition of the order" is not in the conditions field. It can be read as a term of the condition once imposed, as the statement says, or as a condition the provision attaches, as CC-742.3-2-a.2 treats its own "if" clause.

### Other defects

- **Definition links (missing x14; pattern 18):** section 2 defines "offender" / "délinquant", and it is encoded as CC-2-OFFENDER in `cc-jury-prior-convictions-jurisdiction`. Fourteen rules use the word and none links it: CC-742.3-1, all nine subsection (2) rules, CC-742.3-3, CC-742.3-5, CC-742.31-1 and CC-742.31-3. CC-742.3-2-b also lacks CC-4-3 (possession, `cc-foundations-general`) for "abstain from owning, possessing or carrying a weapon". On CC-742.3-5 the CC-2-PERSON link is surplus: subsection (5) does not use "person" (pattern 20).
- **CC-742.3-1, statement (contestable; pattern 112, the second entry with that number):** the statement reserves cases on whether notice of a change of name or address must come first. Recording a wording difference is right. But the French sets "prévenir le tribunal ou l’agent de surveillance de ses changements d’adresse ou de nom" against "les aviser rapidement de ses changements d’emploi ou d’occupation", so it also seems to separate notice before from notice after, and nothing may be left open.
- **CC-742.3-4, overrides (contestable; pattern 19):** the edge names the validity of the order as its target. "a failure to comply with subsection (3)" names a provision encoded in this block (CC-742.3-3), so the target could be 742.3(3).
- **CC-742.3-8, overrides (contestable; pattern 19):** the edge names the prohibition itself as its target. "except in accordance with the designations and specifications made under subsection (6)" names an encoded provision (CC-742.3-6), and the matching probation rules for s. 732.1(10) point to 732.1(8).

### Escalations (questions about what the law means)

- **CC-742.3-2-a.3:** who decides that the excepting conditions are necessary? English: "any specified conditions that the justice considers necessary". French: "que le tribunal estime nécessaires". The opening words of subsection (2) give the power to "The court", and the matching probation paragraph, s. 732.1(3)(a.1), says "that the court considers necessary". The record already reserves the point.
- **CC-742.3-2-c:** is support or care enough, or are both required? English: "provide for the support or care of dependants". French: "de prendre soin des personnes à sa charge et de subvenir à leurs besoins". It matters where an offender does one and not the other and a breach is alleged under s. 742.6. The record already reserves the point.

### Bilingual pass

22 of 22 rules read in both languages: 17 rules agree, 3 differ in wording with a shared meaning, 2 are escalated (CC-742.3-2-a.3, CC-742.3-2-c).

### Gap calls

The prescribed bodily substances (SOR/2014-304, s. 11) and the limits that regulation puts on provincial designations (ss. 10 and 12 to 14); the content of Form 51; which treatment programs a province has approved; provincial regulations under s. 738(2); and the maximum punishment on summary conviction (s. 787). The one-year destruction period quoted in CC-742.3-9 was checked against SOR/2014-304, ss. 9 and 15, in both languages and is right.

## Against prior runs

Compared after adjudication. No verdict here was changed after the comparison.

- **Google Gemini (gemini-helium-medium), 21 December:** all 176 fields ok, so the 21 verdicts here that are not ok all differ from it. It listed the s. 2 definition of offender as a gap; the definition is encoded, so this run counts the missing links. It raised three escalations. Two are the same as here. The third, prior notice of a change of name or address, is treated here as a shared meaning.
- **OpenAI Codex GPT-6 (Steward), 17 December, corrective review:** every field passed after its corrections. It asked that CC-742.3-2-a.1 treat the reasonable grounds and the demand as governing the condition once imposed; this run marks that field contestable, not missing, for that reason. The free-text edge targets on CC-742.3-4 and CC-742.3-8 date from the same review.
- **Google Gemini (gemini-4-neon), 17 December:** passed every rule. It had checked edges from CC-742.3-4 to 742.3(3) and from CC-742.3-8 to 742.3(6), the targets this run says are arguable. It also widened the actor of CC-742.3-5 to cover the person who takes the samples; this run would split the rule instead.

Changed in adjudication, to grade like cases alike: the actor of CC-742.3-5 went from ok to wrong, as on other rules that merge two bearers.

## Mechanical layers (run on main `46330b85`)

- Block tool: 22 rules, 15 override edges (4 internal), 42 definition links, 28 prose conditions, 0 typed formulas; the tool exits 0 and regenerates the committed files unchanged.
- `lake build CaLaw.Rules.CcConditionalSentenceConditions` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 0 unaccounted items.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
