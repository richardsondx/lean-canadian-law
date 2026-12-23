import CaLaw.Rules.EtaAdminCollectionLiability
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminCollectionLiability
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_321_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a person fails to pay an amount as required under Part IX" = true ∧
    x.premise "to issue the certificate of failure and direct seizure, the Minister has given thirty days notice by registered or certified mail to the person's latest known address and the person fails to make the payment before the expiration of the thirty days" = true ∧
    x.invoked "Where a person fails to pay an amount required under Part IX, the Minister may give 30 days' notice by registered or certified mail to the person's latest known address of intention to direct seizure and sale of goods and chattels, and if unpaid before the 30 days expire, may issue a certificate of failure and direct seizure. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_1, and_assoc]

end rule_ETA_321_1

namespace rule_ETA_321_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "property has been seized under section 321" = true ∧
    x.premise "for sale by public auction, the owner does not pay the amount due together with all expenses within the ten days" = true ∧
    x.performed "Property seized under section 321 must be kept for 10 days at the owner's expense and risk and, if the owner does not pay the amount due and all expenses within those 10 days, must be sold by public auction. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_2, and_assoc]

end rule_ETA_321_2

namespace rule_ETA_321_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a sale of seized property is to occur under subsection 321(2)" = true ∧
    x.premise "the property does not consist of perishable goods" = true ∧
    x.defeats "perishable goods" = false ∧
    x.performed "Except for perishable goods, notice of a public auction sale under subsection 321(2) setting out its time, place, and a general description of the property must be published at least once in one or more newspapers of general local circulation a reasonable time before the sale. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_3, and_assoc]

end rule_ETA_321_3

namespace rule_ETA_321_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a surplus results from a sale referred to in subsection 321(2) after deduction of the amount owing and all expenses" = true ∧
    x.performed "Any surplus from a sale under subsection 321(2), after deducting the amount owing and all expenses, must be paid or returned to the owner of the seized property. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_4, and_assoc]

end rule_ETA_321_4

namespace rule_ETA_321_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person in default" = true ∧
    x.premise "the goods and chattels of the person in default would be exempt from seizure under a writ of execution issued out of a superior court of the province in which the seizure is made" = true ∧
    x.defeats "321" = false ∧
    x.candidate "Goods and chattels of a person in default that would be exempt from seizure under a writ of execution issued by a superior court of the province of seizure are exempt from seizure under section 321. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_321_5, and_assoc]

end rule_ETA_321_5

namespace rule_ETA_322_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister (and the person demanded to pay)" = true ∧
    x.premise "the Minister suspects that a person has left or is about to leave Canada" = true ∧
    x.premise "notice of demand is served personally or sent by registered mail addressed to the person's latest known address before the day otherwise fixed for payment" = true ∧
    x.invoked "If the Minister suspects a person has left or is about to leave Canada, the Minister may before the day otherwise fixed for payment, by personal service or registered mail to the latest known address, demand payment of any amount for which the person is liable under Part IX or would be so liable if the time for payment had arrived, and that amount must be paid without delay despite any other provision of Part IX. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1, and_assoc]

end rule_ETA_322_1

namespace rule_ETA_322_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a person fails to pay an amount as required under subsection 322(1)" = true ∧
    x.invoked "If a person fails to pay an amount as required under subsection 322(1), the Minister may direct seizure of the person's goods and chattels, and subsections 321(2) to (5) apply with any necessary modifications. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_2, and_assoc]

end rule_ETA_322_2

namespace rule_ETA_322_1_1_AP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_AP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 322.1, 'assessed period' in respect of a subsection 322.1(2) authorization relating to a particular reporting period means: (a) if the hearing date is before the last day of the particular reporting period, the period from its first day to the assessment date; and (b) otherwise, the particular reporting period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_AP, and_assoc]

end rule_ETA_322_1_1_AP

namespace rule_ETA_322_1_1_AD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_AD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 322.1, 'assessment date' in respect of a subsection 322.1(2) authorization means the day immediately before the hearing date." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_AD, and_assoc]

end rule_ETA_322_1_1_AD

namespace rule_ETA_322_1_1_HD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_HD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 322.1, 'hearing date' in respect of a subsection 322.1(2) authorization means the day on which a judge hears the application for the authorization." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_HD, and_assoc]

