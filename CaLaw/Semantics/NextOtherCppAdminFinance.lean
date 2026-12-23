import CaLaw.Rules.CppAdminFinance
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppAdminFinance
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace r_CPP_108_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Establishes in the accounts of Canada an account to be known as the Canada Pension Plan Account." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_1, and_assoc]

end r_CPP_108_1

namespace r_CPP_108_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "Amounts to be paid into the Consolidated Revenue Fund and credited to the Canada Pension Plan Account: (a) base CPP contributions under ss. 8(1), 9(1), 10(1) or otherwise; (b) amounts required to be credited under a s. 39(1) or s. 80(1) agreement or a s. 89(1)(j) or s. 107(3) regulation; (d) money and disposition proceeds received under s. 107.1 for the base CPP; (e) resource-use charges for base CPP administration; (f) interest or administrative charges collected on money payable under the Act for the base CPP; and (g) amounts received under s. 56(1) of the Canada Pension Plan Investment Board Act. Paragraph (c) and subsection (2.1) are repealed and carry no rule." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_2, and_assoc]

end r_CPP_108_2

namespace r_CPP_108_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "Amounts to be paid out of the Consolidated Revenue Fund and charged to the Canada Pension Plan Account: (a) base CPP benefits or other amounts payable under the Act; (b) amounts required to be charged under a s. 39(1) or s. 80(1) agreement or a s. 89(1)(j) or s. 107(3) regulation; (b.1) amounts credited under s. 108(2)(e); (c) base CPP administration costs under Parliament's authority; (d) amounts required to be charged under s. 57 of the Canada Pension Plan Investment Board Act; and (e) base CPP costs of administering Part 5 of the Department of Employment and Social Development Act for CPP appeals." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_3, and_assoc]

end r_CPP_108_3

namespace r_CPP_108_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "Payment limitation for the base Canada Pension Plan: no payment shall be made out of the Consolidated Revenue Fund under s. 108 in excess of the total of (a) the credit balance of the Canada Pension Plan Account and (b) the fair market value of the Investment Board's assets less its liabilities in relation to the base Canada Pension Plan. Typed formula computes that statutory ceiling: accountBalance + (boardAssetsFmv - boardLiabilities)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_4, and_assoc]

end r_CPP_108_4

namespace r_CPP_108_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.premise "No agreement entered into under section 111.1 provides otherwise" = true ∧
    x.defeats "111.1(1)" = false ∧
    x.performed "Sweep of excess base CPP Account funds: any amounts standing to the credit of the Canada Pension Plan Account that exceed its immediate obligations shall be transferred to the Investment Board (paid out of the Consolidated Revenue Fund and charged to the Account), unless an agreement entered into under s. 111.1 provides otherwise. Typed formula computes the transferable excess: excess(accountBalance, immediateObligations). Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_1_1, and_assoc]

end r_CPP_108_1_1

namespace r_CPP_108_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister gives notice to the Investment Board" = true ∧
    x.premise "Demand is in accordance with any agreement entered into under section 111.1" = true ∧
    x.invoked "Call on Investment Board for base CPP: the Minister (s. 91: Minister of Employment and Social Development) may, by notice and in accordance with any agreement under s. 111.1, require the Investment Board to pay into the Consolidated Revenue Fund any amount necessary to offset amounts charged or required to be charged to the Canada Pension Plan Account under s. 108(3) and any interest charged under s. 110(1). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_1_2, and_assoc]

end r_CPP_108_1_2

namespace r_CPP_108_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "Interest credited to base CPP Account: the Minister of Finance shall credit interest to the Canada Pension Plan Account at market rates, as determined by that Minister, on any amount standing to the credit of that Account, paid out of the Consolidated Revenue Fund. No typed formula: the market rate is Minister-determined and varies over time (prose formula debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_1_3, and_assoc]

end r_CPP_108_1_3

namespace r_CPP_108_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Establishes in the accounts of Canada an account to be known as the Additional Canada Pension Plan Account." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_2_1, and_assoc]

end r_CPP_108_2_1

namespace r_CPP_108_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "Amounts to be paid into the Consolidated Revenue Fund and credited to the Additional Canada Pension Plan Account: (a) additional CPP contributions under ss. 8(1.1)-(1.2), 9(1.1)-(1.2), 10(1.1)-(1.2) or otherwise; (b) amounts required to be credited under a s. 39(1) or s. 80(1) agreement or a s. 89(1)(j) or s. 107(3) regulation; (c) money and disposition proceeds received under s. 107.1 for the additional CPP; (d) resource-use charges for additional CPP administration; (e) interest or administrative charges collected on money payable under the Act for the additional CPP; and (f) amounts received under s. 56(1.1) of the Canada Pension Plan Investment Board Act." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_2_2, and_assoc]

end r_CPP_108_2_2

