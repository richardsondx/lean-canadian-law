import CaLaw.Rules.EtaRebates
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaRebates
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_252_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient acquires tangible personal property for use primarily outside Canada and is not its consumer." = true ∧
    x.premise "Exclude excisable goods and gasoline, diesel or other motive fuel. Fuel qualifies for the fuel exception only when transported in a vehicle designed for bulk fuel transport and intended for use otherwise than in the vehicle in or with which it is transported." = true ∧
    x.premise "The recipient exports the property within sixty days after delivery." = true ∧
    x.defeats "252.2" = false ∧
    x.performed "Pay the non-resident recipient a rebate equal to the tax it paid on the supply." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_1, and_assoc]

end rule_ETA_252_1

namespace rule_ETA_252_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The non-resident is neither a registrant nor a consumer of the property or service." = true ∧
    x.premise "The property or service, excluding storage or shipping services, is acquired exclusively to consume or use in producing an original copyright-protected literary, musical, artistic, motion picture or other work and its copies, if any." = true ∧
    x.premise "The person produces the work and all copies for export by that person." = true ∧
    x.defeats "252(3)" = false ∧
    x.defeats "252.2" = false ∧
    x.performed "Rebate the acquisition tax paid by the non-resident producer." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_2, and_assoc]

end rule_ETA_252_2

namespace rule_ETA_252_3_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_3_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the supplier" = true ∧
    x.premise "The recipient assigns the s. 252(2) right to the supplier on the prescribed form with the prescribed information." = true ∧
    x.premise "The recipient would be entitled if it paid the tax on the supply and met s. 252.2." = true ∧
    x.premise "The supplier pays or credits the tax amount to the recipient." = true ∧
    x.invoked "Deduct the amount paid or credited under s. 234(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_3_A, and_assoc]

end rule_ETA_252_3_A

namespace rule_ETA_252_3_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_3_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient" = true ∧
    x.premise "The recipient assigns the s. 252(2) right to the supplier on the prescribed form with the prescribed information." = true ∧
    x.premise "The recipient would be entitled if it paid the tax on the supply and met s. 252.2." = true ∧
    x.premise "The supplier pays or credits the tax amount to the recipient." = true ∧
    x.defeats "252(2)" = false ∧
    x.performed "The assignment and supplier payment or credit bar the recipient from a rebate, refund or remission of tax on this supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_3_B, and_assoc]

end rule_ETA_252_3_B

namespace rule_ETA_252_2_GATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_2_GATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Apply within one year after export for s. 252(1), or within one year after the tax became payable for s. 252(2)." = true ∧
    x.premise "The applicant is non-resident when applying." = true ∧
    x.premise "For s. 252(1) a receipt must substantiate at least $50 in consideration for otherwise eligible taxable supplies excluding zero-rated supplies." = true ∧
    x.premise "Consideration for taxable supplies excluding zero-rated supplies in the application totals at least $200." = true ∧
    x.performed "Withhold the s. 252 rebate unless all applicable filing, residence and consideration requirements are satisfied." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_2_GATE, and_assoc]

end rule_ETA_252_2_GATE

namespace rule_ETA_252_3_SITE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_3_SITE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The non-resident is not registered under Subdivision D of Division V." = true ∧
    x.premise "It receives a lease, licence or similar supply of real property exclusively as a convention site to promote its business or property or services it supplies." = true ∧
    x.premise "The person applies within one year after the day the convention ends." = true ∧
    x.performed "Rebate the exhibitor's tax paid on the site supply." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_3_SITE, and_assoc]

end rule_ETA_252_3_SITE

namespace rule_ETA_252_3_SUPPLIES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_3_SUPPLIES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The non-resident is not registered under Subdivision D of Division V." = true ∧
    x.premise "It receives a lease, licence or similar supply of real property exclusively as a convention site to promote its business or property or services it supplies." = true ∧
    x.premise "The person applies within one year after the day the convention ends." = true ∧
    x.performed "Rebate the exhibitor's tax paid on related convention supplies it receives for that convention." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_3_SUPPLIES, and_assoc]

end rule_ETA_252_3_SUPPLIES

namespace rule_ETA_253_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the calendar-year rebate under (1) unless the individual files the prescribed application and information with the Minister together with the individual's Part I Income Tax Act return within four years after year-end or by a later day the Minister allows." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_3, and_assoc]

end rule_ETA_253_3

namespace rule_ETA_253_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the individual" = true ∧
    x.performed "The individual may make only one application under this section per calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_4, and_assoc]

end rule_ETA_253_4

namespace rule_ETA_253_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister previously assessed the person's rebate payable under (1)." = true ∧
    x.invoked "Reassess or additionally assess the rebate amount at any time on the person's application." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_6, and_assoc]

end rule_ETA_253_6

namespace rule_ETA_254_2_H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_2_H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A builder makes a taxable sale of a single unit residential complex or residential condominium unit to the individual." = true ∧
    x.premise "When assuming liability under the purchase agreement the buyer intends the property as the primary residence of the buyer or a relation." = true ∧
    x.premise "Total consideration for the sale and other taxable supplies of interests to the buyer is below $450,000." = true ∧
    x.premise "All Division II tax on the sale and other supplies of interests to the buyer has been paid. The rebate measure counts only s. 165(1) tax." = true ∧
    x.premise "Ownership passes after substantial completion of construction or substantial renovation." = true ∧
    x.premise "Between substantial completion and contractual possession there was no residential or lodging occupancy, except that a condo may have been occupied throughout as a residence by a then-purchaser or their relation." = true ∧
    x.premise "The first residential occupant after substantial completion is the buyer or their relation for a single unit, or a then-purchaser or their relation for a condo. Alternatively, the buyer transfers ownership by an exempt sale before any residential or lodging occupancy." = true ∧
    x.defeats "254(3)" = false ∧
    x.performed "Pay the lesser of $6,300 and 36% of total federal tax paid when total consideration does not exceed $350,000." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_2_H, and_assoc]

end rule_ETA_254_2_H

namespace rule_ETA_254_2_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_2_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A builder makes a taxable sale of a single unit residential complex or residential condominium unit to the individual." = true ∧
    x.premise "When assuming liability under the purchase agreement the buyer intends the property as the primary residence of the buyer or a relation." = true ∧
    x.premise "Total consideration for the sale and other taxable supplies of interests to the buyer is below $450,000." = true ∧
    x.premise "All Division II tax on the sale and other supplies of interests to the buyer has been paid. The rebate measure counts only s. 165(1) tax." = true ∧
    x.premise "Ownership passes after substantial completion of construction or substantial renovation." = true ∧
    x.premise "Between substantial completion and contractual possession there was no residential or lodging occupancy, except that a condo may have been occupied throughout as a residence by a then-purchaser or their relation." = true ∧
    x.premise "The first residential occupant after substantial completion is the buyer or their relation for a single unit, or a then-purchaser or their relation for a condo. Alternatively, the buyer transfers ownership by an exempt sale before any residential or lodging occupancy." = true ∧
    x.defeats "254(3)" = false ∧
    x.performed "Above $350,000 and below $450,000 multiply the capped federal tax rebate by the remaining fraction of the $100,000 band." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_2_I, and_assoc]

end rule_ETA_254_2_I

namespace rule_ETA_254_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold a rebate under this section on the complex or unit unless the individual applies within two years after ownership transfers to the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_3, and_assoc]

end rule_ETA_254_3

namespace rule_ETA_259_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section the person qualifies at a time in its fiscal year if it is then a non-profit organization and its government-funding percentage for the year is at least 40%." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2, and_assoc]

end rule_ETA_259_2

namespace rule_ETA_263_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person receives a beverage in a filled and sealed returnable container or receives a used empty returnable container or the material from its compaction." = true ∧
    x.premise "Paragraph 226(2)(b) or (4)(b) deems the supplier to have made a taxable service supply to the recipient in respect of the container." = true ∧
    x.candidate "For sections 252, 260 and 261.1 attribute service tax to the corresponding beverage, used empty container or compacted material supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_2, and_assoc]

end rule_ETA_263_2

namespace rule_ETA_263_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section either filing with the Minister or submitting to a builder constitutes making an application by an individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_3_1, and_assoc]

end rule_ETA_263_3_1

namespace rule_ETA_252_4_CAMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_CAMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Exclude campsites within s. 123(1) short-term accommodation and those in the non-taxable portion of a tour package under s. 163(3)." = true ∧
    x.candidate "Camping accommodation is a recreational trailer park or campground site leased, licensed or similarly supplied for individual residence or lodging with continuous occupancy under one month. Include utilities, waste disposal or rights to use them supplied with and accessed at a site outlet or hookup." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_CAMP, and_assoc]

end rule_ETA_252_4_CAMP

namespace rule_ETA_252_4_TOUR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_TOUR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the s. 163(3) meaning of tour package, excluding packages including a convention facility or related convention supplies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_TOUR, and_assoc]

end rule_ETA_252_4_TOUR

namespace rule_ETA_252_4_1_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_1_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The sponsor pays tax on a foreign convention supply by its registrant organizer; or on facility or related convention supplies from another registrant for the statutory convention use; or on property imported or brought into a participating province or a s. 217 imported taxable supply acquired for consumption, use or supply as related convention supplies." = true ∧
    x.premise "The sponsor applies within one year after the day the convention ends." = true ∧
    x.defeats "252.4(2)" = false ∧
    x.performed "For the organizer's supply rebate all tax on consideration reasonably allocated to the facility or non-food, non-catering related supplies, plus half the tax allocated to related food, beverages or catering." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_1_D, and_assoc]

end rule_ETA_252_4_1_D

namespace rule_ETA_252_4_1_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_1_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The sponsor pays tax on a foreign convention supply by its registrant organizer; or on facility or related convention supplies from another registrant for the statutory convention use; or on property imported or brought into a participating province or a s. 217 imported taxable supply acquired for consumption, use or supply as related convention supplies." = true ∧
    x.premise "The sponsor applies within one year after the day the convention ends." = true ∧
    x.defeats "252.4(2)" = false ∧
    x.performed "In the other cases rebate half the sponsor's tax on food, beverages or catering and all tax on other qualifying supplies, importations or property brought into a participating province." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_1_E, and_assoc]

end rule_ETA_252_4_1_E

namespace rule_ETA_252_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the registrant organizer" = true ∧
    x.premise "The registrant organizer pays or credits its foreign convention sponsor against the (1) rebate on the organizer's supply." = true ∧
    x.premise "The sponsor would qualify if it had paid the tax and applied under (1)." = true ∧
    x.invoked "Claim a s. 234(2) deduction for the amount paid or credited." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_2, and_assoc]

end rule_ETA_252_4_2

namespace rule_ETA_252_4_2_BAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_2_BAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the sponsor" = true ∧
    x.premise "The registrant organizer pays or credits its foreign convention sponsor against the (1) rebate on the organizer's supply." = true ∧
    x.premise "The sponsor would qualify if it had paid the tax and applied under (1)." = true ∧
    x.defeats "252.4(1)" = false ∧
    x.performed "A sponsor receiving the organizer payment or credit cannot recover the related tax by rebate, refund or remission." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_2_BAR, and_assoc]

end rule_ETA_252_4_2_BAR

namespace rule_ETA_252_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The foreign convention organizer is not registered under Subdivision D of Division V." = true ∧
    x.premise "It pays tax on a supply of the facility or a supply, importation or bringing into a participating province of related convention supplies and applies within a year after the convention ends." = true ∧
    x.performed "Rebate all tax reasonably allocable to the facility or non-food, non-catering related supplies and half that allocable to related food, beverages or catering, by consideration or property value as applicable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_3, and_assoc]

end rule_ETA_252_4_3

namespace rule_ETA_252_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the facility operator or accommodation supplier" = true ∧
    x.premise "The recipient is the unregistered organizer or the sponsor of a foreign convention." = true ∧
    x.premise "The taxable supply is the facility or related convention supplies from its non-organizer operator, or short-term or camping accommodation from a registrant other than the organizer acquired exclusively for onward supply in connection with the convention." = true ∧
    x.premise "The operator or accommodation supplier pays or credits an amount against the (1) or (3) rebate on the relevant supply for which the recipient would qualify upon paying the tax and applying." = true ∧
    x.invoked "Deduct the amount paid or credited under s. 234(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_4, and_assoc]

end rule_ETA_252_4_4

namespace rule_ETA_252_4_4_BAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_4_BAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient" = true ∧
    x.premise "The recipient is the unregistered organizer or the sponsor of a foreign convention." = true ∧
    x.premise "The taxable supply is the facility or related convention supplies from its non-organizer operator, or short-term or camping accommodation from a registrant other than the organizer acquired exclusively for onward supply in connection with the convention." = true ∧
    x.premise "The operator or accommodation supplier pays or credits an amount against the (1) or (3) rebate on the relevant supply for which the recipient would qualify upon paying the tax and applying." = true ∧
    x.defeats "252.4(1)" = false ∧
    x.defeats "252.4(3)" = false ∧
    x.performed "The recipient cannot obtain a rebate, refund or remission of the tax covered by the payment or credit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_4_BAR, and_assoc]

end rule_ETA_252_4_4_BAR

namespace rule_ETA_252_4_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_4_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the registrant" = true ∧
    x.premise "The registrant pays or credits a rebate under (2) or (4) and claims a s. 234(2) deduction for it in net tax for a reporting period." = true ∧
    x.performed "File prescribed information about the payment or credit with the Minister in prescribed form and manner by the Division V return deadline for the period of deduction." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_4_5, and_assoc]

end rule_ETA_252_4_5

namespace rule_ETA_252_41_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_41_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A non-resident supplier not registered under Division V Subdivision D supplies tangible personal property installed to a person registered under that subdivision." = true ∧
    x.premise "The supplier or another such unregistered non-resident receives a taxable supply in Canada of installing the property in Canadian real property so the registered person can use it." = true ∧
    x.performed "Rebate the non-resident recipient's tax paid on the installation service upon application within one year after completion." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_41_1_A, and_assoc]

end rule_ETA_252_41_1_A

namespace rule_ETA_252_41_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_41_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A non-resident supplier not registered under Division V Subdivision D supplies tangible personal property installed to a person registered under that subdivision." = true ∧
    x.premise "The supplier or another such unregistered non-resident receives a taxable supply in Canada of installing the property in Canadian real property so the registered person can use it." = true ∧
    x.candidate "Treat the registered customer as receiving from the property supplier a separate, non-incidental taxable installation service for the reasonably installation-attributable share of the total consideration paid or payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_41_1_B, and_assoc]

end rule_ETA_252_41_1_B

namespace rule_ETA_252_41_2_PAY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_41_2_PAY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the supplier" = true ∧
    x.premise "The non-resident submits the rebate application to the supplier of the supply." = true ∧
    x.premise "It would qualify under (1) if it paid the tax and applied under that subsection." = true ∧
    x.invoked "Pay or credit the rebate amount to the non-resident applicant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_41_2_PAY, and_assoc]

end rule_ETA_252_41_2_PAY

namespace rule_ETA_252_41_2_FILE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_41_2_FILE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the supplier" = true ∧
    x.premise "The non-resident submits the rebate application to the supplier of the supply." = true ∧
    x.premise "It would qualify under (1) if it paid the tax and applied under that subsection." = true ∧
    x.performed "On paying or crediting the rebate, transmit the application to the Minister with the Division V return for the period of payment or credit." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_41_2_FILE, and_assoc]

end rule_ETA_252_41_2_FILE

namespace rule_ETA_252_41_2_INT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_41_2_INT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The non-resident submits the rebate application to the supplier of the supply." = true ∧
    x.premise "It would qualify under (1) if it paid the tax and applied under that subsection." = true ∧
    x.defeats "297(4)" = false ∧
    x.performed "When the supplier pays or credits under (2), interest under 297(4) is not payable on that rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_41_2_INT, and_assoc]

end rule_ETA_252_41_2_INT

namespace rule_ETA_252_41_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_41_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the supplier and recipient" = true ∧
    x.premise "The supplier pays or credits under (2) and knows or ought to know of the ineligibility or excess." = true ∧
    x.performed "They owe the Receiver General under s. 264 jointly and severally, or solidarily, the whole credit when ineligible or the excess when overpaid." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_41_3, and_assoc]

end rule_ETA_252_41_3

namespace rule_ETA_252_5_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_5_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the registrant and recipient" = true ∧
    x.premise "A registrant pays or credits a rebate amount under 252 or 252.4." = true ∧
    x.premise "Either the recipient would not qualify even upon paying the tax and meeting 252.2 (or timely filing for 252.4(1)), or the credit exceeds the rebate it would receive under that hypothesis." = true ∧
    x.premise "At that time the registrant knew or ought to have known of the ineligibility or excess." = true ∧
    x.performed "Both owe the Receiver General under 264 jointly and severally, or solidarily, the full payment for ineligibility or the excess for overpayment, treated as a Division VI rebate paid then to both." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_5_C, and_assoc]

end rule_ETA_252_5_C

namespace rule_ETA_252_5_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_252_5_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient" = true ∧
    x.premise "A registrant pays or credits a rebate amount under 252 or 252.4." = true ∧
    x.premise "Either the recipient would not qualify even upon paying the tax and meeting 252.2 (or timely filing for 252.4(1)), or the credit exceeds the rebate it would receive under that hypothesis." = true ∧
    x.premise "The registrant did not know and ought not to have known of the ineligibility or excess at payment." = true ∧
    x.performed "In other cases the recipient owes the Receiver General under 264 the full payment for ineligibility or the excess for overpayment, treated as a Division VI rebate paid then to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_252_5_D, and_assoc]

end rule_ETA_252_5_D

namespace rule_ETA_253_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual acquires, imports or brings into a participating province the property or service, or would be regarded as doing so but for 272.1(1). The individual is a member of a registrant partnership or an employee of a registrant other than a listed financial institution." = true ∧
    x.premise "A partner did not acquire or import on the partnership's account. The individual paid the applicable tax. For a musical instrument the individual cannot claim an input tax credit." = true ∧
    x.premise "Use r/(100% + r). For tax exclusively under 165(1), 212 or 218, r is the 165(1) rate. For tax outside all three, r is the percentage determined in prescribed manner. For mixed tax, r is the sum of those rates. Division by a variable remains in prose." = true ∧
    x.premise "B is the Income Tax Act deduction for the year from office, employment or partnership income: capital cost allowance for the instrument, vehicle or aircraft; acquisition and importation cost for other imported property capped at s. 215 value plus tax on that value; or the amount for leasing or licensing the instrument, vehicle or aircraft, the service, or the Canadian supply of other property." = true ∧
    x.premise "Exclude an amount for which the individual received an allowance, unless the payer certifies in prescribed form with prescribed information that, when paying it, the payer did not regard it as reasonable under ITA 6(1)(b)(v), (vi), (vii) or (vii.1), applying hypothetical employee status for a member of the paying partnership." = true ∧
    x.premise "C includes all reimbursements of the deducted amount received or receivable from the employer or partnership. No statutory zero floor is stated." = true ∧
    x.defeats "253(2)" = false ∧
    x.defeats "253(3)" = false ∧
    x.defeats "272.1(1)" = false ∧
    x.performed "Pay the annual rebate on the property or service equal to the applicable tax fraction times deductible B less reimbursements C, with the subtraction inside the product." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_1, and_assoc]

end rule_ETA_253_1

namespace rule_ETA_253_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "For the member's capital musical instrument assume a lease exclusively for partnership activities with the same commercial-use proportion as the member's partnership use that calendar year, and period tax equal to the tax fraction times the member's deductible instrument capital cost allowance from partnership income for that calendar year." = true ∧
    x.premise "For the member's capital motor vehicle or aircraft assume period acquisition in s. 202(4) circumstances, fiscal-year commercial use at the member's partnership commercial-use proportion in the calendar year, and partnership fiscal-year capital cost allowance equal to the member's deductible allowance from partnership income for that calendar year." = true ∧
    x.premise "Otherwise assume acquisition exclusively for partnership activities at that same commercial-use proportion and period tax equal to the tax fraction times the deductible amount from partnership income. For imports cap the deductible acquisition and importation amount at s. 215 value plus tax on it; otherwise use the deductible acquisition amount." = true ∧
    x.premise "Use r/(100% + r). For tax exclusively under 165(1), 212 or 218, r is the 165(1) rate. For tax outside all three, r is the percentage determined in prescribed manner. For mixed tax, r is the sum of those rates. Division by a variable remains in prose." = true ∧
    x.candidate "Limit a partner's annual rebate to the hypothetical partnership input tax credit for its last reporting period of its last fiscal year ending in the calendar year. Apply the relevant counterfactual below." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_2, and_assoc]

end rule_ETA_253_2

namespace rule_ETA_253_5_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_5_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "280(1)" = false ∧
    x.candidate "On an individual's application calculate interest on the rebate or its overpayment under adapted ITA 160.1(1) and 164(3), (3.1) and (4), treating it as a Part I tax refund or overpayment of such refund. Disapply ETA 280(1) for this calculation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_5_A, and_assoc]

end rule_ETA_253_5_A

namespace rule_ETA_253_5_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_5_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "301 to 311" = false ∧
    x.candidate "On the individual's application apply adapted ITA ss. 165–167 and Part I Division J to objections and appeals from the rebate assessment as if it assessed Part I tax. ETA ss. 301–311 do not apply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_5_B, and_assoc]

end rule_ETA_253_5_B

namespace rule_ETA_253_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_253_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When the Minister pays or applies a rebate amount following a reassessment or additional assessment under (6), calculate interest under adapted ITA 164(3.2) as for an overpayment determined on a 152(4.2) assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_253_7, and_assoc]

end rule_ETA_253_7

namespace rule_ETA_254_REL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_REL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 254 a relation is another individual related to the particular individual or their former spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_REL, and_assoc]

end rule_ETA_254_REL

namespace rule_ETA_254_SINGLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_SINGLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Section 254 includes multiple unit complexes with at most two residential units. Also include any other multiple unit complex within 123(1) residential complex paragraph (c) containing at least one unit for supply as a hotel, motel, inn, boarding house, lodging house or similar room that would be excluded if the complex fell outside (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_SINGLE, and_assoc]

end rule_ETA_254_SINGLE

namespace rule_ETA_259_NPO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_NPO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section extend non-profit organization to a prescribed government organization." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_NPO, and_assoc]

end rule_ETA_259_NPO

namespace rule_ETA_259_FUNDING

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_FUNDING x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section determine the person's government-funding percentage for its fiscal year in the prescribed manner. The calculation under SOR/91-37 s. 3 is external to this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_FUNDING, and_assoc]

end rule_ETA_259_FUNDING

namespace rule_ETA_123_CONSUMER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_CONSUMER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An individual is a consumer when acquiring or importing for personal consumption, use or enjoyment by that individual or another individual at the acquirer's expense. Exclude acquisition or import for consumption, use or supply in commercial activities or other activities involving exempt supplies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_CONSUMER, and_assoc]

end rule_ETA_123_CONSUMER

namespace rule_ETA_123_EXCISABLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_EXCISABLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use Excise Act s. 4 for beer or malt liquor and Excise Act, 2001 s. 2 for spirits, wine, tobacco products, cannabis products and vaping products. Those external definitions remain gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_EXCISABLE, and_assoc]

end rule_ETA_123_EXCISABLE

namespace rule_ETA_263_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The other application was after March 19, 2025 and before the specified time." = true ∧
    x.premise "Use the time in 254(2.1)(e)(iii), 254.1(2.1)(e)(iii), 255(2.1)(e)(iii) or 256(2.1)(c)(iv), as applicable." = true ∧
    x.defeats "254(2.1)" = false ∧
    x.defeats "254.1(2.1)" = false ∧
    x.defeats "255(2.1)" = false ∧
    x.defeats "256(2.1)" = false ∧
    x.performed "Withhold the individual's claimed first-time buyer rebate if the applicant or their spouse or common-law partner at the specified time applied for another listed rebate and the person who applied is entitled to that other rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_3_2, and_assoc]

end rule_ETA_263_3_2

namespace rule_ETA_263_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "After March 19, 2025 an individual applies for and is entitled to a rebate under one of 254(2.1), 254.1(2.1), 255(2.1), 256(2.1)." = true ∧
    x.premise "The rebate is payable to a group and the other member is the applicant's spouse or common-law partner at the specified time." = true ∧
    x.premise "Use the time in 254(2.1)(e)(iii), 254.1(2.1)(e)(iii), 255(2.1)(e)(iii) or 256(2.1)(c)(iv), as applicable." = true ∧
    x.candidate "For subsection (2), treat the other group member as filing at the specified time and as entitled to the rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_3_3, and_assoc]

end rule_ETA_263_3_3

namespace rule_ETA_262_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the rebate applicant" = true ∧
    x.defeats "253" = false ∧
    x.performed "File the Division VI application with the Minister in the prescribed manner, using the prescribed form and information." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_1, and_assoc]

end rule_ETA_262_1

namespace rule_ETA_262_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the applicant" = true ∧
    x.performed "Under Division VI only one rebate application may be made for a given matter." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_2, and_assoc]

end rule_ETA_262_2

namespace rule_ETA_262_3_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_3_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so." = true ∧
    x.defeats "262(3)(b)" = false ∧
    x.defeats "262(3)(c)" = false ∧
    x.defeats "262(3)(c.1)" = false ∧
    x.candidate "Throughout sections 254 to 256, read the particular individual as all the individuals together, subject to the three specific reading rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_3_A, and_assoc]

end rule_ETA_262_3_A

namespace rule_ETA_262_3_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_3_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so." = true ∧
    x.candidate "For the primary residence references in 254(2)(b), 254.1(2)(b), 255(2)(c), 256(2)(a) and 256(2.2)(b), use the primary residence of any group member or a relation of any member." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_3_B, and_assoc]

end rule_ETA_262_3_B

namespace rule_ETA_262_3_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_3_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so." = true ∧
    x.candidate "Read the named individual or relation as any group member or a relation of any member in 254(2)(g)(i)(A), 254.1(2)(g)(i), 255(2)(f)(i), 256(2)(d)(i) and 256(2.2)(c). The French text also expressly lists 254(2)(f)(ii) and 254(2)(g)(i)(B); the English list omits those two references." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_3_C, and_assoc]

end rule_ETA_262_3_C

namespace rule_ETA_262_3_C1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_3_C1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so." = true ∧
    x.candidate "Use any group member for the particular individual in 254(2.1)(e), 254.1(2.1)(e), 255(2.1)(e), 256(2.1)(c), in element B of 254(2.1)(f), 254.1(2.1)(f) and 255(2.1)(f), and in element C of 256(2.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_3_C1, and_assoc]

end rule_ETA_262_3_C1

namespace rule_ETA_262_3_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_3_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the group members" = true ∧
    x.premise "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so." = true ∧
    x.performed "Only one member may apply for the ordinary rebate under 254(2), 254.1(2), 255(2) or 256(2) on the complex or share." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_3_D, and_assoc]

end rule_ETA_262_3_D

namespace rule_ETA_262_3_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_262_3_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the group members" = true ∧
    x.premise "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so." = true ∧
    x.candidate "Only one member may apply for the first-time buyer rebate on the complex or share under 254(2.1), 254.1(2.1), 255(2.1) or 256(2.1). That applicant must personally meet the corresponding paragraph (e) criteria or, for 256(2.1), paragraph (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_262_3_E, and_assoc]

end rule_ETA_262_3_E

namespace rule_ETA_263_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section an agreement of sale covers a builder's sale of the complex or a building or part containing a residential unit in the complex. It also covers a sale by a cooperative housing corporation owning the complex of a share that entitles its holder to possession of a unit in the complex." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_4_1, and_assoc]

end rule_ETA_263_4_1

namespace rule_ETA_263_4_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_4_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section a group and an individual deal at non-arm's length when the individual belongs to the group or deals at non-arm's length with at least one member." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_4_2_A, and_assoc]

end rule_ETA_263_4_2_A

namespace rule_ETA_263_4_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_4_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section two groups deal at non-arm's length when they share a member or at least one member of one deals at non-arm's length with at least one member of the other." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_4_2_B, and_assoc]

end rule_ETA_263_4_2_B

namespace rule_ETA_263_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Apply this date rule for the other two date rules in 263.4(3)–(5) and the agreement-date requirements in 254(2.1)(b), 254.1(2.1)(b) and 255(2.1)(b)." = true ∧
    x.candidate "Treat an agreement of sale made before March 20, 2025 as made before that date if variation, alteration or assignment would otherwise cause it to be considered made after March 19, 2025." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_4_3, and_assoc]