end rule_ETA_322_1_1_HD

namespace rule_ETA_322_1_1_J

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_J x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 322.1, 'judge' means a judge of a superior court of a province or a judge of the Federal Court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_1_J, and_assoc]

end rule_ETA_322_1_1_J

namespace rule_ETA_322_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "the Minister makes an ex parte application relating to a particular reporting period of a person" = true ∧
    x.premise "the judge is satisfied that there are reasonable grounds to believe that the net tax for the period, determined without reference to section 322.1, would be a positive amount and that collection of all or any part of that net tax would be jeopardized by a delay in its collection" = true ∧
    x.performed "On ex parte application by the Minister relating to a person's particular reporting period, if satisfied there are reasonable grounds to believe net tax for the period (determined without reference to s. 322.1) would be positive and delay would jeopardize collection of all or part of it, the judge must on reasonable terms authorize the Minister without delay to assess net tax for the assessed period under s. 322.1(3) and take any action under ss. 316 to 321. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_2, and_assoc]

end rule_ETA_322_1_2

namespace rule_ETA_322_1_3A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of an application relating to a particular reporting period of a person" = true ∧
    x.premise "the hearing date is before the last day of the particular reporting period" = true ∧
    x.premise "for subparagraph (ii), the particular reporting period is a fiscal year" = true ∧
    x.candidate "Where a subsection 322.1(2) authorization is granted and the hearing date precedes the last day of the particular reporting period: (i) the assessed period and the period from the hearing date to the end of the fiscal quarter (if a fiscal year) or the end of the particular period are each deemed a separate reporting period; and (ii) if the particular period is a fiscal year, the person is deemed to have made a s. 247 quarterly reporting election effective the next fiscal quarter, and s. 237 applies to the assessed period as if it were determined under s. 248(3). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3A, and_assoc]

end rule_ETA_322_1_3A

namespace rule_ETA_322_1_3B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of an application relating to a particular reporting period of a person" = true ∧
    x.candidate "Where a subsection 322.1(2) authorization is granted, the day on or before which the person must file a Division V return for the assessed period is deemed to be the hearing date. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3B, and_assoc]

end rule_ETA_322_1_3B

namespace rule_ETA_322_1_3C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of an application relating to a particular reporting period of a person" = true ∧
    x.candidate "Where a subsection 322.1(2) authorization is granted, the net tax for the assessed period is deemed equal to what it would be if on the assessment date the person claimed in a Division V return all input tax credits and net tax deductions the person would be entitled to claim on that day. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3C, and_assoc]

end rule_ETA_322_1_3C

namespace rule_ETA_322_1_3D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of an application relating to a particular reporting period of a person" = true ∧
    x.candidate "Where a subsection 322.1(2) authorization is granted, the net tax for the assessed period is deemed to have become due to the Receiver General on the hearing date. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3D, and_assoc]

end rule_ETA_322_1_3D

namespace rule_ETA_322_1_3E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of an application relating to a particular reporting period of a person" = true ∧
    x.premise "in assessing the net tax for the assessed period, the Minister takes into account an amount that the person would be entitled to claim as an input tax credit or a deduction in determining the net tax" = true ∧
    x.candidate "Where a subsection 322.1(2) authorization is granted and in assessing net tax for the assessed period the Minister takes into account an eligible input tax credit or net tax deduction, the person is deemed to have claimed that amount in a Division V return for the assessed period. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3E, and_assoc]

end rule_ETA_322_1_3E

namespace rule_ETA_322_1_3F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of an application relating to a particular reporting period of a person" = true ∧
    x.candidate "Where a subsection 322.1(2) authorization is granted, sections 280, 280.1 and 284 apply as if the net tax for the assessed period were not required to be remitted, and the return were not required to be filed, until the last day of the subsection 322.1(9) review period. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_3F, and_assoc]

end rule_ETA_322_1_3F

namespace rule_ETA_322_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a deponent or applicant" = true ∧
    x.premise "the affidavit is filed in the context of an application under section 322.1" = true ∧
    x.premise "where statements are based on belief, the affidavit includes the grounds for that belief" = true ∧
    x.invoked "Statements in an affidavit filed in a section 322.1 application may be based on belief, provided the affidavit includes the grounds for that belief. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_4, and_assoc]

