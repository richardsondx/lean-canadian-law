import CaLaw.Rules.CppAdminReview
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCppAdminReview
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace r_CPP_113_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and ministers of the Crown from the included provinces" = true ∧
    x.performed "Once every three years after 1997, the Minister of Finance and ministers of the Crown from the included provinces shall review the financial state of the Canada Pension Plan and may make recommendations as to whether benefits, contribution rates, first additional contribution rates, or second additional contribution rates should be changed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_1, and_assoc]

end r_CPP_113_1_1

namespace r_CPP_113_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and ministers of the Crown from the included provinces" = true ∧
    x.premise "The Chief Actuary specifies adjustment factors in a report under subsection 115(1.11)" = true ∧
    x.performed "When the Chief Actuary specifies adjustment factors in a report under s. 115(1.11), the Minister of Finance and provincial ministers from the included provinces shall also review the adjustment factors fixed under s. 46(7) and may recommend changes." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_2, and_assoc]

end r_CPP_113_1_2

namespace r_CPP_113_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and ministers of the Crown from the included provinces" = true ∧
    x.performed "If possible, the triennial review must be completed in time for the Minister of Finance to make recommendations to the Governor in Council before the end of the second year of the three-year period." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_3, and_assoc]

end r_CPP_113_1_3

namespace r_CPP_113_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and ministers of the Crown from the included provinces" = true ∧
    x.performed "In conducting a s. 113.1 review and making recommendations, ministers shall consider: (a) the most recent Chief Actuary s. 115 report and changes from earlier reports; (b) recent estimates of Account balances, revenues, payments, asset-to-expenditure ratios, and demographic/economic changes; (c) the base CPP steady-state financing objective (lowest constant rate from 2003 maintaining generally constant asset-to-expenditure ratio); (d) the additional CPP full-funding objective (lowest constant rates from 2024); and (e) full funding of any new or increased benefits via permanent plus temporary rate increases." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_4, and_assoc]

end r_CPP_113_1_4

namespace r_CPP_113_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.invoked "On completion of a s. 113.1(1) review, the Minister of Finance may recommend regulations under s. 113.1(6) to amend Schedule 1 or 2; if the recommendation is that no changes be made, the Minister of Finance shall publish those recommendations in the Canada Gazette." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_5, and_assoc]

end r_CPP_113_1_5

namespace r_CPP_113_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "The Minister of Finance makes a recommendation under subsection 113.1(5)" = true ∧
    x.defeats "113.1(7)" = false ∧
    x.defeats "113.1(8)" = false ∧
    x.invoked "Subject to ss. 113.1(7) and (8), the Governor in Council may, on the Minister of Finance's recommendation under s. 113.1(5), by regulation amend Schedule 1 or 2 to change contribution rates, first additional contribution rates, or second additional contribution rates for any or all years following the review." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_6, and_assoc]

end r_CPP_113_1_6

namespace r_CPP_113_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.performed "Rate changes under s. 113.1(6) must satisfy: (a) identical rates for employees and employers; (b) self-employed rate equal to sum of employee and employer rates; (c) annual increase for employees and employers capped at 0.1 percentage points; and (d) annual increase for self-employed persons capped at 0.2 percentage points." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_7, and_assoc]

end r_CPP_113_1_7

namespace r_CPP_113_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "A review takes place in a three-year period under subsection 113.1(1)" = true ∧
    x.premise "The Governor in Council makes a regulation under subsection 113.1(6) before October 1 of the third year of that period" = true ∧
    x.candidate "Where a s. 113.1(1) review takes place and a s. 113.1(6) regulation is made before October 1 of the third year of the three-year period, the regulation shall, by order of the Governor in Council, come into force (or is deemed to have come into force) on January 1 of the year after that period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_8, and_assoc]

end r_CPP_113_1_8

namespace r_CPP_113_1_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.performed "An order under s. 113.1(8) may not be made unless the lieutenant governor in council of each of at least two-thirds of the included provinces, having in total at least two-thirds of the population of all included provinces, has signified consent before October 1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_8_1, and_assoc]

