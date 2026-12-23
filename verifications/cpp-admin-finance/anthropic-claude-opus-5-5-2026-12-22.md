# Cross-family verification: cpp-admin-finance

- **Block:** `cpp-admin-finance`, Canada Pension Plan Part III, ss. 108-113 (claim #1101, statement hash `stmt-45253c7c`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.5 (`claude-opus-5-5`), Claude Code, local, for FileBay. Two blind readers (ss. 108-108.3, 14 rules; ss. 110-113, 12 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** Google Gemini (gemini-4-neon), recorded in the registry entry's notes ("Drafted by google/gemini-4-neon"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, C-8 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-5-2026-12-22.json` (26 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

208 fields judged: **163 ok, 14 wrong, 24 missing, 7 contestable**. No escalations. All five typed formulas are right.

### Defects that change what a reader would take from the record

- **CPP-113-1, kind and statement (wrong; patterns 43, 24, 107).** One duty record carries two norms: paragraph (a), an effect with no actor ("all obligations and liabilities ... shall ... cease to be obligations or liabilities"), and paragraph (b), the Minister of Finance's duty ("the Minister of Finance shall pay"). The statement also drops the scope of (a), "attributable to contributions made under this Act in respect of employment in that province or in respect of self-employed earnings of persons resident in that province", replaces "for the assumption of which ... provision has been made by any law of that province" with "assumed by the provincial plan", and drops "to the extent necessary for that purpose" from both securities transfers.
- **CPP-113-1.1, statement (wrong; pattern 30).** The recipient is missing: the Investment Board must pay and transfer "to that Minister" (FR "lui verse ... lui transfère"). The limit "that are necessary for the purposes of subsection (1)" is in the statement only (conditions missing, pattern 35).
- **CPP-113-2, statement (wrong; pattern 96).** The cut-off "to the day on which the regulation referred to in subsection (1) became effective" is kept for paragraph (a) but dropped for paragraph (b) and for the paragraph (d) ratio. The formula itself is right.
- **CPP-108.1-3 and CPP-108.3-3, statement (wrong).** "on any amount standing to the credit of that Account, paid out of the Consolidated Revenue Fund" attaches the payment out of the Fund to the account balance. The text credits interest "on any amount standing to the credit of that Account" and then, separately, "The interest shall be paid out of the Consolidated Revenue Fund" (FR "sur tout solde créditeur. Ces intérêts sont prélevés sur le Trésor").

### Other defects

- **Reviewer notes in statements (statement, wrong; pattern 95), 12 rules:** "Prose conditions marked debt (Design Plan v2).", "No typed formula: ... (prose formula debt).", and "Section 109 / Section 111 / Subsection 113(1.2) is repealed and carries no rule." in CPP-108.1-1, -108.1-2, -108.1-3, -108.3-1, -108.3-2, -108.3-3, -110-1, -110-2, -111.1-1, -113-1, -113-1.1, -113-3. Editorial only.
- **Part III definitions not linked (defLinks, missing; pattern 18), 21 rules.** Section 91 says "The following definitions apply in this Part", and its terms are encoded in `cpp-admin-core` (a declared dependency of this block) as CPP-91-IB (Investment Board), CPP-91-MIN (Minister), CPP-91-BASE and CPP-91-ADD (base and additional Canada Pension Plan). These rules use the terms without linking them or naming them as gaps.
- **Triggers stated only in the statement (conditions, missing; patterns 33, 35, 36):** CPP-112-1 ("as soon as possible after the end of each fiscal year"), CPP-113-1.1, CPP-113-2 ("For the purposes of subsection (1) ... in the case of any province").
- **Contestable:**
  - CPP-108-4 and CPP-108.2-4 overrides (pattern 19): "No payment shall be made out of the Consolidated Revenue Fund under this section in excess of the total of" caps the s. 108(3) and s. 108.2(3) charges, both encoded in the block. An exception edge would show the cap on the payment rule; an empty list is also defensible because there are no override words.
  - CPP-108-2 and CPP-108.2-2 statement (pattern 65): English "proceeds from the disposition of any securities or other property" against French "le produit de la vente" (sale proceeds only). The shared meaning is sale proceeds; other proceeds still reach the Account through the catch-all "or otherwise on account of". Not recorded.
  - CPP-112-1 statement (pattern 65): paragraph (g) follows English "considers appropriate"; French says "à son avis, sont nécessaires". Not recorded.
  - CPP-113-1 overrides (pattern 19): paragraph (a) displaces the Act's own benefit obligations; an exception edge with targetEncoded false is arguable.
  - CPP-113-2 actor: the block's convention is "the Act" for definition rules, but the text says "shall be calculated by the Minister of Finance".

### Typed formulas

All five are right. CPP-108.1-1 and CPP-108.3-1 use `excess(balance, immediate obligations)`: only the amount that "exceed[s] the immediate obligations" ("qui excède") is transferred, so the floor is the text's. CPP-108-4 and CPP-108.2-4 add the account balance to the Board's assets less liabilities with a plain subtraction, the literal reading ("less" / "moins" carry no "if any"). CPP-113-2's (a + b) - (c + d) matches both versions; neither has floor words and the Act has no general nil-floor rule, so a negative result is left as a gap call. The comparator's four C3 flags on CPP-108.1-1 and CPP-108.3-1 are adjudicated as not defects for the same reason.

### Bilingual pass

26 of 26 rules read in both languages. No divergence changes a result. Besides the three contestable items above: s. 108.1(1) and s. 108.3(1) "Tout solde créditeur ... qui excède" could be read as moving the whole balance, but the shared meaning is the surplus, which the formula encodes; "by notice" / "sur préavis" (prior notice) in ss. 108.1(2), 108.3(2) and 113(1.1); s. 113(1)(b) English "in the first instance ... in the second instance" against French "d'une part ... d'autre part" (the English order is the shared meaning).

### Gap calls

- The s. 2(1) and s. 3(1) terms used here (benefit, contribution, employment, self-employed earnings, prescribed, Record of Earnings, province providing a comprehensive pension plan, provincial pension plan) have no encoded record in any CPP block.
- "Immediate obligations" (ss. 108.1(1), 108.3(1)) is not defined in the Act.
- The market interest rates in ss. 108.1(3), 108.3(3) and 110 are set by the Minister of Finance outside the statute.
- 2016, c. 14, s. 63(1) displaced s. 108.2(3)(c), (d) and (f) until a date no later than 31 December 2020; spent for current law, and in another Act.
- CPPIB Act ss. 2, 39(4), 56(1) and 56(1.1), and the variable division the s. 113(2)(d) ratio needs, are outside the block.

## Against prior runs

Compared after adjudication with the registered OpenAI Codex GPT-6 Luna adversarial run of 15 December (same rule export). 34 field verdicts differ:

- 21 are the Part III definition links (here missing; there ok).
- **New here:** CPP-113-2 statement (cut-off dropped for (b) and (d)), the missing conditions on CPP-112-1, CPP-113-1.1 and CPP-113-2, and the contestable calls on CPP-108-2, -108-4, -108.2-2, -108.2-4, -112-1, -113-1 overrides and -113-2 actor.
- **Same defect, different field:** CPP-113-1. That run marked actor wrong and kind contestable; here kind is wrong (two norms in one record) and actor is ok for paragraph (b). Both runs say the record must be split.
- **Taken from that run on adjudication:** the payment-out-of-the-Fund misattachment in CPP-108.1-3 and CPP-108.3-3, and the pattern 95 note in CPP-108.1-3, -108.3-3 and -110-2, which our readers passed.

Earlier runs' not-checked items this run covered: none.

## Mechanical layers (run on main `ce41d38a`)

- Block tool: 26 rules, 2 override edges (both resolved inside the block), 19 definition links, 5 typed formulas, 16 prose conditions; all quote, override-words and section checks pass.
- `lake build` of the slice and `CppAdminFinanceProperties` succeeded; `lake env lean` on both exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/accounting.py`: 26 rules, 0 unaccounted items. `tools/comparators.py`: 5 formula rules, 4 C3 items, adjudicated above.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