end rule_ETA_322_1_4

namespace rule_ETA_322_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an authorization is granted under subsection 322.1(2) in respect of a person" = true ∧
    x.premise "the 72-hour deadline applies unless the judge orders service at some other time specified in the authorization" = true ∧
    x.defeats "a judge's order specifying another service time in the authorization" = false ∧
    x.performed "The Minister must serve a subsection 322.1(2) authorization on the person within 72 hours after it is granted, except if the judge orders service at another time specified in the authorization, and must serve a notice of assessment for the assessed period together with the authorization. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_5, and_assoc]

end rule_ETA_322_1_5

namespace rule_ETA_322_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "service is being effected for the purpose of subsection 322.1(5)" = true ∧
    x.performed "For subsection 322.1(5), service on a person must be effected by personal service or in accordance with the directions of a judge. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_6, and_assoc]

end rule_ETA_322_1_6

namespace rule_ETA_322_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "service cannot reasonably be effected as and when required under section 322.1" = true ∧
    x.invoked "If service cannot reasonably be effected as and when required under section 322.1, the Minister may, as soon as practicable, apply to a judge for further direction. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_7, and_assoc]

end rule_ETA_322_1_7

namespace rule_ETA_322_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person in respect of whom an authorization is granted" = true ∧
    x.premise "a judge of a court has granted an authorization under subsection 322.1(2) in respect of the person" = true ∧
    x.premise "the person gives six clear days notice to the Deputy Attorney General of Canada" = true ∧
    x.invoked "Where a judge of a court has granted a subsection 322.1(2) authorization, the person may, on six clear days' notice to the Deputy Attorney General of Canada, apply to a judge of the court to review the authorization. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_8, and_assoc]

end rule_ETA_322_1_8

namespace rule_ETA_322_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person applying under subsection 322.1(8)" = true ∧
    x.premise "the application is made within 30 days after the day on which the authorization was served in accordance with section 322.1, or within such further time as a judge allows on being satisfied that the application was made as soon as practicable" = true ∧
    x.candidate "An application under subsection 322.1(8) to review an authorization must be made within 30 days after the day the authorization was served under section 322.1, or within such further time as a judge allows on being satisfied it was made as soon as practicable. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_9, and_assoc]

end rule_ETA_322_1_9

namespace rule_ETA_322_1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "the person applies for the review application under subsection 322.1(8) to be heard in private" = true ∧
    x.premise "the person establishes to the satisfaction of the judge that the circumstances of the case justify proceedings heard in private" = true ∧
    x.invoked "A review application under subsection 322.1(8) may, on the person's application, be heard in private if the person establishes to the judge's satisfaction that the circumstances justify it. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_10, and_assoc]

end rule_ETA_322_1_10

namespace rule_ETA_322_1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "a review application under subsection 322.1(8) is before the judge" = true ∧
    x.performed "On a review application under subsection 322.1(8), the judge must determine the question summarily and may confirm, vary or set aside the authorization and make any other appropriate order. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_11, and_assoc]

end rule_ETA_322_1_11

namespace rule_ETA_322_1_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an authorization is set aside under subsection 322.1(11)" = true ∧
    x.defeats "322.1(3)" = false ∧
    x.candidate "If an authorization is set aside under subsection 322.1(11), subsection 322.1(3) does not apply in respect of the authorization and any assessment made as a result of it is deemed void. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_12, and_assoc]

end rule_ETA_322_1_12

namespace rule_ETA_322_1_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "a question arises as to the course to be followed in connection with anything done or being done under section 322.1" = true ∧
    x.premise "there is no relevant direction in section 322.1" = true ∧
    x.invoked "Where any question arises as to the course to be followed under section 322.1 and there is no relevant direction in the section, a judge may give such direction as the judge considers appropriate. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_13, and_assoc]

end rule_ETA_322_1_13

namespace rule_ETA_322_1_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any party" = true ∧
    x.performed "No appeal lies from an order of a judge made under subsection 322.1(11)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_322_1_14, and_assoc]

end rule_ETA_322_1_14

