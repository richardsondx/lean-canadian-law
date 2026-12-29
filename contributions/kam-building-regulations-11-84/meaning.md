# City of Kamloops · Building Regulation Bylaw No. 11-84 — Meaning

This file states what the [Logic](logic.md) predicates establish, and what they do not. The predicates are small tests of the routing and edition branches in the [Rules review](rules.md). They are checked against the [Text](text.md) edition, the City's consolidation of Bylaw No. 11-84 with Bylaw No. 44-13. To run them, append the Lean block below to the one in Logic and run Lean 4.23.0. This record indexes and describes the provisions only. It reproduces no bylaw text. Edition labels and dates in the cases are supplied test inputs, not facts about any real code edition. The adoption date 20250304 is read from the bylaw's signing block.

Claim: none yet · Proposed block `kam-building-regulations-11-84`

Reviewer status, stated plainly: the drafter is an AI agent (Claude Opus 5.5, via Claude Code). The Rules review and the implementation had two second readings by separate model runs (Claude and GPT-6.3 Astra); each reader re-judged the fixes, and all findings are closed except two of Astra's, carried as open items (see the Rules review). The twelve open contestable points went to a Layer 6 adjudication by a third model family (Gemini Helium, via Antigravity), which settled seven (C3, C5, C6, C7, C16, C17, C19) and left five open (C4, C8, C12, C14, C18). No human has reviewed this record, and no independent approval is asserted.

## Paired observations

| Logic branch | Positive and negative cases | Expected distinction |
| --- | --- | --- |
| Edition, § 4.2(a) (step 3) | An application before, on, and after the date a second test edition becomes current. No application at all. | The first edition before, the second on and after. No edition without an application (gap C2). |
| Edition, § 4.5 (step 3) | A cited section, with a later test edition also listed. The same with only the earlier edition. The same with only an edition that became current after adoption. | The cited section of the adoption-date edition in the first two cases: the later edition does not move it (C3, settled). None in the third: no listed edition was current at adoption. |
| § 7.1 gate (step 4) | Conforming Work with and without a Permit. Permitted Work that does not conform. | Only conforming, permitted Work is lawful. A Permit does not cure non-conformity. |
| § 7.11 (step 4) | Conforming, permitted Work under a posted Stop Work Order, remedial and not. Work outside the § 7.1 chapeau under a posted order, continuing and not yet begun. | Only the remedial Work may continue. The order is checked on its own, not behind the § 7.1 gate, and bars continuing, not commencing. |
| § 6.4 exemption (step 2) | Non-conforming, unpermitted Work on an exempt thing. The same Work on a regulated thing. | The bylaw's gate does not reach the exempt thing. It blocks the regulated one. |
| § 6.4(h) (step 2) | A detached, open deck at 599 mm and at 600 mm. A 300 mm deck that is attached, or has a roof. | Exempt only at 599 mm, detached and open. The limit is strict. |
| § 6.4(d) (step 2) | A 2 m wall with a favourable opinion, alone and in a sequence. A 1 m wall in a sequence that fails the spacing test, with no opinion. The same wall in a compliant sequence. A lone 1 m wall. A lone wall at exactly 1.2 m, with no sequence and no opinion. | The opinion alone exempts. The member of a failing sequence is not exempt; in a compliant sequence it is (C6, settled). The lone 1 m wall is exempt. The 1.2 m wall is not exempt: the limit is strict. |
| § 6.5 (step 5) | A pre-enactment Existing portion with an occupancy Permit and no exception. The same portion without an occupancy Permit. The same portion where an express provision applies. A portion that is not Existing. | The limit holds only in the first case. |
| § 32.1 (step 9) | Three one-day violations. One violation on a single day and one continuing four days. | Three offences; five offences. A violation that does not continue still counts once. |
| §§ 32.4–32.5 (step 9) | A qualifying violation on the Owner's parcel, where the Owner proves it came before their ownership, and where they do not. No qualifying violation. | No deemed liability for the first. Deemed liability for the second. None for the third. |

