import CaLaw.Rules.EtaAdminReturnInterest
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminReturnInterest
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_278_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 278, electronic payment means a payment or remittance to the Receiver General made through the electronic services of a person described in s. 278(3)(a) to (d), or by any electronic means the Minister specifies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_01, and_assoc]

end rule_ETA_278_01

namespace rule_ETA_278_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required under this Part to file a return" = true ∧
    x.premise "The person is required under this Part to file a return" = true ∧
    x.performed "The return shall be filed with the Minister in the prescribed manner. For the manner of filing a form, s. 123(1) 'prescribed' means authorized by the Minister (RF-123-PRESCRIBED). French says the modalities the Minister determines. The particular manner is a named gap. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_1, and_assoc]

end rule_ETA_278_1

namespace rule_ETA_278_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required under this Part to pay or remit an amount" = true ∧
    x.premise "The person is required under this Part to pay or remit an amount" = true ∧
    x.premise "Section 221 does not require another person to collect it" = true ∧
    x.defeats "221" = false ∧
    x.performed "The amount shall be paid or remitted to the Receiver General, except where s. 221 requires another person to collect it. Section 221 is outside this block. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_2, and_assoc]

end rule_ETA_278_2

namespace rule_ETA_278_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required to pay or remit an amount to the Receiver General" = true ∧
    x.premise "The amount to be paid or remitted is $10,000 or more" = true ∧
    x.premise "The person can reasonably pay or remit by electronic payment" = true ∧
    x.performed "If the amount is $10,000 or more, the payment or remittance shall be an electronic payment (s. 278(0.1)), unless the person cannot reasonably pay or remit that way, to the Receiver General's account at or through a bank (other than a restricted authorized foreign bank under Bank Act s. 524(2)), a credit union, a public trustee corporation, or a deposit-taking mortgage lender. The Bank Act restrictions are a named gap. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278_3, and_assoc]

end rule_ETA_278_3

namespace rule_ETA_278p1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 278.1, electronic filing means using electronic media in a manner the Minister specifies in writing." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_1, and_assoc]

end rule_ETA_278p1_1

namespace rule_ETA_278p1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required to file a return with the Minister" = true ∧
    x.premise "The person is required to file a return under this Part" = true ∧
    x.premise "The person meets the criteria specified in writing by the Minister" = true ∧
    x.invoked "A person who meets the criteria the Minister specifies in writing for this section may file the return by electronic filing. The criteria are a named gap. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_2, and_assoc]

end rule_ETA_278p1_2

namespace rule_ETA_278p1_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a prescribed person, or a person of a prescribed class" = true ∧
    x.premise "For the reporting period, the person is a prescribed person or a person of a prescribed class" = true ∧
    x.performed "For a reporting period, a prescribed person or a person of a prescribed class shall file the return by electronic filing in the manner the Minister specifies for that person. Who is prescribed is a named gap. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_21, and_assoc]

end rule_ETA_278p1_21

namespace rule_ETA_278p1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person files the return by way of electronic filing" = true ∧
    x.candidate "A return filed by electronic filing is deemed, for this Part, to be a return in prescribed form filed with the Minister on the day the Minister acknowledges acceptance of it. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_278p1_3, and_assoc]

end rule_ETA_278p1_3

namespace rule_ETA_279_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_279_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person, other than an individual, who makes a return, certificate or other document" = true ∧
    x.premise "The document is a return, other than an electronic filing under s. 278.1, a certificate, or another document under this Part or a regulation" = true ∧
    x.premise "The maker is a person other than an individual" = true ∧
    x.performed "A return (other than one filed by electronic filing under s. 278.1), certificate or other document made under this Part or a regulation by a person other than an individual shall be signed by an individual the person or its governing body has duly authorized. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_279_A, and_assoc]

end rule_ETA_279_A

namespace rule_ETA_279_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_279_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the person is a corporation, an association, or an organization that has duly elected or appointed officers" = true ∧
    x.premise "Paragraph (b): the person is the estate of a deceased individual, and the signatory is the personal representative" = true ∧
    x.candidate "These persons are deemed duly authorized to sign: (a) if the person is a corporation, an association, or an organization that has duly elected or appointed officers, the president, vice-president, secretary, treasurer or an equivalent officer; (b) if the person is the estate of a deceased individual, the personal representative. 'Officer' and 'personal representative' are s. 123(1); officer is encoded in eta-input-tax-credits (ITC-123-OFFICER). Personal representative is not re-encoded here. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_279_B, and_assoc]

end rule_ETA_279_B

namespace rule_ETA_280_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to remit or pay when required" = true ∧
    x.premise "The person failed to remit or pay an amount to the Receiver General when this Part required it" = true ∧
    x.defeats "281" = false ∧
    x.defeats "this section" = false ∧
    x.performed "Subject to s. 280 and to s. 281, interest at the prescribed rate runs on an amount not remitted or paid when required, from the first day after the day it was due until the day it is remitted or paid. The prescribed rate and the day count stay in prose: Expr has no day-count operation, and the rate is prescribed. Section 281 is eta-admin-relief-penalties. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_1, and_assoc]

end rule_ETA_280_1

namespace rule_ETA_280_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution" = true ∧
    x.premise "The institution was required to pay an amount under s. 228(2.1) on account of its net tax" = true ∧
    x.premise "It did not pay all of that amount within the time s. 228(2.1) specifies" = true ∧
    x.performed "Despite s. 280(1), if a selected listed financial institution fails to pay all of the amount s. 228(2.1) requires on account of its net tax within the time that subsection specifies, it shall pay interest at the prescribed rate on the unpaid amount from the first day after that time until the earlier of the day the amount and interest are paid and the day the final return is due under s. 238(2.1). Sections 228 and 238, and the prescribed rate, are outside this block. Net tax is s. 225, encoded as RF-225-1. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_11, and_assoc]