namespace rule_ETA_323_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the directors of a corporation" = true ∧
    x.premise "a corporation fails to remit an amount of net tax as required under subsection 228(2) or (2.3) or fails to pay an amount as required under section 230.1 that was paid to, or applied to the liability of, the corporation as a net tax refund" = true ∧
    x.premise "the person was a director of the corporation at the time the corporation was required to remit or pay the amount" = true ∧
    x.performed "If a corporation fails to remit net tax under subsection 228(2) or (2.3) or to pay an amount under section 230.1 paid or applied as a net tax refund, the directors at the time the corporation was required to remit or pay are jointly and severally, or solidarily, liable with the corporation to pay the amount and any related interest or penalties. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_1, and_assoc]

end rule_ETA_323_1

namespace rule_ETA_323_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a director of a corporation" = true ∧
    x.premise "one of paragraphs 323(2)(a) (unsatisfied Federal Court execution under s. 316), 323(2)(b) (claim proved within six months of liquidation/dissolution), or 323(2)(c) (claim proved within six months of BIA assignment or bankruptcy order) is satisfied" = true ∧
    x.defeats "323(1)" = false ∧
    x.candidate "A director is not liable under subsection 323(1) unless: (a) a section 316 Federal Court certificate is registered and execution is returned unsatisfied in whole or in part; (b) the corporation has commenced liquidation or dissolution or been dissolved and a claim is proved within 6 months after the earlier of commencement or dissolution; or (c) the corporation made an assignment or a bankruptcy order was made under the Bankruptcy and Insolvency Act and a claim is proved within 6 months. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_2, and_assoc]

end rule_ETA_323_2

namespace rule_ETA_323_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a director of a corporation" = true ∧
    x.premise "the director exercised the degree of care, diligence and skill to prevent the failure that a reasonably prudent person would have exercised in comparable circumstances" = true ∧
    x.defeats "323(1)" = false ∧
    x.candidate "A director is not liable for a failure under subsection 323(1) where the director exercised the degree of care, diligence and skill to prevent the failure that a reasonably prudent person would have exercised in comparable circumstances. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_3, and_assoc]

end rule_ETA_323_3

namespace rule_ETA_323_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the person has an amount payable under section 323" = true ∧
    x.premise "for sections 296 to 311 to apply, the Minister sends a notice of assessment" = true ∧
    x.invoked "The Minister may assess any person for any amount payable under section 323, and where the Minister sends a notice of assessment, sections 296 to 311 apply with necessary modifications. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_4, and_assoc]

end rule_ETA_323_4

namespace rule_ETA_323_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "more than two years have elapsed since the person last ceased to be a director of the corporation" = true ∧
    x.performed "An assessment under subsection 323(4) of an amount payable by a director must not be made more than two years after the person last ceased to be a director of the corporation. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_5, and_assoc]

end rule_ETA_323_5

namespace rule_ETA_323_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "execution referred to in paragraph 323(2)(a) has issued" = true ∧
    x.candidate "Where execution under paragraph 323(2)(a) has issued, the amount recoverable from a director is the amount remaining unsatisfied after execution. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_6, and_assoc]

end rule_ETA_323_6

namespace rule_ETA_323_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a director of a corporation (and the Minister)" = true ∧
    x.premise "a director of a corporation pays an amount in respect of a corporation's subsection 323(1) liability that is proved in liquidation, dissolution or bankruptcy proceedings" = true ∧
    x.premise "for assignment of a certificate, a certificate relating to the amount has been registered" = true ∧
    x.invoked "A director who pays an amount in respect of a corporation's subsection 323(1) liability proved in liquidation, dissolution or bankruptcy proceedings is entitled to any preference Her Majesty would have had, and where a certificate is registered, to an assignment of the certificate to the extent of the payment, which the Minister is empowered to make. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_7, and_assoc]

end rule_ETA_323_7

namespace rule_ETA_323_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a director who satisfies a claim under section 323" = true ∧
    x.premise "the director satisfies a claim under section 323" = true ∧
    x.invoked "A director who satisfies a claim under section 323 is entitled to contribution from the other directors who were liable for the claim. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_323_8, and_assoc]

end rule_ETA_323_8

