import CaLaw.Rules.RegisteredPlans
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherRegisteredPlans
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_146_1_ANN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_ANN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a) runs until a spouse or common-law partner becomes entitled, after maturity of the plan and as a consequence of the individual's death, to receive benefits under the plan" = true ∧
    x.premise "Paragraph (b) applies thereafter, to the spouse or common-law partner referred to in paragraph (a)" = true ∧
    x.candidate "In s. 146, annuitant means (a) until the individual's spouse or common-law partner becomes entitled, after maturity of the plan and as a consequence of the individual's death, to receive benefits under the plan, the individual for whom a retirement income is to be provided under a retirement savings plan, and (b) after that, the spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_ANN, and_assoc]

end rule_ITA_146_1_ANN

namespace rule_ITA_146_1_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Excluded (a): the portion received by a person other than the annuitant that can reasonably be regarded as part of the amount included in an annuitant's income by virtue of subsections 146(8.8) and 146(8.9)" = true ∧
    x.premise "Excluded (b): an amount received by the person with whom the annuitant has the contract or arrangement described in the definition retirement savings plan, as a premium under the plan" = true ∧
    x.premise "Excluded (b.1): an amount in respect of which the annuitant pays a tax under Part XI.01, unless the tax is waived, cancelled or refunded" = true ∧
    x.premise "Excluded (c): an amount, or part of it, received in respect of the income of the trust under the plan for a taxation year for which the trust was not exempt from tax by virtue of paragraph 146(4)(c)" = true ∧
    x.premise "Excluded (c.1): a tax-paid amount described in paragraph (b) of the definition tax-paid amount that relates to interest or another amount included in computing income otherwise than because of s. 146" = true ∧
    x.premise "Included without restricting the generality: an amount paid to an annuitant under the plan (d) in accordance with the terms of the plan, (e) resulting from an amendment to or modification of the plan, or (f) resulting from the termination of the plan" = true ∧
    x.candidate "In s. 146, benefit includes any amount received out of or under a retirement savings plan, other than five listed amounts: the part received by a person other than the annuitant that is part of an annuitant's income under subsections 146(8.8) and 146(8.9); a premium received by the person with whom the annuitant has the plan contract or arrangement; an amount on which the annuitant pays Part XI.01 tax, unless the tax is waived, cancelled or refunded; trust income received for a year in which the trust was not exempt because of paragraph 146(4)(c); and a tax-paid amount described in paragraph (b) of the definition tax-paid amount that relates to interest or another amount included in income otherwise than because of s. 146. Without limiting that, it includes an amount paid to an annuitant under the plan in accordance with its terms, resulting from an amendment or modification, or resulting from termination." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_BEN, and_assoc]

end rule_ITA_146_1_BEN

namespace rule_ITA_146_1_EI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_EI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Inclusion (a): the taxpayer's income (other than an amount described in paragraph 12(1)(z)) for a period in the year throughout which the taxpayer was resident in Canada from an office or employment (determined without reference to paragraphs 8(1)(c), 8(1)(m) and 8(1)(m.2)), a business carried on by the taxpayer either alone or as a partner actively engaged in the business, or property (rental of real or immovable property, or royalties for a work or invention of which the taxpayer was the author or inventor)" = true ∧
    x.premise "Inclusion (b): an amount included under paragraph 56(1)(b), (c.2), (g) or (o) or subparagraph 56(1)(r)(v) for a period in the year throughout which the taxpayer was resident in Canada" = true ∧
    x.premise "Inclusion (b.01): an amount included under paragraph 56(1)(n) for a resident period, in connection with a program that consists primarily of research and does not lead to a diploma or a bachelor, masters, doctoral or equivalent degree" = true ∧
    x.premise "Inclusion (b.1): an amount received in the year, while resident in Canada, as a disability pension under the Canada Pension Plan or a provincial pension plan" = true ∧
    x.premise "Inclusion (b.2): the taxpayer's qualifying performance income that is deemed by paragraph 143.1(1.2)(c) to be income of an amateur athlete trust for the year" = true ∧
    x.premise "Inclusion (c): the taxpayer's income (other than an amount described in paragraph 12(1)(z)) for a period in the year throughout which the taxpayer was not resident in Canada from the duties of an office or employment performed by the taxpayer in Canada (determined without reference to paragraphs 8(1)(c), 8(1)(m) and 8(1)(m.2)), or a business carried on by the taxpayer in Canada, either alone or as a partner actively engaged in the business, except to the extent exempt under a tax convention or agreement" = true ∧
    x.premise "Inclusion (d): for a taxpayer described in subsection 115(2), the total that would be determined under paragraph 115(2)(e) if that paragraph were read without reference to subparagraph 115(2)(e)(iv) and subparagraph 115(2)(e)(ii) were read without reference to paragraph 56(1)(n), except any part already counted under (c) or exempt under a tax convention or agreement" = true ∧
    x.premise "Reduction (e): the taxpayer's loss for a resident period from a business carried on alone or as an actively engaged partner, or from the rental of real or immovable property" = true ∧
    x.premise "Reduction (f): an amount deductible under paragraph 60(b), or deducted under paragraph 60(c.2), in computing the taxpayer's income for the year" = true ∧
    x.premise "Reduction (g): the taxpayer's loss for a non-resident period from a business carried on in Canada, alone or as an actively engaged partner" = true ∧
    x.premise "Income or loss of a taxpayer for any period in a taxation year is computed as though that period were the whole taxation year" = true ∧
    x.defeats "income exempt from Canadian income tax by a tax convention or agreement with another country" = false ∧
    x.candidate "In s. 146, earned income of a taxpayer for a taxation year is the amount, if any, by which the total of the listed inclusions exceeds the total of the listed reductions. Inclusions: employment, business and rental or royalty income while resident in Canada; amounts under paragraphs 56(1)(b), (c.2), (g) or (o) or subparagraph 56(1)(r)(v) and, for research programs, paragraph 56(1)(n); disability pension amounts under the Canada Pension Plan or a provincial pension plan; qualifying performance income of an amateur athlete trust; Canadian employment and business income while not resident (except income exempt under a tax convention); and, for a taxpayer described in subsection 115(2), the paragraph 115(2)(e) total as modified (except parts already counted under the non-resident inclusion or exempt under a tax convention). Reductions: business and rental losses while resident, amounts deductible under paragraph 60(b) or deducted under paragraph 60(c.2), and business losses in Canada while non-resident. Paragraph (h) is repealed. Income or loss for part of a year is computed as though that period were the whole taxation year. The inclusion and reduction lists are summarised here; the formula carries the two totals as variables." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_EI, and_assoc]

end rule_ITA_146_1_EI

namespace rule_ITA_146_1_ISS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_ISS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 146, issuer means the person referred to in the definition retirement savings plan with whom an annuitant has a contract or arrangement that is a retirement savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_ISS, and_assoc]

end rule_ITA_146_1_ISS

namespace rule_ITA_146_1_MAT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_MAT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 146, maturity means the date fixed under a retirement savings plan for the start of any retirement income that the plan provides for." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_MAT, and_assoc]

end rule_ITA_146_1_MAT

namespace rule_ITA_146_1_NPSPA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_NPSPA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount may be positive or negative" = true ∧
    x.premise "P is the total of all amounts each of which is the taxpayer's past service pension adjustment for the year in respect of an employer" = true ∧
    x.premise "Q is the total of all amounts each of which is the amount of a contribution made under subsection 147.1(20), or deemed by prescribed rules to have been made, in respect of the taxpayer for the immediately preceding year" = true ∧
    x.premise "G is the amount of the taxpayer's PSPA withdrawals for the year, determined as of the end of the year in accordance with prescribed rules" = true ∧
    x.candidate "In s. 146, net past service pension adjustment of a taxpayer for a taxation year is the positive or negative amount P + Q - G, where P is the total of the taxpayer's past service pension adjustments for the year in respect of an employer, Q is the total of contributions under subsection 147.1(20), or deemed by prescribed rules to have been made, in respect of the taxpayer for the preceding year, and G is the taxpayer's PSPA withdrawals for the year determined as of year end under prescribed rules. Each letter is carried as a variable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_NPSPA, and_assoc]

end rule_ITA_146_1_NPSPA

namespace rule_ITA_146_1_NQI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_NQI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 146, non-qualified investment has the same meaning as in subsection 207.01(1). The definition is by cross-reference." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_NQI, and_assoc]

end rule_ITA_146_1_NQI

namespace rule_ITA_146_1_PREM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_PREM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the amount is paid or payable as consideration for any contract referred to in paragraph (a) of the definition retirement savings plan to pay a retirement income, or (b) as a contribution or deposit referred to in paragraph (b) of that definition for the purpose stated in that paragraph" = true ∧
    x.premise "Does not include a repayment to which paragraph (b) or (d) of the definition excluded withdrawal in subsection 146.01(1), or paragraph (b) of the definition excluded withdrawal in subsection 146.02(1), applies, or an amount designated under subsection 146.01(3) or 146.02(3)" = true ∧
    x.defeats "paragraph (b) of the definition benefit in subsection 146(1), paragraph 146(2)(b.3), subsection 146(22) and the definition excluded premium in subsection 146.02(1)" = false ∧
    x.candidate "In s. 146, premium means any periodic or other amount paid or payable under a retirement savings plan, (a) as consideration for a contract referred to in paragraph (a) of the definition retirement savings plan to pay a retirement income, or (b) as a contribution or deposit referred to in paragraph (b) of that definition. Except for the purposes of paragraph (b) of the definition benefit, paragraph (2)(b.3), subsection (22) and the definition excluded premium in subsection 146.02(1), it does not include a repayment to which paragraph (b) or (d) of the definition excluded withdrawal in subsection 146.01(1), or paragraph (b) of the definition excluded withdrawal in subsection 146.02(1), applies, or an amount designated under subsection 146.01(3) or 146.02(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_PREM, and_assoc]

end rule_ITA_146_1_PREM

namespace rule_ITA_146_1_QI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_QI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) an investment that would be described by any of paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204 if the reference to a trust governed by a deferred profit sharing plan or revoked plan were read as a reference to a trust governed by a registered retirement savings plan and if that definition were read without reference to the words about excluded property in relation to the trust" = true ∧
    x.premise "(c) an annuity described in the definition retirement income in respect of the annuitant under the plan, if purchased from a licensed annuities provider" = true ∧
    x.premise "(c.1) a contract for an annuity issued by a licensed annuities provider where the trust is the only person who is or may become entitled to annuity payments under the contract, disregarding later transfer, and the holder has a right to surrender the contract at any time for an amount that would, ignoring reasonable sales and administration charges, approximate the value of funds that could otherwise fund future periodic payments" = true ∧
    x.premise "(c.2) a contract for an annuity issued by a licensed annuities provider where (i) annual or more frequent periodic payments are or may be made to the holder, (ii) the trust is the only person entitled to annuity payments, (iii) neither the time nor the amount of any payment may vary because of the length of any life other than that of the RRSP annuitant, (iv) the start date is not later than the end of the year in which the RRSP annuitant attains 72 years of age, (v) either (A) payments are for the RRSP annuitant's life with either no guaranteed period or a guaranteed period that begins at the start date and does not exceed a term equal to 90 years minus the lesser of (I) the age in whole years at the start date of the RRSP annuitant (determined on the assumption that the RRSP annuitant is alive at the start date) and (II) the age in whole years at the start date of a spouse or common-law partner of the RRSP annuitant (determined on the assumption that a spouse or common-law partner of the RRSP annuitant at the time the contract was acquired is a spouse or common-law partner of the RRSP annuitant at the start date), or (B) payments are for a term equal to 90 years minus the age in whole years described in (I) or the age in whole years described in (II), and (vi) payments are equal or unequal only because of adjustments in accordance with subparagraphs 146(3)(b)(iii) to 146(3)(b)(v) or a uniform reduction on partial surrender" = true ∧
    x.premise "(d) such other investments as may be prescribed by regulations of the Governor in Council made on the recommendation of the Minister of Finance" = true ∧
    x.candidate "In s. 146, qualified investment for a trust governed by a registered retirement savings plan means (a) an investment that would be described by paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204, read as if it spoke of a trust governed by a registered retirement savings plan and without the words about excluded property, (c) an annuity described in the definition retirement income purchased from a licensed annuities provider, (c.1) and (c.2) two kinds of annuity contract issued by a licensed annuities provider, on the conditions listed, and (d) other investments prescribed by regulation. Paragraph (b) is repealed. The conditions of paragraphs (c.1) and (c.2) are carried in the conditions list." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_QI, and_assoc]

end rule_ITA_146_1_QI

namespace rule_ITA_146_1_RDL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RDL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is the taxpayer's unused RRSP deduction room at the end of the preceding taxation year" = true ∧
    x.premise "B is the amount, if any, by which (a) the lesser of the RRSP dollar limit for the year and 18% of the taxpayer's earned income for the preceding taxation year exceeds the total of all amounts each of which is (b) the taxpayer's pension adjustment for the preceding taxation year in respect of an employer, or (c) a prescribed amount in respect of the taxpayer for the year" = true ∧
    x.premise "C is the taxpayer's net past service pension adjustment for the year" = true ∧
    x.premise "R is the taxpayer's total pension adjustment reversal for the year" = true ∧
    x.candidate "In s. 146, RRSP deduction limit of a taxpayer for a taxation year is A + B + R - C, where A is the taxpayer's unused RRSP deduction room at the end of the preceding year, B is the amount, if any, by which the lesser of the RRSP dollar limit for the year and 18% of the taxpayer's earned income for the preceding year exceeds the total of the taxpayer's pension adjustment for the preceding year in respect of an employer and a prescribed amount for the year, C is the taxpayer's net past service pension adjustment for the year, and R is the taxpayer's total pension adjustment reversal for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RDL, and_assoc]

end rule_ITA_146_1_RDL

namespace rule_ITA_146_1_RDOL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RDOL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) for years other than 1996 and 2003, the money purchase limit for the preceding year" = true ∧
    x.premise "(b) for 1996, $13,500" = true ∧
    x.premise "(c) for 2003, $14,500" = true ∧
    x.candidate "In s. 146, RRSP dollar limit for a calendar year is (a) for years other than 1996 and 2003, the money purchase limit for the preceding year, (b) for 1996, $13,500, and (c) for 2003, $14,500. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RDOL, and_assoc]

end rule_ITA_146_1_RDOL

namespace rule_ITA_146_1_ROP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_ROP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is paid out of or under a registered retirement savings plan, other than a tax-paid amount in respect of the plan" = true ∧
    x.premise "The amount is paid as a consequence of the death of the annuitant under the plan" = true ∧
    x.premise "(a) paid to an individual who was, immediately before the death, a spouse or common-law partner of the annuitant, where the annuitant died before the maturity of the plan" = true ∧
    x.premise "(b) paid to a child or grandchild of the annuitant who was, immediately before the death, financially dependent on the annuitant for support" = true ∧
    x.candidate "In s. 146, refund of premiums means an amount paid out of or under a registered retirement savings plan (other than a tax-paid amount) as a consequence of the annuitant's death, (a) to an individual who was immediately before the death a spouse or common-law partner of the annuitant, where the annuitant died before maturity of the plan, or (b) to a child or grandchild who was immediately before the death financially dependent on the annuitant for support." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_ROP, and_assoc]

end rule_ITA_146_1_ROP

namespace rule_ITA_146_1_RRSP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RRSP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister has accepted the retirement savings plan for registration for the purposes of the Act as complying with the requirements of s. 146" = true ∧
    x.candidate "In s. 146, registered retirement savings plan means a retirement savings plan accepted by the Minister for registration for the purposes of the Act as complying with the requirements of s. 146." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RRSP, and_assoc]

end rule_ITA_146_1_RRSP

namespace rule_ITA_146_1_RI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) an annuity commencing at maturity, with or without a guaranteed term commencing at maturity, not exceeding the term referred to in paragraph (b) or, for a plan entered into before March 14, 1957, not exceeding 20 years, payable to (i) the annuitant for the annuitant's life, or (ii) the annuitant for the lives, jointly, of the annuitant and the annuitant's spouse and to the survivor for the survivor's life" = true ∧
    x.premise "(b) an annuity commencing at maturity, payable to the annuitant, or to the annuitant for the annuitant's life and to the spouse after the annuitant's death, for a term of years equal to 90 minus either (i) the age in whole years of the annuitant at maturity, or (ii) where the spouse is younger than the annuitant and the annuitant so elects, the age in whole years of the spouse at maturity" = true ∧
    x.premise "The annuity in paragraph (b) is issued by a person described in the definition retirement savings plan with whom an individual may have a contract or arrangement that is a retirement savings plan" = true ∧
    x.premise "Or any combination of (a) and (b)" = true ∧
    x.candidate "In s. 146, retirement income means (a) an annuity commencing at maturity, with or without a guaranteed term commencing at maturity, not exceeding the term in paragraph (b) (or 20 years for a plan entered into before March 14, 1957), payable to the annuitant for life or to the annuitant and spouse jointly and then the survivor for life, or (b) an annuity commencing at maturity, payable to the annuitant (or to the annuitant for life and then the spouse) for a term of years equal to 90 minus the annuitant's age in whole years at maturity, or the spouse's age if the spouse is younger and the annuitant so elects, issued by a person described in the definition retirement savings plan, or any combination of these. Bilingual divergence (R. v. Daoust escalation): EN names only \"spouse\", whereas official FR I-3.3.xml (\"revenu de retraite\") includes common-law partners (\"époux ou conjoint de fait\") in both paras. (a)(ii) and (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RI, and_assoc]

end rule_ITA_146_1_RI

namespace rule_ITA_146_1_RSP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RSP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) a contract between an individual and a person licensed or otherwise authorized under the laws of Canada or a province to carry on in Canada an annuities business, under which, in consideration of payment by the individual or the individual's spouse or common-law partner of any periodic or other amount, a retirement income commencing at maturity is to be provided for the individual" = true ∧
    x.premise "(b) an arrangement under which payment is made by an individual or the individual's spouse or common-law partner (i) in trust to a corporation licensed or otherwise authorized under the laws of Canada or a province to carry on in Canada the business of offering to the public its services as trustee, (ii) to a corporation approved by the Governor in Council for the purposes of s. 146 that is licensed or otherwise authorized to issue investment contracts providing for the payment of a fixed or determinable amount at maturity, or (iii) as a deposit with a branch or office, in Canada, of a person who is, or is eligible to become, a member of the Canadian Payments Association, or a credit union that is a shareholder or member of a central for the purposes of the Canadian Payments Act (a depositary)" = true ∧
    x.premise "The amount is to be used, invested or otherwise applied by that corporation or depositary for the purpose of providing for the individual, commencing at maturity, a retirement income" = true ∧
    x.candidate "In s. 146, retirement savings plan means (a) a contract between an individual and a person licensed to carry on an annuities business in Canada, under which, in consideration of payment by the individual or the individual's spouse or common-law partner, a retirement income commencing at maturity is to be provided for the individual, or (b) an arrangement under which the individual or the individual's spouse or common-law partner pays an amount (i) in trust to a licensed trust corporation, (ii) to a corporation approved by the Governor in Council to issue investment contracts, or (iii) as a deposit with a branch or office in Canada of a member of the Canadian Payments Association or a credit union that is a shareholder or member of a central (a depositary), to be used or invested by that corporation or depositary to provide a retirement income commencing at maturity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_RSP, and_assoc]

end rule_ITA_146_1_RSP

namespace rule_ITA_146_1_SCP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_SCP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a)(i) a registered retirement savings plan to which the taxpayer has, at a time when the taxpayer's spouse or common-law partner was the annuitant under the plan, paid a premium" = true ∧
    x.premise "(a)(ii) a registered retirement savings plan that has received a payment out of or a transfer from a registered retirement savings plan or a registered retirement income fund that was a spousal or common-law partner plan in relation to the taxpayer" = true ∧
    x.premise "(b) a registered retirement income fund that has received a payment out of or a transfer from a spousal or common-law partner plan in relation to the taxpayer" = true ∧
    x.candidate "In s. 146, spousal or common-law partner plan, in relation to a taxpayer, means (a) a registered retirement savings plan (i) to which the taxpayer has paid a premium at a time when the taxpayer's spouse or common-law partner was the annuitant, or (ii) that has received a payment or transfer from a registered retirement savings plan or registered retirement income fund that was a spousal or common-law partner plan in relation to the taxpayer, or (b) a registered retirement income fund that has received a payment or transfer from a spousal or common-law partner plan in relation to the taxpayer. The separate definition spousal plan is repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_SCP, and_assoc]

end rule_ITA_146_1_SCP

namespace rule_ITA_146_1_TPA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_TPA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) an amount paid to the person in respect of the amount that would, if the Act were read without reference to subsection 104(6), be income of a trust governed by the plan for a taxation year for which the trust was subject to tax because of paragraph 146(4)(c)" = true ∧
    x.premise "(b) where the plan is a deposit with a depositary referred to in clause (b)(iii)(B) of the definition retirement savings plan, and an amount is received at any time out of or under the plan by the person, the portion of the amount that can reasonably be considered to relate to interest or another amount in respect of the deposit that was required to be included in computing the income of any person (other than the annuitant) otherwise than because of s. 146" = true ∧
    x.candidate "In s. 146, tax-paid amount paid to a person in respect of a registered retirement saving plan means (a) an amount paid to the person in respect of the amount that would, if the Act were read without reference to subsection 104(6), be income of a trust governed by the plan for a year in which the trust was subject to tax because of paragraph 146(4)(c), or (b) where the plan is a deposit with a depositary referred to in clause (b)(iii)(B) of the definition retirement savings plan and an amount is received out of the plan by the person, the part of the amount that can reasonably be considered to relate to interest or another amount in respect of the deposit that was required to be included in the income of any person other than the annuitant otherwise than because of s. 146." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_TPA, and_assoc]

end rule_ITA_146_1_TPA

namespace rule_ITA_146_1_URDR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_URDR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) for taxation years ending before 1991, nil" = true ∧
    x.premise "(b) for taxation years that end after 1990, the amount, which can be positive or negative, determined by A + B + R - (C + D)" = true ∧
    x.premise "A is the taxpayer's unused RRSP deduction room at the end of the preceding taxation year" = true ∧
    x.premise "B is the amount, if any, by which (i) the lesser of the RRSP dollar limit for the year and 18% of the taxpayer's earned income for the preceding taxation year exceeds the total of (ii) the taxpayer's pension adjustment for the preceding taxation year in respect of an employer, or (iii) a prescribed amount in respect of the taxpayer for the year" = true ∧
    x.premise "C is the taxpayer's net past service pension adjustment for the year" = true ∧
    x.premise "D is the total of amounts each of which is (i) an amount deducted under any of subsections (5) to (5.2) in computing income for the year, (ii) an amount deducted under paragraph 10 of Article XVIII of the Canada-United States Tax Convention signed at Washington on September 26, 1980 or a similar provision in another tax treaty, in computing taxable income for the year, (iii) a contribution made by an employer in the year to a pooled registered pension plan in respect of the taxpayer, or (iv) the amount, if any, by which the taxpayer's exempt-income contribution amount (as defined in subsection 147.5(1)) for the year exceeds the taxpayer's unused non-deductible PRPP room (as defined in subsection 147.5(1)) at the end of the preceding taxation year" = true ∧
    x.premise "R is the taxpayer's total pension adjustment reversal for the year" = true ∧
    x.candidate "In s. 146, unused RRSP deduction room of a taxpayer at the end of a taxation year means (a) nil for taxation years ending before 1991, and (b) for years ending after 1990, the amount, positive or negative, A + B + R - (C + D), where A is the unused room at the end of the preceding year, B is the amount, if any, by which the lesser of the RRSP dollar limit and 18% of the preceding year's earned income exceeds the total of the preceding year's pension adjustment in respect of an employer and a prescribed amount for the year, C is the net past service pension adjustment, D is the total of deductions under subsections (5) to (5.2), deductions under paragraph 10 of Article XVIII of the Canada-United States Tax Convention or a similar treaty provision, employer contributions to a pooled registered pension plan, and the excess of the exempt-income contribution amount over the unused non-deductible PRPP room at the preceding year end, and R is the total pension adjustment reversal for the year. The computation has two branches by year and is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_URDR, and_assoc]

end rule_ITA_146_1_URDR

namespace rule_ITA_146_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The child's or grandchild's income for the taxation year preceding the taxation year in which the individual died exceeded the amount A + B" = true ∧
    x.premise "A is the amount determined for F in subsection 118(1.1) for that preceding taxation year" = true ∧
    x.premise "B is nil, unless the financial dependency was because of mental or physical infirmity, in which case it is $6,180 adjusted for each such preceding taxation year that is after 2002 in the manner set out in section 117.1" = true ∧
    x.premise "The assumption holds unless the contrary is established" = true ∧
    x.candidate "For paragraph (b) of the definition refund of premiums, clause 60(l)(v)(B.01), the definition eligible individual in subsection 60.02(1), subparagraph 104(27)(e)(i) and section 147.5, it is assumed, unless the contrary is established, that an individual's child or grandchild was not financially dependent on the individual for support immediately before the individual's death if the child's or grandchild's income for the year before the year of death exceeded A + B. A is the amount determined for F in subsection 118(1.1) for that year. B is nil, unless the dependency was because of mental or physical infirmity, in which case B is $6,180 adjusted for each such preceding year after 2002 in the manner set out in section 117.1. The computation has a conditional branch and an indexation step and is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1, and_assoc]

end rule_ITA_146_1_1

namespace rule_ITA_146_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) the plan does not provide for the payment of any benefit before maturity except (i) a refund of premiums, and (ii) a payment to the annuitant" = true ∧
    x.premise "(b) the plan does not provide for the payment of any benefit after maturity except (i) by way of retirement income to the annuitant, (ii) to the annuitant in full or partial commutation of retirement income under the plan, and (iii) in respect of a commutation referred to in paragraph 146(2)(c.2)" = true ∧
    x.premise "(b.1) the plan does not provide for a payment to the annuitant of a retirement income except by way of equal annual or more frequent periodic payments until such time as there is a payment in full or partial commutation of the retirement income and, where that commutation is partial, equal annual or more frequent periodic payments thereafter" = true ∧
    x.premise "(b.2) the plan does not provide for periodic payments in a year under an annuity after the death of the first annuitant, the total of which exceeds the total of the payments under the annuity in a year before that death" = true ∧
    x.premise "(b.3) the plan does not provide for the payment of any premium after maturity" = true ∧
    x.premise "(b.4) the plan does not provide for maturity after the end of the year in which the annuitant attains 71 years of age" = true ∧
    x.premise "(c) the plan provides that retirement income under the plan may not be assigned in whole or in part" = true ∧
    x.premise "(c.1) notwithstanding paragraph 146(2)(a), the plan permits the payment of an amount to a taxpayer where the amount is paid to reduce the amount of tax otherwise payable under Part X.1 by the taxpayer" = true ∧
    x.premise "(c.2) the plan requires the commutation of each annuity payable thereunder that would otherwise become payable to a person other than an annuitant under the plan" = true ∧
    x.premise "(c.3) the plan, where it involves a depositary, includes provisions stipulating that (i) the depositary has no right of offset as regards the property held under the plan in connection with any debt or obligation owing to the depositary, and (ii) the property held under the plan cannot be pledged, assigned or in any way alienated as security for a loan or for any purpose other than that of providing for the annuitant, commencing at maturity, a retirement income" = true ∧
    x.premise "(d) the plan in all other respects complies with regulations of the Governor in Council made on the recommendation of the Minister of Finance" = true ∧
    x.performed "The Minister shall not accept a retirement savings plan for registration unless, in the Minister's opinion, it complies with the listed conditions. In short: no benefit before maturity except a refund of premiums or a payment to the annuitant; no benefit after maturity except retirement income, commutation, or a commutation under (c.2); equal periodic retirement income payments; no increase in payments after the first annuitant's death; no premium after maturity; maturity not after the end of the year the annuitant reaches 71; no assignment of retirement income; a permitted payment to reduce Part X.1 tax; commutation of annuities that would pass to a non-annuitant; depositary no-offset and no-pledge terms; and compliance with the regulations. Paragraph (c.4) is repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2, and_assoc]

end rule_ITA_146_2

namespace rule_ITA_146_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) provides for the payment of a benefit after maturity by way of dividend" = true ∧
    x.premise "(b)(i) provides for an annuity payable to the annuitant referred to in subparagraph (a)(ii) of the definition retirement income to be reduced, in the event of the death of the annuitant's spouse or common-law partner during the lifetime of the annuitant, so as to provide equal annual or more frequent periodic amounts throughout the annuitant's lifetime thereafter" = true ∧
    x.premise "(b)(ii) provides for an annuity to be reduced, if a pension becomes payable to that person under the Old Age Security Act, by an amount not exceeding the amount payable to that person in that period under that Act" = true ∧
    x.premise "(b)(iii) provides for an annuity to be increased or reduced depending on the increase or reduction in the value of a specified group of assets constituting the assets of a separate and distinct account or fund maintained in respect of a variable annuities business" = true ∧
    x.premise "(b)(iii.1) provides for an annuity under a contract to increase or reduce in accordance only with a change in the interest rate on which the annuity is based, if the rate as changed equals or approximates a generally available Canadian market interest rate" = true ∧
    x.premise "(b)(iv) provides for an amount that may be adjusted annually to reflect (A) in whole or in part increases in the Consumer Price Index as published by Statistics Canada, or (B) increases at a rate specified in the annuity contract, not exceeding 4% per annum" = true ∧
    x.premise "(b)(v) provides for an annuity to the annuitant to be increased annually to the extent the return on a pool of investment assets (available for purchase by the public and specified in the annuity contract) exceeds an amount or rate specified in the plan, with no other increase permitted" = true ∧
    x.premise "(d) provides for the payment of any amount after the death of an annuitant under the plan" = true ∧
    x.premise "(e) is adjoined to a contract or other arrangement that is not a retirement savings plan" = true ∧
    x.premise "(f) contains such other terms and provisions, not inconsistent with s. 146, as are authorized or permitted by regulations of the Governor in Council made on the recommendation of the Minister of Finance" = true ∧
    x.invoked "The Minister may accept a retirement savings plan for registration even though the plan (a) pays a benefit after maturity by way of dividend; (b) provides for a periodic amount that reduces on the death of the annuitant's spouse or common-law partner to equal payments for the annuitant's life, reduces when an Old Age Security pension becomes payable, varies with a separate variable-annuity account, varies with a change in interest rate that tracks a market rate, adjusts annually for Consumer Price Index increases or a contract rate not over 4% per annum, or rises to the extent a specified investment pool's return exceeds a plan-specified amount; (d) pays an amount after an annuitant's death; (e) is adjoined to a contract or arrangement that is not a retirement savings plan; or (f) contains other terms authorized by regulation and not inconsistent with s. 146." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3, and_assoc]

end rule_ITA_146_3

namespace rule_ITA_146_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement savings plan" = true ∧
    x.premise "Throughout the period in the year during which the trust was in existence, the trust was governed by a registered retirement savings plan" = true ∧
    x.defeats "146(10.1)" = false ∧
    x.defeats "146(4)(a)" = false ∧
    x.defeats "146(4)(b)" = false ∧
    x.defeats "146(4)(c)" = false ∧
    x.candidate "No tax is payable under Part I (the text says \"this Part\") by a trust on its taxable income for a taxation year if, throughout the period in the year during which the trust was in existence, the trust was governed by a registered retirement savings plan. Three exceptions follow in paragraphs (a), (b) and (c), each encoded as its own rule, and subsection 146(10.1) overrides the exemption." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_4, and_assoc]

end rule_ITA_146_4

namespace rule_ITA_146_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement savings plan" = true ∧
    x.premise "The trust has borrowed money (other than money used in carrying on a business) in the year, or has, after June 18, 1971, borrowed money (other than money used in carrying on a business) that it has not repaid before the commencement of the year" = true ∧
    x.performed "Where the trust has borrowed money (other than money used in carrying on a business) in the year, or has, after June 18, 1971, borrowed such money that it has not repaid before the start of the year, tax is payable under Part I (the text says \"this Part\") by the trust on its taxable income for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_4_A, and_assoc]

end rule_ITA_146_4_A

namespace rule_ITA_146_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement savings plan" = true ∧
    x.premise "The case is not described in paragraph 146(4)(a)" = true ∧
    x.premise "The trust has carried on any business or businesses in the year" = true ∧
    x.performed "In a case not described in paragraph (a), if the trust has carried on any business in the year, tax is payable under Part I (the text says \"this Part\") by the trust on the amount, if any, by which (i) the taxable income the trust would have if it had no income or loss from sources other than the business or businesses exceeds (ii) the portion of that amount that can reasonably be considered income from, or from the disposition of, qualified investments for the trust." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_4_B, and_assoc]

end rule_ITA_146_4_B

namespace rule_ITA_146_4_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_4_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement savings plan" = true ∧
    x.premise "The last annuitant under the plan has died" = true ∧
    x.performed "If the last annuitant under the plan has died, tax is payable under Part I (the text says \"this Part\") by the trust on its taxable income for each year after the year following the year in which the last annuitant died." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_4_C, and_assoc]

end rule_ITA_146_4_C

namespace rule_ITA_146_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The premium was paid by the taxpayer after 1990 and on or before the day that is 60 days after the end of the year, under a registered retirement savings plan under which the taxpayer was the annuitant at the time the premium was paid" = true ∧
    x.premise "Left out of the paragraph (a) total: the portion deducted in computing income for a preceding taxation year" = true ∧
    x.premise "Left out: the portion designated for any taxation year for the purposes of paragraph 60(j), 60(j.1) or 60(l)" = true ∧
    x.premise "Left out: the portion in respect of which the taxpayer received a payment that was deducted under subsection 146(8.2) for a preceding taxation year" = true ∧
    x.premise "Left out: the portion that was an exempt-income contribution amount (as defined in subsection 147.5(1)) for any taxation year" = true ∧
    x.premise "Left out: the portion that was deductible under subsection 146(6.1) for any taxation year" = true ∧
    x.premise "Left out: the portion that would be considered withdrawn as an eligible amount (as defined in subsection 146.01(1) or 146.02(1)) less than 90 days after it was paid, treating earnings as withdrawn before premiums and premiums as withdrawn in the order paid" = true ∧
    x.premise "Paragraph (a) is further reduced by the amount, if any, by which the total of amounts deducted under subsection 147.3(13.1) for the year or a preceding year exceeds the total of amounts, for transfers before 1991 from registered pension plans, deemed by paragraph 147.3(10)(b) or 147.3(10)(c) to be a premium paid to a registered retirement savings plan" = true ∧
    x.invoked "A taxpayer may deduct in computing income for a taxation year such amount as the taxpayer claims, not exceeding the lesser of (a) the amount, if any, by which the total of premiums paid by the taxpayer after 1990 and within 60 days after the year end under a registered retirement savings plan of which the taxpayer was annuitant (leaving out the six listed portions) exceeds the amount, if any, by which deductions under subsection 147.3(13.1) exceed premiums deemed by paragraph 147.3(10)(b) or (c) to be paid on pre-1991 transfers from registered pension plans, and (b) the amount, if any, by which the taxpayer's RRSP deduction limit for the year exceeds the total of employer contributions in the year to a pooled registered pension plan in respect of the taxpayer. The formula states the cap on the claim. The variable eligibleRrspPremiums is the paragraph (a) total of premiums after the carve-outs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_5, and_assoc]

end rule_ITA_146_5

namespace rule_ITA_146_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The premium was paid by the taxpayer after 1990 and on or before the day that is 60 days after the end of the year, under a registered retirement savings plan under which the taxpayer's spouse or common-law partner (or, where the taxpayer died in the year or within 60 days after the end of the year, an individual who was the taxpayer's spouse or common-law partner immediately before the death) was the annuitant at the time the premium was paid" = true ∧
    x.premise "Left out of the paragraph (a) total: the portion deducted in computing income for a preceding taxation year" = true ∧
    x.premise "Left out: the portion designated for any taxation year for the purposes of paragraph 60(j.2)" = true ∧
    x.premise "Left out: the portion in respect of which the taxpayer or the taxpayer's spouse or common-law partner has received a payment that has been deducted under subsection 146(8.2) for a preceding taxation year" = true ∧
    x.premise "Left out: the portion that would be considered withdrawn by the taxpayer's spouse or common-law partner as an eligible amount (as defined in subsection 146.01(1) or 146.02(1)) less than 90 days after it was paid, on the same ordering assumptions as in subsection 146(5)" = true ∧
    x.invoked "A taxpayer may deduct in computing income for a taxation year such amount as the taxpayer claims, not exceeding the lesser of (a) the total of premiums paid by the taxpayer after 1990 and within 60 days after the year end under a registered retirement savings plan of which the taxpayer's spouse or common-law partner was annuitant (leaving out the four listed portions) and (b) the amount, if any, by which the taxpayer's RRSP deduction limit for the year exceeds the total of the amount deducted under subsection (5) for the year and employer contributions in the year to a pooled registered pension plan in respect of the taxpayer. The formula states the cap on the claim. The variable spousalPremiumsEligible is the paragraph (a) total after the carve-outs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_1, and_assoc]

end rule_ITA_146_5_1

namespace rule_ITA_146_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The taxpayer's entitlement to benefits under a defined benefit provision of a registered pension plan is transferred in accordance with subsection 147.3(4) after February 2009 and before 2011" = true ∧
    x.premise "The taxation year ends on or after the day on which the transfer was made" = true ∧
    x.premise "The deduction is the amount claimed by the taxpayer in respect of premiums paid by the taxpayer in the year to a registered retirement savings plan under which the taxpayer is the annuitant" = true ∧
    x.invoked "Where a taxpayer's entitlement to benefits under a defined benefit provision of a registered pension plan is transferred in accordance with subsection 147.3(4) after February 2009 and before 2011, the taxpayer may deduct in computing income for a taxation year ending on or after the day of transfer the amount claimed in respect of premiums paid in the year to a registered retirement savings plan of which the taxpayer is annuitant, not exceeding the amount, if any, of A - B - C. A is the lesser of the prescribed amount that would have applied under paragraph 147.3(4)(c) had subsection 8517(3.01) of the Regulations applied to the transfer and the taxpayer's entitlement commuted in connection with the transfer. B is the prescribed amount for paragraph 147.3(4)(c) that applied. C is the total deducted under this subsection for preceding years. The formula states the cap on the claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_2, and_assoc]

end rule_ITA_146_5_2

namespace rule_ITA_146_5_201

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_201 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The premium was paid by the taxpayer before 2013" = true ∧
    x.premise "The taxpayer so elects in prescribed form" = true ∧
    x.candidate "For subsection (5.2), a premium paid by a taxpayer before 2013 is deemed to have been paid in the taxation year in which the transfer referred to in that subsection was made, and not in the year in which it was actually paid, if the taxpayer so elects in prescribed form." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_201, and_assoc]

end rule_ITA_146_5_201

namespace rule_ITA_146_5_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "(a) a registered pension plan is amended or administered in such a manner as to terminate, suspend or delay (i) the membership of an individual in the plan for the individual's 1990 taxation year, (ii) contributions under the plan by or for the benefit of the individual in respect of the year, or (iii) the accrual of retirement benefits under the plan for the individual in respect of the year, or (b) a deferred profit sharing plan is amended or administered in such a manner as to terminate, suspend or delay contributions under the plan for the year in respect of an individual" = true ∧
    x.premise "One of the main reasons for the termination, suspension or delay may reasonably be considered to be to reduce the pension adjustment of the individual for the year in respect of an employer" = true ∧
    x.performed "Notwithstanding any other provision of s. 146, where (a) a registered pension plan is amended or administered to terminate, suspend or delay the individual's membership for the 1990 year, contributions for the year, or accrual of retirement benefits for the year, or (b) a deferred profit sharing plan is amended or administered to terminate, suspend or delay contributions for the year, and one of the main reasons may reasonably be considered to be to reduce the individual's pension adjustment for the year in respect of an employer, the only amount deductible in computing the individual's income for the year in respect of premiums paid to registered retirement savings plans is the amount that would have been deductible had the termination, suspension or delay not occurred. Bilingual divergence (R. v. Daoust escalation) in para. (b): EN carries no date cutoff, whereas official FR I-3.3.xml restricts para. (b) to a DPSP \"modifié ou géré après le 8 octobre 1986\"." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_5_21, and_assoc]

end rule_ITA_146_5_21

namespace rule_ITA_146_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The portion of the prescribed premium for the particular year was not designated for any taxation year for the purposes of paragraph 60(j), 60(j.1) or 60(l)" = true ∧
    x.invoked "A taxpayer may deduct in computing income for a particular taxation year the total of all amounts each of which is the portion of a prescribed premium for the year that was not designated for any taxation year for the purposes of paragraph 60(j), 60(j.1) or 60(l). Subsection (6) is repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1, and_assoc]

end rule_ITA_146_6_1

namespace rule_ITA_146_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who is the annuitant under a registered retirement savings plan" = true ∧
    x.premise "In a taxation year a loan, for which a trust governed by a registered retirement savings plan has used or permitted to be used trust property as security, ceases to be extant" = true ∧
    x.premise "The fair market value of the property so used was included by virtue of subsection 146(10) in computing the income of the taxpayer who is the annuitant under the plan" = true ∧
    x.premise "(a) the net loss (exclusive of payments by the trust as or on account of interest) sustained by the trust in consequence of its using the property, or permitting it to be used, as security for the loan and not as a result of a change in the fair market value of the property" = true ∧
    x.invoked "Where in a taxation year a loan, for which a trust governed by a registered retirement savings plan used trust property as security, ceases to be extant, and the fair market value of the property was included by virtue of subsection 146(10) in the annuitant's income, the annuitant may deduct in computing income for the year the amount, if any, remaining when (a) the net loss sustained by the trust in consequence of using the property as security (excluding interest payments and loss from a change in fair market value) is deducted from (b) the amount so included in the annuitant's income." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_7, and_assoc]

end rule_ITA_146_7

namespace rule_ITA_146_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The amounts are received by the taxpayer in the year as benefits out of or under registered retirement savings plans" = true ∧
    x.premise "Other than excluded withdrawals (as defined in subsection 146.01(1) or 146.02(1)) of the taxpayer" = true ∧
    x.premise "Other than amounts that are included under paragraph (12)(b) in computing the taxpayer's income" = true ∧
    x.performed "A taxpayer must include in computing income for a taxation year the total of all amounts received by the taxpayer in the year as benefits out of or under registered retirement savings plans, other than excluded withdrawals (as defined in subsection 146.01(1) or 146.02(1)) of the taxpayer and amounts that are included under paragraph (12)(b). The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8, and_assoc]

end rule_ITA_146_8

namespace rule_ITA_146_8_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A designated withdrawal (as defined in subsection 146.01(1)) or an amount referred to in paragraph (a) of the definition eligible amount in subsection 146.02(1) is received by a taxpayer in a taxation year" = true ∧
    x.premise "At any time after that year, it is determined that the amount is not an excluded withdrawal (as defined in subsection 146.01(1) or 146.02(1))" = true ∧
    x.performed "If a designated withdrawal (as defined in subsection 146.01(1)), or an amount referred to in paragraph (a) of the definition eligible amount in subsection 146.02(1), is received by a taxpayer in a year and, at any time after that year, it is determined that the amount is not an excluded withdrawal (as defined in subsection 146.01(1) or 146.02(1)), the Minister makes such assessments of tax, interest and penalties as are necessary to give effect to the determination, notwithstanding subsections 152(4) to (5)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_01, and_assoc]

end rule_ITA_146_8_01

namespace rule_ITA_146_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual and the legal representative of a deceased annuitant of a registered retirement savings plan" = true ∧
    x.premise "The designation is made jointly, in prescribed form filed with the Minister" = true ∧
    x.premise "(a) a payment not less than the designated amount is made from the estate of the deceased annuitant to the individual who is entitled to receive the payment (i) as a beneficiary (as defined in subsection 108(1)) under the estate, or (ii) under a decree, order or judgment of a competent tribunal or under a written agreement, relating to the rights or interests of a spouse or common-law partner in respect of property as a result of marriage or common-law partnership" = true ∧
    x.premise "(b) the designated amount would have been a refund of premiums if it had been paid to the individual directly from the registered retirement savings plan" = true ∧
    x.invoked "An individual and the legal representative of a deceased annuitant may jointly designate, in prescribed form filed with the Minister, that all or part of a payment made out of or under the plan to the legal representative is deemed to have been received by the individual, at the time it was paid, as a benefit that is a refund of premiums, and not to have been paid to the legal representative, if (a) a payment not less than the designated amount is made from the estate to the individual entitled to it as a beneficiary or under a decree, order, judgment or written agreement about property rights of a spouse or common-law partner in respect of property as a result of marriage or common-law partnership, and (b) the designated amount would have been a refund of premiums had it been paid to the individual directly from the plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_1, and_assoc]

end rule_ITA_146_8_1

namespace rule_ITA_146_8_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "(a) all or any portion of the premiums paid in a taxation year by a taxpayer to one or more registered retirement savings plans under which the taxpayer or the taxpayer's spouse or common-law partner was the annuitant was not deducted in computing the taxpayer's income for any taxation year" = true ∧
    x.premise "(b) the taxpayer or the taxpayer's spouse or common-law partner can reasonably be regarded as having received a payment from a registered retirement savings plan or a registered retirement income fund in respect of such portion of the undeducted premiums as (i) was not paid by way of a transfer from a registered pension plan, (ii) was not paid by way of a transfer from a deferred profit sharing plan in accordance with subsection 147(19), and (iii) was not paid by way of a transfer from (A) a pooled registered pension plan in circumstances to which subsection 147.5(21) applied, or (B) a specified pension plan in circumstances to which subsection (21) applied" = true ∧
    x.premise "(c) the payment is received in a particular taxation year that is (i) the year in which the premiums were paid, (ii) the year in which a notice of assessment for that year was sent to the taxpayer, or (iii) the year immediately following the year referred to in (i) or (ii)" = true ∧
    x.premise "(d) the payment is included in computing the taxpayer's income for the particular year" = true ∧
    x.premise "The deduction does not extend to a prescribed withdrawal" = true ∧
    x.premise "No deduction where it is reasonable to consider that (e) the taxpayer did not reasonably expect the full amount of the premiums to be deductible in the year paid or the immediately preceding year, and (f) the taxpayer paid the premiums with the intent of receiving a payment that, but for paragraph (f) and paragraph 146(8.2)(e), would be deductible under this subsection" = true ∧
    x.defeats "146(8.2)(e)" = false ∧
    x.invoked "Where (a) premiums paid in a year by the taxpayer to registered retirement savings plans under which the taxpayer or the taxpayer's spouse or common-law partner was annuitant were not deducted in any year, (b) the taxpayer or the spouse or common-law partner can reasonably be regarded as having received a payment from a registered retirement savings plan or registered retirement income fund in respect of the undeducted premiums (excluding portions paid by transfer from a registered pension plan, a deferred profit sharing plan under subsection 147(19), a pooled registered pension plan under subsection 147.5(21), or a specified pension plan under subsection (21)), (c) the payment is received in the year of the premiums, the year a notice of assessment for that year was sent, or the following year, and (d) the payment is included in income for that year, the payment (except to the extent it is a prescribed withdrawal) may be deducted in computing income for that year, unless it is reasonable to consider that (e) the taxpayer did not reasonably expect the full premiums to be deductible in the year paid or the year before, and (f) the taxpayer paid the premiums intending to receive a payment that, but for paragraph (f) and paragraph (e), would be deductible. The deduction equals the payment; no separate formula is typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_2, and_assoc]

end rule_ITA_146_8_2

namespace rule_ITA_146_8_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "A taxpayer or the taxpayer's spouse or common-law partner has, at any time in a taxation year, received a payment from a registered retirement savings plan or a registered retirement income fund in respect of all or any portion of a premium paid by the taxpayer to a registered retirement savings plan" = true ∧
    x.premise "The payment has been deducted under subsection 146(8.2) in computing the taxpayer's income for the year" = true ∧
    x.premise "The deeming applies (a) for the purposes of determining, after that time, the amount that may be deducted under subsection 146(5) or 146(5.1) for the year or a preceding taxation year, and (b) for the purposes of subsections 146(8.3) and 146.3(5.1) after that time, in the case of a payment received by the taxpayer" = true ∧
    x.candidate "Where a taxpayer or the taxpayer's spouse or common-law partner has, in a year, received a payment from a registered retirement savings plan or registered retirement income fund in respect of all or part of a premium paid by the taxpayer to a registered retirement savings plan, and the payment was deducted under subsection 146(8.2) for the year, the premium or portion is deemed not to have been a premium paid by the taxpayer to a registered retirement savings plan (a) for determining, after that time, the amount deductible under subsection 146(5) or 146(5.1) for the year or a preceding year, and (b) for subsections 146(8.3) and 146.3(5.1) after that time, in the case of a payment received by the taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_21, and_assoc]

end rule_ITA_146_8_21

namespace rule_ITA_146_8_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "At any time in a taxation year a particular amount in respect of a registered retirement savings plan that is a spousal or common-law partner plan in relation to the taxpayer is required by reason of subsection (8) or paragraph (12)(b) to be included in computing the income of the taxpayer's spouse or common-law partner before the plan matures or as a payment in full or partial commutation of a retirement income under the plan" = true ∧
    x.premise "The taxpayer is not living separate and apart from the taxpayer's spouse or common-law partner at that time by reason of the breakdown of their marriage or common-law partnership" = true ∧
    x.performed "Where at any time in a year an amount in respect of a spousal or common-law partner plan in relation to the taxpayer is required, by subsection (8) or paragraph (12)(b), to be included in the income of the taxpayer's spouse or common-law partner before the plan matures or as a payment in full or partial commutation of a retirement income, and the taxpayer is not living separate and apart from the spouse or common-law partner at that time by reason of the breakdown of their marriage or common-law partnership, the taxpayer must include in income for the year an amount equal to the lesser of (a) the total of premiums paid by the taxpayer in the year or in the two immediately preceding years to a registered retirement savings plan of which the spouse or common-law partner was annuitant when the premium was paid, and (b) the particular amount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_3, and_assoc]

end rule_ITA_146_8_3

namespace rule_ITA_146_8_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The taxpayer has paid more than one premium described in subsection 146(8.3)" = true ∧
    x.candidate "Where a taxpayer has paid more than one premium described in subsection 146(8.3), a premium or part paid at any time is deemed to have been included in the taxpayer's income by virtue of that subsection before premiums or parts paid after that time. Earlier premiums are used first." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_5, and_assoc]

end rule_ITA_146_8_5

namespace rule_ITA_146_8_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "In respect of an amount required at any time in a taxation year to be included in computing the income of a taxpayer's spouse or common-law partner, all or part of a premium has by reason of subsection 146(8.3) been included in computing the taxpayer's income for the year" = true ∧
    x.candidate "Where, in respect of an amount required in a year to be included in the income of a taxpayer's spouse or common-law partner, all or part of a premium has by reason of subsection 146(8.3) been included in the taxpayer's income, paragraph (a) deems the premium or part not to have been a premium paid to a registered retirement savings plan under which the spouse or common-law partner was annuitant, for subsections 146(8.3) and 146.3(5.1) after that time. Paragraph (b), encoded as ITA-146-8.6-B, allows a deduction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_6, and_assoc]

end rule_ITA_146_8_6

namespace rule_ITA_146_8_6_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_6_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the spouse or common-law partner of a taxpayer" = true ∧
    x.premise "Subsection 146(8.6) applies: all or part of a premium has by reason of subsection 146(8.3) been included in the taxpayer's income for the year" = true ∧
    x.invoked "Where subsection (8.6) applies, an amount equal to the premium or part included in the taxpayer's income by reason of subsection 146(8.3) may be deducted in computing the income of the spouse or common-law partner for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_6_B, and_assoc]

end rule_ITA_146_8_6_B

namespace rule_ITA_146_8_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) in respect of a taxpayer at any time during the year in which the taxpayer died" = true ∧
    x.premise "(b) in respect of a taxpayer where either the taxpayer or the taxpayer's spouse or common-law partner is a non-resident at the particular time referred to in that subsection" = true ∧
    x.premise "(c) in respect of amounts paid out of or under a plan referred to in subsection 146(12) as an “amended plan” to which paragraph 146(12)(a) applied before May 26, 1976" = true ∧
    x.premise "(d) to any payment that is received in full or partial commutation of a registered retirement income fund or a registered retirement savings plan and in respect of which a deduction was made under paragraph 60(l) if, where the deduction was in respect of the acquisition of an annuity, the terms of the annuity provide that it cannot be commuted, and it is not commuted, in whole or in part within 3 years after the acquisition" = true ∧
    x.premise "(e) in respect of an amount that is deemed by subsection 146(8.8) to have been received by an annuitant under a registered retirement savings plan immediately before the annuitant's death" = true ∧
    x.defeats "146(8.3)" = false ∧
    x.candidate "Subsection 146(8.3) does not apply (a) in respect of a taxpayer at any time during the year the taxpayer died; (b) where the taxpayer or the taxpayer's spouse or common-law partner is a non-resident at the time referred to in that subsection; (c) to amounts paid out of or under an “amended plan” to which paragraph 146(12)(a) applied before May 26, 1976; (d) to a payment received in full or partial commutation of a registered retirement income fund or registered retirement savings plan for which a deduction was made under paragraph 60(l), where, if the deduction was for the acquisition of an annuity, the annuity cannot be commuted, and is not commuted, in whole or in part within 3 years after acquisition; or (e) in respect of an amount deemed by subsection 146(8.8) to have been received by an annuitant immediately before the annuitant's death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_7, and_assoc]

end rule_ITA_146_8_7

namespace rule_ITA_146_8_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an annuitant under a registered retirement savings plan" = true ∧
    x.premise "The annuitant under a registered retirement savings plan (other than a plan that had matured before June 30, 1978) dies after June 29, 1978" = true ∧
    x.premise "(b) applies where the annuitant died after the maturity of the plan; the amount is the fair market value at the time of death of the portion of the plan property that, as a consequence of the death, becomes receivable by a person who was the annuitant's spouse or common-law partner immediately before the death, or would become so receivable should that person survive throughout all guaranteed terms contained in the plan" = true ∧
    x.candidate "Where the annuitant under a registered retirement savings plan (other than a plan that had matured before June 30, 1978) dies after June 29, 1978, the annuitant is deemed to have received, immediately before death, a benefit out of or under a registered retirement savings plan equal to the amount, if any, by which (a) the fair market value of all the property of the plan at death exceeds (b) where the annuitant died after maturity, the fair market value at death of the part of that property that, as a consequence of the death, becomes receivable by a person who was the annuitant's spouse or common-law partner immediately before the death (or would become so receivable should that person survive all guaranteed terms in the plan). The variable fmvPassingToSpouse is nil where the annuitant died before maturity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_8, and_assoc]

end rule_ITA_146_8_8

namespace rule_ITA_146_8_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an annuitant under a registered retirement savings plan" = true ∧
    x.premise "A is the total of (a) all refunds of premiums in respect of the plan, (b) all tax-paid amounts in respect of the plan paid to individuals who, otherwise than because of subsection 146(8.1), received refunds of premiums in respect of the plan, and (c) all amounts each of which is a tax-paid amount in respect of the plan paid to the legal representative of the annuitant under the plan, to the extent that the legal representative would have been entitled to designate that tax-paid amount under subsection 146(8.1) if tax-paid amounts were not excluded in determining refunds of premiums" = true ∧
    x.premise "B is the fair market value of the property of the plan at the particular time that is the later of (a) the end of the first calendar year that begins after the death of the annuitant, and (b) the time immediately after the last time that any refund of premiums in respect of the plan is paid out of or under the plan" = true ∧
    x.premise "C is the total of all amounts paid out of or under the plan after the death of the annuitant and before the particular time" = true ∧
    x.premise "D is the lesser of (a) the fair market value of the property of the plan at the time of the annuitant's death, and (b) the sum of the values of B and C in respect of the plan" = true ∧
    x.invoked "There may be deducted from the amount deemed by subsection 146(8.8) to have been received as a benefit an amount not exceeding A x [1 - ((B + C - D) / (B + C))]. A is the total of all refunds of premiums in respect of the plan, tax-paid amounts paid to individuals who received refunds of premiums otherwise than because of subsection 146(8.1), and tax-paid amounts paid to the annuitant's legal representative to the extent the representative could have designated them under subsection 146(8.1). B is the fair market value of the plan property at the later of the end of the first calendar year after the annuitant's death and the time just after the last refund of premiums is paid. C is the total paid out of the plan after the death and before that time. D is the lesser of the fair market value of the plan property at death and B + C. The formula divides, which the expression type cannot state. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_9, and_assoc]

end rule_ITA_146_8_9

namespace rule_ITA_146_8_91

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_91 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the spouse or common-law partner of a deceased annuitant" = true ∧
    x.premise "As a consequence of the death of an annuitant after the maturity of the annuitant's registered retirement savings plan, the annuitant's legal representative has become entitled to receive amounts out of or under the plan for the benefit of the spouse or common-law partner of the deceased" = true ∧
    x.premise "The legal representative and the spouse or common-law partner file with the Minister a joint election in prescribed form" = true ∧
    x.candidate "Where, as a consequence of the death of an annuitant after maturity of the annuitant's registered retirement savings plan, the annuitant's legal representative has become entitled to receive amounts under the plan for the benefit of the deceased's spouse or common-law partner, and the legal representative and the spouse or common-law partner file with the Minister a joint election in prescribed form, (a) the spouse or common-law partner is deemed to have become the annuitant under the plan as a consequence of the death, and (b) those amounts are deemed to be receivable by the spouse or common-law partner and, when paid, to be received by the spouse or common-law partner as a benefit under the plan, and not to be received by any other person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_91, and_assoc]

end rule_ITA_146_8_91

namespace rule_ITA_146_8_92

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_92 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an annuitant under a registered retirement savings plan" = true ∧
    x.premise "The annuitant under a registered retirement savings plan dies before the maturity of the plan" = true ∧
    x.premise "The amount is determined after all amounts payable out of or under the plan have been paid" = true ∧
    x.premise "A is the total of all amounts each of which is (a) the amount deemed by subsection (8.8) to have been received by the annuitant as a benefit out of or under the plan, (b) an amount (other than an amount described in paragraph (c)) received, after the death of the annuitant, by a taxpayer as a benefit out of or under the plan and included, because of subsection (8), in computing the taxpayer's income, or (c) a tax-paid amount in respect of the plan" = true ∧
    x.premise "B is the total of all amounts paid out of or under the plan after the death of the annuitant" = true ∧
    x.invoked "If the annuitant dies before maturity of the plan, there may be deducted in computing the annuitant's income for the year of death an amount not exceeding A - B, determined after all amounts payable out of or under the plan have been paid. A is the total of (a) the amount deemed by subsection (8.8) to have been received as a benefit, (b) amounts, other than those in (c), received after the death by a taxpayer as a benefit and included in income because of subsection (8), and (c) a tax-paid amount in respect of the plan. B is the total of all amounts paid out of or under the plan after the death. The formula result is floored at zero by section 257." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_92, and_assoc]

end rule_ITA_146_8_92

namespace rule_ITA_146_8_93

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_93 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) at any time after the death of the annuitant, a trust governed by the plan held a non-qualified investment" = true ∧
    x.premise "(b) the last payment out of or under the plan was made after the end of the year following the year in which the annuitant died" = true ∧
    x.premise "The Minister has not waived in writing the application of subsection 146(8.93) with respect to all or any portion of the amount determined in subsection 146(8.92)" = true ∧
    x.defeats "146(8.92)" = false ∧
    x.candidate "Subsection (8.92) does not apply if (a) at any time after the annuitant's death, a trust governed by the plan held a non-qualified investment, or (b) the last payment out of or under the plan was made after the end of the year following the year of death. The gate does not operate where the Minister has waived in writing its application to all or any portion of the amount determined under subsection (8.92) for the plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_8_93, and_assoc]

end rule_ITA_146_8_93

namespace rule_ITA_146_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the annuitant under a registered retirement savings plan" = true ∧
    x.premise "In a taxation year a trust governed by a registered retirement savings plan disposes of property for a consideration less than its fair market value at the time of the disposition, or for no consideration" = true ∧
    x.premise "Or, in the taxation year, the trust acquires property for a consideration greater than its fair market value at the time of the acquisition" = true ∧
    x.performed "Where a trust governed by a registered retirement savings plan disposes of property for less than its fair market value (or for no consideration), or acquires property for more than its fair market value, the difference between the fair market value and the consideration, if any, is included in computing the annuitant's income for the taxation year. The computation (the difference taken in whichever direction applies to paragraph (a) or (b)) is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_9, and_assoc]

end rule_ITA_146_9

namespace rule_ITA_146_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who is the annuitant under a registered retirement savings plan" = true ∧
    x.premise "At any time in a taxation year, a trust governed by a registered retirement savings plan uses or permits to be used any property of the trust as security for a loan" = true ∧
    x.performed "If at any time in a taxation year a trust governed by a registered retirement savings plan uses or permits to be used any property of the trust as security for a loan, the taxpayer who is the annuitant under the plan at that time includes in income for the year the fair market value of the property at the time it commenced to be so used." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_10, and_assoc]

end rule_ITA_146_10

namespace rule_ITA_146_10_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_10_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement savings plan" = true ∧
    x.premise "In a taxation year, a trust governed by a registered retirement savings plan holds a property that is a non-qualified investment" = true ∧
    x.candidate "The chapeau of subsection (10.1) fixes when paragraphs (a) and (b) apply: where in a taxation year a trust governed by a registered retirement savings plan holds a property that is a non-qualified investment. It is carried as an application gate; the operative rules are encoded separately as ITA-146-10.1-A and ITA-146-10.1-B." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_10_1, and_assoc]

end rule_ITA_146_10_1

namespace rule_ITA_146_10_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_10_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement savings plan" = true ∧
    x.premise "In a taxation year the trust holds a property that is a non-qualified investment" = true ∧
    x.performed "Tax is payable under this Part by the trust on the amount that its taxable income for the year would be if it had no incomes or losses from sources other than non-qualified investments and no capital gains or losses other than from dispositions of non-qualified investments. The tax rate is not stated in this paragraph, and the computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_10_1_A, and_assoc]

end rule_ITA_146_10_1_A

namespace rule_ITA_146_10_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_10_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The computation is under paragraph 146(10.1)(a)" = true ∧
    x.candidate "For the purposes of paragraph 146(10.1)(a), income includes dividends described in section 83, and paragraphs 38(a) and (b) are to be read as if the fraction set out in each of those paragraphs were replaced by the word “all”. The second reading is carried as a deeming edge targeting paragraphs 38(a) and (b); the first is an extension of what income includes and is stated here only." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_10_1_B, and_assoc]

end rule_ITA_146_10_1_B

namespace rule_ITA_146_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the annuitant under a retirement savings plan" = true ∧
    x.premise "On any day after a retirement savings plan has been accepted by the Minister for registration, the plan is revised or amended or a new plan is substituted for it" = true ∧
    x.premise "The plan as revised or amended, or the new plan, does not comply with the requirements of this section for its acceptance by the Minister for registration" = true ∧
    x.defeats "146(13.1)" = false ∧
    x.candidate "Where, on any day after a retirement savings plan has been accepted by the Minister for registration, the plan is revised or amended or a new plan is substituted for it, and the amended plan does not comply with the requirements of section 146 for its acceptance for registration, paragraphs (a) and (b) apply, subject to subsection 146(13.1). Subsection 146(13.1) is repealed. The local term “amended plan”, defined in the subsection itself, is not encoded as a separate definition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_12, and_assoc]

end rule_ITA_146_12

namespace rule_ITA_146_12_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_12_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amended plan does not comply with the requirements of section 146 for registration (subsection 146(12))" = true ∧
    x.candidate "In the case described in subsection (12), the amended plan is deemed, for the purposes of the Act, not to be a registered retirement savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_12_A, and_assoc]

end rule_ITA_146_12_A

namespace rule_ITA_146_12_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_12_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who was the annuitant under the plan before it became an amended plan" = true ∧
    x.premise "Subsection 146(12) applies to the plan" = true ∧
    x.performed "The taxpayer who was the annuitant under the plan before it became an amended plan includes in income, for the taxation year that includes the day of the revision, amendment or substitution, as income received at that time an amount equal to the fair market value of all the property of the plan immediately before that time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_12_B, and_assoc]

end rule_ITA_146_12_B

namespace rule_ITA_146_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The arrangement releases or extinguishes a right or obligation under a retirement savings plan, other than an arrangement the sole object and legal effect of which is to revise or amend the plan" = true ∧
    x.premise "Or, under the arrangement, payment of any amount by way of loan or otherwise is made on the security of a right under a retirement savings plan" = true ∧
    x.candidate "For the purposes of subsection 146(12), an arrangement under which a right or obligation under a retirement savings plan is released or extinguished (wholly or in part, in exchange or substitution for any right or obligation, or otherwise) (other than an arrangement the sole object and legal effect of which is to revise or amend the plan; this exclusion applies to the first limb only), or under which payment of any amount by way of loan or otherwise is made on the security of a right under a retirement savings plan, is deemed to be a new plan substituted for that retirement savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_13, and_assoc]

end rule_ITA_146_13

namespace rule_ITA_146_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amount has been paid in a taxation year as a premium under a retirement savings plan" = true ∧
    x.premise "The retirement savings plan was, at the end of that taxation year, a registered retirement savings plan" = true ∧
    x.candidate "Where any amount has been paid in a taxation year as a premium under a retirement savings plan that was, at the end of that year, a registered retirement savings plan, the amount is deemed, for the purposes of the Act, to have been paid in that year as a premium under a registered retirement savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_14, and_assoc]

end rule_ITA_146_14

namespace rule_ITA_146_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amount is received in a taxation year as a benefit under a registered retirement savings plan" = true ∧
    x.premise "The plan was not, at the end of the year in which it was entered into, a registered retirement savings plan" = true ∧
    x.candidate "Notwithstanding anything in section 146, where an amount is received in a taxation year as a benefit under a registered retirement savings plan that was not, at the end of the year in which the plan was entered into, a registered retirement savings plan, such part, if any, of the amount as may be prescribed is deemed, for the purposes of the Act, to have been received otherwise than as a benefit or other payment under a registered retirement savings plan. The prescribed part is set by regulation and is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_15, and_assoc]

end rule_ITA_146_15

namespace rule_ITA_146_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the issuer of a registered retirement savings plan" = true ∧
    x.premise "The payment or transfer is made before the maturity of the plan, on behalf of the annuitant, of property under the plan by its issuer" = true ∧
    x.premise "The destination is one described in paragraph (a), (a.1), (a.2) or (b)" = true ∧
    x.premise "For a transfer to a FHSA under paragraph (a.2): subsection 146(8.3) would not apply to an amount in respect of the property in the case that the property was instead received by the transferor as a benefit out of or under the registered retirement savings plan" = true ∧
    x.premise "For a transfer under paragraph (b): the transferor and the transferor’s spouse or common-law partner or former spouse or common-law partner are living separate and apart, and the payment or transfer is made under a decree, order or judgment of a competent tribunal, or under a written separation agreement, relating to a division of property between them in settlement of rights arising out of, or on the breakdown of, their marriage or common-law partnership" = true ∧
    x.invoked "Notwithstanding any other provision in section 146, a registered retirement savings plan may at any time be revised or amended to provide for the payment or transfer, before the maturity of the plan and on behalf of the annuitant (the “transferor”), of any property under it by the issuer to one of four destinations: (a) a registered pension plan for the benefit of the transferor, or a registered retirement savings plan or registered retirement income fund under which the transferor is the annuitant; (a.1) a licensed annuities provider to acquire an advanced life deferred annuity for the transferor; (a.2) a FHSA for the transferor, if subsection (8.3) would not apply to an amount in respect of the property had it been received as a benefit; (b) a registered retirement savings plan or registered retirement income fund under which the transferor's spouse or common-law partner or former spouse or common-law partner is the annuitant, where the transferor and that person are living separate and apart and the payment or transfer is made under a decree, order or judgment of a competent tribunal, or under a written separation agreement, relating to a division of property between them in settlement of rights arising out of, or on the breakdown of, their marriage or common-law partnership. Paragraphs (c) to (e) are encoded as separate rules. The local term “transferor” is not encoded as a separate definition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_16, and_assoc]

end rule_ITA_146_16

namespace rule_ITA_146_16_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_16_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the transferor and the transferor's spouse or common-law partner or former spouse or common-law partner" = true ∧
    x.premise "There has been a payment or transfer under subsection 146(16) of property on behalf of the transferor before the maturity of the plan" = true ∧
    x.candidate "Where there has been a payment or transfer of property under subsection (16) before the maturity of the plan, the amount of the payment or transfer is not, solely because of the payment or transfer, included in computing the income of the transferor or of the transferor's spouse or common-law partner or former spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_16_C, and_assoc]

end rule_ITA_146_16_C

namespace rule_ITA_146_16_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_16_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any taxpayer" = true ∧
    x.premise "There has been a payment or transfer under subsection 146(16) of property on behalf of the transferor before the maturity of the plan" = true ∧
    x.performed "Where there has been a payment or transfer of property under subsection (16) before the maturity of the plan, no deduction may be made under subsection (5), (5.1) or (8.2) or section 8, 60 or 146.6 in respect of the payment or transfer in computing the income of any taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_16_D, and_assoc]

end rule_ITA_146_16_D

namespace rule_ITA_146_16_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_16_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The payment or transfer under subsection 146(16) was made to a registered retirement savings plan" = true ∧
    x.candidate "Where the payment or transfer under subsection (16) was made to a registered retirement savings plan, for the purposes of subsection 146(8.2) the amount of the payment or transfer is deemed not to be a premium paid to that plan by the taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_16_E, and_assoc]

end rule_ITA_146_16_E

namespace rule_ITA_146_20

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_20 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amount is credited or added to a deposit with a depositary referred to in subparagraph (b)(iii) of the definition retirement savings plan in subsection 146(1) as interest or income in respect of the deposit" = true ∧
    x.premise "The deposit is a registered retirement savings plan at the time the amount is credited or added" = true ∧
    x.premise "During the calendar year in which the amount is credited or added or during the preceding calendar year, the annuitant under the plan was alive" = true ∧
    x.candidate "Where an amount is credited or added to a deposit with a depositary referred to in subparagraph (b)(iii) of the definition retirement savings plan in subsection 146(1) as interest or income in respect of the deposit, the deposit is a registered retirement savings plan at that time, and the annuitant under the plan was alive during the calendar year of the crediting or the preceding calendar year, the amount is deemed not to be received by the annuitant or any other person solely because of the crediting or adding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_20, and_assoc]

end rule_ITA_146_20

namespace rule_ITA_146_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual with an account under a specified pension plan" = true ∧
    x.premise "An amount (other than an amount that is part of a series of periodic payments) is transferred directly from an individual’s account under a specified pension plan to a registered retirement savings plan or registered retirement income fund, to acquire a described annuity, or to the account of a spouse or common-law partner or former spouse or common-law partner" = true ∧
    x.premise "If the transfer is in respect of a spouse or common-law partner or former spouse or common-law partner, the individual and that person are living separate and apart and the transfer is made under a decree, order, judgment or written separation agreement relating to a division of property, or the amount is transferred as a consequence of the individual’s death" = true ∧
    x.candidate "Paragraphs (c) and (d) of subsection (21) apply where (a) an amount, other than part of a series of periodic payments, is transferred directly from an individual's account under a specified pension plan to a registered retirement savings plan or registered retirement income fund of the individual or of a spouse or common-law partner or former spouse or common-law partner, to acquire a described annuity from a licensed annuities provider, or to an account under the plan of such a spouse or former spouse; and (b) if the transfer is in respect of such a spouse or former spouse, the individual and that person are living separate and apart and the transfer is made under a decree, order, judgment or written separation agreement relating to a division of property, or the amount is transferred as a consequence of the individual's death. The annuity condition in paragraph (a)(ii) is stated in words only." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_21, and_assoc]

end rule_ITA_146_21

namespace rule_ITA_146_21_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "Paragraphs (a) and (b) of subsection 146(21) are satisfied" = true ∧
    x.candidate "Where subsection (21) applies, the amount is not, solely because of the transfer, included because of subparagraph 56(1)(a)(i) in computing the income of a taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_C, and_assoc]

end rule_ITA_146_21_C

namespace rule_ITA_146_21_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "Paragraphs (a) and (b) of subsection 146(21) are satisfied" = true ∧
    x.performed "Where subsection (21) applies, no deduction may be made under any provision of the Act in respect of the transfer in computing the income of a taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_D, and_assoc]

end rule_ITA_146_21_D

namespace rule_ITA_146_21_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An individual makes a contribution to an account of the individual, or of the individual’s spouse or common-law partner, under a specified pension plan" = true ∧
    x.candidate "For the purposes of section 146, paragraphs 18(11)(b), 60(j), (j.1) and (l), 74.5(12)(a), 146.01(3)(a) and 146.02(3)(a), Parts X.1 and X.5, and section 214.1 of the Income Tax Regulations, a contribution made by an individual to an account of the individual, or of the individual's spouse or common-law partner, under a specified pension plan is deemed to be a premium paid by the individual to a registered retirement savings plan under which the individual, or the spouse or common-law partner, is the annuitant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_1, and_assoc]

end rule_ITA_146_21_1

namespace rule_ITA_146_21_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The purpose is one of those listed in subsection 146(21.2), or a regulation made under subsection 147.1(18)" = true ∧
    x.candidate "For the purposes of the provisions listed in subsection (21.2) and of any regulations made under subsection 147.1(18), an individual's account under a specified pension plan is deemed to be a registered retirement savings plan under which the individual is the annuitant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_2, and_assoc]

end rule_ITA_146_21_2

namespace rule_ITA_146_21_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The purpose is one of subsections 146(8.3) to (8.7)" = true ∧
    x.premise "An individual receives a payment from a specified pension plan" = true ∧
    x.candidate "For the purposes of subsections (8.3) to (8.7), a payment received by an individual from a specified pension plan is deemed to be a payment received by the individual from a registered retirement savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_21_3, and_assoc]

end rule_ITA_146_21_3

namespace rule_ITA_146_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister so directs" = true ∧
    x.candidate "Paragraphs (a) to (c) of subsection (22) apply if the Minister so directs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_22, and_assoc]

end rule_ITA_146_22

namespace rule_ITA_146_22_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_22_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister so directs" = true ∧
    x.premise "An amount is paid by an individual in a taxation year as a premium, other than an amount paid in the first 60 days of the year" = true ∧
    x.defeats "146(5)" = false ∧
    x.defeats "146(5.1)" = false ∧
    x.candidate "If the Minister so directs, an amount paid by an individual in a taxation year as a premium, other than an amount paid in the first 60 days of the year, is deemed to have been paid at the beginning of the year and not at the time it was actually paid, except for the purposes of subparagraphs (5)(a)(iv.1) and (5.1)(a)(iv)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_22_A, and_assoc]

end rule_ITA_146_22_A

namespace rule_ITA_146_22_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_22_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the individual" = true ∧
    x.premise "The Minister so directs" = true ∧
    x.premise "The designation is in writing" = true ∧
    x.invoked "If the Minister so directs, all or part of the amount may be designated in writing by the individual for the purpose of paragraph 60(j), (j.1) or (l) or subsection 146.01(3) or 146.02(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_22_B, and_assoc]

end rule_ITA_146_22_B

namespace rule_ITA_146_22_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_22_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The Minister so directs" = true ∧
    x.premise "A designation is made under paragraph 146(22)(b)" = true ∧
    x.candidate "If the Minister so directs, the designation is deemed to have been made in the individual's return of income for the preceding taxation year or in a prescribed form filed with that return, as the case may be." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_22_C, and_assoc]

end rule_ITA_146_22_C

namespace rule_ITA_146_01_1_ANN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_ANN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.01, annuitant has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_ANN, and_assoc]

end rule_ITA_146_01_1_ANN

namespace rule_ITA_146_01_1_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.01, benefit has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_BEN, and_assoc]

end rule_ITA_146_01_1_BEN

namespace rule_ITA_146_01_1_CD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_CD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Amount received before March 2, 1993: the completion date is October 1, 1993" = true ∧
    x.premise "Amount received after March 1, 1993 and before March 2, 1994: the completion date is October 1, 1994" = true ∧
    x.premise "In any other case: the completion date is October 1 of the calendar year following the calendar year in which the amount was received" = true ∧
    x.candidate "The completion date in respect of an amount an individual received is October 1, 1993 if the amount was received before March 2, 1993; October 1, 1994 if it was received after March 1, 1993 and before March 2, 1994; and in any other case October 1 of the calendar year after the calendar year in which it was received." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_CD, and_assoc]

end rule_ITA_146_01_1_CD

namespace rule_ITA_146_01_1_DW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_DW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Amount received by the individual as a benefit out of or under a registered retirement savings plan" = true ∧
    x.premise "Received under the individual's written request in the prescribed form referred to in paragraph (a) of one of the three named definitions" = true ∧
    x.candidate "A designated withdrawal of an individual is an amount the individual received, as a benefit out of or under a registered retirement savings plan, under the individual's written request in the prescribed form referred to in paragraph (a) of the definition eligible amount (as that definition read for amounts received before 1999), paragraph (a) of the definition regular eligible amount, or paragraph (a) of the definition supplemental eligible amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_DW, and_assoc]

end rule_ITA_146_01_1_DW

namespace rule_ITA_146_01_1_EA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_EA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An eligible amount of an individual is a regular eligible amount or a supplemental eligible amount of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_EA, and_assoc]

end rule_ITA_146_01_1_EA

namespace rule_ITA_146_01_1_EP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_EP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the premium was designated by the individual for the purposes of paragraph 60(j), 60(j.1), 60(j.2) or 60(l)" = true ∧
    x.premise "Paragraph (b): the premium was an amount transferred directly from a FHSA, registered retirement savings plan, registered pension plan, registered retirement income fund or deferred profit sharing plan" = true ∧
    x.premise "Paragraph (c): the premium was deductible under subsection 146(6.1) in computing the individual's income for any taxation year" = true ∧
    x.premise "Paragraph (d): the premium was deducted in computing the individual's income for the 1991 taxation year" = true ∧
    x.candidate "An excluded premium in respect of an individual is a premium under a registered retirement savings plan that meets any one of four descriptions: designated by the individual under paragraph 60(j), 60(j.1), 60(j.2) or 60(l); transferred directly from a FHSA, registered retirement savings plan, registered pension plan, registered retirement income fund or deferred profit sharing plan; deductible under subsection 146(6.1) in computing the individual's income for any taxation year; or deducted in computing the individual's income for the 1991 taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_EP, and_assoc]

end rule_ITA_146_01_1_EP

namespace rule_ITA_146_01_1_EXW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_EXW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): an eligible amount received by the individual" = true ∧
    x.premise "Paragraph (b): a particular amount (other than an eligible amount) received while the individual was resident in Canada and in a calendar year, where (i) it would be an eligible amount if the definition regular eligible amount were read without paragraphs (c) and (g) and the definition supplemental eligible amount without paragraphs (d) and (f)" = true ∧
    x.premise "Paragraph (b)(ii): a payment (other than an excluded premium) equal to the particular amount is made by the individual under a retirement saving plan that is, at the end of the taxation year of the payment, a registered retirement savings plan of which the individual is the annuitant" = true ∧
    x.premise "Paragraph (b)(iii): the payment is made before the particular time, which is (A) where the individual was not resident in Canada when filing the return for the year of receipt, the earlier of the end of the following calendar year and the time the return was filed; (B) where (A) does not apply and the amount would, but for subclause (2)(c)(ii)(A)(II), be an eligible amount, the end of the second following calendar year; (C) in any other case, the end of the following calendar year" = true ∧
    x.premise "Paragraph (b)(iv): either (A) if the particular time is before 2000, the payment is made as a repayment of the particular amount to the issuer of the plan from which it was received, no other payment is made as a repayment of it, and the issuer is notified in prescribed form at the time of payment; or (B) the payment is made after 1999 and before the particular time and is designated under that clause, and no other payment, as a repayment of the particular amount in prescribed form filed with the Minister on or before the particular time (or such later time as the Minister accepts)" = true ∧
    x.premise "Paragraph (c): an amount (other than an eligible amount) received in a calendar year before 1999 that would be an eligible amount if the definition eligible amount, as it applied to amounts received before 1999, were read without paragraphs (c) and (e), where the individual (i) died before the end of the following calendar year, and (ii) was resident in Canada throughout the period from just after receipt to death" = true ∧
    x.premise "Paragraph (d): a particular amount (other than an eligible amount) received while resident in Canada and in a calendar year, where (i) it would be a regular eligible amount if subsection (2.1) were read without its subparagraph (a)(iii), (ii) a payment (other than an excluded premium) equal to it is made by the individual under a retirement saving plan that is, at the end of the taxation year of the payment, a registered retirement savings plan of which the individual is the annuitant, and (iii) the payment is made before the end of the second calendar year after the calendar year that includes the particular time referred to in subsection (2.1)" = true ∧
    x.defeats "146.01(2)(c)" = false ∧
    x.candidate "An excluded withdrawal of an individual is one of four things: an eligible amount the individual received; a particular amount (not an eligible amount) received while resident in Canada that would be an eligible amount under the stated modified readings and that the individual repays to a registered retirement savings plan in time and in the manner described; a pre-1999 amount (not an eligible amount) that would be an eligible amount under the pre-1999 definition read without paragraphs (c) and (e), where the individual died before the end of the following calendar year after being resident in Canada throughout; or a particular amount (not an eligible amount) received while resident in Canada that would be a regular eligible amount if subsection (2.1) were read without its subparagraph (a)(iii), and that the individual repays within the stated time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_EXW, and_assoc]

end rule_ITA_146_01_1_EXW

namespace rule_ITA_146_01_1_HBPB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_HBPB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Measured at the time in question" = true ∧
    x.premise "Eligible amounts received at or before that time, less amounts designated under subsection (3) for taxation years ended before that time, less amounts included under subsection (4) or (5) for taxation years ended before that time" = true ∧
    x.candidate "The HBP balance of an individual at any time is the amount, if any, by which the total of all eligible amounts the individual received at or before that time exceeds the total of (a) all amounts the individual designated under subsection (3) for taxation years that ended before that time and (b) all amounts included under subsection (4) or (5) in computing the individual's income for a taxation year that ended before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_HBPB, and_assoc]

end rule_ITA_146_01_1_HBPB

namespace rule_ITA_146_01_1_ISS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_ISS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.01, issuer has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_ISS, and_assoc]

end rule_ITA_146_01_1_ISS

namespace rule_ITA_146_01_1_PP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_PP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the period begins at the beginning of a calendar year in which the individual receives an eligible amount" = true ∧
    x.premise "Paragraph (b): the period ends immediately before the beginning of the first subsequent calendar year at the beginning of which the individual's HBP balance is nil" = true ∧
    x.candidate "A participation period of an individual is each period that begins at the beginning of a calendar year in which the individual receives an eligible amount and ends immediately before the beginning of the first later calendar year at the beginning of which the individual's HBP balance is nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_PP, and_assoc]

end rule_ITA_146_01_1_PP

namespace rule_ITA_146_01_1_PREM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_PREM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.01, premium has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_PREM, and_assoc]

end rule_ITA_146_01_1_PREM

namespace rule_ITA_146_01_1_QH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_QH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): a housing unit located in Canada" = true ∧
    x.premise "Paragraph (b): a share of the capital stock of a cooperative housing corporation, the holder of which is entitled to possession of a housing unit located in Canada" = true ∧
    x.premise "Where the context so requires, a reference to a qualifying home that is a share described in paragraph (b) means the housing unit to which the share relates" = true ∧
    x.candidate "A qualifying home is a housing unit located in Canada, or a share of the capital stock of a cooperative housing corporation whose holder is entitled to possession of a housing unit located in Canada. Where the context so requires, a reference to a qualifying home that is such a share means the housing unit to which the share relates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_QH, and_assoc]

end rule_ITA_146_01_1_QH

namespace rule_ITA_146_01_1_REA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_REA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the amount is received under the individual's written request in a prescribed form setting out the location of a qualifying home that the individual has begun, or intends not later than one year after its acquisition by the individual to begin, using as a principal place of residence" = true ∧
    x.premise "Paragraph (b): the individual entered into an agreement in writing before the particular time for the acquisition of the qualifying home or with respect to its construction" = true ∧
    x.premise "Paragraph (c): the individual (i) acquires the qualifying home (or a replacement property for it) before the completion date in respect of the amount, or (ii) dies before the end of the calendar year that includes that completion date" = true ∧
    x.premise "Paragraph (d): neither the individual nor the individual's spouse or common-law partner acquired the qualifying home more than 30 days before the particular time" = true ∧
    x.premise "Paragraph (e): the individual did not have an owner-occupied home in the period that began at the beginning of the fourth preceding calendar year that ended before the particular time and ended on the 31st day before the particular time" = true ∧
    x.premise "Paragraph (f): the individual's spouse or common-law partner did not, in the paragraph (e) period, have an owner-occupied home (i) that the individual inhabited during the marriage or common-law partnership, or (ii) that was a share of a cooperative housing corporation relating to a housing unit the individual inhabited during the marriage or common-law partnership" = true ∧
    x.premise "Paragraph (g): the individual (i) acquired the qualifying home before the particular time and is resident in Canada at that time, or (ii) is resident in Canada throughout the period from the particular time to the earlier of the individual's death and the earliest time the individual acquires the qualifying home or a replacement property for it" = true ∧
    x.premise "Paragraph (h): the total of the amount and all other eligible amounts received by the individual in the calendar year that includes the particular time does not exceed $60,000" = true ∧
    x.premise "Paragraph (i): the individual's HBP balance at the beginning of the calendar year that includes the particular time is nil" = true ∧
    x.candidate "A regular eligible amount of an individual is an amount the individual received at a particular time as a benefit out of or under a registered retirement savings plan if nine conditions are all met: a written request in prescribed form naming the qualifying home; a written agreement to acquire or build it made before the particular time; acquisition before the completion date or death before the end of the year that includes it; no acquisition of the home by the individual or the spouse or common-law partner more than 30 days before the particular time; no owner-occupied home for the individual in the stated period; none for the spouse or common-law partner in that period (of the two kinds described); Canadian residence as described; a total of eligible amounts received in the calendar year not above $60,000; and an HBP balance of nil at the beginning of that calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_REA, and_assoc]

end rule_ITA_146_01_1_REA

namespace rule_ITA_146_01_1_RP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_RP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the individual or the specified disabled person agrees to acquire, or begins the construction of, the other qualifying home at a particular time that is after the latest time the individual made a request described in the definition designated withdrawal in respect of the particular qualifying home" = true ∧
    x.premise "Paragraph (b): at the particular time, the individual intends it to be used by the individual or the specified disabled person as a principal place of residence not later than one year after its acquisition" = true ∧
    x.premise "Paragraph (c): none of the individual, the individual's spouse or common-law partner, the specified disabled person or that person's spouse or common-law partner had acquired it before the particular time" = true ∧
    x.candidate "A replacement property for a particular qualifying home, in respect of an individual or of a specified disabled person in respect of the individual, is another qualifying home that meets three conditions: the individual or the specified disabled person agrees to acquire it, or begins its construction, after the latest request made in respect of the particular qualifying home; the individual intends it to be used as a principal place of residence by the individual or the specified disabled person not later than one year after its acquisition; and none of the individual, the individual's spouse or common-law partner, the specified disabled person or that person's spouse or common-law partner had acquired it before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_RP, and_assoc]

end rule_ITA_146_01_1_RP

namespace rule_ITA_146_01_1_SDP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_SDP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the person is the individual or is related at that time to the individual" = true ∧
    x.premise "Paragraph (b): the person would be entitled to a deduction under subsection 118.3(1) in computing tax payable under this Part for the person's taxation year that includes that time if that subsection were read without reference to paragraph (c) of that subsection" = true ∧
    x.candidate "A specified disabled person in respect of an individual at any time is a person who is the individual or is related to the individual at that time, and who would be entitled to a deduction under subsection 118.3(1) for the person's taxation year that includes that time if that subsection were read without reference to its paragraph (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_SDP, and_assoc]

end rule_ITA_146_01_1_SDP

namespace rule_ITA_146_01_1_SEA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_SEA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the amount is received under the individual's written request in a prescribed form identifying a specified disabled person in respect of the individual and setting out the location of a qualifying home (i) that has begun to be used by that person as a principal place of residence, or (ii) that the individual intends to be used by that person as a principal place of residence not later than one year after its first acquisition after the particular time" = true ∧
    x.premise "Paragraph (b): the purpose of receiving the amount is to enable the specified disabled person to live (i) in a dwelling that is more accessible by that person or in which that person is more mobile or functional, or (ii) in an environment better suited to the personal needs and care of that person" = true ∧
    x.premise "Paragraph (c): the individual or the specified disabled person entered into an agreement in writing before the particular time for the acquisition of the qualifying home or with respect to its construction" = true ∧
    x.premise "Paragraph (d): either (i) the individual or the specified disabled person acquires the qualifying home (or a replacement property for it) after 1998 and before the completion date in respect of the amount, or (ii) the individual dies before the end of the calendar year that includes that completion date" = true ∧
    x.premise "Paragraph (e): none of the individual, the individual's spouse or common-law partner, the specified disabled person or that person's spouse or common-law partner acquired the qualifying home more than 30 days before the particular time" = true ∧
    x.premise "Paragraph (f): either (i) the individual or the specified disabled person acquired the qualifying home before the particular time and the individual is resident in Canada at that time, or (ii) the individual is resident in Canada throughout the period from the particular time to the earlier of the individual's death and the earliest time at which the individual or the specified disabled person acquires the qualifying home or a replacement property for it" = true ∧
    x.premise "Paragraph (g): the total of the amount and all other eligible amounts received by the individual in the calendar year that includes the particular time does not exceed $60,000" = true ∧
    x.premise "Paragraph (h): the individual's HBP balance at the beginning of the calendar year that includes the particular time is nil" = true ∧
    x.candidate "A supplemental eligible amount of an individual is an amount the individual received at a particular time as a benefit out of or under a registered retirement savings plan if eight conditions are all met: a written request in prescribed form identifying a specified disabled person and the qualifying home; a purpose of enabling that person to live in a more accessible dwelling or a better-suited environment; a written agreement to acquire or build the home made before the particular time; acquisition after 1998 and before the completion date, or the individual's death before the end of the year that includes it; no acquisition more than 30 days before the particular time by the individual, the spouse or common-law partner, the specified disabled person or that person's spouse or common-law partner; Canadian residence as described; a total of eligible amounts received in the calendar year not above $60,000; and an HBP balance of nil at the beginning of that calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_1_SEA, and_assoc]

end rule_ITA_146_01_1_SEA

namespace rule_ITA_146_01_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who acquires a qualifying home jointly with others" = true ∧
    x.premise "The individual acquired the qualifying home jointly with one or more other persons" = true ∧
    x.candidate "For the purposes of section 146.01, an individual is considered to have acquired a qualifying home if the individual acquired it jointly with one or more other persons." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_A, and_assoc]

end rule_ITA_146_01_2_A

namespace rule_ITA_146_01_2_A_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_A_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who owns a housing unit or a share of a cooperative housing corporation" = true ∧
    x.premise "At that time the individual owns, whether jointly with another person or otherwise, a housing unit or a share of the capital stock of a cooperative housing corporation" = true ∧
    x.premise "Subparagraph (i): the housing unit is inhabited by the individual as the individual's principal place of residence at that time" = true ∧
    x.premise "Subparagraph (ii): the share was acquired for the purpose of acquiring a right to possess a housing unit owned by the corporation and that unit is inhabited by the individual as the individual's principal place of residence at that time" = true ∧
    x.candidate "For the purposes of section 146.01, an individual is considered to have an owner-occupied home at any time where, at that time, the individual owns (jointly or otherwise) a housing unit or a share of the capital stock of a cooperative housing corporation, and the housing unit is inhabited by the individual as the individual's principal place of residence at that time, or the share was acquired to obtain a right to possess a housing unit owned by the corporation and that unit is so inhabited." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_A_1, and_assoc]

end rule_ITA_146_01_2_A_1

namespace rule_ITA_146_01_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who agrees to acquire a condominium unit" = true ∧
    x.premise "The individual agrees to acquire a condominium unit" = true ∧
    x.premise "Does not apply for the purposes of paragraphs (d) and (g) of the definition regular eligible amount and paragraphs (e) and (f) of the definition supplemental eligible amount in subsection (1)" = true ∧
    x.defeats "146.01(1)" = false ∧
    x.candidate "For the purposes of section 146.01, except for the purposes of paragraphs (d) and (g) of the definition regular eligible amount and paragraphs (e) and (f) of the definition supplemental eligible amount, an individual who agrees to acquire a condominium unit is deemed to have acquired it on the day the individual is entitled to immediate vacant possession of it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_B, and_assoc]

end rule_ITA_146_01_2_B

namespace rule_ITA_146_01_2_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual, or a specified disabled person in respect of the individual, who has not yet acquired the qualifying home by the completion date" = true ∧
    x.premise "Subparagraph (i): neither the qualifying home nor a replacement property for it was acquired by the individual or the specified disabled person before the completion date" = true ∧
    x.premise "Subparagraph (ii)(A): the individual or the specified disabled person (I) is obliged under the terms of a written agreement in effect on the completion date to acquire the qualifying home (or a replacement property for it) on or after that date, and (II) acquires the qualifying home or a replacement property for it before the day that is one year after that completion date" = true ∧
    x.premise "Subparagraph (ii)(B): the individual or the specified disabled person made payments, the total of which equalled or exceeded the total of all designated withdrawals received by the individual in respect of the qualifying home, (I) to persons with whom the individual was dealing at arm's length, (II) in respect of the construction of the qualifying home or a replacement property for it, and (III) in the period that begins when the individual first received a designated withdrawal in respect of the qualifying home and ends before that completion date" = true ∧
    x.premise "Does not apply for the purposes of subparagraph (g)(ii) of the definition regular eligible amount and subparagraph (f)(ii) of the definition supplemental eligible amount" = true ∧
    x.defeats "146.01(1)" = false ∧
    x.candidate "For the purposes of section 146.01, except for the purposes of subparagraph (g)(ii) of the definition regular eligible amount and subparagraph (f)(ii) of the definition supplemental eligible amount, the individual or the specified disabled person is deemed to have acquired the qualifying home, before the completion date in respect of a designated withdrawal, if neither the home nor a replacement property was acquired before that date and either a written agreement to acquire the home or a replacement property on or after that date is in effect on that date and the acquisition occurs within one year after it, or the individual or the specified disabled person made construction payments, at arm's length and in the stated period, totalling at least all designated withdrawals received in respect of the home." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_C, and_assoc]

end rule_ITA_146_01_2_C

namespace rule_ITA_146_01_2_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who receives an amount in January" = true ∧
    x.premise "Subparagraph (i): the amount is received in January of the particular year (or at such later time as is acceptable to the Minister)" = true ∧
    x.premise "Subparagraph (ii): the amount would not be an eligible amount if section 146.01 were read without reference to this paragraph" = true ∧
    x.premise "Subparagraph (iii): the amount would be an eligible amount if the definition regular eligible amount were read without reference to paragraph (i) of that definition and the definition supplemental eligible amount were read without reference to paragraph (h) of that definition" = true ∧
    x.candidate "For the purposes of section 146.01, an amount received in a particular calendar year is deemed to have been received at the end of the preceding calendar year, and not at any other time, if it is received in January of the particular year (or later if the Minister accepts), it would not be an eligible amount if section 146.01 were read without this paragraph, and it would be an eligible amount if the definition regular eligible amount were read without its paragraph (i) and the definition supplemental eligible amount without its paragraph (h)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_D, and_assoc]

end rule_ITA_146_01_2_D

namespace rule_ITA_146_01_2_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual separated from a spouse or common-law partner because of a breakdown of the relationship" = true ∧
    x.premise "Subparagraph (i)(A): at the particular time the individual is living separate and apart from the individual's spouse or common-law partner because of a breakdown of their marriage or common-law partnership" = true ∧
    x.premise "Subparagraph (i)(B): the individual has been living separate and apart for a period of at least 90 days" = true ∧
    x.premise "Subparagraph (i)(C): the individual began living separate and apart in the calendar year that includes the particular time or any time in the four preceding calendar years" = true ∧
    x.premise "Subparagraph (ii): in the absence of this subsection, the individual would not be precluded from having a regular eligible amount because of paragraph (f) of that definition in respect of a spouse or common-law partner (other than the one referred to in clauses (i)(A) to (C))" = true ∧
    x.premise "Subparagraph (iii)(A) or (B): where the individual has an owner-occupied home at the particular time, (A) the home is not the qualifying home referred to in that definition and the individual disposes of it no later than the end of the second calendar year after the calendar year that includes the particular time, or (B) the individual acquires the interest, or for civil law the right, of the spouse or common-law partner in the home" = true ∧
    x.candidate "For the purposes of the definition regular eligible amount, and notwithstanding paragraph (2)(a.1), an individual and the individual's spouse or common-law partner are deemed not to have an owner-occupied home in a period ending before the particular time if three conditions hold at that time: the individual is living separate and apart from the spouse or common-law partner because of a breakdown, has done so for at least 90 days, and began doing so in the calendar year that includes that time or in the four preceding calendar years; absent this subsection the individual would not be precluded under paragraph (f) of that definition, in respect of another spouse or common-law partner; and, if the individual has an owner-occupied home at that time, either it is not the qualifying home and the individual disposes of it by the end of the second calendar year after the year that includes that time, or the individual acquires the spouse's or partner's interest (or, for civil law, right) in it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_1_A, and_assoc]

end rule_ITA_146_01_2_1_A

namespace rule_ITA_146_01_2_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual to whom paragraph (2.1)(a) applies" = true ∧
    x.premise "Paragraph (a) of this subsection applies to the individual" = true ∧
    x.premise "The individual has an owner-occupied home at the particular time referred to in paragraph (a)" = true ∧
    x.premise "The individual acquires the interest, or for civil law the right, of a spouse or common-law partner in the home" = true ∧
    x.candidate "For the purposes of the definition regular eligible amount, and notwithstanding paragraph (2)(a.1), if an individual to whom paragraph (a) applies has an owner-occupied home at the particular time and acquires the spouse's or common-law partner's interest (or, for civil law, right) in it, the individual is deemed, for the purposes of paragraphs (c) and (d) of that definition, to have acquired a qualifying home on the date of that acquisition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_2_1_B, and_assoc]

end rule_ITA_146_01_2_1_B

namespace rule_ITA_146_01_3

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_3.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "The designation is a single amount for the taxation year" = true ∧
    x.premise "Made in a prescribed form filed with the individual's return of income for the year" = true ∧
    x.premise "The amount does not exceed the lesser of the paragraph (a) total and the paragraph (b) excess" = true ∧
    x.premise "The paragraph (a) total leaves out excluded premiums" = true ∧
    x.premise "The paragraph (a) total leaves out repayments to which paragraph (b) or (d) of the definition excluded withdrawal in subsection (1) applies" = true ∧
    x.premise "The paragraph (a) total leaves out amounts paid by the individual in the first 60 days of the year that can reasonably be considered to have been deducted in computing the individual's income, or designated under this subsection, for the preceding taxation year" = true ∧
    x.premise "The paragraph (a) total counts amounts paid by the individual in the year or within 60 days after the end of the year under a retirement savings plan that is at the end of the year or the following taxation year a registered retirement savings plan under which the individual is the annuitant" = true ∧
    x.invoked "An individual may designate a single amount for a taxation year, in a prescribed form filed with the return of income for the year, if the amount does not exceed the lesser of two figures. The first is the total of all amounts paid by the individual in the year or within 60 days after its end under a retirement savings plan that is, at the end of the year or the following taxation year, a registered retirement savings plan under which the individual is the annuitant (leaving out excluded premiums, repayments to which paragraph (b) or (d) of the definition excluded withdrawal applies, and amounts paid in the first 60 days of the year that can reasonably be considered to have been deducted or designated for the preceding year). The second is the amount, if any, by which the total of all eligible amounts received before the end of the year exceeds the total of amounts designated under this subsection for preceding years and amounts included under subsection 146.01(4) or (5) for preceding years. The formula states that ceiling; the first figure is carried as one variable because its carve-outs are described in words." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_3, and_assoc]

end rule_ITA_146_01_3

namespace rule_ITA_146_01_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual with a taxation year included in a participation period" = true ∧
    x.premise "The taxation year is included in a participation period of the individual" = true ∧
    x.premise "A is nil where the individual died or ceased to be resident in Canada in the year, or the completion date in respect of an eligible amount was in the year; otherwise the total of eligible amounts received in preceding taxation years included in the period" = true ∧
    x.premise "B is nil if the completion date in respect of an eligible amount was in the preceding taxation year; otherwise the total of amounts designated under subsection (3) for preceding years included in the period" = true ∧
    x.premise "C is the total of amounts included under subsection (4) or (5) for preceding taxation years included in the period" = true ∧
    x.premise "D is the lesser of 14 and the number of taxation years ending in the period that begins on January 1, 1995 where the completion date was before 1995, or otherwise on January 1 of the first calendar year after the completion date, and ends at the beginning of the year" = true ∧
    x.premise "E is the total of amounts designated under subsection (3) for the year and any preceding year included in the period if the completion date was in the preceding taxation year; otherwise the amount designated under subsection (3) for the year" = true ∧
    x.defeats "146.01(4.1)" = false ∧
    x.performed "Subject to subsection (4.1), an individual must include in computing income for a taxation year included in a participation period the amount given by the formula [(A - B - C) / (15 - D)] - E, where A, B, C, D and E are described in the subsection by reference to eligible amounts received, completion dates, amounts designated under subsection (3), earlier inclusions, and a count of taxation years capped at 14. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_4, and_assoc]

end rule_ITA_146_01_4

namespace rule_ITA_146_01_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who received an eligible amount with a completion date after 2022 and before 2030" = true ∧
    x.premise "The completion date in respect of an eligible amount received by the individual is after 2022 and before 2030" = true ∧
    x.defeats "146.01(4)" = false ∧
    x.defeats "146.01(4)" = false ∧
    x.defeats "146.01(4)" = false ∧
    x.defeats "146.01(4)" = false ∧
    x.candidate "Where the completion date in respect of an eligible amount received by an individual is after 2022 and before 2030, four parts of subsection (4) are read differently: subparagraphs (a)(i) and (ii) of the description of A gain a third case, where subsection (4.2) applies; paragraph (a) of the description of B turns on whether A, so read, was nil in the preceding year; the reference to the first calendar year in paragraph (b) of the description of D becomes the fourth calendar year; and paragraph (a) of the description of E applies if the preceding taxation year is the year that includes the completion date or one of the three taxation years immediately following it. The replacement wording is quoted in the provision and is not restated here. This kind carries the gate; the four substitutions are recorded as exception edges because no edge kind states a reading substitution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_4_1, and_assoc]

end rule_ITA_146_01_4_1

namespace rule_ITA_146_01_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who received an eligible amount" = true ∧
    x.premise "Paragraph (a): the year is 2024 and the completion date in respect of the amount was in 2023" = true ∧
    x.premise "Paragraph (b): the year is 2025 and the completion date was in 2023 or 2024" = true ∧
    x.premise "Paragraph (c): the year is 2026 and the completion date was in 2023, 2024 or 2025" = true ∧
    x.premise "Paragraph (d): the year is 2027 and the completion date was in 2024, 2025 or 2026" = true ∧
    x.premise "Paragraph (e): the year is 2028 and the completion date was in 2025, 2026 or 2027" = true ∧
    x.premise "Paragraph (f): the year is 2029 and the completion date was in 2026, 2027 or 2028" = true ∧
    x.premise "Paragraph (g): the year is 2030 and the completion date was in 2027, 2028 or 2029" = true ∧
    x.premise "Paragraph (h): the year is 2031 and the completion date was in 2028 or 2029" = true ∧
    x.premise "Paragraph (i): the year is 2032 and the completion date was in 2029" = true ∧
    x.candidate "Subsection (4.2) applies to a taxation year and to an eligible amount received by an individual in nine paired cases: 2024 with a completion date in 2023; 2025 with 2023 or 2024; 2026 with 2023, 2024 or 2025; 2027 with 2024, 2025 or 2026; 2028 with 2025, 2026 or 2027; 2029 with 2026, 2027 or 2028; 2030 with 2027, 2028 or 2029; 2031 with 2028 or 2029; and 2032 with 2029." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_4_2, and_assoc]

end rule_ITA_146_01_4_2

namespace rule_ITA_146_01_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who ceases to be resident in Canada" = true ∧
    x.premise "At any time in a taxation year the individual ceases to be resident in Canada" = true ∧
    x.premise "The inclusion is for the period in the year during which the individual was resident in Canada" = true ∧
    x.performed "Where at any time in a taxation year an individual ceases to be resident in Canada, the individual must include in income for the period in the year during which the individual was resident in Canada the amount, if any, by which the total of all eligible amounts received in the year or a preceding taxation year exceeds the total of (b) amounts designated under subsection 146.01(3) in respect of amounts paid not later than 60 days after that time and before the individual files a return of income for the year, and (c) amounts included under subsection (4) or this subsection for preceding taxation years." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_5, and_assoc]

end rule_ITA_146_01_5

namespace rule_ITA_146_01_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who dies" = true ∧
    x.premise "The individual dies at any time in a taxation year" = true ∧
    x.performed "If an individual dies at any time in a taxation year, the individual's income for the year must include the amount, if any, by which the individual's HBP balance immediately before that time exceeds the amount the individual designated under subsection (3) for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_6, and_assoc]

end rule_ITA_146_01_6

namespace rule_ITA_146_01_7_A

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_A.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who dies, where a spouse or common-law partner and the legal representatives so elect" = true ∧
    x.premise "A spouse or common-law partner of the individual was resident in Canada immediately before the individual's death at a particular time in a taxation year" = true ∧
    x.premise "The spouse or common-law partner and the individual's legal representatives jointly elect in writing in the individual's return of income for the year" = true ∧
    x.defeats "146.01(6)" = false ∧
    x.candidate "Where a spouse or common-law partner who was resident in Canada immediately before the individual's death and the individual's legal representatives jointly so elect in writing in the individual's return of income for the year, subsection (6) does not apply to the individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_A, and_assoc]

end rule_ITA_146_01_7_A

namespace rule_ITA_146_01_7_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a spouse or common-law partner who joins in the election" = true ∧
    x.premise "The election described in the chapeau of subsection (7) is made" = true ∧
    x.defeats "146.01(6)" = false ∧
    x.candidate "Where the election under subsection (7) is made, the spouse or common-law partner is deemed to have received a particular eligible amount at the particular time (the time of death) equal to the amount that, but for this subsection, would be determined under subsection (6) in respect of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_B, and_assoc]

end rule_ITA_146_01_7_B

namespace rule_ITA_146_01_7_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a spouse or common-law partner who joins in the election" = true ∧
    x.premise "The election described in the chapeau of subsection (7) is made" = true ∧
    x.premise "Subparagraph (i): the spouse or common-law partner received an eligible amount before the death (other than one received in a participation period that ended before the beginning of the year): the completion date in respect of that amount" = true ∧
    x.premise "Subparagraph (ii): in any other case, the completion date in respect of the last eligible amount received by the individual" = true ∧
    x.candidate "Where the election under subsection (7) is made, for the purposes of subsection (4) and paragraph (d), the completion date in respect of the particular amount is deemed to be the completion date in respect of any eligible amount the spouse or common-law partner received before the death (other than one received in a participation period of the spouse or partner that ended before the beginning of the year), and otherwise the completion date in respect of the last eligible amount received by the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_C, and_assoc]

end rule_ITA_146_01_7_C

namespace rule_ITA_146_01_7_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a spouse or common-law partner who joins in the election" = true ∧
    x.premise "The election described in the chapeau of subsection (7) is made" = true ∧
    x.candidate "Where the election under subsection (7) is made, for the purpose of subsection (4) the completion date in respect of each eligible amount the spouse or common-law partner received after the death and before the end of the spouse's or partner's participation period that includes the time of death is deemed to be the completion date in respect of the particular amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_01_7_D, and_assoc]

end rule_ITA_146_01_7_D

namespace rule_ITA_146_02_1_ANN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_ANN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.02, annuitant has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_ANN, and_assoc]

end rule_ITA_146_02_1_ANN

namespace rule_ITA_146_02_1_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.02, benefit has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_BEN, and_assoc]

end rule_ITA_146_02_1_BEN

namespace rule_ITA_146_02_1_EA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_EA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the particular amount is received after 1998 under the individual's written request in a prescribed form" = true ∧
    x.premise "Paragraph (b): in the form the individual designates a person (the designated person) who is the individual or the individual's spouse or common-law partner" = true ∧
    x.premise "Paragraph (c): the total of the particular amount and all other eligible amounts received by the individual at or before the particular time and in the year does not exceed $10,000" = true ∧
    x.premise "Paragraph (d): the total of the particular amount and all other eligible amounts received by the individual at or before the particular time (other than amounts received in participation periods that ended before the year) does not exceed $20,000" = true ∧
    x.premise "Paragraph (e): the individual did not receive an eligible amount at or before the particular time in respect of which someone other than the designated person was designated (other than an amount received in a participation period that ended before the year)" = true ∧
    x.premise "Paragraph (f): the designated person (i) is enrolled at the particular time as a full-time student in a qualifying educational program, or (ii) has received written notification before the particular time of being absolutely or contingently entitled to enrol before March of the following year as a full-time student in a qualifying educational program" = true ∧
    x.premise "Paragraph (g): the individual is resident in Canada throughout the period that begins at the particular time and ends immediately before the earlier of the beginning of the following year and the time of the individual's death" = true ∧
    x.premise "Paragraph (h): except where the individual dies after the particular time and before April of the following year, the designated person is enrolled as a full-time student in a qualifying educational program after the particular time and before March of the following year and (i) completes the program before April of the following year, (ii) does not withdraw from the program before April of the following year, or (iii) less than 75% of the tuition paid, after the beginning of the year and before April of the following year, in respect of the designated person and the program is refundable" = true ∧
    x.premise "Paragraph (i): if an eligible amount was received by the individual before the year, the particular time is neither (i) in the individual's repayment period for the participation period that includes the particular time, nor (ii) after January (or a later month where the Minister so permits) of the fifth calendar year of that participation period" = true ∧
    x.candidate "An eligible amount of an individual is a particular amount received at a particular time in a calendar year as a benefit out of or under a registered retirement savings plan if nine conditions are all met: receipt after 1998 under a written request in prescribed form; designation in the form of the individual or the individual's spouse or common-law partner as the designated person; a calendar-year total of eligible amounts not above $10,000; a participation-period total not above $20,000; no earlier eligible amount for a different designated person; the designated person's full-time enrolment or written notice of entitlement to enrol in a qualifying educational program; Canadian residence of the individual as described; the designated person's enrolment, and completion, non-withdrawal or limited refundable tuition, as described (unless the individual dies in the window); and, where an eligible amount was received before the year, timing outside the repayment period and the fifth-year cut-off." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_EA, and_assoc]

end rule_ITA_146_02_1_EA

namespace rule_ITA_146_02_1_EP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_EP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the premium was designated by the individual for the purpose of paragraph 60(j), (j.1) or (l) or subsection 146.01(3)" = true ∧
    x.premise "Paragraph (b): the premium was a repayment to which paragraph (b) or (d) of the definition excluded withdrawal in subsection 146.01(1) applies" = true ∧
    x.premise "Paragraph (c): the premium was an amount transferred directly from a FHSA, registered retirement savings plan, registered pension plan, registered retirement income fund or deferred profit sharing plan" = true ∧
    x.premise "Paragraph (d): the premium was deductible under subsection 146(6.1) in computing the individual's income for any taxation year" = true ∧
    x.candidate "An excluded premium of an individual is a premium that meets any one of four descriptions: designated by the individual for paragraph 60(j), (j.1) or (l) or subsection 146.01(3); a repayment to which paragraph (b) or (d) of the definition excluded withdrawal in subsection 146.01(1) applies; an amount transferred directly from a FHSA, registered retirement savings plan, registered pension plan, registered retirement income fund or deferred profit sharing plan; or deductible under subsection 146(6.1) in computing the individual's income for any taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_EP, and_assoc]

end rule_ITA_146_02_1_EP

namespace rule_ITA_146_02_1_EXW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_EXW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): an eligible amount received by the individual" = true ∧
    x.premise "Paragraph (b): a particular amount (other than an eligible amount) received while the individual was resident in Canada and in a calendar year, where (i) it would be an eligible amount if the definition eligible amount were read without reference to paragraphs (g) and (h) of that definition" = true ∧
    x.premise "Paragraph (b)(ii): a payment (other than an excluded premium) equal to the particular amount is paid by the individual under a retirement savings plan that is, at the end of the taxation year of payment, a registered retirement savings plan of which the individual is the annuitant" = true ∧
    x.premise "Paragraph (b)(iii): the payment is made before the particular time, which is (A) if the individual was not resident in Canada when filing the return for the year of receipt, the earlier of the end of the following calendar year and the time the return was filed, and (B) in any other case, the end of the following calendar year" = true ∧
    x.premise "Paragraph (b)(iv): the payment (and no other payment) is designated under this subparagraph as a repayment of the particular amount in prescribed form filed with the Minister on or before the particular time (or before such later time as is acceptable to the Minister)" = true ∧
    x.candidate "An excluded withdrawal of an individual is an eligible amount the individual received, or a particular amount (not an eligible amount) received while resident in Canada that would be an eligible amount if the definition eligible amount were read without paragraphs (g) and (h), where the individual pays an equal amount (other than an excluded premium) under a registered retirement savings plan before the stated time and designates that payment, and no other, as a repayment in prescribed form filed with the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_EXW, and_assoc]

end rule_ITA_146_02_1_EXW

namespace rule_ITA_146_02_1_FTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_FTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 118.6(3) applies to the individual for the purpose of computing tax payable under this Part for the year or the following taxation year" = true ∧
    x.candidate "A full-time student in a taxation year includes an individual to whom subsection 118.6(3) applies for the purpose of computing tax payable under Part I (the text says \"this Part\") for the year or the following taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_FTS, and_assoc]

end rule_ITA_146_02_1_FTS

namespace rule_ITA_146_02_1_LLPB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_LLPB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Measured at the time in question" = true ∧
    x.premise "Eligible amounts received at or before that time, less amounts designated under subsection (3) for taxation years ended before that time, less amounts included under subsection (4) or (5) for taxation years ended before that time" = true ∧
    x.candidate "The LLP balance of an individual at any time is the amount, if any, by which the total of all eligible amounts the individual received at or before that time exceeds the total of (a) all amounts designated under subsection (3) by the individual for taxation years that ended before that time and (b) all amounts included under subsection (4) or (5) in computing the individual's income for a taxation year that ended before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_LLPB, and_assoc]

end rule_ITA_146_02_1_LLPB

namespace rule_ITA_146_02_1_PP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_PP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a)(i): the period begins at the beginning of a calendar year in which the individual receives an eligible amount" = true ∧
    x.premise "Paragraph (a)(ii): the individual's LLP balance is nil at the beginning of that year" = true ∧
    x.premise "Paragraph (b): the period ends immediately before the beginning of the first subsequent calendar year at the beginning of which the individual's LLP balance is nil" = true ∧
    x.candidate "A participation period of an individual is each period that begins at the beginning of a calendar year in which the individual receives an eligible amount and at the beginning of which the individual's LLP balance is nil, and ends immediately before the beginning of the first later calendar year at the beginning of which the individual's LLP balance is nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_PP, and_assoc]

end rule_ITA_146_02_1_PP

namespace rule_ITA_146_02_1_PREM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_PREM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.02, premium has the meaning assigned by subsection 146(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_PREM, and_assoc]

end rule_ITA_146_02_1_PREM

namespace rule_ITA_146_02_1_QEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_QEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The program is at a designated educational institution, as defined in subsection 118.6(1)" = true ∧
    x.premise "The program is of not less than three consecutive months duration" = true ∧
    x.premise "The program requires each student taking it to spend not less than ten hours per week on courses or work in the program" = true ∧
    x.premise "Paragraph (a): of a technical or vocational nature designed to furnish a person with skills for, or improve a person's skills in, an occupation, if the program is at an institution described in subparagraph (a)(ii) of the definition designated educational institution" = true ∧
    x.premise "Paragraph (b): at a post-secondary school level, in any other case" = true ∧
    x.candidate "A qualifying educational program is a program at a designated educational institution, as defined in subsection 118.6(1), of not less than three consecutive months duration that requires each student to spend not less than ten hours per week on courses or work in the program, and that is either of a technical or vocational nature designed to furnish or improve a person's skills in an occupation (if the program is at an institution described in subparagraph (a)(ii) of that definition) or, in any other case, at a post-secondary school level." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_QEP, and_assoc]

end rule_ITA_146_02_1_QEP

namespace rule_ITA_146_02_1_RPD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_RPD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a)(i): begins at the beginning of the third calendar year within the participation period if, in each of the second and third calendar years, (A) for calendar years before 2017, the person would not be entitled to claim an amount under subsection 118.6(2) (as it read in the year) in respect of at least three months in the year, if that subsection were read without reference to paragraph (b) of the description of B in that subsection, and (B) for calendar years after 2016, the person would not be a qualifying student (as defined in subsection 118.6(1)) in respect of at least three months in the year, if that definition were read without reference to its subparagraph (a)(ii)" = true ∧
    x.premise "Paragraph (a)(ii): begins at the beginning of the fourth calendar year within the participation period if the same two tests are met in each of the third and fourth calendar years" = true ∧
    x.premise "Paragraph (a)(iii): begins at the beginning of the fifth calendar year within the participation period if the same two tests are met in each of the fourth and fifth calendar years" = true ∧
    x.premise "Paragraph (a)(iv): in any other case, begins at the beginning of the sixth calendar year within the participation period" = true ∧
    x.premise "Paragraph (b): ends at the end of the participation period" = true ∧
    x.candidate "The repayment period of an individual for a participation period, in respect of a person designated under paragraph (b) of the definition eligible amount, is the period, if any, within the participation period that begins at the start of the third, fourth, fifth or sixth calendar year within the participation period and ends at the end of the participation period. It begins at the start of the third calendar year if, in each of the second and third calendar years, the designated person would not be a qualifying student (for years after 2016) or entitled to a subsection 118.6(2) claim (for years before 2017) for at least three months; likewise for the fourth year (third and fourth years) and the fifth year (fourth and fifth years); in any other case it begins at the start of the sixth calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_1_RPD, and_assoc]

end rule_ITA_146_02_1_RPD

namespace rule_ITA_146_02_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the individual who received the amount, and the particular person specified" = true ∧
    x.premise "Paragraph (a): an individual received the particular amount" = true ∧
    x.premise "Paragraph (b): the individual files a prescribed form with the Minister in which the particular person is specified in connection with the receipt of the particular amount" = true ∧
    x.premise "Paragraph (c): the particular amount would be an eligible amount of the individual if (i) the definition were read without reference to paragraphs (b) and (e), and (ii) each reference after paragraph (d) to the designated person were read as the individual or the individual's spouse or common-law partner" = true ∧
    x.premise "Paragraph (d): the Minister so permits" = true ∧
    x.candidate "For the purpose of the definition eligible amount, a particular person is deemed to be the only person in respect of whom a particular amount was designated under paragraph (b) of that definition if the individual received the amount, files a prescribed form with the Minister specifying the person in connection with its receipt, the amount would be an eligible amount if that definition were read without paragraphs (b) and (e) and with the references after paragraph (d) to the designated person read as the individual or the individual's spouse or common-law partner, and the Minister so permits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_2, and_assoc]

end rule_ITA_146_02_2

namespace rule_ITA_146_02_3

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_3.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "The designation is a single amount for the taxation year" = true ∧
    x.premise "Made in prescribed form filed with the individual's return of income for the year" = true ∧
    x.premise "The amount does not exceed the lesser of the paragraph (a) total and the individual's LLP balance at the end of the year" = true ∧
    x.premise "The paragraph (a) total leaves out excluded premiums" = true ∧
    x.premise "The paragraph (a) total leaves out repayments to which paragraph (b) of the definition excluded withdrawal in subsection (1) applies (paragraph (b) only)" = true ∧
    x.premise "The paragraph (a) total leaves out amounts paid by the individual in the first 60 days of the year that can reasonably be considered to have been deducted in computing the individual's income, or designated under this subsection, for the preceding taxation year" = true ∧
    x.premise "The paragraph (a) total counts amounts paid by the individual in the year or within 60 days after the end of the year under a retirement savings plan that is at the end of the year or the following taxation year a registered retirement savings plan under which the individual is the annuitant" = true ∧
    x.invoked "An individual may designate a single amount for a taxation year, in prescribed form filed with the return of income for the year, if the amount does not exceed the lesser of (a) the total of all amounts paid by the individual in the year or within 60 days after its end under a retirement savings plan that is, at the end of the year or the following taxation year, a registered retirement savings plan under which the individual is the annuitant (leaving out excluded premiums, repayments to which paragraph (b) of the definition excluded withdrawal applies, and amounts paid in the first 60 days of the year that can reasonably be considered to have been deducted or designated for the preceding year) and (b) the individual's LLP balance at the end of the year. The formula states that ceiling; figure (a) is carried as one variable because its carve-outs are described in words." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_3, and_assoc]

end rule_ITA_146_02_3

namespace rule_ITA_146_02_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual with a taxation year that begins after 2000" = true ∧
    x.premise "The particular taxation year begins after 2000" = true ∧
    x.premise "A is nil if the individual died or ceased to be resident in Canada in the year, or the beginning of the year is not in a repayment period of the individual; otherwise the total of eligible amounts received in preceding taxation years (other than years in participation periods that ended before the year)" = true ∧
    x.premise "B is nil if the year is the first taxation year in a repayment period; otherwise the total of amounts designated under subsection (3) for preceding years (other than years in participation periods that ended before the year)" = true ∧
    x.premise "C is the total of amounts included under subsection (4) or (5) for preceding taxation years (other than a year in a participation period that ended before the year)" = true ∧
    x.premise "D is the lesser of nine and the number of taxation years that end in the period beginning at the beginning of the individual's last repayment period that began at or before the beginning of the year and ending at the beginning of the year" = true ∧
    x.premise "E is, if the year is the first taxation year within a repayment period, the total of the amount designated under subsection (3) for the year and all amounts so designated for preceding years (other than years in participation periods that ended before the year); otherwise the amount designated under subsection (3) for the year" = true ∧
    x.performed "An individual must include in computing income for a particular taxation year that begins after 2000 the amount given by the formula [(A - B - C) / (10 - D)] - E, where A, B, C, D and E are described in the subsection by reference to repayment periods, eligible amounts received, amounts designated under subsection (3), earlier inclusions, and a count of taxation years capped at nine. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_4, and_assoc]

end rule_ITA_146_02_4

namespace rule_ITA_146_02_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who ceases to be resident in Canada" = true ∧
    x.premise "At any time in a taxation year the individual ceases to be resident in Canada" = true ∧
    x.premise "The inclusion is for the period in the year during which the individual was resident in Canada" = true ∧
    x.performed "If at any time in a taxation year an individual ceases to be resident in Canada, the individual must include in income for the period in the year during which the individual was resident in Canada the amount, if any, by which the total of all eligible amounts received in the year or a preceding taxation year exceeds the total of (b) amounts designated under subsection (3) in respect of amounts paid not later than 60 days after that time and before the individual files a return of income for the year, and (c) amounts included under subsection (4) or this subsection for preceding taxation years." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_5, and_assoc]

end rule_ITA_146_02_5

namespace rule_ITA_146_02_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who dies" = true ∧
    x.premise "The individual dies at any time in a taxation year" = true ∧
    x.performed "If an individual dies at any time in a taxation year, the individual's income for the year must include the amount, if any, by which the individual's LLP balance immediately before that time exceeds the amount the individual designated under subsection (3) for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_6, and_assoc]

end rule_ITA_146_02_6

namespace rule_ITA_146_02_7_A

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_A.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who dies, where a spouse or common-law partner and the legal representatives so elect" = true ∧
    x.premise "A spouse or common-law partner of the individual was resident in Canada immediately before the individual's death at a particular time in a taxation year" = true ∧
    x.premise "The spouse or common-law partner and the individual's legal representatives jointly elect in writing in the individual's return of income for the year" = true ∧
    x.defeats "146.02(6)" = false ∧
    x.candidate "Where a spouse or common-law partner who was resident in Canada immediately before the individual's death and the individual's legal representatives jointly so elect in writing in the individual's return of income for the year, subsection (6) does not apply to the individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_A, and_assoc]

end rule_ITA_146_02_7_A

namespace rule_ITA_146_02_7_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a spouse or common-law partner who joins in the election" = true ∧
    x.premise "The election described in the chapeau of subsection (7) is made" = true ∧
    x.defeats "146.02(6)" = false ∧
    x.candidate "Where the election under subsection (7) is made, the spouse or common-law partner is deemed to have received a particular eligible amount at the particular time (the time of death) equal to the amount that, but for this subsection, would be determined under subsection (6) in respect of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_B, and_assoc]

end rule_ITA_146_02_7_B

namespace rule_ITA_146_02_7_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a spouse or common-law partner who joins in the election" = true ∧
    x.premise "The election described in the chapeau of subsection (7) is made" = true ∧
    x.defeats "146.02(7)(d)" = false ∧
    x.candidate "Where the election under subsection (7) is made, and subject to paragraph (d), for the purpose of applying section 146.02 after the particular time (the time of death), the spouse or common-law partner is deemed to be the person designated under paragraph (b) of the definition eligible amount in respect of the particular amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_C, and_assoc]

end rule_ITA_146_02_7_C

namespace rule_ITA_146_02_7_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a particular individual designated in respect of an eligible amount the spouse or common-law partner received earlier" = true ∧
    x.premise "The election described in the chapeau of subsection (7) is made" = true ∧
    x.premise "The spouse or common-law partner received an eligible amount before the particular time in the participation period that included the particular time" = true ∧
    x.premise "The particular individual designated under paragraph (b) of the definition eligible amount in respect of that eligible amount was not the spouse or common-law partner" = true ∧
    x.candidate "Where the election under subsection (7) is made and the spouse or common-law partner received an eligible amount before the particular time in the spouse's or partner's participation period that included that time, and the particular individual designated in respect of that amount was not the spouse or common-law partner, then for the purpose of applying section 146.02 after the particular time that particular individual is deemed to be the person designated under paragraph (b) of the definition eligible amount in respect of the particular amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_02_7_D, and_assoc]

end rule_ITA_146_02_7_D

namespace rule_ITA_146_1_1_AIP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_AIP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is paid out of the plan" = true ∧
    x.premise "The payment is not one described in any of paragraphs (a) and (c) to (e) of the definition trust" = true ∧
    x.premise "Only the part of the amount that exceeds the fair market value of any consideration given to the plan for the payment counts" = true ∧
    x.candidate "Accumulated income payment, under an education savings plan, means any amount paid out of the plan, other than a payment described in paragraphs (a) and (c) to (e) of the definition trust, to the extent that it exceeds the fair market value of any consideration given to the plan for the payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_AIP, and_assoc]

end rule_ITA_146_1_1_AIP

namespace rule_ITA_146_1_1_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is designated by a subscriber" = true ∧
    x.premise "An educational assistance payment under the plan is agreed to be paid to the person or on the person's behalf" = true ∧
    x.premise "The person qualifies under the plan" = true ∧
    x.candidate "Beneficiary, in respect of an education savings plan, means a person, designated by a subscriber, to whom or on whose behalf an educational assistance payment under the plan is agreed to be paid if the person qualifies under the plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_BEN, and_assoc]

end rule_ITA_146_1_1_BEN

namespace rule_ITA_146_1_1_CON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_CON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Excluded: an amount paid into the plan under or because of the Canada Education Savings Act or a designated provincial program" = true ∧
    x.premise "Excluded: an amount paid into the plan under or because of any other program that has a similar purpose to a designated provincial program and is funded, directly or indirectly, by a province" = true ∧
    x.premise "The exclusion in the second limb does not reach an amount paid into the plan by a public primary caregiver in its capacity as subscriber under the plan" = true ∧
    x.candidate "Contribution to an education savings plan does not include an amount paid into the plan under or because of the Canada Education Savings Act, a designated provincial program, or any other program with a similar purpose that a province funds directly or indirectly. An amount paid into the plan by a public primary caregiver in its capacity as subscriber is not taken out by the second limb. The definition only says what a contribution does not include." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_CON, and_assoc]

end rule_ITA_146_1_1_CON

namespace rule_ITA_146_1_1_DPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_DPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Either a program administered pursuant to an agreement entered into under section 12 of the Canada Education Savings Act" = true ∧
    x.premise "Or a program established under the laws of a province to encourage the financing of children’s post-secondary education through savings in registered education savings plans" = true ∧
    x.candidate "Designated provincial program means a program administered under an agreement entered into under section 12 of the Canada Education Savings Act, or a program established under provincial law to encourage the financing of children's post-secondary education through savings in registered education savings plans." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_DPP, and_assoc]

end rule_ITA_146_1_1_DPP

namespace rule_ITA_146_1_1_EAP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_EAP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is paid out of an education savings plan to or for an individual" = true ∧
    x.premise "The amount is not a refund of payments" = true ∧
    x.premise "The amount is paid to assist the individual to further the individual’s education at a post-secondary school level" = true ∧
    x.candidate "Educational assistance payment means any amount, other than a refund of payments, paid out of an education savings plan to or for an individual to assist the individual to further the individual's education at a post-secondary school level." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_EAP, and_assoc]

end rule_ITA_146_1_1_EAP

namespace rule_ITA_146_1_1_ESP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_ESP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The arrangement is entered into between a party described in paragraph (a)(i) to (v) and a person referred to as the promoter" = true ∧
    x.premise "Under it the promoter agrees to pay or to cause to be paid educational assistance payments to or for one or more beneficiaries" = true ∧
    x.candidate "Education savings plan means an arrangement between (a) one of five kinds of subscriber (an individual other than a trust; such an individual and the spouse or common-law partner; a public primary caregiver of a beneficiary; a legal parent of a beneficiary and the former spouse or common-law partner who is also a legal parent of a beneficiary; or the Minister designated for the purposes of the Canada Education Savings Act) and (b) a person called the promoter, under which the promoter agrees to pay, or cause to be paid, educational assistance payments to or for one or more beneficiaries." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_ESP, and_assoc]

end rule_ITA_146_1_1_ESP

namespace rule_ITA_146_1_1_PSEI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PSEI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): an educational institution in Canada described in paragraph (a) of the definition designated educational institution in subsection 118.6(1)" = true ∧
    x.premise "Paragraph (b): an educational institution outside Canada that provides courses at a post-secondary school level" = true ∧
    x.premise "Paragraph (b)(i): a university, college or other educational institution at which a beneficiary was enrolled in a course of not less than 13 consecutive weeks" = true ∧
    x.premise "Paragraph (b)(ii): a university at which a beneficiary was enrolled on a full-time basis in a course of not less than three consecutive weeks" = true ∧
    x.candidate "Post-secondary educational institution means (a) a Canadian institution described in paragraph (a) of the definition designated educational institution in subsection 118.6(1), or (b) an institution outside Canada that provides courses at a post-secondary school level and is a university, college or other institution where a beneficiary was enrolled in a course of at least 13 consecutive weeks, or a university where a beneficiary was enrolled full-time in a course of at least three consecutive weeks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PSEI, and_assoc]

end rule_ITA_146_1_1_PSEI

namespace rule_ITA_146_1_1_PSSL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PSSL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The program of courses is at an institution described in subparagraph (a)(ii) of the definition designated educational institution in subsection 118.6(1)" = true ∧
    x.premise "The program is of a technical or vocational nature designed to furnish a person with skills for, or improve a person’s skills in, an occupation" = true ∧
    x.candidate "Post-secondary school level includes a program of courses, at an institution described in subparagraph (a)(ii) of the definition designated educational institution in subsection 118.6(1), of a technical or vocational nature designed to furnish or improve skills for an occupation. The definition is inclusive and does not state the whole meaning." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PSSL, and_assoc]

end rule_ITA_146_1_1_PSSL

namespace rule_ITA_146_1_1_PRO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PRO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Promoter, of an arrangement, means the person described as the promoter in the definition education savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PRO, and_assoc]

end rule_ITA_146_1_1_PRO

namespace rule_ITA_146_1_1_PPC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PPC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A special allowance is payable under the Children’s Special Allowances Act in respect of the beneficiary" = true ∧
    x.candidate "Public primary caregiver, of a beneficiary under an education savings plan in respect of whom a special allowance is payable under the Children's Special Allowances Act, means the department, agency or institution that maintains the beneficiary, or the public trustee or public curator of the province in which the beneficiary resides." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_PPC, and_assoc]

end rule_ITA_146_1_1_PPC

namespace rule_ITA_146_1_1_QI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_QI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): an investment that would be described by any of paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204, if the reference to a trust governed by a deferred profit sharing plan or revoked plan were read as a reference to a trust governed by a registered education savings plan and the definition were read without the words about excluded property in relation to the trust" = true ∧
    x.premise "Paragraph (c)(i): the trust is the only person who, disregarding any later transfer of the contract by the trust, is or may become entitled to any annuity payments under the contract" = true ∧
    x.premise "Paragraph (c)(ii): the holder of the contract has a right to surrender the contract at any time for an amount that would, if reasonable sales and administration charges were ignored, approximate the value of funds that could otherwise be applied to fund future periodic payments under the contract" = true ∧
    x.premise "Paragraph (d): the investment was acquired by the trust before October 28, 1998" = true ∧
    x.premise "Paragraph (e): the investment is a prescribed investment" = true ∧
    x.candidate "Qualified investment for a trust governed by a registered education savings plan means (a) an investment that would be a qualified investment under paragraphs (a) to (d), (f) and (g) of the definition in section 204, read as the definition directs, (c) an annuity contract issued by a licensed annuities provider that meets the two conditions of subparagraphs (i) and (ii), (d) an investment acquired by the trust before October 28, 1998, and (e) a prescribed investment. Paragraph (b) is repealed. The tests in paragraph (a) rest on the section 204 definition, which is not read into this rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_QI, and_assoc]

end rule_ITA_146_1_1_QI

namespace rule_ITA_146_1_1_QEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_QEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The program is at a post-secondary school level" = true ∧
    x.premise "The program lasts not less than three consecutive weeks" = true ∧
    x.premise "The program requires each student taking it to spend not less than ten hours per week on courses or work in the program" = true ∧
    x.candidate "Qualifying educational program means a program at a post-secondary school level of at least three consecutive weeks that requires each student to spend at least ten hours per week on courses or work in the program." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_QEP, and_assoc]

end rule_ITA_146_1_1_QEP

namespace rule_ITA_146_1_1_ROP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_ROP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): a refund at that time of a contribution made at a previous time otherwise than by way of a transfer from another registered education savings plan, and made into the particular plan by or on behalf of a subscriber under it" = true ∧
    x.premise "Paragraph (b): a refund at that time of an amount paid at a previous time into the particular plan by way of a transfer from another registered education savings plan, where the amount would have been a refund of payments under the other plan if it had been paid at the previous time directly to a subscriber under the other plan" = true ∧
    x.candidate "Refund of payments, at any time under a particular registered education savings plan, means (a) a refund then of an earlier contribution made otherwise than by transfer from another plan and into the particular plan by or on behalf of a subscriber, or (b) a refund then of an amount paid earlier into the particular plan by transfer from another plan, where the amount would have been a refund of payments under the other plan had it been paid then to a subscriber under that plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_ROP, and_assoc]

end rule_ITA_146_1_1_ROP

namespace rule_ITA_146_1_1_RESP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_RESP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): an education savings plan registered for the purposes of this Act" = true ∧
    x.premise "Paragraph (b): a registered education savings plan as it is amended from time to time" = true ∧
    x.premise "A plan ceases to be a registered education savings plan immediately after the day as of which its registration is revoked under subsection 146.1(13)" = true ∧
    x.defeats "146.1(7)" = false ∧
    x.defeats "146.1(7.1)" = false ∧
    x.defeats "Part X.4" = false ∧
    x.candidate "Registered education savings plan or RESP means (a) an education savings plan registered for the purposes of the Act, or (b) a registered education savings plan as it is amended from time to time. For purposes other than subsections 146.1(7) and 146.1(7.1) and Part X.4, a plan ceases to be a registered education savings plan immediately after the day as of which its registration is revoked under subsection 146.1(13)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_RESP, and_assoc]

end rule_ITA_146_1_1_RESP

namespace rule_ITA_146_1_1_SEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_SEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The program is at a post-secondary school level" = true ∧
    x.premise "The program lasts not less than three consecutive weeks" = true ∧
    x.premise "The program requires each student taking it to spend not less than 12 hours per month on courses in the program" = true ∧
    x.candidate "Specified educational program means a program at a post-secondary school level of at least three consecutive weeks that requires each student to spend at least 12 hours per month on courses in the program." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_SEP, and_assoc]

end rule_ITA_146_1_1_SEP

namespace rule_ITA_146_1_1_SP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_SP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the plan does not allow more than one beneficiary under the plan at any one time" = true ∧
    x.premise "Paragraph (b): the beneficiary is an individual in respect of whom paragraphs 118.3(1)(a) to (b) apply for the beneficiary’s taxation year that ends in the 31st year following the year in which the plan was entered into" = true ∧
    x.premise "Paragraph (c): the plan provides that, at all times after the end of the 35th year following the year in which the plan was entered into, no other individual may be designated as a beneficiary under the plan" = true ∧
    x.candidate "Specified plan means an education savings plan that (a) does not allow more than one beneficiary at any one time, (b) has as beneficiary an individual to whom paragraphs 118.3(1)(a) to (b) apply for the beneficiary's taxation year ending in the 31st year after the year the plan was entered into, and (c) provides that, at all times after the end of the 35th year after the year the plan was entered into, no other individual may be designated as a beneficiary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_SP, and_assoc]

end rule_ITA_146_1_1_SP

namespace rule_ITA_146_1_1_SUB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_SUB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): each individual or the public primary caregiver with whom the promoter of the plan enters into the plan" = true ∧
    x.premise "Paragraph (a.1): another individual or public primary caregiver who has before that time, under a written agreement, acquired a public primary caregiver’s rights as a subscriber under the plan" = true ∧
    x.premise "Paragraph (b): an individual who has before that time acquired a subscriber’s rights under the plan under a decree, order or judgment of a competent tribunal, or a written agreement, relating to a division of property in settlement of rights arising out of, or on the breakdown of, marriage or common-law partnership" = true ∧
    x.premise "Paragraph (c): after the death of an individual described in any of paragraphs (a) to (b), any other person (including the estate) who acquires the individual’s rights as a subscriber or who makes contributions into the plan in respect of a beneficiary" = true ∧
    x.premise "Paragraph (d): the Minister designated for the purposes of the Canada Education Savings Act, if that Minister entered into the plan with a promoter" = true ∧
    x.premise "Excluded: an individual or public primary caregiver whose rights as a subscriber under the plan had, before that time, been acquired by an individual or public primary caregiver in the circumstances described in paragraph (a.1) or (b)" = true ∧
    x.candidate "Subscriber under an education savings plan at any time means (a) each individual or public primary caregiver with whom the promoter enters into the plan, (a.1) another individual or public primary caregiver who has acquired a public primary caregiver's rights as subscriber under a written agreement, (b) an individual who has acquired a subscriber's rights under a court decree, order or judgment, or a written agreement, on a division of property on the breakdown of marriage or common-law partnership, (c) after the death of an individual in (a) to (b), any other person who acquires the individual's rights or who makes contributions in respect of a beneficiary, or (d) the Minister designated for the purposes of the Canada Education Savings Act, if that Minister entered into the plan with a promoter. It excludes an individual or public primary caregiver whose rights had, before that time, been acquired in the circumstances in paragraph (a.1) or (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_SUB, and_assoc]

end rule_ITA_146_1_1_SUB

namespace rule_ITA_146_1_1_TRU

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_TRU x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person irrevocably holds property under an education savings plan" = true ∧
    x.premise "The property is held for any of, or any combination of, the purposes in paragraphs (a) to (e)" = true ∧
    x.premise "Paragraph (a): the payment of educational assistance payments" = true ∧
    x.premise "Paragraph (b): the payment after 1997 of accumulated income payments" = true ∧
    x.premise "Paragraph (c): the refund of payments" = true ∧
    x.premise "Paragraph (c.1): the repayment of amounts (and the payment of amounts related to that repayment) under the Canada Education Savings Act or under a designated provincial program" = true ∧
    x.premise "Paragraph (d): the payment to, or to a trust in favour of, designated educational institutions in Canada referred to in subparagraph (a)(i) of the definition of that expression in subsection 118.6(1)" = true ∧
    x.premise "Paragraph (e): the payment to a trust that irrevocably holds property pursuant to a registered education savings plan for any of the purposes set out in paragraphs (a) to (d)" = true ∧
    x.defeats "the definitions trust and education savings plan in 146.1(1)" = false ∧
    x.candidate "Trust, except in this definition and the definition education savings plan, means any person who irrevocably holds property under an education savings plan for any one or more of the purposes in paragraphs (a) to (e): paying educational assistance payments; paying accumulated income payments after 1997; refunding payments; repaying amounts under the Canada Education Savings Act or a designated provincial program; paying designated educational institutions in Canada, or a trust in their favour; or paying a trust that irrevocably holds property under a registered education savings plan for those purposes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_TRU, and_assoc]

end rule_ITA_146_1_1_TRU

namespace rule_ITA_146_1_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a subscriber under an RESP and a holder of an RDSP" = true ∧
    x.premise "The RESP allows accumulated income payments" = true ∧
    x.premise "The election is made jointly, in prescribed form, by a subscriber under the RESP and a holder of an RDSP" = true ∧
    x.premise "At the time the election is made, the beneficiary under the RESP is also the beneficiary under the RDSP" = true ∧
    x.premise "Paragraph (a): the beneficiary has a severe and prolonged mental impairment that prevents, or can reasonably be expected to prevent, the beneficiary from enrolling in a qualifying educational program at a post-secondary educational institution" = true ∧
    x.premise "Paragraph (b): the RESP meets the conditions described in clause (2)(d.1)(iii)(A) or (B) to make an accumulated income payment" = true ∧
    x.premise "The two paragraphs are alternatives" = true ∧
    x.invoked "A subscriber under an RESP that allows accumulated income payments and a holder of an RDSP may jointly elect, in prescribed form, to have subsection (1.2) apply in respect of a beneficiary, if at the time of the election the beneficiary is also the beneficiary under the RDSP and either has a severe and prolonged mental impairment that prevents or can reasonably be expected to prevent enrolment in a qualifying educational program at a post-secondary educational institution, or the RESP meets the conditions in clause (2)(d.1)(iii)(A) or (B) to make an accumulated income payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_1, and_assoc]

end rule_ITA_146_1_1_1

namespace rule_ITA_146_1_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the RESP" = true ∧
    x.premise "An election is made under subsection (1.1)" = true ∧
    x.premise "The election is filed by the promoter of the RESP with the Minister without delay" = true ∧
    x.invoked "If an election is made under subsection (1.1) and the promoter files it with the Minister without delay, then, despite paragraph (2)(d.1) and any terms of the RESP that paragraph requires, an accumulated income payment under the RESP may be made to the RDSP." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_1_2, and_assoc]

end rule_ITA_146_1_1_2

namespace rule_ITA_146_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "(a) the plan provides that the property of any trust governed by the plan (after trustee and administration charges) is irrevocably held for the purposes in the definition trust by a corporation licensed or otherwise authorized under Canadian or provincial law to carry on in Canada the business of offering its services as a trustee to the public" = true ∧
    x.premise "(b) at the time of the application there are not fewer than 150 plans entered into with the promoter, each of which complied when entered into with all the other conditions in this subsection as it read then" = true ∧
    x.premise "(b.1) application for registration is made by the promoter in prescribed form containing prescribed information" = true ∧
    x.premise "(c) the promoter and all trusts governed by the plan are resident in Canada" = true ∧
    x.premise "(d) the plan does not allow any payment before 1998 to a subscriber, other than a refund of payments, unless the subscriber is also the beneficiary" = true ∧
    x.premise "(d.1) subject to subsection (2.2), if the plan allows accumulated income payments, it provides that such a payment may be made only if (i) it is made to or on behalf of a subscriber resident in Canada when the payment is made, (ii) it is not made jointly to or on behalf of more than one subscriber, and (iii) any of: (A) it is made after the 9th year following the year the plan was entered into and each individual (other than a deceased individual) who is or was a beneficiary has attained 21 before the payment and is not then eligible under the plan to receive an educational assistance payment, (B) it is made in the year the plan must be terminated under paragraph (i), or (C) each individual who was a beneficiary is deceased" = true ∧
    x.premise "(e) the plan is substantially similar to the type of plan described in or annexed to a prospectus filed by the promoter with a securities commission in Canada or a body performing a similar function in a province" = true ∧
    x.premise "(f) if a trust governed by the plan is terminated, the trust property is required to be used for the purposes in the definition trust" = true ∧
    x.premise "(g) the plan does not allow educational assistance payments before 1997 to an individual unless the individual is then a full-time student at a post-secondary educational institution enrolled in a qualifying educational program there" = true ∧
    x.premise "(g.1) the plan does not allow an educational assistance payment to or for an individual after 1996 unless (i) either (A) the individual is then enrolled as a student in a qualifying educational program at a post-secondary educational institution, or (B) the individual has attained 16 and is then enrolled as a student in a specified educational program at such an institution, and (ii) either (A) the clause (i)(A) condition is met and the individual has met it throughout at least 13 consecutive weeks in the 12-month period ending then, or the payment plus all other educational assistance payments under a registered education savings plan of the promoter to or for the individual in that 12-month period does not exceed $8,000 or any greater amount the Minister designated for the purpose of the Canada Education Savings Act approves in writing for the individual, or (B) the clause (i)(B) condition is met and the payment plus all other such payments in the 13-week period ending then does not exceed $4,000 or any greater amount so approved" = true ∧
    x.premise "(g.2) the plan does not allow any contribution other than one made by or on behalf of a subscriber in respect of a beneficiary, or one made by transfer from another registered education savings plan" = true ∧
    x.premise "(g.3) the plan provides that a person may be designated a beneficiary, and a contribution in respect of a beneficiary may be made, only if (i) for a designation, the individual's Social Insurance Number is provided to the promoter first and either the individual is resident in Canada at designation or the designation accompanies a transfer from another registered education savings plan under which the individual was a beneficiary immediately before, and (ii) for a contribution, either the Social Insurance Number is provided before the contribution and the individual is resident in Canada at the contribution, or the contribution is a transfer from another plan under which the individual was a beneficiary immediately before" = true ∧
    x.premise "(h) the plan provides that no contribution (other than by transfer from another registered education savings plan) may be made after (i) for a specified plan, the 35th year following the year the plan was entered into, and (ii) otherwise, the 31st year following that year" = true ∧
    x.premise "(i) the plan provides that it must be terminated on or before the last day of (i) for a specified plan, the 40th year following the year it was entered into, and (ii) otherwise, the 35th year following that year" = true ∧
    x.premise "(i.1) if the plan allows accumulated income payments, it provides that it must be terminated before March of the year following the year the first such payment is made" = true ∧
    x.premise "(i.2) the plan does not allow receipt of property by direct transfer from another registered education savings plan after that other plan has made any accumulated income payment" = true ∧
    x.premise "(j) if the plan allows more than one beneficiary at a time, it provides (i) each beneficiary must be connected by blood relationship or adoption to each living subscriber, or to a deceased original subscriber, (ii) a contribution in respect of a beneficiary may be made only if the beneficiary had not attained 31 before the contribution, or the contribution is a transfer from another plan allowing more than one beneficiary, and (iii) an individual may become a beneficiary only if the individual had not attained 21 before that time, or was immediately before a beneficiary under another registered education savings plan allowing more than one beneficiary" = true ∧
    x.premise "(l) the plan provides that the promoter shall, within 90 days after an individual becomes a beneficiary, notify the individual (or, where the individual is under 19 and either ordinarily resides with a parent or is maintained by a public primary caregiver, that parent or caregiver) in writing of the existence of the plan and the name and address of the subscriber" = true ∧
    x.premise "(m) the Minister has no reasonable basis to believe that the promoter will not take all reasonable measures to ensure that the plan continues to comply with the conditions in paragraphs 146.1(2)(a), 146.1(2)(c) to 146.1(2)(d.1) and 146.1(2)(f) to 146.1(2)(l) for registration" = true ∧
    x.premise "(n) the Minister has no reasonable basis to believe that the plan will become revocable" = true ∧
    x.defeats "146.1(2.2)" = false ∧
    x.performed "The Minister shall not accept an education savings plan of a promoter for registration unless, in the Minister's opinion, the conditions in paragraphs (a) to (n) are complied with. The conditions concern the plan's trustee and residence, the 150-plan minimum, the form of application, limits on accumulated income payments, educational assistance payments and contributions, beneficiary designation and Social Insurance Numbers, the contribution and termination years, transfers between plans, multi-beneficiary plans, notice to beneficiaries, and the Minister's two forward-looking tests. Paragraph (k) is repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2, and_assoc]

end rule_ITA_146_1_2

namespace rule_ITA_146_1_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The time is after October 27, 1998" = true ∧
    x.premise "Paragraph (c): a trust governed by the plan begins carrying on a business" = true ∧
    x.premise "Paragraph (d): a trustee that holds property in connection with the plan borrows money for the purposes of the plan" = true ∧
    x.premise "Paragraph (d) does not apply where (i) the money is borrowed for a term not exceeding 90 days, (ii) the money is not borrowed as part of a series of loans or other transactions and repayments, and (iii) none of the property of the trust is used as security for the borrowed money" = true ∧
    x.premise "The two live paragraphs are alternatives" = true ∧
    x.candidate "For the purposes of paragraphs (2)(n) and (12.1)(d), a registered education savings plan is revocable at any time after October 27, 1998 at which (c) a trust governed by the plan begins carrying on a business, or (d) a trustee holding property in connection with the plan borrows money for the purposes of the plan, unless the borrowing is for a term of 90 days or less, is not part of a series of loans or other transactions and repayments, and uses none of the trust's property as security. Paragraphs (a) and (b) are repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_1, and_assoc]

end rule_ITA_146_1_2_1

namespace rule_ITA_146_1_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The promoter of the plan applies in writing" = true ∧
    x.premise "A beneficiary under the plan suffers from a severe and prolonged mental impairment that prevents, or can reasonably be expected to prevent, the beneficiary from enrolling in a qualifying educational program at a post-secondary educational institution" = true ∧
    x.defeats "146.1(2)" = false ∧
    x.invoked "The Minister may, on written application of the promoter of a registered education savings plan, waive the conditions in clause (2)(d.1)(iii)(A) in respect of the plan where a beneficiary suffers from a severe and prolonged mental impairment that prevents, or can reasonably be expected to prevent, the beneficiary from enrolling in a qualifying educational program at a post-secondary educational institution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_2, and_assoc]

end rule_ITA_146_1_2_2

namespace rule_ITA_146_1_2_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an education savings plan" = true ∧
    x.premise "The payment is made in the six-month period immediately following the particular time at which the individual ceases to be enrolled as a student in a qualifying educational program or a specified educational program, as the case may be" = true ∧
    x.premise "The payment would have complied with the requirements of paragraph (2)(g.1) had it been made immediately before the particular time" = true ∧
    x.invoked "Despite paragraph (2)(g.1), an education savings plan may allow an educational assistance payment to or for an individual at any time in the six-month period immediately after the particular time at which the individual ceases to be enrolled as a student in a qualifying educational program or a specified educational program, if the payment would have complied with paragraph (2)(g.1) had it been made immediately before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_21, and_assoc]

end rule_ITA_146_1_2_21

namespace rule_ITA_146_1_2_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The payment is made at any time in accordance with subsection (2.21)" = true ∧
    x.premise "The payment is not made in accordance with paragraph (2)(g.1)" = true ∧
    x.candidate "An educational assistance payment made under subsection (2.21) but not in accordance with paragraph (2)(g.1) is deemed, for applying that paragraph at and after that time, to have been made immediately before the particular time referred to in subsection (2.21)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_22, and_assoc]

end rule_ITA_146_1_2_22

namespace rule_ITA_146_1_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an education savings plan" = true ∧
    x.premise "Paragraph (a): the matter is a contribution to the plan, and the plan was entered into before 1999" = true ∧
    x.premise "Paragraph (b): the matter is a designation of a non-resident individual as a beneficiary, and the individual was not assigned a Social Insurance Number before the designation is made" = true ∧
    x.premise "The two paragraphs are alternatives" = true ∧
    x.invoked "Despite paragraph (2)(g.3), an education savings plan may provide that an individual's Social Insurance Number need not be provided for a contribution to a plan entered into before 1999, or for the designation as beneficiary of a non-resident individual who was not assigned a Social Insurance Number before the designation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_2_3, and_assoc]

end rule_ITA_146_1_2_3

namespace rule_ITA_146_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "In a year, the plan cannot be accepted for registration solely because the condition in paragraph 146.1(2)(b) has not been complied with" = true ∧
    x.premise "The plan is subsequently registered" = true ∧
    x.premise "Paragraph (a): the year in which all of the conditions in subsection 146.1(2) (except paragraph 146.1(2)(b)) were complied with" = true ∧
    x.premise "Paragraph (b): the year preceding the year in which the plan was subsequently registered" = true ∧
    x.premise "The later of the two years governs" = true ∧
    x.candidate "Where a plan cannot be accepted for registration in a year solely because the 150-plan condition in paragraph (2)(b) is unmet, and is later registered, it is deemed registered on 1 January of the later of (a) the year in which all other conditions in subsection (2) were met and (b) the year before the year of actual registration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_3, and_assoc]

end rule_ITA_146_1_3

namespace rule_ITA_146_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The promoter has not filed a prospectus in respect of the education savings plan referred to in paragraph (2)(e)" = true ∧
    x.premise "The promoter is not otherwise required by the laws of Canada or a province to file such a prospectus with a securities commission in Canada or a body performing a similar function in a province" = true ∧
    x.premise "The plan complies with the other conditions set out in subsection 146.1(2)" = true ∧
    x.invoked "Despite paragraph (2)(e), where a promoter has not filed a prospectus for the plan, the Minister may register the plan if the promoter is not otherwise required by Canadian or provincial law to file one with a securities commission or similar body, and the plan complies with the other conditions in subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_4, and_assoc]

end rule_ITA_146_1_4

namespace rule_ITA_146_1_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the promoter of a registered education savings plan" = true ∧
    x.premise "A registered education savings plan is amended" = true ∧
    x.performed "When a registered education savings plan is amended, the promoter must file the text of the amendment with the Minister not later than 60 days after the day on which the plan is amended." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_4_1, and_assoc]

end rule_ITA_146_1_4_1

namespace rule_ITA_146_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by an RESP" = true ∧
    x.premise "The trust is governed by a RESP" = true ∧
    x.premise "The exemption covers the trust's taxable income for a taxation year" = true ∧
    x.premise "Exception: at any time in the taxation year the trust holds one or more properties that are not qualified investments for the trust" = true ∧
    x.premise "Where the exception applies, tax is payable on the amount that would be the trust's taxable income if it had no income or losses from sources other than those properties, and no capital gains or capital losses other than from dispositions of those properties" = true ∧
    x.premise "Paragraph (a): income includes dividends described in section 83" = true ∧
    x.premise "Paragraph (b): the trust’s taxable capital gain or allowable capital loss from the disposition of a property is equal to its capital gain or capital loss, as the case may be, from the disposition" = true ∧
    x.premise "Paragraph (c): the trust’s income is computed without reference to subsection 104(6)" = true ∧
    x.defeats "subsection 104(6)" = false ∧
    x.candidate "No tax is payable under Part I (the text says \"this Part\") by a trust governed by a RESP on its taxable income for a taxation year. If the trust holds, at any time in the year, one or more properties that are not qualified investments for it, tax is payable on the amount that would be its taxable income if it had no income or losses from other sources and no capital gains or losses other than on dispositions of those properties; for that purpose income includes dividends described in section 83, taxable capital gains and allowable capital losses equal the capital gains and losses, and income is computed without reference to subsection 104(6). The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_5, and_assoc]

end rule_ITA_146_1_5

namespace rule_ITA_146_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a subscriber under an RESP" = true ∧
    x.premise "The taxation year is after 1971" = true ∧
    x.premise "The trust was governed by a registered education savings plan throughout the year" = true ∧
    x.candidate "No tax is payable by a subscriber on the income of a trust for a taxation year after 1971 throughout which the trust was governed by a registered education savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_6, and_assoc]

end rule_ITA_146_1_6

namespace rule_ITA_146_1_6_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_6_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property irrevocably held by a trust governed by a registered education savings plan (the transferor plan) is transferred to a trust governed by another registered education savings plan (the transferee plan)" = true ∧
    x.premise "The deemed day is the earlier of (i) the day on which the transferee plan was entered into, and (ii) the day on which the transferor plan was entered into" = true ∧
    x.candidate "Where property irrevocably held by a trust governed by one registered education savings plan (the transferor plan) is transferred to a trust governed by another (the transferee plan), the transferee plan is deemed, for paragraph (b), the definition specified plan in subsection (1) and paragraphs (2)(d.1), (h) and (i), to have been entered into on the earlier of the day it was entered into and the day the transferor plan was entered into. Paragraph (a) is repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_6_1_B, and_assoc]

end rule_ITA_146_1_6_1_B

namespace rule_ITA_146_1_6_1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_6_1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person" = true ∧
    x.premise "Property irrevocably held by a trust governed by a registered education savings plan is transferred to a trust governed by another registered education savings plan" = true ∧
    x.candidate "Where property is transferred between the trusts of two registered education savings plans as described in subsection (6.1), no amount is included in computing any person's income because of the transfer, despite subsections (7) and (7.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_6_1_C, and_assoc]

end rule_ITA_146_1_6_1_C

namespace rule_ITA_146_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "Educational assistance payments are paid out of registered education savings plans to or for the individual in the year" = true ∧
    x.premise "The total of the educational assistance payments paid out of registered education savings plans to or for the individual in the year exceeds the total of all excluded amounts in respect of those plans and the individual for the year" = true ∧
    x.performed "There shall be included in computing an individual's income for a taxation year the total of all educational assistance payments paid out of registered education savings plans to or for the individual in the year that exceeds the total of all excluded amounts in respect of those plans and the individual for the year. The text can be read as including the total only if it exceeds the excluded amounts, or as including the excess; the formula is not typed. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7, and_assoc]

end rule_ITA_146_1_7

namespace rule_ITA_146_1_7_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The accumulated income payment is received in the year by the taxpayer under a registered education savings plan" = true ∧
    x.premise "The payment is not one made under subsection (1.2)" = true ∧
    x.premise "The payment exceeds the total of all excluded amounts in respect of those plans and the individual for the year" = true ∧
    x.performed "There shall be included in computing a taxpayer's income for a taxation year each accumulated income payment received in the year under a registered education savings plan that exceeds the total of all excluded amounts in respect of those plans and the individual for the year, other than a payment made under subsection (1.2). The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7_1_A, and_assoc]

end rule_ITA_146_1_7_1_A

namespace rule_ITA_146_1_7_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The amount is received in the year by the taxpayer in full or partial satisfaction of a subscriber’s interest under a registered education savings plan" = true ∧
    x.premise "The amount is not an excluded amount in respect of the plan" = true ∧
    x.performed "There shall be included in computing a taxpayer's income for a taxation year each amount received in the year by the taxpayer in full or partial satisfaction of a subscriber's interest under a registered education savings plan, other than any excluded amount in respect of the plan." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7_1_B, and_assoc]

end rule_ITA_146_1_7_1_B

namespace rule_ITA_146_1_7_2_EA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7_2_EA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a), for subsection (7) and paragraph (7.1)(a): an amount in respect of which a subscriber pays a tax under section 207.05 in respect of the plan, or another plan for which the plan was substituted by the subscriber" = true ∧
    x.premise "Paragraph (a)(i): the tax has not been waived, cancelled or refunded" = true ∧
    x.premise "Paragraph (a)(ii): the amount has not reduced any other amount that would otherwise be included under subsections (7) or (7.1) in computing an individual’s income for the year or a preceding year" = true ∧
    x.premise "Paragraph (b), for paragraph (7.1)(b): (i) any amount received under the plan, (ii) any amount received in satisfaction of a right to a refund of payments under the plan, or (iii) any amount received by a taxpayer under a decree, order or judgment of a competent tribunal, or a written agreement, relating to a division of property between the taxpayer and the taxpayer’s spouse or common-law partner or former spouse or common-law partner in settlement of rights arising out of, or on the breakdown of, their marriage or common-law partnership" = true ∧
    x.candidate "An excluded amount in respect of a registered education savings plan is (a) for subsection (7) and paragraph (7.1)(a), an amount on which a subscriber pays tax under section 207.05 in respect of the plan, or another plan it replaced, that has not been waived, cancelled or refunded and has not reduced any other amount otherwise included under subsection (7) or (7.1) for the year or a preceding year; and (b) for paragraph (7.1)(b), any amount received under the plan, any amount received in satisfaction of a right to a refund of payments, or any amount received under a court order, judgment or written agreement on a division of property between the taxpayer and a spouse, common-law partner or former spouse or partner on the breakdown of the marriage or partnership. Bilingual divergence (R. v. Daoust escalation) in para. (a): EN refers to \"another plan for which the plan was substituted by the subscriber\" (predecessor plan), whereas official FR I-3.3.xml refers to \"un régime substitué à ce dernier par le souscripteur\" (successor plan)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_7_2_EA, and_assoc]

end rule_ITA_146_1_7_2_EA

namespace rule_ITA_146_1_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the plan is registered before 1976" = true ∧
    x.premise "Paragraph (b): the plan is registered after 1975" = true ∧
    x.defeats "146.1(3)" = false ∧
    x.candidate "Subject to subsection (3), an education savings plan registered before 1976 is deemed registered since the later of January 1, 1972 and the first day of January of the year the plan was created, and a plan registered after 1975 is deemed registered on the first day of January of the year of registration." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_12, and_assoc]

end rule_ITA_146_1_12

namespace rule_ITA_146_1_12_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_12_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Paragraph (a): a day on which a registered education savings plan ceases to comply with the conditions of subsection 146.1(2) for the plan’s registration" = true ∧
    x.premise "Paragraph (b): a day on which a registered education savings plan ceases to comply with any provision of the plan" = true ∧
    x.premise "Paragraph (c): the last day of a month in respect of which tax is payable under Part X.4 by an individual because of contributions made, or deemed for the purpose of Part X.4 to have been made, by or on behalf of the individual into a registered education savings plan" = true ∧
    x.premise "Paragraph (d): a day on which a registered education savings plan is revocable" = true ∧
    x.premise "Paragraph (e): a day on which a person fails to comply with a condition or an obligation, imposed under the Canada Education Savings Act or under a program administered pursuant to an agreement entered into under section 12 of that Act, that applies with respect to a registered education savings plan" = true ∧
    x.premise "Any one of the five paragraphs is enough" = true ∧
    x.premise "The day specified in the notice of intent is not earlier than the particular day" = true ∧
    x.invoked "When a particular day is a day on which a registered education savings plan ceases to comply with the conditions of subsection (2) or a provision of the plan, the last day of a month for which tax is payable under Part X.4, a day on which the plan is revocable, or a day on which a person fails a condition or obligation under the Canada Education Savings Act or an agreement under section 12 of it, the Minister may send the promoter written notice (a notice of intent) that the Minister proposes to revoke the registration as of a day specified in the notice, not earlier than the particular day." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_12_1, and_assoc]

end rule_ITA_146_1_12_1

namespace rule_ITA_146_1_12_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_12_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister has sent a notice of intent to the promoter" = true ∧
    x.premise "More than 30 days have passed since the promoter received the notice of intent" = true ∧
    x.premise "The day specified in the notice of revocation is not earlier than the day specified in the notice of intent" = true ∧
    x.invoked "When the Minister has sent a notice of intent to revoke the registration of a registered education savings plan, the Minister may, after 30 days after the promoter receives it, send the promoter written notice (a notice of revocation) that the registration is revoked as of a day specified in it, not earlier than the day in the notice of intent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_12_2, and_assoc]

end rule_ITA_146_1_12_2

namespace rule_ITA_146_1_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister sends a notice of revocation of the registration of a registered education savings plan under subsection 146.1(12.2) to the promoter" = true ∧
    x.premise "No order to the contrary is made by the Federal Court of Appeal or a judge of it, on application made at any time before the determination of an appeal under subsection 172(3)" = true ∧
    x.invoked "When the Minister sends a notice of revocation under subsection (12.2), the registration of the plan is revoked as of the day specified in the notice, unless the Federal Court of Appeal or a judge of it, on application made before the determination of an appeal under subsection 172(3), orders otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_13, and_assoc]

end rule_ITA_146_1_13

namespace rule_ITA_146_1_13_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_13_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee under a registered education savings plan" = true ∧
    x.performed "Every trustee under a registered education savings plan shall, in prescribed form and manner, file with the Minister information returns in respect of the plan." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_13_1, and_assoc]

end rule_ITA_146_1_13_1

namespace rule_ITA_146_1_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the reference is in this section, in paragraph 60(x) or in subparagraph 241(4)(d)(vii.1)" = true ∧
    x.premise "Paragraph (b): the reference is in clause (2)(g.1)(ii)(B) to an amount that the Minister designated for the purpose of the Canada Education Savings Act approves in writing with respect to an individual" = true ∧
    x.premise "The extension in paragraph (b) covers approvals given before the day on which a Minister is designated for the purposes of that Act" = true ∧
    x.candidate "A reference to the Canada Education Savings Act, in this section, paragraph 60(x) or subparagraph 241(4)(d)(vii.1), to an amount paid, repaid, or a condition or obligation imposed under that Act, includes a reference to Part III.1 of the Department of Human Resources Development Act as it read when the reference is relevant. A reference in clause (2)(g.1)(ii)(B) to an amount the designated Minister approves in writing includes an amount approved in writing by the Minister of Human Resources Development or the Minister of State to be styled Minister of Human Resources and Skills Development before the day a Minister is designated for the purposes of that Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_14, and_assoc]

end rule_ITA_146_1_14

namespace rule_ITA_146_1_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations requiring promoters of education savings plans to file information returns in respect of the plans." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_1_15, and_assoc]

end rule_ITA_146_1_15

namespace rule_ITA_146_3_1_ANN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_ANN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): the first individual, while alive" = true ∧
    x.premise "Paragraph (b): after the first individual's death, the survivor, if alive and the undertaking was made under (i) an election described in the definition retirement income fund made by the first individual or (ii) with the consent of the first individual's legal representative" = true ∧
    x.premise "Paragraph (c): after the survivor's death, another spouse or common-law partner of the survivor, with the consent of the survivor's legal representative, if alive" = true ∧
    x.candidate "Defines annuitant under a retirement income fund at any time. It is the first individual to whom the carrier has undertaken to make payments described in the definition retirement income fund, while that individual is alive; after the first individual's death, the survivor (a spouse or common-law partner of the first individual) to whom the carrier has undertaken to make such payments after that death, if the survivor is alive and the undertaking was made under an election by the first individual or with the consent of the first individual's legal representative; after the survivor's death, another spouse or common-law partner of the survivor to whom the carrier has so undertaken with the consent of the survivor's legal representative, while that person is alive." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_ANN, and_assoc]

end rule_ITA_146_3_1_ANN

namespace rule_ITA_146_3_1_CAR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_CAR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): a person licensed or otherwise authorized under the laws of Canada or a province to carry on in Canada an annuities business" = true ∧
    x.premise "Paragraph (b): a corporation licensed or otherwise authorized under the laws of Canada or a province to carry on in Canada the business of offering to the public its services as trustee" = true ∧
    x.premise "Paragraph (c): a corporation approved by the Governor in Council for the purposes of section 146 that is licensed or otherwise authorized under the laws of Canada or a province to issue investment contracts" = true ∧
    x.premise "Paragraph (d): a person referred to as a depositary in section 146" = true ∧
    x.premise "In each case, the person has agreed to make payments under a retirement income fund to the individual who is the annuitant under the fund" = true ∧
    x.candidate "Defines carrier of a retirement income fund as any of four kinds of person that has agreed to make payments under a retirement income fund to the individual who is the annuitant under the fund: a person authorized to carry on an annuities business in Canada; a corporation authorized to offer trustee services to the public in Canada; a corporation approved by the Governor in Council for the purposes of section 146 and authorized to issue investment contracts; or a depositary referred to in section 146." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_CAR, and_assoc]

end rule_ITA_146_3_1_CAR

namespace rule_ITA_146_3_1_DB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_DB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a)(i): paid to the legal representative of the last annuitant after that annuitant's death, as would have been refunds of premiums had they been paid to the individual, if the fund were an RRSP that had not matured before the death" = true ∧
    x.premise "Paragraph (a)(ii): designated jointly by the legal representative and the individual in prescribed form filed with the Minister" = true ∧
    x.premise "Paragraph (b): paid to the individual after the last annuitant's death and would be refunds of premiums had the fund been an RRSP that had not matured before the death" = true ∧
    x.candidate "Defines designated benefit of an individual in respect of a registered retirement income fund as the total of (a) amounts paid out of or under the fund after the death of the last annuitant to that annuitant's legal representative that would have been refunds of premiums had they been paid to the individual (if the fund were an RRSP that had not matured before the death) and that the legal representative and the individual jointly designate in prescribed form filed with the Minister, and (b) amounts paid out of or under the fund after the last annuitant's death to the individual that would be refunds of premiums had the fund been an RRSP that had not matured before the death. In paragraph (a), 'refunds of premiums' has the meaning assigned by subsection 146(1); paragraph (b) uses the term with no such direction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_DB, and_assoc]

end rule_ITA_146_3_1_DB

namespace rule_ITA_146_3_1_MIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_MIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the year in which the fund was entered into: a nil amount" = true ∧
    x.premise "For any other year: the amount determined by the formula (A x B) + C" = true ∧
    x.premise "A is the total fair market value of all properties held in connection with the fund at the beginning of the year, other than annuity contracts held by a trust governed by the fund that, at the beginning of the year, are not described in paragraph (b.1) of the definition qualified investment" = true ∧
    x.premise "B, paragraph (a): where the first annuitant elected under the old paragraph (b) of the definition minimum amount (as it read before 1992) or under subparagraph 146.3(1)(f)(i) of the 1952 Act to use the age of another individual, the prescribed factor for the year in respect of the other individual" = true ∧
    x.premise "B, paragraph (b): where (a) does not apply and the first annuitant so elects before any payment is made by the carrier, the prescribed factor for the year in respect of the individual who was the first annuitant's spouse or common-law partner at the time of the election" = true ∧
    x.premise "B, paragraph (c): in any other case, the prescribed factor for the year in respect of the first annuitant" = true ∧
    x.premise "C applies where the fund governs a trust: the total of periodic payments under annuity contracts held by the trust at the beginning of the year (other than contracts described at that time in paragraph (b.1) of the definition qualified investment) paid to the trust in the year, or a reasonable estimate of a payment not made because the trust disposed of the right to it in the year" = true ∧
    x.candidate "Defines minimum amount under a retirement income fund for a year. For the year in which the fund was entered into it is nil; for any other year it is (A x B) + C, where A is the total fair market value of the properties held in connection with the fund at the beginning of the year (other than annuity contracts held by a trust governed by the fund that are not then described in paragraph (b.1) of the definition qualified investment), B is a prescribed factor chosen among three cases (the age of another individual under an election made before 1992 or under the 1952 Act; the first annuitant's spouse or common-law partner under an election before any payment is made; otherwise the first annuitant), and C, where the fund governs a trust, is the total of periodic payments under annuity contracts held by the trust (or a reasonable estimate where the right to payment was disposed of in the year). The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_MIN, and_assoc]

end rule_ITA_146_3_1_MIN

namespace rule_ITA_146_3_1_PHC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_PHC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is held by the carrier of the fund, whether as trustee or beneficial owner" = true ∧
    x.premise "The value of the property, or the income or loss from it, is relevant in determining the amount for a year payable to the annuitant under the fund" = true ∧
    x.candidate "Defines property held in connection with a retirement income fund as property held by the carrier of the fund, whether as trustee or beneficial owner, the value of which, or the income or loss from which, is relevant in determining the amount for a year payable to the annuitant under the fund." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_PHC, and_assoc]

end rule_ITA_146_3_1_PHC

namespace rule_ITA_146_3_1_QI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_QI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): an investment that would be described by any of paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204, if the reference in that definition to a trust governed by a deferred profit sharing plan or revoked plan were read as a reference to a trust governed by a registered retirement income fund and if that definition were read without reference to the words about excluded property in relation to the trust" = true ∧
    x.premise "Paragraph (b.1): a contract for an annuity issued by a licensed annuities provider where (i) the trust is the only person who is or may become entitled to any annuity payments under the contract, disregarding any later transfer by the trust, and (ii) the holder has a right to surrender the contract at any time for an amount that would, ignoring reasonable sales and administration charges, approximate the value of funds that could otherwise fund future periodic payments" = true ∧
    x.premise "Paragraph (b.2): a contract for an annuity issued by a licensed annuities provider where (i) annual or more frequent periodic payments are or may be made, (ii) the trust is the only person entitled to annuity payments, (iii) neither the time nor the amount of any payment may vary because of the length of any life other than the RRIF annuitant's (or, if the election referred to in the definition retirement income fund has been made, the RRIF annuitant's or spouse's or common-law partner's), (iv) the periodic payments begin not later than the end of the year following the year the trust acquired the contract, (v) payments run for life or joint lives with no guaranteed period or a guaranteed period not exceeding 90 years minus the lesser of the relevant ages, or for a term equal to 90 years minus one of those ages, and (vi) the payments are equal or unequal solely because of adjustments in accordance with subparagraphs 146(3)(b)(iii) to 146(3)(b)(v) or a uniform reduction on partial surrender" = true ∧
    x.premise "Paragraph (c): such other investments as may be prescribed by regulations of the Governor in Council made on the recommendation of the Minister of Finance" = true ∧
    x.candidate "Defines qualified investment for a trust governed by a registered retirement income fund. Paragraph (a) takes in an investment that would be described by paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204, read with the trust treated as governed by a registered retirement income fund and without the words 'with the exception of excluded property in relation to the trust'; paragraph (b.1) and paragraph (b.2) take in two kinds of annuity contract issued by a licensed annuities provider; paragraph (c) takes in other investments prescribed by regulation. Paragraph (b) is repealed. The conditions of paragraphs (b.1) and (b.2) are summarised in the conditions, not set out clause by clause." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_QI, and_assoc]

end rule_ITA_146_3_1_QI

namespace rule_ITA_146_3_1_RRIF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_RRIF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The fund is a retirement income fund" = true ∧
    x.premise "The Minister has accepted it for registration for the purposes of the Act" = true ∧
    x.premise "It is registered under the Social Insurance Number of the first annuitant under the fund" = true ∧
    x.candidate "Defines registered retirement income fund as a retirement income fund accepted by the Minister for registration for the purposes of the Act and registered under the Social Insurance Number of the first annuitant under the fund." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_RRIF, and_assoc]

end rule_ITA_146_3_1_RRIF

namespace rule_ITA_146_3_1_RIF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_RIF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The carrier undertakes to pay amounts to the annuitant in consideration for the transfer to the carrier of property" = true ∧
    x.premise "Where the annuitant so elects, the payments continue to the annuitant's spouse or common-law partner after the annuitant's death" = true ∧
    x.premise "In each year in which the minimum amount under the arrangement for the year is greater than nil, the total of the payments is not less than that minimum amount" = true ∧
    x.premise "The amount of any such payment does not exceed the value of the property held in connection with the arrangement immediately before the time of the payment" = true ∧
    x.candidate "Defines retirement income fund as an arrangement between a carrier and an annuitant under which, in consideration for the transfer of property to the carrier, the carrier undertakes to pay amounts to the annuitant (and, where the annuitant so elects, to the annuitant's spouse or common-law partner after the annuitant's death). The total paid in each year in which the minimum amount for the year is greater than nil is not less than that minimum amount, and no single payment exceeds the value of the property held in connection with the arrangement immediately before the payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_RIF, and_assoc]

end rule_ITA_146_3_1_RIF

namespace rule_ITA_146_3_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The year is 2008" = true ∧
    x.candidate "Fixes the minimum amount under a retirement income fund for 2008 at 75 per cent of the amount that would, in the absence of this subsection, be the minimum amount under the fund for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_1, and_assoc]

end rule_ITA_146_3_1_1

namespace rule_ITA_146_3_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a retirement income fund" = true ∧
    x.premise "Paragraph (a): for the purposes of subsections (5.1) and 153(1) and the definition periodic pension payment in section 5 of the Income Tax Conventions Interpretation Act" = true ∧
    x.premise "Paragraph (b): the individual who was the annuitant under the fund on January 1, 2008 attained 70 years of age in 2007" = true ∧
    x.defeats "146.3(1.1)" = false ∧
    x.candidate "Takes two cases out of subsection (1.1): it does not apply for the purposes of subsections (5.1) and 153(1) and the definition periodic pension payment in section 5 of the Income Tax Conventions Interpretation Act, nor where the individual who was the annuitant under the fund on January 1, 2008 attained 70 years of age in 2007." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_2, and_assoc]

end rule_ITA_146_3_1_2

namespace rule_ITA_146_3_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The year is 2015" = true ∧
    x.premise "The purposes are those of subsections (5.1) and 153(1) and the definition periodic pension payment in section 5 of the Income Tax Conventions Interpretation Act" = true ∧
    x.candidate "For the purposes of subsections (5.1) and 153(1) and the definition periodic pension payment in section 5 of the Income Tax Conventions Interpretation Act, fixes the minimum amount under a retirement income fund for 2015 as the amount it would be if determined using the prescribed factors under subsection 7308(3) or (4), as the case may be, of the Income Tax Regulations as they read on December 31, 2014. The prescribed factors are in the Regulations and are not encoded. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_3, and_assoc]

end rule_ITA_146_3_1_3

namespace rule_ITA_146_3_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The year is 2020" = true ∧
    x.candidate "Fixes the minimum amount under a retirement income fund for 2020 at 75% of the amount that would, in the absence of this subsection, be the minimum amount under the fund for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_4, and_assoc]

end rule_ITA_146_3_1_4

namespace rule_ITA_146_3_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a retirement income fund" = true ∧
    x.premise "The purposes are those of subsections (5.1) and 153(1) and the definition periodic pension payment in section 5 of the Income Tax Conventions Interpretation Act" = true ∧
    x.defeats "146.3(1.4)" = false ∧
    x.candidate "Takes subsection (1.4) out of the purposes of subsections (5.1) and 153(1) and the definition periodic pension payment in section 5 of the Income Tax Conventions Interpretation Act: for those purposes the 2020 reduction does not apply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_1_5, and_assoc]

end rule_ITA_146_3_1_5

namespace rule_ITA_146_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Paragraph (a): the fund provides that the carrier shall make only those payments described in paragraphs (d) and (e), the definition retirement income fund in subsection (1), and subsections (14) and (14.1)" = true ∧
    x.premise "Paragraph (b): the fund provides that payments under it may not be assigned in whole or in part" = true ∧
    x.premise "Paragraph (c): if the carrier is a depositary referred to in section 146, the fund provides that (i) the carrier has no right of offset as regards the property held in connection with the fund in respect of any debt or obligation owing to the carrier, and (ii) that property cannot be pledged, assigned or alienated as security for a loan or for any purpose other than making the payments described in paragraph (a)" = true ∧
    x.premise "Paragraph (d): the fund provides that, except where the annuitant's spouse or common-law partner becomes the annuitant, the carrier shall, on the annuitant's death, distribute the property held in connection with the fund, or an amount equal to its value at that time" = true ∧
    x.premise "Paragraph (e): the fund provides that, at the annuitant's direction, the carrier shall transfer all or part of the property held in connection with the fund, or an amount equal to its value at the time of the direction, with all information necessary for the continuance of the fund, to a person who has agreed to be the carrier of another registered retirement income fund of the annuitant, other than property required to be retained under paragraph (e.1) or (e.2)" = true ∧
    x.premise "Paragraph (e.1): see ITA-146.3-2-E1" = true ∧
    x.premise "Paragraph (e.2): see ITA-146.3-2-E2" = true ∧
    x.premise "Paragraph (f): the fund provides that the carrier shall not accept property as consideration other than property transferred from (i) an RRSP of the individual, (ii) another RRIF of the individual, (iii) the individual to the extent only that the amount of the consideration was an amount described in subparagraph 60(l)(v), (iv) a registered retirement income fund or registered retirement savings plan of the individual’s spouse or common-law partner or former spouse or common-law partner under a decree, order or judgment of a competent tribunal, or under a written separation agreement, relating to a division of property between the individual and the individual’s spouse or common-law partner or former spouse or common-law partner in settlement of rights arising out of, or on the breakdown of, their marriage or common-law partnership, (iv.1) a deferred profit sharing plan in accordance with subsection 147(19), (v) a registered pension plan of which the individual is a member, (vi) a registered pension plan in accordance with subsection 147.3(5) or (7), (vii) a specified pension plan in circumstances to which subsection 146(21) applies, (viii) a pooled registered pension plan in accordance with subsection 147.5(21), (ix) an advanced life deferred annuity under which the individual is the annuitant, if the transfer is a refund described under paragraph (g) of the definition advanced life deferred annuity in subsection 146.5(1), or (x) a FHSA in accordance with subsection 146.6(7)" = true ∧
    x.premise "Paragraph (h): the fund in all other respects complies with regulations of the Governor in Council made on the recommendation of the Minister of Finance" = true ∧
    x.defeats "146.3(2)(e.1)" = false ∧
    x.defeats "146.3(2)(e.2)" = false ∧
    x.performed "The Minister shall not accept a retirement income fund of an individual for registration unless, in the Minister's opinion, the listed conditions are complied with. Paragraphs (a) to (d), (f) and (h) are carried in the conditions (paragraph (g) is repealed). Paragraph (e) requires a transfer on the annuitant's direction, other than of property that must be retained under paragraph (e.1) or (e.2). Paragraphs (e.1) and (e.2), the retention rules, are encoded as ITA-146.3-2-E1 and ITA-146.3-2-E2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_2, and_assoc]

end rule_ITA_146_3_2

namespace rule_ITA_146_3_2_E1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_2_E1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the transferor carrier" = true ∧
    x.premise "The fund does not govern a trust, or governs a trust created before 1998 that does not hold an annuity contract as a qualified investment for the trust" = true ∧
    x.premise "An annuitant, at any time, directs the carrier to transfer all or part of the property held in connection with the fund, or an amount equal to its value at that time, to another registered retirement income fund of the annuitant or in accordance with subsection (14.1)" = true ∧
    x.performed "A condition for registration: where the fund does not govern a trust, or governs a trust created before 1998 that does not hold an annuity contract as a qualified investment, the fund provides that if an annuitant directs a transfer of all or part of the property held in connection with the fund, or an equal amount, to another registered retirement income fund of the annuitant or in accordance with subsection (14.1), the transferor shall retain an amount equal to the lesser of (i) the fair market value of the portion of the property that would, if its value does not decline after the transfer, suffice to ensure that the minimum amount for the year of the transfer may be paid to the annuitant in the year, and (ii) the fair market value of all the property." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_2_E1, and_assoc]

end rule_ITA_146_3_2_E1

namespace rule_ITA_146_3_2_E2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_2_E2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the transferor carrier" = true ∧
    x.premise "Paragraph (e.1) does not apply" = true ∧
    x.premise "An annuitant, at any time, directs the carrier to transfer all or part of the property held in connection with the fund, or an amount equal to its value at that time, to another registered retirement income fund of the annuitant or in accordance with subsection (14.1)" = true ∧
    x.premise "The total of (i) all amounts each of which is the fair market value, immediately after the transfer, of a property held in connection with the fund that is property other than an annuity contract or an annuity contract described in paragraph (b.1) of the definition qualified investment in subsection 146.3(1), and (ii) all amounts each of which is a reasonable estimate, as of the time of the transfer, of an annual or more frequent periodic payment under an annuity contract (other than one described in clause 146.3(2)(e.2)(i)(B)) that the trust may receive after the transfer and in the year of the transfer, is not less than the excess of the minimum amount under the fund for the year over the total of amounts received out of or under the fund before the transfer that are included in computing the annuitant's income for the year" = true ∧
    x.defeats "146.3(2)(e.1)" = false ∧
    x.performed "A condition for registration where paragraph (e.1) does not apply: the fund provides that if an annuitant directs a transfer of all or part of the property held in connection with the fund, or an equal amount, to another registered retirement income fund of the annuitant or in accordance with subsection (14.1), the transferor shall retain property sufficient to ensure that the total of (i) the fair market value, immediately after the transfer, of property other than an annuity contract or of an annuity contract described in paragraph (b.1) of the definition qualified investment, and (ii) reasonable estimates of annual or more frequent periodic payments under other annuity contracts that the trust may receive after the transfer in the year, is not less than the amount, if any, by which the minimum amount under the fund for the year exceeds the total of amounts received out of or under the fund before the transfer that are included in computing the annuitant's income for the year. The retention condition is carried in prose; the test totals are not typed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_2_E2, and_assoc]

end rule_ITA_146_3_2_E2

namespace rule_ITA_146_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement income fund" = true ∧
    x.premise "Throughout the period in the year during which the trust was in existence, the trust was governed by a registered retirement income fund of an individual" = true ∧
    x.premise "Carve-out (a): the trust has borrowed money in the year or has borrowed money that it has not repaid before the commencement of the year" = true ∧
    x.premise "Carve-out (b): the trust received a gift of property (other than a transfer from a registered retirement savings plan under which the individual is the annuitant or a transfer from a registered retirement income fund under which the individual is the annuitant) in the year, or in a preceding year and has not divested itself of the property or any property substituted for it before the commencement of the year" = true ∧
    x.premise "Carve-out (c): the trust carried on any business or businesses in the year" = true ∧
    x.defeats "146.3(9)" = false ∧
    x.candidate "No tax is payable under this Part by a trust on its taxable income for a taxation year if, throughout the period in the year during which the trust was in existence, it was governed by a registered retirement income fund of an individual. The exemption is lost, and tax is payable, if the trust (a) borrowed money in the year or has unrepaid borrowing from before the year, (b) received a gift of property (other than a transfer from the individual's RRSP or RRIF) in the year or kept such property from a preceding year, or (c) carried on a business in the year; paragraphs (d) and (e) measure the tax and are encoded as ITA-146.3-3-D and ITA-146.3-3-E. The exemption yields to subsection (9)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3, and_assoc]

end rule_ITA_146_3_3

namespace rule_ITA_146_3_3_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement income fund" = true ∧
    x.premise "Paragraph 146.3(3)(a) or 146.3(3)(b) applies to the trust for the year" = true ∧
    x.performed "Where paragraph (3)(a) or (b) applies (borrowing, or a gift of property), tax is payable under this Part by the trust on its taxable income for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3_D, and_assoc]

end rule_ITA_146_3_3_D

namespace rule_ITA_146_3_3_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement income fund" = true ∧
    x.premise "Neither paragraph 146.3(3)(a) nor paragraph 146.3(3)(b) applies" = true ∧
    x.premise "Paragraph 146.3(3)(c) applies" = true ∧
    x.performed "Where neither paragraph (3)(a) nor (b) applies and paragraph (3)(c) applies (the trust carried on a business), tax is payable under this Part by the trust on the amount, if any, by which (i) the amount that its taxable income for the year would be if it had no incomes or losses from sources other than from the business or businesses exceeds (ii) such portion of the amount in (i) as can reasonably be considered to be income from, or from the disposition of, qualified investments for the trust. The tax base is typed; (i) and (ii) are variables, and 'reasonably be considered' is carried by the variable's name." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3_E, and_assoc]

end rule_ITA_146_3_3_E

namespace rule_ITA_146_3_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement income fund" = true ∧
    x.premise "The last annuitant under the registered retirement income fund has died" = true ∧
    x.premise "The year is after the year following the year in which the last annuitant died" = true ∧
    x.performed "Notwithstanding subsection (3), if the last annuitant under a registered retirement income fund has died, tax is payable under this Part by the trust governed by the fund on its taxable income for each year after the year following the year in which the last annuitant died." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_3_1, and_assoc]

end rule_ITA_146_3_3_1

namespace rule_ITA_146_3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who is the annuitant under the fund" = true ∧
    x.premise "At any time in a taxation year a trust governed by a registered retirement income fund (a) disposes of property for a consideration less than its fair market value at the time of the disposition, or for no consideration, or (b) acquires property for a consideration greater than its fair market value at the time of the acquisition" = true ∧
    x.performed "Where a trust governed by a registered retirement income fund (a) disposes of property for less than its fair market value, or for no consideration, or (b) acquires property for more than its fair market value, 2 times the difference between that fair market value and the consideration, if any, is included in computing the income for the year of the annuitant under the fund at that time. The variable stands for the difference between fair market value and consideration in either case." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_4, and_assoc]

end rule_ITA_146_3_4

namespace rule_ITA_146_3_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who receives an amount out of or under a registered retirement income fund" = true ∧
    x.premise "The taxpayer received the amount in the taxation year out of or under a registered retirement income fund" = true ∧
    x.premise "Excluded, paragraph (a): part of the amount included in computing another taxpayer's income by virtue of subsections 146.3(6) and 146.3(6.2)" = true ∧
    x.premise "Excluded, paragraph (b): an amount received in respect of the income of the trust under the fund for a taxation year for which the trust was not exempt from tax by virtue of subsection 146.3(3.1)" = true ∧
    x.premise "Excluded, paragraph (c): an amount that relates to interest, or to another amount included in computing income otherwise than because of this section, and that would, if the fund were a registered retirement savings plan, be a tax-paid amount (within the meaning assigned by paragraph (b) of the definition tax-paid amount in subsection 146(1))" = true ∧
    x.premise "Excluded, paragraph (d): an amount in respect of which the annuitant pays a tax under Part XI.01, unless the tax is waived, cancelled or refunded" = true ∧
    x.performed "All amounts received by a taxpayer in the year out of or under a registered retirement income fund are included in computing the taxpayer's income for the year, other than the portion that can reasonably be regarded as one of four excluded items. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5, and_assoc]

end rule_ITA_146_3_5

namespace rule_ITA_146_3_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer whose spouse or common-law partner is the annuitant under a spousal or common-law partner RRIF" = true ∧
    x.premise "At any time in a taxation year a particular amount in respect of a registered retirement income fund that is a spousal or common-law partner plan in relation to the taxpayer is required to be included in the income of the taxpayer's spouse or common-law partner" = true ∧
    x.premise "The taxpayer is not living separate and apart from the spouse or common-law partner at that time by reason of the breakdown of their marriage or common-law partnership" = true ∧
    x.premise "Paragraph (a): the total of premiums paid by the taxpayer in the year or in one of the two immediately preceding taxation years to an RRSP under which the spouse or common-law partner was the annuitant at the time of payment" = true ∧
    x.premise "Paragraph (b): the particular amount" = true ∧
    x.premise "Paragraph (c): the amount, if any, by which the total of amounts in respect of the fund required, in the year and at or before that time, to be included in the spouse's or common-law partner's income exceeds the minimum amount under the fund for the year" = true ∧
    x.performed "If at any time in a taxation year a particular amount in respect of a registered retirement income fund that is a spousal or common-law partner plan in relation to a taxpayer is required to be included in the income of the taxpayer's spouse or common-law partner, and the taxpayer is not living separate and apart from that spouse or common-law partner by reason of the breakdown of their marriage or common-law partnership, an amount equal to the least of (a) the taxpayer's premiums to the spouse's RRSP in the year and the two preceding years, (b) the particular amount, and (c) the amount by which the spouse's required inclusions in respect of the fund exceed the minimum amount for the year is included in computing the taxpayer's income for the year. Premiums, spousal plan and annuitant are defined in subsection 146(1)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_1, and_assoc]

end rule_ITA_146_3_5_1

namespace rule_ITA_146_3_5_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who has paid more than one premium described in subsection 146.3(5.1)" = true ∧
    x.premise "The taxpayer has paid more than one premium described in subsection 146.3(5.1)" = true ∧
    x.candidate "Orders the premiums: where a taxpayer has paid more than one premium described in subsection (5.1), a premium (or part) paid at any time is deemed to have been included in computing the taxpayer's income under that subsection before premiums paid after that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_3, and_assoc]

end rule_ITA_146_3_5_3

namespace rule_ITA_146_3_5_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer and the taxpayer's spouse" = true ∧
    x.premise "In respect of an amount required at any time in a taxation year to be included in computing the income of the taxpayer's spouse, all or part of a premium has, by reason of subsection 146.3(5.1), been included in computing the taxpayer's income for the year" = true ∧
    x.candidate "Where, in respect of an amount required at any time in a taxation year to be included in computing the income of a taxpayer's spouse, all or part of a premium has, by reason of subsection (5.1), been included in computing the taxpayer's income for the year, that premium or part is, for the purposes of subsections (5.1) and 146(8.3) after that time, deemed not to have been a premium paid to a registered retirement savings plan under which the taxpayer's spouse was the annuitant. Bilingual divergence (R. v. Daoust escalation): EN names only \"spouse\", whereas official FR I-3.3.xml includes common-law partners (\"époux ou conjoint de fait\") throughout s. 146.3(5.4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_4_A, and_assoc]

end rule_ITA_146_3_5_4_A

namespace rule_ITA_146_3_5_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer's spouse" = true ∧
    x.premise "In respect of an amount required at any time in a taxation year to be included in computing the income of the taxpayer's spouse, all or part of a premium has, by reason of subsection 146.3(5.1), been included in computing the taxpayer's income for the year" = true ∧
    x.invoked "Where, in respect of an amount required at any time in a taxation year to be included in computing the income of a taxpayer's spouse, all or part of a premium has, by reason of subsection (5.1), been included in computing the taxpayer's income for the year, an amount equal to the premium or part may be deducted in computing the spouse's income for the year. Bilingual divergence (R. v. Daoust escalation): EN names only \"spouse\", whereas official FR I-3.3.xml includes common-law partners (\"époux ou conjoint de fait\") throughout s. 146.3(5.4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_4_B, and_assoc]

end rule_ITA_146_3_5_4_B

namespace rule_ITA_146_3_5_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "Paragraph (a): at any time during the year in which the taxpayer dies" = true ∧
    x.premise "Paragraph (b): either the taxpayer or the annuitant is a non-resident at the particular time referred to in subsection 146.3(5.1)" = true ∧
    x.premise "Paragraph (c): a payment received in full or partial commutation of a registered retirement savings plan or a registered retirement income fund and in respect of which a deduction was made under paragraph 60(l), if, where the deduction was in respect of the acquisition of an annuity, the terms of the annuity provide that it cannot be commuted, and it is not commuted, in whole or in part within 3 years after the acquisition" = true ∧
    x.premise "Paragraph (d): an amount deemed by subsection 146.3(6) to have been received by an annuitant under a registered retirement income fund immediately before the annuitant's death" = true ∧
    x.defeats "146.3(5.1)" = false ∧
    x.candidate "Subsection (5.1) does not apply in four cases: (a) in respect of a taxpayer at any time during the year in which the taxpayer dies; (b) where either the taxpayer or the annuitant is a non-resident at the particular time referred to in that subsection; (c) to a payment received in full or partial commutation of an RRSP or RRIF for which a deduction was made under paragraph 60(l), where, if the deduction was for the acquisition of an annuity, its terms provide that it cannot be commuted, and it is not commuted, within 3 years after the acquisition; (d) in respect of an amount deemed by subsection (6) to have been received by an annuitant immediately before death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_5_5, and_assoc]

end rule_ITA_146_3_5_5

namespace rule_ITA_146_3_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the last annuitant under a registered retirement income fund" = true ∧
    x.premise "The last annuitant under a registered retirement income fund dies" = true ∧
    x.candidate "Where the last annuitant under a registered retirement income fund dies, that annuitant is deemed to have received, immediately before death, an amount out of or under a registered retirement income fund equal to the fair market value of the property of the fund at the time of the death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6, and_assoc]

end rule_ITA_146_3_6

namespace rule_ITA_146_3_6_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who receives a designated benefit" = true ∧
    x.premise "A designated benefit of an individual in respect of a registered retirement income fund is received by the legal representative of the last annuitant under the fund" = true ∧
    x.candidate "A designated benefit of an individual in respect of a registered retirement income fund that is received by the legal representative of the last annuitant under the fund is deemed to be received by the individual out of or under the fund at the time it is received by the legal representative." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_1_A, and_assoc]

end rule_ITA_146_3_6_1_A

namespace rule_ITA_146_3_6_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any other person" = true ∧
    x.premise "A designated benefit of an individual in respect of a registered retirement income fund is received by the legal representative of the last annuitant under the fund" = true ∧
    x.defeats "146.3(1)" = false ∧
    x.candidate "A designated benefit of an individual that is received by the legal representative of the last annuitant is deemed, except for the purpose of the definition designated benefit in subsection (1), not to be received out of or under the fund by any other person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_1_B, and_assoc]

end rule_ITA_146_3_6_1_B

namespace rule_ITA_146_3_6_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a particular individual who receives a designated benefit" = true ∧
    x.premise "The purpose is that of subparagraph 60(l)(v)" = true ∧
    x.premise "The eligible amount is nil unless the particular individual was (a) a spouse or common-law partner of the last annuitant under the fund, or (b) a child or grandchild of that annuitant who was dependent because of physical or mental infirmity on that annuitant" = true ∧
    x.premise "Where (a) or (b) applies, the eligible amount is A × [1 - ((B - C) / D)]" = true ∧
    x.candidate "For the purpose of subparagraph 60(l)(v), the eligible amount of a particular individual for a taxation year in respect of a registered retirement income fund is nil unless the individual was (a) a spouse or common-law partner of the last annuitant, or (b) a child or grandchild of that annuitant who was dependent because of physical or mental infirmity on that annuitant, in which case it is A x [1 - ((B - C) / D)]. A is the portion of the individual's designated benefit included under subsection (5) in the individual's income for the year; B is the minimum amount under the fund for the year; C is the lesser of the total amounts included under subsection (5) in an annuitant's income for the year in respect of amounts received out of or under the fund and the minimum amount; D is the total of the portions of designated benefits included under subsection (5) in individuals' income for the year. The formula divides, which the typed expression cannot state. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_11, and_assoc]

end rule_ITA_146_3_6_11

namespace rule_ITA_146_3_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an annuitant under a registered retirement income fund" = true ∧
    x.premise "The deduction is from the amount deemed by subsection 146.3(6) to be received by an annuitant out of or under a registered retirement income fund" = true ∧
    x.premise "The deduction does not exceed A × [1 - ((B + C - D) / (B + C))]" = true ∧
    x.invoked "There may be deducted from the amount deemed by subsection (6) to be received by an annuitant out of or under a registered retirement income fund an amount not exceeding A x [1 - ((B + C - D) / (B + C))]. A is the total of designated benefits, tax-paid amounts received by individuals who received designated benefits otherwise than because of subsection (6.1), and tax-paid amounts received by the last annuitant's legal representative to the extent it could have designated them; B is the fair market value of the fund's property at the later of the end of the first calendar year after the annuitant's death and the time immediately after the last designated benefit is received; C is the total of amounts paid out of the fund after the last annuitant's death and before that time; D is the lesser of the fair market value of the fund's property at death and B + C. The formula divides, which the typed expression cannot state. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_2, and_assoc]

end rule_ITA_146_3_6_2

namespace rule_ITA_146_3_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the last annuitant under a registered retirement income fund" = true ∧
    x.premise "The last annuitant under a registered retirement income fund dies" = true ∧
    x.premise "The amount is determined after all amounts payable out of or under the fund have been paid" = true ∧
    x.premise "A is the total of all amounts each of which is (a) the amount deemed by subsection (6) to have been received by the annuitant out of or under the fund, (b) an amount (other than one described in (c)) received, after the death, by a taxpayer out of or under the fund and included, because of subsection (5), in computing the taxpayer's income, or (c) an amount that would, if the fund were a registered retirement savings plan, be a tax-paid amount in respect of the fund" = true ∧
    x.premise "B is the total of all amounts paid out of or under the fund after the death of the annuitant" = true ∧
    x.invoked "If the last annuitant under a registered retirement income fund dies, there may be deducted in computing the annuitant's income for the year of death an amount not exceeding A - B, determined after all amounts payable out of or under the fund have been paid. A is the total of the amount deemed received under subsection (6), amounts (other than tax-paid amounts) received by a taxpayer after the death and included under subsection (5), and tax-paid amounts in respect of the fund; B is the total of all amounts paid out of or under the fund after the death. The formula result is floored at zero by section 257." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_3, and_assoc]

end rule_ITA_146_3_6_3

namespace rule_ITA_146_3_6_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the last annuitant under a registered retirement income fund" = true ∧
    x.premise "Paragraph (a): at any time after the death of the annuitant, a trust governed by the fund held an investment that is not a qualified investment" = true ∧
    x.premise "Paragraph (b): the last payment out of or under the fund was made after the end of the year following the year in which the annuitant died" = true ∧
    x.premise "Not applicable where the Minister has waived in writing the application of this subsection with respect to all or any portion of the amount determined in subsection (6.3)" = true ∧
    x.defeats "146.3(6.3)" = false ∧
    x.candidate "Subsection (6.3) does not apply if (a) at any time after the death of the annuitant, a trust governed by the fund held an investment that is not a qualified investment, or (b) the last payment out of or under the fund was made after the end of the year following the year in which the annuitant died. This subsection does not apply where the Minister has waived in writing its application with respect to all or any portion of the amount determined in subsection (6.3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_6_4, and_assoc]

end rule_ITA_146_3_6_4

namespace rule_ITA_146_3_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who is the annuitant under the fund" = true ∧
    x.premise "At any time in a taxation year a trust governed by a registered retirement income fund uses or permits to be used any property of the trust as security for a loan" = true ∧
    x.performed "If at any time in a taxation year a trust governed by a registered retirement income fund uses or permits to be used any property of the trust as security for a loan, the fair market value of the property at the time it commenced to be so used is included in computing the income for the year of the annuitant under the fund at that time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_7, and_assoc]

end rule_ITA_146_3_7

namespace rule_ITA_146_3_9_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_9_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement income fund" = true ∧
    x.premise "A trust governed by a registered retirement income fund holds, at any time in a taxation year, a property that is not a qualified investment" = true ∧
    x.performed "If a trust that is governed by a registered retirement income fund holds, at any time in a taxation year, a property that is not a qualified investment, tax is payable under this Part by the trust on the amount that its taxable income for the year would be if it had no incomes or losses from sources other than the property that is not a qualified investment or no capital gains or capital losses other than from the disposition of that property, as the case may be. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_9_A, and_assoc]

end rule_ITA_146_3_9_A

namespace rule_ITA_146_3_9_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_9_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered retirement income fund" = true ∧
    x.premise "The purposes are those of paragraph 146.3(9)(a)" = true ∧
    x.candidate "For the purposes of paragraph (9)(a), (i) income includes dividends described in section 83 (an inclusion that widens the meaning of income for paragraph (9)(a) only, so it carries no deeming edge), and (ii) paragraphs 38(a) and (b) are to be read as if the fraction set out in each of them were replaced by the word 'all'." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_9_B, and_assoc]

end rule_ITA_146_3_9_B

namespace rule_ITA_146_3_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who is at that time the annuitant under the fund" = true ∧
    x.premise "At any time in a taxation year a loan for which a trust governed by a registered retirement income fund has used or permitted to be used trust property as security ceases to be extant" = true ∧
    x.premise "The fair market value of the property so used was included by virtue of subsection 146.3(7) in computing the income of a taxpayer who was the annuitant under the fund" = true ∧
    x.premise "Paragraph (a): the net loss (exclusive of payments by the trust as or on account of interest) sustained by the trust in consequence of its using or permitting to be used the property as security for the loan and not as a result of a change in the fair market value of the property" = true ∧
    x.premise "Paragraph (b): the amount so included in computing the income of a taxpayer in consequence of the trust's using or permitting to be used the property as security for the loan" = true ∧
    x.invoked "Where a loan for which a trust governed by a registered retirement income fund used trust property as security ceases to be extant, and the property's fair market value was included under subsection (7) in the income of an annuitant, there may be deducted in computing the income for a taxation year of the then annuitant an amount equal to the amount, if any, remaining when (a) the net loss sustained by the trust in consequence of using the property as security (exclusive of interest payments, and not as a result of a change in fair market value) is deducted from (b) the amount so included in the income of a taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_10, and_assoc]

end rule_ITA_146_3_10

namespace rule_ITA_146_3_11_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_11_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an amended fund" = true ∧
    x.premise "On any day after a retirement income fund has been accepted by the Minister for registration, the fund is revised or amended or a new fund is substituted for it" = true ∧
    x.premise "The fund as revised or amended or the new fund substituted for it (the amended fund) does not comply with the requirements of this section for its acceptance for registration" = true ∧
    x.candidate "Where, on any day after a retirement income fund has been accepted for registration, the fund is revised or amended or a new fund is substituted for it, and the fund as revised or amended or the new fund (the 'amended fund') does not comply with the requirements of this section for acceptance for registration, the amended fund is deemed, for the purposes of the Act, not to be a registered retirement income fund. The local term 'amended fund' is defined within the subsection and is not a separate definition rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_11_A, and_assoc]

end rule_ITA_146_3_11_A

namespace rule_ITA_146_3_11_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_11_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who was the annuitant under the fund before it became an amended fund" = true ∧
    x.premise "On any day after a retirement income fund has been accepted by the Minister for registration, the fund is revised or amended or a new fund is substituted for it, and the amended fund does not comply with the requirements of this section" = true ∧
    x.performed "In the circumstances of subsection (11), the taxpayer who was the annuitant under the fund before it became an amended fund includes as income received out of the fund, in computing income for the taxation year that includes that day, an amount equal to the fair market value of all the property held in connection with the fund immediately before that time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_11_B, and_assoc]

end rule_ITA_146_3_11_B

namespace rule_ITA_146_3_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement under a retirement income fund" = true ∧
    x.premise "The purposes are those of subsection 146.3(11)" = true ∧
    x.premise "An arrangement under which a right or obligation under a retirement income fund is released or extinguished wholly or in part, in exchange or substitution for any right or obligation or otherwise, other than an arrangement the sole object and legal effect of which is to revise or amend the fund" = true ∧
    x.premise "Alternatively, an arrangement under which payment of any amount by way of loan or otherwise is made on the security of a right under a retirement income fund" = true ∧
    x.candidate "For the purposes of subsection (11), an arrangement under which a right or obligation under a retirement income fund is released or extinguished, wholly or in part and either in exchange or substitution for any right or obligation or otherwise (other than an arrangement the sole object and legal effect of which is to revise or amend the fund), or under which payment of any amount by way of loan or otherwise is made on the security of a right under a retirement income fund, is deemed to be a new fund substituted for the retirement income fund." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_12, and_assoc]

end rule_ITA_146_3_12

namespace rule_ITA_146_3_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an annuitant of a registered retirement income fund" = true ∧
    x.premise "Paragraph (a): transferred on behalf of an individual who is a spouse or common-law partner or former spouse or common-law partner of the annuitant and who is entitled to the amount under a decree, an order or a judgment of a competent tribunal, or under a written agreement, that relates to a division of property between the annuitant and the individual in settlement of rights that arise out of, or on a breakdown of, their marriage or common-law partnership" = true ∧
    x.premise "Paragraph (b): transferred directly to (i) a registered retirement income fund under which the individual is the annuitant, or (ii) a registered retirement savings plan under which the individual is the annuitant" = true ∧
    x.candidate "An amount is transferred from a registered retirement income fund of an annuitant in accordance with subsection (14) if the amount is (a) transferred on behalf of an individual who is a spouse, common-law partner or former spouse or common-law partner of the annuitant and who is entitled to it under a decree, order, judgment or written agreement relating to a division of property between them in settlement of rights arising out of, or on a breakdown of, their marriage or common-law partnership, and (b) transferred directly to a registered retirement income fund under which the individual is the annuitant, or to a registered retirement savings plan under which the individual is the annuitant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14, and_assoc]

end rule_ITA_146_3_14

namespace rule_ITA_146_3_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an annuitant of a registered retirement income fund" = true ∧
    x.premise "Paragraph (a): transferred at the direction of the annuitant directly to an account of the annuitant under a pooled registered pension plan" = true ∧
    x.premise "Paragraph (b): transferred at the direction of the annuitant directly to a registered pension plan of which, at any time before the transfer, the annuitant was a member (as defined in subsection 147.1(1)) or to a specified pension plan and allocated to the annuitant under a money purchase provision (as defined in subsection 147.1(1)) of the plan" = true ∧
    x.premise "Paragraph (c): transferred at the direction of the annuitant directly to a licensed annuities provider to acquire an advanced life deferred annuity for the benefit of the annuitant" = true ∧
    x.candidate "An amount is transferred from a registered retirement income fund of an annuitant in accordance with subsection (14.1) if the amount is (a) transferred at the annuitant's direction directly to an account of the annuitant under a pooled registered pension plan; (b) transferred at the annuitant's direction directly to a registered pension plan of which the annuitant was a member at any time before the transfer, or to a specified pension plan, and allocated to the annuitant under a money purchase provision of the plan; or (c) transferred at the annuitant's direction directly to a licensed annuities provider to acquire an advanced life deferred annuity for the annuitant's benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14_1, and_assoc]

end rule_ITA_146_3_14_1

namespace rule_ITA_146_3_14_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The amount is transferred on behalf of an individual in accordance with paragraph (2)(e) or subsection (14) or (14.1)" = true ∧
    x.premise "The exclusion from income applies solely because of that transfer" = true ∧
    x.candidate "An amount transferred on behalf of an individual in accordance with paragraph (2)(e) or subsection (14) or (14.1) is not, solely because of that transfer, to be included in computing the income of any taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14_2_A, and_assoc]

end rule_ITA_146_3_14_2_A

namespace rule_ITA_146_3_14_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The amount is transferred on behalf of an individual in accordance with paragraph (2)(e) or subsection (14) or (14.1)" = true ∧
    x.performed "An amount transferred on behalf of an individual in accordance with paragraph (2)(e) or subsection (14) or (14.1) is not to be deducted in computing the income of any taxpayer. The words 'solely because of that transfer' qualify paragraph (a) only." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_14_2_B, and_assoc]

end rule_ITA_146_3_14_2_B

namespace rule_ITA_146_3_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the annuitant or any other person" = true ∧
    x.premise "An amount is credited or added to a deposit with a depositary referred to in paragraph (d) of the definition carrier in subsection 146.3(1) as interest or income in respect of the deposit" = true ∧
    x.premise "The deposit is a registered retirement income fund at the time the amount is credited or added" = true ∧
    x.premise "During the calendar year in which the amount is credited or added or during the preceding calendar year, the annuitant under the fund was alive" = true ∧
    x.candidate "Where an amount is credited or added to a deposit with a depositary referred to in paragraph (d) of the definition carrier in subsection (1) as interest or income, the deposit is a registered retirement income fund at that time, and the annuitant under the fund was alive during that calendar year or the preceding calendar year, the amount is deemed not to be received by the annuitant or any other person solely because of the crediting or adding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_3_15, and_assoc]

end rule_ITA_146_3_15

namespace rule_ITA_146_2_1_DIST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_DIST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of section 146.2 and Part XI.01, a distribution under an arrangement of which an individual is the holder is a payment out of or under the arrangement in satisfaction of all or part of the holder’s interest in the arrangement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_DIST, and_assoc]

end rule_ITA_146_2_1_DIST

namespace rule_ITA_146_2_1_HOLDER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_HOLDER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Until the death of the individual who entered into the arrangement with the issuer, the individual is the holder" = true ∧
    x.premise "At and after that death, the survivor is the holder if the survivor acquires all of the individual’s rights as the holder of the arrangement" = true ∧
    x.premise "and, to the extent not included in those rights, the unconditional right to revoke any beneficiary designation made, or similar direction imposed, by the individual under the arrangement or relating to property held in connection with it" = true ∧
    x.premise "At and after the death of a later holder, that holder’s survivor is the holder on the same two acquisition tests" = true ∧
    x.candidate "For the purposes of section 146.2 and Part XI.01, the holder of an arrangement is the individual who entered into it with the issuer until that individual dies. At and after the death, the holder is the individual’s survivor, if the survivor acquires all of the individual’s rights as holder and, to the extent not included in those rights, the unconditional right to revoke any beneficiary designation or similar direction made by the individual. The same test passes the holder’s status on at each later holder’s death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_HOLDER, and_assoc]

end rule_ITA_146_2_1_HOLDER

namespace rule_ITA_146_2_1_ISSUER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_ISSUER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of section 146.2 and Part XI.01, the issuer of an arrangement is the person described as the issuer in the definition qualifying arrangement (a cross-reference; see ITA-146.2-1-QA)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_ISSUER, and_assoc]

end rule_ITA_146_2_1_ISSUER

namespace rule_ITA_146_2_1_QA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_QA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The arrangement is entered into after 2008 between a person (the issuer) and an individual (other than a trust) who is at least 18 years of age" = true ∧
    x.premise "It is an arrangement in trust with a corporation licensed or otherwise authorized to carry on in Canada the business of offering to the public its services as trustee, an annuity contract with a licensed annuities provider, or a deposit with a person who is, or is eligible to become, a member of the Canadian Payments Association or a credit union that is a shareholder or member of a central" = true ∧
    x.premise "It provides for contributions to be made to the issuer in consideration of, or to be used, invested or otherwise applied for the purpose of, the issuer making distributions to the holder" = true ∧
    x.premise "The issuer and the individual agree, at the time it is entered into, that the issuer will file with the Minister an election to register it as a TFSA" = true ∧
    x.premise "At all times from the time it is entered into to the particular time, it complies with the conditions in subsection (2)" = true ∧
    x.candidate "At a particular time, a qualifying arrangement is an arrangement that meets five tests. It is entered into after 2008 between a person (the issuer) and an individual, other than a trust, who is at least 18. It is an arrangement in trust with a licensed trust company, an annuity contract with a licensed annuities provider, or a deposit with a Canadian Payments Association member or a credit union that belongs to a central. It provides for contributions to the issuer to be used for distributions to the holder. The issuer and the individual agree when it is entered into that the issuer will file an election to register it as a TFSA. Throughout the period from entry to the particular time, it complies with the conditions in subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_QA, and_assoc]

end rule_ITA_146_2_1_QA

namespace rule_ITA_146_2_1_SURV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_SURV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of section 146.2 and Part XI.01, the survivor of an individual is another individual who is, immediately before the individual’s death, a spouse or common-law partner of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_1_SURV, and_assoc]

end rule_ITA_146_2_1_SURV

namespace rule_ITA_146_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying arrangement" = true ∧
    x.premise "(a) The arrangement requires that it be maintained for the exclusive benefit of the holder (determined without regard to any right of a person to receive a payment out of or under the arrangement only on or after the death of the holder)" = true ∧
    x.premise "(b) The arrangement prohibits, while there is a holder, anyone who is neither the holder nor the issuer from having rights relating to the amount and timing of distributions and the investing of funds" = true ∧
    x.premise "(c) The arrangement prohibits anyone other than the holder from making contributions" = true ∧
    x.premise "(d) The arrangement permits distributions to be made to reduce the amount of tax otherwise payable by the holder under section 207.02 or 207.03" = true ∧
    x.premise "(e) The arrangement provides that, at the direction of the holder, the issuer shall transfer all or any part of the property held in connection with it (or an amount equal to its value) to another TFSA of the holder" = true ∧
    x.premise "(f) If the arrangement is an arrangement in trust, it prohibits the trust from borrowing money or other property for the purposes of the arrangement" = true ∧
    x.premise "(g) The arrangement complies with prescribed conditions" = true ∧
    x.candidate "The conditions that paragraph (e) of the definition qualifying arrangement requires an arrangement to meet are seven. They are carried as conditions on this rule, one per paragraph (a) to (g). Paragraph (g) refers to prescribed conditions, which are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_2, and_assoc]

end rule_ITA_146_2_2

namespace rule_ITA_146_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement seeking to be a qualifying arrangement" = true ∧
    x.premise "Applies only to the conditions in paragraphs (2)(a), (b) and (e)" = true ∧
    x.premise "Only to the extent that they are inconsistent with subsection (4)" = true ∧
    x.defeats "146.2(2)" = false ∧
    x.defeats "146.2(4)" = false ∧
    x.candidate "The conditions in paragraphs (2)(a), (b) and (e) do not apply to the extent that they are inconsistent with subsection (4), the rule that lets a holder use the TFSA as security for a loan. Carried as an applicationGate on subsection (2), with a subjectTo edge to subsection (4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_3, and_assoc]

end rule_ITA_146_2_3

namespace rule_ITA_146_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a holder of a TFSA" = true ∧
    x.premise "The terms and conditions of the indebtedness are terms and conditions that persons dealing at arm’s length with each other would have entered into" = true ∧
    x.premise "It can reasonably be concluded that none of the main purposes for that use is to enable a person (other than the holder) or a partnership to benefit from the exemption from tax under this Part of any amount in respect of the TFSA" = true ∧
    x.invoked "A holder of a TFSA may use the holder’s interest (or, for civil law, right) in the TFSA as security for a loan or other indebtedness if the terms are those that persons dealing at arm’s length would have entered into, and it can reasonably be concluded that none of the main purposes of the use is to let a person other than the holder, or a partnership, benefit from the exemption from tax under this Part of any amount in respect of the TFSA." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_4, and_assoc]

end rule_ITA_146_2_4

namespace rule_ITA_146_2_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying arrangement that is a deposit" = true ∧
    x.premise "The terms and conditions of the indebtedness and the right of set-off are terms and conditions that persons dealing at arm’s length with each other would have entered into" = true ∧
    x.premise "It is reasonable to conclude that none of the main purposes for the right of set-off is to enable a person (other than the holder) or a partnership to benefit from the exemption from tax under this Part of any amount in respect of the TFSA" = true ∧
    x.invoked "A qualifying arrangement that is a deposit may provide that the issuer has the right to set off any indebtedness owed by the holder to the issuer, or to a person related to the issuer, against the holder’s interest in the arrangement, if the terms of the indebtedness and the right are those that persons dealing at arm’s length would have entered into, and it is reasonable to conclude that none of the main purposes of the right is to let a person other than the holder, or a partnership, benefit from the exemption from tax under this Part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_4_1, and_assoc]

end rule_ITA_146_2_4_1

namespace rule_ITA_146_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the issuer of an arrangement" = true ∧
    x.premise "The arrangement is, at the time it is entered into, a qualifying arrangement" = true ∧
    x.premise "Its issuer files with the Minister an election in prescribed form and manner to register it as a TFSA under the Social Insurance Number of the individual with whom it was entered into" = true ∧
    x.premise "The election is filed before March of the calendar year following the calendar year in which the arrangement was entered into (or such later date as is acceptable to the Minister)" = true ∧
    x.premise "Cessation limb: it ceases to be a TFSA at the earliest of (a) the time at which the last holder of the arrangement dies, (b) the time at which the arrangement ceases to be a qualifying arrangement, and (c) the earliest time at which the arrangement is not administered in accordance with the conditions in subsection (2)" = true ∧
    x.candidate "An arrangement that is a qualifying arrangement when entered into becomes a TFSA, as of the time it was entered into, if its issuer files with the Minister an election in prescribed form and manner, under the Social Insurance Number of the individual who entered into it, before March of the following calendar year (or a later date acceptable to the Minister). It ceases to be a TFSA at the earliest of the last holder’s death, the time it stops being a qualifying arrangement, and the earliest time it is not administered in accordance with the conditions in subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_5, and_assoc]

end rule_ITA_146_2_5

namespace rule_ITA_146_2_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust that is governed by a TFSA" = true ∧
    x.premise "The trust is governed by a TFSA" = true ∧
    x.premise "Exception: at any time in the taxation year the trust carries on one or more businesses or holds one or more properties that are non-qualified investments for the trust" = true ∧
    x.premise "For the exception, (a) income includes dividends described in section 83, (b) the trust’s taxable capital gain or allowable capital loss from the disposition of a property equals its capital gain or capital loss, and (c) the trust’s income is computed without reference to subsection 104(6)" = true ∧
    x.defeats "this Part" = false ∧
    x.defeats "subsection 104(6)" = false ∧
    x.candidate "No tax is payable under this Part by a trust governed by a TFSA on its taxable income for a taxation year. The exception is a year in which the trust carries on a business or holds a non-qualified investment: tax is then payable on the amount that would be its taxable income if it had no incomes or losses from sources other than those businesses and properties, and no capital gains or losses other than from dispositions of those properties. For that computation, income includes dividends described in section 83, the trust’s taxable capital gain or allowable capital loss equals its capital gain or loss, and the trust’s income is computed without reference to subsection 104(6). “Non-qualified investment” is defined in subsection 207.01(1), outside the sections of this fragment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_6, and_assoc]

end rule_ITA_146_2_6

namespace rule_ITA_146_2_6_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_6_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a TFSA governed by a trust that carries on a business" = true ∧
    x.premise "Tax is payable under this Part for a taxation year because of subsection (6) by a trust governed by a TFSA" = true ∧
    x.premise "The trust carries on one or more businesses at any time in the taxation year" = true ∧
    x.performed "Where tax is payable under this Part for a taxation year because of subsection (6) by a TFSA trust that carries on one or more businesses at any time in the year, the holder of the TFSA is jointly and severally, or solidarily, liable with the trust to pay each amount payable under the Act by the trust that is attributable to that business or those businesses." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_6_1_A, and_assoc]

end rule_ITA_146_2_6_1_A

namespace rule_ITA_146_2_6_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_6_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the issuer of a TFSA governed by a trust that carries on a business" = true ∧
    x.premise "Tax is payable under this Part for a taxation year because of subsection (6) by a trust governed by a TFSA that carries on one or more businesses at any time in the taxation year" = true ∧
    x.candidate "In the same situation, the issuer’s liability at any time for amounts payable under the Act in respect of the business or businesses cannot exceed the total of (i) the property of the trust that the issuer holds or controls at that time as its legal representative and (ii) the total of all distributions of property from the trust on or after the date the notice of assessment for the year was sent and before that time. The formula states the ceiling on that liability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_6_1_B, and_assoc]

end rule_ITA_146_2_6_1_B

namespace rule_ITA_146_2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a holder of a TFSA" = true ∧
    x.premise "The amount is credited or added to a deposit that is a TFSA as interest or other income in respect of the TFSA" = true ∧
    x.candidate "An amount credited or added to a deposit that is a TFSA as interest or other income in respect of the TFSA is deemed not to be received by the holder solely because of that crediting or adding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_7, and_assoc]

end rule_ITA_146_2_7

namespace rule_ITA_146_2_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by an arrangement that ceases to be a TFSA" = true ∧
    x.premise "An arrangement that governs a trust ceases, at a particular time, to be a TFSA" = true ∧
    x.candidate "When an arrangement that governs a trust ceases to be a TFSA at a particular time, the trust is deemed to have disposed of each property it holds, immediately before that time, for proceeds equal to fair market value, and to have acquired each such property at that time at a cost equal to that value. Its last taxation year that began before that time is deemed to have ended immediately before it, and a new taxation year is deemed to begin at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_8, and_assoc]

end rule_ITA_146_2_8

namespace rule_ITA_146_2_9_EET

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_EET x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The time at which the trust ceases to exist" = true ∧
    x.premise "The end of the first calendar year that begins after the holder dies" = true ∧
    x.premise "The exemption-end time is the earlier of the two" = true ∧
    x.candidate "In subsection (9), the exemption-end time is the earlier of (i) the time at which the trust ceases to exist and (ii) the end of the first calendar year that begins after the holder dies. The term is defined inline in paragraph (9)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_EET, and_assoc]

end rule_ITA_146_2_9_EET

namespace rule_ITA_146_2_9_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement that governs a trust and ceases to be a TFSA because of the holder’s death" = true ∧
    x.premise "An arrangement that governs a trust ceases to be a TFSA because of the death of the holder of the TFSA" = true ∧
    x.candidate "Where such an arrangement ceases to be a TFSA because the holder dies, the arrangement is deemed, for the purposes of subsections (6) and (8), regulations under subsection (13), the definition trust in subsection 108(1), paragraph 149(1)(u.2) and the definitions qualified investment and non-qualified investment in subsection 207.01(1), to continue to be a TFSA until, and to cease to be one immediately after, the exemption-end time. In this subsection the exemption-end time is the earlier of the time the trust ceases to exist and the end of the first calendar year that begins after the holder dies; the term has its own definition rule, ITA-146.2-9-EET." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_A, and_assoc]

end rule_ITA_146_2_9_A

namespace rule_ITA_146_2_9_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who receives a payment out of a trust after the holder’s death" = true ∧
    x.premise "An arrangement that governs a trust ceases to be a TFSA because of the death of the holder" = true ∧
    x.premise "A payment is made out of or under the trust, in satisfaction of all or part of the taxpayer’s beneficial interest in the trust, in the taxation year, after the holder’s death and at or before the exemption-end time" = true ∧
    x.performed "In computing a taxpayer’s income for a taxation year there is included the total of all amounts, each determined by A − B − C. A is a payment out of or under the trust, in satisfaction of all or part of the taxpayer’s beneficial interest, in the year, after the holder’s death and at or before the exemption-end time. B is the amount designated for the payment as an exempt contribution (defined in subsection 207.01(1)). C is an amount the trust designates, not exceeding the lesser of (i) the amount by which the payment exceeds B and (ii) the amount by which the fair market value of all the trust’s property immediately before the holder’s death exceeds the total of the C amounts for earlier payments. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_B, and_assoc]

end rule_ITA_146_2_9_B

namespace rule_ITA_146_2_9_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by an arrangement that ceased to be a TFSA because of the holder’s death" = true ∧
    x.premise "An arrangement that governs a trust ceases to be a TFSA because of the death of the holder" = true ∧
    x.premise "The trust has a first taxation year that begins after the exemption-end time" = true ∧
    x.performed "In computing the trust’s income for its first taxation year, if any, that begins after the exemption-end time, there is included D − E − F. D is the fair market value of all the trust’s property at the exemption-end time (the text reads “the sum of” that value and the total of all payments out of the trust after the holder’s death and at or before that time). E is the sum of the total of the B amounts in paragraph (b) and the total of all amounts included in a taxpayer’s income under paragraph (b) in respect of the trust. F is the fair market value of all the trust’s property immediately before the holder’s death. The formula result is floored at zero by section 257." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_9_C, and_assoc]

end rule_ITA_146_2_9_C

namespace rule_ITA_146_2_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a TFSA that is an annuity contract that ceases to be a TFSA" = true ∧
    x.premise "An annuity contract ceases, at a particular time, to be a TFSA" = true ∧
    x.candidate "When an annuity contract ceases to be a TFSA at a particular time, the holder is deemed to have disposed of the contract immediately before that time for proceeds equal to its fair market value then. The contract is deemed to be a separate annuity contract issued at that time otherwise than as a TFSA. Each person with an interest (or, for civil law, a right) in the separate contract is deemed to acquire it at that time at a cost equal to its fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_10, and_assoc]

end rule_ITA_146_2_10

namespace rule_ITA_146_2_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a TFSA that is a deposit that ceases to be a TFSA" = true ∧
    x.premise "A deposit ceases, at a particular time, to be a TFSA" = true ∧
    x.candidate "When a deposit ceases to be a TFSA at a particular time, the holder is deemed to have disposed of the deposit immediately before that time for proceeds equal to its fair market value then, and each person with an interest (or, for civil law, a right) in the deposit is deemed to acquire it at that time at a cost equal to its fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_11, and_assoc]

end rule_ITA_146_2_11

namespace rule_ITA_146_2_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement that is a qualifying arrangement when entered into" = true ∧
    x.premise "The arrangement is a qualifying arrangement at the time it is entered into" = true ∧
    x.candidate "An arrangement that is a qualifying arrangement at the time it is entered into is deemed not to be a retirement savings plan, an education savings plan, a retirement income fund or a disability savings plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_12, and_assoc]

end rule_ITA_146_2_12

namespace rule_ITA_146_2_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations requiring issuers of TFSAs to file information returns in respect of TFSAs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_2_13, and_assoc]

end rule_ITA_146_2_13

namespace rule_ITA_146_6_1_AFL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_AFL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) A + B − C, with A, B and C as described in the definition" = true ∧
    x.premise "(b) $8,000 + D − (E − F), with D, E and F as described in the definition" = true ∧
    x.premise "(c) nil, if the taxation year is after the year in which the taxpayer’s maximum participation period has ended or the taxpayer has died" = true ∧
    x.candidate "The annual FHSA limit of a taxpayer for a taxation year is the least of three amounts. (a) A + B − C, where A is the total of contributions made to a FHSA in the year by the taxpayer (other than contributions after the taxpayer’s first qualifying withdrawal), B is nil if the maximum participation period has not begun in a preceding year and otherwise the amount by which the paragraph (a) amount for the preceding year exceeds the annual FHSA limit for that year, and C is the amount by which the total of the designated amounts described in paragraph (b) of the definition designated amount in subsection 207.01(1) for the year exceeds the total of contributions made after the first qualifying withdrawal. (b) $8,000 + D − (E − F), where D is the FHSA carryforward for the year, E is the net RRSP-to-FHSA transfer amount at the end of the year, and F is the total of the amounts determined for each preceding year (nil if the maximum participation period had not started, otherwise the lesser of G − H, being the year’s E less its F, and $8,000 plus the year’s FHSA carryforward). (c) Nil, if the taxation year is after the year in which the maximum participation period has ended or the taxpayer has died. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_AFL, and_assoc]

end rule_ITA_146_6_1_AFL

namespace rule_ITA_146_6_1_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.6, a beneficiary under a FHSA is an individual (including an estate) or a qualified donee that has a right to receive a distribution from the FHSA after the death of the holder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_BEN, and_assoc]

end rule_ITA_146_6_1_BEN

namespace rule_ITA_146_6_1_FHSA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_FHSA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.6, a first home savings account or FHSA is a qualifying arrangement registered with the Minister that has not ceased to be a FHSA under subsection 146.6(16)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_FHSA, and_assoc]

end rule_ITA_146_6_1_FHSA

namespace rule_ITA_146_6_1_FHSACF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_FHSACF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) $8,000" = true ∧
    x.premise "(b) A − B, with A and B as described in the definition" = true ∧
    x.premise "(c) nil, if the taxpayer had not started their maximum participation period prior to the taxation year" = true ∧
    x.candidate "The FHSA carryforward of a taxpayer for a taxation year is the least of (a) $8,000, (b) A − B, where A is the amount determined in paragraph (b) of the definition annual FHSA limit for the preceding year and B is the amount determined in paragraph (a) of that definition for the preceding year plus the total of contributions made to a FHSA in the preceding year by the taxpayer after the first qualifying withdrawal, and (c) nil, if the taxpayer had not started the maximum participation period before the year. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_FHSACF, and_assoc]

end rule_ITA_146_6_1_FHSACF

namespace rule_ITA_146_6_1_HOLDER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_HOLDER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Until the death of the individual who entered into the arrangement, the individual is the holder" = true ∧
    x.premise "After the death, the survivor is the holder if designated under the arrangement to become a successor of the holder and a qualifying individual" = true ∧
    x.candidate "In section 146.6, the holder of an arrangement is the individual who entered into it, until that individual dies. After the death, the holder is the individual’s survivor, if the survivor is designated under the arrangement to become a successor of the holder and is a qualifying individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_HOLDER, and_assoc]

end rule_ITA_146_6_1_HOLDER

namespace rule_ITA_146_6_1_ISSUER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_ISSUER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.6, the issuer of an arrangement is the person described as the issuer in the definition qualifying arrangement (a cross-reference; see ITA-146.6-1-QA)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_ISSUER, and_assoc]

end rule_ITA_146_6_1_ISSUER

namespace rule_ITA_146_6_1_MPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_MPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "It begins when an individual first enters into a qualifying arrangement" = true ∧
    x.premise "It ends at the end of the year following the year in which the earliest of the following occurs: the 14th anniversary of the date the individual first enters into a qualifying arrangement, the individual attains 70 years of age, or the individual first makes a qualifying withdrawal from a FHSA" = true ∧
    x.candidate "The maximum participation period of an individual begins when the individual first enters into a qualifying arrangement. It ends at the end of the year following the year in which the earliest of these events occurs: the 14th anniversary of the date the individual first enters into a qualifying arrangement, the individual attaining 70 years of age, and the individual first making a qualifying withdrawal from a FHSA." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_MPP, and_assoc]

end rule_ITA_146_6_1_MPP

namespace rule_ITA_146_6_1_NRFTA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_NRFTA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The net RRSP-to-FHSA transfer amount of a holder at a particular time is the amount by which the total of all amounts transferred under paragraph 146(16)(a.2), at or before that time, to a FHSA of the holder exceeds the total of all amounts designated by the holder under paragraph (a) of the definition designated amount in subsection 207.01(1) at or before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_NRFTA, and_assoc]

end rule_ITA_146_6_1_NRFTA

namespace rule_ITA_146_6_1_NQINV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_NQINV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.6, non-qualified investment has the same meaning as in subsection 207.01(1), a cross-reference to a definition outside this fragment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_NQINV, and_assoc]

end rule_ITA_146_6_1_NQINV

namespace rule_ITA_146_6_1_QINV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QINV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.6, qualified investment has the same meaning as in subsection 207.01(1), a cross-reference to a definition outside this fragment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QINV, and_assoc]

end rule_ITA_146_6_1_QINV

namespace rule_ITA_146_6_1_QA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The arrangement is entered into after March 2023 between a person (the issuer) and a qualifying individual" = true ∧
    x.premise "It is an arrangement in trust with a corporation licensed or otherwise authorized to carry on in Canada the business of offering to the public its services as trustee, an annuity contract with a licensed annuities provider, or a deposit with a person who is, or is eligible to become, a member of the Canadian Payments Association or a credit union that is a shareholder or member of a central" = true ∧
    x.premise "It provides for contributions to be made to the issuer in consideration of, or to be used, invested or otherwise applied for the purpose of, the issuer making distributions to the holder" = true ∧
    x.premise "The issuer and the qualifying individual agree, at the time it is entered into, that the issuer will file with the Minister an election to register it as a FHSA, in the prescribed form and manner under the Social Insurance Number of the qualifying individual" = true ∧
    x.premise "At all times from the time it is entered into to the particular time, it complies with the conditions in subsection (2)" = true ∧
    x.candidate "At a particular time, a qualifying arrangement is an arrangement that meets five tests. It is entered into after March 2023 between a person (the issuer) and a qualifying individual. It is an arrangement in trust with a licensed trust company, an annuity contract with a licensed annuities provider, or a deposit with a Canadian Payments Association member or a credit union that belongs to a central. It provides for contributions to the issuer to be used for distributions to the holder. The issuer and the qualifying individual agree when it is entered into that the issuer will file an election to register it as a FHSA, in the prescribed form and manner, under the individual’s Social Insurance Number. Throughout the period from entry to the particular time, it complies with the conditions in subsection (2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QA, and_assoc]

end rule_ITA_146_6_1_QA

namespace rule_ITA_146_6_1_QH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) A housing unit located in Canada" = true ∧
    x.premise "(b) A share of the capital stock of a cooperative housing corporation, the holder of which is entitled to possession of a housing unit located in Canada" = true ∧
    x.premise "Where the context so requires, a reference to such a share means the housing unit to which the share relates" = true ∧
    x.candidate "A qualifying home is a housing unit located in Canada, or a share of the capital stock of a cooperative housing corporation, the holder of which is entitled to possession of a housing unit located in Canada. Where the context so requires, a reference to such a share means the housing unit to which the share relates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QH, and_assoc]

end rule_ITA_146_6_1_QH

namespace rule_ITA_146_6_1_QIND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QIND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) The individual is a resident of Canada" = true ∧
    x.premise "(b) The individual is at least 18 years of age" = true ∧
    x.premise "(c) The individual did not, at any prior time in the calendar year or in the preceding four calendar years, inhabit as a principal place of residence a qualifying home (or what would be a qualifying home if it were located in Canada) that was owned, whether jointly with another person or otherwise, by the individual or by a person who is the spouse or common-law partner of the individual at the particular time" = true ∧
    x.candidate "At a particular time, a qualifying individual is an individual who is a resident of Canada, is at least 18 years of age, and did not, at any prior time in the calendar year or in the preceding four calendar years, inhabit as a principal place of residence a qualifying home (or what would be one if it were in Canada) owned, jointly or otherwise, by the individual or by a person who is the individual’s spouse or common-law partner at the particular time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QIND, and_assoc]

end rule_ITA_146_6_1_QIND

namespace rule_ITA_146_6_1_QW

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QW x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) The amount is received as a result of the individual’s written request in prescribed form that sets out the location of a qualifying home the individual has begun, or intends not later than one year after its acquisition to begin, using as a principal place of residence" = true ∧
    x.premise "(b)(i) The individual is a resident of Canada throughout the period that begins at the particular time and ends at the earlier of the time of the individual’s death and the time the individual acquires the qualifying home" = true ∧
    x.premise "(b)(ii) The individual does not have an owner-occupied home within the meaning of paragraph 146.01(2)(a.1) in the period that begins at the beginning of the fourth preceding calendar year that ended before the particular time and ends on the 31st day before the particular time" = true ∧
    x.premise "(c) The individual entered into an agreement in writing before the particular time for the acquisition or construction of the qualifying home before October 1 of the calendar year following the year in which the amount was received" = true ∧
    x.premise "(d) The individual did not acquire the qualifying home more than 30 days before the particular time" = true ∧
    x.candidate "A qualifying withdrawal of an individual is an amount received at a particular time as a benefit out of or under a FHSA that meets four tests. It is received on the individual’s written request, in prescribed form, setting out the location of a qualifying home the individual has begun, or intends within one year after acquiring it, to use as a principal place of residence. The individual is a resident of Canada from the particular time to the earlier of death and acquiring the qualifying home, and has no owner-occupied home (within paragraph 146.01(2)(a.1)) in the period from the start of the fourth preceding calendar year that ended before the particular time to the 31st day before it. The individual entered into a written agreement before the particular time to acquire or build the qualifying home before October 1 of the calendar year following the year of receipt. The individual did not acquire the qualifying home more than 30 days before the particular time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_QW, and_assoc]

end rule_ITA_146_6_1_QW

namespace rule_ITA_146_6_1_SURV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_SURV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 146.6, the survivor of a holder is another individual who is, immediately before the holder’s death, a spouse or common-law partner of the holder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_1_SURV, and_assoc]

end rule_ITA_146_6_1_SURV

namespace rule_ITA_146_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying arrangement" = true ∧
    x.premise "(a) The arrangement requires that it be maintained for the exclusive benefit of the holder (determined without regard to any right of a person to receive a payment out of or under the arrangement only on or after the death of the holder)" = true ∧
    x.premise "(b) The arrangement prohibits, while there is a holder, anyone who is neither the holder nor the issuer from having rights relating to the amount and timing of distributions and the investing of funds" = true ∧
    x.premise "(c) The arrangement prohibits anyone other than the holder from making contributions" = true ∧
    x.premise "(d) The arrangement permits distributions to be made to reduce the amount of tax otherwise payable by the holder under section 207.021" = true ∧
    x.premise "(e) The arrangement provides that, at the direction of the holder, the issuer shall transfer all or any part of the property held in connection with it (or an amount equal to its value) to another FHSA of the holder or to an RRSP or a RRIF under which the holder is the annuitant" = true ∧
    x.premise "(f) If the arrangement is an arrangement in trust, it prohibits the trust from borrowing money or other property for the purposes of the arrangement" = true ∧
    x.premise "(g) The arrangement provides that it ceases to be a FHSA after the end of the holder’s maximum participation period" = true ∧
    x.premise "(h) If the arrangement involves an issuer described in subparagraph (b)(iii) of the definition qualifying arrangement, it includes provisions stipulating that the issuer has no right of offset with respect to the property held under the arrangement in connection with any debt or obligation owing to the issuer" = true ∧
    x.premise "(i) The arrangement meets prescribed conditions" = true ∧
    x.candidate "The conditions that paragraph (e) of the definition qualifying arrangement requires an arrangement to meet are nine. They are carried as conditions on this rule, one per paragraph (a) to (i). Paragraph (i) refers to prescribed conditions, which are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_2, and_assoc]

end rule_ITA_146_6_2

namespace rule_ITA_146_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust that is governed by a FHSA" = true ∧
    x.premise "The trust is governed by a FHSA" = true ∧
    x.premise "Exception: at any time in the taxation year the trust carries on one or more businesses or holds one or more properties that are non-qualified investments for the trust" = true ∧
    x.premise "For the exception, (a) income includes dividends described in section 83, (b) the trust’s taxable capital gain or allowable capital loss from the disposition of a property equals its capital gain or capital loss, and (c) the trust’s income is computed without reference to subsection 104(6)" = true ∧
    x.defeats "this Part" = false ∧
    x.defeats "subsection 104(6)" = false ∧
    x.candidate "No tax is payable under this Part by a trust governed by a FHSA on its taxable income for a taxation year. The exception is a year in which the trust carries on a business or holds a non-qualified investment: tax is then payable on the amount that would be its taxable income if it had no incomes or losses from sources other than those businesses and properties, and no capital gains or losses other than from dispositions of those properties. For that computation, income includes dividends described in section 83, the trust’s taxable capital gain or allowable capital loss equals its capital gain or loss, and the trust’s income is computed without reference to subsection 104(6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_3, and_assoc]

end rule_ITA_146_6_3

namespace rule_ITA_146_6_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a FHSA or any other person" = true ∧
    x.premise "The amount is credited or added to a deposit that is a FHSA as interest or other income in respect of the FHSA" = true ∧
    x.candidate "An amount credited or added to a deposit that is a FHSA as interest or other income in respect of the FHSA is deemed not to be received by the holder of the FHSA or any other person solely because of that crediting or adding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_3_1, and_assoc]

end rule_ITA_146_6_3_1

namespace rule_ITA_146_6_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a FHSA governed by a trust that carries on a business" = true ∧
    x.premise "Tax is payable under this Part for a taxation year by application of subsection (3) by a trust governed by a FHSA" = true ∧
    x.premise "The trust carries on one or more businesses at any time in the taxation year" = true ∧
    x.performed "Where tax is payable under this Part for a taxation year by application of subsection (3) by a FHSA trust that carries on one or more businesses at any time in the year, the holder of the FHSA is jointly and severally, or solidarily, liable with the trust to pay each amount payable under the Act by the trust that is attributable to that business or those businesses." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_4_A, and_assoc]

end rule_ITA_146_6_4_A

namespace rule_ITA_146_6_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the issuer of a FHSA governed by a trust that carries on a business" = true ∧
    x.premise "Tax is payable under this Part for a taxation year by application of subsection (3) by a trust governed by a FHSA that carries on one or more businesses at any time in the taxation year" = true ∧
    x.candidate "In the same situation, the issuer’s liability at any time for amounts payable under the Act in respect of the business or businesses may not exceed the total of (i) the property of the trust that the issuer holds or controls at that time as its legal representative and (ii) the total of all distributions of property from the trust on or after the date the notice of assessment for the year was sent and before that time. The formula states the ceiling on that liability." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_4_B, and_assoc]

end rule_ITA_146_6_4_B

namespace rule_ITA_146_6_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "The amount deducted does not exceed the lesser of (a) A − B and (b) the amount by which $40,000 exceeds the total of B and the net RRSP-to-FHSA transfer amount at the end of the year" = true ∧
    x.invoked "In computing a taxpayer’s income for a taxation year there may be deducted an amount not exceeding the lesser of (a) A − B, where A is the total of the taxpayer’s annual FHSA limits for the year and each preceding taxation year and B is the total of the amounts deducted under this subsection for preceding years, and (b) the amount by which $40,000 exceeds the total of B and the taxpayer’s net RRSP-to-FHSA transfer amount at the end of the year. The formula states the ceiling on the deduction. The formula in paragraph (a) is floored at zero by section 257." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_5, and_assoc]

end rule_ITA_146_6_5

namespace rule_ITA_146_6_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who is the holder of a FHSA" = true ∧
    x.premise "The amount is received by the taxpayer in the year out of or under a FHSA of which the taxpayer is the holder" = true ∧
    x.premise "The amount is not a qualifying withdrawal" = true ∧
    x.premise "The amount is not a designated amount as defined in subsection 207.01(1)" = true ∧
    x.premise "The amount is not otherwise included in computing the income of the taxpayer" = true ∧
    x.performed "In computing a taxpayer’s income for a taxation year there is included the total of all amounts received by the taxpayer in the year out of or under a FHSA of which the taxpayer is the holder, other than an amount that is a qualifying withdrawal, a designated amount as defined in subsection 207.01(1), or otherwise included in computing the taxpayer’s income. The computation is carried in prose." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_6, and_assoc]

end rule_ITA_146_6_6

namespace rule_ITA_146_6_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an amount transferred from a FHSA" = true ∧
    x.premise "(a) The amount is transferred on behalf of an individual who is (i) the holder of the transferor FHSA, (ii) a spouse or common-law partner or former spouse or common-law partner of the holder who is entitled to the amount under a decree, order or judgment of a competent tribunal, or under a written agreement, relating to a division of property between them in settlement of rights arising out of, or on a breakdown of, their marriage or common-law partnership, or (iii) entitled to the amount as a consequence of the death of the holder and was a spouse or common-law partner of the holder immediately before the death" = true ∧
    x.premise "(b) The amount is transferred directly to another FHSA of the individual, or an RRSP or a RRIF under which the individual is the annuitant" = true ∧
    x.premise "(c) If the transfer is not made to another FHSA of the holder of the transferor FHSA, the amount does not exceed A − B, where A is the total fair market value, immediately before the particular time, of all property held by a FHSA under which the last holder of the transferor FHSA is the last holder, and B is the excess FHSA amount of that last holder immediately before the particular time" = true ∧
    x.defeats "146.6(8)" = false ∧
    x.candidate "Subsection (8) applies to an amount transferred at a particular time from a FHSA (the transferor FHSA) if three conditions are met. (a) The amount is transferred on behalf of an individual who is the holder, a spouse or common-law partner or former one entitled under a decree, order, judgment or written agreement on a breakdown of the marriage or partnership, or a person entitled as a consequence of the holder’s death who was then a spouse or common-law partner. (b) The amount is transferred directly to another FHSA of the individual, or an RRSP or RRIF under which the individual is the annuitant. (c) If the transfer is not to another FHSA of the holder of the transferor FHSA, the amount does not exceed A − B, where A is the total fair market value, immediately before the particular time, of all property held by a FHSA of which the last holder of the transferor FHSA is the last holder, and B is the excess FHSA amount (defined in subsection 207.01(1)) of that last holder immediately before the particular time. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_7, and_assoc]

end rule_ITA_146_6_7

namespace rule_ITA_146_6_8_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_8_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who receives an amount transferred from a FHSA under subsection (7)" = true ∧
    x.premise "Subsection (8) applies to an amount transferred from a FHSA (see subsection (7))" = true ∧
    x.candidate "If subsection (8) applies to an amount transferred from a FHSA, the amount is not, by reason only of the transfer, included in computing the income of any taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_8_A, and_assoc]

end rule_ITA_146_6_8_A

namespace rule_ITA_146_6_8_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_8_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who receives an amount transferred from a FHSA under subsection (7)" = true ∧
    x.premise "Subsection (8) applies to an amount transferred from a FHSA (see subsection (7))" = true ∧
    x.performed "If subsection (8) applies to an amount transferred from a FHSA, no deduction may be made under this Part in respect of the amount in computing the income of any taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_8_B, and_assoc]

end rule_ITA_146_6_8_B

namespace rule_ITA_146_6_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a FHSA and the holder or annuitant of the transferee plan" = true ∧
    x.premise "An amount is transferred from a FHSA to a plan or fund (the transferee plan) that is a FHSA, RRSP or RRIF" = true ∧
    x.premise "Subsection (8) does not apply to the amount transferred" = true ∧
    x.premise "For paragraph (c) only: the transferee plan is a RRIF, and the deemed RRSP premium applies for the purposes of subsection 146(5) and Part X.1" = true ∧
    x.candidate "If an amount is transferred from a FHSA to a plan or fund that is a FHSA, RRSP or RRIF (the transferee plan) and subsection (8) does not apply, the amount is deemed received from the FHSA by its holder, and the holder or annuitant of the transferee plan is deemed to have paid the amount as a contribution or premium to it. Where the transferee plan is a RRIF, for the purposes of subsection 146(5) and Part X.1 the annuitant is deemed to have paid the amount at the time of the transfer as a premium under a RRSP of which the annuitant is the annuitant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_9, and_assoc]

end rule_ITA_146_6_9

namespace rule_ITA_146_6_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an amount transferred from a FHSA to another FHSA, a RRSP or a RRIF, only partly in accordance with subsection (7)" = true ∧
    x.premise "An amount is transferred from a FHSA to another FHSA, or to a RRSP or RRIF" = true ∧
    x.premise "A portion but not all of the amount is transferred in accordance with subsection (7)" = true ∧
    x.defeats "146.6(8)" = false ∧
    x.defeats "146.6(9)" = false ∧
    x.candidate "Where a portion but not all of such an amount is transferred in accordance with subsection (7), subsection (8) applies to that portion and subsection (9) applies to the remainder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_10, and_assoc]

end rule_ITA_146_6_10

namespace rule_ITA_146_6_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of a FHSA at the time a trust governed by the FHSA uses property as security for a loan" = true ∧
    x.premise "At any time in a taxation year a trust governed by a FHSA uses or permits to be used any property of the trust as security for a loan" = true ∧
    x.performed "If at any time in a taxation year a trust governed by a FHSA uses, or permits to be used, any of its property as security for a loan, the fair market value of the property at the time it commenced to be so used is included in computing the income for the year of the holder of the FHSA at that time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_11, and_assoc]

end rule_ITA_146_6_11

namespace rule_ITA_146_6_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the holder of the relevant FHSA" = true ∧
    x.premise "In the taxation year a property described in subsection (11) ceases to be used as security for a loan" = true ∧
    x.invoked "If in a taxation year a property described in subsection (11) ceases to be used as security for a loan, there may be deducted, in computing the holder’s income for the year, A − B. A is the amount included under subsection (11) in computing the holder’s income because the property was used as security. B is the net loss (exclusive of interest payments by the trust) the trust sustained in consequence of using the property, or permitting it to be used, as security and not as a result of a change in its fair market value. Bilingual divergence (R. v. Daoust escalation): EN triggers when property ceases to be used as security for a loan and grants the deduction to the FHSA holder, whereas official FR I-3.3.xml triggers when the loan ceases to exist (\"un prêt pour lequel une fiducie régie par un CELIAPP a utilisé ou a permis que soient utilisés des biens de la fiducie comme garantie cesse d’exister\") and grants the deduction to \"le rentier en vertu du régime\" (annuitant). The formula result is floored at zero by section 257." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_12, and_assoc]

end rule_ITA_146_6_12

namespace rule_ITA_146_6_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a survivor designated as successor holder of a FHSA" = true ∧
    x.premise "The holder of a FHSA dies and the holder’s survivor is designated as the successor holder of the FHSA" = true ∧
    x.premise "Not (a): the survivor is a qualifying individual at that time and (i) no contributions or transfers are made to the FHSA by the survivor after that time, (ii) no qualifying withdrawals are made from the FHSA after that time, and (iii) the balance of the FHSA is transferred to a RRSP or RRIF of the survivor or distributed to the survivor in accordance with subsection (14), by the end of the year following the year of death" = true ∧
    x.premise "Not (b): the survivor is not a qualifying individual at that time, and the balance of the FHSA is to be transferred to a FHSA, RRSP or RRIF of the survivor, or distributed to the survivor in accordance with subsection (14), by the end of the year following the year of death" = true ∧
    x.defeats "the deeming of a new qualifying arrangement in this provision" = false ∧
    x.candidate "If the holder of a FHSA dies and the holder’s survivor is designated as the successor holder, the survivor is, immediately after the time of death, deemed to have entered into a new qualifying arrangement in respect of the FHSA. The deeming does not apply where (a) the survivor is a qualifying individual at that time, no contributions or transfers are made to the FHSA by the survivor after that time, no qualifying withdrawals are made after that time, and the balance is transferred to a RRSP or RRIF of the survivor or distributed to the survivor in accordance with subsection (14) by the end of the year following the year of death; or (b) the survivor is not a qualifying individual at that time, in which case the balance is to be transferred to a FHSA, RRSP or RRIF of the survivor, or distributed to the survivor in accordance with subsection (14), by the end of the year following the year of death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_13, and_assoc]

end rule_ITA_146_6_13

namespace rule_ITA_146_6_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary of a FHSA" = true ∧
    x.premise "As a consequence of the death of the holder of a FHSA, an amount is distributed in a taxation year from the FHSA to, or on behalf of, a beneficiary" = true ∧
    x.performed "If, as a consequence of the death of the holder of a FHSA, an amount is distributed in a taxation year from the FHSA to, or on behalf of, a beneficiary, the amount is included in computing the beneficiary’s income for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_14, and_assoc]

end rule_ITA_146_6_14

namespace rule_ITA_146_6_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a survivor of a deceased FHSA holder and the holder’s legal representative" = true ∧
    x.premise "An amount is received at any time from the FHSA of a deceased holder by the holder’s legal representative" = true ∧
    x.premise "A survivor of the holder is entitled to all or a portion of the amount (the survivor’s amount) under a decree, order or judgment of a competent tribunal or a written agreement (the entitlement relating to the survivor’s rights or interests in respect of property as a result of marriage or common-law partnership), or as a person beneficially interested under the deceased’s estate" = true ∧
    x.premise "(a) and (b): the payment does not exceed the survivor’s amount and is designated jointly by the legal representative and the survivor in prescribed form filed with the Minister" = true ∧
    x.candidate "If the legal representative of a deceased holder receives an amount from the FHSA and a survivor is entitled to all or part of it (the survivor’s amount) under a decree, order, judgment or written agreement tied to marriage or common-law partnership, or as a person beneficially interested under the estate, three rules apply. (a) A payment from the estate to a FHSA, RRSP or RRIF of the survivor is deemed to be a transfer from the FHSA, to the extent it does not exceed the survivor’s amount and is jointly designated in prescribed form filed with the Minister. (b) A payment from the estate to the survivor is deemed, for the purposes of subsection (14), to have been received as a beneficiary, to the same extent and on the same designation. (c) For the purposes of subsection (14), the amount distributed to the legal representative is deemed reduced by the amounts designated under (a) and (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_15, and_assoc]

end rule_ITA_146_6_15

namespace rule_ITA_146_6_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement filed with the Minister as a FHSA" = true ∧
    x.premise "The arrangement was filed with the Minister as a FHSA" = true ∧
    x.premise "(a) The earliest of: the end of the maximum participation period of the last holder; the end of the year following the year of the death of the last holder; the time the arrangement ceases to be a qualifying arrangement; the time it is not administered in accordance with the conditions in subsection (2)" = true ∧
    x.premise "(b) Alternatively, a later time specified by the Minister in writing" = true ∧
    x.defeats "146.6(16)(b)" = false ∧
    x.candidate "An arrangement filed with the Minister as a FHSA ceases to be a FHSA at (a) subject to paragraph (b), the earliest of the end of the last holder’s maximum participation period, the end of the year following the year of the last holder’s death, the time it ceases to be a qualifying arrangement, and the time it is not administered in accordance with the conditions in subsection (2); or (b) a later time specified by the Minister in writing." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_16, and_assoc]

end rule_ITA_146_6_16

namespace rule_ITA_146_6_17_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement that ceases at a particular time to be a FHSA" = true ∧
    x.premise "An arrangement ceases at a particular time to be a FHSA" = true ∧
    x.defeats "146.6(3)" = false ∧
    x.defeats "146.6(3.1)" = false ∧
    x.candidate "If an arrangement ceases at a particular time to be a FHSA, subsections (3) and (3.1) do not apply in respect of that arrangement after the particular time. Carried as an applicationGate on subsections (3) and (3.1): it fixes when they stop applying, and takes no class out of a charge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_A, and_assoc]

end rule_ITA_146_6_17_A

namespace rule_ITA_146_6_17_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer who was the last holder under an arrangement that ceases to be a FHSA" = true ∧
    x.premise "An arrangement ceases at a particular time to be a FHSA" = true ∧
    x.premise "The taxpayer who was the last holder under the arrangement is not deceased at the particular time" = true ∧
    x.candidate "If an arrangement ceases at a particular time to be a FHSA and the last holder is not deceased at that time, an amount equal to the fair market value of all the property of the arrangement, determined at that time, is deemed for the purposes of subsection 146.6(6) to be received at that time by the taxpayer out of or under the FHSA." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_B, and_assoc]

end rule_ITA_146_6_17_B

namespace rule_ITA_146_6_17_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary of a FHSA whose last holder is deceased when it ceases" = true ∧
    x.premise "An arrangement ceases at a particular time to be a FHSA" = true ∧
    x.premise "The last holder is deceased at the particular time" = true ∧
    x.candidate "If an arrangement ceases at a particular time to be a FHSA and the last holder is deceased at that time, the proportion of the fair market value of all the property of the arrangement that a beneficiary is entitled to, determined at that time, is deemed for the purposes of subsection 146.6(14) to be distributed at that time from the FHSA to the beneficiary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_C, and_assoc]

end rule_ITA_146_6_17_C

namespace rule_ITA_146_6_17_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by an arrangement that ceases to be a FHSA" = true ∧
    x.premise "An arrangement ceases at a particular time to be a FHSA" = true ∧
    x.premise "The arrangement governs a trust" = true ∧
    x.candidate "If an arrangement that ceases to be a FHSA at a particular time governs a trust, the trust is deemed to have disposed of each property it holds, immediately before that time, for proceeds equal to fair market value, and to have acquired each such property at that time at a cost equal to that value. Its last taxation year that began before that time is deemed to have ended immediately before it, and a taxation year is deemed to begin at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_D, and_assoc]

end rule_ITA_146_6_17_D

namespace rule_ITA_146_6_17_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an arrangement that ceases to be a FHSA and is a deposit or contract" = true ∧
    x.premise "An arrangement ceases at a particular time to be a FHSA" = true ∧
    x.premise "The arrangement is a deposit or contract" = true ∧
    x.candidate "If an arrangement that ceases to be a FHSA at a particular time is a deposit or contract, it is deemed to have been disposed of immediately before that time for proceeds equal to its fair market value then. If it is an annuity contract, it is deemed to be a separate annuity contract issued at that time otherwise than as a FHSA. Each person with an interest (or, for civil law, a right) in the separate annuity contract or deposit is deemed to acquire it at that time at a cost equal to its fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_17_E, and_assoc]

end rule_ITA_146_6_17_E

namespace rule_ITA_146_6_18

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_18 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Governor in Council" = true ∧
    x.invoked "The Governor in Council may make regulations requiring issuers of FHSAs to file information returns in respect of FHSAs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_146_6_18, and_assoc]

end rule_ITA_146_6_18

namespace rule_ITA_198_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "The trust acquires a non-qualified investment, or uses or permits to be used any property of the trust as security for a loan" = true ∧
    x.performed "A trust governed by a deferred profit sharing plan or revoked plan that acquires a non-qualified investment, or uses or permits to be used any property of the trust as security for a loan, must pay a tax equal to the fair market value of the non-qualified investment at the time it was acquired, or of the property used as security at the time it commenced to be so used." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_1, and_assoc]

end rule_ITA_198_1

namespace rule_ITA_198_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee of a trust liable to pay tax under subsection 198(1)" = true ∧
    x.premise "The trust is liable to pay tax under subsection 198(1)" = true ∧
    x.premise "Within 10 days of the day on which the non-qualified investment is acquired or the property is used as security for a loan, as the case may be" = true ∧
    x.performed "A trustee of a trust liable to pay tax under subsection 198(1) must remit the amount of the tax to the Receiver General within 10 days of the day on which the non-qualified investment is acquired or the property is used as security for a loan." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_2, and_assoc]

end rule_ITA_198_2

namespace rule_ITA_198_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee of a trust liable to pay tax under subsection 198(1)" = true ∧
    x.premise "The trustee does not remit the amount of the tax to the Receiver General within the time specified in subsection 198(2)" = true ∧
    x.performed "A trustee who does not remit the tax within the time specified in subsection 198(2) is personally liable to pay the full amount of the tax on behalf of the trust, and may recover from the trust any amount the trustee paid as tax under this section." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_3, and_assoc]

end rule_ITA_198_3

namespace rule_ITA_198_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust that disposes of a property that was a non-qualified investment when acquired" = true ∧
    x.premise "The trust disposes of a property that, when acquired, was a non-qualified investment" = true ∧
    x.premise "The trust applies in accordance with section 202" = true ∧
    x.invoked "A trust that disposes of a property that, when acquired, was a non-qualified investment is entitled, on application in accordance with section 202, to a refund equal to the lesser of the tax imposed under section 198 on the acquisition and the proceeds of disposition of the property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_4, and_assoc]

end rule_ITA_198_4

namespace rule_ITA_198_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust that used or permitted trust property to be used as security for a loan that has ceased to be extant" = true ∧
    x.premise "A loan for which the trust used or permitted to be used trust property as security ceases to be extant" = true ∧
    x.premise "The trust applies in accordance with section 202" = true ∧
    x.invoked "A trust whose loan, for which it used or permitted trust property to be used as security, ceases to be extant is entitled, on application in accordance with section 202, to a refund equal to the amount remaining, if any, when the net loss sustained by the trust (exclusive of interest payments, and not as a result of a change in the fair market value of the property) is deducted from the tax imposed under section 198 for the security use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_5, and_assoc]

end rule_ITA_198_5

namespace rule_ITA_198_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of section 198" = true ∧
    x.premise "Exception applies where the trust makes a payment under or to acquire an interest in a life insurance policy other than one under which (c) the trust is or is about to become the only person entitled to any rights or benefits (other than the insurer's), (d) the cash surrender value of the policy (exclusive of accumulated dividends) is or will be, at or before the end of the year in which the insured person attains 71 years of age, if all premiums under the policy are paid, not less than the maximum total amount (exclusive of accumulated dividends) payable by the insurer under the policy, and (e) the total of the premiums payable in any year under the policy is not greater than the total of the amounts that, if the annual premiums had been payable in monthly instalments, would have been payable as such instalments in the 12 months commencing with the date the policy was issued" = true ∧
    x.defeats "paragraphs 198(6)(a) and 198(6)(b)" = false ∧
    x.candidate "For the purposes of section 198, acquiring an interest in, or paying an amount under, a life insurance policy is deemed not to be the acquisition of a non-qualified investment, and disposing of an interest in a life insurance policy is deemed not to be the disposition of one. The exception: where a trust governed by a deferred profit sharing plan or revoked plan makes a payment under or to acquire an interest in a life insurance policy that does not meet all three of the requirements in paragraphs (c), (d) and (e) (so a failure of any one triggers it), the payment is deemed to be the acquisition of a non-qualified investment at a cost equal to the payment. The exception edge targets paragraphs (a) and (b), which are not separate rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_6, and_assoc]

end rule_ITA_198_6

namespace rule_ITA_198_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The policy gives the policyholder an option to receive annuity payments and otherwise complies with paragraph 198(6)(d)" = true ∧
    x.premise "Where the option has not been exercised (the deemed compliance in paragraph (a))" = true ∧
    x.premise "Where at a particular time the option is exercised (the deemed disposition and annuity acquisition in paragraph (b))" = true ∧
    x.candidate "A life insurance policy giving the policyholder an option to receive annuity payments, and that otherwise complies with paragraph 198(6)(d), is deemed to comply with that paragraph while the option is unexercised. When the option is exercised, the policy is deemed to have been disposed of at that time for the cash surrender value immediately before that time, and an annuity contract is deemed to have been acquired at that time at a cost equal to that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_6_1, and_assoc]

end rule_ITA_198_6_1

namespace rule_ITA_198_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The total of all payments made in a year by the trust under or to acquire interests in life insurance policies in respect of which the trust is the only person entitled to any rights or benefits (other than the insurer's) does not exceed 25% of the total of all amounts paid by employers to the trust in the year under the plan for the benefit of beneficiaries" = true ∧
    x.candidate "Notwithstanding subsection 198(6), where the total of a year's payments by a trust governed by a deferred profit sharing plan or revoked plan under or to acquire interests in life insurance policies under which the trust is the only person entitled to any rights or benefits (other than the insurer's) does not exceed 25% of the total amounts paid by employers to the trust in the year under the plan for the beneficiaries, those payments are deemed, for the purposes of section 198, not to be the acquisition of non-qualified investments." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_7, and_assoc]

end rule_ITA_198_7

namespace rule_ITA_198_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_198_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The trust surrenders, cancels, assigns or otherwise disposes of its interest in a life insurance policy" = true ∧
    x.candidate "Where a trust surrenders, cancels, assigns or otherwise disposes of its interest in a life insurance policy, it is deemed, for the purposes of subsection 198(4), to have disposed of each non-qualified investment that payments under the policy were deemed by subsection 198(6) to acquire, and the proceeds of the disposition are deemed to be the amount, if any, by which the amount the trust received exceeds the total of each amount paid by the trust under or to acquire an interest in the policy, the payment of which is deemed by section 198 not to be the acquisition of a non-qualified investment, and the cash surrender value on December 21, 1966 of the trust's interest in the policy on that date. The formula states the proceeds in paragraph (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_198_8, and_assoc]

end rule_ITA_198_8

namespace rule_ITA_199_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "For 1967" = true ∧
    x.performed "The trust must pay a tax for 1967 equal to the amount, if any, by which 20% of its initial base exceeds the proceeds of disposition of its initial non-qualified investments disposed of after December 21, 1966 and before 1968." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_A, and_assoc]

end rule_ITA_199_1_A

namespace rule_ITA_199_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "For 1968" = true ∧
    x.performed "The trust must pay a tax for 1968 equal to the amount, if any, by which 40% of its initial base exceeds the total of the proceeds of disposition of its initial non-qualified investments disposed of after December 21, 1966 and before 1969, and the tax payable for 1967 under paragraph 199(1)(a)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_B, and_assoc]

end rule_ITA_199_1_B

namespace rule_ITA_199_1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "For 1969" = true ∧
    x.performed "The trust must pay a tax for 1969 equal to the amount, if any, by which 60% of its initial base exceeds the total of the proceeds of disposition of its initial non-qualified investments disposed of after December 21, 1966 and before 1970, and the tax payable under paragraphs 199(1)(a) and 199(1)(b)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_C, and_assoc]

end rule_ITA_199_1_C

namespace rule_ITA_199_1_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "For 1970" = true ∧
    x.performed "The trust must pay a tax for 1970 equal to the amount, if any, by which 100% of its initial base exceeds the total of the proceeds of disposition of its initial non-qualified investments disposed of after December 21, 1966 and before 1971, and the tax payable under paragraphs 199(1)(a), 199(1)(b) and 199(1)(c)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_199_1_D, and_assoc]

end rule_ITA_199_1_D

namespace rule_ITA_199_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_199_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "At the end of a year, the total described in paragraph 199(2)(a) exceeds the total described in paragraph 199(2)(b)" = true ∧
    x.premise "The trust applies in accordance with section 202" = true ∧
    x.invoked "Where at the end of a year the total of all taxes the trust paid under subsection 199(1) exceeds the total of all refunds made to it under subsection 199(2) and the amount, if any, by which its initial base exceeds the proceeds of disposition of its initial non-qualified investments disposed of after December 21, 1966 and before the end of the year, the trust is entitled, on application in accordance with section 202, to a refund equal to the excess." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_199_2, and_assoc]

end rule_ITA_199_2

namespace rule_ITA_200

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_200 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of this Part" = true ∧
    x.premise "A trust distributes a non-qualified investment to a beneficiary of the trust" = true ∧
    x.candidate "For the purposes of Part X, a distribution by a trust of a non-qualified investment to a beneficiary of the trust is deemed to be a disposition of that investment, and the proceeds of disposition are deemed to be its fair market value at the time of the distribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_200, and_assoc]

end rule_ITA_200

namespace rule_ITA_201

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_201 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every trust governed by a deferred profit sharing plan or a revoked plan" = true ∧
    x.premise "For each calendar year after 1990" = true ∧
    x.performed "For each calendar year after 1990, a trust governed by a deferred profit sharing plan or a revoked plan must pay a tax equal to 50% of the total of all amounts each of which is, by reason of subsection 147(18), an amount taxable under section 201 for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_201, and_assoc]

end rule_ITA_201

namespace rule_ITA_202_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_202_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee of every trust governed by a deferred profit sharing plan or revoked plan" = true ∧
    x.premise "Within 90 days from the end of each year after 1965" = true ∧
    x.performed "Within 90 days from the end of each year after 1965, a trustee must file with the Minister a return for the year under Part X in prescribed form, without notice or demand; estimate in the return the tax payable and any refund to which the trust is entitled for the year; and pay to the Receiver General the unpaid balance of the trust's tax minus any refund, or apply in the return for any amount owing to the trust." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_202_1, and_assoc]

end rule_ITA_202_1

namespace rule_ITA_202_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_202_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "A trustee of a trust has made application for an amount owing to it pursuant to subsection 202(1)" = true ∧
    x.performed "Where a trustee has made application for an amount owing to the trust under subsection 202(1), the Minister must consider the application, determine the amount of any refund, and send the trustee a notice of refund and any amount owing, or a notice that no refund is payable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_202_2, and_assoc]

end rule_ITA_202_2

namespace rule_ITA_202_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_202_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "With such modifications as the circumstances require" = true ∧
    x.candidate "Subsection 150(2), sections 152 and 158, subsections 161(1) and 161(11), sections 162 to 167 and Division J of Part I apply to Part X with such modifications as the circumstances require. For that application, a notice of refund under section 202 is deemed to be a notice of assessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_202_3, and_assoc]

end rule_ITA_202_3

namespace rule_ITA_202_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_202_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "With such modifications as the circumstances require" = true ∧
    x.premise "Refunds of tax under subsection 198(4) or 198(5) or 199(2)" = true ∧
    x.candidate "Subsections 164(3) to 164(4) apply, with such modifications as the circumstances require, to refunds of tax under subsection 198(4) or 198(5) or 199(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_202_4, and_assoc]

end rule_ITA_202_4

namespace rule_ITA_202_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_202_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer required by section 198 to pay a tax" = true ∧
    x.premise "The taxpayer is required by section 198 to pay a tax and has failed to pay all or any part of it on or before the day on or before which it was required to be paid" = true ∧
    x.performed "In addition to the interest payable under subsection 161(1), a taxpayer who is required by section 198 to pay a tax and has failed to pay all or part of it by the due day must pay the Receiver General interest at the prescribed rate on the unpaid amount, from the due day to the day of payment or to the beginning of the period for which subsection 161(1) interest is payable, whichever is earlier. The prescribed rate is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_202_5, and_assoc]

end rule_ITA_202_5

namespace rule_ITA_202_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_202_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of subsections 161(1) and 202(5)" = true ∧
    x.premise "The trust is liable to pay tax under Part X on the acquisition of a non-qualified investment or on the use of its property as security for a loan" = true ∧
    x.premise "Except to the extent that the tax has previously been paid" = true ∧
    x.candidate "For the purposes of subsections 161(1) and 202(5), a trust liable to pay tax under Part X on acquiring a non-qualified investment or on using its property as security for a loan is, except to the extent the tax has previously been paid, deemed to have paid tax on the date the property is disposed of or the loan ceases to be extant, in an amount equal to the refund referred to in subsection 198(4) for that property or subsection 198(5) for the loan. (The source text reads \"disposed ofor\"; the quote keeps it.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_202_6, and_assoc]

end rule_ITA_202_6

namespace rule_ITA_203

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_203 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The trust is liable or about to become liable to make another payment under this Act" = true ∧
    x.invoked "Instead of making a refund to which a trust is entitled under subsection 198(4) or 198(5) or 199(2), the Minister may, where the trust is liable or about to become liable to make another payment under the Act, apply the whole or part of the refund to that other liability and notify a trustee of the trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_203, and_assoc]

end rule_ITA_203

namespace rule_ITA_204_DO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_DO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part X, \"debt obligation\" means a bond, debenture, note or similar obligation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_DO, and_assoc]

end rule_ITA_204_DO

namespace rule_ITA_204_ES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_ES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The share is not an excluded share or a non-participating share" = true ∧
    x.premise "Paragraph (a) or paragraph (b) is met" = true ∧
    x.candidate "In Part X, \"equity share\" means a share, other than an excluded share or a non-participating share, whose owner has a right to a dividend and to a part of the surplus after repayment of capital and arrears on redemption, capital reduction or winding-up, at least as great as the right of the owner of any other share (other than a non-participating share) of the corporation, measured as a rate on paid-up capital value (paragraph (a)); or a share with the same rights, but only after a dividend at a rate not over 12% per annum, and a payment of surplus at a rate not over 10%, of paid-up capital value has been made to shares of another class (paragraph (b))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_ES, and_assoc]

end rule_ITA_204_ES

namespace rule_ITA_204_EP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_EP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part X, \"excluded property\", in relation to a trust governed by a deferred profit sharing plan or revoked plan, means a debt obligation or bankers' acceptance issued by an employer who makes payments in trust to a trustee under the plan for the plan's beneficiaries, or by a corporation with whom that employer does not deal at arm's length." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_EP, and_assoc]

end rule_ITA_204_EP

namespace rule_ITA_204_XS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_XS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The corporation is a private corporation" = true ∧
    x.premise "Paragraph (a) or paragraph (b) is met" = true ∧
    x.premise "In paragraph (a), the shares counted are those that would, but for this definition, be equity shares" = true ∧
    x.candidate "In Part X, \"excluded share\" means each share of the capital stock of a private corporation where (a) the paid-up capital represented by all its issued and outstanding shares that would, but for this definition, be equity shares is less than 50% of the paid-up capital represented by all its issued and outstanding shares other than non-participating shares, or (b) a non-participating share is outstanding whose owner has a right to a dividend at a fixed annual rate over 12%, or at an annual rate up to a fixed maximum annual rate that is over 12%, expressed as a rate based on paid-up capital value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_XS, and_assoc]

end rule_ITA_204_XS

namespace rule_ITA_204_IB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_IB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Each investment is valued at the lower of its cost to the trust and its fair market value on December 21, 1966" = true ∧
    x.candidate "In Part X, the \"initial base\" of a trust is the total of the values of all initial non-qualified investments held by the trust on December 21, 1966, each valued at the lower of its cost to the trust and its fair market value on December 21, 1966. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_IB, and_assoc]

end rule_ITA_204_IB

namespace rule_ITA_204_INQI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_INQI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Held by the trust on December 21, 1966 and a non-qualified investment on that date" = true ∧
    x.premise "Not any interest in a life insurance policy" = true ∧
    x.premise "Not an equity share that would be a qualified investment if the date of acquisition of the share were December 21, 1966" = true ∧
    x.candidate "In Part X, an \"initial non-qualified investment\" of a trust means an investment held by the trust on December 21, 1966 that was, on that date, a non-qualified investment, but not any interest in a life insurance policy, nor an equity share that would be a qualified investment if its date of acquisition were December 21, 1966." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_INQI, and_assoc]

end rule_ITA_204_INQI

namespace rule_ITA_204_NPS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_NPS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a) applies to a private corporation; paragraph (b) applies to a corporation other than a private corporation" = true ∧
    x.candidate "In Part X, a \"non-participating share\" is, for a private corporation, a share whose owner is not entitled to receive any dividend other than a dividend, cumulative or not, at a fixed annual rate or amount, or at an annual rate or amount not over a fixed annual rate or amount (paragraph (a)); and, for a corporation other than a private corporation, any share other than a common share (paragraph (b))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_NPS, and_assoc]

end rule_ITA_204_NPS

namespace rule_ITA_204_NQI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_NQI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part X, \"non-qualified investment\" means property that is not a qualified investment for a trust governed by a deferred profit sharing plan or revoked plan, within the meaning of the definition \"qualified investment\" in section 204 (the source says \"in this subsection\")." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_NQI, and_assoc]

end rule_ITA_204_NQI

namespace rule_ITA_204_PUCV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_PUCV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part X, the \"paid-up capital value\" of a share is the amount A/B, where A is the paid-up capital of the corporation represented by the shares of the class to which the share belongs, and B is the number of shares of that class in fact issued and outstanding. The expression type has no division, so the computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_PUCV, and_assoc]

end rule_ITA_204_PUCV

namespace rule_ITA_204_QI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_QI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Excluded property in relation to the trust is not a qualified investment" = true ∧
    x.candidate "In Part X, \"qualified investment\" for a trust governed by a deferred profit sharing plan or revoked plan means, with the exception of excluded property in relation to the trust, the following: money and deposits of money (paragraph (a)); debt obligations described in paragraph (a) of the definition \"fully exempt interest\" in subsection 212(3) (b); listed or authorized-bank debt obligations (c); rated debt obligations of single issues or programs of at least $25 million (c.1); securities listed on a designated stock exchange, other than futures contracts or derivatives whose loss risk may exceed cost (d); equity shares of an employer corporation meeting transferability and dividend or earnings tests (e); guaranteed investment certificates of a trust company (f); investment contracts described in subparagraph (b)(ii) of the definition \"retirement savings plan\" in subsection 146(1), issued by an approved corporation (g); and prescribed investments (h). Paragraph (i) is repealed and is not encoded. The paragraph terms are summarised, not set out in full." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_QI, and_assoc]

end rule_ITA_204_QI

namespace rule_ITA_204_RP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_RP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part X, a \"revoked plan\" means a deferred profit sharing plan the registration of which has been revoked by the Minister pursuant to subsection 147(14) or 147(14.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_RP, and_assoc]

end rule_ITA_204_RP

namespace rule_ITA_204_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "At the end of any month after May, 1976, the individual has an excess amount for a year in respect of registered retirement savings plans" = true ∧
    x.performed "An individual who, at the end of any month after May, 1976, has an excess amount for a year in respect of registered retirement savings plans must pay, for that month, a tax under Part X.1 equal to 1% of the portion of the total of all those excess amounts that the plans have not paid to the individual before the end of that month. The typed formula takes that portion as its input." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_1, and_assoc]

end rule_ITA_204_1_1

namespace rule_ITA_204_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of subsection 204.1(1)" = true ∧
    x.premise "An amount in respect of a plan has been included in computing the individual's income pursuant to paragraph 146(12)(b)" = true ∧
    x.candidate "For the purposes of subsection 204.1(1), where an amount in respect of a plan has been included in computing an individual's income under paragraph 146(12)(b), that amount is deemed to have been paid to the individual by the plan at the time referred to in that paragraph." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_2, and_assoc]

end rule_ITA_204_1_2

namespace rule_ITA_204_1_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "At the end of any month after December, 1990, the individual has a cumulative excess amount in respect of registered retirement savings plans" = true ∧
    x.performed "An individual who, at the end of any month after December, 1990, has a cumulative excess amount in respect of registered retirement savings plans must pay, for that month, a tax under Part X.1 equal to 1% of that cumulative excess amount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_2_1, and_assoc]

end rule_ITA_204_1_2_1

namespace rule_ITA_204_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a deferred profit sharing plan" = true ∧
    x.premise "At the end of any month after May, 1976, the trust governed by a deferred profit sharing plan has an excess amount" = true ∧
    x.performed "A trust governed by a deferred profit sharing plan that has an excess amount at the end of any month after May, 1976 must pay, for that month, a tax under Part X.1 equal to 1% of the excess amount." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_3, and_assoc]

end rule_ITA_204_1_3

namespace rule_ITA_204_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual would, but for this subsection, be required to pay a tax under subsection 204.1(1) or 204.1(2.1) in respect of a month" = true ∧
    x.premise "The individual establishes to the satisfaction of the Minister that (a) the excess amount or cumulative excess amount arose as a consequence of reasonable error, and (b) reasonable steps are being taken to eliminate the excess" = true ∧
    x.defeats "204.1(1)" = false ∧
    x.defeats "204.1(2.1)" = false ∧
    x.invoked "Where an individual would, but for this subsection, be required to pay a tax under subsection 204.1(1) or 204.1(2.1) for a month, and establishes to the Minister's satisfaction that the excess amount or cumulative excess amount arose as a consequence of reasonable error and that reasonable steps are being taken to eliminate the excess, the Minister may waive the tax. The waiver is a saving from the tax in both subsections." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_1_4, and_assoc]

end rule_ITA_204_1_4

namespace rule_ITA_204_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For a year after 1990: nil" = true ∧
    x.premise "For a year before 1991: the excess described in paragraph (b), in the year and before the particular time" = true ∧
    x.premise "Amounts to which paragraph 60(j), 60(j.01), 60(j.1), 60(j.2) or 60(l) applies or would, if the individual were resident in Canada throughout the year, apply are excluded" = true ∧
    x.candidate "The \"excess amount for a year in respect of registered retirement savings plans\" of an individual at a particular time is nil for a year after 1990. For a year before 1991 it is the amount, if any, by which the total of the amounts the individual paid in the year and before the particular time to plans of which the individual or the individual's spouse or common-law partner is annuitant (other than amounts to which paragraph 60(j), 60(j.01), 60(j.1), 60(j.2) or 60(l) applies or would, if the individual were resident in Canada throughout the year, apply, or transfers under subsections 146(16), 147(19), 147.3(1) and 147.3(4) to 147.3(7)) and the gifts made to a plan of which the individual is annuitant (other than by the spouse or common-law partner) exceeds the total of the amounts deductible for the preceding year in respect of those payments and the greater of $5,500 and the amount deductible for the year in respect of those payments. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1, and_assoc]

end rule_ITA_204_2_1

namespace rule_ITA_204_2_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "At any time in a taxation year" = true ∧
    x.premise "C is $2,000 where the individual attained 18 years of age in a preceding taxation year, and nil in any other case" = true ∧
    x.premise "E is the individual's transitional amount where the individual attained 18 years of age before 1995, and nil in any other case" = true ∧
    x.candidate "The \"cumulative excess amount\" of an individual in respect of registered retirement savings plans at any time in a taxation year is the amount, if any, by which the individual's undeducted RRSP premiums at that time exceed the total A + B + R + C + D + E. A is the unused RRSP deduction room at the end of the preceding year. B is the amount, if any, by which the lesser of the RRSP dollar limit for the year and 18% of the preceding year's earned income exceeds the total of the pension adjustments for the preceding year in respect of an employer and a prescribed amount. C is $2,000 where the individual attained 18 years of age in a preceding taxation year, and nil otherwise. D is the group plan amount. E is the transitional amount where the individual attained 18 years of age before 1995, and nil otherwise. R is the total pension adjustment reversal for the year. C and E carry their conditional branches in their input variables." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_1, and_assoc]

end rule_ITA_204_2_1_1

namespace rule_ITA_204_2_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of subsection 204.2(1.1) and the description of K in paragraph 204.2(1.3)(a)" = true ∧
    x.premise "H is nil for taxation years ending before 1992" = true ∧
    x.candidate "For the purposes of subsection 204.2(1.1) and the description of K in paragraph 204.2(1.3)(a), the \"undeducted RRSP premiums\" of an individual at any time in a taxation year is H + I - J. H is nil for taxation years ending before 1992, and for later years the excess of the prior year's undeducted RRSP premiums over the amounts deducted in or before that year or contributed by an employer to a pooled registered pension plan. I is the total of premiums paid, gifts made and employer PRPP contributions in the year before that time, less the listed exclusions. J is the excess of the total received from plans and included in income (and the amounts under subsections 146.01(4) to (6) and 146.02(4) to (6)) over the amount deducted under paragraph 60(l). H and I carry their branches and listed exclusions in their input variables; J is typed. The formula result is floored at zero by section 257." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_2, and_assoc]

end rule_ITA_204_2_1_2

namespace rule_ITA_204_2_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of section 204.2" = true ∧
    x.premise "K is, where the year is the 1996 taxation year, the excess of the individual's undeducted RRSP premiums at the beginning of the year over the cumulative excess amount at the end of the 1995 taxation year, and otherwise the group plan amount at the end of the preceding taxation year" = true ∧
    x.candidate "For the purposes of section 204.2, the \"group plan amount\" of an individual at any time in a taxation year is the lesser of (a) the lesser of F and F - (G - K), and (b) the cumulative excess amount at that time if the value of D in paragraph 204.2(1.1)(b) were nil. F is the lesser of the qualifying group plan amounts included in I of subsection 204.2(1.2) and the RRSP dollar limit for the following year. G is the amount under paragraph 204.2(1.1)(b) if C, D and E were nil. K is, for the 1996 taxation year, the excess of the undeducted RRSP premiums at the beginning of the year over the cumulative excess amount at the end of 1995, and otherwise the group plan amount at the end of the preceding year. G, K and the paragraph (b) amount are input variables; K carries its branch there." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_3, and_assoc]

end rule_ITA_204_2_1_3

namespace rule_ITA_204_2_1_31

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_31 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) The plan is part of a qualifying arrangement or is a pooled registered pension plan" = true ∧
    x.premise "(b) The premium or contribution is an amount to which the individual is entitled for services rendered by the individual (whether or not as an employee)" = true ∧
    x.premise "(c) The premium or contribution was remitted to the plan on behalf of the individual by the person or body of persons required to remunerate the individual for the services, or by an agent" = true ∧
    x.premise "Does not include the part the individual could have prevented by an election or other right under the plan after beginning to participate in the plan and within 12 months before the time the premium was paid or the contribution was made, and that would not as a consequence have been required to be remitted on behalf of the individual to another registered retirement savings plan or pooled registered pension plan or to a money purchase provision of a registered pension plan" = true ∧
    x.candidate "For the purposes of the description of F in paragraph 204.2(1.3)(a), a \"qualifying group plan amount\" in respect of an individual is a premium paid under a registered retirement savings plan, or an employer or former employer contribution to the individual's pooled registered pension plan account, if (a) the plan is part of a qualifying arrangement or is a pooled registered pension plan, (b) the premium or contribution is an amount to which the individual is entitled for services rendered (whether or not as an employee), and (c) it was remitted on the individual's behalf by the person required to remunerate the individual for the services, or by an agent. It excludes the part the individual could have prevented by making (or failing to make) an election, or exercising (or failing to exercise) any other right under the plan, after beginning to participate in the plan and within 12 months before the time the premium was paid or the contribution was made, and that would not as a consequence have been required to be remitted on behalf of the individual to another registered retirement savings plan or pooled registered pension plan or to a money purchase provision of a registered pension plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_31, and_assoc]

end rule_ITA_204_2_1_31

namespace rule_ITA_204_2_1_32

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_32 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Premiums satisfying the conditions in paragraphs 204.2(1.31)(b) and 204.2(1.31)(c) are remitted to registered retirement savings plans on behalf of two or more individuals" = true ∧
    x.premise "Not an arrangement where it is reasonable to consider that one of the main purposes is to reduce tax payable under this Part" = true ∧
    x.candidate "For the purpose of paragraph 204.2(1.31)(a), a \"qualifying arrangement\" is an arrangement under which premiums satisfying the conditions in paragraphs 204.2(1.31)(b) and 204.2(1.31)(c) are remitted to registered retirement savings plans on behalf of two or more individuals. It does not include an arrangement where it is reasonable to consider that one of the main purposes is to reduce tax payable under Part X.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_32, and_assoc]

end rule_ITA_204_2_1_32

namespace rule_ITA_204_2_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of subsection 204.2(1.2)" = true ∧
    x.candidate "For the purposes of subsection 204.2(1.2), an amount included in an individual's income under paragraph 146(12)(b) in respect of a registered retirement savings plan is deemed received by the individual out of the plan at the time referred to in that paragraph, and an amount included under paragraph 146.3(11)(b) in respect of a registered retirement income fund is deemed received out of the fund at the time referred to in that paragraph." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_4, and_assoc]

end rule_ITA_204_2_1_4

namespace rule_ITA_204_2_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purpose of the description of E in paragraph 204.2(1.1)(b)" = true ∧
    x.premise "Where the value of L is nil, paragraph (b) is nil" = true ∧
    x.candidate "For the purpose of the description of E in paragraph 204.2(1.1)(b), an individual's \"transitional amount\" at any time in a taxation year is the lesser of $6,000 and, where the value of L is nil, nil, and in any other case L - M. L is the excess of a hypothetical amount of undeducted RRSP premiums (built under the three assumptions in clauses (A) to (C), turning on premiums paid after February 26, 1995) over the amounts deducted under subsection 146(5) or 146(5.1) for preceding years in respect of premiums paid after that year (other than premiums paid before February 27, 1995). M is the amount of the paragraph 204.2(1.1)(b) formula if D and E were nil and section 257 did not apply. The computation has a conditional branch and a hypothetical, so it is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_1_5, and_assoc]

end rule_ITA_204_2_1_5

namespace rule_ITA_204_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of this Part" = true ∧
    x.premise "A registered retirement savings plan ceases to exist and a payment or transfer of funds out of it to which subsection 146(16) applied has been made" = true ∧
    x.premise "The individual's excess amount for a year in respect of registered retirement savings plans would have been greater had that plan not ceased to exist" = true ∧
    x.premise "For so long as the individual or the individual's spouse or common-law partner is the annuitant under any registered retirement savings plan under which an annuity has not commenced to be paid" = true ∧
    x.candidate "Notwithstanding paragraph 146(12)(a), for the purposes of Part X.1, where a registered retirement savings plan ceases to exist and a payment or transfer out of it to which subsection 146(16) applied has been made, and the individual's excess amount would have been greater had the plan not ceased to exist, the plan is deemed to remain in existence, and the individual or the spouse or common-law partner is deemed to continue to be the annuitant, for so long as either is annuitant under any registered retirement savings plan under which an annuity has not commenced to be paid, for the purpose of computing the excess amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_2, and_assoc]

end rule_ITA_204_2_2

namespace rule_ITA_204_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A retirement savings plan under which an individual or the individual's spouse or common-law partner is the annuitant is accepted by the Minister for registration" = true ∧
    x.premise "For the purpose of determining the individual's undeducted RRSP premiums and excess amount at any time" = true ∧
    x.candidate "Where a retirement savings plan of which an individual or the individual's spouse or common-law partner is the annuitant is accepted by the Minister for registration, then, for determining the individual's undeducted RRSP premiums and excess amount at any time, the plan is deemed to have become a registered retirement savings plan on the later of the day it came into existence and May 25, 1976." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_3, and_assoc]

end rule_ITA_204_2_3

namespace rule_ITA_204_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Contributions made by a beneficiary before that time and after May 25, 1976, other than the amounts listed in subparagraphs (a)(i) to (iii) (in (iii), the portion of the contributions, other than those referred to in subparagraphs 204.2(4)(a)(i) and (ii), made by the beneficiary in each calendar year before 1991 not in excess of $5,500), to the extent not returned before that time" = true ∧
    x.premise "Gifts received by the trust before that time and after May 25, 1976" = true ∧
    x.candidate "The \"excess amount\" at any time for a trust governed by a deferred profit sharing plan means the total of all amounts each of which is (a) the portion of contributions made to the trust before that time and after May 25, 1976 by a beneficiary that has not been returned to the beneficiary before that time (other than contributions deducted under paragraph 60(k) of the former Act, amounts transferred under subsection 147(19), and the portion of the contributions (other than those referred to in subparagraphs 204.2(4)(a)(i) and (ii)) made by the beneficiary in each calendar year before 1991 not in excess of $5,500), or (b) a gift received by the trust before that time and after May 25, 1976. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_4, and_assoc]

end rule_ITA_204_2_4

namespace rule_ITA_204_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a member of a pooled registered pension plan" = true ∧
    x.premise "To reduce the amount of tax that would otherwise be payable by the member under this Part" = true ∧
    x.premise "To the extent that the reduction cannot be achieved by withdrawals from plans other than PRPPs" = true ∧
    x.invoked "Notwithstanding the Pooled Registered Pension Plans Act or any similar law of a province, a member of a PRPP may withdraw an amount from the member's account to reduce the tax otherwise payable by the member under Part X.1, to the extent the reduction cannot be achieved by withdrawals from plans other than PRPPs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_2_5, and_assoc]

end rule_ITA_204_2_5

namespace rule_ITA_204_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer to whom Part X.1 applies" = true ∧
    x.premise "Within 90 days after the end of each year after 1975" = true ∧
    x.performed "Within 90 days after the end of each year after 1975, a taxpayer to whom Part X.1 applies must file with the Minister a return for the year in prescribed form and containing prescribed information, without notice or demand; estimate in the return the tax, if any, payable for each month in the year; and pay to the Receiver General the tax, if any, payable for each month in the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_3_1, and_assoc]

end rule_ITA_204_3_1

namespace rule_ITA_204_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_204_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "With such modifications as the circumstances require" = true ∧
    x.candidate "Subsections 150(2) and 150(3), sections 152 and 158, subsections 161(1) and 161(11), sections 162 to 167 and Division J of Part I apply to Part X.1 with such modifications as the circumstances require." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_204_3_2, and_assoc]

end rule_ITA_204_3_2

namespace rule_ITA_207_01_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The definitions apply in Part XI.01 and in Part XLIX of the Income Tax Regulations" = true ∧
    x.defeats "146(1)" = false ∧
    x.candidate "The definitions in subsection 207.01(1) apply in Part XI.01 and in Part XLIX of the Income Tax Regulations. So do the definitions in subsections 146(1) (other than the definition benefit), 146.1(1), 146.2(1), 146.3(1), 146.4(1) and 146.6(1). Each term defined in subsection 207.01(1) has its own rule below. Two defined terms, restricted property and RRSP strip, are repealed and have no rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1, and_assoc]

end rule_ITA_207_01_1

namespace rule_ITA_207_01_1_ADV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_ADV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) a benefit, loan or indebtedness conditional in any way on the existence of the registered plan, other than the six exclusions in subparagraphs (i) to (v), including (iv.1)" = true ∧
    x.premise "(b) a benefit that is an increase in the total fair market value of the property held in connection with the plan, if it is reasonable to consider, having regard to all the circumstances, that the increase is attributable, directly or indirectly, to the transactions, payments, swap transaction or unpaid specified non-qualified investment income in subparagraphs (i) to (iv); in subparagraph (i), other than a payment, not exceeding a reasonable amount, by the controlling individual where the payment would be described by paragraph 20(1)(bb) as read in" = true ∧
    x.premise "(c) income (determined without reference to paragraph 82(1)(b)) or a capital gain reasonably attributable, directly or indirectly, to the sources in subparagraphs (i) to (iii), where (i) is a prohibited investment in respect of the plan or any other registered plan of the controlling individual" = true ∧
    x.premise "(d) a registered plan strip in respect of the plan" = true ∧
    x.premise "(e) a prescribed benefit" = true ∧
    x.candidate "Advantage, in relation to a registered plan, means (a) any benefit, loan or indebtedness conditional in any way on the existence of the plan, other than six listed excluded items, subparagraphs (i) to (v) counting (iv.1) (administrative or investment services; an arm's-length loan or indebtedness, including a TFSA loan meeting the conditions in subsection 146.2(4) or (4.1); a payment out of the plan in satisfaction of an interest; a payment or allocation to the plan by the issuer, carrier or promoter; amounts under the Canada Disability Savings Act, the Canada Education Savings Act or a designated provincial program; and a broadly offered incentive-program benefit whose main purposes do not include tax-exempt benefit); (b) a benefit that is an increase in the total fair market value of plan property, if it is reasonable to consider, having regard to all the circumstances, that the increase is attributable, directly or indirectly, to a transaction or event or series of them that would not have occurred in a normal commercial or investment context in which parties deal with each other at arm's length and act prudently, knowledgeably and willingly, and had as one of its main purposes to enable a person or partnership to benefit from the Part I tax exemption (other than a payment, not exceeding a reasonable amount, by the controlling individual that would be described by paragraph 20(1)(bb) as read in), certain payments for services or investment returns involving the controlling individual or a non-arm's-length person, a swap transaction, or specified non-qualified investment income not paid out within 90 days of a notice under subsection 207.06(4); (c) a benefit that is income (determined without reference to paragraph 82(1)(b)) or a capital gain reasonably attributable to a prohibited investment in respect of the plan or any other registered plan of the controlling individual, to certain amounts received by the controlling individual or a non-arm's-length person (for plans other than a TFSA), or to a deliberate over-contribution; (d) a registered plan strip; and (e) a prescribed benefit. The sub-lists in paragraphs (a) to (c) are summarised here, not restated item by item." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_ADV, and_assoc]

end rule_ITA_207_01_1_ADV

namespace rule_ITA_207_01_1_AR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_AR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Allowable refund of a person for a calendar year means the total of all amounts each of which is a refund, for the year, to which the person is entitled under subsection 207.04(4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_AR, and_assoc]

end rule_ITA_207_01_1_AR

namespace rule_ITA_207_01_1_CI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_CI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Controlling individual of a registered plan means the holder of a TFSA, a holder of a RDSP, a subscriber of a RESP, the annuitant of a RRIF or RRSP, or the holder of a FHSA." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_CI, and_assoc]

end rule_ITA_207_01_1_CI

namespace rule_ITA_207_01_1_DOC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_DOC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A contribution made under a TFSA by the individual that results in, or increases, an excess TFSA amount" = true ∧
    x.premise "Unless it is reasonable to conclude that the individual neither knew nor ought to have known that the contribution could result in liability for a penalty, tax or similar consequence under this Act" = true ∧
    x.candidate "Deliberate over-contribution of an individual means a contribution made under a TFSA by the individual that results in, or increases, an excess TFSA amount, unless it is reasonable to conclude that the individual neither knew nor ought to have known that the contribution could result in liability for a penalty, tax or similar consequence under the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_DOC, and_assoc]

end rule_ITA_207_01_1_DOC

namespace rule_ITA_207_01_1_DA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_DA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount does not exceed the individual's excess FHSA amount" = true ∧
    x.premise "The individual designates the amount in the prescribed form and manner" = true ∧
    x.premise "(a) a transfer in accordance with subparagraph 146.6(7)(b)(ii), up to the amounts transferred under paragraph 146(16)(a.2) less amounts previously designated, or (b) a withdrawal from a FHSA, up to the amounts contributed less amounts previously designated" = true ∧
    x.candidate "Designated amount of an individual means an amount, not exceeding the individual's excess FHSA amount and designated by the individual in the prescribed form and manner, that is (a) a transfer under subparagraph 146.6(7)(b)(ii), to the extent it does not exceed the total transferred under paragraph 146(16)(a.2) to a FHSA of which the individual is the holder on or before the designation date less the total previously designated under that paragraph; or (b) a withdrawal from a FHSA of which the individual is the holder, to the extent it does not exceed the total contributed to such a FHSA on or before the designation date less the total previously designated under that paragraph." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_DA, and_assoc]

end rule_ITA_207_01_1_DA

namespace rule_ITA_207_01_1_EQ

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EQ x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Equity, of a corporation, trust or partnership, means a share of the capital stock (corporation), an income or capital interest in the trust (trust), or an interest as a member (partnership)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EQ, and_assoc]

end rule_ITA_207_01_1_EQ

namespace rule_ITA_207_01_1_EFA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EFA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the amount determined by the formula A + B + C - D - E - F" = true ∧
    x.premise "(b) where the Minister determines that the formula in paragraph (a) does not yield an appropriate result having regard to the circumstances of the individual, a lower amount that, in the Minister’s opinion, is appropriate in the circumstances" = true ∧
    x.candidate "Excess FHSA amount of an individual at a particular time in a taxation year means (a) the amount determined by the formula A + B + C - D - E - F, or (b) where the Minister determines that the formula in paragraph (a) does not yield an appropriate result having regard to the individual's circumstances, a lower amount that in the Minister's opinion is appropriate. A is nil if the individual had not started their maximum participation period in the preceding taxation year, and otherwise the excess FHSA amount at the end of the preceding taxation year. B is the total of contributions to a FHSA by the individual in the year at or before the time. C is the total transferred in the year under paragraph 146(16)(a.2) to a FHSA of which the individual is the holder, at or before the time. D is the lesser of $8,000 plus the amount that would have been the FHSA carryforward if certain amounts included in income under subsection 146.6(6) had been designated amounts, and $40,000 less G, where G is the total of FHSA deductions made, available or deductible in preceding years on the stated suppositions. E is the total of designated amounts and amounts included in income under subsection 146.6(6) in the year before the time. F is the portion of earlier subsection 146.6(6) inclusions that did not reduce an earlier excess FHSA amount. The typed formula for paragraph (a) is carried in rule ITA-207.01-1-EFA-A. Paragraph (b), the Minister's alternative, is carried in prose only. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EFA, and_assoc]

end rule_ITA_207_01_1_EFA

namespace rule_ITA_207_01_1_EFA_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EFA_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a) of the definition applies unless the Minister fixes a lower amount under paragraph (b)" = true ∧
    x.candidate "Paragraph (a) of the definition excess FHSA amount: the amount is A + B + C - D - E - F, where D is the lesser of $8,000 plus the adjusted FHSA carryforward amount and $40,000 less G. Each of A, B, C, E, F, G and the adjusted carryforward is a variable defined in the text of the definition: A is the prior-year excess FHSA amount (nil if the maximum participation period had not started in the preceding year); B is contributions in the year to the time; C is transfers in under paragraph 146(16)(a.2); the carryforward is the FHSA carryforward computed as if certain subsection 146.6(6) inclusions had been designated; G is the total FHSA deductions for preceding years on the stated suppositions; E is designated amounts and subsection 146.6(6) inclusions in the year before the time; F is earlier subsection 146.6(6) inclusions that did not reduce an earlier excess. Both the outer formula and the inner $40,000 - G formula in D(ii) are floored at zero by section 257. Paragraph (b), the Minister's lower amount, is not part of this formula." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EFA_A, and_assoc]

end rule_ITA_207_01_1_EFA_A

namespace rule_ITA_207_01_1_ETA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_ETA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is the amount, if any, determined by the formula A - B - C - D - E" = true ∧
    x.premise "D is the TFSA dollar limit if the individual is resident in Canada at any time in the calendar year, and nil in any other case" = true ∧
    x.premise "E counts nil for a distribution that is a qualifying transfer or a specified distribution" = true ∧
    x.candidate "Excess TFSA amount of an individual at a particular time in a calendar year means the amount, if any, determined by the formula A - B - C - D - E. A is the total of contributions made under a TFSA by the individual in the year at or before the time, other than a qualifying transfer or an exempt contribution. B is the individual's unused TFSA contribution room at the end of the preceding calendar year. C is the total of distributions made in the preceding calendar year under a TFSA of which the individual was the holder, other than a qualifying transfer or a specified distribution. D is the TFSA dollar limit for the year if, at any time in the year, the individual is resident in Canada, and nil in any other case. E is the total of the qualifying portions of distributions made in the year at or before the time, where the qualifying portion is nil for a qualifying transfer or a specified distribution, and otherwise the lesser of the amount of the distribution and the amount that would be the excess TFSA amount at the time of the distribution if that amount were nil. The formula is floored at zero (the amount, if any). The branches inside D and E are carried in the variable definitions above." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_ETA, and_assoc]

end rule_ITA_207_01_1_ETA

namespace rule_ITA_207_01_1_EXP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EXP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) property described in paragraph 4900(1)(j.1) of the Income Tax Regulations" = true ∧
    x.premise "(b) an equity of a mutual fund corporation, mutual fund trust or registered investment meeting subparagraphs (i) to (iv)" = true ∧
    x.premise "(c) equity of an investment entity meeting subparagraphs (i) to (vii), including that the arm's-length equity is at least 90% of the fair market value of all equity and that the controlling individual with non-arm's-length persons cannot cast at least 10% of the votes" = true ∧
    x.candidate "Excluded property, at any time for a trust governed by a registered plan, means (a) property described in paragraph 4900(1)(j.1) of the Income Tax Regulations; (b) an equity of a mutual fund corporation, mutual fund trust or registered investment if the diversification or National Instrument 81-102 test in subparagraph (i), the 24-month period test in subparagraph (ii), the purpose test in subparagraph (iii) and the purpose test in subparagraph (iv) are met; or (c) equity of an investment entity (a corporation, partnership or trust) if the 90% arm's-length equity, 90% arm's-length equity and debt, under-10%-of-votes, same-terms, 10% same-terms, arm's-length and purpose tests in subparagraphs (i) to (vii) are met. The seven subparagraphs of paragraph (c) and the four of paragraph (b) are summarised here, not restated item by item." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EXP, and_assoc]

end rule_ITA_207_01_1_EXP

namespace rule_ITA_207_01_1_EC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the contribution is made during the rollover period" = true ∧
    x.premise "(b) a survivor payment was made to the survivor during the rollover period, as a consequence of the individual’s death, out of an arrangement that ceased, because of the death, to be a TFSA" = true ∧
    x.premise "(c) the survivor designates the contribution in relation to the survivor payment, in prescribed form filed in prescribed manner within 30 days after the day on which the contribution is made (or at any later time acceptable to the Minister)" = true ∧
    x.premise "(d) the amount of the contribution does not exceed the least of the amounts in subparagraphs (d)(i) and (ii)" = true ∧
    x.candidate "Exempt contribution means a contribution made in a calendar year under a TFSA by the survivor of an individual if (a) it is made in the rollover period, which begins when the individual dies and ends at the end of the first calendar year that begins after the death (or any later time acceptable to the Minister); (b) a survivor payment was made to the survivor in that period, as a consequence of the death, out of an arrangement that ceased to be a TFSA because of the death; (c) the survivor designates the contribution in relation to the survivor payment, in prescribed form filed in prescribed manner within 30 days after the contribution (or any later time acceptable to the Minister); and (d) the contribution does not exceed the least of the survivor payment less other contributions designated in relation to it, and nil or the greater amount allowed by the Minister where the individual had an excess TFSA amount immediately before death or the payments went to more than one survivor. Subparagraph (d)(iii) is repealed and has no encoding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_EC, and_assoc]

end rule_ITA_207_01_1_EC

namespace rule_ITA_207_01_1_NQI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_NQI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Non-qualified investment for a trust governed by a registered plan means property that is not a qualified investment for the trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_NQI, and_assoc]

end rule_ITA_207_01_1_NQI

namespace rule_ITA_207_01_1_PI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_PI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The property is not excluded property for the trust" = true ∧
    x.premise "(a) a debt of the controlling individual of the registered plan" = true ∧
    x.premise "(b) a share of the capital stock of, an interest in, or a debt of a corporation, partnership or trust in which the controlling individual has a significant interest, or a person or partnership that does not deal at arm's length with the controlling individual" = true ∧
    x.premise "(c) an interest in, or a right to acquire, a share, interest or debt described in paragraph (a) or (b)" = true ∧
    x.premise "(d) prescribed property" = true ∧
    x.candidate "Prohibited investment, at any time for a trust governed by a registered plan, means property (other than excluded property for the trust) that is at that time (a) a debt of the controlling individual; (b) a share of the capital stock of, an interest in, or a debt of a corporation, partnership or trust in which the controlling individual has a significant interest, or a person or partnership that does not deal at arm's length with the controlling individual; (c) an interest (or, for civil law, a right) in, or a right to acquire, a share, interest or debt described in paragraph (a) or (b); or (d) prescribed property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_PI, and_assoc]

end rule_ITA_207_01_1_PI

namespace rule_ITA_207_01_1_QI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_QI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) an investment that would be described by any of paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204, as read in the stated way" = true ∧
    x.premise "(b) a contract for an annuity issued by a licensed annuities provider, if the trust is the only person who, disregarding any subsequent transfer of the contract by the trust, is or may become entitled to any annuity payments under the contract, and the holder has a right to surrender the contract at any time for an amount that would, if reasonable sales and administration charges were ignored, approximate the value of funds that could otherwise be applied to fund future periodic payments under the contract" = true ∧
    x.premise "(c) a prescribed investment" = true ∧
    x.candidate "Qualified investment for a trust governed by a FHSA or TFSA means (a) an investment that would be described by any of paragraphs (a) to (d), (f) and (g) of the definition qualified investment in section 204, read with the trust governed by a FHSA or TFSA in place of the trust governed by a deferred profit sharing plan or revoked plan and without the words excluding excluded property; (b) a contract for an annuity issued by a licensed annuities provider if the trust is the only person who, disregarding any subsequent transfer of the contract by the trust, is or may become entitled to annuity payments, and the holder has a right to surrender it at any time for an amount that would, if reasonable sales and administration charges were ignored, approximate the value of funds that could otherwise fund future periodic payments; or (c) a prescribed investment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_QI, and_assoc]

end rule_ITA_207_01_1_QI

namespace rule_ITA_207_01_1_QT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_QT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the amount is transferred directly to another TFSA of which the particular individual is the holder" = true ∧
    x.premise "(b) the amount is transferred directly to another TFSA of which a spouse or common-law partner or former spouse or common-law partner of the particular individual is the holder, the individuals are living separate and apart at the time of the transfer, and the transfer is made under a decree, order or judgment of a competent tribunal, or a written separation agreement, relating to a division of property in settlement of rights arising out of, or on the breakdown of, their marriage or common-law partnership" = true ∧
    x.candidate "Qualifying transfer means the transfer of an amount from a TFSA of which a particular individual is the holder if (a) it is transferred directly to another TFSA of which the individual is the holder; or (b) it is transferred directly to another TFSA of which a spouse or common-law partner, or former spouse or common-law partner, of the individual is the holder, the individuals are living separate and apart at the time, and the transfer is made under a decree, order or judgment of a competent tribunal, or a written separation agreement, relating to a division of property in settlement of rights arising out of, or on the breakdown of, their marriage or common-law partnership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_QT, and_assoc]

end rule_ITA_207_01_1_QT

namespace rule_ITA_207_01_1_RP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_RP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Registered plan means a FHSA, RDSP, RESP, RRIF, RRSP or TFSA." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_RP, and_assoc]

end rule_ITA_207_01_1_RP

namespace rule_ITA_207_01_1_RPS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_RPS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The registered plan is not a TFSA" = true ∧
    x.premise "The value of plan property is reduced as part of a transaction or event or a series of them one of the main purposes of which is to enable the controlling individual, or a person who does not deal at arm's length with the controlling individual, to obtain a benefit" = true ∧
    x.premise "The amount is not one of the amounts in paragraphs (a) to (g), including paragraphs (b.1) and (b.2)" = true ∧
    x.candidate "Registered plan strip, in respect of a registered plan that is not a TFSA, means the amount of a reduction in the fair market value of property held in connection with the plan, if the value is reduced as part of a transaction or event or a series of them one of the main purposes of which is to enable the controlling individual, or a person who does not deal at arm's length with the controlling individual, to obtain a benefit in respect of plan property or as a result of the reduction. It does not include an amount that is (a) included in a person's income under section 146, 146.1, 146.3, 146.4 or 146.6; (b) an excluded withdrawal under section 146.01 or 146.02; (b.1) a qualifying withdrawal under section 146.6; (b.2) a designated amount; (c) described in subsection 146(16), 146.3(14.2) or 146.4(8); (d) a distribution to a RESP trust in circumstances to which subparagraph 204.9(5)(c)(i) or (ii) applies; (e) an accumulated income payment made to a RDSP in circumstances to which subsection 146.1(1.2) applies; (f) a refund of RESP payments; or (g) the non-taxable portion of a disability assistance payment from a RDSP." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_RPS, and_assoc]

end rule_ITA_207_01_1_RPS

namespace rule_ITA_207_01_1_SD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_SD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) a distribution made under a TFSA to the extent that it is, or is reasonably attributable to, an amount described in subparagraphs (i) to (iv)" = true ∧
    x.premise "(b) a prescribed distribution" = true ∧
    x.candidate "Specified distribution means (a) a distribution made under a TFSA to the extent that it is, or is reasonably attributable to, an advantage in respect of the TFSA or any other TFSA of the holder, specified non-qualified investment income, an amount on which a trust governed by the TFSA or another TFSA of the holder was taxable under Part I, or an amount described in subparagraph 207.06(1)(b)(ii); or (b) a prescribed distribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_SD, and_assoc]

end rule_ITA_207_01_1_SD

namespace rule_ITA_207_01_1_SNQII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_SNQII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified non-qualified investment income, in respect of a registered plan and its controlling individual, means income (determined without reference to paragraph 82(1)(b)), or a capital gain, that is reasonably attributable, directly or indirectly, to an amount in respect of which tax was payable under Part I by a trust governed by the registered plan or by any other registered plan of the controlling individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_SNQII, and_assoc]

end rule_ITA_207_01_1_SNQII

namespace rule_ITA_207_01_1_SWAP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_SWAP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A transfer of property between the registered plan and its controlling individual or a person with whom the controlling individual does not deal at arm's length" = true ∧
    x.premise "The transfer is not one of the transfers or payments in paragraphs (a) to (g)" = true ∧
    x.candidate "Swap transaction, in respect of a registered plan, means a transfer of property between the plan and its controlling individual or a person with whom the controlling individual does not deal at arm's length. It does not include (a) a payment out of the plan in satisfaction of the controlling individual's interest; (b) a payment into the plan that is a contribution, premium or transfer under paragraph 146.3(2)(f), a payment described in paragraphs (a) or (b) of the definition contribution in subsection 146.1(1) or in paragraphs (a) to (d) of the definition contribution in subsection 146.4(1), or an amount transferred under paragraph 146(16)(a.2) or to which subsection 146.6(7) applies; (c) a transfer of a prohibited or non-qualified investment for consideration where the controlling individual is entitled to a refund under subsection 207.04(4); (d) a transfer between two plans of the same controlling individual that are both RRIFs or RRSPs, TFSAs, RDSPs, RESPs or FHSAs; (e) a transfer of a prohibited investment for consideration to which subsection 207.01(13) applies; (f) a transfer of property in consideration for the issuance of a debt obligation that is excluded property; or (g) a payment of principal or interest on a debt obligation that is excluded property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_SWAP, and_assoc]

end rule_ITA_207_01_1_SWAP

namespace rule_ITA_207_01_1_TDL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_TDL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) for 2009 to 2012, $5,000" = true ∧
    x.premise "(b) for 2013 and 2014, $5,500" = true ∧
    x.premise "(c) for 2015, $10,000" = true ∧
    x.premise "(d) for each year after 2015, $5,000 adjusted for each year after 2009 under section 117.1, rounded to the nearest multiple of $500 (to the higher multiple where equidistant)" = true ∧
    x.candidate "TFSA dollar limit for a calendar year means (a) for 2009 to 2012, $5,000; (b) for 2013 and 2014, $5,500; (c) for 2015, $10,000; and (d) for each year after 2015, $5,000 adjusted for each year after 2009 in the manner set out in section 117.1, rounded to the nearest multiple of $500 (to the higher multiple if equidistant from two). The year-by-year branches and the section 117.1 indexation are carried in prose. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_TDL, and_assoc]

end rule_ITA_207_01_1_TDL

namespace rule_ITA_207_01_1_TPIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_TPIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A and B are measured over trusts governed by a RRIF or RRSP of the controlling individual, for property that is a prohibited investment and a transitional prohibited property for the trust" = true ∧
    x.premise "Income earned and capital gains accruing in A count only if after March 22, 2011; capital losses in B count only if accruing after March 22, 2011" = true ∧
    x.candidate "Transitional prohibited investment benefit, of a controlling individual for a taxation year, means the amount determined by the formula A - B. A is the total of income (determined without reference to paragraph 82(1)(b)) earned, or capital gains realized, in the year by a trust governed by a RRIF or RRSP of the controlling individual that is reasonably attributable to a prohibited investment that is a transitional prohibited property, income earned or gains accruing after March 22, 2011. B is the total of capital losses (determined without reference to subparagraph 40(2)(g)(i) and subsection 40(3.4)) realized in the year by such a trust, attributable to such property and accruing after March 22, 2011. The formula result is floored at zero by section 257." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_TPIB, and_assoc]

end rule_ITA_207_01_1_TPIB

namespace rule_ITA_207_01_1_TPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_TPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The particular trust is governed by a registered plan other than a TFSA of a controlling individual" = true ∧
    x.premise "The property is held by the trust at that time" = true ∧
    x.premise "(a) held on March 22, 2011 by a trust governed by a RRIF or RRSP of the controlling individual and a prohibited investment for it on March 23, 2011; or (b) held on March 22, 2017 by a trust governed by a RDSP or RESP of the controlling individual and a prohibited investment for it on March 23, 2017" = true ∧
    x.candidate "Transitional prohibited property, at any time for a particular trust governed by a registered plan (other than a TFSA) of a controlling individual, means a property held by the trust at that time that was held (a) on March 22, 2011 by a trust governed by a RRIF or RRSP of the controlling individual and was a prohibited investment for that trust on March 23, 2011; or (b) on March 22, 2017 by a trust governed by a RDSP or RESP of the controlling individual and was a prohibited investment for that trust on March 23, 2017." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_TPP, and_assoc]

end rule_ITA_207_01_1_TPP

namespace rule_ITA_207_01_1_UTCR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_UTCR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) if the year is before 2009, nil" = true ∧
    x.premise "(a.1) where the Minister has, in accordance with section 207.06, waived or cancelled all or part of the liability imposed on the individual, the amount determined by the Minister" = true ∧
    x.premise "(b) in any other case, the positive or negative amount determined by the formula A + B + C - D" = true ∧
    x.candidate "Unused TFSA contribution room of an individual at the end of a calendar year means (a) nil, if the year is before 2009; (a.1) where the Minister has, in accordance with section 207.06, waived or cancelled all or part of the liability imposed on the individual, the amount determined by the Minister; and (b) in any other case, the positive or negative amount determined by the formula A + B + C - D. The three cases are alternatives, so no single formula states the definition. The paragraph (b) formula is typed in rule ITA-207.01-1-UTCR-B. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_UTCR, and_assoc]

end rule_ITA_207_01_1_UTCR

namespace rule_ITA_207_01_1_UTCR_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_UTCR_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (b) applies in any case other than paragraphs (a) and (a.1) of the definition" = true ∧
    x.premise "C is the TFSA dollar limit if at any time in the calendar year the individual is 18 years of age or older and resident in Canada, and nil in any other case" = true ∧
    x.candidate "Paragraph (b) of the definition unused TFSA contribution room: the positive or negative amount A + B + C - D. A is the individual's unused TFSA contribution room at the end of the preceding calendar year. B is the total of distributions made in the preceding calendar year under a TFSA of which the individual was the holder, other than a qualifying transfer or a specified distribution. C is the TFSA dollar limit for the year if at any time in the year the individual is 18 years of age or older and resident in Canada, and nil in any other case. D is the total of contributions made under a TFSA by the individual in the year, other than a qualifying transfer or an exempt contribution. The result is not floored; it may be negative. The condition on C is carried in the variable's definition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_1_UTCR_B, and_assoc]

end rule_ITA_207_01_1_UTCR_B

namespace rule_ITA_207_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of section 207.01, income includes dividends described in section 83." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_2, and_assoc]

end rule_ITA_207_01_2

namespace rule_ITA_207_01_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the survivor of an individual who held a TFSA" = true ∧
    x.premise "The individual's survivor becomes the holder of a TFSA as a consequence of the individual's death" = true ∧
    x.premise "Immediately before the individual's death, the individual had an excess TFSA amount" = true ∧
    x.defeats "207.01(1)" = false ∧
    x.candidate "If an individual's survivor becomes the holder of a TFSA as a consequence of the individual's death and, immediately before the death, the individual had an excess TFSA amount, the survivor is deemed to have made, at the beginning of the month following the death, a contribution under a TFSA equal to the amount, if any, by which that excess TFSA amount exceeds the total fair market value immediately before the death of all property held in connection with arrangements that ceased, because of the death, to be TFSAs. The deeming does not apply for the purposes of the definition exempt contribution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_3, and_assoc]

end rule_ITA_207_01_3

namespace rule_ITA_207_01_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) corporation: the individual would at that time be a specified shareholder, as read in the stated way" = true ∧
    x.premise "(b) partnership: the individual, alone or with non-arm's-length persons and partnerships, holds interests with a fair market value of 10% or more of all members' interests" = true ∧
    x.premise "(c) trust: the individual, alone or with non-arm's-length persons and partnerships, holds interests as a beneficiary (as defined in subsection 108(1)) with a fair market value of 10% or more of all beneficiaries' interests" = true ∧
    x.candidate "An individual has a significant interest in a corporation, partnership or trust at any time if (a) for a corporation, the individual would at that time be a specified shareholder, reading the words in a taxation year and at any time in the year in the definition specified shareholder in subsection 248(1) as at any time and at that time; (b) for a partnership, the individual, alone or with persons and partnerships not dealing at arm's length with the individual, holds interests as a member with a fair market value of 10% or more of the fair market value of the interests of all members; and (c) for a trust, the individual, alone or with such persons and partnerships, holds interests as a beneficiary (as defined in subsection 108(1)) with a fair market value of 10% or more of the fair market value of the interests of all beneficiaries." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_4, and_assoc]

end rule_ITA_207_01_4

namespace rule_ITA_207_01_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the issuer, carrier or promoter of a registered plan" = true ∧
    x.performed "The issuer, carrier or promoter of a registered plan must exercise the care, diligence and skill of a reasonably prudent person to minimize the possibility that a trust governed by the plan holds a non-qualified investment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_5, and_assoc]

end rule_ITA_207_01_5

namespace rule_ITA_207_01_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered plan" = true ∧
    x.premise "A property held by a trust governed by a registered plan becomes, or ceases to be, a prohibited investment or non-qualified investment for the trust" = true ∧
    x.candidate "If, at any time, a property held by a trust governed by a registered plan becomes, or ceases to be, a prohibited investment or non-qualified investment for the trust, the trust is deemed to have disposed of the property immediately before that time for proceeds of disposition equal to its fair market value at that time, and to have reacquired it at that time at a cost equal to that fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_6, and_assoc]

end rule_ITA_207_01_6

namespace rule_ITA_207_01_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered plan (other than a TFSA)" = true ∧
    x.premise "The adjusted cost base is computed for a trust governed by a registered plan other than a TFSA" = true ∧
    x.premise "The property is a transitional prohibited property for the trust" = true ∧
    x.premise "(a) RRIF or RRSP: fair market value at the end of March 22, 2011; (b) RDSP or RESP: fair market value at the end of March 22, 2017" = true ∧
    x.candidate "For computing the adjusted cost base to a trust governed by a registered plan (other than a TFSA) of a property that is a transitional prohibited property for the trust, the cost of the property to the trust, until it is disposed of, is deemed to equal its fair market value (a) at the end of March 22, 2011 for a RRIF or RRSP, and (b) at the end of March 22, 2017 for a RDSP or RESP." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_7, and_assoc]

end rule_ITA_207_01_7

namespace rule_ITA_207_01_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a controlling individual of a registered plan (other than a TFSA)" = true ∧
    x.premise "(a) the property would, in the absence of subsection (9), have ceased at any time (the relevant time) to be a prohibited investment for a trust governed by a registered plan (other than a TFSA) of a controlling individual" = true ∧
    x.premise "(b) the property is a transitional prohibited property for the trust immediately before the relevant time" = true ∧
    x.premise "(c) in the case of a property held under a RRIF or RRSP, the controlling individual elected under subsection 207.05(4) [EN text provisionally encoded; official FR reads \"dans le cas d’un bien détenu par un REEE ou un REEI\" (RESP or RDSP) — see statement R. v. Daoust note]" = true ∧
    x.premise "(d) the controlling individual elects in prescribed form that subsection (9) apply in respect of the property, and the election is filed with the Minister on or before the day that is 90 days after the end of the taxation year of the controlling individual that includes the relevant time" = true ∧
    x.defeats "207.01(9)" = false ∧
    x.candidate "Subsection (9) applies in respect of a property if (a) the property would, in the absence of subsection (9), have ceased at any time (the relevant time) to be a prohibited investment for a trust governed by a registered plan (other than a TFSA) of a controlling individual; (b) the property is a transitional prohibited property for the trust immediately before the relevant time; (c) for a property held under a RRIF or RRSP, the controlling individual elected under subsection 207.05(4); and (d) the controlling individual elects in prescribed form that subsection (9) apply in respect of the property and the election is filed with the Minister on or before the day that is 90 days after the end of the controlling individual's taxation year that includes the relevant time. Bilingual divergence (R. v. Daoust escalation) in para. (c): EN reads \"in the case of a property held under a RRIF or RRSP\" (registered retirement income fund or registered retirement savings plan), whereas official FR I-3.3.xml names disjoint plan types (RESP or RDSP): \"dans le cas d’un bien détenu par un REEE ou un REEI\". EN is provisionally encoded pending Daoust resolution because s. 207.05(4) applies in both EN (\"RRIF or RRSP\") and FR (\"FERR ou un REER\") solely to a RRIF or RRSP." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_8, and_assoc]

end rule_ITA_207_01_8

namespace rule_ITA_207_01_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection (9) applies in respect of the property under subsection (8)" = true ∧
    x.candidate "If this subsection applies in respect of a property, the property is deemed to be a prohibited investment at and after the relevant time for every trust governed by a registered plan (other than a TFSA) of the controlling individual referred to in paragraph (8)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_9, and_assoc]

end rule_ITA_207_01_9

namespace rule_ITA_207_01_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a transferor and the transferor's spouse or common-law partner or former spouse or common-law partner" = true ∧
    x.premise "(a) the property is transferred by a trust governed by a RRIF or RRSP of the transferor under paragraph 146(16)(b) or subsection 146.3(14) to a trust governed by a RRIF or RRSP of which the transferor's spouse or common-law partner or former spouse or common-law partner is the controlling individual" = true ∧
    x.premise "(b) the property is a prohibited investment, and a transitional prohibited property, for the transferor trust immediately before the transfer time" = true ∧
    x.premise "(c) the transferor elected under subsection 207.05(4)" = true ∧
    x.premise "(d) the transferor and the recipient (or, on the transferor's death, the legal representative and the recipient) jointly elect in prescribed form that subsection (11) apply, filed on or before the day that is 90 days after the end of the stated taxation year" = true ∧
    x.premise "(e) a designated amount is designated on the form that is not less than the adjusted cost base to the transferor trust immediately before the transfer time and does not exceed the greater of that amount and the fair market value of the property at the transfer time" = true ∧
    x.defeats "207.01(11)" = false ∧
    x.candidate "Subsection (11) applies in respect of a property if (a) the property is transferred at any time (the transfer time) by a trust governed by a RRIF or RRSP of a controlling individual (the transferor) under paragraph 146(16)(b) or subsection 146.3(14) to a trust governed by a RRIF or RRSP of which the transferor's spouse or common-law partner or former spouse or common-law partner (the recipient) is the controlling individual; (b) the property is a prohibited investment, and a transitional prohibited property, for the transferor trust immediately before the transfer time; (c) the transferor elected under subsection 207.05(4); (d) the transferor and the recipient (or, where the property is transferred as a consequence of the transferor's death, the transferor's legal representative and the recipient) jointly elect in prescribed form that subsection (11) apply, filed with the Minister on or before the day that is 90 days after the end of the recipient's taxation year that includes the transfer time (death case) or the transferor's taxation year that includes the transfer time (any other case); and (e) an amount (the designated amount) is designated on that form that is not less than the adjusted cost base to the transferor trust immediately before the transfer time and does not exceed the greater of that amount and the fair market value of the property at the transfer time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_10, and_assoc]

end rule_ITA_207_01_10

namespace rule_ITA_207_01_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection (11) applies in respect of the property under subsection (10)" = true ∧
    x.premise "(b) applies only where the property would not otherwise be a prohibited investment for the recipient trust immediately after the transfer time" = true ∧
    x.candidate "If this subsection applies in respect of a property, (a) the property is deemed to be, at and after the transfer time, a property held on March 22, 2011 by a trust governed by a RRIF or RRSP of the recipient and a prohibited investment for the trust on March 23, 2011; (b) where the property would not otherwise be a prohibited investment for the recipient trust immediately after the transfer time, it is deemed to be a prohibited investment at and after the transfer time for every trust governed by a RRIF or RRSP of the recipient; (c) the recipient is deemed to have elected under subsection 207.05(4); and (d) notwithstanding any other provision of the Act, the designated amount is deemed to be the proceeds of disposition to the transferor trust from the transfer in paragraph (10)(a) and the cost of the property to a trust governed by a RRIF or RRSP of the recipient until the property is disposed of by the trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_11, and_assoc]

end rule_ITA_207_01_11

namespace rule_ITA_207_01_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust governed by a registered plan (other than a TFSA) of a controlling individual" = true ∧
    x.premise "The property is not money" = true ∧
    x.premise "(a) the property is acquired at any time (the exchange time) by a trust (the exchanging trust) governed by a registered plan (other than a TFSA) of a controlling individual in exchange for another property (the exchanged property) in a transaction to which any of section 51, subsection 85(1) and sections 85.1, 86 and 87 apply" = true ∧
    x.premise "(b) the exchanged property is a prohibited investment, and a transitional prohibited property, for the exchanging trust immediately before the exchange time" = true ∧
    x.premise "(c) the property is, or would be if subsection 4900(14) of the Income Tax Regulations were read without reference to its paragraph (b), a qualified investment for the exchanging trust immediately after the exchange time" = true ∧
    x.premise "(d) in the case of a property held under a RRIF or RRSP, the controlling individual elected under subsection 207.05(4) [EN text provisionally encoded; official FR reads \"dans le cas d’un bien détenu par un REEE ou un REEI\" (RESP or RDSP) — see statement R. v. Daoust note]" = true ∧
    x.defeats "207.01(13)" = false ∧
    x.candidate "Subsection (13) applies in respect of a property other than money if (a) the property is acquired at any time (the exchange time) by a trust (the exchanging trust) governed by a registered plan (other than a TFSA) of a controlling individual in exchange for another property (the exchanged property) in a transaction to which any of section 51, subsection 85(1) and sections 85.1, 86 and 87 apply; (b) the exchanged property is a prohibited investment, and a transitional prohibited property, for the exchanging trust immediately before the exchange time; (c) the property is, or would be if subsection 4900(14) of the Income Tax Regulations were read without reference to its paragraph (b), a qualified investment for the exchanging trust immediately after the exchange time; and (d) for a property held under a RRIF or RRSP, the controlling individual elected under subsection 207.05(4). Bilingual divergence (R. v. Daoust escalation) in para. (d): EN reads \"in the case of a property held under a RRIF or RRSP\" (registered retirement income fund or registered retirement savings plan), whereas official FR I-3.3.xml names disjoint plan types (RESP or RDSP): \"dans le cas d’un bien détenu par un REEE ou un REEI\". EN is provisionally encoded pending Daoust resolution because s. 207.05(4) applies in both EN (\"RRIF or RRSP\") and FR (\"FERR ou un REER\") solely to a RRIF or RRSP." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_12, and_assoc]

end rule_ITA_207_01_12

namespace rule_ITA_207_01_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection (13) applies in respect of the property under subsection (12)" = true ∧
    x.premise "(b) applies only where the property would not otherwise be a prohibited investment for the exchanging trust immediately after the exchange time" = true ∧
    x.defeats "207.01(7)" = false ∧
    x.candidate "If this subsection applies in respect of a property, (a) other than for the purposes of subsection (7), the property is deemed to be, at and after the exchange time, a property that (i) for a trust governed by a RRIF or RRSP, was held on March 22, 2011 by a trust governed by a RRIF or RRSP of the controlling individual referred to in subsection (12) and was a prohibited investment for the trust on March 23, 2011, and (ii) for a trust governed by a RDSP or RESP, was held on March 22, 2017 by a trust governed by a RDSP or RESP of that controlling individual and was a prohibited investment for the trust on March 23, 2017; and (b) if the property would not otherwise be a prohibited investment for the exchanging trust immediately after the exchange time, it is deemed to be a prohibited investment at and after the exchange time for every trust governed by a registered plan (other than a TFSA) of the controlling individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_01_13, and_assoc]

end rule_ITA_207_01_13

namespace rule_ITA_207_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "At any time in a calendar month, the individual has an excess TFSA amount" = true ∧
    x.performed "An individual who has an excess TFSA amount at any time in a calendar month must pay, for that month, a tax equal to 1% of the highest excess TFSA amount in the month." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_02, and_assoc]

end rule_ITA_207_02

namespace rule_ITA_207_021

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_021 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "At any time in a calendar month, the individual has an excess FHSA amount" = true ∧
    x.performed "An individual who has an excess FHSA amount at any time in a calendar month must pay, for that month, a tax equal to 1% of the highest excess FHSA amount in the month." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_021, and_assoc]

end rule_ITA_207_021

namespace rule_ITA_207_022

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_022 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the survivor of an individual who held a FHSA" = true ∧
    x.premise "The individual's survivor becomes the holder of a FHSA as a consequence of the individual's death" = true ∧
    x.premise "Immediately before the individual's death, the individual had an excess FHSA amount" = true ∧
    x.candidate "If an individual's survivor becomes the holder of a FHSA as a consequence of the individual's death and, immediately before the death, the individual had an excess FHSA amount, the survivor is deemed to have made, at the beginning of the month following the death, a contribution under a FHSA equal to the amount, if any, by which that excess FHSA amount exceeds the total fair market value immediately before the death of all property held under the FHSAs of the individual (other than a FHSA in respect of which the survivor became the successor holder as a consequence of the death)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_022, and_assoc]

end rule_ITA_207_022

namespace rule_ITA_207_03

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_03 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident individual who makes a contribution under a TFSA" = true ∧
    x.premise "At a particular time, a non-resident individual makes a contribution under a TFSA" = true ∧
    x.premise "The contribution is not a qualifying transfer or an exempt contribution" = true ∧
    x.premise "The tax is payable in respect of each month that ends after the particular time and before the earlier of the time in paragraph (a) and the time in paragraph (b)" = true ∧
    x.performed "A non-resident individual who makes a contribution under a TFSA (other than a qualifying transfer or an exempt contribution) must pay a tax equal to 1% of the amount of the contribution for each month that ends after the time of the contribution and before the earlier of (a) the first time after the contribution at which its amount is equalled or exceeded by the total of distributions made after the contribution under a TFSA of which the individual is the holder and designated by the individual in the prescribed manner as in connection with that contribution and no other; and (b) the time at which the individual becomes resident in Canada." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_03, and_assoc]

end rule_ITA_207_03

namespace rule_ITA_207_04_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the controlling individual of a registered plan that governs a trust" = true ∧
    x.premise "At any time in the year, the trust acquires property that is a prohibited investment, or a non-qualified investment, for the trust" = true ∧
    x.performed "The controlling individual of a registered plan that governs a trust must pay tax under Part XI.01 for a calendar year if, at any time in the year, the trust acquires property that is a prohibited investment, or a non-qualified investment, for the trust. The amount is set by subsection (2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_1, and_assoc]

end rule_ITA_207_04_1

namespace rule_ITA_207_04_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the controlling individual of a registered plan that governs a trust" = true ∧
    x.premise "The property is described in subsection 207.04(1)" = true ∧
    x.candidate "The amount of tax payable in respect of each property described in subsection (1) is 50% of the fair market value of the property at the time the trust acquires it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_2, and_assoc]

end rule_ITA_207_04_2

namespace rule_ITA_207_04_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A trust governed by a registered plan holds property at any time that is, for the trust, both a prohibited investment and a non-qualified investment" = true ∧
    x.candidate "For the purposes of section 207.04 and subsections 146(10.1), 146.1(5), 146.2(6), 146.3(9), 146.4(5), 146.6(3) and 207.01(6), if a trust governed by a registered plan holds property at any time that is, for the trust, both a prohibited investment and a non-qualified investment, the property is deemed at that time not to be a non-qualified investment, but remains a prohibited investment, for the trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_3, and_assoc]

end rule_ITA_207_04_3

namespace rule_ITA_207_04_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the controlling individual of a registered plan" = true ∧
    x.premise "In a calendar year a trust governed by a registered plan disposes of a property in respect of which tax is imposed under subsection 207.04(1) on the controlling individual" = true ∧
    x.premise "(a) the refund equals the amount of the tax so imposed, except where paragraph (b) applies" = true ∧
    x.premise "(b)(i) the refund is nil if it is reasonable to consider that the controlling individual knew, or ought to have known, at the time the trust acquired the property, that it was, or would become, a property described in subsection (1)" = true ∧
    x.premise "(b)(ii) the refund is nil if the property is not disposed of by the trust before the end of the calendar year following the calendar year in which the tax arose, or any later time that the Minister considers reasonable" = true ∧
    x.defeats "207.04(4)(b)" = false ∧
    x.invoked "If in a calendar year a trust governed by a registered plan disposes of a property in respect of which tax is imposed under subsection (1) on the controlling individual, the controlling individual is entitled to a refund for the year equal to (a) except where paragraph (b) applies, the amount of the tax so imposed; or (b) nil, (i) if it is reasonable to consider that the controlling individual knew, or ought to have known, when the trust acquired the property, that it was or would become a property described in subsection (1), or (ii) if the property is not disposed of by the trust before the end of the calendar year following the year in which the tax arose, or any later time the Minister considers reasonable. The computation turns on which branch applies and is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_4, and_assoc]

end rule_ITA_207_04_4

namespace rule_ITA_207_04_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "persons entitled to a refund under subsection 207.04(4)" = true ∧
    x.premise "More than one person is entitled to a refund under subsection (4) for a calendar year in respect of the disposition of a property" = true ∧
    x.performed "If more than one person is entitled to a refund under subsection (4) for a calendar year in respect of the disposition of a property, the total of all amounts refundable must not exceed the amount that would be refundable to any one of those persons if that person were the only person entitled. The Minister's power to fix the portions if the persons cannot agree is carried in rule ITA-207.04-5-B." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_5, and_assoc]

end rule_ITA_207_04_5

namespace rule_ITA_207_04_5_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_5_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The persons entitled to a refund cannot agree as to what portion of the refund each can claim" = true ∧
    x.invoked "If the persons entitled to a refund under subsection (4) cannot agree as to what portion of the refund each can claim, the Minister may fix the portions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_5_B, and_assoc]

end rule_ITA_207_04_5_B

namespace rule_ITA_207_04_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "each holder of a RDSP or subscriber of a RESP" = true ∧
    x.premise "The person is a holder of a RDSP or a subscriber of a RESP at the time tax is imposed under subsection 207.04(1) in connection with the plan" = true ∧
    x.performed "Each person who is a holder of a RDSP or a subscriber of a RESP at the time that tax is imposed under subsection (1) in connection with the plan is jointly and severally, or solidarily, liable to pay the tax." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_6, and_assoc]

end rule_ITA_207_04_6

namespace rule_ITA_207_04_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the security lent or transferred is described in paragraph (d) of the definition qualified investment in section 204" = true ∧
    x.premise "(b) the lender under the arrangement is the trust" = true ∧
    x.premise "(c) the borrower is a registered securities dealer resident in Canada" = true ∧
    x.premise "(d) it is reasonable to conclude that the controlling individual neither knew nor ought to have known that the security (or substituted property) would be received, while lent or transferred, by a person who does not deal at arm's length with the controlling individual" = true ∧
    x.premise "(e) the trust has a right to require the borrower to transfer or return an identical security at any time throughout the period described in paragraph (c) of the definition securities lending arrangement in subsection 260(1)" = true ∧
    x.premise "(f) property described in paragraph (a) or (b) of the definition qualified investment in section 204, of equivalent value, is held in trust for the lender and is to be distributed to the lender if an identical security is not transferred or returned" = true ∧
    x.premise "(g) the controlling individual is provided written disclosure of the arrangement and consents before it is entered into" = true ∧
    x.candidate "For the purposes of section 207.04 and subsections 146(10.1), 146.1(5), 146.2(6), 146.3(9), 146.4(5) and 146.6(3), a right received by a lender under a securities lending arrangement is deemed not to be a non-qualified investment for a trust if (a) the security lent or transferred is described in paragraph (d) of the definition qualified investment in section 204; (b) the lender is the trust; (c) the borrower is a registered securities dealer resident in Canada; (d) it is reasonable to conclude that the controlling individual neither knew nor ought to have known that the security (or substituted property) would be received, while lent or transferred, by a person who does not deal at arm's length with the controlling individual; (e) the trust has a right to require the borrower to transfer or return an identical security at any time throughout the period described in paragraph (c) of the definition securities lending arrangement in subsection 260(1); (f) property described in paragraph (a) or (b) of the definition qualified investment in section 204, of equivalent value, is held in trust for the lender and is to be distributed to it if an identical security is not transferred or returned; and (g) the controlling individual is given written disclosure of the arrangement and consents before it is entered into." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_04_7, and_assoc]

end rule_ITA_207_04_7

namespace rule_ITA_207_05_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person liable under subsection 207.05(3)" = true ∧
    x.premise "In the year, an advantage in relation to a registered plan is extended to, or is received or receivable by, the controlling individual, a trust governed by the plan, or any other person who does not deal at arm's length with the controlling individual" = true ∧
    x.performed "Tax is payable under Part XI.01 for a calendar year if, in the year, an advantage in relation to a registered plan is extended to, or is received or receivable by, the controlling individual of the plan, a trust governed by the plan, or any other person who does not deal at arm's length with the controlling individual. Subsection (2) sets the amount and subsection (3) names who is liable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_1, and_assoc]

end rule_ITA_207_05_1

namespace rule_ITA_207_05_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) in the case of a benefit, the fair market value of the benefit" = true ∧
    x.premise "(b) in the case of a loan or an indebtedness, the amount of the loan or indebtedness" = true ∧
    x.premise "(c) in the case of a registered plan strip, the amount of the registered plan strip" = true ∧
    x.candidate "The amount of tax payable in respect of an advantage described in subsection (1) is (a) for a benefit, the fair market value of the benefit; (b) for a loan or an indebtedness, the amount of the loan or indebtedness; and (c) for a registered plan strip, the amount of the registered plan strip. Each case has its own rule below; the choice between them depends on the kind of advantage and is carried in prose. The computation is carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2, and_assoc]

end rule_ITA_207_05_2

namespace rule_ITA_207_05_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The advantage is a benefit" = true ∧
    x.candidate "Where the advantage is a benefit, the tax payable is the fair market value of the benefit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2_A, and_assoc]

end rule_ITA_207_05_2_A

namespace rule_ITA_207_05_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The advantage is a loan or an indebtedness" = true ∧
    x.candidate "Where the advantage is a loan or an indebtedness, the tax payable is the amount of the loan or indebtedness." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2_B, and_assoc]

end rule_ITA_207_05_2_B

namespace rule_ITA_207_05_2_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The advantage is a registered plan strip" = true ∧
    x.candidate "Where the advantage is a registered plan strip, the tax payable is the amount of the registered plan strip." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_2_C, and_assoc]

end rule_ITA_207_05_2_C

namespace rule_ITA_207_05_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "each controlling individual of a registered plan; the issuer, carrier or promoter" = true ∧
    x.premise "Tax is imposed under subsection 207.05(1) in connection with the registered plan" = true ∧
    x.premise "If the advantage is extended by the issuer, carrier or promoter of the plan, or by a person with whom the issuer, carrier or promoter is not dealing at arm's length, the issuer, carrier or promoter is liable and the controlling individual is not" = true ∧
    x.defeats "the joint and several liability of the controlling individual" = false ∧
    x.performed "Each controlling individual of a registered plan in connection with which tax is imposed under subsection (1) is jointly and severally, or solidarily, liable to pay the tax. If the advantage is extended by the issuer, carrier or promoter of the plan, or by a person with whom the issuer, carrier or promoter is not dealing at arm's length, the issuer, carrier or promoter, and not the controlling individual, is liable to pay the tax." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_3, and_assoc]

end rule_ITA_207_05_3

namespace rule_ITA_207_05_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who elects in prescribed form before March 2, 2013" = true ∧
    x.premise "The individual elects before March 2, 2013 in prescribed form" = true ∧
    x.premise "The advantage is an amount included in the calculation of the individual's transitional prohibited investment benefit for a taxation year" = true ∧
    x.premise "(a) the transitional prohibited investment benefit is paid to the individual, from a RRIF or RRSP of the individual, on or before the later of April 2, 2013 and the day that is 90 days after the end of the taxation year" = true ∧
    x.premise "(b) it is not paid by way of transfer to another RRIF or RRSP of the individual" = true ∧
    x.defeats "207.05(1)" = false ∧
    x.candidate "If an individual so elects before March 2, 2013 in prescribed form, subsection (1) does not apply in respect of any advantage that is an amount included in the calculation of the individual's transitional prohibited investment benefit for a taxation year, provided the benefit (a) is paid to the individual from a RRIF or RRSP of the individual on or before the later of April 2, 2013 and the day that is 90 days after the end of the taxation year; and (b) is not paid by way of transfer to another RRIF or RRSP of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_05_4, and_assoc]

end rule_ITA_207_05_4

namespace rule_ITA_207_06_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual would otherwise be liable to pay tax because of section 207.02 or 207.03" = true ∧
    x.premise "(a) the individual establishes to the satisfaction of the Minister that the liability arose as a consequence of a reasonable error" = true ∧
    x.premise "(b) one or more distributions are made without delay under a TFSA of which the individual is the holder, the total of which is not less than the total of the amount in respect of which the individual would otherwise be liable to pay the tax and the income (including a capital gain) reasonably attributable, directly or indirectly, to that amount" = true ∧
    x.invoked "If an individual would otherwise be liable to pay tax under Part XI.01 because of section 207.02 or 207.03, the Minister may waive or cancel all or part of the liability if (a) the individual establishes to the Minister's satisfaction that the liability arose as a consequence of a reasonable error; and (b) one or more distributions are made without delay under a TFSA of which the individual is the holder, totalling not less than the amount on which the tax would otherwise be payable plus income (including a capital gain) reasonably attributable, directly or indirectly, to that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_1, and_assoc]

end rule_ITA_207_06_1

namespace rule_ITA_207_06_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person would otherwise be liable to pay tax because of subsection 207.04(1) or section 207.05" = true ∧
    x.premise "The Minister considers it just and equitable to waive or cancel the liability having regard to all the circumstances, including the matters in paragraphs (a) to (c)" = true ∧
    x.invoked "If a person would otherwise be liable to pay tax under Part XI.01 because of subsection 207.04(1) or section 207.05, the Minister may waive or cancel all or part of the liability where the Minister considers it just and equitable to do so having regard to all the circumstances, including (a) whether the tax arose as a consequence of reasonable error; (b) the extent to which the transaction or series of transactions that gave rise to the tax also gave rise to another tax under the Act; and (c) the extent to which payments have been made from the person's registered plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_2, and_assoc]

end rule_ITA_207_06_2

namespace rule_ITA_207_06_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The individual would otherwise be liable to pay tax under section 207.021" = true ∧
    x.premise "(a) the individual establishes to the satisfaction of the Minister that the liability arose as a consequence of a reasonable error" = true ∧
    x.premise "(b) one or more distributions are made without delay under a FHSA of which the individual is the holder, the total of which is not less than the total of the amount in respect of which the individual would otherwise be liable to pay tax and the income (including any capital gain) reasonably attributable, directly or indirectly, to that amount" = true ∧
    x.invoked "If an individual would otherwise be liable to pay tax under section 207.021, the Minister may waive or cancel all or part of the liability if (a) the individual establishes to the Minister's satisfaction that the liability arose as a consequence of a reasonable error; and (b) one or more distributions are made without delay under a FHSA of which the individual is the holder, totalling not less than the amount on which the tax would otherwise be payable plus income (including any capital gain) reasonably attributable, directly or indirectly, to that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_3, and_assoc]

end rule_ITA_207_06_3

namespace rule_ITA_207_06_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister notifies the controlling individual of a registered plan" = true ∧
    x.premise "The payment is made within 90 days of receipt of the notice and is not less than the amount of specified non-qualified investment income in respect of the plan" = true ∧
    x.invoked "The Minister may notify the controlling individual of a registered plan that the controlling individual must cause a payment to be made from the plan to the controlling individual within 90 days of receipt of the notice, in an amount not less than the amount of specified non-qualified investment income in respect of the plan." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_06_4, and_assoc]

end rule_ITA_207_06_4

namespace rule_ITA_207_061

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_061 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a holder of a TFSA" = true ∧
    x.premise "The portion is of a distribution made in the year" = true ∧
    x.premise "The portion is described in subparagraph (a)(ii) of the definition specified distribution in subsection 207.01(1) or in subparagraph 207.06(1)(b)(ii), or is specified by the Minister as part of an agreement to waive or cancel a liability for tax under this Part" = true ∧
    x.performed "A holder of a TFSA must include in computing the holder's income for a taxation year under Part I any portion of a distribution made in the year that is described in subparagraph (a)(ii) of the definition specified distribution in subsection 207.01(1) or in subparagraph 207.06(1)(b)(ii), or that is specified by the Minister as part of an agreement to waive or cancel a liability for tax under Part XI.01." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_061, and_assoc]

end rule_ITA_207_061

namespace rule_ITA_207_062

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_062 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual liable to tax under section 207.05 and under section 207.02 or 207.03" = true ∧
    x.premise "The individual is liable to pay tax under section 207.05 and under section 207.02 or 207.03 in respect of the same contribution for the same calendar year" = true ∧
    x.candidate "If an individual is liable to pay tax under section 207.05 and under section 207.02 or 207.03 in respect of the same contribution for the same calendar year, the tax payable under section 207.05 for the year is reduced by the amount of the tax payable under section 207.02 or 207.03, as the case may be, for the year. The text does not floor the result at zero." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_062, and_assoc]

end rule_ITA_207_062

namespace rule_ITA_207_07_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable to pay tax under Part XI.01" = true ∧
    x.premise "The person is liable to pay tax under this Part for all or any part of a calendar year" = true ∧
    x.premise "(a) the person files the return before July of the following calendar year, in prescribed form and containing prescribed information including an estimate of the tax payable and an estimate of the allowable refund, if any" = true ∧
    x.premise "(b) the person pays the amount, if any, by which the tax payable exceeds the allowable refund before July of the following calendar year" = true ∧
    x.performed "A person who is liable to pay tax under Part XI.01 for all or any part of a calendar year must, before July of the following calendar year, (a) file with the Minister a return for the year in prescribed form containing prescribed information including an estimate of the tax payable under the Part and an estimate of the person's allowable refund, if any; and (b) pay to the Receiver General the amount, if any, by which the tax payable under the Part for the year exceeds the person's allowable refund for the year. The payment in paragraph (b) is typed in rule ITA-207.07-1-B." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_1, and_assoc]

end rule_ITA_207_07_1

namespace rule_ITA_207_07_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable to pay tax under Part XI.01" = true ∧
    x.premise "The person is liable to pay tax under this Part for all or any part of a calendar year" = true ∧
    x.premise "The payment is made before July of the following calendar year" = true ∧
    x.performed "Before July of the following calendar year, the person pays to the Receiver General the amount, if any, by which the person's tax payable under Part XI.01 in respect of the year exceeds the person's allowable refund, if any, for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_1_B, and_assoc]

end rule_ITA_207_07_1_B

namespace rule_ITA_207_07_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "holders of a RDSP or subscribers of a RESP who are jointly liable" = true ∧
    x.premise "Two or more holders of a RDSP, or two or more subscribers of a RESP, are jointly and severally, or solidarily, liable with each other to pay tax under this Part for a calendar year in connection with the plan" = true ∧
    x.candidate "If two or more holders of a RDSP, or two or more subscribers of a RESP, are jointly and severally, or solidarily, liable with each other to pay tax under Part XI.01 for a calendar year in connection with the plan, (a) a payment by any of them on account of that liability discharges the joint liability to the extent of the payment; and (b) a return filed by one of them as required for the year is deemed to have been filed by each other holder, or each other subscriber, in respect of the joint liability to which the return relates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_1_1, and_assoc]

end rule_ITA_207_07_1_1

namespace rule_ITA_207_07_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person has filed a return under this Part for a calendar year within three years after the end of the year" = true ∧
    x.premise "The refund is made on sending the notice of assessment for the year, without application, to the extent the allowable refund was not applied against the tax payable under paragraph 207.07(1)(b)" = true ∧
    x.invoked "If a person has filed a return under Part XI.01 for a calendar year within three years after the end of the year, the Minister may, on sending the notice of assessment for the year, refund without application any allowable refund of the person for the year, to the extent that it was not applied against the person's tax payable under paragraph (1)(b). The Minister's duty to refund on written application is carried in rule ITA-207.07-2-B." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_2, and_assoc]

end rule_ITA_207_07_2

namespace rule_ITA_207_07_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The person has filed a return under this Part for a calendar year within three years after the end of the year" = true ∧
    x.premise "The person has applied in writing within three years after the sending of an original notice of assessment for the year" = true ∧
    x.performed "The Minister must, with all due dispatch, make the refund referred to in paragraph (a) after sending the notice of assessment if the person has made written application for it within three years after the sending of an original notice of assessment for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_2_B, and_assoc]

end rule_ITA_207_07_2_B

namespace rule_ITA_207_07_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies to Part XI.01 with any modifications that the circumstances require" = true ∧
    x.candidate "Subsections 150(2) and (3), sections 152 and 158 to 167 and Division J of Part I apply to Part XI.01 with any modifications that the circumstances require. The provision extends other rules to this Part; it is carried as an applicationGate, and the extended rules are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.RegisteredPlans.rule_ITA_207_07_3, and_assoc]

end rule_ITA_207_07_3

end CaLaw.Semantics.NextOtherRegisteredPlans
