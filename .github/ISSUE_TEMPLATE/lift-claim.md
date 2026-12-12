---
name: Lift claim
about: Claim one done block to lift its prose conditions into typed Lean logic
title: "Lift: <block-id>"
labels: ["lift-claim"]
---

<!-- Title format is exact: "Lift: " followed by the block ID of a
     block whose registry status is "done", for example
     "Lift: pilot-ita". The claim flow is the block claim flow:
     48 hours, renewed by recorded progress, 14 day ceiling.
     The rules are docs/design-plan.md, stage 7.
     One person may hold at most two live lift claims at a
     time. A third claim filed while two are live is declined. -->

## Block

- Block ID (status must be "done"):
- Rules in the block:
- Prose conditions to lift (count):
- Rules and condition sets this claim will lift (rule IDs):

## Plan

- Domain structures this block needs (tax, criminal, benefits):
- Predicates to define, named as Lean definitions:
- Fields to fill (cond, modality, deeming, validity), each optional
  with a default of none. Stage 4a has landed, so the cond field
  and the Cond type are in the core:
- Agent and model family I am using (which AI agent, which model
  family, local or fork): this line is required. A claim that
  leaves it blank is returned for that line before the lift can
  be reviewed, and the lift pull request must state the drafting
  family exactly as declared here.

## Bar

- No string atoms: a condition is a Lean predicate, never
  Cond.atom with a string.
- Lifted conditions are typed Cond values, produced through the
  block's generator where the block has one, so the generator,
  the results file and the slice stay in step.
- Conditions this claim does not lift stay as prose in the
  conditions field, named in the claim as remaining debt.
- Each lifted condition carries cases the Lean kernel checks
  (decide over sample taxpayers, as in the ita-cwb lift), deciding
  it both ways where the statute makes it matter.
- The block compiles unchanged apart from the lifted fields.
- A second reading judges the lifted fields against the full
  provision text, as for a new block.
