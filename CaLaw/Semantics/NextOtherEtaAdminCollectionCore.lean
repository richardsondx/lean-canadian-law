import CaLaw.Rules.EtaAdminCollectionCore
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminCollectionCore
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_313_1_ACTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_ACTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 313, action means an action to collect a tax debt of a person and includes a proceeding in a court and anything done by the Minister under any provision of Division VIII. Minister and person (s. 123(1)) are external named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_ACTION, and_assoc]

end rule_ETA_313_1_ACTION

namespace rule_ETA_313_1_LR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_LR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 313, legal representative of a person means a trustee in bankruptcy, assignee, liquidator, curator, receiver of any kind, trustee, heir, administrator, executor, liquidator of a succession, committee, or any other like person administering, winding up, controlling, or otherwise dealing in a representative or fiduciary capacity with any property, business, commercial activity, or estate that belongs or belonged to, or is or was held for the benefit of, the person or the person's estate. Commercial activity and person (s. 123(1)) are external named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_LR, and_assoc]

end rule_ETA_313_1_LR

namespace rule_ETA_313_1_TD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_TD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 313, tax debt means any amount payable or remittable by a person under Part IX. Person (s. 123(1)) is an external named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_TD, and_assoc]

end rule_ETA_313_1_TD

namespace rule_ETA_313_1_d1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_d1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A tax debt is a debt due to Her Majesty in right of Canada and is recoverable as such in the Federal Court, any other court of competent jurisdiction, or in any other manner provided under Part IX. Federal Court is an external named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_1_d1, and_assoc]

end rule_ETA_313_1_d1

namespace rule_ETA_313_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the proceeding is a court proceeding to collect a tax debt in respect of an amount that may be assessed under Part IX" = true ∧
    x.premise "carve-out: prohibited unless at commencement the person has been or may be assessed for that amount" = true ∧
    x.defeats "person has been or may be assessed for that amount" = false ∧
    x.performed "The Minister may not commence a court proceeding to collect a tax debt of a person in respect of an amount that may be assessed under Part IX unless, when the proceeding is commenced, the person has been or may be assessed for that amount. Assessment (s. 123(1)) is an external named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2, and_assoc]

end rule_ETA_313_2

namespace rule_ETA_313_2_d1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the limitation period for the collection of the tax debt has ended" = true ∧
    x.performed "The Minister may not commence an action to collect a tax debt after the end of the collection limitation period for that tax debt. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d1, and_assoc]

end rule_ETA_313_2_d1

namespace rule_ETA_313_2_d2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subparagraph (a)(i) applies if a notice of assessment or a s. 322(1) notice in respect of the tax debt is sent or served after March 3, 2004 (begins on the last day one of those notices is sent or served)" = true ∧
    x.premise "subparagraph (a)(ii) applies only if no notice under (a)(i) was sent or served and the earliest day the Minister can commence a collection action is after March 3, 2004 (begins on that earliest day)" = true ∧
    x.premise "subparagraph (a)(iii) is residual, applying only if (a)(i) and (a)(ii) do not apply and the tax debt was payable on March 4, 2004 or would have been but for a prior limitation period (begins on March 4, 2004)" = true ∧
    x.premise "paragraph (b): ends 10 years after start date, subject to subsection 313(2.6) extensions" = true ∧
    x.defeats "313(2.6)" = false ∧
    x.candidate "The limitation period for collecting a person's tax debt begins (a)(i) on the last day a notice of assessment or a s. 322(1) notice is sent or served after March 3, 2004, (a)(ii) if none was sent or served and the earliest day the Minister can commence a collection action is after March 3, 2004, on that earliest day, or (a)(iii) otherwise, if payable on March 4, 2004 (or would have been but for a prior limitation period), on March 4, 2004; and (b) ends, subject to subsection 313(2.6), 10 years after it begins. Subsection 322(1) lives in eta-admin-collection-liability. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d2, and_assoc]

end rule_ETA_313_2_d2

