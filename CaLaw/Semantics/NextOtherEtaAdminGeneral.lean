import CaLaw.Rules.EtaAdminGeneral
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminGeneral
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_275_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "The Minister shall administer and enforce Part IX of the Excise Tax Act (Minister defined in s. 123(1), outside this block)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_1_A, and_assoc]

end rule_ETA_275_1_A

namespace rule_ETA_275_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commissioner" = true ∧
    x.invoked "The Commissioner may exercise all the powers and perform the duties of the Minister under Part IX (Commissioner and Minister defined in s. 123(1), outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_1_B, and_assoc]

end rule_ETA_275_1_B

namespace rule_ETA_275_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the appointing authority authorized by law" = true ∧
    x.performed "Officers, agents and employees necessary to administer and enforce Part IX shall be appointed or employed in the manner authorized by law." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_2, and_assoc]

end rule_ETA_275_2

namespace rule_ETA_275_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may authorize a designated officer or agent, or a class of officers or agents, to exercise powers or perform duties of the Minister under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_3, and_assoc]

end rule_ETA_275_3

namespace rule_ETA_275_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an officer or employee designated by the Minister" = true ∧
    x.premise "the officer or employee is employed in connection with the administration or enforcement of Part IX" = true ∧
    x.premise "the officer or employee is designated by the Minister for the purpose" = true ∧
    x.premise "the oath, affidavit, declaration or affirmation is for purposes of or incidental to the administration or enforcement of Part IX or its regulations" = true ∧
    x.invoked "An officer or employee employed in connection with administering or enforcing Part IX, if designated by the Minister, may administer oaths and take affidavits, declarations and affirmations for purposes of or incidental to Part IX or its regulations, with all powers of a commissioner for administering oaths or taking affidavits. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_275_4, and_assoc]

end rule_ETA_275_4

namespace rule_ETA_276_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the authorization is for a purpose related to the administration or enforcement of Part IX" = true ∧
    x.premise "the Minister deems the inquiry necessary with reference to anything relating to the administration or enforcement of Part IX" = true ∧
    x.invoked "For any purpose related to the administration or enforcement of Part IX, the Minister may authorize any person (whether or not a CRA officer) to make such inquiry as the Minister deems necessary regarding anything relating to the administration or enforcement of Part IX. For any purpose related to the administration or enforcement of this Part is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_1, and_assoc]

end rule_ETA_276_1

namespace rule_ETA_276_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "the Minister has authorized a person under subsection 276(1) to make an inquiry" = true ∧
    x.performed "Where the Minister authorizes a person under subsection 276(1) to make an inquiry, the Minister shall forthwith apply to the Tax Court for an order appointing a hearing officer before whom the inquiry will be held. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_2, and_assoc]

end rule_ETA_276_2

namespace rule_ETA_276_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a hearing officer appointed under subsection 276(2)" = true ∧
    x.premise "an inquiry has been authorized under subsection 276(1)" = true ∧
    x.premise "the hearing officer has been appointed under subsection 276(2) in relation to the inquiry" = true ∧
    x.invoked "For an inquiry authorized under subsection 276(1), the hearing officer appointed under subsection 276(2) has all powers conferred on a commissioner by sections 4 and 5 of the Inquiries Act and conferrable under section 11 of that Act (Inquiries Act provisions outside this block). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_3, and_assoc]

end rule_ETA_276_3

namespace rule_ETA_276_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a hearing officer appointed under subsection 276(2)" = true ∧
    x.premise "the hearing officer is appointed under subsection 276(2) in relation to an inquiry" = true ∧
    x.premise "the person authorized to make the inquiry considers the exercise appropriate in relation to those persons for conducting the inquiry" = true ∧
    x.performed "A hearing officer appointed under subsection 276(2) shall exercise Inquiries Act section 4 powers in relation to such persons as the person authorized to make the inquiry considers appropriate for its conduct. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_4_A, and_assoc]

end rule_ETA_276_4_A

namespace rule_ETA_276_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a hearing officer appointed under subsection 276(2)" = true ∧
    x.premise "no judge of a superior or county court has certified on application by the hearing officer that the punishment power may be exercised, or the applicant has not given twenty-four hours notice (or such shorter notice as the judge considers reasonable) to the person" = true ∧
    x.defeats "276(3)" = false ∧
    x.performed "A hearing officer shall not exercise the power to punish any person unless, on application by the hearing officer, a judge of a superior or county court certifies that the power may be exercised in the matter disclosed and the applicant gave the person twenty-four hours notice of the hearing (or such shorter notice as the judge considers reasonable). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_4_B, and_assoc]

end rule_ETA_276_4_B

namespace rule_ETA_276_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person who gives evidence in an inquiry under subsection 276(1)" = true ∧
    x.premise "the person gives evidence in an inquiry authorized under subsection 276(1)" = true ∧
    x.premise "for a transcript, the person makes a request to the Minister" = true ∧
    x.invoked "A person giving evidence in an inquiry authorized under subsection 276(1) is entitled to be represented by counsel and, on request to the Minister, to receive a transcript of that evidence. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_5, and_assoc]

