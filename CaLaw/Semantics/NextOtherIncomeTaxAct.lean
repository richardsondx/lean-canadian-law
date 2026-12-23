import Rules.IncomeTaxAct
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherIncomeTaxAct
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person resident in Canada at any time in the year" = true ∧
    x.performed "An income tax shall be paid, as required by the Income Tax Act, on the taxable income for each taxation year of every person resident in Canada at any time in the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_2_1, and_assoc]

end rule_ITA_2_1

namespace rule_ITA_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A taxpayer's taxable income for a taxation year is the taxpayer's income for the year plus the additions and minus the deductions permitted by Division C. A computation provision carried as a definition of the computed amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_2_2, and_assoc]

end rule_ITA_2_2

namespace rule_ITA_2_3

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_2_3.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who is not taxable under s. 2(1) for the year" = true ∧
    x.premise "the person was employed in Canada, carried on a business in Canada, or disposed of a taxable Canadian property, at any time in the year or a previous year" = true ∧
    x.performed "Where a person who is not taxable under s. 2(1) was employed in Canada, carried on a business in Canada, or disposed of a taxable Canadian property, at any time in the year or a previous year, an income tax shall be paid on the person's taxable income earned in Canada for the year, determined under Division D." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_2_3, and_assoc]

end rule_ITA_2_3

namespace rule_ITA_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the computation assumes no income or loss except from the one source or the sources in the one place" = true ∧
    x.premise "only deductions reasonably regarded as wholly applicable to that source, and the applicable part of other deductions, are allowed in the assumption" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer's income or loss for a year from a particular source, or from sources in a particular place, is computed on the assumption that the taxpayer had no income or loss except from that source or those sources, and was allowed no deductions except those reasonably regarded as wholly applicable to that source and the applicable part of other deductions. The quote carries paragraph (a)'s assumption; paragraph (b) applies the same reading where a business or an office is carried on partly in one place and partly in another." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_4_1, and_assoc]

end rule_ITA_4_1

namespace rule_ITA_8_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_8_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_8_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an office or employment" = true ∧
    x.premise "the amount is listed in s. 8(1)" = true ∧
    x.premise "the amount is wholly applicable to the source, or the part deducted may reasonably be regarded as applicable to it" = true ∧
    x.invoked "In computing a taxpayer's income for a year from an office or employment, the amounts listed in s. 8(1) may be deducted, to the extent they are wholly applicable to that source or may reasonably be regarded as applicable to it. Only the chapeau is encoded; the listed amounts (paragraphs (b) to (t); paragraph (a) is repealed) are not." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_8_1, and_assoc]

end rule_ITA_8_1

namespace rule_ITA_9_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_9_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "this Part" = false ∧
    x.candidate "Subject to Part I, a taxpayer's income for a taxation year from a business or property is the taxpayer's profit from that business or property for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_9_1, and_assoc]

end rule_ITA_9_1

namespace rule_ITA_9_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_9_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "31" = false ∧
    x.candidate "Subject to s. 31, a taxpayer's loss for a taxation year from a business or property is the taxpayer's loss, if any, from that source, computed by applying the Act's income-computation provisions for the source with the modifications the circumstances require." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_9_2, and_assoc]

end rule_ITA_9_2

namespace rule_ITA_18_1A

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_18_1A.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_18_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer computing income from a business or property" = true ∧
    x.premise "the extent to which the outlay or expense was made or incurred to gain or produce income from the business or property remains deductible" = true ∧
    x.performed "In computing a taxpayer's income from a business or property, no deduction may be made for an outlay or expense except to the extent that it was made or incurred for the purpose of gaining or producing income from the business or property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_18_1A, and_assoc]

end rule_ITA_18_1A

namespace rule_ITA_18_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_18_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer computing income from a business or property" = true ∧
    x.defeats "this Part" = false ∧
    x.performed "In computing a taxpayer's income from a business or property, no deduction may be made for an outlay, loss or replacement of capital, a payment on account of capital, or an allowance for depreciation, obsolescence or depletion, except as expressly permitted by Part I." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_18_1B, and_assoc]

end rule_ITA_18_1B

namespace rule_ITA_18_1H

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_18_1H.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_18_1H x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer computing income from a business or property" = true ∧
    x.premise "travel expenses incurred while away from home in the course of carrying on the business are outside the prohibition" = true ∧
    x.performed "In computing a taxpayer's income from a business or property, no deduction may be made for personal or living expenses of the taxpayer, other than travel expenses incurred while away from home in the course of carrying on the business." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_18_1H, and_assoc]