namespace rule_ETA_313_2_d3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the event occurs on a day before the limitation period would otherwise end" = true ∧
    x.premise "one of paragraphs (a) to (e) occurs" = true ∧
    x.defeats "313(2.6)" = false ∧
    x.candidate "The subsection 313(2.2) collection limitation period restarts—and ends, subject to subsection 313(2.6), 10 years after restarting—on any day before it would otherwise end on which (a) the person acknowledges the debt under s. 313(2.4), (b) a remittance is deemed made under s. 228(6), (c) a reduction or offset is made under s. 228(7), (d) the Minister commences a collection action, or (e) the Minister assesses another person in respect of the tax debt under s. 296(1)(e), 317(9), 323(4), 324(2), or 325(2). Sections 228(6)-(7), 296(1)(e), and 323-325 are external to this block. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d3, and_assoc]

end rule_ETA_313_2_d3

namespace rule_ETA_313_2_d4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one of paragraphs (a), (b), or (c) is satisfied" = true ∧
    x.candidate "A person acknowledges a tax debt if the person (a) promises in writing to pay it, (b) makes a written acknowledgement of it whether or not a promise to pay can be inferred and whether or not it contains a refusal to pay, or (c) makes a payment on account of it, including a purported payment by a dishonoured negotiable instrument. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d4, and_assoc]

end rule_ETA_313_2_d4

namespace rule_ETA_313_2_d5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 313, an acknowledgement made by a person's agent or legal representative has the same effect as if it were made by the person. Note bijural rendering: English 'agent' corresponds to French 'mandataire'." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d5, and_assoc]

end rule_ETA_313_2_d5

namespace rule_ETA_313_2_d6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one or more of paragraphs (a) to (d) holds on the counted day" = true ∧
    x.candidate "In computing the day a collection limitation period ends, add each day on which one or more of the following holds: (a) collection is postponed under s. 315(3), (b) the Minister has accepted and holds security in lieu of payment, (c) the person (if resident in Canada on the s. 313(2.2)(a) date) is non-resident, or (d) Ministerial collection action is restricted or not permitted under the Bankruptcy and Insolvency Act, Companies' Creditors Arrangement Act, or Farm Debt Mediation Act. Non-resident (s. 123(1)) and the three insolvency Acts are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d6, and_assoc]

end rule_ETA_313_2_d6

namespace rule_ETA_313_2_d7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Her Majesty in right of Canada" = true ∧
    x.premise "the claim arises because the Minister collected a tax debt after an applicable limitation period ended and before March 4, 2004" = true ∧
    x.candidate "Despite any law of Canada or a province, Her Majesty in right of Canada is not liable for any claim arising because the Minister collected a tax debt after the end of any applicable collection limitation period and before March 4, 2004. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d7, and_assoc]

end rule_ETA_313_2_d7

namespace rule_ETA_313_2_d8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an order or judgment was made after March 3, 2004 declaring the tax debt not payable/remittable or ordering reimbursement because a prior limitation period ended before royal assent" = true ∧
    x.candidate "Despite any order or judgment made after March 3, 2004 declaring a tax debt not payable or remittable or ordering reimbursement because a collection limitation period ended before royal assent to any measure giving effect to section 313, the tax debt is deemed to have become payable or remittable on March 4, 2004. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_2_d8, and_assoc]

end rule_ETA_313_2_d8

namespace rule_ETA_313_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a judgment is obtained (including a certificate registered under section 316) for an amount payable or remittable under Part IX" = true ∧
    x.premise "there is a failure to pay the judgment debt" = true ∧
    x.candidate "Where a judgment is obtained for tax, net tax, penalty, interest, or another amount payable or remittable under Part IX (including a s. 316 registered certificate), Part IX interest provisions apply with necessary modifications to failure to pay the judgment debt, and the interest is recoverable in like manner as the judgment debt. Tax and net tax (s. 123(1)) are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_3, and_assoc]

end rule_ETA_313_3

namespace rule_ETA_313_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an amount is payable to Her Majesty in right of Canada under a court order, judgment, or award for litigation costs relating to a Part IX matter" = true ∧
    x.candidate "Where an amount is payable by a person to Her Majesty in right of Canada under a court order, judgment, or award for litigation costs relating to a Part IX matter, subsections 314(1) and (3) and sections 316 to 322 apply as if the amount were a debt owing on account of tax payable under Part IX. Sections 321-322 live in eta-admin-collection-liability. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_313_4, and_assoc]

end rule_ETA_313_4