end rule_ETA_276_5

namespace rule_ETA_276_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person whose affairs are investigated in an inquiry under subsection 276(1)" = true ∧
    x.premise "the person's affairs are investigated in an inquiry authorized under subsection 276(1)" = true ∧
    x.premise "the hearing officer has not ordered otherwise on application by the Minister or a person giving evidence on the ground that presence of the person and/or counsel would be prejudicial to the effective conduct of the inquiry" = true ∧
    x.invoked "A person whose affairs are investigated in a subsection 276(1) inquiry is entitled to be present and represented by counsel throughout, unless the hearing officer appointed under subsection 276(2), on application by the Minister or a witness, orders otherwise for all or part of the inquiry on the ground that their or counsel's presence would be prejudicial to the effective conduct of the inquiry. Prejudicial to effective conduct is a named gap. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_276_6, and_assoc]

end rule_ETA_276_6

namespace rule_ETA_277_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations (a) prescribing prescribed/regulated matters under Part IX, (b) requiring information returns, (c) requiring persons to provide any information (including name, address and registration number) to return filers, (d) requiring Social Insurance Numbers for the Minister, (e) requiring copies of returns to subjects, (f) providing for set-off/deduction of Part IX indebtedness from federal Crown salary or wages, and (g) generally to carry out the purposes and provisions of Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1, and_assoc]

end rule_ETA_277_1

namespace rule_ETA_277_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for retroactive effect before Canada Gazette publication, the regulation provides otherwise and satisfies paragraph (a), (b), (c) or (d)" = true ∧
    x.premise "where only paragraph (d) applies, the effective date is not before the date the budgetary or other public announcement was made" = true ∧
    x.candidate "A regulation made under Part IX takes effect from its publication date in the Canada Gazette (or a later specified date), unless it provides otherwise and (a) has a relieving effect only, (b) corrects an ambiguous or deficient enactment contrary to the objects of Part IX or its regulations, (c) is consequential on a prior-applicable amendment to Part IX, or (d) gives effect to a budgetary or other public announcement (in which case it cannot take effect before the announcement date unless (a), (b) or (c) applies). Relieving effect only and ambiguous or deficient enactment are named gaps. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_2, and_assoc]

end rule_ETA_277_2

namespace rule_ETA_277_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 277.1, new harmonized value-added tax system means the system under Part IX and Schedules V to X for payment, collection and remittance of tax under s. 165(2), s. 212.1, s. 218.1 and ss. 220.05 to 220.08 (and amounts on account of that tax), together with Part IX provisions relating to that tax or to input tax credits, rebates or refunds in respect of it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_1, and_assoc]

end rule_ETA_277_1_1

namespace rule_ETA_277_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "In relation to a province's transition to the new harmonized value-added tax system, the Governor in Council may make regulations (a) prescribing application, instalment (s. 237), earlier election/revocation, and deeming rules, (b) requiring real property supply disclosures and prescribing tax consequences and penalties, (c) deeming tax collected/paid on residential complex sales, (d) requiring specified real property recipients to report s. 165(2) tax, (e) prescribing compliance and anti-avoidance measures, and (f) generally effecting transition and implementation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_2, and_assoc]

end rule_ETA_277_1_2

namespace rule_ETA_277_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations (a) prescribing application, instalment (s. 237), earlier election/revocation, and deeming rules for provincial tax policy flexibility (changes in participating-province tax rates or other parameters affecting the new harmonized value-added tax system), (b) specifying conditions for prescribed-manner amounts under that system, (c)-(d) providing for and setting conditions on rebates, refunds, adjustments or credits relating to provincial tax policy flexibility, (e) prescribing amounts, rates, exclusions and non-payment circumstances for rebates, refunds, adjustments or credits relating to or affected by that system, (f) amending the s. 123(1) definition of basic tax content for provincial tax policy flexibility or adding a province to that system, and (g) prescribing compliance and anti-avoidance measures for provincial tax policy flexibility." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_3, and_assoc]

end rule_ETA_277_1_3

namespace rule_ETA_277_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "To facilitate implementation, application, administration and enforcement of the new harmonized value-added tax system or provincial transition to it, the Governor in Council may make regulations (a) adapting or modifying Part IX, Schedules V to X or regulations, (b) defining terms for that system, and (c) providing that a provision or part of a provision does not apply to that system." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_4, and_assoc]

end rule_ETA_277_1_4

namespace rule_ETA_277_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the regulation is made under Part IX in respect of the new harmonized value-added tax system" = true ∧
    x.premise "the regulation states that it applies despite any provision of Part IX" = true ∧
    x.premise "there is a conflict between the regulation and Part IX" = true ∧
    x.candidate "If a Part IX regulation respecting the new harmonized value-added tax system states that it applies despite any provision of Part IX, the regulation prevails over Part IX to the extent of any conflict. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminGeneral.rule_ETA_277_1_5, and_assoc]

end rule_ETA_277_1_5

end CaLaw.Semantics.NextOtherEtaAdminGeneral
