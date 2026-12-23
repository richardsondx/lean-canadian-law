import CaLaw.Rules.EtaAdminAssessments
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaAdminAssessments
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_296_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may assess, reassess or additionally assess net tax under Division V, Division II, IV or IV.1 tax, Part IX penalties and interest, amounts under ss. 228(2.1)(b), 228(2.3)(d), 230.1, 232.01(5)(c) and 232.02(4)(c), and amounts under s. 177(1.1) or Subdivision A or B.1 of Division VII." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_1, and_assoc]

end rule_ETA_296_1

namespace rule_ETA_296_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister makes the eligibility determinations in s. 296(2)(a) and (c), and the credit was either unclaimed before notice or claimed but disallowed" = true ∧
    x.performed "In assessing net tax for a period, the Minister must allow an unclaimed or previously disallowed input tax credit or deduction as though the person had claimed it in the period’s return, if it qualified on the return due date assuming required documentation, and would still qualify on the notice date or fail then only because the claim period expired. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_2, and_assoc]

end rule_ETA_296_2

namespace rule_ETA_296_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The findings in s. 296(2.1)(a) to (c) are met; the rebate was not claimed before notice" = true ∧
    x.performed "In assessing period net tax or an overdue Part IX amount, the Minister must apply an allowable unclaimed rebate as though the person paid the amount applied on the return due date or the date the overdue amount became payable, respectively. The hypothetical rebate must qualify at that date assuming payment if it relates to the assessed amount. It must also qualify at the notice date or fail then only because its claim period expired. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_2_1, and_assoc]

end rule_ETA_296_2_1

namespace rule_ETA_296_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An overpayment of period net tax on assessment, except a late assessment under s. 298(4)(a) or (b)" = true ∧
    x.defeats "298(4)" = false ∧
    x.performed "First apply the overpayment against Part IX defaults existing by the return due date and unpaid on notice, as if paid or remitted on the due date. Then apply the remainder with prescribed interest to defaults arising later and still unpaid on notice, as if paid on the later default date. Refund the final remainder with prescribed interest. Interest begins 30 days after the latest applicable date: return due date, filing date, and any later payment or remittance that caused the overpayment. It ends on the later default date for set-off or on payment for refund. Subsections (4) and (7) limit payment. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_3, and_assoc]

end rule_ETA_296_3

namespace rule_ETA_296_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Any rebate remains unapplied under s. 296(2.1), except a late assessment under s. 298(4)(a) or (b)" = true ∧
    x.defeats "298(4)" = false ∧
    x.performed "First apply the unused allowable rebate against Part IX defaults existing by the applicable return due date or overdue amount payable date and unpaid on notice, as if paid on that applicable date. Then apply remaining rebate with prescribed interest to later defaults remaining unpaid on notice, deemed paid on that default date. Refund the final remainder with prescribed interest. Interest runs from 30 days after that applicable date or, for a net-tax assessment when later, the filing date; it ends on default for set-off or payment for refund. Subsections (4.1) and (7) limit payment. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_3_1, and_assoc]

end rule_ETA_296_3_1

namespace rule_ETA_296_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Set-off or refund of an overpayment and interest under the specified paragraph" = true ∧
    x.performed "Do not apply net-tax overpayment or interest under paragraph (3)(b) unless its credit or deduction could be allowed for another period on a return filed on the default date, treating the person as not specified for s. 225(4). Do not refund under paragraph (3)(c) unless it could be allowed for another period on a return filed on the assessment notice date. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_4, and_assoc]

end rule_ETA_296_4

namespace rule_ETA_296_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Set-off or refund of an unapplied allowable rebate and interest" = true ∧
    x.performed "Do not apply unused rebate or interest under paragraph (3.1)(b) unless the rebate would qualify on an application filed on the default date, with the special four-year assumption for s. 261 in paragraph (a). Do not refund under paragraph (3.1)(c) unless the rebate would qualify on an application filed on the assessment notice date and, if it relates to an amount under assessment, assuming payment or remittance of that amount. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_4_1, and_assoc]

end rule_ETA_296_4_1

namespace rule_ETA_296_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister is assessing net tax, tax or another payable amount and one of the specified allowance, application or refund events occurs" = true ∧
    x.candidate "An allowable amount taken into account under subsection (2) or applied or refunded under subsection (2.1), (3) or (3.1) is deemed claimed in a return or application. To the extent set off against Part IX tax or another payable or remittable amount, the Minister is deemed to have paid or refunded it and the person is deemed to have paid or remitted the liability. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_5, and_assoc]