namespace r_CPP_108_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "Amounts to be paid out of the Consolidated Revenue Fund and charged to the Additional Canada Pension Plan Account: (a) additional CPP benefits or other amounts payable under the Act; (b) amounts required to be charged under a s. 39(1) or s. 80(1) agreement or a s. 89(1)(j) or s. 107(3) regulation; (c) amounts credited under s. 108.2(2)(d); (d) additional CPP administration costs under Parliament's authority; (e) amounts required to be charged under s. 57.1 of the Canada Pension Plan Investment Board Act; and (f) additional CPP costs of administering Part 5 of the Department of Employment and Social Development Act for CPP appeals." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_2_3, and_assoc]

end r_CPP_108_2_3

namespace r_CPP_108_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "Payment limitation for the additional Canada Pension Plan: no payment is to be made out of the Consolidated Revenue Fund under s. 108.2 in excess of the total of (a) the credit balance of the Additional Canada Pension Plan Account and (b) the fair market value of the Investment Board's assets less its liabilities in relation to the additional Canada Pension Plan. Typed formula computes that statutory ceiling: additionalAccountBalance + (additionalBoardAssetsFmv - additionalBoardLiabilities)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_2_4, and_assoc]

end r_CPP_108_2_4

namespace r_CPP_108_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.premise "No agreement entered into under section 111.1 provides otherwise" = true ∧
    x.defeats "111.1(1)" = false ∧
    x.performed "Sweep of excess Additional CPP Account funds: any amounts standing to the credit of the Additional Canada Pension Plan Account that exceed its immediate obligations are to be transferred to the Investment Board (paid out of the Consolidated Revenue Fund and charged to the Account), unless an agreement entered into under s. 111.1 provides otherwise. Typed formula computes the transferable excess: excess(additionalAccountBalance, additionalImmediateObligations). Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_3_1, and_assoc]

end r_CPP_108_3_1

namespace r_CPP_108_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister gives notice to the Investment Board" = true ∧
    x.premise "Demand is in accordance with any agreement entered into under section 111.1" = true ∧
    x.invoked "Call on Investment Board for additional CPP: the Minister (s. 91: Minister of Employment and Social Development) may, by notice and in accordance with any agreement under s. 111.1, require the Investment Board to pay into the Consolidated Revenue Fund any amount necessary to offset amounts charged or required to be charged to the Additional Canada Pension Plan Account under s. 108.2(3) and any interest charged under s. 110(2). Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_3_2, and_assoc]

end r_CPP_108_3_2

namespace r_CPP_108_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_108_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "Interest credited to Additional CPP Account: the Minister of Finance shall credit interest to the Additional Canada Pension Plan Account at market rates, as determined by that Minister, on any amount standing to the credit of that Account, paid out of the Consolidated Revenue Fund. No typed formula: the market rate is Minister-determined and varies over time (prose formula debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_108_3_3, and_assoc]

end r_CPP_108_3_3

namespace r_CPP_110_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_110_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "An amount paid out of the Consolidated Revenue Fund under subsection 108(3) exceeds the balance to the credit of the Canada Pension Plan Account" = true ∧
    x.performed "Overdraft interest on base CPP Account: the Minister of Finance shall charge interest to the Canada Pension Plan Account at market rates determined by that Minister on any amount paid out of the Consolidated Revenue Fund under s. 108(3) exceeding the Account's credit balance, from the day of payment under s. 108(3) to the day the Investment Board pays that amount into the Consolidated Revenue Fund under s. 56(1) of the Canada Pension Plan Investment Board Act. No typed formula: market rate and accrual period are external variables (prose formula debt). Section 109 is repealed and carries no rule." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_110_1, and_assoc]

end r_CPP_110_1

namespace r_CPP_110_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_110_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "An amount paid out of the Consolidated Revenue Fund under subsection 108.2(3) exceeds the balance to the credit of the Additional Canada Pension Plan Account" = true ∧
    x.performed "Overdraft interest on Additional CPP Account: the Minister of Finance shall charge interest to the Additional Canada Pension Plan Account at market rates determined by that Minister on any amount paid out of the Consolidated Revenue Fund under s. 108.2(3) exceeding the Account's credit balance, from the day of payment under s. 108.2(3) to the day the Investment Board pays that amount into the Consolidated Revenue Fund under s. 56(1.1) of the Canada Pension Plan Investment Board Act. No typed formula: market rate and accrual period are external variables (prose formula debt)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_110_2, and_assoc]

end r_CPP_110_2

namespace r_CPP_111_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_111_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "Terms and conditions of the agreement are satisfactory to the Minister" = true ∧
    x.invoked "Administration agreement for ss. 107.1 to 110: the Minister of Finance may, on terms and conditions satisfactory to the Minister (s. 91: Minister of Employment and Social Development), enter into an agreement with the Investment Board respecting the administration of any matter referred to in ss. 107.1 to 110, including payments out of the Consolidated Revenue Fund to the Investment Board and payments by the Investment Board into the Consolidated Revenue Fund. Section 111 is repealed and carries no rule. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_111_1_1, and_assoc]

end r_CPP_111_1_1

namespace r_CPP_111_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_111_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.invoked "Administration agreement for s. 113: the Minister of Finance may enter into an agreement with the Investment Board respecting the administration of any matter referred to in s. 113." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_111_1_2, and_assoc]

