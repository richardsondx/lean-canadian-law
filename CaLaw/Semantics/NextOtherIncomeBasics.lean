import CaLaw.Rules.IncomeBasics
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherIncomeBasics
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_248_ER

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_248_ER.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_248_ER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the relocation enables the taxpayer to carry on a business, be employed, or attend a post-secondary program full-time, at the new work location" = true ∧
    x.premise "the taxpayer ordinarily resided at the old residence before, and at the new residence after, the relocation" = true ∧
    x.premise "except if the taxpayer is absent from but resident in Canada, both the old residence and the new residence are in Canada" = true ∧
    x.premise "the distance between the old residence and the new work location is not less than 40 kilometres greater than the distance between the new residence and the new work location" = true ∧
    x.candidate "“eligible relocation” means a relocation of a taxpayer in respect of which: (a) the relocation occurs to enable the taxpayer to carry on a business or to be employed at a location in Canada (the new work location), or to be a student in full-time attendance enrolled in a program at a post-secondary level at a location of a university, college or other educational institution (the new work location); (b) the taxpayer ordinarily resided before the relocation at an old residence; (c) except if the taxpayer is absent from but resident in Canada, both the old residence and the new residence are in Canada; and (d) the distance between the old residence and the new work location is not less than 40 kilometres greater than the distance between the new residence and the new work location." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_248_ER, and_assoc]

end rule_ITA_248_ER

namespace rule_ITA_248_EMPL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_248_EMPL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“employment” means the position of an individual in the service of some other person (including Her Majesty or a foreign state or sovereign), and “servant” or “employee” means a person holding such a position." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_248_EMPL, and_assoc]

end rule_ITA_248_EMPL

namespace rule_ITA_248_OFFICE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_248_OFFICE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "“office” means the position of an individual entitling the individual to a fixed or ascertainable stipend or remuneration, and includes a judicial office, the office of a minister of the Crown, the office of a member of the Senate or House of Commons of Canada, a member of a legislative assembly or a member of a legislative or executive council and any other office, the incumbent of which is elected by popular vote or is elected or appointed in a representative capacity, and also includes the position of a corporation director; and “officer” means a person holding such an office." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_248_OFFICE, and_assoc]

end rule_ITA_248_OFFICE

namespace rule_ITA_7_7_QP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_7_QP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 7 (and the other provisions the subsection names), “qualifying person” means a corporation or a mutual fund trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_7_QP, and_assoc]

end rule_ITA_7_7_QP

namespace rule_ITA_7_7_SEC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_7_SEC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 7, “security” of a qualifying person means (a) if the person is a corporation, a share of the capital stock of the corporation, and (b) if the person is a mutual fund trust, a unit of the trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_7_SEC, and_assoc]

end rule_ITA_7_7_SEC

namespace rule_ITA_62_3_ME

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_62_3_ME.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_62_3_ME x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (c) meals and lodging period does not exceed 15 days" = true ∧
    x.premise "para. (g) carrying costs capped at the lesser of $5,000 and the expenses for the period the old residence is vacant, unrented and reasonably being sold" = true ∧
    x.candidate "In s. 62(1), “moving expenses” includes expenses incurred as or on account of: (a) travel costs (including a reasonable amount for meals and lodging) in moving the taxpayer and household members from the old residence to the new residence; (b) transporting or storing household effects; (c) meals and lodging near either residence for not more than 15 days; (d) cancelling the lease on the old residence; (e) selling costs for the old residence; (f) where the old residence is sold by the taxpayer or the taxpayer's spouse or common-law partner as a result of the move, the cost to the taxpayer of legal services in respect of the purchase of the new residence and of any tax, fee or duty (other than any goods and services tax or value-added tax) imposed on the transfer or registration of title to the new residence; (g) interest, property taxes, insurance and utilities for the old residence, capped at the lesser of $5,000 and the expenses for the vacant, listed-for-sale period; and (h) revising legal documents, replacing driver's licences and non-commercial vehicle permits (excluding any cost for vehicle insurance), and connecting or disconnecting utilities. For greater certainty, it does not include costs (other than the para. (f) costs) of acquiring the new residence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_62_3_ME, and_assoc]

end rule_ITA_62_3_ME

namespace rule_ITA_63_3_ACCEA

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_3_ACCEA.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_3_ACCEA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "$11,000 tier: the child is a person in respect of whom an amount may be deducted under s. 118.3" = true ∧
    x.premise "$8,000 tier: the child is under 7 years of age at the end of the year" = true ∧
    x.premise "$5,000 tier: any other eligible child" = true ∧
    x.candidate "In s. 63, the “annual child care expense amount” in respect of an eligible child of a taxpayer for a taxation year is (a) $11,000 if the child is a person in respect of whom an amount may be deducted under s. 118.3 in computing a taxpayer's tax payable under this Part for the year, and (b) otherwise (i) $8,000 if the child is under 7 years of age at the end of the year, and (ii) $5,000 in any other case. Section 118.3 (disability amount) is in the non-refundable credits block, not encoded here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_3_ACCEA, and_assoc]

end rule_ITA_63_3_ACCEA

namespace rule_ITA_63_3_CCE

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_3_CCE.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_3_CCE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "services provided in Canada for an eligible child" = true ∧
    x.premise "the purpose test in para. (a): work, business, grant research, or a qualifying school program (at least 3 consecutive weeks; at least 10 hours per week or 12 hours per month on courses)" = true ∧
    x.premise "the provider test in para. (b): resident of Canada, not a parent, supporting person, related person under 18, or s. 118 dependant of the taxpayer or a supporting person" = true ∧
    x.candidate "In s. 63, “child care expense” means an expense incurred in a taxation year to provide child care services in Canada for an eligible child (baby sitting, day nursery, or services at a boarding school or camp), (a) to enable the taxpayer, or the supporting person of the child who resided with the child when the expense was incurred, to work (employment duties, a business carried on alone or as an actively engaged partner), carry on grant-supported research or similar work, or attend a designated educational institution (defined in s. 248(1), not encoded in this block) or secondary school program meeting the duration and hours tests in the definition; and (b) provided by a resident of Canada other than the child's father or mother, a supporting person, a person under 18 related to the taxpayer, or a person in respect of whom s. 118 is deducted by the taxpayer or a supporting person. Boarding school and camp expenses are capped by the periodic amount times weeks attended (para. (c)), and para. (d) provides, for greater certainty, that any expenses described in subsection 118.2(2) and any other expenses that are paid for medical or hospital care, clothing, transportation or education or for board and lodging, except as otherwise expressly provided in this definition, are not child care expenses." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_3_CCE, and_assoc]

end rule_ITA_63_3_CCE

namespace rule_ITA_63_3_EARN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_3_EARN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 63, “earned income” of a taxpayer means the total of (a) all salaries, wages and other remuneration, including gratuities, received by the taxpayer in respect of, in the course of, or because of, offices and employments; (b) all amounts included, or that would but for para. 81(1)(a) or s. 81(4) be included, because of s. 6 or 7 or paras. 56(1)(n), (n.1), (o) or (r), in computing the taxpayer's income; (c) all the taxpayer's incomes (or the amounts that would, but for para. 81(1)(a), be the taxpayer's incomes) from all businesses carried on either alone or as a partner actively engaged in the business; and (d) all amounts received by the taxpayer as, on account of, in lieu of payment of or in satisfaction of, a disability pension under the Canada Pension Plan or a provincial pension plan as defined in s. 3 of that Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_3_EARN, and_assoc]

end rule_ITA_63_3_EARN

namespace rule_ITA_63_3_ELIG

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_3_ELIG.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_3_ELIG x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the child is under 16 years of age at any time during the year, or is dependent and has a mental or physical infirmity" = true ∧
    x.premise "for a para. (b) child, the child's income for the year does not exceed the s. 118(1.1) F amount for the year" = true ∧
    x.candidate "In s. 63, “eligible child” of a taxpayer for a taxation year means (a) a child of the taxpayer or of the taxpayer's spouse or common-law partner, or (b) a child dependent on the taxpayer or the taxpayer's spouse or common-law partner for support whose income for the year does not exceed the amount determined for F in s. 118(1.1) for the year, if at any time during the year the child (c) is under 16 years of age, or (d) is dependent on the taxpayer or the spouse or common-law partner and has a mental or physical infirmity." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_3_ELIG, and_assoc]

end rule_ITA_63_3_ELIG

namespace rule_ITA_63_3_PCCEA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_3_PCCEA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 63, the “periodic child care expense amount” in respect of an eligible child of a taxpayer for a taxation year means 1/40 of the annual child care expense amount in respect of the child for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_3_PCCEA, and_assoc]

end rule_ITA_63_3_PCCEA

namespace rule_ITA_63_3_SUPP

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_3_SUPP.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_3_SUPP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person resided with the taxpayer at any time during the year and at any time within 60 days after the end of the year" = true ∧
    x.candidate "In s. 63, a “supporting person” of an eligible child of a taxpayer for a taxation year means a person, other than the taxpayer, who is (a) a parent of the child, (b) the taxpayer's spouse or common-law partner, or (c) an individual who deducted an amount under s. 118 for the year in respect of the child, if that person resided with the taxpayer at any time during the year and at any time within 60 days after the end of the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_3_SUPP, and_assoc]