end rule_ITA_18_1H

namespace rule_ITA_20_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_20_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_20_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer computing income from a business or property" = true ∧
    x.premise "the amount is listed in s. 20(1)" = true ∧
    x.premise "the amount is wholly applicable to the source, or the part deducted may reasonably be regarded as applicable to it" = true ∧
    x.invoked "Notwithstanding paragraphs 18(1)(a), (b) and (h), in computing a taxpayer's income for a year from a business or property, the amounts listed in s. 20(1) may be deducted, to the extent they are wholly applicable to that source or may reasonably be regarded as applicable to it. Only the chapeau is encoded; the listed amounts are not." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_20_1, and_assoc]

end rule_ITA_20_1

namespace rule_ITA_38_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_38_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "(a.1) to (a.3)" = false ∧
    x.candidate "Subject to paragraphs 38(a.1) to (a.3), a taxpayer's taxable capital gain for a taxation year from the disposition of any property is one half of the taxpayer's capital gain for the year from the disposition of the property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_38_A, and_assoc]

end rule_ITA_38_A

namespace rule_ITA_104_2

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_104_2.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_104_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the deeming is in respect of the trust property" = true ∧
    x.premise "the trustee's or legal representative's own tax liability is not affected" = true ∧
    x.premise "for the multi-trust deeming: there is more than one trust, and substantially all of the property of the various trusts was received from one person" = true ∧
    x.premise "for the multi-trust deeming: the various trusts are conditioned so that the income accrues or will ultimately accrue to the same beneficiary, or group or class of beneficiaries" = true ∧
    x.premise "for the multi-trust deeming: the trustees are those the Minister designates" = true ∧
    x.candidate "For the purposes of the Act, a trust is deemed to be an individual in respect of the trust property, without affecting the liability of the trustee or legal representative for their own income tax. Where there is more than one trust, substantially all of the property of the various trusts was received from one person, and the various trusts are conditioned so that the income accrues or will ultimately accrue to the same beneficiary, or group or class of beneficiaries, such of the trustees as the Minister may designate are deemed to be in respect of all the trusts an individual whose property is the property of all the trusts and whose income is the income of all the trusts. A deeming provision: the definition kind carries it, and the deeming edges record what is deemed what. The first encoding covered only the single-trust deeming; the second reading caught the omission." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_104_2, and_assoc]

end rule_ITA_104_2

namespace rule_ITA_117_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_117_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amounts are those determined for the taxation year in respect of the stated thresholds" = true ∧
    x.candidate "The tax payable under Part I by an individual on the amount taxable for a taxation year is computed in brackets: 14 percent of the amount taxable where it does not exceed $57,375, then 20.5 percent, 26 percent, 29 percent and 33 percent on the successive slices above the stated thresholds. A rate schedule carried as a definition of the computed tax; the quote carries the first bracket." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_117_2, and_assoc]

end rule_ITA_117_2

namespace rule_ITA_152_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_152_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_152_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "with all due dispatch" = true ∧
    x.performed "The Minister shall, with all due dispatch, examine a taxpayer's return of income for a taxation year, assess the tax for the year and the interest and penalties payable, if any, and determine the amount of refund, or of tax deemed paid on account of tax payable, as the provision's paragraphs set out." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_152_1, and_assoc]

end rule_ITA_152_1

namespace rule_ITA_153_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_153_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_153_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person paying an amount listed in s. 153(1) (salary or wages, pension benefits, retiring allowances, and the other listed payments)" = true ∧
    x.premise "the amount withheld is the amount determined in accordance with prescribed rules" = true ∧
    x.premise "remittance is at the prescribed time, to the Receiver General" = true ∧
    x.premise "where the person is a prescribed person at that time, the remittance is to the account of the Receiver General at or through a designated financial institution" = true ∧
    x.performed "Every person paying an amount listed in s. 153(1) must deduct or withhold from the payment the amount determined in accordance with prescribed rules, and must remit that amount to the Receiver General at the prescribed time on account of the payee's tax for the year under Part I or Part XI.3, as the case may be; where at that prescribed time the person is a prescribed person, the remittance must be made to the account of the Receiver General at or through a designated financial institution. The quote carries the operative tail of the subsection; the long payment list is summarised in the actor." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_153_1, and_assoc]

end rule_ITA_153_1