namespace rule_ETA_314_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_314_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister considers accepting security advisable in the particular case" = true ∧
    x.premise "the security is in an amount and form satisfactory to the Minister" = true ∧
    x.invoked "The Minister may, if the Minister considers it advisable in a particular case, accept security in an amount and form satisfactory to the Minister for payment of any amount that is or may become remittable or payable under Part IX. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_314_1, and_assoc]

end rule_ETA_314_1

namespace rule_ETA_314_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_314_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a person objects to or appeals from an assessment" = true ∧
    x.premise "security is furnished by or on behalf of the person for payment of an amount in controversy" = true ∧
    x.premise "the security is in an amount and form satisfactory to the Minister" = true ∧
    x.performed "Where a person objects to or appeals from an assessment, the Minister shall accept security, in an amount and form satisfactory to the Minister, furnished by or on behalf of the person for payment of any amount in controversy. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_314_2, and_assoc]

end rule_ETA_314_2

namespace rule_ETA_314_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_314_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "security was furnished under section 314 by or on behalf of the requesting person" = true ∧
    x.premise "the person requests in writing that the Minister surrender all or part of the security" = true ∧
    x.premise "surrender is required only to the extent the security value exceeds the secured amount at the time the request is received by the Minister" = true ∧
    x.performed "Where a person who furnished security (or on whose behalf it was furnished) under section 314 requests in writing surrender of the security or part of it, the Minister shall surrender the security to the extent that its value exceeds, when the request is received, the tax, net tax, penalty, interest, or other amount for which the security was furnished. Formula encodes max(0, securityValue - securedAmount). Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_314_3, and_assoc]

end rule_ETA_314_3

namespace rule_ETA_315_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_315_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the collection action is under sections 316 to 321 in respect of an amount that may be assessed under Part IX" = true ∧
    x.premise "carve-out 1: does not apply to interest" = true ∧
    x.premise "carve-out 2: prohibited unless the amount has been assessed" = true ∧
    x.defeats "interest" = false ∧
    x.defeats "amount has been assessed" = false ∧
    x.performed "The Minister may not take collection action under sections 316 to 321 for an assessable Part IX amount, other than interest, unless the amount has been assessed. Bilingual note (R. v. Daoust): English carves out 'other than interest' from the covered amounts, whereas French carves out 'outre exiger des intérêts' (demanding interest) from the prohibited actions; the shared meaning leaves statutory interest collection outside the prior-assessment bar. Section 321 lives in eta-admin-collection-liability. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_315_1, and_assoc]

end rule_ETA_315_1

namespace rule_ETA_315_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_315_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person to whom the Minister sends a notice of assessment" = true ∧
    x.premise "the Minister sends a notice of assessment to the person" = true ∧
    x.premise "an assessed amount remains unpaid at that time" = true ∧
    x.performed "If the Minister sends a notice of assessment to a person, any assessed amount then remaining unpaid is payable forthwith by the person to the Receiver General. Receiver General is an external named gap. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_315_2, and_assoc]

end rule_ETA_315_2

namespace rule_ETA_315_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_315_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an assessed amount (or part of it) is the subject of a dispute between the Minister and the person" = true ∧
    x.premise "postponement is subject to any terms and conditions stipulated by the Minister" = true ∧
    x.defeats "terms and conditions stipulated by the Minister" = false ∧
    x.invoked "The Minister may, subject to such terms and conditions as the Minister may stipulate, postpone collection action against a person in respect of all or part of any assessed amount that is the subject of a dispute between the Minister and the person. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_315_3, and_assoc]

end rule_ETA_315_3

namespace rule_ETA_316_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the amount (or part) is payable or remittable under Part IX and has not been paid or remitted as and when required" = true ∧
    x.invoked "Any tax, net tax, penalty, interest, or other Part IX amount (or part of it) payable or remittable by a person (referred to in s. 316 as the 'debtor') that has not been paid or remitted as and when required under Part IX may be certified by the Minister as an amount payable by the debtor. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_1, and_assoc]

end rule_ETA_316_1

namespace rule_ETA_316_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Federal Court" = true ∧
    x.premise "a certificate made under subsection 316(1) is produced to the Federal Court" = true ∧
    x.performed "On production to the Federal Court, a section 316(1) certificate shall be registered in the Court and then has the same effect, and all proceedings may be taken on it, as if it were a Federal Court judgment against the debtor for the certified amount plus Part IX interest and penalty to the day of payment; for those proceedings, it is deemed a judgment of the Court for a debt due to Her Majesty and enforceable as such. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_2, and_assoc]