end r_CPP_113_1_8_1

namespace r_CPP_113_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Statutory Instruments Act ss. 3, 5 and 11" = false ∧
    x.candidate "A regulation made under s. 113.1(6) is exempt from sections 3, 5, and 11 of the Statutory Instruments Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_9, and_assoc]

end r_CPP_113_1_9

namespace r_CPP_113_1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "Forthwith on the coming into force of a regulation under s. 113.1(6), the Minister of Finance shall cause a copy to be published in the Canada Gazette." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_10, and_assoc]

end r_CPP_113_1_10

namespace r_CPP_113_1_11_05

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_05 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "At October 1 of the year before a three-year review period, the scheduled self-employed rate less the s. 115(1.1)(c)(ii) rate is less than the s. 115(1.1)(c)(i) rate" = true ∧
    x.defeats "113.1(11.12)" = false ∧
    x.defeats "113.1(11.13)" = false ∧
    x.candidate "Subject to ss. 113.1(11.12) and (11.13), if at October 1 before a three-year review period the scheduled self-employed rate minus the s. 115(1.1)(c)(ii) rate is less than the s. 115(1.1)(c)(i) rate: (a) base CPP benefit indexation ratios in ss. 45(2)(b), 56(2)(c), 58(1.1), and 59(c)(ii) are frozen at 1 during the three-year period; and (b) Schedule 1 is deemed amended on October 2 to set employee/employer rates under ss. 113.1(11.07)-(11.11) and self-employed rates at twice the employer rate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_05, and_assoc]

end r_CPP_113_1_11_05

namespace r_CPP_113_1_11_06

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_06 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines variables A, B, C, and D for ss. 113.1(11.07) to (11.11): A = 1/2 of s. 115(1.1)(c)(i) self-employed rate; B = employee/employer rate at October 1 of year 3 of last period where rates were set by Act or s. 113.1(6) regulation; C = 1/2 of s. 115(1.1)(c)(ii) self-employed rate; D = B - C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_06, and_assoc]

end r_CPP_113_1_11_06

namespace r_CPP_113_1_11_07

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_07 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Neither A nor D is greater than 4.95%" = true ∧
    x.premise "A is greater than D" = true ∧
    x.candidate "Insufficient-rate 1st case: if neither A nor D exceeds 4.95% and A > D, the employee/employer contribution rate for each year after October 1 is A + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_07, and_assoc]

end r_CPP_113_1_11_07

namespace r_CPP_113_1_11_08

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_08 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is greater than 4.95%" = true ∧
    x.premise "D is less than or equal to 4.95%" = true ∧
    x.premise "1/2(A - D) is less than or equal to 0.1%" = true ∧
    x.candidate "Insufficient-rate 2nd case: if A > 4.95%, D <= 4.95%, and 1/2(A - D) <= 0.1%, the employee/employer rate for each year after October 1 is 4.95% + 1/2(A - 4.95%) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_08, and_assoc]

end r_CPP_113_1_11_08

namespace r_CPP_113_1_11_09_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_09_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is greater than 4.95%" = true ∧
    x.premise "D is less than or equal to 4.95%" = true ∧
    x.premise "1/2(A - D) is greater than 0.1%" = true ∧
    x.premise "First year after the October 1 date" = true ∧
    x.candidate "Insufficient-rate 3rd case (year 1): if A > 4.95%, D <= 4.95%, and 1/2(A - D) > 0.1%, the employee/employer rate for the first year after October 1 is 4.95% + 1/6(A - 4.95%) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_09_A, and_assoc]

end r_CPP_113_1_11_09_A

namespace r_CPP_113_1_11_09_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_09_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is greater than 4.95%" = true ∧
    x.premise "D is less than or equal to 4.95%" = true ∧
    x.premise "1/2(A - D) is greater than 0.1%" = true ∧
    x.premise "Second year after the October 1 date" = true ∧
    x.candidate "Insufficient-rate 3rd case (year 2): if A > 4.95%, D <= 4.95%, and 1/2(A - D) > 0.1%, the employee/employer rate for the second year after October 1 is 4.95% + 1/3(A - 4.95%) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_09_B, and_assoc]