end rule_ETA_296_5

namespace rule_ETA_296_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The taxpayer has paid more than the amount payable or remittable determined on reassessment" = true ∧
    x.performed "Refund the excess of the amount paid over the amount established on reassessment and add prescribed interest from the day the person paid to the day the refund is paid. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_6, and_assoc]

end rule_ETA_296_6

namespace rule_ETA_296_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person paid the amount and the Minister cancels it under s. 281.1" = true ∧
    x.performed "If paid interest or penalty is cancelled under s. 281.1, refund the amount and prescribed interest beginning 30 days after receipt of a satisfactory request under that section and ending when the refund is paid. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_6_1, and_assoc]

end rule_ETA_296_6_1

namespace rule_ETA_296_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An amount under s. 296 would be refunded" = true ∧
    x.performed "No refund under s. 296 unless all returns known to the Minister and already due for the person under the Excise Tax Act, Income Tax Act, Air Travellers Security Charge Act, Excise Act, 2001, Underused Housing Tax Act, Select Luxury Items Tax Act and Global Minimum Tax Act have been filed with the Minister. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_7, and_assoc]

end rule_ETA_296_7

namespace rule_ETA_296_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 296, overpayment of net tax is the positive excess of remitted net tax plus the net-tax refund for a negative-tax period over the positive net tax plus net-tax refunds already paid for the period. The net-tax inputs are zero when their respective signs do not apply. The net tax determination is under s. 225 and the net tax refund is the refund under s. 229." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_296_8, and_assoc]

end rule_ETA_296_8

namespace rule_ETA_297_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Receipt of the specified application" = true ∧
    x.performed "On receiving a rebate application under s. 215.1 or Division VI, consider it with all due dispatch and assess any rebate payable. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_1, and_assoc]

end rule_ETA_297_1

namespace rule_ETA_297_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may reassess or additionally assess a rebate despite any previous assessment of it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_2, and_assoc]

end rule_ETA_297_2

namespace rule_ETA_297_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister may assess, reassess or additionally assess an amount payable under s. 264 despite any previous assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_2_1, and_assoc]

end rule_ETA_297_2_1

namespace rule_ETA_297_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An assessment determines a rebate is payable" = true ∧
    x.performed "Pay any rebate determined payable on assessment under s. 297. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_3, and_assoc]

end rule_ETA_297_3

namespace rule_ETA_297_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A qualifying rebate is paid under s. 297(3)" = true ∧
    x.performed "Pay prescribed interest to the person on a rebate under s. 215.1 or Division VI other than s. 253, from 30 days after the date the person filed the application to the date of payment. (prose conditions marked debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_4, and_assoc]

end rule_ETA_297_4

namespace rule_ETA_297_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister determines the Part IX total is at most $2" = true ∧
    x.candidate "Amounts owed to Canada under this Part are deemed nil if the Minister determines their total does not exceed two dollars. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_1_1, and_assoc]

end rule_ETA_297_1_1

namespace rule_ETA_297_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Total amounts payable are at most $2" = true ∧
    x.invoked "If all amounts payable by the Minister to a person under this Part total at most two dollars, the Minister may set them off against amounts owed to Canada at that time. If the person owes Canada nothing at that time, the amounts payable are deemed nil. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_297_1_2, and_assoc]

end rule_ETA_297_1_2

namespace rule_ETA_298_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Net tax and the s. 230.1 refund and refund-interest amounts specified in paragraph (a)" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Net tax and the s. 230.1 refund and refund-interest amounts specified in paragraph (a) is barred more than 4 years after the later of the s. 238 return due date and actual filing date. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_A, and_assoc]

end rule_ETA_298_1_A

namespace rule_ETA_298_1_A01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_A01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Net tax assessed solely to account for s. 218.01 tax" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Net tax assessed solely to account for s. 218.01 tax is barred more than 7 years after the later of the s. 238 return due date and actual filing date. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_A01, and_assoc]

end rule_ETA_298_1_A01

namespace rule_ETA_298_1_A1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_A1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An amount payable under any of ss. 228(2.1)(b), 228(2.3)(d), 232.01(5)(c) or 232.02(4)(c)" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for An amount payable under any of ss. 228(2.1)(b), 228(2.3)(d), 232.01(5)(c) or 232.02(4)(c) is barred more than 4 years after the required payment date. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_A1, and_assoc]

end rule_ETA_298_1_A1