end rule_ITA_63_3_SUPP

namespace rule_ITA_3

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_3.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (a) excludes taxable capital gains from the disposition of a property" = true ∧
    x.premise "para. (c) takes the Subdivision E deductions only except to the extent they were taken into account under para. (a)" = true ∧
    x.premise "para. (f): if no amount is determined under para. (d), income for the year is deemed to be zero" = true ∧
    x.candidate "A taxpayer's income for a taxation year for the purposes of Part I is determined by the following rules: (a) determine the total of all amounts each of which is the taxpayer's income for the year (other than a taxable capital gain from the disposition of a property) from a source inside or outside Canada, including income from each office, employment, business and property; (b) determine the amount, if any, by which the total of taxable capital gains (other than from listed personal property) and the taxable net gain from listed personal property exceeds the amount, if any, by which allowable capital losses (other than from listed personal property) exceed allowable business investment losses; (c) determine the amount, if any, by which the para. (a) total plus the para. (b) amount exceeds the deductions permitted by Subdivision E (except to the extent taken into account under para. (a)); (d) determine the amount, if any, by which the para. (c) amount exceeds the total of losses for the year from an office, employment, business or property and allowable business investment losses; (e) where an amount is determined under para. (d), the taxpayer's income for the year is that amount; and (f) in any other case, the taxpayer is deemed to have income for the year of zero. The computation is carried in prose: the para. (b) capital-gains machinery belongs to the capital gains block, and the Subdivision E deductions are the ss. 60 to 66.x provisions, of which this block encodes ss. 60 (in part), 62 and 63." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_3, and_assoc]

end rule_ITA_3

namespace rule_ITA_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.defeats "this Part" = false ∧
    x.candidate "Subject to Part I, a taxpayer's income for a taxation year from an office or employment is the salary, wages and other remuneration, including gratuities, received by the taxpayer in the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_5_1, and_assoc]

end rule_ITA_5_1

namespace rule_ITA_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.candidate "A taxpayer's loss for a taxation year from an office or employment is the amount of the taxpayer's loss, if any, for the year from that source, computed by applying, with such modifications as the circumstances require, the provisions of this Act respecting the computation of income from that source." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_5_2, and_assoc]

end rule_ITA_5_2

namespace rule_ITA_6_1A

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1A.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the benefit is received or enjoyed in the year by the taxpayer or a person not dealing at arm's length with the taxpayer" = true ∧
    x.premise "the benefit is in respect of, in the course of, or by virtue of the office or employment" = true ∧
    x.premise "benefits from the employer's contributions to the listed plans (including a pooled registered pension plan) are excepted" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a year as income from an office or employment the value of board, lodging and other benefits of any kind whatever received or enjoyed by the taxpayer, or by a person who does not deal at arm's length with the taxpayer, in the year in respect of, in the course of, or by virtue of the taxpayer's office or employment, except any benefit derived from the employer's contributions to or under a deferred profit sharing plan, an employee life and health trust, a group sickness or accident insurance plan, a group term life insurance policy, a pooled registered pension plan, a private health services plan, a registered pension plan, or a supplementary unemployment benefit plan (the full excepted list is in the provision), and except the other benefits the paragraph's subparagraphs carve out." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1A, and_assoc]

end rule_ITA_6_1A

namespace rule_ITA_6_1B

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1B.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amount is received in the year as an allowance for personal or living expenses or for any other purpose" = true ∧
    x.premise "the excepted allowances in subparagraphs (i) to (vii.1) are not included" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment all amounts received by the taxpayer in the year as an allowance for personal or living expenses or as an allowance for any other purpose, except the travel, personal or living expense allowances the paragraph excepts (allowances expressly fixed in an Act of Parliament, Treasury Board allowances for Inquiries Act appointments, and the other excepted allowances the paragraph lists, including certain automobile allowances measured on distance travelled)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1B, and_assoc]

end rule_ITA_6_1B

namespace rule_ITA_6_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment director's or other fees received by the taxpayer in the year in respect of, in the course of, or by virtue of an office or employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1C, and_assoc]

end rule_ITA_6_1C

namespace rule_ITA_6_1D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment amounts allocated to the taxpayer in the year by a trustee under an employees profit sharing plan as provided by s. 144 (except s. 144(4)), and amounts required by s. 144(7) to be included in computing the taxpayer's income for the year. Section 144 is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1D, and_assoc]

end rule_ITA_6_1D

namespace rule_ITA_6_1E

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1E.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "an automobile is made available in the year to the taxpayer, or to a particular person who does not deal at arm's length with the taxpayer, by another person (the employer) because of or as a consequence of a previous, current or intended office or employment of the taxpayer" = true ∧
    x.premise "the inclusion is the excess of the reasonable standby charge over amounts paid to the employer in the year for the use of the automobile" = true ∧
    x.premise "the offset in subpara. (ii) counts only amounts other than expenses related to the operation of the automobile" = true ∧
    x.candidate "Where at any time in the year an automobile is made available to the taxpayer, or to a particular person who does not deal at arm's length with the taxpayer, by an employer because of or as a consequence of a previous, current or intended office or employment of the taxpayer, there shall be included the amount, if any, by which a reasonable standby charge for the automobile for the total days it was made available in the year (computed under s. 6(2)) exceeds the total of all amounts, each of which is an amount (other than an expense related to the operation of the automobile) paid in the year by the taxpayer, or the particular person who does not deal at arm's length with the taxpayer, to the employer for the use of the automobile. The standby charge computation itself is encoded at s. 6(2) in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1E, and_assoc]

end rule_ITA_6_1E

namespace rule_ITA_6_1E1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1E1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1E1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the contributions are made in the year by the employer in respect of the taxpayer to a group sickness or accident insurance plan" = true ∧
    x.premise "contributions attributable to para. (f)-taxable benefits are excepted" = true ∧
    x.defeats "6(1)(f)" = false ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment the total of all amounts contributed in the year in respect of the taxpayer by the taxpayer's employer to a group sickness or accident insurance plan, except to the extent the contributions are attributable to benefits under the plan that, if received by the taxpayer, would be included in the taxpayer's income under para. 6(1)(f) in the year the benefits are received (reading that paragraph without its subparagraph (v))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1E1, and_assoc]

end rule_ITA_6_1E1

namespace rule_ITA_6_1F

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1F.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amounts are received in the year and were payable on a periodic basis in respect of the loss of income from an office or employment" = true ∧
    x.premise "the plan is one of the kinds the paragraph lists, and the taxpayer's employer made a contribution to or under the plan" = true ∧
    x.premise "the inclusion does not exceed the excess of the total amounts received pursuant to the plan before the end of the year over the total of the contributions made by the taxpayer under the plan before the end of the year" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment the total of all amounts received by the taxpayer in the year that were payable to the taxpayer on a periodic basis in respect of the loss of all or any part of the taxpayer's income from an office or employment, pursuant to (i) a sickness or accident insurance plan, (ii) a disability insurance plan, (iii) an income maintenance insurance plan, or (iii.1) a plan described in any of subparagraphs (i) to (iii) that is administered or provided by an employee life and health trust, in each case to or under which the taxpayer's employer has made a contribution, not exceeding the amount, if any, by which (iv) the total of all such amounts received by the taxpayer pursuant to the plan before the end of the year exceeds (v) the total of the contributions made by the taxpayer under the plan before the end of the year, each total computed with the lookback windows subparagraphs (iv) and (v) prescribe." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1F, and_assoc]

end rule_ITA_6_1F

namespace rule_ITA_6_1G

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1G.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1G x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amount is received in the year out of or under an employee benefit plan, or from disposing of an interest in one" = true ∧
    x.premise "the portions described in subparagraphs (i) to (iv) are excluded" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment the total of all amounts each of which is an amount received by the taxpayer in the year out of or under an employee benefit plan, or from the disposition of any interest in such a plan, other than the portion that is a death benefit (or would be one but for the deduction in the s. 248(1) definition of that term), a return of amounts contributed to the plan by the taxpayer or a deceased employee of whom the taxpayer is an heir or legal representative, to the extent that the amounts were not deducted in computing the taxable income of the taxpayer or the deceased employee for any taxation year, a superannuation or pension benefit attributable to services rendered by a person in a period throughout which the person was not resident in Canada, or a designated employee benefit as defined in s. 144.1(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1G, and_assoc]

end rule_ITA_6_1G

namespace rule_ITA_6_1H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment amounts allocated to the taxpayer for the year by a trustee under an employee trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1H, and_assoc]

end rule_ITA_6_1H

namespace rule_ITA_6_1I

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1I.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1I x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "benefits are received in the year by any person out of or under a salary deferral arrangement in respect of the taxpayer" = true ∧
    x.premise "amounts received by or from a trust governed by a salary deferral arrangement are excluded" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment the amount, if any, by which the total of all amounts received by any person as benefits (other than amounts received by or from a trust governed by a salary deferral arrangement) in the year out of or under a salary deferral arrangement in respect of the taxpayer exceeds the amount, if any, by which the deferred amounts included under para. 6(1)(a) as benefits in the taxpayer's income for preceding years exceed the total of deferred amounts received in preceding years and deferred amounts deducted under para. 8(1)(o) in computing the taxpayer's income for the year or preceding taxation years. The computation is carried in prose; the reference to para. 8(1)(o) is a netting reference inside the computation and is carried here in the statement, not as an override edge." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1I, and_assoc]