namespace rule_ITA_163_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_163_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_163_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who repeatedly fails to report income" = true ∧
    x.premise "an unreported amount equal to or greater than $500 in the year's return" = true ∧
    x.premise "a failure to report an amount of $500 or more in a return for any of the three preceding taxation years" = true ∧
    x.premise "no liability to a penalty under s. 163(2) for the unreported amount" = true ∧
    x.incident "A person is liable to a penalty where the person fails to report an amount of $500 or more required to be included in computing income in a s. 150 return for a year, had failed to report such an amount in a return for any of the three preceding years, and is not liable to a s. 163(2) penalty for the same amount; the penalty amount is set by subsection (1.1), which is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_163_1, and_assoc]

end rule_ITA_163_1

namespace rule_ITA_163_2

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_163_2.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_163_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who makes a false statement or omission in a return" = true ∧
    x.premise "the false statement or omission was made knowingly, or under circumstances amounting to gross negligence" = true ∧
    x.premise "the penalty is the greater of $100 and 50 percent of the paragraph (2)(a) to (i) total" = true ∧
    x.incident "Every person who, knowingly or under circumstances amounting to gross negligence, made or participated in, assented to or acquiesced in a false statement or omission in a return filed or made for a taxation year is liable to a penalty of the greater of $100 and 50 percent of the total of the amounts computed under paragraphs (2)(a) to (i), which measure the tax and benefit understatements attributable to the false statement or omission." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_163_2, and_assoc]

end rule_ITA_163_2

namespace rule_ITA_230_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_230_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_230_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person carrying on business, and every person required by or under the Act to pay or collect taxes or other amounts" = true ∧
    x.premise "records are kept at the person's place of business or residence in Canada, or at a place the Minister designates" = true ∧
    x.premise "in the form and with the information that enables the taxes and amounts to be determined" = true ∧
    x.performed "Every person carrying on business, and every person required by or under the Act to pay or collect taxes or other amounts, shall keep records and books of account, including an annual inventory kept in the prescribed manner, at their place of business or residence in Canada or at a place designated by the Minister, in the form and with the information that will enable the taxes payable, and the amounts that should have been deducted, withheld or collected, to be determined." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_230_1, and_assoc]

end rule_ITA_230_1

namespace rule_ITA_231_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_231_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_231_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.premise "at all reasonable times" = true ∧
    x.premise "for a purpose related to the administration or enforcement of the Act" = true ∧
    x.invoked "An authorized person may, at all reasonable times, for any purpose related to the administration or enforcement of the Act, inspect, audit or examine documents of a taxpayer or any other person that may be relevant to obligations or entitlements under the Act, examine property and processes, enter premises (subject to the dwelling-house limit encoded at 231.1(1)(c)), and require assistance and answers, as paragraphs (a) to (e) set out. The quote carries paragraph (a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_231_1, and_assoc]

end rule_ITA_231_1

namespace rule_ITA_231_1C

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_231_1C.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_231_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.premise "entry without the occupant's consent only under a s. 231.1(3) warrant" = true ∧
    x.defeats "231.1(1)" = false ∧
    x.performed "Where the premises or place is a dwelling-house, an authorized person may enter it without the occupant's consent only under the authority of a warrant under s. 231.1(3). The prohibition limits the entry power in the same paragraph that grants it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_231_1C, and_assoc]

end rule_ITA_231_1C

namespace rule_ITA_241_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_241_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_241_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an official or other representative of a government entity" = true ∧
    x.premise "knowingly, in each branch of the prohibition" = true ∧
    x.defeats "241(3)" = false ∧
    x.performed "Except as authorized by s. 241, no official or other representative of a government entity may knowingly provide or allow access to taxpayer information, or knowingly use it otherwise than in the course of the administration or enforcement of the Income Tax Act, the Canada Pension Plan or the Employment Insurance Act, or for the purpose for which it was provided under s. 241." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_241_1, and_assoc]

end rule_ITA_241_1

namespace rule_ITA_241_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_241_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an official or other representative of a government entity" = true ∧
    x.performed "Notwithstanding any other Act of Parliament or other law, no official or other representative of a government entity may be required, in connection with any legal proceedings, to give or produce evidence relating to taxpayer information." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_241_2, and_assoc]

end rule_ITA_241_2

