# Ontario regional receipt reconciliation

The Ontario repository uses named `OnLaw/*Rules.lean` modules for Rules and
Markdown for Logic and Meaning. The regional reconciler now recognizes the
exact files in the Ontario review round. The pinned manifest records the
merged PR heads and the SHA-256 of each historical owner-waiver Steward
comment. These comments record Steward review and an owner waiver, and do
not constitute independent GitHub approvals.

The owner authorized a one-time waiver for ESA Rules PR #2 in the current
work session on December 23, 2026. Its head and merged file have the same
Git blob. The English and French section 20(2) spans matched the pinned
hashes when fetched from Ontario e-Laws, and
`lake env lean -DwarningAsError=true OnLaw/ESA20Rules.lean` passed.
The Semantica local verifier reported no registered bindings for this
project, so the repository's Lean check was used for the exact file.

The exception is limited to the listed repository, owner, PR, head,
artifact and layer. For historical comments the reconciler checks the
author, pinned content, timestamp and stated waiver. It checks the merged
blob against the reviewed head, rejects changes-requested reviews, and
continues to enforce the normal claim and prerequisite sequence.
Future revisions still require the regular review process.

Some claims were automatically closed as not planned when prerequisite
receipts had yet to be recorded. The reconciler accepts only the pinned
claim number for the exact Ontario PR and head, with a GitHub Actions bot
comment identifying the earlier missing layer. The normal
sequence check still requires that layer to have been accepted first.