end rule_ITA_6_1I

namespace rule_ITA_6_1J

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1J.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1J x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amount is an award or reimbursement for an amount that would otherwise be deductible under s. 8(1)" = true ∧
    x.premise "amounts otherwise included in income, or taken into account in a s. 8(1) claim, are excepted" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment amounts received by the taxpayer in the year as an award or reimbursement in respect of an amount that would, if the taxpayer were entitled to no reimbursements or awards, be deductible under s. 8(1) in computing the taxpayer's income, except to the extent the amounts are otherwise included in the taxpayer's income for the year or are taken into account in computing the amount claimed under s. 8(1) by the taxpayer for the year or a preceding year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1J, and_assoc]

end rule_ITA_6_1J

namespace rule_ITA_6_1K

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1K.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1K x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "an amount is determined under para. 6(1)(e) in respect of the automobile for the year" = true ∧
    x.premise "the employer pays or is to pay amounts related to the operation of the automobile otherwise than because of its employment use" = true ∧
    x.premise "the total of those amounts is not paid in the year or within 45 days after the end of the year to the payor by the taxpayer or by the person related to the taxpayer" = true ∧
    x.premise "the 1/2-of-standby measure in A requires primary employment use during the periods and written notice to the employer before the end of the year" = true ∧
    x.candidate "Where (i) an amount is determined under para. 6(1)(e) in respect of an automobile made available to the taxpayer, (ii) amounts related to the operation of the automobile are paid or payable by the employer in respect of the periods it was made available, otherwise than because of the use of the automobile in connection with or in the course of the taxpayer's office or employment, and (iii) the total of the amounts so paid or payable is not paid in the year or within 45 days after the end of the year to the payor by the taxpayer or by the person related to the taxpayer, there shall be included the amount in respect of the operation of the automobile determined by the formula A − B, where A is (iv) where the automobile is used primarily in the performance of the duties of the office or employment during those periods and the taxpayer notifies the employer in writing before the end of the year of the taxpayer's intention to use this measure, 1/2 of the amount determined under subpara. 6(1)(e)(i), and (v) in any other case, the amount equal to the product obtained when the amount prescribed for the year is multiplied by the total number of kilometres that the automobile is driven in those periods otherwise than in connection with or in the course of the office or employment, and B is the total of all amounts in respect of the operation of the automobile in the year paid in the year or within 45 days after the end of the year to the payor by the taxpayer or by the person related to the taxpayer. The prescribed amount lives in the Regulations, outside this block; the formula is carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1K, and_assoc]

end rule_ITA_6_1K

namespace rule_ITA_6_1L

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_1L.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_1L x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the benefit is not one to which para. (k) applies or would apply but for subpara. (k)(iii)" = true ∧
    x.defeats "6(1)(k)" = false ∧
    x.candidate "There shall be included in computing a taxpayer's income from an office or employment the value of a benefit in respect of the operation of an automobile (other than a benefit to which para. 6(1)(k) applies, or would apply but for subpara. 6(1)(k)(iii)) received or enjoyed by the taxpayer, or by a person related to the taxpayer, in the year in respect of, in the course of, or because of the taxpayer's office or employment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_1L, and_assoc]

end rule_ITA_6_1L

namespace rule_ITA_6_2

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_2.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the automobile is made available by the employer to the taxpayer or a person not dealing at arm's length with the taxpayer" = true ∧
    x.premise "the lesser-of measure in A applies only where the taxpayer is required by the employer to use the automobile in the employment and the distance travelled in the total available days is primarily in connection with the employment" = true ∧
    x.candidate "For the purposes of para. 6(1)(e), a reasonable standby charge for an automobile for the total number of days (the “total available days”) in a taxation year during which the automobile is made available to a taxpayer, or to a person who does not deal at arm's length with the taxpayer, by the employer shall be deemed to be the amount determined by the formula A/B × [2% × (C × D) + 2/3 × (E − F)], where A is the lesser of the total kilometres that the automobile is driven (otherwise than in connection with or in the course of the taxpayer's office or employment) during the total available days and the value determined for the description of B, if the taxpayer is required by the employer to use the automobile in connection with or in the course of the office or employment and the distance travelled by the automobile in the total available days is primarily in connection with or in the course of the office or employment, and is the value determined for the description of B in any other case; B is the product obtained when 1,667 is multiplied by the quotient obtained by dividing the total available days by 30, with the rounding the subsection prescribes; C is the cost of the automobile to the employer where the employer owns the automobile at any time in the year; D is the number obtained by dividing the number of total available days on which the employer owns the automobile by 30, with the rounding the subsection prescribes; E is the total of all amounts that may reasonably be regarded as having been payable by the employer to a lessor for the purpose of leasing the automobile for such of the total available days as the automobile is leased to the employer; and F is the part of E that may reasonably be regarded as having been payable for insurance against loss of, or damage to, the automobile or liability resulting from the use or operation of the automobile. Bilingual note (s. 6(2)): EN refers only to the employer in elements A(a)(i), C, and E, whereas FR extends them to a person related to the employer (l’employeur ou la personne liée à celui-ci). The term “automobile” is defined in s. 248(1) and is not encoded in this block; it is a named gap. The COVID-19 deeming rules in ss. 6(2.1) to (2.3), the automobile salesperson rule, and ss. 6(1.1), (1.2) and (3.1) are not encoded; they are named here as gaps inside this section. Para. 6(1)(f.1) is likewise not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_2, and_assoc]

end rule_ITA_6_2

namespace rule_ITA_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An amount received by one person from another during a period while the payee was an officer of, or in the employment of, the payer, or on account, in lieu of payment or in satisfaction of an obligation arising out of an agreement made by the payer with the payee immediately prior to, during or immediately after a period that the payee was an officer of, or in the employment of, the payer, is deemed, for the purposes of s. 5, to be remuneration for the payee's services rendered as an officer or during the period of employment, unless it is established that, irrespective of when the agreement, if any, under which the amount was received was made or the form or legal effect thereof, it cannot reasonably be regarded as having been received as consideration or partial consideration for accepting the office or entering into the contract of employment, as remuneration or partial remuneration for services as an officer or under the contract of employment, or as the other consideration the subsection's paras. (c) to (e) list." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_3, and_assoc]

end rule_ITA_6_3

namespace rule_ITA_6_4

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_4.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the prescribed amount lives in the Regulations, outside this block" = true ∧
    x.candidate "Where at any time in a taxation year a taxpayer's life is insured under a group term life insurance policy, there shall be included in computing the taxpayer's income for the year from an office or employment the amount, if any, prescribed for the year in respect of the insurance." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_4, and_assoc]

end rule_ITA_6_4

namespace rule_ITA_6_6

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_6_6.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amount is the value of, or an allowance not in excess of a reasonable amount in respect of expenses incurred for, board and lodging at a special work site or remote location, or qualifying transportation between the principal residence and the special work site (para. (b)(i)) or between the remote location and a location in Canada or in the country of employment (para. (b)(ii))" = true ∧
    x.premise "special work site branch (para. (a)(i)): duties performed at the site are of a temporary nature, the taxpayer maintained at another location a self-contained domestic establishment as principal place of residence that remained available throughout the period and was not rented to any other person, and the taxpayer could not reasonably be expected to return daily because of distance" = true ∧
    x.premise "remote location branch (para. (a)(ii)): because of remoteness from any established community, the taxpayer could not reasonably be expected to establish and maintain a self-contained domestic establishment at the location" = true ∧
    x.premise "minimum period: the period during which the taxpayer was required by their duties to be away from their principal place of residence, or to be at the special work site or remote location, was not less than 36 hours" = true ∧
    x.premise "transportation branch (para. (b)): the transportation is in respect of a period described in para. (a) during which the taxpayer received board and lodging, or a reasonable allowance in respect of board and lodging, from the employer" = true ∧
    x.candidate "Notwithstanding s. 6(1), in computing a taxpayer's income for a taxation year from an office or employment, there shall not be included any amount received or enjoyed by the taxpayer in respect of, in the course or by virtue of the office or employment that is the value of, or an allowance (not in excess of a reasonable amount) in respect of expenses the taxpayer has incurred for: (a) board and lodging for a period at a special work site (where the duties are of a temporary nature and the taxpayer maintains elsewhere a self-contained domestic establishment as principal residence that remains available and not rented out, and daily return is not reasonably expected because of distance) or at a remote location (where because of remoteness from any established community the taxpayer could not reasonably be expected to establish and maintain a self-contained domestic establishment), if the period away or at the site/location was not less than 36 hours; or (b) transportation between the principal residence and the special work site, or between the remote location and a location in Canada or in the country of employment, in respect of a period in which the taxpayer received board and lodging or a reasonable allowance for them from the employer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_6, and_assoc]