end r_CPP_113_1_11_09_B

namespace r_CPP_113_1_11_09_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_09_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is greater than 4.95%" = true ∧
    x.premise "D is less than or equal to 4.95%" = true ∧
    x.premise "1/2(A - D) is greater than 0.1%" = true ∧
    x.premise "Third or subsequent year after the October 1 date" = true ∧
    x.candidate "Insufficient-rate 3rd case (subsequent years): if A > 4.95%, D <= 4.95%, and 1/2(A - D) > 0.1%, the employee/employer rate for each subsequent year is 4.95% + 1/2(A - 4.95%) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_09_C, and_assoc]

end r_CPP_113_1_11_09_C

namespace r_CPP_113_1_11_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsections 113.1(11.07) to (11.09) do not apply" = true ∧
    x.premise "1/2(A - D) is less than or equal to 0.1%" = true ∧
    x.candidate "Insufficient-rate 4th case: if ss. 113.1(11.07)-(11.09) do not apply and 1/2(A - D) <= 0.1%, the employee/employer rate for each year after October 1 is D + 1/2(A - D) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_1, and_assoc]

end r_CPP_113_1_11_1

namespace r_CPP_113_1_11_11_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_11_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsections 113.1(11.07) to (11.1) do not apply" = true ∧
    x.premise "First year after the October 1 date" = true ∧
    x.candidate "Insufficient-rate 5th case (year 1): if ss. 113.1(11.07)-(11.1) do not apply, the employee/employer rate for the first year after October 1 is D + 1/6(A - D) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_11_A, and_assoc]

end r_CPP_113_1_11_11_A

namespace r_CPP_113_1_11_11_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_11_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsections 113.1(11.07) to (11.1) do not apply" = true ∧
    x.premise "Second year after the October 1 date" = true ∧
    x.candidate "Insufficient-rate 5th case (year 2): if ss. 113.1(11.07)-(11.1) do not apply, the employee/employer rate for the second year after October 1 is D + 1/3(A - D) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_11_B, and_assoc]

end r_CPP_113_1_11_11_B

namespace r_CPP_113_1_11_11_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_11_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsections 113.1(11.07) to (11.1) do not apply" = true ∧
    x.premise "Third or subsequent year after the October 1 date" = true ∧
    x.candidate "Insufficient-rate 5th case (subsequent years): if ss. 113.1(11.07)-(11.1) do not apply, the employee/employer rate for each subsequent year is D + 1/2(A - D) + C." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_11_C, and_assoc]

end r_CPP_113_1_11_11_C

namespace r_CPP_113_1_11_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 113.1(11.07) applies" = true ∧
    x.defeats "113.1(11.05)" = false ∧
    x.candidate "The benefit indexation freeze in s. 113.1(11.05)(a) does not apply if s. 113.1(11.07) applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_12, and_assoc]

end r_CPP_113_1_11_12

namespace r_CPP_113_1_11_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "113.1(11.05)" = false ∧
    x.candidate "Section 113.1(11.05) does not apply where (a) a recommendation to increase rates was implemented before October 1 by Act of Parliament or s. 113.1(6) regulation, or (b) a recommendation not to increase rates was published by the Minister of Finance in the Canada Gazette before October 1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_13, and_assoc]

end r_CPP_113_1_11_13

namespace r_CPP_113_1_11_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Any contribution rate determined under ss. 113.1(11.07) to (11.11) that is not a multiple of 0.005% is rounded to the nearest multiple of 0.005%." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_14, and_assoc]

end r_CPP_113_1_11_14