namespace rule_ETA_324_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_324_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "officers, management committee members, or members of an unincorporated body" = true ∧
    x.premise "a person that is not an individual, corporation, partnership, trust or estate (a 'body') is required to pay or remit an amount or do any other thing by or under Part IX or regulations made under Part IX" = true ∧
    x.premise "the tier of liable persons cascades from member-officers (a) to management committee members if there are no such officers (b) to all members if there are neither such officers nor a management committee (c)" = true ∧
    x.performed "Where an unincorporated body (not an individual, corporation, partnership, trust or estate) is required to pay, remit, or do any other thing under Part IX or its regulations, it is the joint and several, or solidary, liability and responsibility of (a) every member of the body holding office as president, chairperson, treasurer, secretary or similar officer, (b) if none, every member of a management committee, or (c) if neither, every member; fulfillment by any such person constitutes compliance. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_324_1, and_assoc]

end rule_ETA_324_1

namespace rule_ETA_324_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_324_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the person is liable for an amount under section 324" = true ∧
    x.premise "for sections 296 to 311 to apply, the Minister sends a notice of assessment" = true ∧
    x.invoked "The Minister may assess any person for any amount for which the person is liable under section 324, and where the Minister sends a notice of assessment, sections 296 to 311 apply with necessary modifications. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_324_2, and_assoc]

end rule_ETA_324_2

namespace rule_ETA_324_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_324_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the assessment is made under subsection 324(2)" = true ∧
    x.premise "for the two-year bar in paragraph 324(3)(c), the person was not grossly negligent in carrying out a Part IX duty of the body and did not make, participate in, assent to or acquiesce in a false statement or omission in a return, application, form, certificate, statement, invoice or answer of the body" = true ∧
    x.defeats "the two-year assessment limitation in paragraph 324(3)(c)" = false ∧
    x.performed "An assessment under subsection 324(2) must not (a) include any amount the body was liable for before the person became jointly and severally, or solidarily, liable, (b) include any amount the body became liable for after the person ceased to be so liable, or (c) be made more than two years after the person ceased to be so liable unless the person was grossly negligent or made, participated in, assented to, or acquiesced in a false statement or omission. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_324_3, and_assoc]

end rule_ETA_324_3

namespace rule_ETA_325_0_1_P

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_0_1_P x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 325, 'property' includes money." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_0_1_P, and_assoc]

end rule_ETA_325_0_1_P

namespace rule_ETA_325_0_1_T

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_0_1_T x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 325, 'transaction' includes an arrangement or event." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_0_1_T, and_assoc]

end rule_ETA_325_0_1_T

namespace rule_ETA_325_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the transferee and transferor" = true ∧
    x.premise "a person transfers property, directly or indirectly, by means of a trust or by any other means, to (a) the transferor's spouse or common-law partner (or an individual who has since become one), (b) an individual under eighteen years of age, or (c) another person with whom the transferor was not dealing at arm's length" = true ∧
    x.performed "Where a person transfers property directly or indirectly to a spouse or common-law partner (or someone who has since become one), an individual under 18 years of age, or a non-arm's length person, the transferee and transferor are jointly and severally, or solidarily, liable under Part IX for the lesser of (d) A - B (excess of property FMV over consideration FMV, less net ITA s. 160(2) assessment) and (e) the transferor's Part IX liabilities for the transfer reporting period and preceding periods plus interest and penalties as of transfer time. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_1, and_assoc]

end rule_ETA_325_1

namespace rule_ETA_325_1_S

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_1_S x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "the liability of the transferor under any provision of this Part" = false ∧
    x.candidate "Nothing in subsection 325(1) limits the liability of the transferor under any provision of Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_1_S, and_assoc]

end rule_ETA_325_1_S

namespace rule_ETA_325_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "325(4)" = false ∧
    x.candidate "For section 325, the fair market value at any time of an undivided interest in a property, expressed as a proportionate interest, is subject to subsection 325(4) deemed equal to the same proportion of the property's fair market value at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_1_1, and_assoc]

end rule_ETA_325_1_1

namespace rule_ETA_325_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an amount is payable by a transferee by reason of section 325" = true ∧
    x.invoked "The Minister may at any time assess a transferee in respect of any amount payable by reason of section 325, and sections 296 to 311 apply with necessary modifications. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_2, and_assoc]

end rule_ETA_325_2