end rule_ETA_263_4_3

namespace rule_ETA_263_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Apply this date rule for the other two date rules in 263.4(3)–(5) and the agreement-date requirements in 254(2.1)(b), 254.1(2.1)(b) and 255(2.1)(b)." = true ∧
    x.premise "Before March 20, 2025 a builder or cooperative housing corporation and an individual entered an agreement of sale on a residential complex." = true ∧
    x.premise "After March 19, 2025 the original parties directly or indirectly terminate the first agreement and the original individual, another individual or a group dealing at non-arm's length with the original individual (the relationship test applies to either replacement) enters another for the same or a different complex." = true ∧
    x.premise "The seller under the replacement is the original seller, a builder or cooperative housing corporation dealing at non-arm's length with it, or, when the original seller is a builder, another builder of the original complex." = true ∧
    x.premise "From the perspective of the replacement buyer the arrangement cannot reasonably be considered primarily for genuine purposes other than obtaining a rebate under 254(2.1), 254.1(2.1) or 255(2.1)." = true ∧
    x.candidate "Deem the replacement agreement of sale to have been made before March 20, 2025." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_4_4, and_assoc]

end rule_ETA_263_4_4

namespace rule_ETA_263_4_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_4_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Apply this date rule for the other two date rules in 263.4(3)–(5) and the agreement-date requirements in 254(2.1)(b), 254.1(2.1)(b) and 255(2.1)(b)." = true ∧
    x.premise "Before March 20, 2025 a builder or cooperative housing corporation and a group of individuals entered an agreement of sale on a residential complex." = true ∧
    x.premise "After March 19, 2025 the original parties directly or indirectly terminate the first agreement and the original group, an individual or another group dealing at non-arm's length with the original group (the relationship test applies to either replacement) enters another for the same or a different complex." = true ∧
    x.premise "The seller under the replacement is the original seller, a builder or cooperative housing corporation dealing at non-arm's length with it, or, when the original seller is a builder, another builder of the original complex." = true ∧
    x.premise "From the perspective of the replacement buyer the arrangement cannot reasonably be considered primarily for genuine purposes other than obtaining a rebate under 254(2.1), 254.1(2.1) or 255(2.1)." = true ∧
    x.candidate "Deem the replacement agreement of sale to have been made before March 20, 2025." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_4_5, and_assoc]

end rule_ETA_263_4_5

namespace rule_ETA_263

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the paying authority" = true ∧
    x.premise "Applies to rebates under 215.1(1) or (2), 216(6), or 252 through 261.31, and Customs Act 69, 73, 74 or 76 refunds or abatements available through 215.1(3) or 216(7)." = true ∧
    x.premise "Any one suffices: prior rebate, refund or remission to that person under a federal Act; input tax credit claimed or claimable; rebate, refund or remission obtained or obtainable under another ETA section or other federal Act; or the person received a 232(3) credit note or issued a 232(3) debit note for an adjustment, refund or credit including the amount." = true ∧
    x.performed "Withhold payment or relief to the extent reasonably attributable to any of the four duplication grounds." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263, and_assoc]

end rule_ETA_263

namespace rule_ETA_263_01_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_01_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the paying authority" = true ∧
    x.premise "The 165(2) or 212.1 tax became payable while the person was a selected listed financial institution, or it paid at that time before the tax became payable." = true ∧
    x.premise "The institution acquired or imported the property or service for consumption, use or supply in its business or adventure or concern in the nature of trade." = true ∧
    x.defeats "252.4" = false ∧
    x.defeats "252.41" = false ∧
    x.defeats "252.4(0.1)" = false ∧
    x.defeats "252.4(1)(d)" = false ∧
    x.defeats "252.4(1)(e)" = false ∧
    x.defeats "252.4(2)" = false ∧
    x.defeats "252.4(3)" = false ∧
    x.defeats "252.4(4)" = false ∧
    x.defeats "252.4(5)" = false ∧
    x.defeats "252.41(1)(a)" = false ∧
    x.defeats "252.41(1)(b)" = false ∧
    x.defeats "252.41(2)" = false ∧
    x.defeats "252.41(3)" = false ∧
    x.performed "Restrict rebates under the Act and Customs Act relief under 69, 73, 74 or 76 through 215.1(3) or 216(7) to exclude the portion reasonably attributable to the specified provincial tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_01_1, and_assoc]

end rule_ETA_263_01_1

namespace rule_ETA_263_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insurer" = true ∧
    x.defeats "263.01(1)" = false ∧
    x.candidate "Exclude from (1) tax payable, or paid before payable, on property or services acquired or imported exclusively and directly for consumption, use or supply in investigating, settling or defending a policy claim outside accident and sickness or life insurance." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_01_2, and_assoc]

end rule_ETA_263_01_2

namespace rule_ETA_263_01_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_01_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the surety within 184.1(2)" = true ∧
    x.premise "Exclude the surety's use as capital property and improvement of its capital property from this exception." = true ∧
    x.defeats "263.01(1)" = false ∧
    x.candidate "Exclude from (1) tax payable, or paid before payable, on property or services acquired or imported exclusively and directly for consumption, use or supply in constructing Canadian real property, directly or through another person engaged to construct it, to discharge some or all performance-bond obligations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_01_3, and_assoc]

end rule_ETA_263_01_3

namespace rule_ETA_263_01_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_01_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the paying authority" = true ∧
    x.premise "SOR/2010-151 s.21.1(3) prescribes tax payable, or paid before payable, by the prescribed plan on a supply acquired wholly or partly for the activities of a provincial series." = true ∧
    x.invoked "A 261.31 rebate for a prescribed tax amount may be paid to a person prescribed for 261.31(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_01_4, and_assoc]

end rule_ETA_263_01_4

namespace rule_ETA_263_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold a Part IX rebate until every return known to the Minister and due from that person by the time of payment has been filed with the Minister under the ETA, Income Tax Act, Air Travellers Security Charge Act, Excise Act, 2001, Underused Housing Tax Act, Select Luxury Items Tax Act and Global Minimum Tax Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_02, and_assoc]

end rule_ETA_263_02

namespace rule_ETA_263_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_263_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the paying authority" = true ∧
    x.premise "All required Part IX returns for reporting periods ending before appointment, or concerning real property acquisitions during them, have been filed." = true ∧
    x.premise "The bankrupt has remitted the required Part IX amounts and paid penalties, interest, instalments and repayments respecting those periods." = true ∧
    x.performed "After a trustee's appointment under the Bankruptcy and Insolvency Act to administer the bankrupt estate, withhold any Part IX rebate claimable by the bankrupt before appointment until both return and payment obligations below are met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_263_1, and_assoc]

end rule_ETA_263_1

namespace rule_ETA_264_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_264_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the rebate or interest recipient" = true ∧
    x.premise "The amount is a rebate under 215.1, 216(6) or Division VI other than 253, or interest under 297. The entitlement input is zero when the recipient has no entitlement." = true ∧
    x.defeats "253" = false ∧
    x.performed "On the day of payment or application to a liability, pay the Receiver General the whole payment if entitlement is absent, or the excess over entitlement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_264_1, and_assoc]

end rule_ETA_264_1

namespace rule_ETA_264_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_264_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For (1) treat excess rebate as repaid to the Receiver General to the extent that s. 263 reduced another rebate the person would have been entitled to absent that overpayment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_264_2, and_assoc]

end rule_ETA_264_2

namespace rule_ETA_254_2_1_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_2_1_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual qualifies for the ordinary 254(2) rebate for the single unit complex or condominium unit, or would qualify with $1,500,000 substituted only for $450,000 in (2)(c) and (i)." = true ∧
    x.premise "The purchase agreement is made after March 19, 2025 and before 2031. Construction or substantial renovation starts before 2031, substantial completion and ownership transfer both occur before 2036." = true ∧
    x.premise "When assuming liability the individual acquires the property for their own primary residence. They are the first individual to occupy it as a residence after substantial completion and a first-time home buyer at ownership transfer." = true ∧
    x.defeats "254(3)" = false ∧
    x.performed "At total consideration no greater than $1,000,000 pay the supplemental rebate equal to the lesser of $50,000 and federal tax paid, minus the ordinary rebate the individual is entitled to claim." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_2_1_F, and_assoc]

end rule_ETA_254_2_1_F

namespace rule_ETA_254_2_1_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_2_1_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual qualifies for the ordinary 254(2) rebate for the single unit complex or condominium unit, or would qualify with $1,500,000 substituted only for $450,000 in (2)(c) and (i)." = true ∧
    x.premise "The purchase agreement is made after March 19, 2025 and before 2031. Construction or substantial renovation starts before 2031, substantial completion and ownership transfer both occur before 2036." = true ∧
    x.premise "When assuming liability the individual acquires the property for their own primary residence. They are the first individual to occupy it as a residence after substantial completion and a first-time home buyer at ownership transfer." = true ∧
    x.defeats "254(3)" = false ∧
    x.performed "Above $1 million and strictly below $1.5 million pay the additional rebate equal to capped federal tax times the fraction of the $500,000 band remaining." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_2_1_G, and_assoc]

end rule_ETA_254_2_1_G

namespace rule_ETA_254_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the builder" = true ∧
    x.premise "The builder makes the taxable sale of a single unit complex or condominium unit to the individual and transfers ownership under the agreement." = true ∧
    x.premise "Division II tax has been paid or is payable; (e) specifically requires that the tax payable on the supply remains unpaid when the application is submitted." = true ∧
    x.premise "Within two years after ownership transfer the individual submits the prescribed application and information in the prescribed manner for a rebate under (2) or (2.1) for which they would qualify on timely application." = true ∧
    x.premise "The builder agrees to pay or credit the payable rebate. Payment of the tax and application by the individual would have made the rebate payable." = true ∧
    x.invoked "Pay or credit the eligible rebate to or for the buyer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_4, and_assoc]

end rule_ETA_254_4

namespace rule_ETA_254_5_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_5_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the builder" = true ∧
    x.premise "The individual submitted the application for the single unit complex or condominium unit to its builder under (4)." = true ∧
    x.performed "Transmit the application to the Minister with the Division V return for the reporting period in which the rebate was paid or credited." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_5_A, and_assoc]

end rule_ETA_254_5_A

namespace rule_ETA_254_5_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_5_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual submitted the application for the single unit complex or condominium unit to its builder under (4)." = true ∧
    x.defeats "297(4)" = false ∧
    x.performed "Interest under 297(4) is not payable on the rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_5_B, and_assoc]

end rule_ETA_254_5_B

namespace rule_ETA_254_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the builder and individual" = true ∧
    x.premise "The builder paid or credited the rebate under (4) and knew or ought to have known of the ineligibility or excess." = true ∧
    x.performed "Both owe the Receiver General under s. 264 jointly and severally, or solidarily, the whole rebate for ineligibility or the excess for overpayment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_6, and_assoc]

end rule_ETA_254_6

namespace rule_ETA_254_1_LEASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_LEASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A land lease, licence or similar arrangement qualifies if it provides continuous possession for at least twenty years or includes an option to purchase the land." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_LEASE, and_assoc]

end rule_ETA_254_1_LEASE

namespace rule_ETA_254_1_REL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_REL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section a relation is a related individual or the individual's former spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_REL, and_assoc]

end rule_ETA_254_1_REL

namespace rule_ETA_254_1_SINGLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_SINGLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include a multiple unit complex of at most two units, and any other multiple unit complex within paragraph (c) of the 123(1) residential complex definition having at least one unit supplied as a hotel, motel, inn, boarding house, lodging house or similar room that would be excluded without paragraph (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_SINGLE, and_assoc]

end rule_ETA_254_1_SINGLE

namespace rule_ETA_254_1_CONS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_CONS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Aggregate the buyer's consideration payable to the builder for the sale of the building, part or other structure forming part of the complex. Exclude amounts reasonably attributable to land rent and to a purchase option for that land." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_CONS, and_assoc]

end rule_ETA_254_1_CONS

namespace rule_ETA_254_1_2_H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The builder and individual agree to exempt supplies of the attributable land under a long-term lease or an assignment of that lease, and an exempt sale of the building or part containing the unit in the single unit complex or condominium unit." = true ∧
    x.premise "At assumption of contractual liability the individual intends the complex as their or their relation's primary residence. Value is fair market value at possession and must be below $472,500." = true ∧
    x.premise "Giving possession triggers a deemed supply by the builder under 191(1) or (3). Possession follows substantial completion of construction or substantial renovation; no one occupied the complex for residence or lodging between completion and possession." = true ∧
    x.premise "The first residential occupant after substantial completion is the individual or their relation, or the individual makes an exempt sale or assignment of their whole interest and transfers possession before any residential or lodging occupancy." = true ∧
    x.defeats "254.1(3)" = false ∧
    x.performed "At fair market value up to $367,500, pay 1.71% of qualifying building consideration." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_H, and_assoc]

end rule_ETA_254_1_2_H

namespace rule_ETA_254_1_2_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The builder and individual agree to exempt supplies of the attributable land under a long-term lease or an assignment of that lease, and an exempt sale of the building or part containing the unit in the single unit complex or condominium unit." = true ∧
    x.premise "At assumption of contractual liability the individual intends the complex as their or their relation's primary residence. Value is fair market value at possession and must be below $472,500." = true ∧
    x.premise "Giving possession triggers a deemed supply by the builder under 191(1) or (3). Possession follows substantial completion of construction or substantial renovation; no one occupied the complex for residence or lodging between completion and possession." = true ∧
    x.premise "The first residential occupant after substantial completion is the individual or their relation, or the individual makes an exempt sale or assignment of their whole interest and transfers possession before any residential or lodging occupancy." = true ∧
    x.defeats "254.1(3)" = false ∧
    x.performed "Above $367,500 and below $472,500 multiply the lesser of $6,300 and 1.71% of building consideration by the remaining fraction of the $105,000 band." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_I, and_assoc]

end rule_ETA_254_1_2_I

namespace rule_ETA_254_1_2_1_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_1_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual qualifies under (2), or would qualify if $1,575,000 replaced $472,500 in (2)(c) and (i)." = true ∧
    x.premise "Contract after March 19, 2025 and before 2031; construction or substantial renovation begins before 2031, is substantially completed before 2036, and possession transfers before 2036." = true ∧
    x.premise "At assumption of liability the individual intends their own primary residence, is the first residential occupant after substantial completion, and is a first-time buyer at transfer of possession." = true ∧
    x.defeats "254.1(3)" = false ∧
    x.performed "At value up to $1,050,000 pay the lesser of $50,000 and 4.77% of qualifying building consideration less the ordinary rebate entitlement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_1_F, and_assoc]

end rule_ETA_254_1_2_1_F

namespace rule_ETA_254_1_2_1_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_1_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual qualifies under (2), or would qualify if $1,575,000 replaced $472,500 in (2)(c) and (i)." = true ∧
    x.premise "Contract after March 19, 2025 and before 2031; construction or substantial renovation begins before 2031, is substantially completed before 2036, and possession transfers before 2036." = true ∧
    x.premise "At assumption of liability the individual intends their own primary residence, is the first residential occupant after substantial completion, and is a first-time buyer at transfer of possession." = true ∧
    x.defeats "254.1(3)" = false ∧
    x.performed "Above $1,050,000 and below $1,575,000 multiply the capped 4.77% amount by the remaining fraction of the $525,000 band." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_1_G, and_assoc]

end rule_ETA_254_1_2_1_G

namespace rule_ETA_254_1_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the section's rebate if another federal Act or other law relieves the builder of paying or remitting the tax deemed paid and collected on the deemed supply under 191(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_2_2, and_assoc]

end rule_ETA_254_1_2_2

namespace rule_ETA_254_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold payment unless the individual applies within two years after transfer of possession." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_3, and_assoc]

end rule_ETA_254_1_3

namespace rule_ETA_254_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the builder" = true ∧
    x.invoked "Pay or credit the individual's section rebate when the builder supplies the single unit complex or condominium unit under the (2)(a) agreement and transfers possession, the individual submits the prescribed form and information in the prescribed manner within two years after transfer for a rebate otherwise claimable under (2) or (2.1) on timely application, and the builder agrees to pay or credit it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_4, and_assoc]

end rule_ETA_254_1_4

namespace rule_ETA_254_1_5_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_5_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the builder" = true ∧
    x.performed "For an application submitted under (4), transmit it to the Minister with the Division V return for the reporting period in which the rebate was paid or credited." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_5_A, and_assoc]

end rule_ETA_254_1_5_A

namespace rule_ETA_254_1_5_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_5_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "297(4)" = false ∧
    x.performed "For an application submitted to the builder under (4), no 297(4) interest is payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_5_B, and_assoc]

end rule_ETA_254_1_5_B

namespace rule_ETA_254_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_254_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the builder and individual" = true ∧
    x.performed "If the builder paid or credited under (4) knowing or having reason to know of ineligibility or excess, both owe the Receiver General the full rebate or excess under s. 264 jointly and severally, or solidarily." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_254_1_6, and_assoc]

end rule_ETA_254_1_6

namespace rule_ETA_259_3_GENERAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_3_GENERAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "On the last day of the claim period or the fiscal year containing it the person is a selected public service body, charity or qualifying non-profit organization." = true ∧
    x.premise "Exclude listed financial institutions, registrants prescribed for 188(5) and persons designated municipalities for this section. Exclude prescribed property or services." = true ∧
    x.premise "Use the claim-period non-creditable tax bases as adjusted under the applicable subsections." = true ∧
    x.premise "The person is outside the prescribed-class participating-province resident branch." = true ∧
    x.defeats "259(4.1)" = false ∧
    x.defeats "259(4.2)" = false ∧
    x.defeats "259(4.21)" = false ∧
    x.defeats "259(5)" = false ∧
    x.performed "Unless the prescribed-class resident branch applies, pay the sum of the federal specified percentage times the applicable non-creditable tax and the specified provincial percentage times the corresponding provincial base." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_3_GENERAL, and_assoc]

end rule_ETA_259_3_GENERAL

namespace rule_ETA_259_3_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_3_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "On the last day of the claim period or the fiscal year containing it the person is a selected public service body, charity or qualifying non-profit organization." = true ∧
    x.premise "Exclude listed financial institutions, registrants prescribed for 188(5) and persons designated municipalities for this section. Exclude prescribed property or services." = true ∧
    x.premise "Use the claim-period non-creditable tax bases as adjusted under the applicable subsections." = true ∧
    x.premise "The person belongs to the prescribed class and resides in a participating province." = true ∧
    x.premise "SOR/91-37 s.5.2(1) requires residence in at least two provinces and one of three classes: charity outside selected bodies; qualifying non-profit outside selected bodies; or selected body that is neither charity nor qualifying non-profit. Exclude s.4 property and services. Sum the s.5.2(2) components for the participating provinces of residence, using the applicable s.5.1 reference time." = true ∧
    x.defeats "259(4.1)" = false ∧
    x.defeats "259(4.2)" = false ∧
    x.defeats "259(4.21)" = false ∧
    x.defeats "259(5)" = false ∧
    x.performed "For a person of a prescribed class resident in a participating province add the amount determined in the prescribed manner for the new harmonized value-added tax system to the federal component." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_3_PRESCRIBED, and_assoc]

end rule_ETA_259_3_PRESCRIBED

namespace rule_ETA_255_REL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_255_REL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section include a related individual or the individual's former spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_255_REL, and_assoc]

end rule_ETA_255_REL

namespace rule_ETA_255_2_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_255_2_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The cooperative paid tax on a taxable supply to it of the complex, supplies a capital share to the individual and transfers ownership to that individual." = true ∧
    x.premise "At contractual liability the buyer acquires the share so the unit is the buyer's or a relation's primary residence. Total consideration for the share or interest in the corporation, complex or unit is below $472,500." = true ∧
    x.premise "Between substantial completion and possession incident to share ownership nobody occupied the unit for residence or lodging." = true ∧
    x.premise "First residential occupation after possession is by the buyer or a relation; alternatively the buyer sells the share and transfers ownership before residential or lodging occupation." = true ∧
    x.defeats "255(3)" = false ∧
    x.performed "At total consideration up to $367,500 pay 1.71% of total consideration." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_255_2_G, and_assoc]

end rule_ETA_255_2_G

namespace rule_ETA_255_2_H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_255_2_H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The cooperative paid tax on a taxable supply to it of the complex, supplies a capital share to the individual and transfers ownership to that individual." = true ∧
    x.premise "At contractual liability the buyer acquires the share so the unit is the buyer's or a relation's primary residence. Total consideration for the share or interest in the corporation, complex or unit is below $472,500." = true ∧
    x.premise "Between substantial completion and possession incident to share ownership nobody occupied the unit for residence or lodging." = true ∧
    x.premise "First residential occupation after possession is by the buyer or a relation; alternatively the buyer sells the share and transfers ownership before residential or lodging occupation." = true ∧
    x.defeats "255(3)" = false ∧
    x.performed "Above $367,500 and strictly below $472,500 multiply the lesser of $6,300 and 1.71% of consideration by the remaining fraction of the $105,000 band." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_255_2_H, and_assoc]

end rule_ETA_255_2_H

namespace rule_ETA_255_2_1_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_255_2_1_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The share entitles the buyer to possession of a unit. The buyer qualifies under (2) or would qualify with $1,575,000 replacing $472,500 in (2)(d) and (h)." = true ∧
    x.premise "The share contract was made after March 19, 2025 and before 2031; construction or substantial renovation starts before 2031, substantial completion and share ownership transfer occur before 2036." = true ∧
    x.premise "At contractual liability the buyer intends personal primary residence; the buyer first occupies as a residence after possession transfer and is a first-time buyer when share ownership transfers." = true ∧
    x.defeats "255(3)" = false ∧
    x.performed "At total consideration at most $1,050,000 pay an additional rebate of the lesser of $50,000 and 4.77% of total consideration minus ordinary entitlement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_255_2_1_F, and_assoc]

end rule_ETA_255_2_1_F

namespace rule_ETA_255_2_1_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_255_2_1_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The share entitles the buyer to possession of a unit. The buyer qualifies under (2) or would qualify with $1,575,000 replacing $472,500 in (2)(d) and (h)." = true ∧
    x.premise "The share contract was made after March 19, 2025 and before 2031; construction or substantial renovation starts before 2031, substantial completion and share ownership transfer occur before 2036." = true ∧
    x.premise "At contractual liability the buyer intends personal primary residence; the buyer first occupies as a residence after possession transfer and is a first-time buyer when share ownership transfers." = true ∧
    x.defeats "255(3)" = false ∧
    x.performed "Above $1,050,000 and below $1,575,000 multiply the capped 4.77% amount by the remaining fraction of the $525,000 band." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_255_2_1_G, and_assoc]

end rule_ETA_255_2_1_G

namespace rule_ETA_255_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_255_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the individual files within two years after share ownership transfers." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_255_3, and_assoc]

end rule_ETA_255_3

namespace rule_ETA_259_CLAIM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_CLAIM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "At a given time a registrant uses its reporting period containing that time. Others use the first two or last two fiscal quarters of their fiscal year, whichever pair contains that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_CLAIM, and_assoc]

end rule_ETA_259_CLAIM

namespace rule_ETA_259_CHARITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_CHARITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this section charity includes a non-profit organization operating otherwise than for profit a health care facility within paragraph (c) of the definition in Schedule V Part II s. 1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_CHARITY, and_assoc]

end rule_ETA_259_CHARITY

namespace rule_ETA_259_SELECTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_SELECTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Hospital authorities, municipalities, facility operators and external suppliers qualify. A school authority, university or public college qualifies when established and operated otherwise than for profit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_SELECTED, and_assoc]

end rule_ETA_259_SELECTED

namespace rule_ETA_259_FEDRATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_FEDRATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use 50% for a charity or qualifying non-profit outside the selected public service bodies; 83% for hospital authorities, facility operators and external suppliers; 68% for school authorities; 67% for universities and public colleges; 100% for municipalities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_FEDRATE, and_assoc]

end rule_ETA_259_FEDRATE

namespace rule_ETA_259_PROVRATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_PROVRATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "When a participating province has a qualifying harmonization agreement allowing these rebates and is prescribed for paragraph (f), its prescribed resident class uses the prescribed percentage for that class and province." = true ∧
    x.premise "Where paragraph (f) applies, SOR/91-37 s.5 prescribes: non-selected charities or qualifying non-profits, Ontario 82%, Nova Scotia/New Brunswick/PEI/Newfoundland and Labrador 50%; hospitals, Ontario 87%, Nova Scotia 83%, New Brunswick 100%; schools, Ontario 93%, Nova Scotia 68%, New Brunswick 100%; universities or public colleges, Ontario 78%, Nova Scotia 67%, with 100% in New Brunswick for public colleges only; municipalities, Ontario 78%, Nova Scotia/New Brunswick/Newfoundland and Labrador 57.14%; facility operators or external suppliers, Ontario 87%. Apply statutory rules where a prescribed percentage is absent." = true ∧
    x.candidate "For a participating-province resident charity or qualifying non-profit outside selected bodies use 50%. In Nova Scotia use 83% for hospital authorities, 68% for school authorities and 67% for universities or public colleges. Municipalities in Nova Scotia or New Brunswick use 57.14%. Otherwise use 0%, subject to the prescribed-class override." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_PROVRATE, and_assoc]

end rule_ETA_259_PROVRATE

namespace rule_ETA_256_REL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_REL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section a relation is a related individual or the individual's former spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_REL, and_assoc]

end rule_ETA_256_REL

namespace rule_ETA_256_SINGLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_SINGLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include multiple unit complexes having no more than two units, and other multiple unit complexes within paragraph (c) of the 123(1) residential complex definition with one or more units for supply as hotel, motel, inn, boarding house, lodging house or similar rooms that would be excluded without paragraph (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_SINGLE, and_assoc]

end rule_ETA_256_SINGLE

namespace rule_ETA_256_2_FIVE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_FIVE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual constructs or substantially renovates a single unit residential complex or residential condominium unit, personally or through an engaged person, for the individual's or a relation's primary residence." = true ∧
    x.premise "Fair market value at substantial completion is below $450,000. Tax was paid on sale of the land or an interest in it, on supply or importation of an improvement, or on supply or importation of the complex in the case of a mobile or floating home." = true ∧
    x.premise "The individual or a relation first occupies after work begins, or the individual transfers ownership by exempt sale before any individual occupies for residence or lodging." = true ∧
    x.premise "Include only federal tax under 165(1), 212 and 218 paid before the application is filed, subject to the late-improvement exclusion in (2.11)." = true ∧
    x.premise "All or substantially all of that tax was paid at 5%." = true ∧
    x.defeats "256(3)" = false ∧
    x.performed "Pay the lesser of 36% of qualifying tax and the applicable cap, multiplied by ($450,000 minus the greater of $350,000 and fair market value at substantial completion) divided by $100,000." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_FIVE, and_assoc]

end rule_ETA_256_2_FIVE

namespace rule_ETA_256_2_SIX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_SIX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual constructs or substantially renovates a single unit residential complex or residential condominium unit, personally or through an engaged person, for the individual's or a relation's primary residence." = true ∧
    x.premise "Fair market value at substantial completion is below $450,000. Tax was paid on sale of the land or an interest in it, on supply or importation of an improvement, or on supply or importation of the complex in the case of a mobile or floating home." = true ∧
    x.premise "The individual or a relation first occupies after work begins, or the individual transfers ownership by exempt sale before any individual occupies for residence or lodging." = true ∧
    x.premise "Include only federal tax under 165(1), 212 and 218 paid before the application is filed, subject to the late-improvement exclusion in (2.11)." = true ∧
    x.premise "All or substantially all of that tax was paid at 6%." = true ∧
    x.defeats "256(3)" = false ∧
    x.performed "Pay the lesser of 36% of qualifying tax and the applicable cap, multiplied by ($450,000 minus the greater of $350,000 and fair market value at substantial completion) divided by $100,000." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_SIX, and_assoc]

end rule_ETA_256_2_SIX