namespace r_CPP_113_1_11_141

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_141 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Any of the prescribed-range conditions in paragraphs 113.1(11.141)(a) to (d) is met at October 1 before a three-year review period" = true ∧
    x.defeats "113.1(11.143)" = false ∧
    x.candidate "Subject to s. 113.1(11.143), if at October 1 before a three-year review period any of the prescribed-range divergence conditions in paragraphs (a) to (d) is met for first or second additional contribution rates, Schedule 2 is deemed amended on October 2 in accordance with regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_141, and_assoc]

end r_CPP_113_1_11_141

namespace r_CPP_113_1_11_142

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_142 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Any of the conditions in paragraphs 113.1(11.141)(a) to (d) is met at October 1 before a three-year review period" = true ∧
    x.defeats "113.1(11.143)" = false ∧
    x.candidate "Subject to s. 113.1(11.143), if any of the conditions in ss. 113.1(11.141)(a) to (d) is met at October 1 before a three-year review period, the additional CPP portions of benefits for each year after October 1 shall be determined in accordance with regulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_142, and_assoc]

end r_CPP_113_1_11_142

namespace r_CPP_113_1_11_143

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_143 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "113.1(11.141)" = false ∧
    x.defeats "113.1(11.142)" = false ∧
    x.candidate "Subsections 113.1(11.141) and (11.142) do not apply if (a) a recommendation to change additional contribution rates was implemented before October 1 by Act or s. 113.1(6) regulation, or (b) a recommendation not to change them was published in the Canada Gazette before October 1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_143, and_assoc]

end r_CPP_113_1_11_143

namespace r_CPP_113_1_11_144

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_144 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "The Minister of Finance makes a recommendation" = true ∧
    x.invoked "On the Minister of Finance's recommendation, the Governor in Council may make regulations respecting (a) calculation of deemed rate changes under s. 113.1(11.141), (b) determination of ranges in ss. 113.1(11.141)(a)-(d), and (c) determination of benefit portions under s. 113.1(11.142)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_144, and_assoc]

end r_CPP_113_1_11_144

namespace r_CPP_113_1_11_145

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_145 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.performed "Regulations under s. 113.1(11.144) may only be made with the consent of at least two-thirds of the included provinces having at least two-thirds of the population of all included provinces." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_145, and_assoc]

end r_CPP_113_1_11_145

namespace r_CPP_113_1_11_146

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_146 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and ministers of the Crown from the included provinces" = true ∧
    x.performed "In the first s. 113.1(1) review after 2027 and every third review thereafter, the Minister of Finance and provincial ministers from the included provinces shall review regulations under s. 113.1(11.144) and ss. 115(1.1)(d)-(e) and may recommend amendments." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_146, and_assoc]

end r_CPP_113_1_11_146

namespace r_CPP_113_1_11_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.performed "The Minister of Finance shall publish in the Canada Gazette any amendment to Schedule 1 or 2 deemed to have been made under s. 113.1." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_11_15, and_assoc]

end r_CPP_113_1_11_15

namespace r_CPP_113_1_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, s. 114(2) (delayed coming into force of major amendments) does not apply to any amendment to Schedule 1 or 2 made under s. 113.1(6), (11.05) to (11.11), or (11.141)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_12, and_assoc]

end r_CPP_113_1_12

namespace r_CPP_113_1_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance" = true ∧
    x.invoked "On completion of a s. 113.1(2) adjustment-factor review, the Minister of Finance may recommend amending the s. 46(7) regulations; if no changes are recommended, the Minister of Finance shall publish those recommendations in the Canada Gazette." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_13, and_assoc]

end r_CPP_113_1_13

namespace r_CPP_113_1_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.premise "The Minister of Finance makes a recommendation under subsection 113.1(13)" = true ∧
    x.invoked "On the Minister of Finance's recommendation under s. 113.1(13), the Governor in Council may amend the s. 46(7) regulations to change adjustment factors or calculation methods." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_14, and_assoc]

end r_CPP_113_1_14

namespace r_CPP_113_1_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.performed "The s. 46(7) regulations may only be amended under s. 113.1(14) with the consent of at least two-thirds of the included provinces having at least two-thirds of the population of all included provinces." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_15, and_assoc]