namespace rule_ETA_325_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a transferor and transferee have become jointly and severally, or solidarily, liable by reason of subsection 325(1) in respect of part or all of the transferor's liability under Part IX" = true ∧
    x.candidate "Where a transferor and transferee are jointly and severally, or solidarily, liable under subsection 325(1): (a) a payment by the transferee on account of the transferee's liability discharges their joint liability to the extent of the payment; and (b) a payment by the transferor on account of the transferor's liability discharges the transferee's liability only to the extent it reduces the transferor's liability below the transferee's subsection 325(1) joint liability. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_3, and_assoc]

end rule_ETA_325_3

namespace rule_ETA_325_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an individual transfers property to the individual's spouse or common-law partner under a decree, order or judgment of a competent tribunal or under a written separation agreement" = true ∧
    x.premise "at the time of transfer, the individual and spouse or common-law partner were separated and living apart as a result of the breakdown of their marriage or common-law partnership (as defined in subsection 248(1) of the Income Tax Act)" = true ∧
    x.candidate "Despite subsection 325(1), where an individual transfers property to a spouse or common-law partner under a decree, order or judgment of a competent tribunal or a written separation agreement while separated and living apart due to marriage or common-law partnership breakdown (ITA s. 248(1)), the property's fair market value at that time is deemed nil for paragraph 325(1)(d). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_4, and_assoc]

end rule_ETA_325_4

namespace rule_ETA_325_4_S

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_4_S x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "the liability of the individual under any provision of this Part" = false ∧
    x.candidate "Nothing in subsection 325(4) limits the liability of the transferring individual under any provision of Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_4_S, and_assoc]

end rule_ETA_325_4_S

namespace rule_ETA_325_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a person transfers property to another person as part of a transaction or series of transactions" = true ∧
    x.premise "the transferor and transferee do not deal at arm's length at any time during the period beginning immediately prior to and ending immediately after the transaction or series of transactions" = true ∧
    x.premise "it is reasonable to conclude that one of the purposes of undertaking or arranging the transaction or series of transactions is to avoid joint and several, or solidary, liability under section 325 for an amount payable or remittable under Part IX" = true ∧
    x.candidate "For section 325, where a person transfers property as part of a transaction or series of transactions, the transferor is deemed not to deal at arm's length with the transferee at transfer time if they do not deal at arm's length at any time from immediately prior to immediately after the transaction or series and it is reasonable to conclude one purpose was avoiding section 325 joint liability. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_5A, and_assoc]

end rule_ETA_325_5A

namespace rule_ETA_325_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a person transfers property to another person as part of a transaction or series of transactions" = true ∧
    x.premise "it is reasonable to conclude that one of the purposes of the transfer of the property is to avoid the payment of a future amount payable under Part IX by the transferor or transferee" = true ∧
    x.candidate "For section 325, where a person transfers property as part of a transaction or series of transactions, an amount the transferor is liable to pay or remit under Part IX (including, for greater certainty, a section 325 liability whether or not assessed under subsection 325(2)) is deemed to have become payable or remittable in the transfer reporting period if it is reasonable to conclude one purpose of the transfer is avoiding payment of a future Part IX amount. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_5B, and_assoc]

end rule_ETA_325_5B

namespace rule_ETA_325_5C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_5C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a person transfers property to another person as part of a transaction or series of transactions" = true ∧
    x.premise "for element B in subparagraph (ii), the consideration is held by the transferor at the relevant lowest-value time and excludes any part cancelled or extinguished during the period without non-cancelled, non-extinguished property substituted" = true ∧
    x.defeats "consideration cancelled or extinguished during the transaction or series period without non-cancelled substitution" = false ∧
    x.candidate "For section 325, where a person transfers property as part of a transaction or series of transactions, element A in paragraph 325(1)(d) is deemed the greater of (i) A without reference to paragraph 325(5)(c) and (ii) property FMV at transfer minus the lowest FMV during the transaction or series period of the consideration given by the transferee (excluding cancelled or extinguished unreplaced consideration) provided held by the transferor at that time. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminCollectionLiability.rule_ETA_325_5C, and_assoc]

end rule_ETA_325_5C

end CaLaw.Semantics.NextOtherEtaAdminCollectionLiability