end rule_ETA_316_2

namespace rule_ETA_316_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the costs and charges are reasonable and were incurred or paid for registering a s. 316(1) certificate or collecting the certified amount" = true ∧
    x.candidate "All reasonable costs and charges incurred or paid in respect of Federal Court registration of a subsection 316(1) certificate or proceedings to collect the certified amount are recoverable in like manner as if they had been included in the amount certified when registered. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_3, and_assoc]

end rule_ETA_316_3

namespace rule_ETA_316_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown or any person filing, registering, or recording a memorial" = true ∧
    x.premise "a certificate has been registered under subsection 316(2)" = true ∧
    x.premise "filing, registration, or recording follows provincial law for superior court judgments (para. (a)) or provincial Crown debts (para. (b))" = true ∧
    x.invoked "A Federal Court document evidencing a registered s. 316(2) certificate, a Federal Court writ issued under it, or a notification of either (called a 'memorial' / FR 'extrait' in s. 316) may be filed, registered, or recorded in a province to create a charge, lien, priority, or binding interest on property or property interests held by the debtor in the province in the same manner as a provincial superior court judgment document or provincial Crown debt document under provincial law. Provincial registry laws are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_4, and_assoc]

end rule_ETA_316_4

namespace rule_ETA_316_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a memorial has been filed, registered, or otherwise recorded under subsection 316(4)" = true ∧
    x.candidate "When a memorial is filed, registered, or recorded under subsection 316(4), a charge, lien, priority, or binding interest is created on (or otherwise binds) the debtor's property or property interest in the province as if it were a paragraph 316(4)(a) judgment or (4)(b) Crown debt document, subordinate to any prior charge, lien, priority, or binding interest for which all steps necessary to make it effective against other creditors were taken before the memorial was filed, registered, or recorded. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_5, and_assoc]

end rule_ETA_316_5

namespace rule_ETA_316_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a memorial is filed, registered, or otherwise recorded in a province under subsection 316(4)" = true ∧
    x.premise "where provincial law requires a provincial superior court/judge/official order, consent, or ruling, a like one may be made or given by the Federal Court or its judge or official" = true ∧
    x.defeats "provincial superior court order/consent/ruling requirement" = false ∧
    x.invoked "Where a memorial is filed, registered, or recorded in a province under s. 316(4), proceedings may be taken in the province—including enforcement of amount/interest/penalty/costs (a), renewal/prolongation (b), cancellation/withdrawal (c), or postponement in favour of another interest (d)—as if it were a para. 316(4)(a) or (4)(b) document, except that any order, consent, or ruling required by provincial law from a provincial superior court, judge, or official may instead be made or given by the Federal Court, its judge, or its official with the same effect. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_6, and_assoc]

end rule_ETA_316_6

namespace rule_ETA_316_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an official in a provincial land, personal property, or other registry system or person controlling access" = true ∧
    x.premise "a memorial or related s. 316(6) document is presented for filing/registration/recording to a provincial registry official (para. (a)) or access is sought for that purpose (para. (b))" = true ∧
    x.premise "for documents issued by the Federal Court or signed/certified by a Federal Court judge or official, provincial accompanying-evidence requirements are deemed satisfied" = true ∧
    x.defeats "provincial accompanying affidavit/declaration/evidence requirement" = false ∧
    x.performed "When a memorial or related s. 316(6) document is presented to a provincial registry official, or access is sought to make the filing, registration, or recording, it shall be accepted or access granted as if it were a para. 316(4)(a) or (4)(b) document, except that if issued by the Federal Court or signed/certified by its judge or official, any affidavit, declaration, or other accompanying evidence required by provincial law is deemed provided. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_7, and_assoc]

end rule_ETA_316_7