namespace rule_ETA_256_2_MIXED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_MIXED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual constructs or substantially renovates a single unit residential complex or residential condominium unit, personally or through an engaged person, for the individual's or a relation's primary residence." = true ∧
    x.premise "Fair market value at substantial completion is below $450,000. Tax was paid on sale of the land or an interest in it, on supply or importation of an improvement, or on supply or importation of the complex in the case of a mobile or floating home." = true ∧
    x.premise "The individual or a relation first occupies after work begins, or the individual transfers ownership by exempt sale before any individual occupies for residence or lodging." = true ∧
    x.premise "Include only federal tax under 165(1), 212 and 218 paid before the application is filed, subject to the late-improvement exclusion in (2.11)." = true ∧
    x.premise "Otherwise, use the lesser of $8,750 and $6,300 plus $2,520 times the fraction of tax paid at 7% plus $1,260 times the fraction paid at 6%." = true ∧
    x.defeats "256(3)" = false ∧
    x.performed "Pay the lesser of 36% of qualifying tax and the applicable cap, multiplied by ($450,000 minus the greater of $350,000 and fair market value at substantial completion) divided by $100,000." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_MIXED, and_assoc]

end rule_ETA_256_2_MIXED

namespace rule_ETA_256_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Entitled under (2) or would be if $1,500,000 replaced its references to $450,000." = true ∧
    x.premise "Construction or substantial renovation begins after March 19, 2025 and before 2031 and is substantially completed before 2036." = true ∧
    x.premise "The home is constructed or renovated for this individual's own primary residence; they are the first residential occupant after work begins, occupy before 2036, and qualify as a first-time buyer at the earlier of their first residential occupation and substantial completion." = true ∧
    x.premise "Count qualifying tax paid before the ordinary rebate application if value is below $450,000, otherwise before the additional rebate application." = true ∧
    x.defeats "256(3)" = false ∧
    x.performed "Add the lesser of $50,000 and qualifying tax times the remaining fraction of the $1 million to $1.5 million band, minus ordinary entitlement (deduct after multiplication)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_1, and_assoc]

end rule_ETA_256_2_1

namespace rule_ETA_256_2_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the individual" = true ∧
    x.defeats "256(2)(c)" = false ∧
    x.performed "Exclude tax on an acquired improvement to the complex being constructed or substantially renovated if the tax becomes payable more than two years after first occupation under (2)(d)(i) or (2.1)(c)(ii)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_11, and_assoc]

end rule_ETA_256_2_11

namespace rule_ETA_256_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The individual purchases or imports a home never used or occupied for residence or lodging, without filing with the Minister or submitting to the supplier a claim under 254(2), 254(2.1), 254.1(2) or 254.1(2.1)." = true ∧
    x.premise "The intended primary residence is for the individual or a relation. The first occupant is the individual or such a relation, or ownership transfers under an agreement for an exempt sale." = true ∧
    x.candidate "Treat the individual as having constructed the mobile or floating home, with substantial completion immediately before the earlier of the first occupation or exempt-sale ownership transfer in (c). Disregard foreign use or occupancy of an imported home." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_2, and_assoc]

end rule_ETA_256_2_2

namespace rule_ETA_256_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "The filing deadline is two years after the earliest applicable event: the date two years after first occupation under (2)(d)(i), ownership transfer under (2)(d)(ii), or substantial completion. Filing on the deadline or a later day the Minister allows qualifies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3, and_assoc]

end rule_ETA_256_3

namespace rule_ETA_259_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "On the last day of its claim period or of its fiscal year containing that period the person is designated a municipality for this section in respect of the specified activities. Exclude prescribed property and services." = true ∧
    x.premise "Use amounts in total tax charged for the claim period: supply to the person, import or bringing property into a participating province, deemed payment or collection, a 129(7) small supplier division adjustment, or a 171(4)(b) cessation-of-registration adjustment." = true ∧
    x.premise "Weight each eligible amount by intended extent of consumption, use or supply in designated activities at the time of that amount. Aggregate separately for each leg under the statutory base adjustments." = true ∧
    x.defeats "259(4.01) to (5)" = false ∧
    x.performed "Include the sum of the specified percentage times each eligible tax amount times its designated-activity use fraction. The formula input is the sum of the individually use-weighted amounts." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_A, and_assoc]

end rule_ETA_259_4_A

namespace rule_ETA_259_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "On the last day of its claim period or of its fiscal year containing that period the person is designated a municipality for this section in respect of the specified activities. Exclude prescribed property and services." = true ∧
    x.premise "Use amounts in total tax charged for the claim period: supply to the person, import or bringing property into a participating province, deemed payment or collection, a 129(7) small supplier division adjustment, or a 171(4)(b) cessation-of-registration adjustment." = true ∧
    x.premise "Weight each eligible amount by intended extent of consumption, use or supply in designated activities at the time of that amount. Aggregate separately for each leg under the statutory base adjustments." = true ∧
    x.premise "The person is outside the prescribed-class resident branch." = true ∧
    x.defeats "259(4.01) to (5)" = false ∧
    x.performed "For persons outside the prescribed-class participating-province resident branch add the sum of specified provincial percentage times each eligible provincial amount times its designated-activity use fraction." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_B, and_assoc]

end rule_ETA_259_4_B

namespace rule_ETA_259_4_B_PRESC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_B_PRESC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "On the last day of its claim period or of its fiscal year containing that period the person is designated a municipality for this section in respect of the specified activities. Exclude prescribed property and services." = true ∧
    x.premise "Use amounts in total tax charged for the claim period: supply to the person, import or bringing property into a participating province, deemed payment or collection, a 129(7) small supplier division adjustment, or a 171(4)(b) cessation-of-registration adjustment." = true ∧
    x.premise "Weight each eligible amount by intended extent of consumption, use or supply in designated activities at the time of that amount. Aggregate separately for each leg under the statutory base adjustments." = true ∧
    x.premise "The person belongs to the prescribed class and resides in a participating province." = true ∧
    x.premise "SOR/91-37 s.5.3 prescribes residence in at least two provinces. Sum each participating province of residence's component using the municipality percentage and intended use in designated activities in that province at the relevant time." = true ∧
    x.defeats "259(4.01) to (5)" = false ∧
    x.performed "For a prescribed-class resident of a participating province add the amount determined in the prescribed manner for the new harmonized value-added tax system to the federal component." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_B_PRESC, and_assoc]

end rule_ETA_259_4_B_PRESC

namespace rule_ETA_259_4_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the designated municipality" = true ∧
    x.performed "Exclude from B or E in (4) to the extent used in an input tax credit; reasonably regarded as already or potentially recoverable by rebate, refund or remission under another ETA section or federal Act; or included in an adjustment, refund or credit for which the person received a 232(3) credit note or issued a debit note." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_01, and_assoc]

end rule_ETA_259_4_01

namespace rule_ETA_259_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the application is after the first day in the fiscal year the person has selected public service body, charity or qualifying non-profit status, and within four years after the registrant's Division V return deadline for the period or, for a non-registrant, after the period's last day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_5, and_assoc]

end rule_ETA_259_5

namespace rule_ETA_259_TAX_CHARGED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_TAX_CHARGED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Count tax payable in the claim period or paid then before becoming payable on a supply, import or bringing into a participating province; exclude deemed-paid tax and tax for which s. 226 alone prevents an input tax credit under this first limb." = true ∧
    x.premise "Add amounts deemed collected during the period by 129(6), 129.1(4), 171(3), 183(4) or 191; add 183(5) or (6) deemed collections unless the person is a charity within 225.1(2)." = true ∧
    x.premise "Add allowance tax deemed paid under 174, other deemed payments under 175 or 180, and additions to net tax under 129(7) or 171(4)(b)." = true ∧
    x.candidate "Total tax charged is the aggregate of the specified actual, deemed and net-tax adjustment amounts for that property or service and period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_TAX_CHARGED, and_assoc]

end rule_ETA_259_TAX_CHARGED

namespace rule_ETA_259_NCT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_NCT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Include amounts used in determining an input tax credit for the period on the property/service, amounts reasonably considered recovered or recoverable under another ETA section or a federal Act by rebate, refund or remission, and amounts included in adjustments, refunds or credits where the person received a 232(3) credit note or issued a debit note." = true ∧
    x.candidate "Non-creditable tax charged is the positive excess of total tax charged over the aggregate of amounts within that total satisfying any of the recovery tests. Count each such amount once." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_NCT, and_assoc]

end rule_ETA_259_NCT

namespace rule_ETA_259_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the rebate claimant" = true ∧
    x.premise "For a property/service in the claim period use the (a)(i)–(iv) amounts, the (a)(v) amounts added under 129(7), and the (a)(v) input credits added under 171(4)(b) in the definition of non-creditable tax charged." = true ∧
    x.performed "When computing (3)(a) or (4)(a), remove the 165(2), 212.1, 218.1 and Division IV.1 tax payable or deemed paid or collected from the specified amounts. Apply the same exclusion to (4.1)(a) only if the specified provincial percentage is zero and the claimant is a selected body in (a)–(e), or in (f) or (g) while resident in Newfoundland and Labrador." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_2, and_assoc]

end rule_ETA_259_4_2

namespace rule_ETA_259_4_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the rebate claimant" = true ∧
    x.premise "For a property/service in the claim period use the (a)(i)–(iv) amounts, the (a)(v) amounts added under 129(7), and the (a)(v) input credits added under 171(4)(b) in the definition of non-creditable tax charged." = true ∧
    x.performed "When computing (3)(b) and (4)(b), remove the 165(1), 212 and 218 tax payable or deemed paid or collected from the specified amounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_21, and_assoc]

end rule_ETA_259_4_21

namespace rule_ETA_259_4_1_PRESC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_1_PRESC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is both a selected public service body and a charity, public institution or qualifying non-profit organization and has a rebate, if any, under (3) or (4) on property or services for the claim period." = true ∧
    x.premise "The person belongs to the prescribed class and resides in a participating province." = true ∧
    x.premise "SOR/91-37 s.5.4(1) prescribes selected bodies that are charities, public institutions or qualifying non-profits. Under (2) exclude s.4 supplies. Add 50% of total federal qualifying amounts, provincial base components under (b) using its zero/50% rules, and the applicable activity-specific increments under (c) onward. Each increment uses the qualifying amount and intended-use share; the provincial incremental percentage has a zero floor. Activity, capacity, resident province and s.5.1 relevant time select the inputs. The full multi-activity aggregation remains a prescribed input." = true ∧
    x.defeats "259(4.2)" = false ∧
    x.defeats "259(4.21)" = false ∧
    x.candidate "For a prescribed-class resident in a participating province, the overlap rebate equals the prescribed harmonized-system amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_1_PRESC, and_assoc]

end rule_ETA_259_4_1_PRESC

namespace rule_ETA_259_4_1_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_1_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is both a selected public service body and a charity, public institution or qualifying non-profit organization and has a rebate, if any, under (3) or (4) on property or services for the claim period." = true ∧
    x.premise "Use the statutory (4)(a) and (b) tax items, individually weighted by intended use and summed separately. Apply (4.2) to the 50% base when its conditions hold." = true ∧
    x.premise "For a non-designated person, C covers the 123(1)(b) municipality's local authority responsibilities; for hospital authorities the public hospital, qualifying facility making facility supplies or making facility, ancillary or home medical supplies; for facility operators the same except the public hospital; for external suppliers the three supply types; otherwise the specified education operations." = true ∧
    x.premise "For a non-designated person's F, use the 123(1)(b) municipality's local authority responsibilities, otherwise public hospital or specified education operations. Education comprises recognized degree-granting institutions, affiliated colleges or their research bodies, elementary/secondary schools, post-secondary colleges or technical institutes." = true ∧
    x.defeats "259(4.2)" = false ∧
    x.defeats "259(4.21)" = false ∧
    x.candidate "Outside the prescribed resident class, add 50% of non-creditable tax charged to the (4)(a)/(b) amounts computed as if (4) applied. For selected categories (a)–(g) subtract 50 percentage points from the applicable federal rate. The provincial increment uses the applicable (a)–(e) selected-body rate less 50 points with a zero floor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_1_OTHER, and_assoc]

end rule_ETA_259_4_1_OTHER

namespace rule_ETA_256_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The lessee receives a Schedule V Part I s. 6.1 or 6.11 exempt land supply for onward supply including the land or an arrangement over property including it." = true ∧
    x.premise "The onward exempt supply is not exempt only under 6(b). It gives residential possession/use by lease, licence or similar arrangement for residence or lodging, or falls within s. 7 other than a 7(a) supply to a 7(a)(ii) person. It produces a deemed supply by the lessee under 190(3)–(5) or 191." = true ∧
    x.premise "Count tax payable before the deemed supply on the landlord's last acquisition, including tax that would be payable but for s. 167, and tax payable on subsequent improvements acquired, imported or brought into a participating province and used before that time to improve the property." = true ∧
    x.defeats "256.1(2)" = false ∧
    x.performed "Pay each owner or lessee other than the particular lessee the acquisition and improvement tax less all other rebates and input credits the landlord was entitled to claim on those amounts." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_1_1, and_assoc]

end rule_ETA_256_1_1

namespace rule_ETA_256_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the landlord rebate unless the owner or lessee applies by the day two years after the lessee's deemed supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_1_2, and_assoc]

end rule_ETA_256_1_2

namespace rule_ETA_256_2_FIRST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_FIRST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "First use starts after substantial completion of construction or last substantial renovation of the unit or, for a multiple unit complex, of the complex or addition containing it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_FIRST, and_assoc]

end rule_ETA_256_2_FIRST

namespace rule_ETA_256_2_AREA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_AREA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the unit's square metres divided by the square metres occupied by all residential units in the same complex or addition. This variable-denominator fraction is supplied as an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_AREA, and_assoc]

end rule_ETA_256_2_AREA

namespace rule_ETA_256_2_CONTENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_CONTENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Compute basic tax content at the relevant time ignoring s. 123(1) element A(v) and excluding tax under 165(2), 212.1(2), 218.1(1) and Division IV.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_CONTENT, and_assoc]

end rule_ETA_256_2_CONTENT

namespace rule_ETA_256_2_REL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_REL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use relation as defined in 256(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_REL, and_assoc]

end rule_ETA_256_2_REL

namespace rule_ETA_256_2_SELF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_SELF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A residential unit qualifies if a suite or room in a hotel, motel, inn, boarding or lodging house or a residence for students, seniors, disabled or other individuals; alternatively it has private kitchen, bath and living area." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_SELF, and_assoc]

end rule_ETA_256_2_SELF

namespace rule_ETA_256_2_UNIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_UNIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "At or immediately before the time the person owns, co-owns, leases, subleases or possesses the unit as purchaser, or leases or subleases the containing complex. At the time the unit is self-contained." = true ∧
    x.premise "Hold for exempt supplies under Schedule V Part I 5.1, 6.1, 6.11 or 7, or exempt supplies including leased residential occupation, or as the person's primary residence in a complex with another qualifying unit independently of that own-use branch." = true ∧
    x.premise "First use actually or reasonably expected: the person's or their relation's or the lessor's or their relation's primary residence for at least a year, or less if followed by qualifying leased occupancy. Alternatively each tenant occupies continuously under one or more leases as primary residence for at least a year, or less if ending in sale for the buyer's or relation's primary residence or takeover for the person's, lessor's or their relation's primary residence." = true ∧
    x.premise "Except on that last takeover, planned later own occupancy or leasing for residence/lodging to a relation, shareholder, member, partner or non-arm's-length individual must reasonably be expected to be the occupier's primary residence." = true ∧
    x.candidate "A prescribed unit qualifies outright. Otherwise apply the following tenure, holding purpose, first-use and subsequent-use conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_UNIT, and_assoc]

end rule_ETA_256_2_UNIT

namespace rule_ETA_256_2_LEASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_LEASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Read lease throughout this section as including licence or similar arrangement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_LEASE, and_assoc]

end rule_ETA_256_2_LEASE

namespace rule_ETA_256_2_2_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_2_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For taxable supplies of a complex or addition satisfying (3.1)(a) or (b), also accept first use as a residence for students attending the non-profit university, public college or school of the non-profit school authority holding the unit. Each institution must be established and operated otherwise than for profit. Apply for this section and the Real Property Regulations except prescribed provisions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_2_01, and_assoc]

end rule_ETA_256_2_2_01

namespace rule_ETA_256_2_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "SOR/2024-157 s.4.1 requires that the taxable supply not be an excluded equity housing supply." = true ∧
    x.premise "SOR/2024-157 s.3.1 covers a taxable sale of the complex, an interest or an addition to a corporation, including a cooperative. It makes a share supply giving the holder the right to possess a unit or the right to enter a proprietary or similar lease. The supply is excluded equity housing if a subsequent share supply for higher total consideration would not be prohibited by the incorporating statute, charter, articles, by-laws, shareholder/member contracts with the corporation or contracts among shareholders/members. Count all consideration for the share and interests in the corporation, complex or unit." = true ∧
    x.candidate "For (3), (5) and 255 treat the cooperative as outside the cooperative category on a taxable supply to it of (3.1) prescribed property satisfying (3.1)(a) or (b) and prescribed conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_2_1, and_assoc]

end rule_ETA_256_2_2_1

namespace rule_ETA_256_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A non-cooperative non-builder buys the complex or interest by taxable sale from another person, or a builder leases residential possession or use of a unit causing a s. 191 deemed sale and purchase of the complex/addition. The complex/addition is or includes a qualifying unit. There is no input tax credit entitlement on the actual or deemed purchase." = true ∧
    x.premise "For single-unit complexes and condos taxShare is one and unitValue is unit FMV at the statutory time. Otherwise taxShare is unit floor share and unitValue is that share times complex/addition FMV." = true ∧
    x.premise "federalTax165_1 is federal 165(1) tax on the actual or deemed purchase." = true ∧
    x.premise "Use gross federalTax165_1, never a previously reduced base. For 256.2(6.1) set entitledBefore and entitledAfter to 1 for entitlement to this particular rebate, otherwise 0, respectively immediately after the last amendment assented to before February 26, 2008 and immediately after assent to the Budget Implementation Act, 2008. Supply samePersonTransitionRebates as the sum under ss. 256.3–256.77 payable to this same person on this same complex, interest or addition only. Exclude other payees and other property. Reduce the tax once, before the unit calculation, only on a 0 to 1 change." = true ∧
    x.defeats "256.2(3.1)" = false ∧
    x.defeats "256.2(3.2)" = false ∧
    x.defeats "256.2(3.3)" = false ∧
    x.defeats "256.2(3.4)" = false ∧
    x.defeats "256.2(7)" = false ∧
    x.defeats "256.2(8)" = false ∧
    x.defeats "256.2(8)(a)" = false ∧
    x.defeats "256.2(8)(b)" = false ∧
    x.performed "Sum the statutory per-unit amounts for the units qualifying at first tax payable or deemed paid. Under s. 125 count a negative unit result as zero before summing. Under s. 125 treat a negative result of the separate A1 × A2 formula as zero before comparing it with $6,300." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_3, and_assoc]

end rule_ETA_256_2_3

namespace rule_ETA_256_2_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "SOR/2024-157 s.4(1) excludes an excluded equity housing supply. Under (a) require an addition or a complex/interest outside the excluded renovated housing supply category. Under (b) the converted property had to exist, be outside construction and not be in residential-complex use on September 13, 2023. Under (2)/(3) test the particular complex or addition: at least four units with four each having private kitchen, bath and living area, or at least ten units. All or substantially all units must be qualifying units held for an eligible purpose at the statutory time. For an addition, also test eligible purpose for all or substantially all units of the combined complex and addition." = true ∧
    x.premise "SOR/2024-157 s.3.1 covers a taxable sale of the complex, an interest or an addition to a corporation, including a cooperative. It makes a share supply giving the holder the right to possess a unit or the right to enter a proprietary or similar lease. The supply is excluded equity housing if a subsequent share supply for higher total consideration would not be prohibited by the incorporating statute, charter, articles, by-laws, shareholder/member contracts with the corporation or contracts among shareholders/members. Count all consideration for the share and interests in the corporation, complex or unit." = true ∧
    x.premise "Under regulation s.2 eligible purpose means a purpose in 256.2(1) qualifying residential unit (a)(ii)(A) or (A.1). Under regulation s.3 the substantially renovated complex must have been held or used as residential immediately before renovation. Exclude a 191(3) self-supply resulting from the renovation. Also exclude a sale to a non-builder or a supply of an interest if no individual occupied the complex as residence or lodging after substantial completion." = true ∧
    x.candidate "Use (3.2) for prescribed purpose-built property and conditions. Sale to a non-builder of a complex or interest, or of a complex/addition to a builder otherwise than under 190(1), requires construction or last substantial renovation begun after September 13, 2023 and before 2031, substantially completed before 2036. Alternatively the 190(1) conversion builder receives a deemed sale and necessary conversion work meets those dates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_1, and_assoc]

end rule_ETA_256_2_3_1

namespace rule_ETA_256_2_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where (3.1) applies replace the (3) per-unit calculation with full 165(1) tax payable on purchase or deemed paid times that unit's floor share." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_2, and_assoc]

end rule_ETA_256_2_3_2

namespace rule_ETA_256_2_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply (3.4) when the university, public college or school authority builder constructs or substantially renovates primarily to house its students, would self-supply under 191 absent 191(6), and the hypothetical purchase at that time meets the prescribed-property, prescribed conditions and (3.1)(a) or (b) tests." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_3, and_assoc]

end rule_ETA_256_2_3_3

namespace rule_ETA_256_2_3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Under (3.3) deem the (3)(a)(ii) and (b)–(d) tests met, substitute the hypothetical 191 purchase and its time under (3.3)(c), and replace the per-unit amount with the hypothetical 193 or 257 entitlement absent 191(6), using qualifying basic tax content, times unit floor share." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_3_4, and_assoc]

end rule_ETA_256_2_3_4

namespace rule_ETA_256_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A non-cooperative builder makes an exempt building sale under Schedule V Part I 5.1 and an exempt lease or assignment of land under s. 7 with continuous use/possession for at least twenty years or a purchase option. Section 191 produces a deemed taxable sale/purchase and tax paid. No input credit entitlement. For a multiple unit complex/addition at least one qualifying unit exists at that time; sum only qualifying units. For an exempt single-unit or condo sale the buyer qualifies under 254.1(2)." = true ∧
    x.premise "For single-unit complexes and condos taxShare is one and unitValue is unit FMV at the statutory time. Otherwise taxShare is unit floor share and unitValue is that share times complex/addition FMV." = true ∧
    x.premise "Use gross federalTax165_1, never a previously reduced base. For 256.2(6.1) set entitledBefore and entitledAfter to 1 for entitlement to this particular rebate, otherwise 0, respectively immediately after the last amendment assented to before February 26, 2008 and immediately after assent to the Budget Implementation Act, 2008. Supply samePersonTransitionRebates as the sum under ss. 256.3–256.77 payable to this same person on this same complex, interest or addition only. Exclude other payees and other property. Reduce the tax once, before the unit calculation, only on a 0 to 1 change." = true ∧
    x.defeats "256.2(7)" = false ∧
    x.defeats "256.2(8)" = false ∧
    x.defeats "256.2(8)(a)" = false ∧
    x.defeats "256.2(8)(b)" = false ∧
    x.performed "Use only subsection 165(1) tax deemed paid at the particular time for federalTax165_1. Sum the per-unit ordinary calculation less the buyer's entitlements under both 254.1(2) and (2.1). Under s. 125 count each negative result after both deductions as zero before summing. Under s. 125 treat a negative result of the separate A1 × A2 formula as zero before comparing it with $6,300." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_4, and_assoc]

end rule_ETA_256_2_4

namespace rule_ETA_256_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The cooperative buys a complex or interest by taxable sale as non-builder, or leases as builder under Schedule V Part I s. 6 causing a 191 deemed sale/purchase and tax payment. No input credit entitlement. The cooperative first gives post-construction/last substantial renovation occupancy under a s. 6 exempt supply when the unit qualifies." = true ∧
    x.premise "For taxShare use one for a single unit complex only; otherwise use the floor share. For unitValue use own FMV for single units and condos, otherwise floor share times complex FMV, at first tax payable or deemed payment." = true ∧
    x.premise "Use gross federalTax165_1, never a previously reduced base. For 256.2(6.1) set entitledBefore and entitledAfter to 1 for entitlement to this particular rebate, otherwise 0, respectively immediately after the last amendment assented to before February 26, 2008 and immediately after assent to the Budget Implementation Act, 2008. Supply samePersonTransitionRebates as the sum under ss. 256.3–256.77 payable to this same person on this same complex, interest or addition only. Exclude other payees and other property. Reduce the tax once, before the unit calculation, only on a 0 to 1 change." = true ∧
    x.defeats "256.2(7)" = false ∧
    x.defeats "256.2(8)" = false ∧
    x.defeats "256.2(8)(a)" = false ∧
    x.defeats "256.2(8)(b)" = false ∧
    x.performed "For federalTax165_1 use only subsection 165(1) tax payable on the purchase or deemed paid on the deemed purchase. For the qualifying unit pay the per-unit amount less the recipient's 255(2) and (2.1) entitlements. Under s. 125 count a negative result after both deductions as zero. Under s. 125 treat a negative result of the separate A1 × A2 formula as zero before comparing it with $6,300." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_5, and_assoc]

end rule_ETA_256_2_5

namespace rule_ETA_256_2_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Schedule V Part I 7(a) supply to a 7(a)(i) person with a unit affixed or to be affixed for individuals' primary residence, or 7(b) trailer park site. Sections 190(3)–(5), 200(2), 206(4) or 207(1) produce a deemed taxable sale/purchase and tax payment; no input credit entitlement." = true ∧
    x.premise "Use land FMV for 7(a), otherwise park/addition FMV divided by its total sites at that time (variable denominator supplied as a per-site input)." = true ∧
    x.defeats "256.2(7)" = false ∧
    x.defeats "256.2(8)" = false ∧
    x.defeats "256.2(8)(a)" = false ∧
    x.defeats "256.2(8)(b)" = false ∧
    x.performed "Apply 36% to the deemed 165(1) tax if taxed at land FMV, otherwise to qualifying basic tax content where deemed tax equals basic tax content. Multiply by the remaining fraction of the $87,500–112,500 band. Under s. 125 count a negative result as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_6, and_assoc]

end rule_ETA_256_2_6

namespace rule_ETA_256_2_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Use gross federalTax165_1, never a previously reduced base. For 256.2(6.1) set entitledBefore and entitledAfter to 1 for entitlement to this particular rebate, otherwise 0, respectively immediately after the last amendment assented to before February 26, 2008 and immediately after assent to the Budget Implementation Act, 2008. Supply samePersonTransitionRebates as the sum under ss. 256.3–256.77 payable to this same person on this same complex, interest or addition only. Exclude other payees and other property. Reduce the tax once, before the unit calculation, only on a 0 to 1 change." = true ∧
    x.candidate "Subtract all 256.3–256.77 rebates payable to that same person on the complex, interest or addition from the 165(1) tax base for (3)–(5) where the person lacked entitlement under the last pre-February 26, 2008 assented amendment but qualified immediately after assent to the Budget Implementation Act, 2008." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_6_1, and_assoc]

end rule_ETA_256_2_6_1

namespace rule_ETA_256_2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "For (5) use month of the exempt supply expressly referenced in (7)(a)(i); for (6) deemed payment; for (3.4) student residence use the (3.3)(c) hypothetical time; otherwise first unit/complex/addition or interest tax payable or deemed paid." = true ∧
    x.premise "Pay all tax on taxable supplies received from another person. For deemed collections report the tax on the Division V return for that period and remit all reported net tax remittable." = true ∧
    x.performed "Withhold unless the application arrives within two years after the applicable month-end and the tax-payment/reporting conditions are met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_7, and_assoc]

end rule_ETA_256_2_7

namespace rule_ETA_256_2_8_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_8_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a multiple unit complex of ten or more units, where substantially all satisfy the qualifying unit first-use condition in (1)(a)(iii), treat all units as satisfying that condition then." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_8_A, and_assoc]

end rule_ETA_256_2_8_A

namespace rule_ETA_256_2_8_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_8_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Except for self-contained residence definition (a) units, combine both units in a two-unit complex into one and treat the complex as single rather than multiple. A unit with direct internal access, even by key, to another unit's living area is part of that unit and loses separate status." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_8_B, and_assoc]

end rule_ETA_256_2_8_B

namespace rule_ETA_256_2_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rental rebate if any tax would otherwise enter the person's 254, 256, 256.1 or 259 rebate. Exclude from computation tax the person need not pay or remit, or may recover by rebate, refund or remission, under another federal Act or other law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_9, and_assoc]

end rule_ETA_256_2_9