end rule_ITA_6_6

namespace rule_ITA_6_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_6_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual with employment income" = true ∧
    x.candidate "Notwithstanding s. 6(1), in computing an individual's income for a taxation year from an office or employment, there shall not be included any amount received or enjoyed by the individual in respect of, in the course of or because of the individual's office or employment that is the value of a benefit relating to, or an allowance (not in excess of a reasonable amount) in respect of expenses incurred by the individual for, the disability-related purposes the subsection lists, beginning with the transportation of the individual. Only the exclusion rule is encoded; the subsection's full list is in the provision and in the s. 6(17) definitions, which are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_6_16, and_assoc]

end rule_ITA_6_16

namespace rule_ITA_7_1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_7_1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee under a securities agreement" = true ∧
    x.premise "a qualifying person agreed to sell or issue its securities (or a non-arm's length qualifying person's securities) to an employee" = true ∧
    x.premise "the employee acquired securities under the agreement" = true ∧
    x.premise "the benefit is measured at acquisition value net of the amounts the subsection nets, and is taxed in the year the subsection specifies" = true ∧
    x.defeats "7(1.1)" = false ∧
    x.candidate "Subject to s. 7(1.1), where a particular qualifying person has agreed to sell or issue securities of the particular qualifying person (or of a qualifying person with which it does not deal at arm's length) to an employee of the particular qualifying person or of a qualifying person with which it does not deal at arm's length, and the employee has acquired securities under the agreement, the employee is deemed to have received, because of the employee's employment, a benefit equal to the amount, if any, by which the value of the securities at the time the employee acquired them exceeds the total of the amount paid or to be paid to the particular qualifying person by the employee for the securities and the amount, if any, paid by the employee to acquire the right to acquire the securities, in the taxation year the paragraph specifies (the year of acquisition, or, for the dispositions the subsection names, the year of disposition or death). The subsection's lettered branches (paras. (a), (b), (b.1), (c), (d), (d.1) and (e)) each deem a benefit received in the circumstances and the taxation year they specify; they are carried in prose in summary and the full computation is in the provision. Subsections 7(1.11), (1.3), (1.31), (1.4), (4) and (6) are not encoded; they are named gaps of this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_1, and_assoc]

end rule_ITA_7_1

namespace rule_ITA_7_1_1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_7_1_1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee of a Canadian-controlled private corporation" = true ∧
    x.premise "the agreement is made after March 31, 1977 by a Canadian-controlled private corporation" = true ∧
    x.premise "the share is of the corporation or of a Canadian-controlled private corporation with which it does not deal at arm's length" = true ∧
    x.premise "at the time immediately after the agreement was made, the employee was dealing at arm's length with the corporation, with the Canadian-controlled private corporation whose share was agreed to be sold by the corporation, and with the Canadian-controlled private corporation that is the employer of the employee" = true ∧
    x.defeats "7(1)" = false ∧
    x.candidate "Where after March 31, 1977 a Canadian-controlled private corporation has agreed to sell or issue a share of its capital stock (or of a Canadian-controlled private corporation with which it does not deal at arm's length) to an employee, then in applying para. 7(1)(a) to the employee's acquisition of the share, the reference in that paragraph to the taxation year in which the employee acquired the securities is read as a reference to the taxation year in which the employee disposed of or exchanged the securities, subject to the subsection's own conditions and exceptions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_1_1, and_assoc]

end rule_ITA_7_1_1

namespace rule_ITA_7_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If a security is held by a trustee in trust or otherwise, whether absolutely, conditionally or contingently, for an employee, the employee is deemed, for the purposes of s. 7 and paras. 110(1)(d) to (d.1), to have acquired the security at the time the trust began to so hold it, and to have exchanged or disposed of the security at the time the trust exchanged it or disposed of it to any person other than the employee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_2, and_assoc]

end rule_ITA_7_2

namespace rule_ITA_7_3

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_7_3.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employee under a securities agreement" = true ∧
    x.premise "a particular qualifying person has agreed to sell or issue securities to an employee under a securities agreement" = true ∧
    x.candidate "If a particular qualifying person has agreed to sell or issue securities of the particular qualifying person, or of a qualifying person with which it does not deal at arm's length, to an employee of the particular qualifying person or of a qualifying person with which it does not deal at arm's length, then (a) except as provided by this section, the employee is deemed to have neither received nor enjoyed any benefit under or because of the agreement, and (b) the income for a taxation year of any person is deemed to be not less than its income for the year would have been if a benefit had not been conferred on the employee by the sale or issue of the securities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_3, and_assoc]

end rule_ITA_7_3

namespace rule_ITA_7_5

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_7_5.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_7_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the benefit conferred by the agreement was not received in respect of, in the course of, or by virtue of, the employment" = true ∧
    x.defeats "7" = false ∧
    x.candidate "Section 7 does not apply if the benefit conferred by the agreement was not received in respect of, in the course of, or by virtue of, the employment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_7_5, and_assoc]

end rule_ITA_7_5

namespace rule_ITA_8_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.invoked "In computing income from an office or employment, there may be deducted amounts paid by the taxpayer in the year as or on account of legal expenses incurred by the taxpayer to collect, or to establish a right to, an amount owed to the taxpayer that, if received by the taxpayer, would be required by this Subdivision to be included in computing the taxpayer's income." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1B, and_assoc]

end rule_ITA_8_1B

namespace rule_ITA_8_1C

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1C.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the taxpayer's remuneration for the year from the office or employment is the cap" = true ∧
    x.premise "the taxpayer must hold one of the paragraph's clergy, order or minister positions and roles in the year" = true ∧
    x.invoked "Where in the year the taxpayer is a member of the clergy or of a religious order, or a regular minister of a religious denomination, and is in charge of, or ministering to, a diocese, parish or congregation, or engaged exclusively in full-time administrative service by appointment of a religious order or religious denomination, there may be deducted the amount, not exceeding the taxpayer's remuneration for the year from the office or employment, equal to (iii) the total of all amounts each of which is an amount included in computing the taxpayer's income for the year because of section 6 in respect of the taxpayer's residence, or (iv) rent and utilities paid by the taxpayer in respect of the residence, not exceeding the lesser of (A) the greater of (I) $1,000 multiplied by the number of months (to a maximum of ten) in the year during which the taxpayer is a person described in subparagraphs (i) and (ii), and (II) one-third of the taxpayer's remuneration for the year from the office or employment, and (B) the amount, if any, by which the rent paid or the fair rental value of the residence exceeds the total of all amounts deducted, in connection with the same accommodation or residence, in computing an individual's income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1C, and_assoc]

end rule_ITA_8_1C

namespace rule_ITA_8_1F

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1F.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "employed in connection with selling property or negotiating contracts for the employer" = true ∧
    x.premise "required by the contract of employment to pay the taxpayer's own expenses" = true ∧
    x.premise "ordinarily required to carry on the duties away from the employer's place of business" = true ∧
    x.premise "remunerated in whole or part by commissions or similar amounts fixed by reference to sales volume or contracts negotiated" = true ∧
    x.premise "the taxpayer was not in receipt of an allowance for travel expenses in respect of the taxation year that was, by virtue of subpara. 6(1)(b)(v), not included in computing the taxpayer's income" = true ∧
    x.invoked "Where the taxpayer was employed in the year in connection with the selling of property or negotiating of contracts for the taxpayer's employer, was required by the contract of employment to pay the taxpayer's own expenses, was ordinarily required to carry on the duties of the employment away from the employer's place of business, and was remunerated in whole or part by commissions or other similar amounts fixed by reference to the volume of sales made or contracts negotiated, there may be deducted amounts expended by the taxpayer in the year for the purpose of earning the income from the employment (including amounts expended for travelling in the course of the office or employment and the motor vehicle and aircraft amounts the paragraph allows), not exceeding the commissions or other similar amounts referred to in subpara. (iii) and received by the taxpayer in the year, to the extent the paragraph's other conditions and caps are met. Only the chapeau conditions and the deduction are encoded; the paragraph's detailed inclusions and the s. 8(4) meal rule are in the provision." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1F, and_assoc]

end rule_ITA_8_1F

namespace rule_ITA_8_1H

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1H.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1H x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "ordinarily required to carry on the duties away from the employer's place of business or in different places" = true ∧
    x.premise "required under the contract of employment to pay the travel expenses" = true ∧
    x.premise "motor vehicle expenses are excluded (they are para. (h.1)'s subject)" = true ∧
    x.premise "the deduction is barred where the taxpayer received an allowance for travel expenses that was, because of subpara. 6(1)(b)(v), (vi) or (vii), not included in computing the taxpayer's income for the year" = true ∧
    x.premise "the deduction is barred where the taxpayer claims a deduction for the year under para. 8(1)(e), (f) or (g)" = true ∧
    x.invoked "Where the taxpayer in the year was ordinarily required to carry on the duties of the office or employment away from the employer's place of business or in different places, and was required under the contract of employment to pay the travel expenses incurred in the performance of those duties, there may be deducted amounts expended by the taxpayer in the year (other than motor vehicle expenses) for travelling in the course of the office or employment, except where the taxpayer (iii) received an allowance for travel expenses that was, because of subpara. 6(1)(b)(v), (vi) or (vii), not included in computing the taxpayer's income for the year, or (iv) claims a deduction for the year under para. 8(1)(e), (f) or (g)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1H, and_assoc]