end r_CPP_111_1_2

namespace r_CPP_112_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_112_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Annual financial statements: the Minister shall, as soon as possible after the end of each fiscal year, prepare one set of annual financial statements for the Canada Pension Plan setting out: (a) combined credits/charges for both Accounts and the Investment Board during the year; (b) base CPP credits/charges schedule; (c) additional CPP credits/charges schedule; (d) combined year-end accounts statement; (e) base CPP year-end schedule; (f) additional CPP year-end schedule; and (g) any other accounts and information the Minister considers appropriate to present fairly the CPP's financial transactions and financial position." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_112_1, and_assoc]

end r_CPP_112_1

namespace r_CPP_112_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_112_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "Reliance on Investment Board statements: in preparing the annual financial statements under s. 112(1), the Minister may rely on the annual financial statements prepared under s. 39(4) of the Canada Pension Plan Investment Board Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_112_2, and_assoc]

end r_CPP_112_2

namespace r_CPP_112_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_112_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Auditor General of Canada" = true ∧
    x.performed "Annual audit: the annual financial statements of the Canada Pension Plan shall be audited annually by the Auditor General of Canada, and a report of the audit shall be made to the Minister." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_112_3, and_assoc]

end r_CPP_112_3

namespace r_CPP_112_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_112_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Investment Board and its auditor" = true ∧
    x.premise "In the opinion of the Auditor General of Canada, the records, accounts, statements or other information are necessary to audit the annual financial statements of the Canada Pension Plan" = true ∧
    x.performed "Duty to provide audit information: the Investment Board and its auditor shall provide the Auditor General of Canada with any records, accounts, statements or other information that in the opinion of the Auditor General of Canada are necessary to audit the annual financial statements of the Canada Pension Plan." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_112_4, and_assoc]

end r_CPP_112_4

namespace r_CPP_113_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_113_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "A regulation has been made under subsection 3(2) prescribing a province as a province described in paragraph (b) of the definition of province providing a comprehensive pension plan in subsection 3(1)" = true ∧
    x.premise "For paragraph 113(1)(a), provision has been made by provincial law for the assumption of the accrued or accruing obligations and liabilities under the provincial pension plan" = true ∧
    x.performed "Effect of a s. 3(2) opting-out regulation: where a regulation under s. 3(2) prescribes a province under paragraph (b) of the s. 3(1) definition of 'province providing a comprehensive pension plan', (a) accrued and accruing CPP benefit obligations assumed by the provincial plan cease from the regulation's effective day, and (b) the Minister of Finance shall pay the s. 113(2) amount to the provincial government by transferring first designated securities of that province, second designated securities of Canada (under s. 2 of the CPPIB Act), and paying any remaining balance in prescribed manner. Prose conditions marked debt (Design Plan v2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_113_1, and_assoc]

end r_CPP_113_1

namespace r_CPP_113_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_113_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.premise "Minister of Finance gives notice to the Investment Board" = true ∧
    x.premise "Demand is in accordance with any agreement entered into under section 111.1" = true ∧
    x.invoked "Transfer by Investment Board for provincial opt-out: the Minister of Finance may, by notice and in accordance with any agreement under s. 111.1, require the Investment Board to pay any amount and transfer any provincial or Canada securities referred to in s. 113(1)(b) that are necessary for s. 113(1). Subsection 113(1.2) is repealed and carries no rule. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_113_1_1, and_assoc]

end r_CPP_113_1_1

namespace r_CPP_113_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_113_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.candidate "Calculation of amount payable to an opting-out province: for s. 113(1), the Minister of Finance calculates the amount by adding (a) total contributions credited to both Accounts to the regulation's effective day for employment in or self-employed residents of that province and (b) the derived share of the Investment Board's net investment return and Account interest, and subtracting (c) benefits paid that would not have been payable had the province been a para. (a) province and (d) the proportional share of CPP administration costs (contributions ratio times total costs; variable-divisor ratio kept as input variable proportionalAdminCosts because Expr has no variable division). Typed formula: (provinceContributions + derivedNetReturnAndInterest) - (avoidedBenefits + proportionalAdminCosts)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_113_2, and_assoc]

end r_CPP_113_2

namespace r_CPP_113_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminFinance.r_CPP_113_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Written notice has been given to the Minister by the government of the province as described in the subsection 3(1) definition" = true ∧
    x.premise "Governor in Council approves entering into the agreement" = true ∧
    x.invoked "Agreement for assumption of obligations and liabilities: where a province gives written notice to the Minister under the s. 3(1) definition of 'province providing a comprehensive pension plan', the Minister, with Governor in Council approval, may enter into an agreement on behalf of the Government of Canada with that province (a) to furnish under prescribed conditions information obtained under the Act including Record of Earnings amounts for provincial contributors, and (b) generally to make arrangements necessary for the provincial plan to assume the accrued and accruing obligations and liabilities. Prose conditions marked debt (Design Plan v2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminFinance.r_CPP_113_3, and_assoc]

end r_CPP_113_3

end CaLaw.Semantics.NextOtherCppAdminFinance