namespace rule_ETA_316_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a sheriff or other person" = true ∧
    x.premise "the act is selling, disposing of, publishing notice of, or advertising a sale/disposition of property pursuant to s. 316(1) collection process or charge" = true ∧
    x.premise "carve-out: prohibited without the written consent of the Minister (subsequent consent operates retroactively)" = true ∧
    x.performed "Despite any law of Canada or a province, a sheriff or other person shall not, without the Minister's written consent, sell or otherwise dispose of property, or publish notice or advertise a sale or disposition, pursuant to any process issued (EN: 'any process issued'; FR: 'l'émission d'un bref' [writ] — bilingual divergence flagged under R. v. Daoust for adjudication between wider English enforcement process and narrower French writ) or charge, lien, priority, or binding interest created to collect a s. 316(1) certified amount, interest, penalty, or costs; if consent is subsequently given, affected property is retroactively bound, seized, attached, or charged as if consent had been given when the process/writ was issued or the interest created. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_8, and_assoc]

end rule_ETA_316_8

namespace rule_ETA_316_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a sheriff or other person" = true ∧
    x.premise "required information cannot be set out in a minute, notice, or document because of subsection 316(8) lacking Ministerial written consent" = true ∧
    x.performed "Where information required to be set out by a sheriff or other person in a minute, notice, or document cannot be set out because of subsection 316(8) without the Minister's written consent, the sheriff or other person must complete it to the extent possible without that information and, once consent is given, complete a further minute, notice, or document setting out all the information; having complied, they are deemed to have complied with the requiring Act, regulation, or rule. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_9, and_assoc]

end rule_ETA_316_9

namespace rule_ETA_316_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a sheriff or other person" = true ∧
    x.premise "the sheriff or other person is unable because of subsection 316(8) or (9) to comply with a law or rule of court" = true ∧
    x.premise "a judge of the Federal Court makes an order on an ex parte application by the Minister to give effect to the proceeding or interest" = true ∧
    x.performed "A sheriff or other person unable because of subsection 316(8) or (9) to comply with any law or rule of court is bound by any order made by a Federal Court judge on an ex parte application by the Minister to give effect to the proceeding, charge, lien, priority, or binding interest. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_10, and_assoc]

end rule_ETA_316_10

namespace rule_ETA_316_10_d1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_10_d1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a charge, lien, priority, or binding interest created under subsection 316(5) via a subsection 316(4) memorial is registered in accordance with subsection 87(1) of the Bankruptcy and Insolvency Act" = true ∧
    x.defeats "Bankruptcy and Insolvency Act s. 87(2)" = false ∧
    x.candidate "When a charge, lien, priority, or binding interest created under s. 316(5) by filing, registering, or recording a s. 316(4) memorial is registered in accordance with Bankruptcy and Insolvency Act subsection 87(1), it is deemed (a) a claim secured by a security that, subject to BIA s. 87(2), ranks as a secured claim under the BIA, and (b) a claim referred to in BIA paragraph 86(2)(a). BIA ss. 86(2)(a) and 87(1)-(2) are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_10_d1, and_assoc]

end rule_ETA_316_10_d1

namespace rule_ETA_316_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister, the Federal Court, or an issuer of a certificate, memorial, writ, or collection document" = true ∧
    x.invoked "Notwithstanding any law of Canada or a province, in any s. 316(1) certificate, memorial, writ, or collection document, it is sufficient for all purposes (a) to state the aggregate amount payable without itemizing separate amounts, and (b) to refer to interest and penalty rates generally as (i) prescribed Part IX interest on amounts payable to the Receiver General without indicating specific rates for separate amounts or particular periods, or (ii) a penalty under section 280.1 on amounts payable to the Receiver General. Section 280.1 lives in eta-admin-return-interest." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_316_11, and_assoc]

end rule_ETA_316_11

namespace rule_ETA_317_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister has knowledge or suspects that the particular person is, or will be within one year, liable to make a payment to a tax debtor" = true ∧
    x.premise "requirement is made by notice in writing" = true ∧
    x.invoked "If the Minister has knowledge or suspects that a particular person is, or will be within one year (FR: 'dans les douze mois'), liable to make a payment to a person liable to pay or remit a Part IX amount (called 'tax debtor' in ss. 317(1),(2),(3),(6),(11)), the Minister may by written notice require the particular person to pay the moneys otherwise payable (in whole or part) to the Receiver General without delay if payable immediately, or otherwise as and when they become payable. Section 317(4) is repealed and carries no rule. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_1, and_assoc]

end rule_ETA_317_1

