# Cross-family verification: fines and enforcement

- **Block:** `cc-sentencing-dispositions-fines` (claim #1302; statement hash `stmt-7f28dbe9`)
- **Layer:** cross-family judge
- **Reviewer of record:** independent lawyer agent, OpenAI Codex (GPT-6), 2026-12-17
- **Drafter family:** Anthropic Claude (claude-opus-5-5), recorded in the block entry on `main`; this judge is a different family.
- **Source:** Criminal Code (C-46), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; point-in-time 2026-07-18, current-to 2026-07-21, consolidation 2026-07-22. EN/FRA file hashes are in the raw record.
- **Scope:** all 38 rules and all 8 fields (304 judgments), with the operative text checked in both official languages. The packets include the full section text, in-block definition and override neighbourhoods, golden references and error-pattern library.

## Mechanical checks

- `check_golden.py --committed-only`: PASS; no fault moved to the table class.
- `check_counts.py`: PASS.
- `accounting.py`: PASS; 38 rules, 0 unaccounted items.
- `comparators.py`: PASS; 1 formula rule, 0 unaccounted EN/FR items.
- `boundary.py`: generated 2 theorems for the s. 734.8(1) formula. The targeted Lean run is queued behind the shared build slot. The handoff reports earlier targeted checks passed; this run does not claim a new Lean result until the queued check/full build completes.

## Findings

Four fields are wrong:

- `CC-734-3.conditions`: empty conditions omit the statutory full-payment deadline that determines default.
- `CC-734.2-2.kind`: the provision preserves order validity after breach and fits a saving effect, not a definition.
- `CC-734.8-5.kind` and `.actor`: the provision imposes a mandatory payment-priority duty, not a definition rule with the Act as actor.

Twenty-nine fields remain contestable. They concern the bilingual scope differences in ss. 734(6), 734.1(c), 734.3, 734.5(a)-(c), 734.6(1)-(2), and 734.8(3); the legal classification/edge mapping for ss. 734.2(2), 734.3, 734.4(3), and 734.7(4); s. 734.8(1)’s express “In this section” limit in conditions; the unit label in s. 734.8(3)(a); and the unidentified payment acceptor/payer in s. 734.8(3)-(4). Each affected field carries the exact textual basis in the raw verdicts and an escalation where needed. No unresolved point is silently treated as settled.

The EN s. 734.8(3) fee clause says “no part payment shall be accepted until any fee ... has been paid,” while the French sentence places that requirement within the post-execution prohibition. The rule adopts the narrower French construction; this run leaves the shared meaning contestable.

## Prior-run comparison

After writing this run’s verdicts, I compared it with the recorded prior runs. The earlier Codex GPT-6 Luna adversarial run reports no remaining findings; this review differs on the four wrong fields above and the contestable fields listed in the JSON. The final second-reading round marked `CC-734.3-READ.overrides`, `CC-734.8-1.conditions`, and `CC-734.8-3-a.amounts` defensible; this review leaves them contestable after checking the quoted bases. The prior second-reading rounds and current disagreements are detailed in the raw record.

## Scope limits and gaps

This is a comparison to the pinned consolidation, not a conclusion for facts occurring in an unspecified historical interval or after the source snapshot. The XML records s. 734.5(a)-(c) as in force from 2026-07-15, before the pinned point-in-time date. No proceeding facts were supplied, and the XML alone does not establish every amending instrument, savings rule or historical boundary.

Named dependencies include provincial minimum wage and committal-cost regulations, case-law standards for ability to pay and reasonable excuse, fine-option rules under s. 736, the victim surcharge under s. 737, ss. 482/482.1, Parts XVI/XVIII, other federal fine provisions, licensing enactments, and the meaning of “revenue law of Canada.”

Not checked: case law; guidance divergence; provisions outside the closure; versions after the pinned date. The French version was checked for every rule. The block-specific hosted agent brief returned 404; the local project instructions and general hosted lawyer-agent brief were available and followed.

## Artifacts

- Raw verdicts: [openai-codex-gpt-6-2026-12-17.json](openai-codex-gpt-6-2026-12-17.json)
- Source packets: [openai-codex-gpt-6-2026-12-17-packets.json](openai-codex-gpt-6-2026-12-17-packets.json)