namespace rule_ETA_256_2_9_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_9_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "256.2(9)" = false ∧
    x.candidate "Where a public service body has a 259 entitlement on the same 165(1) purchase or deemed purchase, (3.1) applies and it files under (7) for (3), omit 259 from (9)'s overlap list. Exclude all tax used for (3) from its 259 calculation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_9_1, and_assoc]

end rule_ETA_256_2_9_1

namespace rule_ETA_256_2_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_2_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.premise "The seller was entitled to claim the subsection (3) rebate for this qualifying unit." = true ∧
    x.premise "A qualifying unit outside a multiple unit complex is sold within one year after first post-completion residential occupancy. The buyer does not acquire it as their or their relation's primary residence. Exclude sales deemed under 183 or 184." = true ∧
    x.performed "Repay the (3) rebate plus interest on it at the prescribed rate less two percentage points annually, from payment or application through repayment to the Receiver General." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_2_10, and_assoc]

end rule_ETA_256_2_10

namespace rule_ETA_259_ANCILLARY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_ANCILLARY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include an exempt organizing or coordination service for facility or home medical supplies with non-nominal medical funding. Alternatively include the portion of an exempt supply (excluding facility, home medical, prescribed and financial services as applicable) actually or reasonably expected to be used or consumed to make a facility supply, with non-nominal medical funding on that portion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_ANCILLARY, and_assoc]

end rule_ETA_259_ANCILLARY

namespace rule_ETA_259_EXTERNAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_EXTERNAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A charity, public institution or qualifying non-profit other than a hospital authority or facility operator that makes ancillary, facility or home medical supplies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_EXTERNAL, and_assoc]

end rule_ETA_259_EXTERNAL

namespace rule_ETA_259_OP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_OP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A charity, public institution or qualifying non-profit other than a hospital authority that operates a qualifying facility." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_OP, and_assoc]

end rule_ETA_259_OP

namespace rule_ETA_259_FACSUP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_FACSUP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Active direction, supervision or involvement is reasonably expected from a practising physician, midwife, nurse practitioner or prescribed person acting in prescribed circumstances." = true ∧
    x.premise "For chronic care requiring overnight stay, the process requires or is reasonably expected to require an RN on site and a physician or nurse practitioner on site or on call whenever the individual is there; medical management and a range of therapeutic services including registered nursing throughout; and the day or part-day must not be all or substantially all time without those services." = true ∧
    x.premise "A supplier other than the operator must receive or be owed non-nominal medical funding." = true ∧
    x.candidate "An exempt non-prescribed supply of property made available, or service rendered, to an individual in a public hospital or qualifying facility in a medically necessary care process carried out there in whole or part, for health maintenance, prevention, diagnosis, treatment or palliation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_FACSUP, and_assoc]

end rule_ETA_259_FACSUP

namespace rule_ETA_259_HOME

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_HOME x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "After a practising physician, nurse practitioner or prescribed person in prescribed circumstances identifies or confirms that care at the individual's residence or lodging outside a hospital or qualifying facility is appropriate, the property is made available or the service rendered there." = true ∧
    x.premise "The responsible coordinator authorizes it and can reasonably be expected to consult such a practitioner or refer on an ongoing basis to their instructions. All or substantially all of the supply excludes meals, accommodation, ordinary domestic services, daily living assistance and social, recreational or related psychosocial services. Non-nominal medical funding is paid or payable to the supplier." = true ∧
    x.candidate "An exempt non-prescribed supply outside facility supplies in a medically necessary process of health maintenance, prevention, diagnosis, treatment or palliation for an individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_HOME, and_assoc]

end rule_ETA_259_HOME

namespace rule_ETA_259_MEDFUND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_MEDFUND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Include forgivable loans; exclude other loans and statutory tax, duty or fee refunds, remissions, rebates or credits." = true ∧
    x.premise "Payer is government or a charity, public institution or qualifying non-profit with an organizing/coordinating public health-care delivery purpose whose relevant public health-care delivery activities in the fiscal year of supply are reasonably expected to be funded primarily by government." = true ∧
    x.candidate "Money paid or payable to the supplier for health care services to financially assist the particular supply or as consideration for it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_MEDFUND, and_assoc]

end rule_ETA_259_MEDFUND

namespace rule_ETA_259_MIDWIFE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_MIDWIFE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person entitled by provincial law to practise midwifery." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_MIDWIFE, and_assoc]

end rule_ETA_259_MIDWIFE

namespace rule_ETA_259_MUNI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_MUNI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Extend municipality to a ministerially designated person only for designated activities involving supplies of municipal services other than taxable supplies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_MUNI, and_assoc]

end rule_ETA_259_MUNI

namespace rule_ETA_259_PHYS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_PHYS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person entitled by provincial law to practise medicine." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_PHYS, and_assoc]

end rule_ETA_259_PHYS

namespace rule_ETA_259_QUALFUND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_QUALFUND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payer is government or a charity, public institution or qualifying non-profit with an organizing/coordinating public health-care delivery purpose whose relevant public health-care delivery activities in the fiscal year of supply are reasonably expected to be funded primarily by government." = true ∧
    x.premise "Include forgivable loans; exclude other loans and statutory tax, duty or fee refunds, remissions, rebates or credits." = true ∧
    x.candidate "Readily ascertainable money payable or paid to the operator for public health-care delivery, supporting operation in its fiscal year or part, as consideration for exempt provision of the facility for making facility supplies there, or for facility supplies of property or services provided there in that period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_QUALFUND, and_assoc]

end rule_ETA_259_QUALFUND

namespace rule_ETA_259_ACTIVITIES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_ACTIVITIES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use activities in (4.1)(b)(iii)(B) through (D) except operating a public hospital." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_ACTIVITIES, and_assoc]

end rule_ETA_259_ACTIVITIES

namespace rule_ETA_259_SPECSUP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_SPECSUP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Either a taxable supply to the person after December 31, 2004 of property owned on that date by the person or someone related at the supply time, or a taxable supply deemed made by the person under 211(4) after December 30, 2004 of property owned on that day by the person or its last vendor to the person who was related on the sale date." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_SPECSUP, and_assoc]

end rule_ETA_259_SPECSUP

namespace rule_ETA_259_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the operator's fiscal year or part a facility or part outside a public hospital qualifies if ordinary public services there would be facility supplies on substituting this facility/part for the statutory hospital/facility references, non-nominal qualifying funding is paid or payable for that period, and recognized or legally provided federal or provincial health-care facility accreditation, licence or authorization applies in the period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2_1, and_assoc]

end rule_ETA_259_2_1

namespace rule_ETA_256_21_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "If a participating province's harmonization agreement allows residential property rebates relating to its new harmonized value-added tax system, pay the prescribed person or class for prescribed property in prescribed circumstances according to the prescribed computation." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_1, and_assoc]

end rule_ETA_256_21_1

namespace rule_ETA_256_21_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold a rebate under (1) unless the person applies within the prescribed time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_2, and_assoc]

end rule_ETA_256_21_2

namespace rule_ETA_256_21_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the prescribed person or class member" = true ∧
    x.defeats "256.21(6)" = false ∧
    x.invoked "In prescribed circumstances pay or credit a prescribed-class individual who submits the application in prescribed manner, in prescribed form with prescribed information. Exclude a rebate prescribed for (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_3, and_assoc]

end rule_ETA_256_21_3

namespace rule_ETA_256_21_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person receiving the application under (3)" = true ∧
    x.performed "Transmit the application in prescribed manner by the Division V return deadline for the reporting period of payment or credit." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_4_A, and_assoc]

end rule_ETA_256_21_4_A

namespace rule_ETA_256_21_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "297(4)" = false ∧
    x.performed "For a rebate application submitted under (3), no 297(4) interest is payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_4_B, and_assoc]

end rule_ETA_256_21_4_B

namespace rule_ETA_256_21_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the payer and recipient" = true ∧
    x.performed "If the payer under (3) knew or ought to have known the recipient was ineligible or overpaid, both owe the full rebate or excess under 264 to the Receiver General jointly and severally or solidarily." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_5, and_assoc]

end rule_ETA_256_21_5

namespace rule_ETA_256_21_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person prescribed for (1)" = true ∧
    x.invoked "Assign a prescribed transition rebate payable under (1) in prescribed circumstances to the prescribed assignee or class." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_6, and_assoc]

end rule_ETA_256_21_6

namespace rule_ETA_256_21_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the party filing the assignment" = true ∧
    x.performed "Use the prescribed form and information and file in prescribed manner with the Minister on or before the day four years after the province's harmonization date." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_7, and_assoc]

end rule_ETA_256_21_7

namespace rule_ETA_256_21_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Crown in right of Canada" = true ∧
    x.defeats "all equitable and statutory rights of set-off in favour of Her Majesty in right of Canada" = false ∧
    x.candidate "The (6) assignment does not bind the Crown. The Minister need not pay the assignee, the Crown incurs no liability to the assignee, and the assignee's rights remain subject to all Crown rights of equitable or statutory set-off." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_8, and_assoc]

end rule_ETA_256_21_8

namespace rule_ETA_256_21_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the assignee and assignor" = true ∧
    x.performed "If the assignee under (6) knows or ought to know that the assignor is ineligible or the assignment exceeds the rebate, both owe the full rebate or excess under 264 jointly and severally or solidarily." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_9, and_assoc]

end rule_ETA_256_21_9

namespace rule_ETA_256_21_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_21_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "At any time assess the assignee on a (9) amount. Apply sections 296–311 with the necessary modifications." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_21_10, and_assoc]

end rule_ETA_256_21_10

namespace rule_ETA_256_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation has no input tax credit or other rebate entitlement on this tax." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_1, and_assoc]

end rule_ETA_256_3_1

namespace rule_ETA_256_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation is entitled under 256.2(3) for a unit in the complex. Deduct one seventh of its 256.2(3) entitlement for the complex." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_2, and_assoc]

end rule_ETA_256_3_2

namespace rule_ETA_256_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation qualifies under section 259 on the tax and has no input credit or further rebate entitlement except this subsection. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_3, and_assoc]

end rule_ETA_256_3_3

namespace rule_ETA_256_3_4_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_4_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. It qualifies under section 259. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_4_I, and_assoc]

end rule_ETA_256_3_4_I

namespace rule_ETA_256_3_4_II

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_4_II x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. It has no section 259 entitlement. It is or reasonably expects to be entitled under 256.2 for a unit, or a share is or will be sold (or can reasonably be expected to be sold) to an individual as their or their 255(1) relation's primary residence with actual or reasonably expected 255 entitlement. Use 36% of the corporation's 165(1) tax as B." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_4_II, and_assoc]

end rule_ETA_256_3_4_II

namespace rule_ETA_256_3_4_III

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_4_III x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. Neither (i) nor (ii) applies; use zero for B." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_4_III, and_assoc]

end rule_ETA_256_3_4_III

namespace rule_ETA_256_3_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The individual qualifies under 254(2). Total consideration includes the complex and any other taxable interest in it on which the individual paid 165(1) tax at 7%. Deduct one seventh of the 254(2) entitlement on the complex." = true ∧
    x.defeats "256.3(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_5, and_assoc]

end rule_ETA_256_3_5

namespace rule_ETA_256_3_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "For a supply to two or more individuals apply (5) to all as a group; only the individual who applied under section 254 may apply under (5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_6, and_assoc]

end rule_ETA_256_3_6

namespace rule_ETA_256_3_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_3_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the person files within two years after the day ownership of the complex transfers to that person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_3_7, and_assoc]

end rule_ETA_256_3_7

namespace rule_ETA_259_5_1_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.premise "Supply tax became payable in the original claim period. The supplier did not charge it before the end of the last claim period ending within four years after the original period ended." = true ∧
    x.premise "The supplier gives written notice of the Minister's assessment against the supplier. The recipient pays after the last such period and before including the tax in a claimed section 259 rebate." = true ∧
    x.candidate "Treat the tax as becoming payable in the payment period instead of the original period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_E, and_assoc]

end rule_ETA_259_5_1_E

namespace rule_ETA_259_5_1_F_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_F_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.premise "Supply tax became payable in the original claim period. The supplier did not charge it before the end of the last claim period ending within four years after the original period ended." = true ∧
    x.premise "The supplier gives written notice of the Minister's assessment against the supplier. The recipient pays after the last such period and before including the tax in a claimed section 259 rebate." = true ∧
    x.invoked "Claim the incremental rebate attributable to (5.1) in a separate application for the payment period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_F_I, and_assoc]

end rule_ETA_259_5_1_F_I

namespace rule_ETA_259_5_1_F_II

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_F_II x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Supply tax became payable in the original claim period. The supplier did not charge it before the end of the last claim period ending within four years after the original period ended." = true ∧
    x.premise "The supplier gives written notice of the Minister's assessment against the supplier. The recipient pays after the last such period and before including the tax in a claimed section 259 rebate." = true ∧
    x.performed "Withhold that incremental portion unless claimed after the fiscal year begins and after the first day in that year with selected public service body, charity or qualifying non-profit status. A registrant must file by the Division V return deadline for the payment period; a nonregistrant must file within one month after that period ends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_F_II, and_assoc]

end rule_ETA_259_5_1_F_II

namespace rule_ETA_259_5_1_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.premise "Supply tax became payable in the original claim period. The supplier did not charge it before the end of the last claim period ending within four years after the original period ended." = true ∧
    x.premise "The supplier gives written notice of the Minister's assessment against the supplier. The recipient pays after the last such period and before including the tax in a claimed section 259 rebate." = true ∧
    x.candidate "Apply (5) to the balance of the rebate as if it concerned separate property or a separate service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_5_1_G, and_assoc]

end rule_ETA_259_5_1_G

namespace rule_ETA_259_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.defeats "259(10)" = false ∧
    x.defeats "259(11)" = false ∧
    x.performed "File at most one application per claim period, subject to the branch exceptions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_6, and_assoc]

end rule_ETA_259_6

namespace rule_ETA_259_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.premise "No application for any period has claimed it. File within two years after the original Division V return deadline for a registrant or after the day three months after the last day of the original period for a nonregistrant." = true ∧
    x.premise "From the first day of the original period through the last day of the later period, the claimant neither gains nor loses charity, public institution, qualifying non-profit, designated municipality or any selected public service body (a)–(g) status. Every applicable statutory or regulatory percentage must stay constant if the tax had become payable and been paid each day." = true ∧
    x.invoked "Claim an omitted property or service rebate in a subsequent period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_6_1, and_assoc]

end rule_ETA_259_6_1

namespace rule_ETA_259_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.performed "A person entitled under (3) or (4), active in separate branches or divisions and authorized under 239(2) to file separate Division V returns for a branch or division must file separately for it and may file at most once per claim period for it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_10, and_assoc]

end rule_ETA_259_10

namespace rule_ETA_259_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.candidate "For a person entitled under (3) or (4) with activities in separate branches or divisions and no application under 239, apply 239 with activities for commercial activities, section 259 applications for returns, and person for registrant. Once authorized by this route, file at most one application per branch or division per period and file separate Division V returns for the branch or division if Division V returns are required." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_11, and_assoc]

end rule_ETA_259_11

namespace rule_ETA_259_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the prescribed person" = true ∧
    x.invoked "Determine the section 259 rebate according to the prescribed rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_12, and_assoc]

end rule_ETA_259_12

namespace rule_ETA_259_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "If the specified percentage instead of 57.14% increases an approved (3) or (4) municipal rebate for a period, release the increase and identifying information for publication by the Government of Canada. On publication the information loses confidentiality under 295." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_13, and_assoc]

end rule_ETA_259_13

namespace rule_ETA_256_4_1_E_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_E_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "Deduct one seventh of the recipient's 254.1(2) entitlement." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 115 for this location. B is the purchaser’s rebate entitlement under 254.1(2) for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_E_PART, and_assoc]

end rule_ETA_256_4_1_E_PART

namespace rule_ETA_256_4_1_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one seventh of any builder's 256.2(4) entitlement." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Calculate (E − F) × [0.01 − ((G/(E − F))/7)]. E is the complex’s fair market value at the deemed supply under paragraph (c). F is paragraph (e)’s A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 115 for this location. G is the builder’s rebate entitlement, if any, under 256.2(4). At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_F_PART, and_assoc]

end rule_ETA_256_4_1_F_PART

namespace rule_ETA_256_4_2_E_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_E_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "Use the eligible building price." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_E_PART, and_assoc]

end rule_ETA_256_4_2_E_PART

namespace rule_ETA_256_4_2_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or other rebate on the deemed tax except this subsection." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Under s. 125 treat a negative result of this formula as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_F_PART, and_assoc]

end rule_ETA_256_4_2_F_PART

namespace rule_ETA_256_4_1_E_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_E_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "Deduct one seventh of the recipient's 254.1(2) entitlement." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 107 for this location. B is the purchaser’s rebate entitlement under 254.1(2) for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_E_OTHER, and_assoc]

end rule_ETA_256_4_1_E_OTHER

namespace rule_ETA_256_4_1_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one seventh of any builder's 256.2(4) entitlement." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Calculate (E − F) × [0.01 − ((G/(E − F))/7)]. E is the complex’s fair market value at the deemed supply under paragraph (c). F is paragraph (e)’s A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 107 for this location. G is the builder’s rebate entitlement, if any, under 256.2(4). At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_1_F_OTHER, and_assoc]

end rule_ETA_256_4_1_F_OTHER

namespace rule_ETA_256_4_2_E_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_E_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "Use the eligible building price." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_E_OTHER, and_assoc]

end rule_ETA_256_4_2_E_OTHER

namespace rule_ETA_256_4_2_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or other rebate on the deemed tax except this subsection." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.4(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Under s. 125 treat a negative result of this formula as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_2_F_OTHER, and_assoc]

end rule_ETA_256_4_2_F_OTHER

namespace rule_ETA_256_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "Apply (1) or (2) to all individual recipients as a group; under (1)(e) only the individual who applied under 254.1 may apply under (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_3, and_assoc]

end rule_ETA_256_4_3

namespace rule_ETA_256_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold payment unless the application is within two years after the transfer of possession for a nonbuilder, or after the end of the month of the builder's deemed tax payment under (1)(c) or (2)(c) for the builder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_4_4, and_assoc]

end rule_ETA_256_4_4

namespace rule_ETA_256_5_1_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after July 1, 2006." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after July 1, 2006, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex." = true ∧
    x.defeats "256.5(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex or addition. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 115 for this location. B is the purchaser’s rebate entitlement under 254.1 for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_F_PART, and_assoc]

end rule_ETA_256_5_1_F_PART

namespace rule_ETA_256_5_1_G_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_G_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after July 1, 2006." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after July 1, 2006, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "There is no 254.1(2) entitlement." = true ∧
    x.defeats "256.5(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_G_PART, and_assoc]

end rule_ETA_256_5_1_G_PART

namespace rule_ETA_256_6_1_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_6_1_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "The land supply is an exempt lease or a supply of that lease by assignment." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "The deemed supply occurs on or after July 1, 2006." = true ∧
    x.premise "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition." = true ∧
    x.defeats "256.6(2)" = false ∧
    x.performed "Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition. Calculate A × [0.01 − ((B/A)/7)], where A = C − D × (100/E) and E = 115 for this location. C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_6_1_PART, and_assoc]

end rule_ETA_256_6_1_PART

namespace rule_ETA_256_5_1_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after July 1, 2006." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after July 1, 2006, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex." = true ∧
    x.defeats "256.5(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex or addition. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 107 for this location. B is the purchaser’s rebate entitlement under 254.1 for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_F_OTHER, and_assoc]

end rule_ETA_256_5_1_F_OTHER

namespace rule_ETA_256_5_1_G_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_G_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after July 1, 2006." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after July 1, 2006, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "There is no 254.1(2) entitlement." = true ∧
    x.defeats "256.5(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_5_1_G_OTHER, and_assoc]

end rule_ETA_256_5_1_G_OTHER

namespace rule_ETA_256_6_1_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_6_1_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "The land supply is an exempt lease or a supply of that lease by assignment." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "The deemed supply occurs on or after July 1, 2006." = true ∧
    x.premise "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition." = true ∧
    x.defeats "256.6(2)" = false ∧
    x.performed "Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition. Calculate A × [0.01 − ((B/A)/7)], where A = C − D × (100/E) and E = 107 for this location. C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_6_1_OTHER, and_assoc]

end rule_ETA_256_6_1_OTHER

namespace rule_ETA_256_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "Apply (1) to all individual recipients as a group. Under (1)(f) only the section 254.1 applicant may claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_5_2, and_assoc]

end rule_ETA_256_5_2

namespace rule_ETA_256_5_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_5_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the person files within two years after the day possession of the (1)(b) unit passes to the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_5_3, and_assoc]

end rule_ETA_256_5_3

namespace rule_ETA_256_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the builder files within two years after the end of the month of the subsection (1) deemed tax payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_6_2, and_assoc]

end rule_ETA_256_6_2

namespace rule_ETA_259_4_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person's sole basis for charity status here is nonprofit operation by a non-profit organization of facilities within Schedule V Part II section 1 health care facility paragraph (c). The person is neither a qualifying nonprofit nor a selected public service body under (1)(a)–(d) of that definition." = true ∧
    x.performed "Include amounts only to the extent of intended consumption, use or supply at the relevant time in operating those facilities or conducting activities specified in a section 259 municipal designation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_11, and_assoc]

end rule_ETA_259_4_11

namespace rule_ETA_259_4_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For (4.11), measure intention at the supply, import or bringing into a participating province for actual supply or import tax; at deemed payment or collection for deemed amounts; at the branch becoming a small supplier division for a 129(7) net-tax addition; and at cessation of registration for a 171(4)(b) addition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_12, and_assoc]

end rule_ETA_259_4_12

namespace rule_ETA_259_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "For the new harmonized value-added tax system set additionApplies to 0 for a municipality resident in Newfoundland and Labrador. Subsection (4.3) does not apply there. Test municipality status under 123(1) and the activity-limited extension in 259(1), not designation alone. Set additionApplies to 1 only on the applicable (4.3) branch. Supply ordinaryEntitlement under (4.1) and hypotheticalEntitlement as the substituted subtotal under (e)." = true ∧
    x.premise "A rebate is payable to a Newfoundland-resident selected public service body that is a charity, public institution or qualifying non-profit organization and has other activities." = true ∧
    x.premise "For a designated municipality other activities are nondesignated activities. For others they are outside local authority duties; operating a public hospital, elementary or secondary school, post-secondary college or technical institute, recognized degree-granting institution or affiliated college or research body; and making ancillary, facility or home medical supplies or operating a qualifying facility for facility supplies." = true ∧
    x.performed "Retain the ordinary (4.1) amount alone when SOR/91-37 s. 5.4(2.1) excludes (4.3). Otherwise add to the ordinary (4.1) rebate all hypothetical (4)(a) and (b) amounts using federal 0%, provincial 50% and other activities for designated activities in F. Inputs are the ordinary rebate and the sum after these three substitutions." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_3, and_assoc]

end rule_ETA_259_4_3

namespace rule_ETA_259_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the selected public service body" = true ∧
    x.candidate "When property or a service is acquired or imported primarily for consumption, use or supply in another selected body's activities, deem the acquiring body engaged in those activities in calculating its rebate on the non-creditable tax charged for any claim period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_7, and_assoc]

end rule_ETA_259_7

namespace rule_ETA_259_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.candidate "If property or a service is acquired or imported primarily for consumption, use or supply in activities conducted in one selected-body capacity within (1)(a)–(g) of that definition, compute the rebate on the non-creditable tax for a claim period as if the claimant had no other such capacity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_8, and_assoc]

end rule_ETA_259_8

namespace rule_ETA_259_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.candidate "If all or substantially all tax included in the non-creditable tax charged on the property or service for the period is incurred in the capacity of a hospital authority, facility operator or external supplier, deem all included tax incurred in fulfilling responsibilities in that capacity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_14, and_assoc]

end rule_ETA_259_14

namespace rule_ETA_259_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.premise "The claimant is a hospital authority, facility operator or external supplier. Under (4.1)(b) it must calculate a hypothetical (4)(a) formula amount for its specified property supply, and C measures intended consumption, use or supply at that time in specified activities." = true ∧
    x.performed "For (4.1) in computing a (3) or (4) rebate, replace the otherwise determined particular amount A by A times (supply-time FMV minus January 1, 2005 FMV) divided by supply-time FMV. This computation stays in prose because the denominator is a variable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_15, and_assoc]

end rule_ETA_259_15

namespace rule_ETA_256_7_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation has no input tax credit or other rebate entitlement on this tax apart from this rebate and 256.3(1)." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(1). Pay the transitional rebate on the applicable consideration." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_1, and_assoc]

end rule_ETA_256_7_1

namespace rule_ETA_256_7_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation is entitled under 256.2(3) for a unit in the complex. Deduct one seventh of its 256.2(3) entitlement for the complex." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(2). Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_2, and_assoc]

end rule_ETA_256_7_2

namespace rule_ETA_256_7_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation qualifies under section 259 on the tax and has no input credit or further rebate entitlement except this subsection and 256.3(3). Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(3). Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_3, and_assoc]

end rule_ETA_256_7_3

namespace rule_ETA_256_7_4_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_4_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, 256.3(4), section 256.2 or section 259. It qualifies under section 259. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(4). Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_4_I, and_assoc]

end rule_ETA_256_7_4_I

namespace rule_ETA_256_7_4_II

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_4_II x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, 256.3(4), section 256.2 or section 259. It has no section 259 entitlement. It is or reasonably expects to be entitled under 256.2 for a unit, or a share is or will be sold (or can reasonably be expected to be sold) to an individual as their or their 255(1) relation's primary residence with actual or reasonably expected 255 entitlement. Use 36% of the corporation's 165(1) tax as B." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(4). Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_4_II, and_assoc]

end rule_ETA_256_7_4_II

namespace rule_ETA_256_7_4_III

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_4_III x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, 256.3(4), section 256.2 or section 259. Neither (i) nor (ii) applies; use zero for B." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(4). Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_4_III, and_assoc]

end rule_ETA_256_7_4_III

namespace rule_ETA_256_7_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid." = true ∧
    x.premise "The individual qualifies under 254(2). Total consideration includes the complex and any other taxable interest in it on which the individual paid 165(1) tax at 7%. Deduct one seventh of the 254(2) entitlement on the complex." = true ∧
    x.defeats "256.7(7)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.3(5). Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_5, and_assoc]

end rule_ETA_256_7_5

namespace rule_ETA_256_7_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "For a supply to two or more individuals apply (5) to all as a group; only the individual who applied under section 254 may apply under (5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_6, and_assoc]

end rule_ETA_256_7_6

namespace rule_ETA_256_7_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_7_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the person files within two years after the day ownership of the complex transfers to that person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_7_7, and_assoc]

end rule_ETA_256_7_7

namespace rule_ETA_256_71_1_E_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_E_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "Deduct one seventh of the recipient's 254.1(2) entitlement." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the recipient. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 115 for this location. B is the purchaser’s rebate entitlement under 254.1(2) for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_E_PART, and_assoc]

end rule_ETA_256_71_1_E_PART

namespace rule_ETA_256_71_1_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or rebate on the deemed tax except under this subsection, 256.2(4) or 256.4(1). Deduct one seventh of any builder's 256.2(4) entitlement." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the builder. Calculate (E − F) × [0.01 − ((G/(E − F))/7)]. E is the complex’s fair market value at the deemed supply under paragraph (c). F is paragraph (e)’s A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 115 for this location. G is the builder’s rebate entitlement, if any, under 256.2(4). At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_F_PART, and_assoc]

end rule_ETA_256_71_1_F_PART

namespace rule_ETA_256_71_2_E_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_E_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "Use the eligible building price." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_E_PART, and_assoc]

end rule_ETA_256_71_2_E_PART

namespace rule_ETA_256_71_2_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or other rebate on the deemed tax except this subsection and 256.4(2)." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the builder. Under s. 125 treat a negative result of this formula as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_F_PART, and_assoc]

end rule_ETA_256_71_2_F_PART

namespace rule_ETA_256_71_1_E_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_E_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "Deduct one seventh of the recipient's 254.1(2) entitlement." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the recipient. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 107 for this location. B is the purchaser’s rebate entitlement under 254.1(2) for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_E_OTHER, and_assoc]

end rule_ETA_256_71_1_E_OTHER