namespace rule_ETA_317_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister has knowledge or suspects that within 90 days either paragraph (a) (secured institution loan/advance/payment) or paragraph (b) (non-institution loan/advance/payment to a tax debtor whom the Minister also knows or suspects is/was/will within 90 days be employed or engaged to provide services or property, or is not dealing at arm's length with a corporate counterparty) will occur" = true ∧
    x.premise "requirement is made by notice in writing" = true ∧
    x.invoked "Without limiting the generality of subsection 317(1), where the Minister has knowledge or suspects that within 90 days (a) a bank, credit union, trust company, or similar institution will loan/advance moneys to, or pay on behalf of or on a negotiable instrument of, a tax debtor indebted to it who granted security, or (b) a non-institution person will loan/advance/pay on behalf of a tax debtor whom the Minister knows or suspects is/was/will within 90 days be employed or engaged to provide services or property to that person, or (for a corporation) does not deal at arm's length with it, the Minister may by written notice require payment to the Receiver General; moneys paid are deemed loaned, advanced, or paid to the tax debtor. Arm's length (s. 126) is an external named gap. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_2, and_assoc]

end rule_ETA_317_2

namespace rule_ETA_317_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister has knowledge or suspects the particular person is or will become within one year liable to make a payment to a tax debtor (para. (a)) or to a secured creditor via a security interest (para. (b))" = true ∧
    x.premise "requirement is made by notice in writing" = true ∧
    x.premise "Crown property vesting and super-priority apply on receipt of the notice to the extent of the tax debtor's liability as assessed by the Minister, excluding override of the Bankruptcy and Insolvency Act" = true ∧
    x.defeats "Bankruptcy and Insolvency Act" = false ∧
    x.invoked "Despite any other provision of Part IX, any other federal enactment other than the Bankruptcy and Insolvency Act, any provincial enactment, or any law, if the Minister has knowledge or suspects a particular person is or will become within one year (FR: 'dans les douze mois') liable to pay (a) a tax debtor or (b) a secured creditor entitled by a security interest to payment otherwise payable to the tax debtor, the Minister may by written notice require payment to the Receiver General; on receipt of the notice, the required moneys become Crown property despite any security interest to the extent of the assessed liability and must be paid in priority to any such security interest. Bankruptcy and Insolvency Act and security interest are external named gaps. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_3, and_assoc]

end rule_ETA_317_3

namespace rule_ETA_317_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "moneys were paid as required under section 317 and the Minister issued a receipt" = true ∧
    x.candidate "A receipt issued by the Minister for moneys paid as required under section 317 is a good and sufficient discharge of the original liability to the extent of the payment. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_5, and_assoc]

end rule_ETA_317_5

namespace rule_ETA_317_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the Minister required payment under section 317 out of interest, rent, remuneration, a dividend, an annuity, or other periodic payment payable to a tax debtor" = true ∧
    x.premise "the tax debtor's Part IX liability has not yet been satisfied" = true ∧
    x.defeats "317(1)" = false ∧
    x.defeats "317(3)" = false ∧
    x.candidate "Where the Minister has under section 317 required a person to pay to the Receiver General moneys otherwise payable to a tax debtor as interest, rent, remuneration, a dividend, an annuity, or other periodic payment, the requirement applies to all such payments until the Part IX liability is satisfied and requires payment out of each payment of the amount stipulated in the Minister's written notice. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_6, and_assoc]

end rule_ETA_317_6

namespace rule_ETA_317_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to comply with a subsection 317(1), (3), or (6) requirement" = true ∧
    x.premise "the person fails to comply with a requirement under subsection 317(1), (3), or (6)" = true ∧
    x.performed "Every person who fails to comply with a requirement under subsection 317(1), (3), or (6) is liable to pay to Her Majesty in right of Canada an amount equal to the amount the person was required under that subsection to pay to the Receiver General. Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_7, and_assoc]

end rule_ETA_317_7

namespace rule_ETA_317_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an institution or person that fails to comply with a subsection 317(2) requirement" = true ∧
    x.premise "the institution or person fails to comply with a requirement under subsection 317(2) with respect to moneys to be loaned, advanced, or paid" = true ∧
    x.performed "Every institution or person that fails to comply with a subsection 317(2) requirement regarding moneys to be loaned, advanced, or paid is liable to pay to Her Majesty in right of Canada the lesser of (a) the aggregate of moneys so loaned, advanced, or paid and (b) the amount required under subsection 317(2) to be paid to the Receiver General. Formula encodes lesser(aggregateLoanedAdvancedPaid, requiredPaymentAmount). Prose conditions are marked debt under Design Plan v2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_8, and_assoc]

end rule_ETA_317_8

namespace rule_ETA_317_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an amount is payable by the person to the Receiver General under section 317" = true ∧
    x.premise "sections 296 to 311 apply once the Minister sends a notice of assessment" = true ∧
    x.invoked "The Minister may assess any person for any amount payable by the person to the Receiver General under section 317, and where the Minister sends a notice of assessment, sections 296 to 311 apply with such modifications as the circumstances require. Sections 296-300 live in eta-admin-assessments and ss. 301-311 in eta-admin-objections-appeals. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_9, and_assoc]

end rule_ETA_317_9

namespace rule_ETA_317_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "more than four years have elapsed since the person received the Minister's notice requiring payment" = true ∧
    x.performed "An assessment of an amount payable under section 317 by a person to the Receiver General shall not be made more than four years after the Minister's notice requiring payment was received by the person. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_10, and_assoc]

end rule_ETA_317_10

namespace rule_ETA_317_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the payment to the Receiver General is made pursuant to a section 317 notice or a subsection 317(9) assessment" = true ∧
    x.candidate "If a person pays to the Receiver General an amount otherwise payable to or on behalf of a tax debtor pursuant to a section 317 notice or a subsection 317(9) assessment, the person is deemed for all purposes to have paid the amount to or on behalf of the tax debtor. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_11, and_assoc]

end rule_ETA_317_11

namespace rule_ETA_317_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Provisions of Part IX requiring a person, upon Ministerial requirement, to pay to the Receiver General an amount otherwise lent, advanced, or paid to a Part IX debtor or their secured creditor apply to Her Majesty in right of a province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_317_12, and_assoc]