namespace rule_ETA_298_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Division II tax on a supply to which s. 221(2) or (2.1) applies" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Division II tax on a supply to which s. 221(2) or (2.1) applies is barred more than 4 years after the later of the reporting return due date and actual filing. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_B, and_assoc]

end rule_ETA_298_1_B

namespace rule_ETA_298_1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Other Division II tax" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Other Division II tax is barred more than 4 years after the date the tax became payable. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_C, and_assoc]

end rule_ETA_298_1_C

namespace rule_ETA_298_1_DI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_DI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Division IV tax under s. 218.01 or s. 218.1(1.2)" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Division IV tax under s. 218.01 or s. 218.1(1.2) is barred more than 7 years after the later of the reporting return due date and actual filing. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_DI, and_assoc]

end rule_ETA_298_1_DI

namespace rule_ETA_298_1_DII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_DII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Other Division IV tax" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Other Division IV tax is barred more than 4 years after the later of the reporting return due date and actual filing. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_DII, and_assoc]

end rule_ETA_298_1_DII

namespace rule_ETA_298_1_D1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_D1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Division IV.1 tax" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Division IV.1 tax is barred more than 4 years after the later of the return due and filing dates if reportable in a return, or the required date of payment to the Receiver General otherwise. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_D1, and_assoc]

end rule_ETA_298_1_D1

namespace rule_ETA_298_1_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A penalty other than under ss. 280.1, 285, 285.01, 285.02, 285.03 or 285.1" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for A penalty other than under ss. 280.1, 285, 285.01, 285.02, 285.03 or 285.1 is barred more than 4 years after the date liability for the penalty arose. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_E, and_assoc]

end rule_ETA_298_1_E

namespace rule_ETA_298_1_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Amounts under ss. 177(1.1), 266, 267.1, 270(4) or Subdivision B.1 of Division VII" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment under s. 296 for Amounts under ss. 177(1.1), 266, 267.1, 270(4) or Subdivision B.1 of Division VII is barred more than 4 years after the date liability arose. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_F, and_assoc]

end rule_ETA_298_1_F

namespace rule_ETA_298_1_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Assessment of a trustee’s Subdivision A Division VII liability" = true ∧
    x.performed "Subject to ss. 298(3) to (6.1), an assessment of a trustee in bankruptcy for Division VII Subdivision A liability is barred after the earlier of the 90-day date measured from filing the supporting return or the Minister receiving other evidence, and the expiration of the applicable paragraph (a) to (e) period. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_1_G, and_assoc]

end rule_ETA_298_1_G

namespace rule_ETA_298_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.defeats "subsections 298(3) to (6.1)" = false ∧
    x.candidate "Subject to ss. 298(3) to (6.1), an initial rebate assessment under s. 297(1) may be made at any time. Reassessments and additional assessments under s. 297, and s. 297(2.1) assessments of paid or applied rebates or related interest, are barred more than four years after the rebate application was filed in accordance with Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_2, and_assoc]

end rule_ETA_298_2

namespace rule_ETA_298_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The reassessment satisfies one of s. 298(3)(a), (b) or (c)" = true ∧
    x.defeats "298(2)" = false ∧
    x.candidate "The periods in subsections (1) and (2) do not apply to a reassessment implementing an objection or appeal decision, disposing of an appeal with the person’s written consent, or carrying out an alternative basis or argument under subsection (6.1). (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_3, and_assoc]

end rule_ETA_298_3

namespace rule_ETA_298_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Any condition in paragraphs (a), (b) or (c) applies to the matter" = true ∧
    x.invoked "The Minister may assess a matter at any time if the person made a misrepresentation attributable to neglect, carelessness or wilful default, committed fraud when making or filing a Part IX return or Division VI rebate application or supplying or failing to supply information under Part IX, or filed an effective waiver covering the matter. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_4, and_assoc]

end rule_ETA_298_4

namespace rule_ETA_298_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The existing payment for the matter has been attributed to the wrong reporting period" = true ∧
    x.invoked "When an assessment establishes an amount paid as or on account of tax or net tax for one period actually belonged to another period, the Minister may at any time assess that other period for the same matter. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_5, and_assoc]

end rule_ETA_298_5

namespace rule_ETA_298_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The tax reduction means the previously claimed credit or rebate should be reduced" = true ∧
    x.invoked "If an objection reassessment or appeal decision reduces tax payable and consequently reduces a claimed input tax credit or rebate, the Minister may assess or reassess the applicable period or rebate application solely to account for that reduction. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6, and_assoc]

end rule_ETA_298_6