end rule_ITA_8_1H

namespace rule_ITA_8_1H1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1H1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1H1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "ordinarily required to carry on the duties away from the employer's place of business or in different places" = true ∧
    x.premise "required under the contract of employment to pay the motor vehicle expenses" = true ∧
    x.premise "the deduction is barred where the taxpayer received an allowance for motor vehicle expenses that was, because of para. 6(1)(b), not included in computing the taxpayer's income for the year" = true ∧
    x.premise "the deduction is barred where the taxpayer claims a deduction for the year under para. 8(1)(f)" = true ∧
    x.invoked "Where the taxpayer in the year was ordinarily required to carry on the duties of the office or employment away from the employer's place of business or in different places, and was required under the contract of employment to pay motor vehicle expenses incurred in the performance of those duties, there may be deducted amounts expended by the taxpayer in the year in respect of motor vehicle expenses incurred for travelling in the course of the office or employment, except where the taxpayer (iii) received an allowance for motor vehicle expenses that was, because of para. 6(1)(b), not included in computing the taxpayer's income for the year, or (iv) claims a deduction for the year under para. 8(1)(f)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1H1, and_assoc]

end rule_ITA_8_1H1

namespace rule_ITA_8_1I

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1I.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1I x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amount is paid by the taxpayer in the year, or on the taxpayer's behalf and included in the taxpayer's income" = true ∧
    x.premise "each subparagraph's own requirement (statutory professional status, contract requirement, and so on) is met" = true ∧
    x.premise "the deduction is allowed only to the extent that the taxpayer has not been reimbursed, and is not entitled to be reimbursed in respect thereof" = true ∧
    x.invoked "In computing income from an office or employment, there may be deducted an amount paid by the taxpayer in the year (or paid on the taxpayer's behalf in the year, if that amount is required to be included in the taxpayer's income for the year) as: (i) annual professional membership dues necessary to maintain a professional status recognized by statute; (ii) office rent, or salary to an assistant or substitute, that the taxpayer was required by the contract of employment to pay; and the other dues and expenses the paragraph's subparagraphs (iii) to (vii) list (including certain board and association dues), in each case to the extent the paragraph allows. The s. 8(5) dues limitation applies to parts of this paragraph and is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1I, and_assoc]

end rule_ITA_8_1I

namespace rule_ITA_8_1J

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1J.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1J x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "a deduction may be made under para. (f), (h) or (h.1) for the year" = true ∧
    x.premise "the interest is on money borrowed to acquire, or an amount payable for, a motor vehicle or aircraft used or required for use in the duties" = true ∧
    x.invoked "Where a deduction may be made under para. 8(1)(f), (h) or (h.1) for a taxation year, there may also be deducted: (i) interest paid by the taxpayer in the year on borrowed money used to acquire, or on an amount payable for, a motor vehicle used, or an aircraft required for use, in the performance of the duties of the office or employment (subject to the paragraph's interest cap); and (ii) the capital cost amounts the paragraph allows for such a vehicle or aircraft, as the paragraph provides." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1J, and_assoc]

end rule_ITA_8_1J

namespace rule_ITA_8_1M

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1M x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.invoked "In computing income from an office or employment, there may be deducted the amount in respect of contributions to registered pension plans that, by reason of s. 147.2(4), is deductible in computing the taxpayer's income for the year. Section 147.2 is in the registered plans area, not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1M, and_assoc]

end rule_ITA_8_1M

namespace rule_ITA_8_1S

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1S.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1S x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the taxpayer is employed as a tradesperson at any time in the year" = true ∧
    x.premise "the deduction is capped at $1,000" = true ∧
    x.invoked "If the taxpayer is employed as a tradesperson at any time in the taxation year, there may be deducted the lesser of $1,000 and the amount determined by the formula A − $1,000, where A is the lesser of (i) the total cost of eligible tools acquired by the taxpayer in the year, and (ii) the total of the taxpayer's income for the year from employment as a tradesperson (computed without reference to this paragraph) and the apprenticeship-grant excess the subparagraph describes. The formula is carried in prose: A nets two lesser-of branches the expression type can state only in part, and the $1,000 constants are recorded as amounts. “eligible tool” is defined in s. 8(6.1) and is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1S, and_assoc]

end rule_ITA_8_1S

namespace rule_ITA_8_1T

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_1T.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_1T x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the taxpayer is an eligible tradesperson for the year (s. 8(14))" = true ∧
    x.premise "the deduction is capped at $10,000" = true ∧
    x.invoked "If the taxpayer is an eligible tradesperson for the year, there may be deducted an amount equal to the lesser of $10,000 and the total of all amounts each of which is a temporary relocation deduction of the taxpayer for the year in respect of an eligible temporary relocation of the taxpayer. “eligible tradesperson”, “temporary relocation deduction” and “eligible temporary relocation” are defined and computed in s. 8(14) and following, which are not encoded; only the deduction rule is encoded here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_1T, and_assoc]

end rule_ITA_8_1T

namespace rule_ITA_8_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.defeats "this section" = false ∧
    x.performed "Except as permitted by s. 8, no deductions shall be made in computing a taxpayer's income for a taxation year from an office or employment. Paragraphs of s. 8(1) not encoded in this slice or in pilot-ita: (d), (e), (g), (l.1), (l.2) and (o) to (r); they are named gaps of this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_2, and_assoc]

end rule_ITA_8_2

namespace rule_ITA_8_10

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_10.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the employer confirms in prescribed form that the conditions set out in the applicable provision were met in the year in respect of the taxpayer" = true ∧
    x.premise "the form is filed with the taxpayer's return of income for the year" = true ∧
    x.defeats "8(1)(c)" = false ∧
    x.performed "An amount otherwise deductible for a taxation year under para. 8(1)(c), (f), (h) or (h.1), or subpara. 8(1)(i)(ii) or (iii), shall not be deducted unless the taxpayer's employer confirms in prescribed form that the conditions set out in the applicable provision were met in the year in respect of the taxpayer and the form is filed with the taxpayer's return of income for the year (the prescribed-form confirmation, form T2200 in practice; the form itself lives outside the Act)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_10, and_assoc]

end rule_ITA_8_10

namespace rule_ITA_8_13

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_8_13.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_8_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual with employment income" = true ∧
    x.premise "the expense is in respect of a work space in the home where the individual resides" = true ∧
    x.premise "the work space must be the principal place of duties, or used exclusively for earning the employment income and regularly and continuously for meeting customers or others in the ordinary course" = true ∧
    x.performed "Notwithstanding paras. 8(1)(f) and 8(1)(i), no amount is deductible in computing an individual's income for a taxation year from an office or employment in respect of any part of a self-contained domestic establishment in which the individual resides (the “work space”) except to the extent that the work space is either the place where the individual principally performs the duties of the office or employment, or is used exclusively during the period in respect of which the amount relates for the purpose of earning income from the office or employment and is used on a regular and continuous basis for meeting customers or other persons in the ordinary course of performing those duties; and where part of a work space is deductible, the subsection's further limits apply (including the rule against creating or increasing a loss from the office or employment)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_8_13, and_assoc]

end rule_ITA_8_13

namespace rule_ITA_9_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_9_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “income from a property” does not include any capital gain from the disposition of that property, and “loss from a property” does not include any capital loss from the disposition of that property. This rule extends pilot-ita's ss. 9(1) and 9(2); the capital gains machinery it points at is in the capital gains block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_9_3, and_assoc]

end rule_ITA_9_3

namespace rule_ITA_56_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.candidate "Without restricting the generality of s. 3, there shall be included in computing a taxpayer's income for a taxation year the amounts described in the paragraphs of s. 56(1). This slice encodes the core paragraphs: (a), (a.1), (b), (d), (h), (i), (n), (o), (r), (u), (v) and (x); the remaining paragraphs of s. 56(1) (including (a.2), (a.3), (c.2), (d.2), (e) to (g), (h.1), (h.2), (j) to (m), (n.1), (p), (q), (q.1), (s), (t), (w), (y), (z) and (z.1) to (z.6)) are named here as not encoded in this block; most of them route through the registered plans, seniors, and other blocks named in the pull request." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1, and_assoc]

end rule_ITA_56_1

namespace rule_ITA_56_1A

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1A.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amount is received in the year as, on account or in lieu of payment of, or in satisfaction of, one of the paragraph's listed amounts" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year any amount received by the taxpayer in the year as, on account or in lieu of payment of, or in satisfaction of: (i) a superannuation or pension benefit, including the amounts the subparagraph lists (Old Age Security pension, supplement and spouse's or common-law partner's allowance amounts, Canada Pension Plan and provincial pension plan benefits, and the other listed pension amounts); (ii) a retiring allowance; and the further amounts the paragraph's subparagraphs (iii) to (viii) list (including certain death benefits and amounts under registered plans as those subparagraphs provide). Only the head of the paragraph and its first two branches are encoded in substance; the remaining subparagraph branches are in the provision." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1A, and_assoc]