namespace rule_ETA_256_71_1_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or rebate on the deemed tax except under this subsection, 256.2(4) or 256.4(1). Deduct one seventh of any builder's 256.2(4) entitlement." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the builder. Calculate (E − F) × [0.01 − ((G/(E − F))/7)]. E is the complex’s fair market value at the deemed supply under paragraph (c). F is paragraph (e)’s A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 107 for this location. G is the builder’s rebate entitlement, if any, under 256.2(4). At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_1_F_OTHER, and_assoc]

end rule_ETA_256_71_1_F_OTHER

namespace rule_ETA_256_71_2_E_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_E_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "Use the eligible building price." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_E_OTHER, and_assoc]

end rule_ETA_256_71_2_E_OTHER

namespace rule_ETA_256_71_2_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or other rebate on the deemed tax except this subsection and 256.4(2)." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.71(4)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the builder. Under s. 125 treat a negative result of this formula as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_2_F_OTHER, and_assoc]

end rule_ETA_256_71_2_F_OTHER

namespace rule_ETA_256_71_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "Apply (1) or (2) to all individual recipients as a group; under (1)(e) only the individual who applied under 254.1 may apply under (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_3, and_assoc]

end rule_ETA_256_71_3

namespace rule_ETA_256_71_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_71_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold payment unless the application is within two years after the transfer of possession for a nonbuilder, or after the end of the month of the builder's deemed tax payment under (1)(c) or (2)(c) for the builder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_71_4, and_assoc]

end rule_ETA_256_71_4

namespace rule_ETA_256_72_1_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex." = true ∧
    x.defeats "256.72(3)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex or addition. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 115 for this location. B is the purchaser’s rebate entitlement under 254.1 for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_F_PART, and_assoc]

end rule_ETA_256_72_1_F_PART

namespace rule_ETA_256_72_1_G_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_G_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "There is no 254.1(2) entitlement." = true ∧
    x.defeats "256.72(3)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_G_PART, and_assoc]

end rule_ETA_256_72_1_G_PART

namespace rule_ETA_256_72_1_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex." = true ∧
    x.defeats "256.72(3)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate. Calculate A × [0.01 − ((B/A)/7)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex or addition. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 107 for this location. B is the purchaser’s rebate entitlement under 254.1 for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_F_OTHER, and_assoc]

end rule_ETA_256_72_1_F_OTHER

namespace rule_ETA_256_72_1_G_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_G_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "There is no 254.1(2) entitlement." = true ∧
    x.defeats "256.72(3)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_72_1_G_OTHER, and_assoc]

end rule_ETA_256_72_1_G_OTHER

namespace rule_ETA_256_72_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_72_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "Apply (1) to all individual recipients as a group. Under (1)(f) only the section 254.1 applicant may claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_72_2, and_assoc]

end rule_ETA_256_72_2

namespace rule_ETA_256_72_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_72_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the person files within two years after the day possession of the (1)(b) unit passes to the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_72_3, and_assoc]

end rule_ETA_256_72_3

namespace rule_ETA_256_73_1_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_73_1_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "The land supply is an exempt lease or a supply of that lease by assignment." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "The deemed supply occurs on or after January 1, 2008." = true ∧
    x.premise "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "No ITC or rebate on the deemed tax except this subsection, 256.2(4) or 256.6(1). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition." = true ∧
    x.defeats "256.73(2)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.6(1). Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition. Calculate A × [0.01 − ((B/A)/7)], where A = C − D × (100/E) and E = 115 for this location. C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_73_1_PART, and_assoc]

end rule_ETA_256_73_1_PART

namespace rule_ETA_256_73_1_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_73_1_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "The land supply is an exempt lease or a supply of that lease by assignment." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%." = true ∧
    x.premise "The deemed supply occurs on or after January 1, 2008." = true ∧
    x.premise "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "No ITC or rebate on the deemed tax except this subsection, 256.2(4) or 256.6(1). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition." = true ∧
    x.defeats "256.73(2)" = false ∧
    x.performed "This amount is in addition to the rebate payable under 256.6(1). Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition. Calculate A × [0.01 − ((B/A)/7)], where A = C − D × (100/E) and E = 107 for this location. C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_73_1_OTHER, and_assoc]

end rule_ETA_256_73_1_OTHER

namespace rule_ETA_256_73_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_73_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the builder files within two years after the end of the month of the subsection (1) deemed tax payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_73_2, and_assoc]

end rule_ETA_256_73_2

namespace rule_ETA_256_74_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation has no input tax credit or other rebate entitlement on this tax." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_1, and_assoc]

end rule_ETA_256_74_1

namespace rule_ETA_256_74_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation is entitled under 256.2(3) for a unit in the complex. Deduct one sixth of its 256.2(3) entitlement for the complex." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_2, and_assoc]

end rule_ETA_256_74_2

namespace rule_ETA_256_74_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "A recipient other than a cooperative housing corporation qualifies under section 259 on the tax and has no input credit or further rebate entitlement except this subsection. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_3, and_assoc]

end rule_ETA_256_74_3

namespace rule_ETA_256_74_4_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_4_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. It qualifies under section 259. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_4_I, and_assoc]

end rule_ETA_256_74_4_I

namespace rule_ETA_256_74_4_II

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_4_II x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. It has no section 259 entitlement. It is or reasonably expects to be entitled under 256.2 for a unit, or a share is or will be sold (or can reasonably be expected to be sold) to an individual as their or their 255(1) relation's primary residence with actual or reasonably expected 255 entitlement. Use 36% of the corporation's 165(1) tax as B." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_4_II, and_assoc]

end rule_ETA_256_74_4_II

namespace rule_ETA_256_74_4_III

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_4_III x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. Neither (i) nor (ii) applies; use zero for B." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_4_III, and_assoc]

end rule_ETA_256_74_4_III

namespace rule_ETA_256_74_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007." = true ∧
    x.premise "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid." = true ∧
    x.premise "The individual qualifies under 254(2). Total consideration includes the complex and any other taxable interest in it on which the individual paid 165(1) tax at 6%. Deduct one sixth of the 254(2) entitlement on the complex." = true ∧
    x.defeats "256.74(7)" = false ∧
    x.performed "Pay the transitional rebate on the applicable consideration. The statutory expression is A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_5, and_assoc]

end rule_ETA_256_74_5

namespace rule_ETA_256_74_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "For a supply to two or more individuals apply (5) to all as a group; only the individual who applied under section 254 may apply under (5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_6, and_assoc]

end rule_ETA_256_74_6

namespace rule_ETA_256_74_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_74_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the person files within two years after the day ownership of the complex transfers to that person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_74_7, and_assoc]

end rule_ETA_256_74_7

namespace rule_ETA_256_75_1_E_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_E_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "Deduct one sixth of the recipient's 254.1(2) entitlement." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient. Calculate A × [0.01 − ((B/A)/6)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 114 for this location. B is the purchaser’s rebate entitlement under 254.1(2) for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_E_PART, and_assoc]

end rule_ETA_256_75_1_E_PART

namespace rule_ETA_256_75_1_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one sixth of any builder's 256.2(4) entitlement." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Calculate (E − F) × [0.01 − ((G/(E − F))/6)]. E is the complex’s fair market value at the deemed supply under paragraph (c). F is paragraph (e)’s A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 114 for this location. G is the builder’s rebate entitlement, if any, under 256.2(4). At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_F_PART, and_assoc]

end rule_ETA_256_75_1_F_PART

namespace rule_ETA_256_75_2_E_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_E_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "Use the eligible building price." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_E_PART, and_assoc]

end rule_ETA_256_75_2_E_PART

namespace rule_ETA_256_75_2_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or other rebate on the deemed tax except this subsection." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Under s. 125 treat a negative result of this formula as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_F_PART, and_assoc]

end rule_ETA_256_75_2_F_PART

namespace rule_ETA_256_75_1_E_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_E_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "Deduct one sixth of the recipient's 254.1(2) entitlement." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient. Calculate A × [0.01 − ((B/A)/6)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 106 for this location. B is the purchaser’s rebate entitlement under 254.1(2) for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_E_OTHER, and_assoc]

end rule_ETA_256_75_1_E_OTHER

namespace rule_ETA_256_75_1_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient qualifies under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one sixth of any builder's 256.2(4) entitlement." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Calculate (E − F) × [0.01 − ((G/(E − F))/6)]. E is the complex’s fair market value at the deemed supply under paragraph (c). F is paragraph (e)’s A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 106 for this location. G is the builder’s rebate entitlement, if any, under 256.2(4). At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_1_F_OTHER, and_assoc]

end rule_ETA_256_75_1_F_OTHER

namespace rule_ETA_256_75_2_E_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_E_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "Use the eligible building price." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_E_OTHER, and_assoc]

end rule_ETA_256_75_2_E_OTHER

namespace rule_ETA_256_75_2_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit." = true ∧
    x.premise "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%." = true ∧
    x.premise "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "The recipient does not qualify under 254.1(2)." = true ∧
    x.premise "The builder has no ITC or other rebate on the deemed tax except this subsection." = true ∧
    x.premise "Value the complex at fair market value at the time of the deemed supply." = true ∧
    x.defeats "256.75(4)" = false ∧
    x.performed "Pay the transitional rebate to the builder. Under s. 125 treat a negative result of this formula as zero." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_2_F_OTHER, and_assoc]

end rule_ETA_256_75_2_F_OTHER

namespace rule_ETA_256_75_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "Apply (1) or (2) to all individual recipients as a group; under (1)(e) only the individual who applied under 254.1 may apply under (1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_3, and_assoc]

end rule_ETA_256_75_3

namespace rule_ETA_256_75_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_75_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold payment unless the application is within two years after the transfer of possession for a nonbuilder, or after the end of the month of the builder's deemed tax payment under (1)(c) or (2)(c) for the builder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_75_4, and_assoc]

end rule_ETA_256_75_4

namespace rule_ETA_256_76_1_F_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_F_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "A 254.1(2) entitlement exists. Deduct one sixth of the section 254.1 entitlement on the complex." = true ∧
    x.defeats "256.76(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate. Calculate A × [0.01 − ((B/A)/6)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex or addition. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 114 for this location. B is the purchaser’s rebate entitlement under 254.1 for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_F_PART, and_assoc]

end rule_ETA_256_76_1_F_PART

namespace rule_ETA_256_76_1_G_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_G_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "There is no 254.1(2) entitlement." = true ∧
    x.defeats "256.76(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_G_PART, and_assoc]

end rule_ETA_256_76_1_G_PART

namespace rule_ETA_256_76_1_F_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_F_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "A 254.1(2) entitlement exists. Deduct one sixth of the section 254.1 entitlement on the complex." = true ∧
    x.defeats "256.76(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate. Calculate A × [0.01 − ((B/A)/6)], where A = C × (100/D). C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the complex or addition. Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = 106 for this location. B is the purchaser’s rebate entitlement under 254.1 for the complex. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_F_OTHER, and_assoc]

end rule_ETA_256_76_1_F_OTHER

namespace rule_ETA_256_76_1_G_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_G_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%." = true ∧
    x.premise "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008." = true ∧
    x.premise "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "There is no 254.1(2) entitlement." = true ∧
    x.defeats "256.76(3)" = false ∧
    x.performed "Pay the purchaser the transitional rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_76_1_G_OTHER, and_assoc]

end rule_ETA_256_76_1_G_OTHER

namespace rule_ETA_256_76_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_76_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the joint recipients" = true ∧
    x.candidate "Apply (1) to all individual recipients as a group. Under (1)(f) only the section 254.1 applicant may claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_76_2, and_assoc]

end rule_ETA_256_76_2

namespace rule_ETA_256_76_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_76_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the person files within two years after the day possession of the (1)(b) unit passes to the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_76_3, and_assoc]

end rule_ETA_256_76_3

namespace rule_ETA_256_77_1_PART

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_77_1_PART x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "The land supply is an exempt lease or a supply of that lease by assignment." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%." = true ∧
    x.premise "The deemed supply occurs on or after January 1, 2008." = true ∧
    x.premise "The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008." = true ∧
    x.premise "The complex is in a participating province." = true ∧
    x.premise "No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition." = true ∧
    x.defeats "256.77(2)" = false ∧
    x.performed "Pay the builder one percent of the valuation margin less one sixth of any 256.2(4) entitlement on the same complex or addition. Calculate A × [0.01 − ((B/A)/6)], where A = C − D × (100/E) and E = 114 for this location. C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_77_1_PART, and_assoc]

end rule_ETA_256_77_1_PART

namespace rule_ETA_256_77_1_OTHER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_77_1_OTHER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit." = true ∧
    x.premise "The land supply is an exempt lease or a supply of that lease by assignment." = true ∧
    x.premise "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%." = true ∧
    x.premise "The deemed supply occurs on or after January 1, 2008." = true ∧
    x.premise "The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008." = true ∧
    x.premise "The complex is outside participating provinces." = true ∧
    x.premise "No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition." = true ∧
    x.defeats "256.77(2)" = false ∧
    x.performed "Pay the builder one percent of the valuation margin less one sixth of any 256.2(4) entitlement on the same complex or addition. Calculate A × [0.01 − ((B/A)/6)], where A = C − D × (100/E) and E = 106 for this location. C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition. At a zero statutory divisor the quotient has no defined arithmetic value. The statutory variable quotient is retained in prose. There is no evaluable rule formula." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_77_1_OTHER, and_assoc]

end rule_ETA_256_77_1_OTHER

namespace rule_ETA_256_77_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_256_77_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold the rebate unless the builder files within two years after the end of the month of the subsection (1) deemed tax payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_256_77_2, and_assoc]

end rule_ETA_256_77_2

namespace rule_ETA_257_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A nonregistrant sells real property by taxable supply." = true ∧
    x.premise "Ignore sections 167 and 167.11 in determining sale tax." = true ∧
    x.defeats "257(1.1)" = false ∧
    x.defeats "257(2)" = false ∧
    x.performed "Pay the lesser of the property's basic tax content at supply and the actual or hypothetical sale tax." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_1, and_assoc]

end rule_ETA_257_1

namespace rule_ETA_257_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold payment unless the person files within two years after the day consideration became due or was paid before it became due." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_2, and_assoc]

end rule_ETA_257_2

namespace rule_ETA_257_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the debtor" = true ∧
    x.candidate "Where a creditor exercises a federal, provincial or debt-security-agreement right to cause a supply of the property in satisfaction of all or part of a debt or obligation, and the debtor has a redemption right under that authority, withhold the rebate until the right expires unexercised. For an entitled debtor, deem consideration due for (2) on expiry." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_3, and_assoc]

end rule_ETA_257_3

namespace rule_ETA_257_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A nonregistrant municipality or section 259 designated municipality sells capital personal property by taxable supply. For a designated municipality require designated municipal property." = true ∧
    x.premise "Ignore section 167 in determining sale tax." = true ∧
    x.defeats "257.1(2)" = false ∧
    x.performed "Pay the lesser of the property's basic tax content at supply and the actual or hypothetical sale tax." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_1_1, and_assoc]

end rule_ETA_257_1_1

namespace rule_ETA_257_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Withhold payment unless the person files within two years after the day consideration became due or was paid before it became due." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_1_2, and_assoc]

end rule_ETA_257_1_2

namespace rule_ETA_257_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the debtor" = true ∧
    x.candidate "Where a creditor exercises a federal, provincial or debt-security-agreement right to cause a supply of the property in satisfaction of all or part of a debt or obligation, and the debtor has a redemption right under that authority, withhold the rebate until the right expires unexercised. For an entitled debtor, deem consideration due for (2) on expiry." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_1_3, and_assoc]

end rule_ETA_257_1_3

namespace rule_ETA_257_LIMIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_257_LIMIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "For a non-arm's-length sale under (1) by a public sector body, cap the rebate at the lesser of A and (A/B) times C. A is basic tax content at supply; B recomputes it without reference both to B in paragraph (a) and to K in paragraph (b), including when paragraph (b) imports paragraph (a) content from immediately before entry of the 123(1) definition. C is the actual or hypothetical tax disregarding section 167 alone. The variable-denominator computation stays in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_257_LIMIT, and_assoc]

end rule_ETA_257_LIMIT

namespace rule_ETA_258_PLAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_PLAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A legal aid plan for this section is administered under provincial government authority." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_PLAN, and_assoc]

end rule_ETA_258_PLAN

namespace rule_ETA_258_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Pay the administrator of a provincial legal aid plan the tax payable on a taxable supply of legal services under a legal aid plan when the administrator pays tax on that supply." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_2_A, and_assoc]

end rule_ETA_258_2_A

namespace rule_ETA_258_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the plan administrator" = true ∧
    x.performed "The administrator paying that legal-services tax has no other rebate for tax on the same supply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_2_B, and_assoc]

end rule_ETA_258_2_B

namespace rule_ETA_258_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Require filing within four years after the end of the reporting period in which tax became payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_3, and_assoc]

end rule_ETA_258_3

namespace rule_ETA_258_1_VEHICLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_VEHICLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A qualifying motor vehicle has a device designed exclusively to help place an uncollapsed wheelchair in it, or an auxiliary driving control facilitating driving by an individual with a disability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_VEHICLE, and_assoc]

end rule_ETA_258_1_VEHICLE

namespace rule_ETA_258_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Recipient paid all tax and applies within four years after the first day any tax on the supply becomes payable." = true ∧
    x.premise "Supplier identifies in writing to the recipient the price reasonably attributable to incorporated features or adaptations for wheelchair use or transport, or an auxiliary control facilitating disabled driving." = true ∧
    x.performed "For a registrant's taxable sale of a qualifying motor vehicle, pay the recipient the tax calculated on the certified price portion." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_2, and_assoc]

end rule_ETA_258_1_2

namespace rule_ETA_258_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the registrant" = true ∧
    x.invoked "On a taxable sale of a qualifying vehicle for which tax is paid or payable, pay or credit the recipient's hypothetical (2) entitlement assuming full tax payment and a proper application, if the recipient submits the claim to the registrant within four years after any tax first became payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_3, and_assoc]

end rule_ETA_258_1_3

namespace rule_ETA_258_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the registrant" = true ∧
    x.premise "The recipient submits its subsection (2) rebate application to the registrant in the circumstances of subsection (3)." = true ∧
    x.performed "Transmit the application to the Minister with the registrant’s Division V return for the reporting period in which the registrant paid or credited an amount on account of the rebate to or in favour of the recipient." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_4, and_assoc]

end rule_ETA_258_1_4

namespace rule_ETA_258_1_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The recipient submits its subsection (2) rebate application to the registrant in the circumstances of subsection (3)." = true ∧
    x.defeats "297(4)" = false ∧
    x.performed "No interest under subsection 297(4) is payable on this rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_4_B, and_assoc]

end rule_ETA_258_1_4_B

namespace rule_ETA_258_1_4_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_4_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient" = true ∧
    x.premise "The recipient submits its subsection (2) rebate application to the registrant in the circumstances of subsection (3)." = true ∧
    x.performed "The recipient may claim no input tax credit for the tax to which the rebate amount paid or credited by the registrant relates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_4_C, and_assoc]

end rule_ETA_258_1_4_C

namespace rule_ETA_258_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the registrant and the recipient" = true ∧
    x.performed "If the registrant paid or credited under (3) knowing or having reason to know of ineligibility or overpayment, both owe the full amount or excess to the Receiver General under 264 jointly and severally or solidarily." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_5, and_assoc]

end rule_ETA_258_1_5

namespace rule_ETA_258_2_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_2_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The owner acquires a service performed on their vehicle outside Canada or a participating province, specially equipping or adapting it for wheelchair use or transport or fitting auxiliary driving controls to facilitate driving by an individual with a disability." = true ∧
    x.premise "After the service, the owner imports the vehicle or brings it into that province, pays all the tax payable and files within four years after the import or entry." = true ∧
    x.performed "On import pay the Division III tax calculated on the portion of section 215 value attributable to the service and other property supplied in conjunction with and because of it, plus customs duties and taxes calculated on that portion under the Customs Tariff, Special Import Measures Act or another customs law." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_2_D, and_assoc]

end rule_ETA_258_2_D

namespace rule_ETA_258_2_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_2_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The owner acquires a service performed on their vehicle outside Canada or a participating province, specially equipping or adapting it for wheelchair use or transport or fitting auxiliary driving controls to facilitate driving by an individual with a disability." = true ∧
    x.premise "After the service, the owner imports the vehicle or brings it into that province, pays all the tax payable and files within four years after the import or entry." = true ∧
    x.performed "On provincial entry pay Division IV.1 tax calculated on the service and related nonvehicle property's attributable value included in the value to which that province's tax rate applies." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_2_E, and_assoc]

end rule_ETA_258_2_E

namespace rule_ETA_259_1_BOOK

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_BOOK x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Exclude items consisting of or principally comprising newspapers; nonsubscription periodicals or those with over 5% advertising space; brochures, pamphlets, sales catalogues, price lists, advertising, warranty booklets, owner manuals, books primarily for writing, colouring books, books primarily for drawing or inserting or affixing items, cut-out or press-out books, event programs, agendas, calendars, syllabuses, timetables, directories, chart or street/road-map collections, rate books, blueprint/pattern/stencil collections, prescribed property, collections of or items similar to these exclusions. The directory/chart/map exclusion preserves guidebooks and atlases containing maps other than street or road maps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_BOOK, and_assoc]

end rule_ETA_259_1_BOOK

namespace rule_ETA_259_1_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include municipalities, school authorities, universities, and operators of publicly funded postsecondary colleges or technical institutes receiving governmental or municipal funding to assist ongoing educational services to the public and primarily providing vocational, technical or general instruction. Include charities, public institutions and qualifying nonprofits operating public lending libraries, and prescribed charities or qualifying nonprofits primarily promoting literacy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_PERSON, and_assoc]

end rule_ETA_259_1_PERSON

namespace rule_ETA_259_1_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include a printed book or its update, an audio recording all or substantially all of which reads a printed book aloud, or printed scripture of any religion, bound or unbound." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_PROPERTY, and_assoc]

end rule_ETA_259_1_PROPERTY

namespace rule_ETA_259_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "259.1(3)" = false ∧
    x.performed "Pay the specified person the 165(1) or 212 tax becoming payable in the claim period on acquiring or importing specified property. Test status on the last day of the period or its fiscal year. Exclude purchases/imports for sale or for transferring ownership in supplying other property or services. For a paragraph (f) literacy body those exclusions apply only when the sale or other supply is for consideration." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_2, and_assoc]

end rule_ETA_259_1_2

namespace rule_ETA_259_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Require filing within four years after the end of the claim period in which tax became payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_3, and_assoc]

end rule_ETA_259_1_3

namespace rule_ETA_259_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.defeats "259.1(5)" = false ∧
    x.performed "File at most one application per claim period except under (5)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_4, and_assoc]

end rule_ETA_259_1_4

namespace rule_ETA_259_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.performed "An entitled person operating through separate branches or divisions and required by 259(10) to apply separately for a branch or division must also apply separately for it here, at most once per claim period." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_5, and_assoc]

end rule_ETA_259_1_5

namespace rule_ETA_259_2_LEGION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2_LEGION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Legion entity means Dominion Command and any provincial command or branch of the Royal Canadian Legion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2_LEGION, and_assoc]

end rule_ETA_259_2_LEGION

namespace rule_ETA_259_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "259.2(3)" = false ∧
    x.performed "Pay a Legion entity the tax that became payable, or was paid before becoming payable, during its claim period on acquiring, importing or bringing a poppy or wreath into a participating province. The province restriction attaches to bringing in." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2_2, and_assoc]

end rule_ETA_259_2_2

namespace rule_ETA_259_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Require the entity to apply within four years after the final day of the claim period containing the tax event." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2_3, and_assoc]

end rule_ETA_259_2_3

namespace rule_ETA_259_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Legion entity" = true ∧
    x.performed "Apply at most once for rebates under this section in each claim period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2_4, and_assoc]

end rule_ETA_259_2_4

namespace rule_ETA_260_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_260_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "260(2)" = false ∧
    x.performed "Pay the full tax paid on the supply to the charity or public institution that received the supply of property or service, paid that tax and exported the property or service." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_260_1, and_assoc]

end rule_ETA_260_1

namespace rule_ETA_260_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_260_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Require filing within four years after the end of the claimant's fiscal year in which the supply tax became payable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_260_2, and_assoc]

end rule_ETA_260_2

namespace rule_ETA_261_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "261(2)" = false ∧
    x.defeats "261(2.1)" = false ∧
    x.defeats "261(3)" = false ∧
    x.performed "Return an amount paid as, on account of, or taken into account as Part IX tax, net tax, penalty, interest or another obligation when it was neither payable nor remittable by the payer, whether paid by mistake or otherwise." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_1, and_assoc]

end rule_ETA_261_1

namespace rule_ETA_261_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Exclude to the extent an amount entered a reporting period's tax or net tax assessed under 296, was itself assessed under 296, qualifies for rebate under 215.1(1)/(2) or 216(6), or qualifies for a Customs Act 69, 73, 74 or 76 refund by reason of 215.1(3) or 216(7)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_2, and_assoc]

end rule_ETA_261_2

namespace rule_ETA_261_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "For an emission allowance supply require payment to the Receiver General or the existence of prescribed circumstances or satisfaction of prescribed conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_2_1, and_assoc]

end rule_ETA_261_2_1

namespace rule_ETA_261_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Require filing within two years after the day the claimant paid or remitted the amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_3, and_assoc]

end rule_ETA_261_3

namespace rule_ETA_261_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.defeats "261(5)" = false ∧
    x.defeats "261(6)" = false ∧
    x.performed "Apply no more than once in any calendar month, subject to the branch rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_4, and_assoc]

end rule_ETA_261_4

namespace rule_ETA_261_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "For a pension entity qualifying on the final day of its claim period, pay its pension rebate amount less the sum of employer shares. For each (5) election multiply the employer's amount for A there by its elected percentage. For each (6) election take the amount under (6)(a). The formula accepts the resulting aggregate and the pension rebate amount as inputs." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_2, and_assoc]

end rule_ETA_261_01_2

namespace rule_ETA_261_01_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Require an application within two years after the Division V return deadline for the claim period for a pension entity that is a registrant, or after the last day of the period for another entity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_3, and_assoc]

end rule_ETA_261_01_3

namespace rule_ETA_261_01_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.performed "Apply no more than once for a (2) rebate for the same claim period, subject to the separate-claim rule in (3.2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_4, and_assoc]

end rule_ETA_261_01_4

namespace rule_ETA_261_1_REBATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_1_REBATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A Canadian resident buys tangible personal property (excluding 252(1)(a) or (c) property), a mobile home or a floating home by sale in a participating province and removes it to another province within thirty days after delivery." = true ∧
    x.defeats "261.4" = false ∧
    x.defeats "261.4(1)" = false ∧
    x.defeats "261.4(2)" = false ∧
    x.performed "Pay the prescribed amount if the prescribed conditions are met." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_1_REBATE, and_assoc]

end rule_ETA_261_1_REBATE

namespace rule_ETA_261_2_REBATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_2_REBATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A resident of a participating province pays 212.1(2) tax on 212.1(2)(b) property imported elsewhere in Canada for consumption or use exclusively in a province other than the home participating province." = true ∧
    x.defeats "261.4" = false ∧
    x.defeats "261.4(1)" = false ∧
    x.defeats "261.4(2)" = false ∧
    x.performed "Pay the prescribed amount if the prescribed conditions are met." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_2_REBATE, and_assoc]

end rule_ETA_261_2_REBATE

namespace rule_ETA_261_3_REBATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_3_REBATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A Canadian resident receives a supply in a participating province of intangible personal property or a service acquired for consumption, use or supply wholly or partly outside that province." = true ∧
    x.premise "SOR/2010-151 s.20 requires tax under 165(2) to become payable on consideration and at least 10% use, consumption or supply elsewhere than in participating provinces with an equal or higher rate at that time. Under s.21 subtract from that tax the sum of the provincial components: zero for a specified item in that province, otherwise hypothetical tax at the lower of that province's rate and the supply province's rate, times the share of use, consumption or supply there." = true ∧
    x.defeats "261.4" = false ∧
    x.defeats "261.4(1)" = false ∧
    x.defeats "261.4(2)" = false ∧
    x.performed "Pay the prescribed amount if the prescribed conditions are met." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_3_REBATE, and_assoc]

end rule_ETA_261_3_REBATE