end r_CPP_113_1_15

namespace r_CPP_113_1_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_113_1_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 113.1, 'included province' has the same meaning as in s. 114(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_113_1_16, and_assoc]

end r_CPP_113_1_16

namespace r_CPP_114_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_114_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines 'included province' in s. 114 as a province other than Yukon, the Northwest Territories, or Nunavut, excluding a province providing a comprehensive pension plan unless a s. 4(3) agreement is in force with that province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_114_1, and_assoc]

end r_CPP_114_1

namespace r_CPP_114_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_114_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Any Act of Parliament altering the general level of CPP benefits or any contribution rate is deemed to come into force only by Governor in Council order on a day no earlier than January 1 of the third year following the year notice of intention was laid before Parliament." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_114_2, and_assoc]

end r_CPP_114_2

namespace r_CPP_114_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_114_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "A s. 114(2) notice of intention must sufficiently indicate the nature of the provision, and on its being laid before Parliament, the Minister shall forthwith send a copy to the lieutenant governor in council of each included province." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_114_3, and_assoc]

end r_CPP_114_3

namespace r_CPP_114_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_114_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.candidate "Any Act of Parliament altering (a) general benefit levels, (b) classes of benefits, (c) contribution rates, (d) contribution/benefit formulae, (e) management/operation of either CPP Account, or (f) the CPPIB Act is deemed to come into force only by Governor in Council order, which may not be made and has no effect without consent of at least two-thirds of included provinces having at least two-thirds of their combined population." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_114_4, and_assoc]

end r_CPP_114_4

namespace r_CPP_114_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_114_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "114(2)" = false ∧
    x.defeats "114(4)" = false ∧
    x.candidate "Subsections 114(2) and (4) do not apply to changes under ss. 113.1(11.05)-(11.11), (11.141), or (11.142) to benefits or contribution rates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_114_4_1, and_assoc]

end r_CPP_114_4_1

namespace r_CPP_114_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_114_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 114, the population of a province in a relevant year is its population on June 1 of that year as estimated by the Chief Statistician of Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_114_5, and_assoc]

end r_CPP_114_5

namespace r_CPP_115_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary" = true ∧
    x.performed "During the first year of each three-year review period under s. 113.1(1), the Chief Actuary of OSFI shall prepare an actuarial examination report as at a date not earlier than December 31 of the preceding year, based on both CPP Accounts and Investment Board investments." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_1, and_assoc]

end r_CPP_115_1

namespace r_CPP_115_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary" = true ∧
    x.performed "In the s. 115(1) report, the Chief Actuary shall state: (a) 30-year annual estimated revenues, investment income, and payments for both base and additional CPP; (b) pay-as-you-go contribution percentages for every 5th year over at least 75 years; (c)-(e) self-employed base, first additional, and second additional contribution rates over at least 75 years; and (f) component rates and calculation methods." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_1_1, and_assoc]

end r_CPP_115_1_1

namespace r_CPP_115_1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary" = true ∧
    x.performed "In the first report after 2015 and every third report thereafter, the Chief Actuary shall specify s. 46(7) adjustment factors calculated by an appropriate methodology, and may also specify them in any other s. 115(1) report if considered necessary." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_1_11, and_assoc]

end r_CPP_115_1_11

namespace r_CPP_115_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary" = true ∧
    x.performed "For the rate calculations under ss. 115(1.1)(c) to (e), (a) employee and employer rates for a year must be identical, and (b) self-employed rates must equal the sum of employee and employer rates." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_1_2, and_assoc]

end r_CPP_115_1_2

namespace r_CPP_115_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Subsection 114(4) (two-thirds provincial consent) applies, with necessary modifications, to making or changing regulations prescribing the calculation manner for ss. 115(1.1)(c) to (e)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_1_3, and_assoc]

end r_CPP_115_1_3