end rule_ITA_56_1A

namespace rule_ITA_56_1A1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1A1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.candidate "Where the taxpayer is an estate that arose on or as a consequence of the death of an individual, there shall be included in computing its income each benefit received under s. 71 of the Canada Pension Plan, or under a similar provision of a provincial pension plan as defined in s. 3 of that Act, after July 1997 and in the year in respect of the death of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1A1, and_assoc]

end rule_ITA_56_1A1

namespace rule_ITA_56_1B

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1B.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the support amounts were received after 1996 from a particular person while living separate and apart from that person" = true ∧
    x.premise "B counts only child support amounts that became receivable on or after the commencement day in respect of a period that began on or after the commencement day" = true ∧
    x.premise "C counts support amounts received after 1996 and included in the taxpayer's income for a preceding taxation year" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year the total of all amounts each of which is an amount determined by the formula A − (B + C), where A is the total of support amounts received after 1996 and before the end of the year by the taxpayer from a particular person where the taxpayer and the particular person were living separate and apart when the amount was received, B is the total of all amounts each of which is a child support amount that became receivable by the taxpayer from the particular person under an agreement or order on or after its commencement day and before the end of the year in respect of a period that began on or after its commencement day, and C is the total of all amounts each of which is a support amount received after 1996 by the taxpayer from the particular person and included in the taxpayer's income for a preceding taxation year. The mirror deduction is para. 60(b). “support amount” and “child support amount” are defined in s. 56.1(4) and are not encoded; the formula is carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1B, and_assoc]

end rule_ITA_56_1B

namespace rule_ITA_56_1D

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1D.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amount is received in the year as an annuity payment" = true ∧
    x.premise "the paragraph's exclusions (otherwise-included amounts, s. 12.2 contracts, TFSA annuities, and s. 146.5(3) amounts not required to be included) do not apply" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year any amount received by the taxpayer in the year as an annuity payment, other than an amount otherwise required to be included in the taxpayer's income for the year, an amount in respect of an interest in an annuity contract to which s. 12.2(1) applies (or would apply if the contract had an anniversary day in the year while the taxpayer held the interest), an amount received out of or under an annuity contract issued or effected as a TFSA, or an amount described in subsection 146.5(3) that is not required by that subsection to be included in the taxpayer's income. The capital element is deductible under para. 60(a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1D, and_assoc]

end rule_ITA_56_1D

namespace rule_ITA_56_1H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year amounts required by s. 146 in respect of a registered retirement savings plan or a registered retirement income fund to be included in computing the taxpayer's income for the year. Section 146 is in the registered plans block, not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1H, and_assoc]

end rule_ITA_56_1H

namespace rule_ITA_56_1I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year amounts received by the taxpayer in the year under a deferred profit sharing plan as provided by s. 147. Section 147 is in the registered plans area, not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1I, and_assoc]

end rule_ITA_56_1I

namespace rule_ITA_56_1N

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1N.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1N x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amounts are received in the year as or on account of a scholarship, fellowship, bursary or qualifying prize" = true ∧
    x.premise "amounts described in para. (q), received in the course of business, or received in respect of an office or employment are excluded from the total" = true ∧
    x.premise "the amount is not a prescribed prize" = true ∧
    x.premise "the inclusion is the excess over the s. 56(3) scholarship exemption" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year the amount, if any, by which the total of amounts (other than amounts described in para. 56(1)(q), amounts received in the course of business, and amounts received in respect of, in the course of or by virtue of an office or employment) received by the taxpayer in the year as or on account of a scholarship, fellowship or bursary, or a prize for achievement in a field of endeavour ordinarily carried on by the taxpayer, other than a prescribed prize, exceeds the taxpayer's scholarship exemption for the year computed under s. 56(3). The scholarship exemption computation in s. 56(3) and its limits in s. 56(3.1) are not encoded; they are named here as a gap inside this section." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1N, and_assoc]

end rule_ITA_56_1N

namespace rule_ITA_56_1O

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1O.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1O x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the grant is received in the year to enable the taxpayer to carry on research or similar work" = true ∧
    x.premise "the inclusion is the excess of the grant over the year's expenses for the work, excluding the paragraph's excepted expenses" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year the amount, if any, by which any grant received by the taxpayer in the year to enable the taxpayer to carry on research or any similar work exceeds the total of expenses incurred by the taxpayer in the year for the purpose of carrying on the work, other than the expenses the paragraph excludes (personal or living expenses except travel expenses including meals and lodging while away from home in the course of the work, and the other excluded expenses the paragraph lists)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1O, and_assoc]

end rule_ITA_56_1O

namespace rule_ITA_56_1R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year amounts received in the year by the taxpayer as the financial assistance and program amounts the paragraph lists, including earnings supplements under a project sponsored by a government or government agency in Canada to encourage individuals to obtain or keep employment, financial assistance under a program established by the Canada Employment Insurance Commission under Part II of the Employment Insurance Act, and financial assistance under the other government programs the paragraph's subparagraphs describe. Only the head of the paragraph is encoded; the full program list is in the provision." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1R, and_assoc]

end rule_ITA_56_1R

namespace rule_ITA_56_1U

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1U.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1U x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the payment is a social assistance payment made on the basis of a means, needs or income test" = true ∧
    x.premise "the payment is received in the year by the taxpayer or, in the case subpara. (ii) describes, by the taxpayer's spouse or common-law partner" = true ∧
    x.premise "the paragraph does not apply except to the extent that the payment is otherwise required to be included in computing the income for a taxation year of the taxpayer or the taxpayer's spouse or common-law partner" = true ∧
    x.premise "the subpara. (ii) branch applies only if the spouse's or common-law partner's income for the year is less than the taxpayer's income for the year" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year a social assistance payment made on the basis of a means, needs or income test and received in the year by the taxpayer (or, in the married or common-law case the subparagraph describes, by the taxpayer's spouse or common-law partner), as the paragraph provides. The paragraph's spouse-attribution branches are carried here in summary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1U, and_assoc]

end rule_ITA_56_1U

namespace rule_ITA_56_1V

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1V x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year compensation received under an employees' or workers' compensation law of Canada or a province in respect of an injury, a disability or death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1V, and_assoc]

end rule_ITA_56_1V

namespace rule_ITA_56_1X

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_1X.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_1X x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amount is received out of or under a retirement compensation arrangement in respect of the taxpayer's office or employment" = true ∧
    x.premise "amounts required to be included in another person's income under para. 12(1)(n.3) are excluded" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year any amount, including a return of contributions, received in the year by the taxpayer or another person, other than an amount required to be included in that other person's income for a taxation year under para. 12(1)(n.3), out of or under a retirement compensation arrangement that can reasonably be considered to have been received in respect of an office or employment of the taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_1X, and_assoc]

end rule_ITA_56_1X

namespace rule_ITA_56_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A payment or transfer of property made pursuant to the direction of, or with the concurrence of, a taxpayer to another person for the benefit of the taxpayer, or as a benefit that the taxpayer desired to have conferred on the other person, shall be included in computing the taxpayer's income for a taxation year to the extent it would have been included if the payment or transfer had been made to the taxpayer, The subsection's one stated exclusion is a payment or transfer made by an assignment of any portion of a retirement pension under section 65.1 of the Canada Pension Plan or a comparable provision of a provincial pension plan as defined in section 3 of that Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_2, and_assoc]

end rule_ITA_56_2

namespace rule_ITA_56_4

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_4.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the right to the amount is transferred or assigned before the end of the taxation year to a person not dealing at arm's length with the taxpayer" = true ∧
    x.premise "the amount would, if the right had not been so transferred or assigned, be included in computing the taxpayer's income for the taxation year" = true ∧
    x.premise "the retirement pension portions assigned under the Canada Pension Plan s. 65.1 (or a comparable provincial provision) are excluded" = true ∧
    x.premise "only the part of the amount that relates to the period in the year throughout which the taxpayer is resident in Canada is included" = true ∧
    x.premise "the inclusion does not apply where the income is from property and the taxpayer has also transferred or assigned the property" = true ∧
    x.candidate "Where a taxpayer has, at any time before the end of a taxation year, transferred or assigned to a person with whom the taxpayer was not dealing at arm's length the right to an amount (other than any portion of a retirement pension assigned by the taxpayer under s. 65.1 of the Canada Pension Plan or a comparable provision of a provincial pension plan as defined in s. 3 of that Act) that would, if the right had not been so transferred or assigned, be included in computing the taxpayer's income for the taxation year, the part of the amount that relates to the period in the year throughout which the taxpayer is resident in Canada shall be included in computing the taxpayer's income for the year, unless the income is from property and the taxpayer has also transferred or assigned the property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_4, and_assoc]

end rule_ITA_56_4