namespace rule_ETA_261_31_REBATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_REBATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Tax under 165(2), 212.1, 218.1 or Division IV.1 is payable by a 149(1)(a)(vi) or (ix) listed financial institution other than a selected listed financial institution, or by a prescribed person." = true ∧
    x.premise "SOR/2010-151 s.21.1(1) prescribes a selected listed financial institution that is a provincial stratified investment plan. Under (2)(a) aggregate the series differences times the applicable s.51 series allocation. Under (2)(b) a provincial investment plan uses the single difference. For 165(2) supplies and 212.1/218.1/220.06(1) tangible property use actual tax less the hypothetical tax for the participating series or plan province, otherwise less zero. For 220.05(1)/220.07(1) entries the comparison is actual tax for the entry province, hypothetical tax for a different participating province, and zero elsewhere. The residual (a) and (b) cases yield zero." = true ∧
    x.premise "Under (2)(c), subtract the sum of provincial hypothetical taxes times the extent of funds held or invested for provincial residents. Use (i) for 165(2) supplies; (ii) for 212.1/218.1/220.06(1) tangible property; (iii) for 218.1/220.08(1) intangibles or services assuming exclusive provincial use; and (iv) for 220.05(1)/220.07(1) entry assuming entry in each province. The variable number of provinces or series is aggregated outside the formula." = true ∧
    x.defeats "261.4" = false ∧
    x.defeats "261.4(1)" = false ∧
    x.performed "Pay the prescribed amount if the prescribed conditions are met." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_REBATE, and_assoc]

end rule_ETA_261_31_REBATE

namespace rule_ETA_261_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.defeats "261.1(1)" = false ∧
    x.candidate "Exclude the period the person holds the property in storage after delivery in the participating province when counting the thirty days to removal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_1_2, and_assoc]

end rule_ETA_261_1_2

namespace rule_ETA_261_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "SOR/2010-151 s.22 requires an otherwise eligible 261.1 or 261.3 rebate to be supported by a receipt including at least $5 of tax. The total otherwise eligible rebates in the application under 261.1 through 261.31 must be at least $25." = true ∧
    x.performed "For 261.1 require filing within one year after removal; for 261.2 to 261.31 require filing within one year after tax became payable. Require any prescribed circumstances. An individual cannot have another application under this section in the same calendar quarter unless this is a prescribed application. Others cannot have another in the same calendar month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_4_1, and_assoc]

end rule_ETA_261_4_1

namespace rule_ETA_261_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Deny rebates under 261.1 through 261.3 on tax paid or payable by a listed financial institution within 149(1)(a)(vi) or (ix)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_4_2, and_assoc]

end rule_ETA_261_4_2

namespace rule_ETA_258_1_6_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_6_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A qualifying motor vehicle is sold outside Canada or a participating province. The supplier identifies in writing the price portion reasonably attributable to features or adaptations for wheelchair use/transport or auxiliary controls assisting driving by a person with a disability." = true ∧
    x.premise "The recipient imports the vehicle or brings it into the participating province, pays all corresponding tax, and applies within four years after that entry." = true ∧
    x.performed "For importation, pay Division III tax on the certified price included in section 215 value plus duties and taxes on that portion under the Customs Tariff, Special Import Measures Act or other customs law." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_6_F, and_assoc]

end rule_ETA_258_1_6_F

namespace rule_ETA_258_1_6_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_6_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A qualifying motor vehicle is sold outside Canada or a participating province. The supplier identifies in writing the price portion reasonably attributable to features or adaptations for wheelchair use/transport or auxiliary controls assisting driving by a person with a disability." = true ∧
    x.premise "The recipient imports the vehicle or brings it into the participating province, pays all corresponding tax, and applies within four years after that entry." = true ∧
    x.performed "For provincial entry, pay Division IV.1 tax on the certified price included in the value subject to the provincial rate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_6_G, and_assoc]

end rule_ETA_258_1_6_G

namespace rule_ETA_258_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_258_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the supplier and recipient" = true ∧
    x.candidate "For a registrant's written agreement after April 3, 1998 for taxable lease of a then-qualifying vehicle, exclude from lease tax under that agreement or a variation/renewal the supplier's written, reasonably attributable price for wheelchair or auxiliary disability driving adaptations. If the recipient later exercises a purchase option under any such agreement, deem the vehicle qualifying then for (2) and (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_258_1_7, and_assoc]

end rule_ETA_258_1_7

namespace rule_ETA_261_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.invoked "An entitled person active through separate branches or divisions and authorized under 239(2) to file separate Division V returns for a branch or division may apply separately for it, at most once per calendar month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_5, and_assoc]

end rule_ETA_261_5

namespace rule_ETA_261_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the claimant" = true ∧
    x.candidate "For an entitled person active in separate branches or divisions who has not applied under 239, apply 239 with activities for commercial activities, section 261 applications for returns, and person for registrant. If authorized through that route, make at most one application per branch or division per calendar month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_6, and_assoc]

end rule_ETA_261_6

namespace rule_ETA_261_31_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insurer and its segregated fund" = true ∧
    x.invoked "Jointly elect in prescribed form with prescribed information for the insurer to pay or credit the fund's (2) rebates on supplies by that insurer to the fund." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_3, and_assoc]

end rule_ETA_261_31_3

namespace rule_ETA_261_31_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insurer and fund" = true ∧
    x.performed "File the election with the Minister in prescribed manner no later than the day the insurer files its Division V return for a reporting period in which it pays or credits the fund a (2) rebate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_4, and_assoc]

end rule_ETA_261_31_4

namespace rule_ETA_261_31_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insurer" = true ∧
    x.invoked "Pay or credit the fund its hypothetical (2) entitlement assuming compliance with 261.4 on a taxable supply by the insurer to the fund. Require a filed election effective when tax becomes payable and the fund's prescribed application with prescribed information delivered to the insurer within one year after that day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_5, and_assoc]

end rule_ETA_261_31_5

namespace rule_ETA_261_31_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insurer" = true ∧
    x.premise "The insurer’s segregated fund submits its subsection (2) rebate application to the insurer in the circumstances of subsection (5)." = true ∧
    x.performed "Transmit the application to the Minister with the insurer’s Division V return for the insurer’s reporting period in which the rebate was paid or credited to the segregated fund." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_6, and_assoc]

end rule_ETA_261_31_6

namespace rule_ETA_261_31_6_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_6_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The insurer’s segregated fund submits its subsection (2) rebate application to the insurer in the circumstances of subsection (5)." = true ∧
    x.defeats "297(4)" = false ∧
    x.performed "No interest under subsection 297(4) is payable on this rebate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_6_B, and_assoc]

end rule_ETA_261_31_6_B

namespace rule_ETA_261_31_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insurer and its fund" = true ∧
    x.performed "If the insurer deducts the credited or paid amount under 234(5) for a reporting period knowing or having reason to know of ineligibility or excess, both owe the full amount or excess to the Receiver General under 264 jointly and severally or solidarily." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_7, and_assoc]

end rule_ETA_261_31_7

namespace rule_ETA_261_01_ACTIVE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_ACTIVE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the definition of active member in Income Tax Regulations 8500(1). Under ITR 8500(1), in that calendar year benefits must accrue to the member under a defined benefit provision for all or part of the year, or contributions relating to that year must be made by or for the member under a money purchase provision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_ACTIVE, and_assoc]

end rule_ETA_261_01_ACTIVE

namespace rule_ETA_261_01_CLAIM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_CLAIM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply the 259(1) definition of claim period here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_CLAIM, and_assoc]

end rule_ETA_261_01_CLAIM

namespace rule_ETA_261_01_EMPLOYER_CONTRIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_EMPLOYER_CONTRIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "ITA 20(1)(q) refers to deductible employer RPP/PRPP contributions permitted by 147.2(1) or 147.5(10). Identify the permitted amount from employer and plan facts." = true ∧
    x.candidate "An employer contribution is a contribution to a pension plan deductible by the employer under Income Tax Act 20(1)(q)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_EMPLOYER_CONTRIB, and_assoc]

end rule_ETA_261_01_EMPLOYER_CONTRIB

namespace rule_ETA_261_01_EMPLOYEE_CONTRIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_EMPLOYEE_CONTRIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "ITA 60(i) refers to deductions under 146, 146.3, 146.6, 147.3(13.1) or 147.5(19). The pension rebate definition also requires an employee contribution to the PRPP under the specified employer remittance arrangement." = true ∧
    x.candidate "An employee PRPP contribution is deductible by the employee under Income Tax Act 60(i) and remitted by the employer to the plan administrator under a contract covering all employees or a class." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_EMPLOYEE_CONTRIB, and_assoc]

end rule_ETA_261_01_EMPLOYEE_CONTRIB

namespace rule_ETA_261_01_QUAL_EMPLOYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_QUAL_EMPLOYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A qualifying employer is a participating employer that is a registrant. If employer contributions were made in the preceding calendar year it must have contributed then; otherwise it must have employed at least one active member then." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_QUAL_EMPLOYER, and_assoc]

end rule_ETA_261_01_QUAL_EMPLOYER

namespace rule_ETA_261_01_QUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_QUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A qualifying entity's plan must pass both tests: listed financial institutions contributed less than 10% of employer contributions in the last preceding calendar year with employer contributions, and they cannot reasonably be expected to contribute 10% or more in the next calendar year when contributions are required." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_QUAL, and_assoc]

end rule_ETA_261_01_QUAL

namespace rule_ETA_261_01_NONQUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_NONQUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A non-qualifying pension entity is a pension entity other than a qualifying pension entity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_NONQUAL, and_assoc]

end rule_ETA_261_01_NONQUAL

namespace rule_ETA_261_01_RECOVERABLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_RECOVERABLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Recoverable tax is tax included in the period's ITC, reasonably regarded as recovered or recoverable by rebate, refund or remission under another ETA section or Act of Parliament, or reasonably included in an adjustment, refund or credit for which the person received a 232(3) credit note or issued a debit note." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_RECOVERABLE, and_assoc]

end rule_ETA_261_01_RECOVERABLE

namespace rule_ETA_261_01_ELIGIBLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_ELIGIBLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Exclude recoverable tax. Include tax due or paid before due in the claim period on pension-plan property or service supplies, imports or provincial entries for plan consumption, use or supply. Exclude deemed payment except 191, tax at a time of 259 entitlement, 165(1) or 191 residential complex/addition/land tax eligible under 256.2 then or on payment, and 165(2), 212.1, 218.1 or Division IV.1 amounts for a selected listed institution throughout the period. Separately include tax deemed paid in the period by 172.1 or 172.2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_ELIGIBLE, and_assoc]

end rule_ETA_261_01_ELIGIBLE

namespace rule_ETA_261_01_RECOVERY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_RECOVERY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Fiscal-year recovery is the lesser of 100% and (ITCs for reporting periods in year plus 259 entitlements for claim periods in year) divided by tax due or paid before due in year. If a selected listed institution at any time in year, restrict every component to 165(1), 212, 218 and 218.01 tax. Variable division stays in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_RECOVERY, and_assoc]

end rule_ETA_261_01_RECOVERY

namespace rule_ETA_261_01_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "B totals paragraph (a) eligible tax plus H. On a timely (3) application H totals amounts indicated under (3.1) and paragraph (b) eligible tax included in separate claims under (3.2)(a); on a timely (9) election H is the (10)(c) total; otherwise H is zero." = true ∧
    x.candidate "Pension rebate amount equals A times B. A is 33% for a registered plan. For a PRPP with employer or employee PRPP contributions in the last calendar year ending by period end, A is 33% of the ratio of employer contributions plus those employers' employees' PRPP contributions to all contributions. If neither type was made but future employer contributions are reasonably expected, use projected sums for the first such future year on the same basis. Otherwise A is zero. The PRPP ratios stay in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_AMOUNT, and_assoc]

end rule_ETA_261_01_AMOUNT

namespace rule_ETA_261_01_PROV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_PROV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A selected listed institution throughout the period sums, over participating provinces, pension rebate amount times its 225.2(2) C percentage for the taxation year in which the fiscal year ends times the provincial tax rate divided by the 165(1) rate. Otherwise zero. The rate quotient stays in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_PROV, and_assoc]

end rule_ETA_261_01_PROV

namespace rule_ETA_261_01_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.performed "Show the total paragraph (b) eligible amounts elected into the pension rebate amount, excluding amounts separately claimed under (3.2)(a)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_3_1, and_assoc]

end rule_ETA_261_01_3_1

namespace rule_ETA_261_01_3_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_3_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.invoked "For eligible tax deemed paid under 172.1(8.01)(b)(i) or deemed payable under 172.11, separately claim the (2) portion for the excess amount after the beginning of the fiscal year containing the period and by the Division V return deadline if the pension entity is a registrant, otherwise by period end." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_3_2_A, and_assoc]

end rule_ETA_261_01_3_2_A

namespace rule_ETA_261_01_3_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_3_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.invoked "Separately elect under (5) or (6) for the excess portion as distinct from the remainder if the separate excess application complies with (a) and the corresponding election is filed at the same time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_3_2_B, and_assoc]

end rule_ETA_261_01_3_2_B

namespace rule_ETA_261_01_EXCESS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_EXCESS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For (3.2) and (3.3), the excess for the particular deemed tax is the hypothetical pension rebate amount if that tax were the only eligible amount for the period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_EXCESS, and_assoc]

end rule_ETA_261_01_EXCESS

namespace rule_ETA_261_01_REMAINDER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_REMAINDER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For (3.2) and (3.3) subtract from the pension rebate amount all excess amounts for which a separate (3.2)(a) claim was made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_REMAINDER, and_assoc]

end rule_ETA_261_01_REMAINDER

namespace rule_ETA_261_01_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "each qualifying employer" = true ∧
    x.premise "The pension entity qualifies on the claim period's final day and elects jointly for that period with every qualifying employer for the calendar year containing that day." = true ∧
    x.premise "Each qualifying employer was engaged exclusively in commercial activities throughout the claim period." = true ∧
    x.premise "Deduct in computing net tax for the reporting period containing the day of filing the election with the Minister." = true ∧
    x.invoked "Deduct the sum of the pension and provincial pension rebate amounts multiplied by the employer's elected percentage." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_5, and_assoc]

end rule_ETA_261_01_5

namespace rule_ETA_261_01_6_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_6_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The pension entity qualifies on the claim period's final day and elects jointly for that period with every qualifying employer for the calendar year containing that day." = true ∧
    x.premise "At least one qualifying employer was not engaged exclusively in commercial activities throughout the period." = true ∧
    x.premise "In the calendar year preceding the year of the final day, if employer contributions were made, use this employer's contributions plus its employees' PRPP contributions (the latter only if it contributed), divided by all employer contributions for a registered plan or all contributions for a PRPP. Otherwise if any qualifying employer employed an active member that year, divide this employer's number of employees who were active members by the sum of those counts for all qualifying employers. Otherwise use zero. The variable quotients stay in prose." = true ∧
    x.candidate "Each employer's shared portion equals pension rebate amount times elected percentage times its contribution or membership allocation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_6_A, and_assoc]

end rule_ETA_261_01_6_A

namespace rule_ETA_261_01_6_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_6_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "each qualifying employer" = true ∧
    x.premise "The pension entity qualifies on the claim period's final day and elects jointly for that period with every qualifying employer for the calendar year containing that day." = true ∧
    x.premise "At least one qualifying employer was not exclusively commercial throughout the period." = true ∧
    x.premise "Deduct in computing net tax for the reporting period containing the day of filing the election with the Minister." = true ∧
    x.premise "In the calendar year preceding the year of the final day, if employer contributions were made, use this employer's contributions plus its employees' PRPP contributions (the latter only if it contributed), divided by all employer contributions for a registered plan or all contributions for a PRPP. Otherwise if any qualifying employer employed an active member that year, divide this employer's number of employees who were active members by the sum of those counts for all qualifying employers. Otherwise use zero. The variable quotients stay in prose." = true ∧
    x.invoked "Under the joint mixed-activity election, add to the employer's (6)(a) shared portion the provincial pension amount times its elected percentage times its (6)(a) allocation. Multiply the sum by its tax recovery rate for the fiscal year ending on or before period end." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_6_B, and_assoc]

end rule_ETA_261_01_6_B

namespace rule_ETA_261_01_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For (5)/(6) an employer that is a financial institution at any point in the claim period must have all activities commercial throughout that period. Another employer must have all or substantially all activities commercial." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_7, and_assoc]

end rule_ETA_261_01_7

namespace rule_ETA_261_01_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.performed "Make the joint (5)/(6) election in prescribed form with prescribed information. File it with the Minister in prescribed manner with the (2) claim, within two years after the Division V deadline for a registrant or last claim-period day for another entity. State each elected percentage. Under (5) the combined percentages cannot exceed 100%; under (6) each employer's percentage cannot exceed 100%." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_8, and_assoc]

end rule_ETA_261_01_8

namespace rule_ETA_261_01_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "each qualifying employer" = true ∧
    x.premise "In the calendar year preceding the year of the final day, if employer contributions were made, use this employer's contributions plus its employees' PRPP contributions (the latter only if it contributed), divided by all employer contributions for a registered plan or all contributions for a PRPP. Otherwise if any qualifying employer employed an active member that year, divide this employer's number of employees who were active members by the sum of those counts for all qualifying employers. Otherwise use zero. The variable quotients stay in prose." = true ∧
    x.premise "Deduct in computing net tax for the reporting period containing the day of filing the election with the Minister." = true ∧
    x.invoked "On the entity's nonqualifying status at period end and joint election with all qualifying employers for the calendar year of that day, deduct the combined pension and provincial pension rebate amounts times the employer's allocation times its recovery rate for the fiscal year ending on or before period end. No elected percentage factor applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_9, and_assoc]

end rule_ETA_261_01_9

namespace rule_ETA_261_01_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.performed "Use prescribed form and information for the (9) election, file with the Minister in prescribed manner within two years after the Division V claim-period return deadline if the pension entity is a registrant, otherwise after period end. Indicate the total paragraph (b) eligible amounts elected into the pension rebate amount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_10, and_assoc]

end rule_ETA_261_01_10

namespace rule_ETA_261_01_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the pension entity" = true ∧
    x.performed "File at most one (9) election for a claim period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_11, and_assoc]

end rule_ETA_261_01_11

namespace rule_ETA_261_01_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_01_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the qualifying employer and pension entity" = true ∧
    x.performed "Where the employer deducted under (5), (6)(b) or (9) and either party knew or ought to have known the employer was ineligible or overclaimed, both owe the full amount or excess to the Receiver General jointly and severally or solidarily." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_01_12, and_assoc]

end rule_ETA_261_01_12

namespace rule_ETA_259_1_CLAIM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_CLAIM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the claim period assigned by 259(1) for this section." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_CLAIM, and_assoc]

end rule_ETA_259_1_CLAIM

namespace rule_ETA_259_2_CLAIM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_2_CLAIM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the claim period assigned by 259(1) for this section." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_2_CLAIM, and_assoc]

end rule_ETA_259_2_CLAIM

namespace rule_ETA_259_1_NPO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_1_NPO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the qualifying non-profit organization definition in 259(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_1_NPO, and_assoc]

end rule_ETA_259_1_NPO

namespace rule_ETA_123_BASIC_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A(i) and (ii) count actual tax payable on last acquisition or import and subsequent improvements acquired, imported or brought into a participating province. A(iii) counts hypothetical section 165 tax on last acquisition and subsequent acquired improvements. A(iv) counts hypothetical 218, 218.1 or Division IV.1 tax on last acquisition/import and subsequent improvements but for exclusive commercial activities. A(v) adds each applicable SLFI adjustment." = true ∧
    x.premise "Disregard 153(4) and 167, and disregard 167.11 only for property acquired under a qualifying-supply agreement that was not the supplier's capital property immediately before acquisition. Also disregard exclusive commercial consumption, use or supply for the specified hypothetical taxes." = true ∧
    x.premise "B(i) and (ii) address A(i)–(iv); B(iii) actual recovery addresses A(i)–(ii); B(iv) hypothetical recovery addresses A(iii)–(iv). Exclude exempt tax under another Act or law, and otherwise unexcluded 165(2) or 212.1 tax payable or hypothetically payable while a selected listed financial institution. For actual acquisition/entry and improvement tax include recoveries available by rebate, refund, remission or otherwise, including those available on exclusive noncommercial use. For hypothetical tax include the recoveries that would be available if payable and acquired for exclusively noncommercial activities. Exclude ITCs and amounts already counted under the exemption or SLFI limbs from the recovery limbs." = true ∧
    x.candidate "Except where the provincial-entry branch applies, basic tax content is (A minus B) times the lesser of one and H/I. H is current fair market value. I totals the last supply consideration or section 215 import value plus subsequent acquired or imported improvement values (consideration, or 215 or 220.05(1), 220.06(1), 220.07(3) for imports or provincial entries). The typed formula takes the actual ratio as an input; division at I=0 has no statutory result stated here. The valuation ratio input requires a nonzero statutory denominator. An absent or undefined ratio supplies no valuation result." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_A, and_assoc]

end rule_ETA_123_BASIC_A

namespace rule_ETA_123_BASIC_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "J(i) is paragraph (a) content immediately before entry. J(ii) is actual 220.05 entry tax, (iii) actual subsequent improvement tax, (iv) hypothetical 165 tax on improvements acquired after entry, (v) hypothetical 220.05 entry tax and 218, 218.1 or Division IV.1 subsequent improvement tax but for exclusive commercial activities, and (vi) the applicable SLFI adjustments." = true ∧
    x.premise "Disregard 153(4) and 167, and disregard 167.11 only for property acquired under a qualifying-supply agreement that was not the supplier's capital property immediately before acquisition. Also disregard exclusive commercial consumption, use or supply for the specified hypothetical taxes." = true ∧
    x.premise "K(i) and (ii) address J(ii)–(v); K(iii) addresses actual J(ii)–(iii) and K(iv) hypothetical J(iv)–(v). Exclude exempt tax under another Act or law, and otherwise unexcluded 165(2) or 212.1 tax payable or hypothetically payable while a selected listed financial institution. For actual acquisition/entry and improvement tax include recoveries available by rebate, refund, remission or otherwise, including those available on exclusive noncommercial use. For hypothetical tax include the recoveries that would be available if payable and acquired for exclusively noncommercial activities. Exclude ITCs and amounts already counted under the exemption or SLFI limbs from the recovery limbs." = true ∧
    x.candidate "When property was brought from another province for consumption, use or supply in the participating province and 220.05 tax was required or would have been required but for exclusive commercial activities or exemption under another law, use (J minus K) times the lesser of one and Q/R. Q is current FMV. R totals entry value under 220.05(1), 220.06(1) or 220.07(3) and subsequent acquired/imported improvements valued at consideration or, for imported or provincially entered improvements, under 215 or the named provincial provisions. The typed ratio input requires a defined Q/R. The valuation ratio input requires a nonzero statutory denominator. An absent or undefined ratio supplies no valuation result." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_B, and_assoc]

end rule_ETA_123_BASIC_B

namespace rule_ETA_123_FISCAL_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_FISCAL_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the period determined under 244.1 if it applies. Otherwise use the period elected under 244 if that election is in effect; otherwise use the person's taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_FISCAL_YEAR, and_assoc]

end rule_ETA_123_FISCAL_YEAR

namespace rule_ETA_123_BASIC_SLFI_SEVEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_SLFI_SEVEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is or would be included in element A of 225.2(2) for an SLFI reporting period ending before July 1, 2006." = true ∧
    x.premise "D is non-exempt 165(1), 212 or 218 tax from A(i)–(iii) payable or hypothetically payable while the person was an SLFI. M is the corresponding J(iii) or (iv) tax payable or hypothetically payable after entry while an SLFI." = true ∧
    x.candidate "Compute each A(v) or J(vi) adjustment as the relevant federal tax times the person's 225.2(2) percentage for the province for the taxation year including the actual or hypothetical tax event times the provincial tax rate divided by the applicable federal denominator." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_SLFI_SEVEN, and_assoc]

end rule_ETA_123_BASIC_SLFI_SEVEN

namespace rule_ETA_123_BASIC_SLFI_SIX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_SLFI_SIX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is included, or would be included if the tax became payable, in element A of 225.2(2) for an SLFI reporting period ending after June 30, 2006 and before January 1, 2008." = true ∧
    x.premise "D is non-exempt 165(1), 212 or 218 tax from A(i)–(iii) payable or hypothetically payable while the person was an SLFI. M is the corresponding J(iii) or (iv) tax payable or hypothetically payable after entry while an SLFI." = true ∧
    x.candidate "Compute each A(v) or J(vi) adjustment as the relevant federal tax times the person's 225.2(2) percentage for the province for the taxation year including the actual or hypothetical tax event times the provincial tax rate divided by the applicable federal denominator." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_SLFI_SIX, and_assoc]

end rule_ETA_123_BASIC_SLFI_SIX

namespace rule_ETA_123_BASIC_SLFI_FIVE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_SLFI_FIVE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Every other case, including a period in either historical window when the amount is neither included nor hypothetically included in element A." = true ∧
    x.premise "D is non-exempt 165(1), 212 or 218 tax from A(i)–(iii) payable or hypothetically payable while the person was an SLFI. M is the corresponding J(iii) or (iv) tax payable or hypothetically payable after entry while an SLFI." = true ∧
    x.candidate "Compute each A(v) or J(vi) adjustment as the relevant federal tax times the person's 225.2(2) percentage for the province for the taxation year including the actual or hypothetical tax event times the provincial tax rate divided by the applicable federal denominator." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BASIC_SLFI_FIVE, and_assoc]

end rule_ETA_123_BASIC_SLFI_FIVE

namespace rule_ETA_123_TAXATION_YEAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_TAXATION_YEAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the ITA taxation year for an ITA taxpayer other than an unincorporated person exempt under ITA 149(1) from Part I tax on all or part of taxable income. For a partnership under ITA 249.1(1)(b)(ii), use the business fiscal period under 249.1(1). Otherwise determine the ITA taxation year as if the person were a corporation other than a professional corporation as defined in ITA 248(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_TAXATION_YEAR, and_assoc]

end rule_ETA_123_TAXATION_YEAR

namespace rule_ETA_123_FINANCIAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_FINANCIAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "At the relevant time apply the financial institution test under section 149." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_FINANCIAL, and_assoc]

end rule_ETA_123_FINANCIAL

namespace rule_ETA_123_LISTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_LISTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Listed financial institutions are the persons identified by 149(1)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_LISTED, and_assoc]

end rule_ETA_123_LISTED

namespace rule_ETA_149_LISTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_149_LISTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Classes at any time in the particular year are banks; corporations authorized under federal or provincial law to offer public trustee services in Canada; principal-business traders, dealers, brokers or salespersons in money or financial instruments; credit unions; insurers or persons principally insuring under insurance policies; insurer segregated funds; CDIC; persons principally lending money, purchasing debt securities or both; investment plans; section 158 service providers; and corporations deemed financial institutions under 151." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_149_LISTED, and_assoc]

end rule_ETA_149_LISTED

namespace rule_ETA_123_SELECTED_LISTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_SELECTED_LISTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "At the relevant time require listed financial institution status and selected status under 225.2(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_SELECTED_LISTED, and_assoc]

end rule_ETA_123_SELECTED_LISTED

namespace rule_ETA_225_2_SELECTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_225_2_SELECTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IX require a listed financial institution in classes 149(1)(a)(i)–(x) during the taxation year in which the fiscal year ends, and prescribed financial institution status throughout the reporting period in that fiscal year. Class (xi) alone does not meet the first limb." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_225_2_SELECTED, and_assoc]

end rule_ETA_225_2_SELECTED

namespace rule_ETA_167_11_BANK

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_167_11_BANK x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section authorized foreign bank takes its meaning from Bank Act section 2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_167_11_BANK, and_assoc]

end rule_ETA_167_11_BANK

namespace rule_ETA_167_11_BRANCH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_167_11_BRANCH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this section use paragraph (b) of the definition of branch in Bank Act section 2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_167_11_BRANCH, and_assoc]

end rule_ETA_167_11_BRANCH

namespace rule_ETA_167_11_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_167_11_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "If the Superintendent makes a Bank Act 534(1) order for the recipient after royal assent of the enacting Act but before its first anniversary, the cutoff is one year after the order; otherwise one year after assent." = true ∧
    x.premise "Recipient is a nonresident authorized foreign bank or has applied to the Superintendent for a Bank Act 524(1) order to become one. It acquires for consumption, use or supply to establish and commence its Canadian business as such a bank at its foreign bank branch." = true ∧
    x.candidate "The property or service supply is made in Canada under an agreement other than one between a registered supplier and unregistered recipient at signing. Supplier is a Canadian-resident corporation related to the recipient. Supply must follow June 27, 1999 and precede the statutory cutoff." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_167_11_SUPPLY, and_assoc]