```lean
open KamloopsBuilding
-- Two test editions; edition 2 becomes current after adoption.
def eds : List Edition := [⟨20240101, 1⟩, ⟨20260101, 2⟩]
-- § 4.2(a): the application date picks the edition; no application, no edition (C2)
example : codeEdition eds (some 20250601) = some 1 := by decide
example : codeEdition eds (some 20251231) = some 1 := by decide
example : codeEdition eds (some 20260101) = some 2 := by decide
example : codeEdition eds (some 20260601) = some 2 := by decide
example : codeEdition eds none = none := by decide
-- § 4.5 and C3 (settled): the cited section of the adoption-date edition,
-- even when a later edition is current; with only that later edition, none
example : termSource eds 20250304 1412 = some ⟨1, 1412⟩ := by decide
example : termSource [⟨20240101, 1⟩] 20250304 1412 = some ⟨1, 1412⟩ := by decide
example : termSource [⟨20260101, 2⟩] 20250304 1412 = none := by decide
-- § 7.1: both paragraphs are needed
-- arguments: exempt regulated conforms permitIssued continuing stopWorkPosted remedialOnly
example : workLawful false true true true true false false = true := by decide
example : workLawful false true true false true false false = false := by decide
example : workLawful false true false true true false false = false := by decide
-- § 7.11: a posted Stop Work Order lets only remedial Work continue
example : workLawful false true true true true true false = false := by decide
example : workLawful false true true true true true true = true := by decide
-- § 7.11 is checked on its own, and bars continuing, not commencing
example : workLawful false false false false true true false = false := by decide
example : workLawful false false false false false true false = true := by decide
-- § 6.4: the gate does not reach an exempt thing
example : workLawful true true false false true true false = true := by decide
-- § 6.4(h): strict height limit, detached and open
example : deckExempt 599 false false false = true := by decide
example : deckExempt 600 false false false = false := by decide
example : deckExempt 300 true false false = false := by decide
example : deckExempt 300 false false true = false := by decide
-- § 6.4(d) and C6 (settled); arguments: height inSequence sequenceOk opinion
example : retainingWallExempt 2000 false false true = true := by decide
example : retainingWallExempt 2000 true false true = true := by decide
example : retainingWallExempt 1000 true false false = false := by decide
example : retainingWallExempt 1000 true true false = true := by decide
example : retainingWallExempt 1000 false false false = true := by decide
example : retainingWallExempt 1200 false false false = false := by decide
-- § 6.5, one portion: needs an Existing portion and an occupancy Permit, and yields to express provisions
example : existingLimitApplies true true false true false false = true := by decide
example : existingLimitApplies true true false false false false = false := by decide
example : existingLimitApplies true true false true false true = false := by decide
example : existingLimitApplies false true false true false false = false := by decide
-- § 32.1
example : offenceCount [1, 1, 1] = 3 := by decide
example : offenceCount [0, 4] = 5 := by decide
-- §§ 32.4 and 32.5
example : ownerDeemedLiable true true = false := by decide
example : ownerDeemedLiable true false = true := by decide
example : ownerDeemedLiable false false = false := by decide
```

The edition labels and dates in `eds`, the heights and the day counts are supplied test inputs. They exercise both sides of each boundary. The deck and wall heights at 600 mm and 1.2 m are the bylaw's own limits, used to test strictness. No reading of the test editions as real Building Code editions is supported.

## What this establishes, and what it does not

- The checks confirm that the predicates give the expected result on each listed set of test inputs. They are point examples, not proofs over all inputs. On those inputs, the predicates:
  - take a § 6.4 exemption out of the bylaw's gate;
  - require both conformity and a Permit;
  - honour a Stop Work Order, separately from the § 7.1 gate;
  - apply the § 6.5 limit to a portion only with all its conditions;
  - select the Building Code edition by the application date, and return no edition without one.
- They also show the settled readings of C3 and C6 at work: a later edition does not move a § 4.5 meaning, and a low wall in a failing sequence is not exempt. The general properties (for example, that the § 7.20 readings meet only on the expiry day) are proved over all inputs in the Properties module, not here.
- They establish nothing about the content of any provision: whether Work conforms to a code, which code "Building Code" names (C1), which editions exist or how they number their sections, the fee amounts, or what the original text of § 6.10 says. A wrong input fact produces a correctly routed but wrong finding, and this layer does not catch that.
- None of the five points the Layer 6 adjudication left open is settled here. The open review below lists them.

## Open review

- C4 (the date of enactment in § 6.5), C8 (the direction of the § 7.20 period), C12 (whether declining entry outside a reasonable time is obstruction), C14 (whether § 9.7(b) reaches a repair invoice) and C18 (the closing clause of § 7.4) were left open by the Layer 6 adjudication. They stay as marked contestable points on their rules. A human reviewer, or the original bylaw text, may settle them. For C12, the adjudicator noted that Community Charter § 16 limits entry under §§ 8.6 and 8.7; that limit is external and not encoded.
- Marked gap: whether the lower-case "existing buildings" in § 6.2 carries the defined term Existing is not settled.
- Obtain the original Bylaw No. 11-84 and the amending Bylaw No. 44-13 from the City, and confirm the consolidation against them, before any later work treats it as authoritative. Check § 6.10 first.
- Confirm against the pinned `bc-building-code-2024` source that the Building Code provisions § 4.5 cites state the listed meanings, and which edition was current on March 4, 2025.
- Pin the instruments the bylaw names without numbers or editions before a result relies on them. The Text file lists them.
- Register the block, file its claim once its prerequisites hold receipts, and have an independent reviewer approve these layers.

## Reproduction

Download the consolidation from https://kamloops.civicweb.net/document/204248/ and run `shasum -a 256` on it. The hash must match the Text file (`2254e86c19db525878743907a6f38e4981cb6a65c4521dbb561b06ff89c5bb35`). Append the Lean block above to the Logic block and run `lean` on the result with Lean 4.23.0.
