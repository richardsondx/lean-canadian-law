# Cross-family verification: eta-admin-objections-appeals

- **Block:** `eta-admin-objections-appeals`, Excise Tax Act Part IX, Division VIII, Subdivision D, ss. 301-312 (claim #1190, statement hash `stmt-85ac70cd`)
- **Layer:** cross-family-judge
- **Judge of record:** Anthropic Claude Opus 5.5 (`claude-opus-5-5`), Claude Code, local, for FileBay. Two blind readers (ss. 301-303, 20 rules; ss. 304-312, 26 rules), each a fresh agent given only the packet, then adjudicated by the run agent.
- **Drafter's family:** Google Gemini (gemini-4-neon), recorded in the registry entry (notes: "Blind bilingual second reading (same family, Google Gemini 4 Neon subagent)"; 15 December verification: "independent of the Google Gemini 4 Neon drafter"). Different family.
- **Date:** 22 December 2026
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, E-15 English and French.
- **Raw verdicts:** `anthropic-claude-opus-5-5-2026-12-22.json` (46 rules x 8 fields, with bilingual pass, gap calls and patterns per rule).

## Result

368 fields judged: **300 ok, 9 wrong, 53 missing, 6 contestable**. No escalations.

### Defects that change what a reader would take from the record

- **Two norms in one record (kind wrong; pattern 43):**
  - AOA-303-1: the person's permission "a person may make an application to the Minister" and the Minister's power "the Minister may grant the application". Its actor "person and Minister" is wrong for the same reason.
  - AOA-305-1: the person's permission "a person may make an application to the Tax Court" and the Court's power "the Court may make an order extending the time". Actor "person and Tax Court" is wrong for the same reason. The block splits the same pair in s. 304 (AOA-304-1 and AOA-304-4).
  - AOA-301-1.3: the Minister's power "the Minister may in writing request the person to provide the information" and the deeming "those paragraphs shall be deemed to have been complied with" (FR "La personne est réputée"), which binds once the information is provided in time.
- **Limits on a grant power with no edge to it (overrides, missing; patterns 110, 19):** AOA-303-7 ("No application shall be granted under this section unless", limiting s. 303(1)), AOA-304-5 (limiting s. 304(4)) and AOA-305-5 ("No order shall be made under this section unless", limiting s. 305(1)). Each target is encoded in the block.
- **Time not counted, with no edges (overrides, missing; patterns 40, 113, 19):** AOA-310-2 and AOA-311-7 say time "shall not be counted in the computation of" the s. 298 periods, the s. 301 objection time and the s. 306 appeal time. They need edges to 301(1.1) and 306 (encoded) and to 298 (another block, targetEncoded false). AOA-311-6 governs the encoded s. 311(5) appeal and has no edge to it. AOA-301-4 ("may confirm the assessment without reconsideration") displaces the s. 301(3) duty to reconsider and has no edge to it.
- **AOA-301-1.4, overrides (wrong; pattern 94).** The exception edge points to "274(8)" on "except where the earlier assessment was made under subsection 274(8) or in accordance with an order of a court". Section 301(1.4) overrides nothing in s. 274(8); it takes a class of earlier assessments out of its own limit. The `exceptions` field already records this correctly.

### Other defects

- **Reviewer notes in statements (statement, wrong; pattern 95):** AOA-308-1 "(Subsection 308(2) is repealed.)" and AOA-309-1 "(Subsection 309(2) is repealed.)". Editorial only.
- **AOA-301-1, actor (wrong):** docs/rule-shape.md, "Definition rules carry 'the Act'"; here the actor describes the defined class. Convention point.
- **Section 123(1) definitions not linked (defLinks, missing; pattern 18), 35 rules.** 'Assessment' (which "includes a reassessment"), 'Minister', 'person', 'prescribed', 'financial institution', 'tax', 'net tax' and 'money' have encoded records in other ETA blocks (for example RF-123-ASSESSMENT, RF-123-MINISTER, RF-123-PERSON, RF-123-PRESCRIBED, RF-123-FINANCIAL-INSTITUTION, ETA-123-TAX, RF-225-1, RF-123-MONEY). The only defLink in the block is AOA-301-1 on AOA-301-1.2, which is right. The links that matter most are 'assessment' and, on AOA-312, 'tax', 'net tax' and 'money'; sibling ETA administration blocks leave 'Minister' and 'person' unlinked too.
- **Time limits not in amounts (amounts, missing; pattern 38), 10 rules:** AOA-301-1.1 (ninety days), -301-1.3 (60 days), -302 (ninety days), -303-7 (one year), -304-1 (ninety and thirty days), -304-5 and -305-5 (one year), -306 (one hundred and eighty and ninety days), and the "three copies" in -304-2 and -305-3 (low impact). The block records its $6,000,000 threshold in amounts; sibling ETA administration blocks record day and year limits there (for example ETA-298-1-G, 90 days).
- **AOA-311-3, conditions (missing; patterns 33, 35):** the branch triggers "if none of the persons so named has appealed" and "if one or more ... has or have appealed" are only in the statement.
- **Contestable:**
  - AOA-303-1 statement (patterns 25, 65): French s. 303(1) "proroger le délai pour produire un avis d’opposition" has no "requête", where the English extends the time for "a notice of objection or a request". French ss. 303(2), (3), (6) and (7) and 304(5)(a) treat the request as covered, so in context the versions share the English meaning. The statement does not record the divergence.
  - AOA-304-4 statement (patterns 25, 65): English "order that the notice of objection or the request be deemed to be a valid objection or request"; French "ordonner que l’avis d’opposition soit réputé valide". French s. 304(5)(a) contemplates a late request ("présenter la requête en application du paragraphe 274(6)"), so in context the English meaning is shared. Not recorded. Its overrides are also contestable: the deeming edges are marked targetEncoded true, and the 274(6) edge rests on "or the request".
  - AOA-311-3 statement (patterns 25, 65): English "joining a party or parties to that or those appeals"; French "groupant dans cet ou ces appels les parties appelantes" (appellants only). s. 311(4) binds every person named under (3) in both versions, so the binding effect is the same. Not recorded.
  - AOA-301-1.4 kind: a permission ("may object ... only if") or a limitation, as s. 301(1.6) is encoded. The "Despite (1.1)" edge prevents a wrong result either way.
  - AOA-303-6 kind: "shall be considered to have been filed" / "est réputé produit" is a deeming, which docs/rule-shape.md says is usually a definition; applicationGate is also defensible.
- Readers escalated the three French divergences above. On adjudication the context settles each one, so none is escalated.

### Guidance note

AOA-301-1.3, AOA-303-6 and AOA-304-4 mark deeming edges to in-block provisions as targetEncoded true. docs/rule-shape.md says a deeming edge "is never marked encoded"; across `results/` only 6 of about 1,586 deeming edges are true, 4 of them in this block. Recorded as a note, not a defect, because the targets are encoded here.

### Bilingual pass

46 of 46 rules read in both languages. Besides the three divergences above, all differ only in wording with the same meaning: "prescribed" / "déterminées par" (ss. 301(1.1) and (2)), no cross-references to (3) and (4) in French s. 301(5), no "in respect of the matter" or "terms" in French s. 302, "mailed" / "envoi" (s. 303(6)), no "bona fide" in French s. 303(7) (the rule follows the shared, narrower meaning), and French s. 311(4) "les personnes qui y sont nommées".

### Gap calls

'Rebate', 'Tax Court' and 'Commissioner' (s. 123(1)) have no encoded record. ss. 141.02, 274(6), 274(8) and 298 and the Tax Court of Canada Act are outside the block. s. 149(1)(a)(i)-(x) is encoded elsewhere as ETA-149-LISTED.

## Against prior runs

Compared after adjudication with the registered OpenAI Codex GPT-6 Luna adversarial run of 15 December, on the same rule export (unchanged since 15 December). 72 field verdicts differ:

- **We flag, that run passed (55):** 35 definition links, 10 amounts, the AOA-301-4, AOA-310-2, AOA-311-6 and AOA-311-7 override edges, the AOA-308-1 and AOA-309-1 notes, AOA-301-1 actor, AOA-301-1.4 kind, AOA-311-3 statement and conditions.
- **That run flagged, we pass (12):** AOA-301-1.3 actor and statement, AOA-305-1 statement, AOA-303-7, AOA-304-5 and AOA-305-5 kind (that run: applicationGate, not prohibition), AOA-301-1.4, AOA-303-7, AOA-304-5, AOA-305-5 and AOA-311-6 conditions, and AOA-310-2 statement. We hold that a statement covering both norms is right once the kind is split, and that the "unless" conditions are the content of the bar.
- **Class only (5):** AOA-303-1 and AOA-304-4 statement and AOA-304-4 overrides (that run wrong, here contestable), AOA-301-1.4 overrides (that run missing, here wrong), AOA-303-6 kind (that run wrong, here contestable).
- **Taken from that run on adjudication:** AOA-305-1 and AOA-301-1.3 kind, and the AOA-304-5 and AOA-305-5 override edges, for consistency with our readers' calls on AOA-303-1 and AOA-303-7.

Earlier runs' not-checked items this run covered: none.

## Mechanical layers (run on main `07696e8f`)

- Block tool: 46 rules (1 definition), 23 override edges (16 resolved inside the block, 7 marked unencoded), 1 defLink, 0 typed formulas, 61 prose conditions, 12 combination theorems; all quote, override-words, section and defLink checks pass.
- `lake build CaLaw.Rules.EtaAdminObjectionsAppeals` succeeded; `lake env lean` on the slice exited 0. No `sorry` or `native_decide`.
- `tools/check_golden.py --committed-only`: passed. `tools/check_counts.py`: passed. `tools/comparators.py`: 0 formula rules, 0 unaccounted items.
- `tools/accounting.py`: 46 rules, 4 unaccounted items, adjudicated as not defects. AOA-307 and AOA-312 [quote/T0]: both quotes are verbatim in E-15.xml; the tool finds no packet text for sections without subsections. AOA-301-1.21 "does not apply" and AOA-311-7 "not subject to any appeal" [overrides/T1] are scope words, not displacement triggers.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

No rule was edited by this run.