end rule_ETA_167_11_SUPPLY

namespace rule_ETA_244_ELECTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_ELECTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person" = true ∧
    x.invoked "If its taxation year differs from the calendar year, elect calendar fiscal years effective on the first day of a calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_ELECTED, and_assoc]

end rule_ETA_244_ELECTED

namespace rule_ETA_244_PERIOD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_PERIOD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the individual or trust" = true ∧
    x.invoked "If the taxation year differs from the ITA fiscal period of a business carried on by the individual or trust or its partnership, elect that fiscal period as the fiscal year starting on the first day of one of those periods." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_PERIOD, and_assoc]

end rule_ETA_244_PERIOD

namespace rule_ETA_244_REVOKE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_REVOKE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the electing person" = true ∧
    x.invoked "Revoke effective on the first day of a taxation year beginning more than one year after the election became effective." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_REVOKE, and_assoc]

end rule_ETA_244_REVOKE

namespace rule_ETA_244_FILE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_FILE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the electing or revoking person" = true ∧
    x.performed "Use prescribed form and prescribed information, specify the effective date and file with the Minister no later than that day." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_FILE, and_assoc]

end rule_ETA_244_FILE

namespace rule_ETA_244_1_START

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_1_START x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a 149(1)(a)(vi) or (ix) institution selected-listed throughout the particular reporting period but not throughout the preceding period, end the fiscal year on December 31 of the calendar year in which it began. At the start of the following January 1, calendar fiscal years begin and any 244 election ends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_1_START, and_assoc]

end rule_ETA_244_1_START

namespace rule_ETA_244_1_SPECIAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_1_SPECIAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a (vi) or (ix) institution selected-listed throughout the particular reporting period, prescribed circumstances replace (1): begin the next fiscal year on the prescribed day and end the particular year immediately before it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_1_SPECIAL, and_assoc]

end rule_ETA_244_1_SPECIAL

namespace rule_ETA_244_1_CEASE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_1_CEASE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If a (vi) or (ix) institution selected-listed throughout a reporting period in a fiscal year is not selected-listed throughout a reporting period in its following fiscal year, end the latter year on the day it would end without 244.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_1_CEASE, and_assoc]

end rule_ETA_244_1_CEASE

namespace rule_ETA_244_1_ILP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_244_1_ILP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "244.1(2)" = false ∧
    x.candidate "For an investment limited partnership with a year beginning in 2018 and including January 1, 2019 that would have been selected-listed throughout a reporting period under a hypothetical 2019 calendar fiscal year, end the actual year December 31, 2018. From January 1, 2019 use calendar fiscal years subject to (2) and terminate any 244 election. If the first post-2018 taxation year starts later than January 1, deem the partnership a financial institution, listed institution and 149(1)(a)(ix) person from January 1 through the day before that year starts for Part IX except 149." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_244_1_ILP, and_assoc]

end rule_ETA_244_1_ILP

namespace rule_ETA_123_BUILDER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BUILDER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Also include acquisition before condominium registration (for a condominium complex or residential condominium unit) or before any individual's residence or lodging, primarily to sell the complex, parts or interests, or lease, license or similarly supply the complex or parts to persons other than individuals acquiring outside business or an adventure or concern in the nature of trade. Include a deemed builder under 190(1)." = true ∧
    x.premise "Exclude individuals under (a), (b) or (d) who construct, renovate, engage others for that work, or acquire the complex or interest outside business or an adventure or concern in the nature of trade. Exclude (c) individuals supplying the mobile or floating home outside that setting. Exclude (a)–(c) persons whose only interest is a right to purchase the complex or an interest from its builder." = true ∧
    x.candidate "For a residential complex or an addition to a multiple unit complex, include a holder of an interest in the underlying real property who constructs the addition, constructs or substantially renovates the complex, or engages someone to do that work. Include acquisition of an interest while the addition is under construction or the complex is under construction or substantial renovation. Include supplying a mobile or floating home before any individual's residential use or occupation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BUILDER, and_assoc]

end rule_ETA_123_BUILDER

namespace rule_ETA_123_FIRST_BUYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_FIRST_BUYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For either owner count ownership of the complex, the building or the part containing the unit. For a Canadian unit count a cooperative housing corporation share giving possession. Outside Canada count a share or interest in a similar entity giving possession." = true ∧
    x.candidate "At the testing time the individual must be at least 18 and a Canadian citizen or permanent resident within the meaning specified in IRPA 2(1). From the beginning of the fourth preceding calendar year through the day before the day containing that testing time, the individual must never have occupied a residential unit anywhere as their primary residence while they held a listed ownership interest. If they have a spouse or common-law partner at the testing time apply the same occupation test to the applicant's occupation while that other person owned a listed interest." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_FIRST_BUYER, and_assoc]

end rule_ETA_123_FIRST_BUYER

namespace rule_ETA_261_3_NET

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_3_NET x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A Canadian resident receives a supply in a participating province of intangible personal property or a service acquired for consumption, use or supply wholly or partly outside that province." = true ∧
    x.premise "SOR/2010-151 s.20 requires tax under 165(2) to become payable on consideration and at least 10% use, consumption or supply elsewhere than in participating provinces with an equal or higher rate at that time. Under s.21 subtract from that tax the sum of the provincial components: zero for a specified item in that province, otherwise hypothetical tax at the lower of that province's rate and the supply province's rate, times the share of use, consumption or supply there." = true ∧
    x.candidate "Under SOR/2010-151 s.21 subtract the total of the province-specific comparison taxes times their use percentages from the tax under s.20(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_3_NET, and_assoc]

end rule_ETA_261_3_NET

namespace rule_ETA_261_31_SERIES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_261_31_SERIES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Tax under 165(2), 212.1, 218.1 or Division IV.1 is payable by a 149(1)(a)(vi) or (ix) listed financial institution other than a selected listed financial institution, or by a prescribed person." = true ∧
    x.premise "SOR/2010-151 s.21.1(1) prescribes a selected listed financial institution that is a provincial stratified investment plan. Under (2)(a) aggregate the series differences times the applicable s.51 series allocation. Under (2)(b) a provincial investment plan uses the single difference. For 165(2) supplies and 212.1/218.1/220.06(1) tangible property use actual tax less the hypothetical tax for the participating series or plan province, otherwise less zero. For 220.05(1)/220.07(1) entries the comparison is actual tax for the entry province, hypothetical tax for a different participating province, and zero elsewhere. The residual (a) and (b) cases yield zero." = true ∧
    x.premise "Under (2)(c), subtract the sum of provincial hypothetical taxes times the extent of funds held or invested for provincial residents. Use (i) for 165(2) supplies; (ii) for 212.1/218.1/220.06(1) tangible property; (iii) for 218.1/220.08(1) intangibles or services assuming exclusive provincial use; and (iv) for 220.05(1)/220.07(1) entry assuming entry in each province. The variable number of provinces or series is aggregated outside the formula." = true ∧
    x.candidate "Under SOR/2010-151 s.21.1(2)(a)(i) to (iii) calculate one series contribution as actual tax less the applicable comparison tax, multiplied by its s.51 allocation. Sum these contributions for the plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_261_31_SERIES, and_assoc]

end rule_ETA_261_31_SERIES

namespace rule_ETA_259_3_PROV_COMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_3_PROV_COMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "On the last day of the claim period or the fiscal year containing it the person is a selected public service body, charity or qualifying non-profit organization." = true ∧
    x.premise "Exclude listed financial institutions, registrants prescribed for 188(5) and persons designated municipalities for this section. Exclude prescribed property or services." = true ∧
    x.premise "Use the claim-period non-creditable tax bases as adjusted under the applicable subsections." = true ∧
    x.premise "The person belongs to the prescribed class and resides in a participating province." = true ∧
    x.premise "SOR/91-37 s.5.2(1) requires residence in at least two provinces and one of three classes: charity outside selected bodies; qualifying non-profit outside selected bodies; or selected body that is neither charity nor qualifying non-profit. Exclude s.4 property and services. Sum the s.5.2(2) components for the participating provinces of residence, using the applicable s.5.1 reference time." = true ∧
    x.candidate "Compute one component per provincial qualifying amount per participating province of residence: multiply the applicable rate, qualifying amount and share. Use SOR/91-37 s.5.2(2): the person's specified provincial rate and intended activity share in that province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_3_PROV_COMP, and_assoc]

end rule_ETA_259_3_PROV_COMP

namespace rule_ETA_259_4_PROV_COMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_259_4_PROV_COMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "On the last day of its claim period or of its fiscal year containing that period the person is designated a municipality for this section in respect of the specified activities. Exclude prescribed property and services." = true ∧
    x.premise "Use amounts in total tax charged for the claim period: supply to the person, import or bringing property into a participating province, deemed payment or collection, a 129(7) small supplier division adjustment, or a 171(4)(b) cessation-of-registration adjustment." = true ∧
    x.premise "Weight each eligible amount by intended extent of consumption, use or supply in designated activities at the time of that amount. Aggregate separately for each leg under the statutory base adjustments." = true ∧
    x.premise "The person belongs to the prescribed class and resides in a participating province." = true ∧
    x.premise "SOR/91-37 s.5.3 prescribes residence in at least two provinces. Sum each participating province of residence's component using the municipality percentage and intended use in designated activities in that province at the relevant time." = true ∧
    x.candidate "Compute one component per provincial qualifying amount per participating province of residence: multiply the applicable rate, qualifying amount and share. Use SOR/91-37 s.5.3(2): the municipality rate and intended designated-activity share in that province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_259_4_PROV_COMP, and_assoc]

end rule_ETA_259_4_PROV_COMP

namespace rule_ETA_123_DEF_ASSESSMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_ASSESSMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An assessment or reassessment under Part IX is an assessment here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_ASSESSMENT, and_assoc]

end rule_ETA_123_DEF_ASSESSMENT

namespace rule_ETA_123_DEF_CALENDAR_QUARTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CALENDAR_QUARTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The four calendar quarters start on January 1, April 1, July 1 and October 1 and each lasts three months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CALENDAR_QUARTER, and_assoc]

end rule_ETA_123_DEF_CALENDAR_QUARTER

namespace rule_ETA_123_DEF_CHARITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CHARITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Under Part IX the ITA 248(1) registered charity and registered Canadian amateur athletic association classes qualify, except a public institution. Apply a section-specific definition where provided." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CHARITY, and_assoc]

end rule_ETA_123_DEF_CHARITY

namespace rule_ETA_123_DEF_COMMON_LAW_PARTNER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_COMMON_LAW_PARTNER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Determine common-law partnership for the individual at the time in question using the Income Tax Act test." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_COMMON_LAW_PARTNER, and_assoc]

end rule_ETA_123_DEF_COMMON_LAW_PARTNER

namespace rule_ETA_123_DEF_COOPERATIVE_CORPORATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_COOPERATIVE_CORPORATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include a cooperative housing corporation and other cooperatives within ITA 136(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_COOPERATIVE_CORPORATION, and_assoc]

end rule_ETA_123_DEF_COOPERATIVE_CORPORATION

namespace rule_ETA_123_DEF_COOPERATIVE_HOUSING_CORPORATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_COOPERATIVE_HOUSING_CORPORATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The corporation must be established under Canadian or provincial legislation for leasing, licensing or similarly supplying member residential units for individual residence. Its governing statute, charter, articles, by-laws or member contracts must require operation at or near cost after reasonable reserves and contemplate distributing surpluses according to patronage. Members other than cooperative corporations have at most one vote. Individuals or other cooperative corporations must constitute at least 90% of members and hold at least 90% of shares." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_COOPERATIVE_HOUSING_CORPORATION, and_assoc]

end rule_ETA_123_DEF_COOPERATIVE_HOUSING_CORPORATION

namespace rule_ETA_123_DEF_CREDIT_NOTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CREDIT_NOTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A credit note for Part IX is one issued under 232(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CREDIT_NOTE, and_assoc]

end rule_ETA_123_DEF_CREDIT_NOTE

namespace rule_ETA_123_DEF_DEBIT_NOTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_DEBIT_NOTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A debit note for Part IX is one issued under 232(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_DEBIT_NOTE, and_assoc]

end rule_ETA_123_DEF_DEBIT_NOTE

namespace rule_ETA_123_DEF_DEBT_SECURITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_DEBT_SECURITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include rights to monetary payment and monetary deposits. Exclude leases, licences or comparable arrangements for use of non-financial-instrument property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_DEBT_SECURITY, and_assoc]

end rule_ETA_123_DEF_DEBT_SECURITY

namespace rule_ETA_123_DEF_DESIGNATED_MUNICIPAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_DESIGNATED_MUNICIPAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "At the relevant time the owner must be designated a municipality under 259. At that time the owner must intend to consume, use or supply the property in designated activities and otherwise than exclusively in non-designated activities. Apply the 123(1) exclusive test to the latter activities: all for a financial institution, all or substantially all for any other person. The gross tax component in 259(1) must include tax on the supply, import or provincial entry of the property or an improvement at that time, tax deemed paid or collected then, a 129(7) small-supplier-division net-tax addition then, or a 171(4)(b) net-tax addition on cessation of registration then." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_DESIGNATED_MUNICIPAL_PROPERTY, and_assoc]

end rule_ETA_123_DEF_DESIGNATED_MUNICIPAL_PROPERTY

namespace rule_ETA_123_DEF_EMPLOYEE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EMPLOYEE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An officer also counts as an employee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EMPLOYEE, and_assoc]

end rule_ETA_123_DEF_EMPLOYEE

namespace rule_ETA_123_DEF_EMPLOYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EMPLOYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For an officer, the employer is the person paying the officer's remuneration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EMPLOYER, and_assoc]

end rule_ETA_123_DEF_EMPLOYER

namespace rule_ETA_123_DEF_OFFICER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_OFFICER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A person holding an office is an officer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_OFFICER, and_assoc]

end rule_ETA_123_DEF_OFFICER

namespace rule_ETA_123_DEF_EXPORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EXPORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IX an export is an export from Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EXPORT, and_assoc]

end rule_ETA_123_DEF_EXPORT

namespace rule_ETA_123_DEF_FAIR_MARKET_VALUE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FAIR_MARKET_VALUE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Determine the fair market value of the supplied property or service disregarding all tax that section 154 excludes from consideration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FAIR_MARKET_VALUE, and_assoc]

end rule_ETA_123_DEF_FAIR_MARKET_VALUE

namespace rule_ETA_123_DEF_FISCAL_QUARTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FISCAL_QUARTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the fiscal quarter of that person as determined under section 243." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FISCAL_QUARTER, and_assoc]

end rule_ETA_123_DEF_FISCAL_QUARTER

namespace rule_ETA_123_DEF_FOREIGN_CONVENTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FOREIGN_CONVENTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When the sponsor sets the price, at least 75% of admissions must reasonably be expected to go to non-residents. The sponsoring organization's head office must be outside Canada; if it has none, the member with management and control, or a majority of those members, must be non-resident." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FOREIGN_CONVENTION, and_assoc]

end rule_ETA_123_DEF_FOREIGN_CONVENTION

namespace rule_ETA_123_DEF_GOODS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_GOODS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the meaning of goods under the Customs Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_GOODS, and_assoc]

end rule_ETA_123_DEF_GOODS

namespace rule_ETA_123_DEF_GOVERNMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_GOVERNMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The federal Crown and each provincial Crown are governments for Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_GOVERNMENT, and_assoc]

end rule_ETA_123_DEF_GOVERNMENT

namespace rule_ETA_123_DEF_HARMONIZATION_DATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_HARMONIZATION_DATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use April 1, 1997 for Nova Scotia, New Brunswick, Newfoundland and Labrador, and the Nova Scotia and Newfoundland offshore areas. Use July 1, 2010 for Ontario and the prescribed date for another participating province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_HARMONIZATION_DATE, and_assoc]

end rule_ETA_123_DEF_HARMONIZATION_DATE

namespace rule_ETA_123_DEF_HOSPITAL_AUTHORITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_HOSPITAL_AUTHORITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The organization must operate a public hospital and hold a ministerial designation as a hospital authority for Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_HOSPITAL_AUTHORITY, and_assoc]

end rule_ETA_123_DEF_HOSPITAL_AUTHORITY

namespace rule_ETA_123_DEF_IMPORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_IMPORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IX importation means bringing into Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_IMPORT, and_assoc]

end rule_ETA_123_DEF_IMPORT

namespace rule_ETA_123_DEF_INSURER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_INSURER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Require a licence or other legal authorization for insurance business in Canada under federal or provincial law, or in the other jurisdiction under that jurisdiction's law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_INSURER, and_assoc]

end rule_ETA_123_DEF_INSURER

namespace rule_ETA_123_DEF_MULTIPLE_UNIT_RESIDENTIAL_COMPLEX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_MULTIPLE_UNIT_RESIDENTIAL_COMPLEX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Require a residential complex containing at least two residential units. Exclude a condominium complex." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_MULTIPLE_UNIT_RESIDENTIAL_COMPLEX, and_assoc]

end rule_ETA_123_DEF_MULTIPLE_UNIT_RESIDENTIAL_COMPLEX

namespace rule_ETA_123_DEF_MUNICIPALITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_MUNICIPALITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An incorporated city, town, village, metropolitan authority, township, district, county, rural municipality or other incorporated municipal body qualifies regardless of its designation. Other local authorities qualify if the Minister determines them to be municipalities for Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_MUNICIPALITY, and_assoc]

end rule_ETA_123_DEF_MUNICIPALITY

namespace rule_ETA_123_DEF_NON_PROFIT_ORGANIZATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_NON_PROFIT_ORGANIZATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the general Part IX definition exclude individuals, estates, trusts, charities, public institutions, municipalities and governments. Other persons must be organized and operated solely for non-profit purposes. Income cannot be payable or otherwise available for a proprietor's, member's or shareholder's personal benefit, except for a club, society or association principally promoting amateur athletics in Canada. Apply the additional or modified tests in the particular rebate provision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_NON_PROFIT_ORGANIZATION, and_assoc]

end rule_ETA_123_DEF_NON_PROFIT_ORGANIZATION

namespace rule_ETA_123_DEF_OFFICE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_OFFICE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply ITA 248(1) except for a trustee in bankruptcy, a receiver including a 266(1) receiver, and a trustee of a trust or personal representative of a deceased person when the entitlement for acting in that capacity is included in the person's income for ITA purposes or, for an individual, income from a business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_OFFICE, and_assoc]

end rule_ETA_123_DEF_OFFICE

namespace rule_ETA_123_DEF_ORGANIZER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_ORGANIZER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For a convention the organizer both acquires the convention facility or related supplies and organizes the event for its sponsor, a different person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_ORGANIZER, and_assoc]

end rule_ETA_123_DEF_ORGANIZER

namespace rule_ETA_123_DEF_PARTICIPATING_EMPLOYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PARTICIPATING_EMPLOYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For an RPP include an employer that contributes or must contribute for employees or former employees, pays or must pay them under the plan, or is prescribed for ITA 147.1(1)'s participating-employer definition. For a PRPP include an employer that contributes or must contribute for all or a class of employees or former employees. Also include an employer that remits or must remit members' contributions to the PRPP administrator under a contract with that administrator covering all or a class of employees. Member takes its ITA 147.5(1) meaning." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PARTICIPATING_EMPLOYER, and_assoc]

end rule_ETA_123_DEF_PARTICIPATING_EMPLOYER

namespace rule_ETA_123_DEF_PENSION_ENTITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PENSION_ENTITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The person must be the plan-governed trust, the corporation within paragraph (b) of the pension-plan definition, or a person prescribed for that plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PENSION_ENTITY, and_assoc]

end rule_ETA_123_DEF_PENSION_ENTITY

namespace rule_ETA_123_DEF_PENSION_PLAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PENSION_PLAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An RPP or PRPP must govern a trust, meet the corporate route, or have a person prescribed for the pension-entity definition. The corporation must be incorporated and operated solely to administer the plan, except that it may also administer or act as trustee of an ITA 248(1) retirement compensation arrangement trust exclusively benefiting people provided with benefits under the plan. For an RPP the Minister must accept the corporation under ITA 149(1)(o.1)(ii) as its funding medium. For a PRPP it must be within ITA 149(1)(o.2) and all shares and rights to acquire shares must have belonged to the plan continuously since incorporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PENSION_PLAN, and_assoc]

end rule_ETA_123_DEF_PENSION_PLAN

namespace rule_ETA_123_DEF_POOLED_REGISTERED_PENSION_PLAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_POOLED_REGISTERED_PENSION_PLAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply the meaning given to a pooled registered pension plan in ETA 149(5)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_POOLED_REGISTERED_PENSION_PLAN, and_assoc]

end rule_ETA_123_DEF_POOLED_REGISTERED_PENSION_PLAN

namespace rule_ETA_123_DEF_PRPP_ADMINISTRATOR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PRPP_ADMINISTRATOR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use administrator as defined for the pooled registered pension plan in ITA 147.5(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PRPP_ADMINISTRATOR, and_assoc]

end rule_ETA_123_DEF_PRPP_ADMINISTRATOR

namespace rule_ETA_123_DEF_REGISTERED_PENSION_PLAN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_REGISTERED_PENSION_PLAN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply the meaning given to a registered pension plan in ETA 149(5)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_REGISTERED_PENSION_PLAN, and_assoc]

end rule_ETA_123_DEF_REGISTERED_PENSION_PLAN

namespace rule_ETA_123_DEF_PUBLIC_COLLEGE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_COLLEGE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The organization operates a post-secondary college or technical institute funded by a government or municipality to assist continuing educational services to the public. Its primary purpose is instruction in one or more vocational, technical or general educational fields." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_COLLEGE, and_assoc]

end rule_ETA_123_DEF_PUBLIC_COLLEGE

namespace rule_ETA_123_DEF_PUBLIC_INSTITUTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_INSTITUTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An ITA 248(1) registered charity qualifies if it is a school authority, public college, university, hospital authority or a local authority determined to be a municipality under paragraph (b) of the Part IX definition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_INSTITUTION, and_assoc]

end rule_ETA_123_DEF_PUBLIC_INSTITUTION

namespace rule_ETA_123_DEF_PUBLIC_SECTOR_BODY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_SECTOR_BODY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include governments and public service bodies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_SECTOR_BODY, and_assoc]

end rule_ETA_123_DEF_PUBLIC_SECTOR_BODY

namespace rule_ETA_123_DEF_PUBLIC_SERVICE_BODY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_SERVICE_BODY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The person must be a non-profit organization, charity, municipality, school authority, hospital authority, public college or university." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PUBLIC_SERVICE_BODY, and_assoc]

end rule_ETA_123_DEF_PUBLIC_SERVICE_BODY

namespace rule_ETA_123_DEF_SCHOOL_AUTHORITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SCHOOL_AUTHORITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The organization operates an elementary or secondary school meeting the educational standards of the province where it operates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SCHOOL_AUTHORITY, and_assoc]

end rule_ETA_123_DEF_SCHOOL_AUTHORITY

namespace rule_ETA_123_DEF_SEGREGATED_FUND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SEGREGATED_FUND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The insurer must hold an identified pool of property in respect of insurance policies whose reserves vary wholly or partly with that pool's fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SEGREGATED_FUND, and_assoc]

end rule_ETA_123_DEF_SEGREGATED_FUND

namespace rule_ETA_123_DEF_SHORT_TERM_ACCOMMODATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SHORT_TERM_ACCOMMODATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The residential unit or complex is supplied by lease, licence or similar arrangement for an individual's uninterrupted residential or lodging occupancy for less than a month. For 252.4 also include overnight shelter supplied in a 163(3) tour package with food and guide service; exclude shelter on a train, trailer, boat or structure that is self-propelled or readily adaptable for self-propulsion. For 252.4 exclude timeshares and units or complexes in a tour package's non-taxable portion under 163(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SHORT_TERM_ACCOMMODATION, and_assoc]

end rule_ETA_123_DEF_SHORT_TERM_ACCOMMODATION

namespace rule_ETA_123_DEF_SINGLE_UNIT_RESIDENTIAL_COMPLEX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SINGLE_UNIT_RESIDENTIAL_COMPLEX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The general Part IX term means a residential complex containing at most one residential unit and excludes a residential condominium unit. The housing provisions can modify this meaning for their own purposes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SINGLE_UNIT_RESIDENTIAL_COMPLEX, and_assoc]

end rule_ETA_123_DEF_SINGLE_UNIT_RESIDENTIAL_COMPLEX

namespace rule_ETA_123_DEF_SMALL_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SMALL_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "At the relevant time the person must qualify under 148 or 148.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SMALL_SUPPLIER, and_assoc]

end rule_ETA_123_DEF_SMALL_SUPPLIER

namespace rule_ETA_123_DEF_SUBSTANTIAL_RENOVATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SUBSTANTIAL_RENOVATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "All or substantially all of the pre-existing building or relevant part containing residential units must be removed or replaced by the work. Exclude the foundation, exterior walls, interior supporting walls, floors, roof and staircases from that test; for the part described in paragraph (b) of residential complex also exclude common areas and other appurtenances. On completion the building or part must be or form part of a residential complex. Identify the applicable part under paragraphs (a) to (e) of residential complex." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_SUBSTANTIAL_RENOVATION, and_assoc]

end rule_ETA_123_DEF_SUBSTANTIAL_RENOVATION

namespace rule_ETA_123_DEF_TRAILER_PARK

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_TRAILER_PARK x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the person's owned or leased land consisting exclusively of sites supplied or intended to be supplied under a lease, licence or similar arrangement to owners, lessees, occupants or possessors of mobile homes, travel trailers, motor homes or similar vehicles or trailers situated or to be situated on them, plus land reasonably necessary for residents' use and enjoyment or for the business of supplying the sites." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_TRAILER_PARK, and_assoc]

end rule_ETA_123_DEF_TRAILER_PARK

namespace rule_ETA_123_DEF_RESIDENTIAL_TRAILER_PARK

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_RESIDENTIAL_TRAILER_PARK x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include the land of the person's trailer park or immediately contiguous parks and improvements reasonably needed for residents' use or the site-rental business. Require at least two sites. All or substantially all sites must be supplied or intended for continuous possession or use under a lease, licence or similar arrangement for at least one month for a mobile home or other residential unit, or twelve months for other travel trailers, motor homes or similar vehicles or trailers. All or substantially all sites must be suitable for year-round individual residence if occupied by mobile homes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_RESIDENTIAL_TRAILER_PARK, and_assoc]

end rule_ETA_123_DEF_RESIDENTIAL_TRAILER_PARK

namespace rule_ETA_123_DEF_UNIVERSITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_UNIVERSITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include recognized degree-granting institutions, organizations operating an affiliated college, and organizations operating a research body of such an institution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_UNIVERSITY, and_assoc]

end rule_ETA_123_DEF_UNIVERSITY

namespace rule_ETA_123_DEF_EMISSION_ALLOWANCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EMISSION_ALLOWANCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include prescribed property. Otherwise require an allowance, credit or similar instrument outside the prescribed exclusions, issued or created by or for a government, foreign government or political subdivision, supranational or international organization, its established body or agency. It must represent a specific quantity of greenhouse gas emissions in carbon-dioxide equivalents and be usable to meet a requirement under a regulator's emissions scheme or a prescribed scheme." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_EMISSION_ALLOWANCE, and_assoc]

end rule_ETA_123_DEF_EMISSION_ALLOWANCE

namespace rule_ETA_123_DEF_MONEY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_MONEY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include domestic or foreign currency, cheques, promissory notes, letters of credit, drafts, travellers' cheques, bills of exchange, postal notes, money orders, postal remittances and similar instruments. Exclude currency worth more than face value as legal tender in the issuing country and currency held or supplied for numismatic value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_MONEY, and_assoc]

end rule_ETA_123_DEF_MONEY

namespace rule_ETA_123_DEF_PATRONAGE_DIVIDEND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PATRONAGE_DIVIDEND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The amount must qualify for deduction under ITA 135 in computing the payer's income." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_PATRONAGE_DIVIDEND, and_assoc]

end rule_ETA_123_DEF_PATRONAGE_DIVIDEND