namespace r_CPP_115_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary" = true ∧
    x.premise "The Minister of Finance requests the report" = true ∧
    x.premise "A Bill is introduced in the House of Commons to amend this Act in a manner that in the Chief Actuary's opinion would materially affect estimates in the most recent s. 115(1) report" = true ∧
    x.performed "On request of the Minister of Finance, whenever a Bill is introduced in the House of Commons to amend the Act in a manner the Chief Actuary considers would materially affect estimates in the most recent s. 115(1) report, the Chief Actuary shall prepare a s. 115(3) report." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_2, and_assoc]

end r_CPP_115_2

namespace r_CPP_115_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary" = true ∧
    x.performed "A s. 115(2) report on a Bill shall set out the extent to which enactment would materially affect estimates in the most recent s. 115(1) report, using the same actuarial assumptions/basis and, where more accurate for demographic/economic changes, additional assumptions/basis." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_3, and_assoc]

end r_CPP_115_3

namespace r_CPP_115_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_115_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Chief Actuary and the Minister of Finance" = true ∧
    x.performed "Forthwith on completion of a s. 115 report, the Chief Actuary shall transmit it to the Minister of Finance, who shall lay it before the House of Commons forthwith (or within the first 5 sitting days if Parliament is not sitting, or publish it forthwith in the Canada Gazette if Parliament is dissolved)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_115_8, and_assoc]

end r_CPP_115_8

namespace r_CPP_117_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_117_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and the Minister of Employment and Social Development" = true ∧
    x.performed "As soon as possible after each fiscal year-end, the Minister of Finance and the Minister of Employment and Social Development shall jointly prepare an annual report on the administration of the Act including (a) s. 112 financial statements and Auditor General report, (b) numbers of contributors and beneficiaries, and (c) any other information the Ministers and participating provincial Ministers consider appropriate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_117_1, and_assoc]

end r_CPP_117_1

namespace r_CPP_117_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_117_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and the Minister of Employment and Social Development" = true ∧
    x.performed "The Ministers shall cause the s. 117(1) annual report to be laid before each House of Parliament on any of the first 15 sitting days of that House after preparation." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_117_2, and_assoc]

end r_CPP_117_2

namespace r_CPP_117_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_117_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of Finance and the Minister of Employment and Social Development" = true ∧
    x.performed "As soon as possible after the s. 117(1) annual report is prepared, the Ministers shall send it to the appropriate provincial Minister of every province." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_117_3, and_assoc]

end r_CPP_117_3

namespace r_CPP_117_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_117_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines 'appropriate provincial Minister' in s. 117 as the province's minister of the Crown with primary responsibility for that province's finances." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_117_4, and_assoc]

end r_CPP_117_4

namespace r_CPP_118_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_118_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "An amount equal to (a) Crown employer contributions under s. 9(1) for non-excepted federal employment and (b) Crown amounts payable under s. 21(2) for failure to deduct/remit s. 8(1) employee contributions is to be charged to the Consolidated Revenue Fund and credited to the Canada Pension Plan Account." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_118_1, and_assoc]

end r_CPP_118_1

namespace r_CPP_118_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_118_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "An amount equal to (a) Crown employer contributions under ss. 9(1.1)-(1.2) for non-excepted federal employment and (b) Crown amounts payable under s. 21(2) for failure to deduct/remit ss. 8(1.1)-(1.2) employee contributions is to be charged to the Consolidated Revenue Fund and credited to the Additional Canada Pension Plan Account." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_118_1_1, and_assoc]

end r_CPP_118_1_1

namespace r_CPP_118_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CppAdminReview.r_CPP_118_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Government of Canada" = true ∧
    x.performed "An amount equal to (a) Crown employer contributions under a s. 4(3) provincial agreement and (b) Crown amounts payable for failure to deduct/remit employee contributions under that agreement shall be charged to the Consolidated Revenue Fund and paid to the appropriate provincial authority." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CppAdminReview.r_CPP_118_2, and_assoc]

end r_CPP_118_2

end CaLaw.Semantics.NextOtherCppAdminReview