namespace rule_ITA_56_6

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_56_6.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_56_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the benefit is paid under s. 4 of the Universal Child Care Benefit Act and received in the year" = true ∧
    x.premise "branch (a)(ii): the taxpayer's cohabiting spouse or common-law partner received the amount and that person's income for the year is equal to or greater than the taxpayer's income for the year" = true ∧
    x.premise "branch (b): the taxpayer's cohabiting spouse or common-law partner at the end of the taxation year received the amount and that person's income for the taxation year is greater than the taxpayer's income for the taxation year" = true ∧
    x.candidate "There shall be included in computing a taxpayer's income for a taxation year the total of all amounts each of which is a benefit paid under s. 4 of the Universal Child Care Benefit Act that is received in the taxation year by the taxpayer, or by the taxpayer's cohabiting spouse or common-law partner (within the meaning assigned by s. 122.6) in the attribution case the paragraph describes. The s. 56(6.1) designation, which lets a taxpayer without a cohabiting spouse or common-law partner designate the total to a dependant, is not encoded. The Universal Child Care Benefit Act is repealed for current benefits; the inclusion stands in the consolidated Act for amounts still received under it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_56_6, and_assoc]

end rule_ITA_56_6

namespace rule_ITA_60

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.invoked "In computing a taxpayer's income for a taxation year, there may be deducted such of the amounts described in the paragraphs of s. 60 as are applicable. This slice encodes paras. (a), (b), (i), (j), (l), (n), (o), (v.1) and (w); the remaining paragraphs of s. 60 (including (c), (c.2), (d) to (g), (j.01) to (j.04), (j.1), (j.2), (m) to (m.1), (n.1), (n.2), (o.1), (p), (q), (s), (t), (u), (v) to (v.3), (x), (y), (z) and (z.1)) are named here as not encoded in this block; several of them belong to the seniors, registered plans, and credits blocks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60, and_assoc]

end rule_ITA_60

namespace rule_ITA_60_A

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_60_A.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the annuity payment was included under para. 56(1)(d)" = true ∧
    x.premise "only the capital element is deductible; for contract annuities it is determined in prescribed manner" = true ∧
    x.invoked "There may be deducted the capital element of each annuity payment included by virtue of para. 56(1)(d) in computing the taxpayer's income for the year: for an annuity paid under a contract, the part of the payment determined in the prescribed manner (the capital element computation lives in the Regulations); for an annuity paid under a will or trust, such part of the payment as can be established by the recipient not to have been paid out of the income of the estate or trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_A, and_assoc]

end rule_ITA_60_A

namespace rule_ITA_60_B

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_60_B.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the support amounts were paid after 1996 while the taxpayer and the particular person were living separate and apart" = true ∧
    x.premise "child support amounts are netted out through B only where they became payable under an agreement or order on or after its commencement day, for a period that began on or after that day" = true ∧
    x.invoked "There may be deducted the total of all amounts each of which is an amount determined by the formula A − (B + C), where A is the total of support amounts paid after 1996 and before the end of the year by the taxpayer to a particular person, where the taxpayer and the particular person were living separate and apart at the time the amount was paid, B is the total of child support amounts that became payable by the taxpayer to the particular person under an agreement or order on or after its commencement day and before the end of the year in respect of a period that began on or after its commencement day, and C is the total of support amounts paid by the taxpayer to the particular person after 1996 and deductible in computing the taxpayer's income for a preceding taxation year. The mirror inclusion is para. 56(1)(b); “support amount” and “child support amount” are defined in s. 56.1(4) and are not encoded; the formula is carried in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_B, and_assoc]

end rule_ITA_60_B

namespace rule_ITA_60_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.invoked "There may be deducted any amount that is deductible under s. 146, 146.3 or 146.6, or s. 147.3(13.1) or 147.5(19), in computing the income of the taxpayer for the year. This is the conduit through which the RRSP premium deduction under s. 146(5) and (5.1) enters Subdivision E; s. 146 itself, including the RRSP deduction limit, is in the registered plans block and is not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_I, and_assoc]

end rule_ITA_60_I

namespace rule_ITA_60_J

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_60_J.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_J x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amount is one of the listed receipts (a branch (i) pension benefit, or a branch (ii) eligible amount under s. 60.01, s. 104(27) or (27.1) or para. 147(10.2)(d))" = true ∧
    x.premise "for branch (i), the plan is not a registered pension plan, the services were rendered in a period throughout which the person was not resident in Canada, and the benefit was included in income because of subpara. 56(1)(a)(i)" = true ∧
    x.premise "the deducted part is designated by the taxpayer in the taxpayer's return of income for the year" = true ∧
    x.premise "the deducted part does not exceed the amounts paid by the taxpayer in the year or within 60 days after the end of the year as an RPP contribution, an RRSP premium, or to or under an RRIF" = true ∧
    x.invoked "There may be deducted an amount in respect of (i) a superannuation or pension benefit (other than any amount in respect of the benefit that is deducted in computing the taxpayer's taxable income for a taxation year because of subpara. 110(1)(f)(i) or a benefit that is part of a series of periodic payments) payable out of or under a pension plan that is not a registered pension plan, attributable to services rendered by the taxpayer or a spouse or common-law partner or former spouse or common-law partner of the taxpayer in a period throughout which that person was not resident in Canada, and included in computing the taxpayer's income for the year because of subpara. 56(1)(a)(i), (ii) an eligible amount in respect of the taxpayer for the year under section 60.01, subsection 104(27) or 104(27.1) or paragraph 147(10.2)(d), to the extent of the part of the amount that is designated by the taxpayer in the taxpayer's return of income under this Part for the year and does not exceed the amounts paid by the taxpayer in the year or within 60 days after the end of the year as a contribution to a registered pension plan, as a premium under a registered retirement savings plan, or to or under a registered retirement income fund, as the paragraph provides. Retiring allowances are para. 60(j.1), a different paragraph, not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_J, and_assoc]

end rule_ITA_60_J

namespace rule_ITA_60_L

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_60_L.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_L x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amount is paid in the year or within 60 days after the end of the year (or a longer Minister-accepted period)" = true ∧
    x.premise "the payment is a premium under an RRSP under which the taxpayer is the annuitant, or is for one of the paragraph's other listed acquisitions" = true ∧
    x.invoked "There may be deducted the total of all amounts each of which is an amount paid by or on behalf of the taxpayer in the year, or within 60 days after the end of the year (or a longer period acceptable to the Minister), as a premium under a registered retirement savings plan under which the taxpayer is the annuitant (subpara. (i)), or as one of the other amounts the paragraph's subparagraphs list, to the extent they allow (including the refund-of-premiums conditions the paragraph states). The deduction limit itself is in s. 146 and is not encoded here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_L, and_assoc]

end rule_ITA_60_L

namespace rule_ITA_60_N

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_60_N.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_N x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the amount is paid in the year as a repayment of one of the paragraph's listed amounts" = true ∧
    x.premise "the amount was included in computing the taxpayer's income, and not deducted in computing the taxpayer's taxable income, for the year or for a preceding taxation year" = true ∧
    x.premise "repayments because of Part VII of the Employment Insurance Act or s. 8 of the Canada Recovery Benefits Act are excluded" = true ∧
    x.invoked "There may be deducted any amount paid by the taxpayer in the year as a repayment (otherwise than because of Part VII of the Employment Insurance Act or s. 8 of the Canada Recovery Benefits Act) of any of the amounts the paragraph lists (pension and benefit amounts described in its subparagraphs), to the extent that the amount was included in computing the taxpayer's income, and not deducted in computing the taxpayer's taxable income, for the year or for a preceding taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_N, and_assoc]

end rule_ITA_60_N

namespace rule_ITA_60_O

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_O x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.invoked "There may be deducted amounts paid by the taxpayer in the year in respect of fees or expenses incurred in preparing, instituting or prosecuting an objection to, or an appeal in relation to, an assessment of tax, interest or penalties under this Act or a similar provincial Act, an assessment under the Canada Pension Plan or the Employment Insurance Act, or the other assessments and decisions the paragraph lists, to the extent the paragraph allows." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_O, and_assoc]

end rule_ITA_60_O

namespace rule_ITA_60_V1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_60_V1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_V1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the repayment is payable under Part VII of the Employment Insurance Act on or before April 30 of the following year" = true ∧
    x.premise "the amount was not deductible for any preceding taxation year" = true ∧
    x.invoked "There may be deducted any benefit repayment payable by the taxpayer under Part VII of the Employment Insurance Act on or before April 30 of the following year, to the extent the amount was not deductible in computing the taxpayer's income for any preceding taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_V1, and_assoc]

end rule_ITA_60_V1

namespace rule_ITA_60_W

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_60_W x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.invoked "There may be deducted the amount of the taxpayer's tax payable under Part I.2 for the year (the old age security clawback tax)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_60_W, and_assoc]

end rule_ITA_60_W