namespace rule_ETA_123_DEF_INSURANCE_POLICY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_INSURANCE_POLICY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Include an insurer's insurance and reinsurance contracts, annuities and their stated variants with non-annual payment intervals or payments varying by assets or interest rates, and contracts with asset-linked reserves. Exclude a tangible-property quality, fitness or performance warranty supplied to a purchaser acquiring the property otherwise than for resale. Also include accident/sickness insurance irrespective of issuer and bid, performance, maintenance or payment bonds on construction contracts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_INSURANCE_POLICY, and_assoc]

end rule_ETA_123_DEF_INSURANCE_POLICY

namespace rule_ETA_123_DEF_FINANCIAL_SERVICE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FINANCIAL_SERVICE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Apply the inclusions and exclusions of 123(1). Inclusions (a)–(i) cover money transfer, exchange, payment, receipt and issue; accounts; lending, borrowing, dealing in or repaying financial instruments; guarantees, acceptances and indemnities; interest, principal, benefits and dividends other than patronage dividends; insurance claim payments; advances, credit, loans, underwriting and card-voucher payment agreements. Under (j) include investigating and recommending compensation for marine claims or other non-life, non-accident/sickness claims when supplied by an insurer or provincially licensed claims provider, or to an insurer or group of insurers by a person relieved of a licence that would otherwise be required. Under (j.1) include the damage or loss appraisal for the insurer or claims adjuster where the appraiser inspects the property or its last-known location. Include deemed supplies under 150(1)/158, agreeing or arranging for (a)–(i) services outside (n)–(t), and prescribed inclusions. Exclusions (n)–(t) cover payment for nonfinancial supplies; non-insurance warranty/guarantee settlements on nonfinancial supplies; advice outside (j)/(j.1); investment-plan or investment-entity management/administration and the manager's other non-prescribed services; asset management; professional accounting, actuarial, legal and notarial practice; arranging cooperative share transfers; non-debtor contracted debt collection including negotiation and enforcement, except pure receipt of third-party account payments unless collection/enforcement is permitted or collecting debts is the service provider's main business; non-prescribed credit management for actual or potential lenders; non-prescribed preparatory or associated information, research, design, document, assistance, marketing or similar services; accompanying property other than a financial instrument or prescribed property; non-prescribed network-operator services including transaction authorization, clearing, settlement or associated services; deemed taxable services and prescribed exclusions. Exact external prescriptions, statutory categories and their application to facts remain incorporated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_FINANCIAL_SERVICE, and_assoc]

end rule_ETA_123_DEF_FINANCIAL_SERVICE

namespace rule_ETA_123_ZERO_RATED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_ZERO_RATED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “zero-rated supply” means a supply included in Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_ZERO_RATED, and_assoc]

end rule_ETA_123_ZERO_RATED

namespace rule_ETA_123_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "sections 133 and 134" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supply” means, subject to sections 133 and 134, the provision of property or a service in any manner, including sale, transfer, barter, exchange, licence, rental, lease, gift, or disposition. Sections 133 and 134 are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_SUPPLY, and_assoc]

end rule_ETA_123_SUPPLY

namespace rule_ETA_123_SALE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_SALE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sale” of property includes any transfer of ownership of the property and any transfer of possession under an agreement to transfer ownership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_SALE, and_assoc]

end rule_ETA_123_SALE

namespace rule_ETA_123_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes money" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “property” means any property — real or personal, movable or immovable, tangible or intangible, corporeal or incorporeal — including a right or interest of any kind, a share, and a chose in action, but excluding money." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PROPERTY, and_assoc]

end rule_ETA_123_PROPERTY

namespace rule_ETA_123_SERVICE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_SERVICE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) property, (b) money, and (c) anything that is supplied to an employer by a person who is or agrees to become an employee of the employer in the course of or in relation to the office or employment of that person" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “service” means anything other than (a) property, (b) money, and (c) anything that is supplied to an employer by a person who is or agrees to become an employee of the employer in the course of or in relation to the office or employment of that person ('money', 'employee', 'employer', and 'office' are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_SERVICE, and_assoc]

end rule_ETA_123_SERVICE

namespace rule_ETA_123_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “person” means an individual, partnership, corporation, estate of a deceased individual, trust, or a body that is a society, union, club, association, commission, or other organization of any kind." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PERSON, and_assoc]

end rule_ETA_123_PERSON

namespace rule_ETA_123_INDIVIDUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_INDIVIDUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “individual” means a natural person (English version only — 'Version anglaise seulement' in the bilingual statute)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_INDIVIDUAL, and_assoc]

end rule_ETA_123_INDIVIDUAL

namespace rule_ETA_123_TAXABLE_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_TAXABLE_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxable supply” means a supply that is made in the course of a commercial activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_TAXABLE_SUPPLY, and_assoc]

end rule_ETA_123_TAXABLE_SUPPLY

namespace rule_ETA_123_COMMERCIAL_ACTIVITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_COMMERCIAL_ACTIVITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) business carried on by the person (excluding no-REOP business by individual, personal trust, or all-individual partnership), except to the extent to which the business involves making exempt supplies" = true ∧
    x.premise "(b) adventure or concern in the nature of trade (excluding no-REOP adventure/concern by individual, personal trust, or all-individual partnership), except to the extent to which the adventure or concern involves making exempt supplies" = true ∧
    x.premise "(c) making of a supply (other than an exempt supply) of real property of the person, including anything done in the course of or in connection with it" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “commercial activity” of a person means (a) a business carried on by the person (other than a no-REOP business carried on by an individual, personal trust, or all-individual partnership), except to the extent to which the business involves the making of exempt supplies by the person, (b) an adventure or concern of the person in the nature of trade (other than a no-REOP adventure/concern by an individual, personal trust, or all-individual partnership), except to the extent to which the adventure or concern involves the making of exempt supplies by the person, and (c) the making of a supply (other than an exempt supply) by the person of real property of the person, including anything done in the course of or in connection with making that supply. Schedule V is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_COMMERCIAL_ACTIVITY, and_assoc]

end rule_ETA_123_COMMERCIAL_ACTIVITY

namespace rule_ETA_123_REAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_REAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “real property” includes (a) in Quebec, immovable property and every lease thereof, (b) elsewhere in Canada, messuages, lands, and tenements and every legal or equitable estate or interest in real property, and (c) a mobile home, a floating home, and any leasehold or proprietary interest therein (displaced solely for floating homes and mobile homes not affixed to land by s. 142(3) and Sch. IX Part I s. 2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_REAL_PROPERTY, and_assoc]

end rule_ETA_123_REAL_PROPERTY

namespace rule_ETA_123_2_CANADA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_2_CANADA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "123(3)" = false ∧
    x.candidate "Meaning of 'Canada' in Part IX: subject to s. 123(3), in Part IX 'Canada' includes (a) the sea bed and subsoil of submarine areas adjacent to Canada's coasts in respect of which Canada or a province may grant mineral exploration/exploitation rights, and (b) the seas and airspace above those submarine areas in respect of mineral exploration/exploitation activities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_2_CANADA, and_assoc]

end rule_ETA_123_2_CANADA

namespace rule_ETA_123_PROVINCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PROVINCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “province” includes a participating province (bringing the Nova Scotia and Newfoundland offshore areas within 'made in a province' under s. 144.1 and Schedule IX to the extent offshore activities are carried on)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PROVINCE, and_assoc]

end rule_ETA_123_PROVINCE

namespace rule_ETA_123_PARTICIPATING_PROV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PARTICIPATING_PROV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) Schedule VIII province or area (ON, NS, NB, NL; NS and NL offshore areas only to the extent offshore activities are carried on there)" = true ∧
    x.premise "(b) prescribed province with a sales tax harmonization agreement relating to the new harmonized value-added tax system" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “participating province” means (a) a province or area referred to in Schedule VIII (excluding the Nova Scotia and Newfoundland offshore areas except to the extent offshore activities are carried on there), and (b) if there is a sales tax harmonization agreement with the government of a province relating to the new harmonized value-added tax system and the province is a prescribed province, that province. Prescribed provinces under the Regulations are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PARTICIPATING_PROV, and_assoc]

end rule_ETA_123_PARTICIPATING_PROV

namespace rule_ETA_123_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “prescribed” means (a) for a form or manner of filing, authorized by the Minister, (b) for information on a form, specified by the Minister, (c) for the manner of making/filing an election, authorized by the Minister, and (d) in any other case, prescribed by regulation or determined under rules prescribed by regulation. Bilingual note: English version only ('Version anglaise seulement'); French carries a separate French-only definition 'règlement' matching limb (d). Regulations and Ministerial forms are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PRESCRIBED, and_assoc]

end rule_ETA_123_PRESCRIBED

namespace rule_ETA_123_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Minister” means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_MINISTER, and_assoc]

end rule_ETA_123_MINISTER

namespace rule_ETA_123_NEW_HVAT_SYSTEM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_NEW_HVAT_SYSTEM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “new harmonized value-added tax system” has the same meaning as in subsection 277.1(1) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_NEW_HVAT_SYSTEM, and_assoc]

end rule_ETA_123_NEW_HVAT_SYSTEM

namespace rule_ETA_123_HARMONIZATION_AGMT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_HARMONIZATION_AGMT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sales tax harmonization agreement” has the same meaning as in subsection 2(1) of the Federal-Provincial Fiscal Arrangements Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_HARMONIZATION_AGMT, and_assoc]

end rule_ETA_123_HARMONIZATION_AGMT

namespace rule_ETA_123_OFFSHORE_ACTIVITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_OFFSHORE_ACTIVITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “offshore activity” means (a) in the Nova Scotia offshore area, an activity on which tax would be imposed under s. 212 of the Canada–Nova Scotia Offshore Petroleum Resources Accord Implementation and Offshore Renewable Energy Management Act if Part IX were a Consumption Tax Act under s. 211, and (b) in the Newfoundland offshore area, the parallel activity under ss. 207 and 206 of the Canada–Newfoundland and Labrador Atlantic Accord Implementation and Offshore Renewable Energy Management Act. Both Accord Acts are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_OFFSHORE_ACTIVITY, and_assoc]

end rule_ETA_123_OFFSHORE_ACTIVITY

namespace rule_ETA_123_NL_OFFSHORE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_NL_OFFSHORE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Newfoundland offshore area” means the offshore area defined in section 2 of the Canada–Newfoundland and Labrador Atlantic Accord Implementation and Offshore Renewable Energy Management Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_NL_OFFSHORE, and_assoc]

end rule_ETA_123_NL_OFFSHORE

namespace rule_ETA_123_NS_OFFSHORE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_NS_OFFSHORE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Nova Scotia offshore area” means the offshore area defined in section 2 of the Canada–Nova Scotia Offshore Petroleum Resources Accord Implementation and Offshore Renewable Energy Management Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_NS_OFFSHORE, and_assoc]

end rule_ETA_123_NS_OFFSHORE

namespace rule_ETA_SCH8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_SCH8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "every Schedule VIII rate below applies only in the absence of a prescribed rate under s. 123(1) 'tax rate' paras. (a)-(c)" = true ∧
    x.premise "item 1: Ontario = 8%" = true ∧
    x.premise "item 2: Nova Scotia = 8%" = true ∧
    x.premise "item 3: New Brunswick = 8%" = true ∧
    x.premise "item 5: Newfoundland and Labrador = 8%" = true ∧
    x.premise "item 6: Nova Scotia offshore area = 8% (participating only to the extent offshore activities are carried on)" = true ∧
    x.premise "item 7: Newfoundland offshore area = 8% (participating only to the extent offshore activities are carried on)" = true ∧
    x.candidate "Schedule VIII statutory participating provinces and default provincial tax rates: Ontario 8%, Nova Scotia 8%, New Brunswick 8%, Newfoundland and Labrador 8%, Nova Scotia offshore area 8%, and Newfoundland offshore area 8% (item 4 repealed, 2012, c. 19, s. 44). Under s. 123(1) 'tax rate' paras. (a), (b), and (c), EVERY Schedule VIII rate applies only in the absence of a rate prescribed for the participating province (including prescribed rates for agreement provinces under para. (a) and offshore areas under para. (b); prescribed regulatory rates are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_SCH8, and_assoc]

end rule_ETA_SCH8

namespace rule_ETA_123_TAX_RATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_TAX_RATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) harmonization agreement relating to new harmonized value-added tax system -> prescribed rate" = true ∧
    x.premise "(b) offshore area participating province -> prescribed rate" = true ∧
    x.premise "(c) absence of a prescribed rate for the participating province -> Schedule VIII statutory rate" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax rate” for or in relation to a participating province means (a) if there is a sales tax harmonization agreement with the province relating to the new harmonized value-added tax system, the rate prescribed for that province, (b) if the participating province is an offshore area referred to in the definition 'participating province', the rate prescribed for that offshore area, and (c) in the absence of a rate prescribed for the participating province, the rate set opposite its name in Schedule VIII (8%). Prescribed regulatory rates are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_TAX_RATE, and_assoc]

end rule_ETA_123_TAX_RATE

namespace rule_ETA_123_FLOATING_HOME

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_FLOATING_HOME x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes freestanding appliances or furniture sold with the structure and self-propelled structures" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “floating home” means a structure composed of a floating platform and a permanently affixed residential building, excluding freestanding appliances/furniture sold with it and any self-propelled (or readily adaptable for self-propulsion) structure." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_FLOATING_HOME, and_assoc]

end rule_ETA_123_FLOATING_HOME

namespace rule_ETA_123_MOBILE_HOME

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_MOBILE_HOME x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes travel trailers, motor homes, camping trailers, and other recreational vehicles or trailers" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “mobile home” means a completed or substantially completed residential building equipped with complete plumbing, electrical, and heating facilities designed to be moved to a site for installation on a foundation and connection to service facilities, excluding travel trailers, motor homes, camping trailers, or other recreational vehicles/trailers." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_MOBILE_HOME, and_assoc]

end rule_ETA_123_MOBILE_HOME

namespace rule_ETA_123_EXEMPT_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_EXEMPT_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exempt supply” means a supply included in Schedule V (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_EXEMPT_SUPPLY, and_assoc]

end rule_ETA_123_EXEMPT_SUPPLY

namespace rule_ETA_123_PERSONAL_TRUST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PERSONAL_TRUST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “personal trust” means (a) a testamentary trust, or (b) an inter vivos trust that is a personal trust within Income Tax Act s. 248(1) whose non-contingent beneficiaries are all individuals and whose contingent beneficiaries, if any, are all individuals, charities, or public institutions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PERSONAL_TRUST, and_assoc]

end rule_ETA_123_PERSONAL_TRUST

namespace rule_ETA_123_BUSINESS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_BUSINESS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes an office or employment" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “business” includes a profession, calling, trade, manufacture, or undertaking of any kind whatever (whether or not engaged in for profit), and any regular or continuous activity involving the supply of property by way of lease, licence, or similar arrangement, but excludes an office or employment (the s. 123(1) definition of 'office' is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_BUSINESS, and_assoc]

end rule_ETA_123_BUSINESS

namespace rule_ETA_123_TAX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_TAX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax” means tax payable under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_TAX, and_assoc]

end rule_ETA_123_TAX

namespace rule_ETA_123_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supplier” in respect of a supply means the person making the supply (English version only — 'Version anglaise seulement' in the bilingual statute)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_SUPPLIER, and_assoc]

end rule_ETA_123_SUPPLIER

namespace rule_ETA_123_SPONSOR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_SPONSOR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sponsor” of a convention means the person who convenes the convention and supplies admissions to it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_SPONSOR, and_assoc]

end rule_ETA_123_SPONSOR

namespace rule_ETA_123_CONVENTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_CONVENTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "formal meeting or assembly not open to the general public" = true ∧
    x.premise "excludes principal purposes (a) amusement/entertainment/recreation, (b) contests/games of chance, (c) transacting the business of the convenor or attendees at a public trade show or outside a trade show" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “convention” means a formal meeting or assembly not open to the general public, excluding meetings whose principal purpose is (a) amusement, entertainment, or recreation, (b) contests or games of chance, or (c) transacting the business of the convenor or attendees (at a public trade show or outside a trade show). Note: FR reads 'réaliser des affaires', signaling ordinary business sense rather than the s. 123(1) defined term 'entreprise'." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_CONVENTION, and_assoc]

end rule_ETA_123_CONVENTION

namespace rule_ETA_123_RES_UNIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_RES_UNIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential unit” means (a) a detached house, semi-detached house, rowhouse unit, condominium unit, mobile home, floating home, or apartment, (b) a suite or room in a hotel, motel, inn, boarding/lodging house, or student/seniors/disability/other residence, or (c) similar premises (or part thereof) that is (d) occupied by an individual as a residence or lodging, (e) supplied by lease/licence/similar arrangement for such occupancy, (f) vacant after last such occupancy/supply, or (g) never used/occupied but intended for such use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_RES_UNIT, and_assoc]

end rule_ETA_123_RES_UNIT

namespace rule_ETA_123_RES_CONDO_UNIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_RES_CONDO_UNIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential condominium unit” means a residential complex that is (or is intended to be) a bounded space in a building designated or described as a separate unit on a registered condominium or strata lot plan or description, or a similar plan or description registered under the laws of a province, and includes any interest in land pertaining to ownership of the unit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_RES_CONDO_UNIT, and_assoc]

end rule_ETA_123_RES_CONDO_UNIT

namespace rule_ETA_123_RES_COMPLEX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_RES_COMPLEX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "includes (a) building part with residential unit(s) plus reasonably necessary part of common areas/appurtenances/contiguous land for residential use and proportional subjacent land, (b) building part that is (i) whole/part of a semi-detached house, rowhouse unit, residential condo unit, or similar premises that is (or is intended to be) a separate parcel/division of real property owned (or intended to be owned) apart from other units AND (ii) a residential unit, with attributable reasonably necessary proportion of common areas/appurtenances/subjacent or contiguous land for residential use, (c) whole para. (a) building or subpara. (b)(i) premises owned by or supplied by sale to an individual and used primarily as residence of the individual, a related individual, or a former spouse/common-law partner (with para. (c)(i)-(ii) appurtenances/land for use/enjoyment of the building/unit), (d) mobile home with appurtenances and (if affixed to land other than a residential trailer park site for residential use) attributable reasonably necessary subjacent/contiguous land, or (e) floating home" = true ∧
    x.premise "excludes a building or part of a building that is a hotel, motel, inn, boarding house, lodging house, or similar premises (and attributable land/appurtenances) where the building is NOT described in para. (c) AND all or substantially all leases, licences, or similar arrangements under which residential units in the building or part are supplied provide (or are expected to provide) for continuous possession or use of < 60 days" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential complex” means (a) that part of a building in which one or more residential units are located, together with (i) that part of any common areas, other appurtenances to the building, and land immediately contiguous to the building that is reasonably necessary for the use and enjoyment of the building as a place of residence for individuals, and (ii) that proportion of the land subjacent to the building that that part of the building is of the whole building, (b) that part of a building that is (i) the whole or part of a semi-detached house, rowhouse unit, residential condominium unit, or other similar premises that is, or is intended to be, a separate parcel or other division of real property owned, or intended to be owned, apart from any other unit in the building, and (ii) a residential unit, together with that proportion of any common areas, other appurtenances to the building, and land subjacent or immediately contiguous to the building that is attributable to the unit and reasonably necessary for its use and enjoyment as a place of residence for individuals, (c) the whole of a para. (a) building, or the whole of a subpara. (b)(i) premises, owned by or supplied by way of sale to an individual and used primarily as a place of residence of the individual, a related individual, or a former spouse or common-law partner of the individual, together with (i) for a para. (a) building, any appurtenances to the building, the subjacent land, and that part of the immediately contiguous land that are reasonably necessary for the use and enjoyment of the building, and (ii) for a subpara. (b)(i) premises, that part of any common areas, other appurtenances to the building, and subjacent or immediately contiguous land that is attributable to the unit and reasonably necessary for its use and enjoyment, (d) a mobile home, together with any appurtenances and, where affixed to land (other than a site in a residential trailer park) for use and enjoyment as a place of residence for individuals, the attributable subjacent or immediately contiguous land reasonably necessary for that purpose, and (e) a floating home; EXCLUDING a building, or part of a building, that is a hotel, motel, inn, boarding house, lodging house, or other similar premises (and attributable land and appurtenances) where the building is not described in para. (c) and all or substantially all of the leases, licences, or similar arrangements under which residential units in the building or part are supplied provide, or are expected to provide, for periods of continuous possession or use of less than 60 days. ('common-law partner' and 'residential trailer park' (s. 123(1)), and 'related' persons (s. 126), are outside this block.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_RES_COMPLEX, and_assoc]

end rule_ETA_123_RES_COMPLEX

namespace rule_ETA_123_REPORTING_PERIOD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_REPORTING_PERIOD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “reporting period” of a person means the reporting period of the person as determined under sections 211.18 and 245 to 251 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_REPORTING_PERIOD, and_assoc]

end rule_ETA_123_REPORTING_PERIOD

namespace rule_ETA_123_RELATED_CONV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_RELATED_CONV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "acquired, imported, or brought into a participating province by a person exclusively for consumption, use, or supply by the person in connection with a convention" = true ∧
    x.premise "excludes (a) transportation services except a chartered service acquired by the person solely to transport attendees between convention facilities, attendees' lodging, or transportation terminals" = true ∧
    x.premise "excludes (b) entertainment and (c) (except for s. 167.2(1) and s. 252.4) property or services that are food or beverages or are supplied to the person under a contract for catering" = true ∧
    x.premise "excludes (d) property or services supplied by the person in connection with the convention for consideration separate from admission consideration, UNLESS the recipient of the supply is acquiring the property or services exclusively for consumption or use in the course of promoting, at the convention, property or services supplied by, or a business of, the recipient" = true ∧
    x.defeats "167.2(1)" = false ∧
    x.defeats "252.4" = false ∧
    x.defeats "252.4(0.1)" = false ∧
    x.defeats "252.4(1)(d)" = false ∧
    x.defeats "252.4(1)(e)" = false ∧
    x.defeats "252.4(2)" = false ∧
    x.defeats "252.4(3)" = false ∧
    x.defeats "252.4(4)" = false ∧
    x.defeats "252.4(5)" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “related convention supplies” means property or services acquired, imported, or brought into a participating province by a person exclusively for consumption, use, or supply by the person in connection with a convention, excluding (a) transportation services, other than a chartered service acquired by the person solely to transport attendees between convention facilities, attendees' lodging, or transportation terminals, (b) entertainment, (c) except for the purposes of s. 167.2(1) and s. 252.4, property or services that are food or beverages or are supplied to the person under a contract for catering, and (d) property or services supplied by the person in connection with the convention for consideration separate from the convention admission, unless the recipient of the supply is acquiring the property or services exclusively for consumption or use in the course of promoting, at the convention, property or services supplied by, or a business of, the recipient. Bilingual divergence (R. v. Daoust escalation) in para. (d): official FR reads \"de biens ou de services fournis par lui ou par son entreprise\" (attaching \"par son entreprise\" to \"fournis\", narrowing promotion to goods or services supplied by the recipient or its business), whereas EN covers promoting \"property or services supplied by, or a business of, the recipient\" (supported at Step 2 by s. 167.2(2) EN and FR \"de son entreprise ou de biens ou de services qu’elle fournit\"); EN is provisionally encoded pending Layer 6 adjudication." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_RELATED_CONV, and_assoc]

end rule_ETA_123_RELATED_CONV

namespace rule_ETA_123_EXCLUSIVE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_EXCLUSIVE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) non-financial institution -> all or substantially all of consumption, use, or supply" = true ∧
    x.premise "(b) financial institution -> all of consumption, use, or supply" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exclusive” means (a) for consumption, use, or supply of property or a service by a non-financial institution, all or substantially all of it, and (b) for a financial institution, all of it. Note: whether this defined adjective governs the adverb 'exclusively' (FR 'exclusivement') in operative provisions is a noted interpretive link. 'Financial institution' is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_EXCLUSIVE, and_assoc]

end rule_ETA_123_EXCLUSIVE

namespace rule_ETA_123_RECIPIENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_RECIPIENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “recipient” of a supply means (a) where consideration is payable under an agreement, the person liable under the agreement to pay it, (b) otherwise where consideration is payable, the person liable to pay it, and (c) where no consideration is payable, the person to whom property is delivered/made available (sale), possession/use is given/made available (non-sale), or the service is rendered; any reference to a person to whom a supply is made is read as a reference to the recipient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_RECIPIENT, and_assoc]

end rule_ETA_123_RECIPIENT

namespace rule_ETA_123_CONSIDERATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_CONSIDERATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “consideration” includes any amount that is payable for a supply by operation of law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_CONSIDERATION, and_assoc]

end rule_ETA_123_CONSIDERATION

namespace rule_ETA_123_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “amount” means money, property, or a service, expressed in terms of the amount of money or the value in terms of money of the property or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_AMOUNT, and_assoc]

end rule_ETA_123_AMOUNT

namespace rule_ETA_123_CONV_FACILITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_CONV_FACILITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "real property acquired by way of lease, licence, or similar arrangement by the sponsor or organizer of a convention" = true ∧
    x.premise "for use exclusively as the site for the convention" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “convention facility” means real property acquired by way of lease, licence, or similar arrangement by the sponsor or organizer of a convention for use exclusively as the site for the convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_CONV_FACILITY, and_assoc]

end rule_ETA_123_CONV_FACILITY

namespace rule_ETA_123_REGISTRANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_REGISTRANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “registrant” means a person who is registered, or who is required to be registered, under Subdivision D of Division V (registration rules in eta-registration-filing, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_REGISTRANT, and_assoc]

end rule_ETA_123_REGISTRANT

namespace rule_ETA_123_PERSONAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_PERSONAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “personal property” means property that is not real property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_PERSONAL_PROPERTY, and_assoc]

end rule_ETA_123_PERSONAL_PROPERTY

namespace rule_ETA_123_NON_RESIDENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_NON_RESIDENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “non-resident” means not resident in Canada (residence deeming rules live in s. 132, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_NON_RESIDENT, and_assoc]

end rule_ETA_123_NON_RESIDENT

namespace rule_ETA_123_MONTH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_MONTH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) ends on the day immediately before the same calendar day in the next calendar month" = true ∧
    x.premise "(b) if next calendar month has no such day -> ends on the last day of that next calendar month" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “month” means a period beginning on a particular day in a calendar month and ending on (a) the day immediately before the same calendar number in the next calendar month, or (b) where the next calendar month has no such day, the last day of that next calendar month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_MONTH, and_assoc]

end rule_ETA_123_MONTH

namespace rule_ETA_123_IMPROVEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_IMPROVEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “improvement” in respect of property of a person means any property or service supplied to, or goods imported by, the person to improve the property, to the extent the consideration paid/payable or value of the goods is (or would be if an Income Tax Act taxpayer) included in determining the cost or, for capital property, the adjusted cost base under the Income Tax Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_IMPROVEMENT, and_assoc]

end rule_ETA_123_IMPROVEMENT

namespace rule_ETA_123_CAPITAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_CAPITAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes Schedule II Class 12, 14, 14.1, and 44 property under the Income Tax Regulations" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “capital property” of a person means property that is (or would be if the person were an Income Tax Act taxpayer) capital property under the Income Tax Act, other than property in Class 12, 14, 14.1, or 44 of Schedule II to the Income Tax Regulations. External ITA and Regulations classes are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_CAPITAL_PROPERTY, and_assoc]

end rule_ETA_123_CAPITAL_PROPERTY

namespace rule_ETA_126_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_126_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Related persons are deemed not to deal at arm’s length. For unrelated persons dealing at arm’s length at a particular time is a question of fact." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_126_1, and_assoc]

end rule_ETA_126_1

namespace rule_ETA_126_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_126_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Use the related-person rules in ITA 251(2) to (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_126_2, and_assoc]

end rule_ETA_126_2

namespace rule_ETA_126_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_126_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A member of a partnership is deemed related to the partnership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_126_3, and_assoc]

end rule_ETA_126_3

namespace rule_ETA_123_DEF_CONDOMINIUM_COMPLEX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CONDOMINIUM_COMPLEX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A condominium complex is a residential complex containing at least two residential condominium units." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRebates.rule_ETA_123_DEF_CONDOMINIUM_COMPLEX, and_assoc]

end rule_ETA_123_DEF_CONDOMINIUM_COMPLEX

end CaLaw.Semantics.NextOtherEtaRebates