namespace rule_ITA_241_3

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_241_3.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_241_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "criminal proceedings commenced by the laying of an information or the preferring of an indictment under an Act of Parliament, or legal proceedings relating to the administration or enforcement of the Income Tax Act, the Canada Pension Plan, the Employment Insurance Act, or any other Act of Parliament or law of a province that provides for the imposition or collection of a tax or duty" = true ∧
    x.defeats "241(1)" = false ∧
    x.defeats "241(2)" = false ∧
    x.candidate "Subsections 241(1) and 241(2) do not apply in respect of criminal proceedings commenced under an Act of Parliament, or legal proceedings relating to the administration or enforcement of the Income Tax Act, the Canada Pension Plan, the Employment Insurance Act, or any other Act of Parliament or law of a province that provides for the imposition or collection of a tax or duty." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_241_3, and_assoc]

end rule_ITA_241_3

namespace rule_ITA_245_1TB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_245_1TB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 245, “tax benefit” means a reduction, avoidance or deferral of tax or another amount payable under the Act (including by reason of a tax treaty), an increase in a refund, or a change to an amount that could later produce such an effect. The quote carries paragraph (a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_245_1TB, and_assoc]

end rule_ITA_245_1TB

namespace rule_ITA_245_1TR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_245_1TR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 245, “transaction” includes an arrangement or event." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_245_1TR, and_assoc]

end rule_ITA_245_1TR

namespace rule_ITA_245_2

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_245_2.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_245_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person determining tax consequences under the Act (in practice, the Minister and the courts)" = true ∧
    x.premise "the transaction is an avoidance transaction within s. 245(3)" = true ∧
    x.premise "the s. 245(4) misuse-or-abuse gate is satisfied" = true ∧
    x.performed "Where a transaction is an avoidance transaction, the tax consequences to a person shall be determined as is reasonable in the circumstances in order to deny a tax benefit that, but for s. 245, would result directly or indirectly from the transaction or from a series of transactions that includes it. The duty is the general anti-avoidance rule's operative direction; its application is gated by s. 245(4), and the gate edge is encoded on ITA-245-4, where its words are. The provision does not use a notwithstanding formula: its override of the benefit the other provisions would give is functional, and the encoding records only the gate the text states." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_245_2, and_assoc]

end rule_ITA_245_2

namespace rule_ITA_245_3

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_245_3.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_245_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "unless it may reasonably be considered that obtaining the tax benefit is not one of the main purposes of undertaking or arranging the transaction" = true ∧
    x.candidate "A transaction is an avoidance transaction if, but for s. 245, it would result directly or indirectly in a tax benefit, or it is part of a series of transactions that would; this is so unless it may reasonably be considered that obtaining the tax benefit is not one of the main purposes of the transaction." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_245_3, and_assoc]

end rule_ITA_245_3

namespace rule_ITA_245_4

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := _root_.rule_ITA_245_4.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_245_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a misuse of one or more of the listed provisions, or an abuse of those provisions, other than s. 245 itself, read as a whole, may reasonably be considered to result" = true ∧
    x.defeats "245(2)" = false ∧
    x.candidate "Subsection 245(2) applies to a transaction only if it may reasonably be considered that the transaction would, if the Act were read without reference to s. 245, result directly or indirectly in a misuse of the provisions of any one or more of the Income Tax Act, the Income Tax Regulations, the Income Tax Application Rules, a tax treaty, or any other enactment relevant in computing tax or another amount under the Act, or would result directly or indirectly in an abuse having regard to those provisions, other than s. 245 itself, read as a whole. This is the application gate for the general anti-avoidance rule. The seven-kind typology has no gate kind: the first encoding carried the provision as an exemption, which invented an exempt class, and the second reading caught that. It is carried here as a definition, of the reach of s. 245(2), by the same convention as the scope provisions at CC-8-1 and CC-8-2; the strain is recorded in the pilot report." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_245_4, and_assoc]

end rule_ITA_245_4

namespace rule_ITA_248_TP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_248_TP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “taxpayer” includes any person whether or not liable to pay tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_248_TP, and_assoc]

end rule_ITA_248_TP

namespace rule_ITA_248_TCG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition _root_.rule_ITA_248_TCG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “taxable capital gain” has the meaning assigned by s. 38, encoded at ITA-38-A: one half of the capital gain, subject to the zero-gain cases. A definition by cross-reference; the encoding records the reference in this statement rather than as an override edge, since nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, _root_.rule_ITA_248_TCG, and_assoc]

end rule_ITA_248_TCG

end CaLaw.Semantics.NextOtherIncomeTaxAct