end rule_ETA_317_12

namespace rule_ETA_318

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_318 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the person is indebted to Her Majesty in right of Canada under Part IX" = true ∧
    x.premise "an amount is or may become payable to that person by Her Majesty in right of Canada" = true ∧
    x.invoked "Where a person is indebted to Her Majesty in right of Canada under Part IX, the Minister may require retention by way of deduction or set-off of a specified amount out of any amount that may be or become payable to that person by Her Majesty in right of Canada. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_318, and_assoc]

end rule_ETA_318

namespace rule_ETA_319

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_319 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the acquisition is for collecting Part IX debts owed by the person to Her Majesty in right of Canada" = true ∧
    x.premise "the property interest is one the Minister has a right to acquire in legal proceedings or under a court order, or is offered for sale or redemption" = true ∧
    x.invoked "For collecting Part IX debts owed by a person to Her Majesty in right of Canada, the Minister may purchase or otherwise acquire any interest in the person's property that the Minister has a right to acquire in legal proceedings or under a court order or that is offered for sale or redemption, and may dispose of any acquired interest in a manner the Minister considers reasonable. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_319, and_assoc]

end rule_ETA_319

namespace rule_ETA_320_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_320_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister has knowledge or suspects the particular person holds moneys seized by a police officer in administering or enforcing Canadian criminal law from a tax debtor" = true ∧
    x.premise "the moneys are restorable to the tax debtor" = true ∧
    x.premise "requirement is made in writing" = true ∧
    x.invoked "If the Minister has knowledge or suspects that a particular person is holding moneys seized by a police officer in administering or enforcing Canadian criminal law from a person liable to make a Part IX payment (called 'tax debtor' in s. 320) that are restorable to the tax debtor, the Minister may in writing require the particular person to turn over all or part of those moneys to the Receiver General on account of the Part IX liability. Police officer is plain meaning / external. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_320_1, and_assoc]

end rule_ETA_320_1

namespace rule_ETA_320_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_320_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "moneys were turned over as required under subsection 320(1) and the Minister issued a receipt" = true ∧
    x.candidate "A receipt issued by the Minister for moneys turned over as required under subsection 320(1) is a good and sufficient discharge of the requirement to restore the moneys to the tax debtor to the extent of the amount turned over. Prose conditions are marked debt under Design Plan v2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionCore.rule_ETA_320_2, and_assoc]

end rule_ETA_320_2

end CaLaw.Semantics.NextOtherEtaAdminCollectionCore