end rule_ETA_280_11

namespace rule_ETA_280_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to pay an instalment under subsection 237(1)" = true ∧
    x.premise "An instalment was payable under s. 237(1)" = true ∧
    x.premise "The person did not pay all of it within the time s. 237(1) specifies" = true ∧
    x.performed "Despite s. 280(1), interest at the prescribed rate runs on an unpaid s. 237(1) instalment from the first day after it was due until the earlier of the day the instalment and interest are paid and the day the tax the instalment was on account of must be remitted. Section 237 is outside this block. Prose conditions marked debt." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_2, and_assoc]

end rule_ETA_280_2

namespace rule_ETA_280_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Despite s. 280(2), the total interest under that subsection for the period from the first day of the reporting period to the day the tax must be remitted shall not exceed the excess, if any, of (a) the interest s. 280(2) would charge if nothing had been paid on the instalments over (b) the interest at the Receiver General prescribed rate on each instalment actually paid, from the day of payment to the day the tax must be remitted. The typed formula is that excess. Each prescribed-rate interest amount is an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_3, and_assoc]

end rule_ETA_280_3

namespace rule_ETA_280_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is required to pay s. 280(2) interest on an instalment required under s. 237(1)" = true ∧
    x.premise "That interest has not been paid on or before the day the tax the instalment was on account of must be remitted" = true ∧
    x.candidate "Instalment interest under s. 280(2) that is still unpaid on the day the tax must be remitted is deemed, for this Part, to be an amount that was required to be remitted that day and was not. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_4, and_assoc]

end rule_ETA_280_4

namespace rule_ETA_280_401

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_401 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A selected listed financial institution is required to pay s. 280(1.1) interest on an amount required under s. 228(2.1)" = true ∧
    x.premise "That interest has not been paid on or before the day the final return is due under s. 238(2.1)" = true ∧
    x.candidate "Interest a selected listed financial institution owes under s. 280(1.1) on a s. 228(2.1) amount, still unpaid on the day the final return is due under s. 238(2.1), is deemed, for this Part, to be an amount that was required to be remitted that day and was not. The enacted English text says the s. 228(2.1) time is 'specified in that paragraph' while citing subsection 228(2.1); the quote keeps those words. French says 'dans le délai imparti'. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_401, and_assoc]

end rule_ETA_280_401

namespace rule_ETA_280_41

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_41 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Interest is compounded on a particular day on an amount the person failed to pay or remit when this Part required" = true ∧
    x.premise "The compounded interest is deemed required to be paid at the end of that day, and is added to the amount if it has not been paid by the end of the next day" = true ∧
    x.candidate "Interest compounded on a particular day on an amount not paid or remitted when required is deemed, for s. 280, to be required to be paid to the Receiver General at the end of that day. If it is not paid by the end of the next day, it is added to the amount at the end of the particular day. The official English XML has a soft hyphen in the first 'particular'. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_41, and_assoc]

end rule_ETA_280_41

namespace rule_ETA_280_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The demand covers all tax, net tax, instalments, amounts under s. 264, penalties and interest payable by the person under this Part on the date of the demand" = true ∧
    x.premise "The person pays that total on or before the specified date" = true ∧
    x.invoked "If the Minister has demanded payment or remittance, by a specified date, of all tax, net tax, instalments, s. 264 amounts, penalties and interest payable on the date of the demand, and the person pays that total by the specified date, the Minister may waive interest from the day after the demand through the day of payment. Section 264 is outside this block. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280_7, and_assoc]

end rule_ETA_280_7

namespace rule_ETA_280p1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who fails to file a return for a reporting period when required" = true ∧
    x.premise "The person failed to file a return for a reporting period as and when this Part required" = true ∧
    x.incident "The penalty is (a) 1% of the amounts that were required to be remitted or paid for the reporting period and were not, by the day the return was due, plus (b) one quarter of that amount (a) multiplied by the number of complete months, not more than 12, from the due day to the day the return is filed. The typed formula is that sum. The month count is an input, capped at 12. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p1, and_assoc]

end rule_ETA_280p1

namespace rule_ETA_280p2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person pays or remits all tax, net tax, instalments and s. 264 amounts payable under this Part for the reporting period" = true ∧
    x.premise "Immediately before that time, the total of s. 280 interest and s. 280.1 penalties for the period is not more than $25" = true ∧
    x.invoked "If the person has paid or remitted all tax, net tax, instalments and s. 264 amounts for the reporting period, and immediately before that time the s. 280 interest and s. 280.1 penalties for the period total not more than $25, the Minister may cancel that total. Prose conditions marked debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p2, and_assoc]

end rule_ETA_280p2

namespace rule_ETA_280p3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For this Part and Financial Administration Act s. 155.1, a charge that becomes payable under that Act for an instrument tendered to pay or settle an amount payable or remittable under this Part is deemed to be an amount that becomes payable under this Part at that time. The Financial Administration Act text is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p3_1, and_assoc]

end rule_ETA_280p3_1

namespace rule_ETA_280p3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Part II of the Interest and Administrative Charges Regulations" = false ∧
    x.candidate "Part II of the Interest and Administrative Charges Regulations does not apply to that charge, and any debt under Financial Administration Act s. 155.1(3) for the charge is deemed extinguished when the amount and any interest under this Part are paid. The Regulations and the Act are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminReturnInterest.rule_ETA_280p3_2, and_assoc]

end rule_ETA_280p3_2

end CaLaw.Semantics.NextOtherEtaAdminReturnInterest
