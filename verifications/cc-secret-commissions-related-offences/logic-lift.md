# Criminal Code ss. 424–426 condition lift

The 25 rule records retain their source quotes, prose, links and amounts. Removing
`commissionCond` from each generated JSON record recovers the original data.
The generator checks both source pins and all English quotes.

Use `evalCommission` on established facts for **one incident**. Supply only
facts about the same actor, target, transaction and purpose. The evaluator
does not check consistency or resolve conflicting evidence. A missing
required fact prevents a match. This does not determine innocence.

- Sections 424 and 424.1 have separate listed-threat and premises branches.
  Only the latter section requires compulsion, on both branches.
- Section 425 requires employer status or agency, wrongfulness and absence
  of lawful authority in each branch. The agreement branch takes the
  intended object as input without requiring a completed act.
- Section 425.1 uses employee belief, with separate withholding and reprisal
  purposes. Reprisal requires the information to have been provided.
- Section 426 separates giving and receiving, use and delivery of a writing,
  and knowing privity. The inclusive definitions check scope only. Supply
  agency and principal facts accounting for employees and employers.
- Penalties take findings of commission as inputs. A matched conduct
  predicate does not automatically establish those findings.

The English readings of compulsion in s. 424.1 and knowing privity in
s. 426(2) remain separate from the French readings in the bilingual notes.
No bilingual equivalence or historical applicability is asserted.

Regenerate with `python3 tools/rules_cc-secret-commissions-related-offences.py`.
Check with `lake build CaLaw.Rules.CcSecretCommissionsRelatedOffences`.
The module contains one coverage check, positive and missing-element cases
for all 25 rules, and three additional branch and boundary checks.