namespace rule_ITA_62_1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_62_1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_62_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "(a) the amounts were not paid on the taxpayer's behalf in respect of, in the course of or because of, the taxpayer's office or employment" = true ∧
    x.premise "(b) the amounts were not deductible under this section for the preceding taxation year" = true ∧
    x.premise "(c)(i) cap: the total does not exceed the taxpayer's income for the year from employment or business at the new work location (plus subpara. 56(1)(r)(v) amounts for that employment)" = true ∧
    x.premise "(c)(ii) for a student relocation, the cap is the total of amounts included in income for the year because of paras. 56(1)(n) and (o)" = true ∧
    x.premise "(d) all reimbursements and allowances received in respect of the expenses are included in computing the taxpayer's income" = true ∧
    x.invoked "There may be deducted in computing a taxpayer's income for a taxation year amounts paid by the taxpayer as or on account of moving expenses incurred in respect of an eligible relocation, to the extent that (a) they were not paid on the taxpayer's behalf in respect of, in the course of or because of, the taxpayer's office or employment; (b) they were not deductible because of this section in computing the taxpayer's income for the preceding taxation year; (c) the total does not exceed, for a para. (a)(i) eligible relocation, the total of amounts included in computing the taxpayer's income for the year from employment or business at the new work location (or because of subpara. 56(1)(r)(v) in respect of that employment), and, for a para. (a)(ii) student relocation, the total of amounts included in income for the year because of paras. 56(1)(n) and (o); and (d) all reimbursements and allowances received by the taxpayer in respect of those expenses are included in computing the taxpayer's income. The typed formula states the para. (c)(i) branch cap: the lesser of the amounts paid and the new-work-location income (variables paid and newWorkIncome); the student branch cap is the same shape against paras. 56(1)(n) and (o) amounts and is carried in the conditions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_62_1, and_assoc]

end rule_ITA_62_1

namespace rule_ITA_62_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_62_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.invoked "There may be deducted in computing a taxpayer's income for a taxation year the amount, if any, that the taxpayer would be entitled to deduct under s. 62(1) if the definition eligible relocation in s. 248(1) were read without reference to subpara. (a)(i) of that definition and if the word “both” in para. (c) of that definition were read as “either or both” (the student moving expense rule)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_62_2, and_assoc]

end rule_ITA_62_2

namespace rule_ITA_63_1

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_1.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "a prescribed form containing prescribed information is filed with the taxpayer's return of income for the year (not a s. 70(2), 104(23), 128(2)(e) or 150(4) return)" = true ∧
    x.premise "the expenses are child care expenses incurred for services rendered in the year in respect of an eligible child of the taxpayer" = true ∧
    x.premise "the amount is not included in computing the amount deductible under this subsection by another individual" = true ∧
    x.premise "no taxpayer is or was entitled to a reimbursement or other assistance in respect of the amount (other than an amount included in income and not deductible in computing taxable income)" = true ∧
    x.premise "the payment of which is proven by filing with the Minister one or more receipts each of which was issued by the payee and contains, where the payee is an individual, that individual's Social Insurance Number" = true ∧
    x.premise "cap: the excess of the lesser of 2/3 of earned income and the total annual child care expense amounts over amounts deducted under this section by another individual to whom s. 63(2) applies" = true ∧
    x.defeats "63(2)" = false ∧
    x.invoked "Subject to s. 63(2), where a prescribed form containing prescribed information is filed with a taxpayer's return of income under this Part for a taxation year (other than a return filed under s. 70(2) or 104(23), para. 128(2)(e) or s. 150(4)), there may be deducted in computing the taxpayer's income for the year such amount as the taxpayer claims, not exceeding the total of amounts paid as or on account of child care expenses incurred for services rendered in the year in respect of an eligible child of the taxpayer, by the taxpayer (in the s. 63(2) case the paragraph specifies) or by the taxpayer or a supporting person (in any other case), to the extent that the amount is not included in computing another individual's deduction under this subsection and is not an amount in respect of which any taxpayer is or was entitled to a reimbursement or other assistance (other than an amount included in a taxpayer's income and not deductible in computing taxable income), and the payment of which is proven by filing with the Minister one or more receipts each of which was issued by the payee and contains, where the payee is an individual, that individual's Social Insurance Number; and not exceeding the amount, if any, by which the lesser of 2/3 of the taxpayer's earned income for the year and the total of the annual child care expense amounts for the taxpayer's eligible children exceeds the total of amounts deducted under this section, in respect of the taxpayer's eligible children for the year, by an individual (other than the taxpayer) to whom s. 63(2) applies for the year. The typed formula states the whole cap structure: lesser(paid, excess(lesser(2/3 × earned, annual), other)), with variables paid, earned, annual and other." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_1, and_assoc]

end rule_ITA_63_1

namespace rule_ITA_63_2

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_2.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the taxpayer's income for the year exceeds the supporting person's income for the year, both computed without reference to this section and paras. 60(v.1) and 60(w)" = true ∧
    x.premise "the cap is the lesser of the s. 63(1) amount and the A × C amount" = true ∧
    x.premise "C counts the paragraph's weeks (student weeks; infirmity weeks under branch (B)(I) confinement of at least 2 weeks or branch (B)(II) long, continuous and indefinite incapacity; prison confinement of at least 2 weeks; separation of at least 90 days) and its student months, the student months excluding any month that includes all or part of a week counted in the weeks" = true ∧
    x.candidate "Where the income for a taxation year of a taxpayer who has an eligible child for the year exceeds the income for that year of a supporting person of that child (both incomes computed without reference to this section and paras. 60(v.1) and 60(w)), the amount that may be deducted by the taxpayer under s. 63(1) for the year as or on account of child care expenses shall not exceed the lesser of (a) the amount that would, but for this subsection, be deductible by the taxpayer for the year under s. 63(1), and (b) the amount determined by the formula A × C, where A is the total of the periodic child care expense amounts in respect of the taxpayer's eligible children for the year, and C is the total of the weeks and months the paragraph counts (weeks in which the supporting person was a qualifying student, was incapable of caring for children because of mental or physical infirmity and confinement throughout a period of not less than 2 weeks in the year to bed, to a wheelchair or as a patient in a hospital, an asylum or other similar institution, or was in the year, and is likely to be for a long, continuous and indefinite period, incapable of caring for children because of mental or physical infirmity, was confined to a prison or similar institution for at least 2 weeks, or was living separate and apart for at least 90 days after a marriage or common-law partnership breakdown, plus the student months the paragraph adds). The A × C formula is carried in prose: C is a count of weeks and months under four different conditions, not a single amount variable. Subsections 63(2.1) (equal incomes joint election) and 63(3.1) (COVID-19 reading rules for 2020 and 2021) are not encoded; they are named gaps of this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_2, and_assoc]

end rule_ITA_63_2

namespace rule_ITA_63_2_2

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_2_2.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the taxpayer is a student in a qualifying program (at least 3 consecutive weeks; at least 10 hours per week or 12 hours per month)" = true ∧
    x.premise "there is no supporting person, or the taxpayer's income exceeds the supporting person's income, computed without reference to this section and paras. 60(v.1) and 60(w)" = true ∧
    x.premise "a prescribed form containing prescribed information is filed with the return" = true ∧
    x.invoked "There may be deducted in computing a taxpayer's income for a taxation year such part of the amount determined under s. 63(2.3) as the taxpayer claims, where (a) the taxpayer is at any time in the year a student in attendance at a designated educational institution or a secondary school, enrolled in a program of at least 3 consecutive weeks' duration that provides that each student spend at least 10 hours per week, or 12 hours per month, on courses or work in the program; (b) there is no supporting person of an eligible child of the taxpayer for the year, or the taxpayer's income for the year exceeds the supporting person's income (computed without reference to this section and paras. 60(v.1) and 60(w)); and (c) a prescribed form containing prescribed information is filed with the taxpayer's return of income for the year (not a s. 70(2), 104(23), 128(2)(e) or 150(4) return). The s. 63(2.3) amount (the least of the five amounts it lists) is not encoded; it is named here as a gap inside this section." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_2_2, and_assoc]

end rule_ITA_63_2_2

namespace rule_ITA_63_4

abbrev CaseFacts := Findings (ItaIbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.IncomeBasics.rule_ITA_63_4.itaIbCond.any (evalItaIbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.IncomeBasics.rule_ITA_63_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person residing in Canada near the Canada-United States boundary" = true ∧
    x.premise "the person resides in Canada near the Canada-United States boundary" = true ∧
    x.premise "the services are provided at a place closer to the person's principal residence by a reasonably accessible route than any place in Canada where they are available" = true ∧
    x.premise "expenses for boarding school or camp outside Canada are excluded" = true ∧
    x.defeats "63(1)" = false ∧
    x.candidate "Where in a taxation year a person resides in Canada near the boundary between Canada and the United States and, while so resident, incurs expenses for child care services that would be child care expenses if the definition in s. 248(1) were read without the words “in Canada” and with “person” for “resident of Canada” in its para. (b), those expenses (other than expenses for a child's attendance at a boarding school or camp outside Canada) are deemed to be child care expenses for the purpose of this section if the services are provided at a place closer to the person's principal place of residence by a reasonably accessible route than any place in Canada where such services are available; and for those expenses s. 63(1) is read without the Social Insurance Number receipt words. Bilingual note (s. 63(4)): EN cites subsection 248(1) in both paragraphs, which has no matching child care expense definition in the English source snapshot; equally authoritative FR cites la définition de frais de garde d’enfants au paragraphe (3) (s. 63(3), where the definition is found and encoded as ITA-63-3-CCE)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.IncomeBasics.rule_ITA_63_4, and_assoc]

end rule_ITA_63_4

end CaLaw.Semantics.NextOtherIncomeBasics