namespace rule_ETA_298_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "An ordinary period expired and the conjunctive appeal exception does not apply" = true ∧
    x.invoked "After the ordinary period, the Minister may advance an alternative basis or argument for an assessment or some or all of its amount unless, on appeal, relevant evidence can no longer be adduced without leave and it is inappropriate to order its admission. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6_1, and_assoc]

end rule_ETA_298_6_1

namespace rule_ETA_298_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Reassessment gives effect to an argument under s. 298(6.1), subject to s. 298(6.3)" = true ∧
    x.performed "A reassessment giving effect to the Minister’s alternative basis or argument must not exceed the total amount of the particular assessment. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6_2, and_assoc]

end rule_ETA_298_6_2

namespace rule_ETA_298_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister has independent outside-period reassessment authority for the portion" = true ∧
    x.defeats "298(6.2)" = false ∧
    x.candidate "The subsection (6.2) cap excludes portions the Minister could independently reassess outside the ordinary period if Part IX were read without the alternative-argument rule. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_6_3, and_assoc]

end rule_ETA_298_6_3

namespace rule_ETA_298_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the assessed person" = true ∧
    x.premise "Within the ordinary s. 298(1) or (2) assessment period" = true ∧
    x.invoked "Within the ordinary period a person may waive the limitation by filing the prescribed form specifying the matter. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_7, and_assoc]

end rule_ETA_298_7

namespace rule_ETA_298_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person who filed the waiver" = true ∧
    x.premise "The person has filed a waiver under subsection (7)" = true ∧
    x.invoked "A person may revoke a filed waiver on six months’ notice to the Minister by filing prescribed notice. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_298_8, and_assoc]

end rule_ETA_298_8

namespace rule_ETA_299_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister is not bound by a return, application or information provided by or for a person and may assess whether or not any was provided." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_1, and_assoc]

end rule_ETA_299_1

namespace rule_ETA_299_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An incorrect, incomplete or absent assessment does not affect Part IX liability to pay or remit tax, penalties, interest or other amounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_2, and_assoc]

end rule_ETA_299_2

namespace rule_ETA_299_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An assessment is deemed valid and binding subject to reassessment or being vacated on objection or appeal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_3, and_assoc]

end rule_ETA_299_3

namespace rule_ETA_299_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An assessment concerns a body other than an individual or corporation and a representative liable for obligations of the body" = true ∧
    x.defeats "reassessment of the body and rights of the body to object or appeal" = false ∧
    x.candidate "An assessment of a body other than an individual or corporation is not invalid merely because its liable representatives did not receive notice. It binds each representative subject to reassessment of the body and the body’s objection and appeal rights. A same-matter assessment of the representative binds subject to their reassessment and their objection or appeal on the grounds of lack of representative liability, reassessment of the body on that matter, or vacation of the body’s assessment on that matter. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_3_1, and_assoc]

end rule_ETA_299_3_1

namespace rule_ETA_299_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An assessment is deemed valid and binding despite errors, defects or omissions in the assessment or related Part IX proceedings, subject to reassessment or vacation as a result of objection or appeal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_4, and_assoc]

end rule_ETA_299_4

namespace rule_ETA_299_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the appeal court" = true ∧
    x.premise "The reason asserted is only a failure in observing a directory provision" = true ∧
    x.performed "Do not allow an appeal solely for an irregularity, informality, omission or error in observing a directory provision of Part IX. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_299_5, and_assoc]

end rule_ETA_299_5

namespace rule_ETA_300_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_300_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "After assessing a person, send that person a notice of assessment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_300_1, and_assoc]

end rule_ETA_300_1

namespace rule_ETA_300_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_300_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "A notice can include assessments of any number or combination of periods, transactions, rebates or amounts payable or remittable under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_300_2, and_assoc]

end rule_ETA_300_2

namespace rule_ETA_300_1_COLLECTED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaAdminAssessments.rule_ETA_300_1_COLLECTED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Relevant information was supplied under the specified CRA contract, the amount has not yet been collected, and the question is for an agreement under s. 8.3" = true ∧
    x.candidate "For an agreement under s. 8.3 of the Federal-Provincial Fiscal Arrangements Act, and despite any other Part IX provision, an assessed amount is deemed not payable or remittable as a result of assessment until the Minister collects it where relevant information was provided to CRA under a contract in its tax non-compliance information program. (prose conditions marked debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaAdminAssessments.rule_ETA_300_1_COLLECTED, and_assoc]

end rule_ETA_300_1_COLLECTED

end CaLaw.Semantics.NextOtherEtaAdminAssessments
