import CaLaw.Rules.CapitalGainsAcb
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCapitalGainsAcb
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_45_1A

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1A.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer acquired property for another purpose and later commenced to use it for gaining or producing income, or acquired it for gaining or producing income and later commenced to use it for another purpose" = true ∧
    x.candidate "For the purposes of Subdivision c, where a taxpayer who acquired property for another purpose commences at a later time to use it for gaining or producing income, or who acquired property for gaining or producing income commences at a later time to use it for another purpose, the taxpayer is deemed to have disposed of the property at that later time for proceeds equal to its fair market value at that time and immediately thereafter reacquired it at a cost equal to that fair market value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1A, and_assoc]

end rule_ITA_45_1A

namespace rule_ITA_45_1B

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1B.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "since acquisition, the property has been regularly used in part for gaining or producing income and in part for some other purpose" = true ∧
    x.premise "for the deemed proceeds rule, the property has been disposed of" = true ∧
    x.candidate "For the purposes of Subdivision c, where property has since acquisition been regularly used in part for gaining or producing income and in part for some other purpose, the taxpayer is deemed to have acquired the non-income-use proportion of the property at a cost equal to the same proportion of the whole property's cost, and on disposition the proceeds of disposition of that proportion are deemed to be the same proportion of the whole property's proceeds." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1B, and_assoc]

end rule_ITA_45_1B

namespace rule_ITA_45_1C

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1C.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "at any time after the taxpayer acquired the property, there has been a change in the relation between regular income-producing use and regular other-purpose use" = true ∧
    x.candidate "For the purposes of Subdivision c, where after acquisition there is a change in the relation between the regular income-producing use and regular other-purpose use of property: (i) if other-purpose use increases, the taxpayer is deemed to have disposed of the property for proceeds equal to the increase proportion of its fair market value at that time and immediately reacquired it at a cost equal to those proceeds; (ii) if other-purpose use decreases, the taxpayer is deemed to have disposed of the property for proceeds equal to the decrease proportion of its fair market value at that time and immediately reacquired it at a cost equal to those proceeds." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1C, and_assoc]

end rule_ITA_45_1C

namespace rule_ITA_45_1D

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1D.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 45(1) is being applied in respect of a non-resident taxpayer" = true ∧
    x.defeats "45(1)(a)" = false ∧
    x.defeats "45(1)(b)" = false ∧
    x.defeats "45(1)(c)" = false ∧
    x.candidate "In applying s. 45(1) in respect of a non-resident taxpayer, every reference to 'gaining or producing income' is read as a reference to 'gaining or producing income from a source in Canada'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_1D, and_assoc]

end rule_ITA_45_1D

namespace rule_ITA_45_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the taxpayer elects in respect of the property in the taxpayer's Part I return of income for the taxation year" = true ∧
    x.premise "for para. (a), s. 45(1)(a)(i) or s. 13(7)(b) would otherwise apply to the property for the year" = true ∧
    x.premise "for para. (b), s. 45(1)(c)(ii) or s. 13(7)(d)(i) would otherwise apply to the property for the year" = true ∧
    x.premise "for para. (c), the taxpayer rescinds the election in the taxpayer's Part I return for a subsequent taxation year" = true ∧
    x.defeats "45(1)(a)" = false ∧
    x.defeats "45(1)(c)" = false ∧
    x.invoked "For the purposes of Subdivision c and s. 13, a taxpayer may elect in the taxpayer's Part I return of income for a taxation year so that: (a) where s. 45(1)(a)(i) or s. 13(7)(b) would otherwise apply, the taxpayer is deemed not to have begun to use the property for gaining or producing income; (b) where s. 45(1)(c)(ii) or s. 13(7)(d)(i) would otherwise apply, the taxpayer is deemed not to have increased income-producing use relative to other-purpose use; and (c) if the taxpayer rescinds the election in a subsequent taxation year's return, (i) where para. (a) applied, the taxpayer is deemed to have begun to use the property for gaining or producing income on the first day of that subsequent year, and (ii) where para. (b) applied, the taxpayer is deemed to have increased regular income-producing use on the first day of that subsequent year by the amount that would have been the increase in the election year if the election had not been made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_2, and_assoc]

end rule_ITA_45_2

namespace rule_ITA_45_3

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_3.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the property was acquired by the taxpayer in whole or in part for gaining or producing income" = true ∧
    x.premise "the property ceases in whole or in part to be used for that purpose and becomes, or becomes part of, the taxpayer's principal residence" = true ∧
    x.premise "the taxpayer notifies the Minister in writing on or before the earlier of (a) 90 days after a Ministerial demand for an election under s. 45(3) is sent, and (b) the taxpayer's filing-due date for the year of actual disposition" = true ∧
    x.defeats "45(1)(a)" = false ∧
    x.defeats "45(1)(c)" = false ∧
    x.invoked "If property acquired in whole or in part for gaining or producing income ceases in whole or in part to be used for that purpose and becomes (or becomes part of) the taxpayer's principal residence, the taxpayer may elect by written notice to the Minister on or before the earlier of 90 days after a Ministerial demand for the election and the taxpayer's filing-due date for the year of actual disposition, whereupon s. 45(1)(a) and s. 45(1)(c) do not apply to deem a disposition and reacquisition at the time of change in use." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_3, and_assoc]

end rule_ITA_45_3

namespace rule_ITA_45_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "any deduction under regulations made under s. 20(1)(a) (capital cost allowance) in respect of the property was allowed for any taxation year ending after 1984 and on or before the change in use" = true ∧
    x.premise "the deduction was allowed to the taxpayer, the taxpayer's spouse or common-law partner, or a trust under which the taxpayer or the taxpayer's spouse or common-law partner is a beneficiary" = true ∧
    x.performed "Notwithstanding s. 45(3), a s. 45(3) election is deemed not to have been made in respect of a change in use of property if any capital cost allowance deduction under regulations made under s. 20(1)(a) has been allowed in respect of the property for any taxation year ending after 1984 and on or before the change in use to the taxpayer, the taxpayer's spouse or common-law partner, or a trust under which either is a beneficiary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_45_4, and_assoc]

end rule_ITA_45_4

namespace rule_ITA_46_2A

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_2A.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer disposed of part of a personal-use property owned by the taxpayer and retained another part of the property" = true ∧
    x.premise "the part is not part of an excluded property (s. 46(5), encoded in ita-capital-gains-core) disposed of in circumstances to which s. 110.1(1) or the s. 118.1(1) definitions total charitable gifts, total cultural gifts or total ecological gifts apply" = true ∧
    x.defeats "excluded property gifted under s. 110.1(1) or s. 118.1(1)" = false ∧
    x.candidate "For the purposes of Subdivision c, where a taxpayer disposes of part of a personal-use property (other than part of an excluded property disposed of in charitable/cultural/ecological gift circumstances under s. 110.1(1) or s. 118.1(1)) and retains another part, the adjusted cost base of the disposed part immediately before disposition is deemed to be the greater of its adjusted cost base otherwise determined and the part's ACB proportion of $1,000. In the typed formula, partAcbFraction supplies the ratio (partAcb / wholePropertyAcb) as one exact rational amount because Expr has no division by a variable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_2A, and_assoc]

end rule_ITA_46_2A

namespace rule_ITA_46_2B

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_2B.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer disposed of part of a personal-use property owned by the taxpayer and retained another part of the property" = true ∧
    x.premise "the part is not part of an excluded property (s. 46(5), encoded in ita-capital-gains-core) disposed of in circumstances to which s. 110.1(1) or the s. 118.1(1) definitions total charitable gifts, total cultural gifts or total ecological gifts apply" = true ∧
    x.defeats "excluded property gifted under s. 110.1(1) or s. 118.1(1)" = false ∧
    x.candidate "For the purposes of Subdivision c, where a taxpayer disposes of part of a personal-use property (other than part of an excluded property gifted under s. 110.1(1) or s. 118.1(1)) and retains another part, the proceeds of disposition of the disposed part are deemed to be the greater of its proceeds of disposition otherwise determined and the proportional $1,000 amount determined under s. 46(2)(a)(ii). In the typed formula, partAcbFraction supplies the ratio (partAcb / wholePropertyAcb) as one exact rational amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_2B, and_assoc]

end rule_ITA_46_2B

namespace rule_ITA_46_3

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_3.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the properties are personal-use properties of the taxpayer that would ordinarily be disposed of in one disposition as a set" = true ∧
    x.premise "they have been disposed of by more than one disposition so that all have been acquired by one person or by a group of persons not dealing with each other at arm's length" = true ∧
    x.premise "immediately before the first disposition, the properties had a total fair market value greater than $1,000" = true ∧
    x.candidate "For the purposes of Subdivision c, where personal-use properties of a taxpayer that would ordinarily be disposed of in one disposition as a set have been disposed of by more than one disposition so that all are acquired by one person or a non-arm's-length group, and had a total fair market value greater than $1,000 immediately before the first disposition, the properties are deemed to be a single personal-use property and each disposition is deemed to be a disposition of a part of that property (engaging s. 46(2))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_3, and_assoc]

end rule_ITA_46_3

namespace rule_ITA_46_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "there is a decrease in the fair market value of personal-use property of a corporation, partnership or trust" = true ∧
    x.premise "it may reasonably be regarded that because of that decrease, the taxpayer's gain from disposing of a share of the corporation or an interest in the trust or partnership became a loss or is less than it would have been, or the taxpayer's loss is greater than it would have been" = true ∧
    x.candidate "Where it may reasonably be regarded that, because of a decrease in the fair market value of personal-use property of a corporation, partnership or trust, a taxpayer's gain from disposing of a share of the corporation or an interest in the trust or partnership became a loss or was reduced, or the taxpayer's loss was increased, the gain or loss is deemed to be the amount it would have been had the decrease not occurred." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_46_4, and_assoc]

end rule_ITA_46_4

namespace rule_ITA_47_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the acquisition occurs at a particular time after 1971" = true ∧
    x.premise "the taxpayer already owns one or more identical properties acquired after 1971 and acquires one or more newly-acquired identical properties" = true ∧
    x.candidate "Where after 1971 a taxpayer who owns one or more identical properties acquired after 1971 acquires one or more additional identical properties ('newly-acquired properties'), then for computing the adjusted cost base of each identical property at any subsequent time: (a) each previously-acquired property is deemed disposed of immediately before acquisition for proceeds equal to its ACB immediately before acquisition; (b) each identical property is deemed acquired at a cost equal to (total prior ACBs + cost of newly-acquired properties determined without reference to s. 47) divided by the total number of identical properties owned immediately after (or the s. 47(2) quotient for bonds/obligations); (c) an amount A/B (total prior s. 53(2)(g.1) deductions divided by the same count or s. 47(2) quotient) is deducted in computing each property's ACB; and (d) the same amount determined under (c) is added in computing each property's ACB (carrying forward s. 53(2)(g.1) debt-forgiveness/cost-reduction tracking). Prose formula only: Expr has no division by a variable count B." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1, and_assoc]

end rule_ITA_47_1

namespace rule_ITA_47_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the group of identical properties referred to in s. 47(1) consists of identical bonds, debentures, bills, notes or similar obligations issued by a debtor" = true ∧
    x.defeats "47(1)" = false ∧
    x.candidate "For the purposes of s. 47(1), where a group of identical properties is a group of identical bonds, debentures, bills, notes or similar obligations issued by a debtor, the divisor in s. 47(1)(b)(ii) is read as the quotient obtained when the total principal amounts of all such identical obligations owned immediately after acquisition is divided by the principal amount of the particular obligation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_2, and_assoc]

end rule_ITA_47_2

namespace rule_ITA_47_3

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_3.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property is a security within the meaning of s. 7(7) acquired after February 27, 2000" = true ∧
    x.premise "(a) acquired in circumstances to which s. 7(1.1), (1.5) or (8) or s. 147(10.1) applies, OR (b) s. 7(1.31) applies to the security" = true ∧
    x.candidate "For the purpose of s. 47(1), a security (within the meaning of s. 7(7)) acquired by a taxpayer after February 27, 2000 is deemed not to be identical to any other security acquired by the taxpayer if (a) it is acquired in circumstances to which any of s. 7(1.1), 7(1.5), 7(8) or 147(10.1) applies, or (b) it is a security to which s. 7(1.31) applies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_3, and_assoc]

end rule_ITA_47_3

namespace rule_ITA_47_1_26_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_26_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_26_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applied to words and expressions in s. 47.1(27) and s. 47.1(28) insofar as not inconsistent with those subsections" = true ∧
    x.candidate "Words and expressions used in s. 47.1(27) and s. 47.1(28) have the meanings assigned to them by s. 47.1(1) to (26) of the Income Tax Act, R.S.C. 1952, c. 148, as they read on July 1, 1986 (English) or January 1, 1986 (French: 'au 1er janvier 1986'), insofar as not inconsistent with s. 47.1(27) and s. 47.1(28). Bilingual escalation (R. v. Daoust): the English and French reference dates conflict by six months with no shared reading (both languages use January 1, 1986 in subsections (27) and (28))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_26_1, and_assoc]

end rule_ITA_47_1_26_1

namespace rule_ITA_47_1_27

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_27.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_27 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "former s. 47.1(10)(f) as it read on January 1, 1986 applied to the pre-1986 termination of an indexed security investment plan under which the taxpayer was a participant" = true ∧
    x.candidate "Notwithstanding any other provision of the Act, where former s. 47.1(10)(f) (R.S.C. 1952, c. 148, as it read on January 1, 1986) applied to the pre-1986 termination of an indexed security investment plan, any amount that would have been deemed under that paragraph to be a capital loss of the taxpayer from the Plan for 1986 or a subsequent taxation year is deemed to be a capital loss of the taxpayer for the 1986 taxation year from the disposition of property in 1986." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_27, and_assoc]

end rule_ITA_47_1_27

namespace rule_ITA_47_1_28

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_28.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_28 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer was a participant under an indexed security investment plan on January 1, 1986" = true ∧
    x.candidate "Where a taxpayer was a participant under an indexed security investment plan on January 1, 1986: (a) each indexed security owned under the Plan on that date is deemed disposed of under the Plan on that date for proceeds A * B / C — where A is the Plan's indexing base on that date determined as if former s. 47.1(3)(a)(i) (R.S.C. 1952, c. 148) were read as 'the fair market value of all indexed securities owned by the taxpayer under the Plan at the end of the preceding taxation year', B is the security's FMV on that date, and C is the FMV of all indexed securities owned under the Plan on that date (prose formula because Expr has no division by variable C); (b) each such security is deemed reacquired outside the Plan immediately after that date at a cost equal to those deemed proceeds; (c) each outstanding put or call option under former s. 47.1(4)(a)(iv)(B) or (C) is deemed closed out on that date at the cost to close out on a prescribed stock exchange in Canada; (d) each such option is deemed written outside the Plan immediately after that date for proceeds equal to that close-out cost; and (e) for greater certainty, the taxpayer's indexed and unindexed gain or loss from the Plan for 1986 is nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_47_1_28, and_assoc]

end rule_ITA_47_1_28

namespace rule_ITA_48_1_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "the taxpayer is an individual owning capital property that is a share of a class of the capital stock of a corporation" = true ∧
    x.premise "at that time the corporation is a small business corporation and immediately after that time ceases to be one because a class of its or another corporation's shares is listed on a designated stock exchange" = true ∧
    x.premise "the individual elects in prescribed form to have s. 48.1 apply" = true ∧
    x.defeats "ss. 7, 35, 110(1)(d.1), 120.4(4) and 120.4(5)" = false ∧
    x.invoked "Where at any time in a taxation year an individual owns capital property that is a share of a corporation that at that time is a small business corporation and immediately thereafter ceases to be one because a class of its or another corporation's shares is listed on a designated stock exchange, and the individual elects in prescribed form, the individual is deemed — except for ss. 7 and 35, s. 110(1)(d.1), and s. 120.4(4) and (5) — (c) to have disposed of the share at that time for proceeds equal to the greater of its adjusted cost base and the lesser of its fair market value and the designated amount, and (d) to have immediately reacquired the share at a cost equal to those proceeds." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_1, and_assoc]

end rule_ITA_48_1_1

namespace rule_ITA_48_1_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "the individual makes an election under s. 48.1(1) for a taxation year" = true ∧
    x.performed "An election made under s. 48.1(1) by an individual for a taxation year must be made on or before the individual's filing-due date for the year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_2, and_assoc]

end rule_ITA_48_1_2

namespace rule_ITA_48_1_3

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_3.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "the election referred to in s. 48.1(2) was not made on or before the individual's filing-due date" = true ∧
    x.premise "on or before the day that is 2 years after that filing-due date, the election is made in prescribed form and an estimate of the penalty is paid when the election is made" = true ∧
    x.invoked "Where a s. 48.1(1) election was not made on or before the filing-due date in s. 48.1(2), the election is deemed for the purposes of s. 48.1(1) and s. 48.1(2) to have been made on that day if, on or before 2 years after that day, (a) the election is made in prescribed form, and (b) an estimate of the s. 48.1(4) penalty is paid when the election is made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_3, and_assoc]

end rule_ITA_48_1_3

namespace rule_ITA_48_1_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "an individual makes a late-filed election under s. 48.1(3)(a)" = true ∧
    x.premise "monthsLate is the count of months or part-months from the s. 48.1(2) day to the day the election is made" = true ∧
    x.incident "For the purposes of s. 48.1, the penalty for a late-filed election under s. 48.1(3)(a) is the lesser of (a) 1/4 of 1% (0.25%) of the excess, if any, of the s. 48.1(1) deemed proceeds over the share's adjusted cost base for each month or part of a month in the late period starting on the day referred to in s. 48.1(2) (the filing-due date) and ending on the day the election is made, and (b) $100 multiplied by the number of months all or part of which fall in that period. Bilingual note: French s. 48.1(4)(a) says 'date d'exigibilité du solde visée au paragraphe (2)' (balance-due day), whereas both English and French s. 48.1(2) specify the filing-due date ('date d'échéance de production'); the typed formula takes the period length monthsLate as an input." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_4, and_assoc]

end rule_ITA_48_1_4

namespace rule_ITA_48_1_5

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_5.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and the individual" = true ∧
    x.premise "a late-filed election under s. 48.1(3)(a) has been made" = true ∧
    x.premise "the individual's payment duty arises upon notice of assessment for any unpaid excess" = true ∧
    x.performed "The Minister must, with all due dispatch, examine each late-filed election under s. 48.1(3)(a), assess the penalty payable, and send a notice of assessment to the individual, and the individual must pay forthwith to the Receiver General the excess, if any, of the assessed penalty over all amounts previously paid on account of that penalty." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_48_1_5, and_assoc]

end rule_ITA_48_1_5

namespace rule_ITA_49_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a taxpayer grants an option" = true ∧
    x.premise "the option is not (a) an option to acquire or dispose of a principal residence, (b) an option granted by a corporation to acquire shares, bonds or debentures to be issued by it, or (c) an option granted by a trust to acquire units to be issued by the trust" = true ∧
    x.defeats "49(3)" = false ∧
    x.defeats "49(3.1)" = false ∧
    x.defeats "options for a principal residence, corporate treasury securities, or trust units" = false ∧
    x.candidate "Subject to s. 49(3) and s. 49(3.1), for the purposes of Subdivision c, the granting of an option — other than (a) an option to acquire or dispose of a principal residence, (b) an option granted by a corporation to acquire shares, bonds or debentures to be issued by it, or (c) an option granted by a trust to acquire units to be issued by the trust — is a disposition of property whose adjusted cost base to the grantor immediately before the grant is nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_1, and_assoc]

end rule_ITA_49_1

namespace rule_ITA_49_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an option described in s. 49(1)(b) expires" = true ∧
    x.premise "neither exception (a) (arm's-length at both grant and expiry) nor exception (b) (resource-expense consideration agreement) applies" = true ∧
    x.defeats "arm's-length options and resource-expense options" = false ∧
    x.candidate "If an option described in s. 49(1)(b) (granted by a corporation to acquire shares, bonds or debentures to be issued by it) expires, the corporation is deemed to have disposed of capital property at that time for proceeds equal to the proceeds received for granting the option, with a deemed adjusted cost base of nil, unless (a) the option is held at expiry by an arm's-length person and was granted to an arm's-length person at grant, or (b) the option is to acquire shares in consideration for incurring Canadian exploration/development/oil-and-gas property expenses under s. 66(15), 66.1(6), 66.2(5) or 66.4(5)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_2, and_assoc]

end rule_ITA_49_2

namespace rule_ITA_49_2_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_2_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an option referred to in s. 49(1)(c) expires" = true ∧
    x.premise "the option is held at expiry by a person not dealing at arm's length with the trust, OR was granted to a person not dealing at arm's length with the trust at grant" = true ∧
    x.candidate "If an option referred to in s. 49(1)(c) (granted by a trust to acquire units to be issued by it) expires, and the option is held at expiry by a person not dealing at arm's length with the trust or was granted to a person not dealing at arm's length with the trust at grant, (a) the trust is deemed to have disposed of capital property at expiry for proceeds equal to the proceeds received for granting the option, and (b) its adjusted cost base immediately before expiry is deemed to be nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_2_1, and_assoc]

end rule_ITA_49_2_1

namespace rule_ITA_49_3

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an option to acquire property is exercised so that property is disposed of by a vendor or acquired by a purchaser" = true ∧
    x.candidate "Where an option to acquire property is exercised so that property is disposed of by a vendor or acquired by a purchaser, for computing each taxpayer's income the granting and exercise of the option are deemed not to be dispositions of property, and (a) the consideration received by the vendor for the option is included in the vendor's proceeds of disposition of the property, and (b) the purchaser's cost of the property includes (i) where s. 53(1)(j) applied because a non-arm's-length person was deemed to receive a s. 7 benefit, that person's ACB of the option immediately before last disposing of it, or (ii) in any other case, the purchaser's ACB of the option." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3, and_assoc]

end rule_ITA_49_3

namespace rule_ITA_49_3_01

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_01.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a taxpayer exercises an option to acquire a specified property" = true ∧
    x.candidate "Where a taxpayer exercises an option to acquire a specified property, (a) the total of all amounts deducted under s. 53(2)(g.1) in computing the taxpayer's adjusted cost base of the option immediately before exercise is deducted after that time in computing the taxpayer's ACB of the specified property, and (b) that same amount is added after that time in computing the ACB of the specified property (carrying forward s. 53(2)(g.1) debt-forgiveness/cost-reduction tracking across option exercise)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_01, and_assoc]

end rule_ITA_49_3_01

namespace rule_ITA_49_3_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an option to dispose of property is exercised so that property is disposed of by a vendor or acquired by a purchaser" = true ∧
    x.candidate "Where an option to dispose of property (a put option) is exercised so that property is disposed of by a vendor or acquired by a purchaser, for computing each taxpayer's income the granting and exercise of the option are deemed not to be dispositions of property, and there is deducted (a) in computing the vendor's proceeds of disposition of the property, the vendor's adjusted cost base of the option, and (b) in computing the purchaser's cost of the property, the consideration received by the purchaser for the option." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_1, and_assoc]

end rule_ITA_49_3_1

namespace rule_ITA_49_3_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "the taxpayer is an individual other than a trust" = true ∧
    x.premise "the individual disposes of property pursuant to the exercise of an option granted by the individual before February 23, 1994" = true ∧
    x.premise "the individual elects in the return of income for the taxation year in which the disposition occurs" = true ∧
    x.defeats "49(3)" = false ∧
    x.invoked "Where an individual (other than a trust) who disposes of property pursuant to the exercise of an option granted by the individual before February 23, 1994 elects in the individual's return of income for the taxation year of disposition, s. 49(3) does not apply in respect of the disposition in computing the individual's income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_3_2, and_assoc]

end rule_ITA_49_3_2

namespace rule_ITA_49_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "an option granted in an initial taxation year is exercised in a subsequent taxation year" = true ∧
    x.premise "the taxpayer filed a return of income for the initial year as required by s. 150" = true ∧
    x.premise "on or before the s. 150 filing deadline for the subsequent year, the taxpayer filed an amended return for the initial year excluding the proceeds received for granting the option" = true ∧
    x.performed "Where an option granted by a taxpayer in an initial taxation year is exercised in a subsequent taxation year, the taxpayer filed a s. 150 return for the initial year, and on or before the s. 150 filing deadline for the subsequent year the taxpayer files an amended return for the initial year excluding the option-grant proceeds from income, the Minister must make such reassessment of tax, interest or penalties for the initial year as is necessary to give effect to the exclusion." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_4, and_assoc]

end rule_ITA_49_4

namespace rule_ITA_49_5

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_5.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer granted an original option to which s. 49(1), 49(2) or 49(2.1) applies" = true ∧
    x.premise "the taxpayer grants one or more extensions or renewals of that original option" = true ∧
    x.defeats "49(4)" = false ∧
    x.candidate "Where a taxpayer who granted an original option to which s. 49(1), 49(2) or 49(2.1) applies grants one or more extensions or renewals of it: (a) for s. 49(1), 49(2) and 49(2.1), each extension or renewal is deemed to be the granting of an option when granted; (b) for s. 49(2) to (4) and subpara. (b)(iv) of the s. 248(1) definition of disposition, the original option and each extension or renewal are deemed to be the same option; and (c) s. 49(4) is read as if the original grant year and each extension or renewal year were all initial years." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_49_5, and_assoc]

end rule_ITA_49_5

namespace rule_ITA_50_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "para. (a): a non-PUP debt owing at year-end is established by the taxpayer to have become a bad debt in the year; OR para. (b): a non-PUP corporate share owned at year-end satisfies (i) bankruptcy, (ii) Winding-up and Restructuring Act s. 6 insolvency and winding-up order, or (iii) insolvency, no business carried on by it or a controlled corporation, nil FMV, and reasonable expectation of dissolution/winding-up without resuming business" = true ∧
    x.premise "the taxpayer elects in the taxpayer's return of income for the year to have s. 50(1) apply" = true ∧
    x.defeats "debts arising from dispositions of personal-use property" = false ∧
    x.defeats "shares received as consideration for dispositions of personal-use property" = false ∧
    x.invoked "For the purposes of Subdivision c, where at the end of a taxation year (a) a debt owing to a taxpayer (other than a debt in respect of the disposition of personal-use property) is established by the taxpayer to have become a bad debt in the year, or (b) the taxpayer owns a share (other than one received as consideration for personal-use property) of a corporation that (i) became bankrupt in the year, (ii) is an insolvent Winding-up and Restructuring Act s. 6 corporation subject to a winding-up order made in the year, or (iii) at year-end is insolvent, neither it nor a controlled corporation carries on business, the share's FMV is nil, and it is reasonable to expect dissolution/winding-up without resuming business, and the taxpayer elects in the year's return, the taxpayer is deemed to have disposed of the debt or share at year-end for nil proceeds and immediately reacquired it after year-end at nil cost." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_1, and_assoc]

end rule_ITA_50_1

namespace rule_ITA_50_1_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_1_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer was deemed because of s. 50(1)(b)(iii) to have disposed of a share at the end of a taxation year" = true ∧
    x.premise "the taxpayer or a person not dealing at arm's length owns the share at the earliest time during the immediately following 24-month period that the corporation or a corporation controlled by it carries on business" = true ∧
    x.candidate "Where a taxpayer was deemed because of s. 50(1)(b)(iii) to have disposed of a share at year-end, and the taxpayer or a non-arm's-length person owns the share at the earliest time during the immediately following 24-month period when the corporation or a corporation controlled by it carries on business, that owner is deemed to have disposed of the share at that earliest time for proceeds equal to its adjusted cost base to the taxpayer immediately before the s. 50(1)(b)(iii) disposition and immediately reacquired it at a cost equal to those proceeds." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_1_1, and_assoc]

end rule_ITA_50_1_1

namespace rule_ITA_50_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "at the end of a taxation year, a debt that is personal-use property of the taxpayer is owing by a person with whom the taxpayer deals at arm's length" = true ∧
    x.premise "the debt is established by the taxpayer to have become a bad debt in the year" = true ∧
    x.candidate "Where at the end of a taxation year a debt that is personal-use property of a taxpayer is owing by an arm's-length person and is established to have become a bad debt in the year, (a) the taxpayer is deemed to have disposed of it at year-end for proceeds equal to the excess, if any, of its adjusted cost base immediately before year-end over the taxpayer's gain, if any, from the disposition of the personal-use property whose proceeds included the debt, and (b) the taxpayer is deemed to have immediately reacquired it at a cost equal to those proceeds (allowing a capital loss up to the prior PUP gain)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_2, and_assoc]

end rule_ITA_50_2

namespace rule_ITA_50_3

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_3.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the trust was at the end of 1985 governed by a registered home ownership savings plan within former s. 146.2(1)(h)" = true ∧
    x.candidate "Each trust governed at the end of 1985 by a registered home ownership savings plan (within former s. 146.2(1)(h), R.S.C. 1952, c. 148, as applicable to 1985) is deemed to have disposed, immediately before 1986, of each property it held at that time for proceeds equal to its fair market value and to have reacquired it immediately after 1985 at a cost equal to that fair market value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_50_3, and_assoc]

end rule_ITA_50_3

namespace rule_ITA_51_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a share of the capital stock of a corporation is acquired by the taxpayer from the corporation in exchange for capital property that is (a) another share of the corporation, or (b) a bond, debenture or note of the corporation whose terms confer the right to make the exchange" = true ∧
    x.premise "no consideration other than the share is received by the taxpayer for the convertible property" = true ∧
    x.premise "neither s. 51(2) nor s. 51(4) (ss. 85(1), 85(2), 86) displaces s. 51(1)" = true ∧
    x.defeats "ss. 20(21), 44.1(6), 44.1(7) and 94(2)(m)" = false ∧
    x.candidate "Where a taxpayer acquires a share of a corporation from the corporation in exchange for capital property that is (a) another share of the corporation or (b) a bond, debenture or note of the corporation whose terms confer the right to make the exchange ('convertible property'), and receives no other consideration: (c) except for ss. 20(21), 44.1(6), 44.1(7) and 94(2)(m), the exchange is deemed not a disposition; (d) the cost of all shares of a particular class acquired is deemed to be A * B / C (prior ACB times class FMV divided by all acquired shares' FMV; prose formula because Expr has no division by variable C); (d.1) and (d.2) deduct and add A * B / C of prior s. 53(2)(g.1) deductions per acquired share; (e) for ss. 74.4 and 74.5, the exchange is deemed a transfer to the corporation; and (f) if the convertible property was taxable Canadian property, the acquired share is deemed taxable Canadian property for 60 months after the exchange." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_1, and_assoc]

end rule_ITA_51_1

namespace rule_ITA_51_2D

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_2D.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_2D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "shares were acquired in exchange for convertible property in circumstances where s. 51(1) would otherwise apply" = true ∧
    x.premise "the FMV of the convertible property immediately before the exchange exceeds the FMV of the shares immediately after the exchange" = true ∧
    x.premise "it is reasonable to regard a portion of that excess (the gift portion) as a benefit the taxpayer desired to have conferred on a person related to the taxpayer" = true ∧
    x.premise "s. 51(4) (ss. 85(1), 85(2), 86) does not exclude s. 51(2)" = true ∧
    x.candidate "Notwithstanding s. 51(1), where a conversion would otherwise fall under s. 51(1), the fair market value of the convertible property immediately before the exchange exceeds the fair market value of the acquired shares immediately after, and it is reasonable to regard any portion of that excess ('gift portion') as a benefit the taxpayer desired to confer on a related person, then under s. 51(2)(d) the taxpayer is deemed to have disposed of the convertible property for proceeds equal to the lesser of (i) its adjusted cost base immediately before the exchange plus the gift portion, and (ii) its fair market value immediately before the exchange." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_2D, and_assoc]

end rule_ITA_51_2D

namespace rule_ITA_51_2EF

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_2EF.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_2EF x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions of s. 51(2)(a)-(c) apply and s. 51(4) does not exclude s. 51(2)" = true ∧
    x.candidate "Where s. 51(2) applies to a conversion with a related-person gift portion: under s. 51(2)(e) the taxpayer's capital loss from the disposition of the convertible property is deemed to be nil; and under s. 51(2)(f) the cost of all shares of a particular class acquired is deemed to be that class's FMV proportion of the lesser of (i) the convertible property's ACB immediately before the exchange and (ii) the FMV of all acquired shares plus the capital loss disallowed by para. (e). In the typed formula, classFmvFraction supplies the ratio (classNewFmv / totalNewFmv) as one exact rational amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_2EF, and_assoc]

end rule_ITA_51_2EF

namespace rule_ITA_51_3A

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_3A.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 51(1) applies to an exchange of convertible property described in s. 51(1)(a) ('old shares')" = true ∧
    x.premise "computed at the time of, or any time after, the exchange" = true ∧
    x.candidate "Where s. 51(1) applies to an exchange of old shares (s. 51(1)(a)), in computing the paid-up capital of a particular class of shares of the corporation at or after the exchange, there must be deducted the amount determined by the formula (A - B) * C / A, where A is the total paid-up capital increase across all classes without reference to s. 51(3), B is the paid-up capital of the old shares immediately before the exchange, and C is the paid-up capital increase of the particular class. Because this is an algebraic formula, s. 257 (encoded in ita-capital-gains-core) floors negative results to nil; in the typed formula, pucIncreaseRatio supplies C / A as one exact rational amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_3A, and_assoc]

end rule_ITA_51_3A

namespace rule_ITA_51_3B

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_3B.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 51(1) applied to an exchange of old shares under s. 51(1)(a)" = true ∧
    x.premise "computed at the time of, or any time after, the exchange" = true ∧
    x.candidate "Where s. 51(1) applies to an exchange of old shares, in computing the paid-up capital of a particular class of shares at or after the exchange, there must be added the lesser of (i) the excess, if any, of total s. 84(3), 84(4) or 84(4.1) deemed dividends paid on that class before that time over the total that would have been deemed without s. 51(3)(a), and (ii) the total amounts required by s. 51(3)(a) to be deducted in respect of that class before that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_3B, and_assoc]

end rule_ITA_51_3B

namespace rule_ITA_51_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 85(1), s. 85(2) or s. 86 applies to the exchange" = true ∧
    x.defeats "51(1)" = false ∧
    x.defeats "51(2)" = false ∧
    x.candidate "Application gate (carried as a definition per docs/rule-shape.md): s. 51(1) and s. 51(2) do not apply to any exchange to which s. 85(1), s. 85(2) or s. 86 applies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_4, and_assoc]

end rule_ITA_51_4

namespace rule_ITA_51_1_DEBT

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_1_DEBT.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_1_DEBT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer acquires a bond, debenture or note of a debtor in exchange for capital property that is another bond, debenture or note of the same debtor" = true ∧
    x.premise "the terms of the convertible obligation conferred on the holder the right to make the exchange" = true ∧
    x.premise "the principal amount of the new obligation equals the principal amount of the convertible obligation" = true ∧
    x.candidate "Where a taxpayer acquires a bond, debenture or note of a debtor ('new obligation') in exchange for capital property that is another bond, debenture or note of the same debtor ('convertible obligation'), the convertible obligation's terms conferred the right to make the exchange, and the principal amount of the new obligation equals the principal amount of the convertible obligation, both the cost of the new obligation and the proceeds of disposition of the convertible obligation are deemed equal to the convertible obligation's adjusted cost base immediately before the exchange." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_51_1_DEBT, and_assoc]

end rule_ITA_51_1_DEBT

namespace rule_ITA_52_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer acquired the property after 1971" = true ∧
    x.premise "the particular amount was not at or before that time otherwise added to the cost or included in the ACB of the property" = true ∧
    x.premise "the property is not an annuity contract, a beneficiary's right to enforce payment from a trust, property to which s. 52(2) or s. 52(3) applies, or property acquired from a trust in satisfaction of all or part of a capital interest" = true ∧
    x.premise "the particular amount in respect of the property's value was included (otherwise than under s. 7) in computing income/taxable income/taxable income earned in Canada, or included in a Part XIII paid or credited amount" = true ∧
    x.defeats "52(2)" = false ∧
    x.defeats "52(3)" = false ∧
    x.defeats "s. 7 employee stock-option inclusions" = false ∧
    x.candidate "In applying Subdivision c, a particular amount in respect of a property's value must be added in computing its cost to a taxpayer if (a) acquired after 1971, (b) the amount was not otherwise added to cost or included in ACB at or before that time, (c) the property is not an annuity contract, a trust beneficiary's right to enforce payment, property governed by s. 52(2) or s. 52(3), or property acquired from a trust in satisfaction of a capital interest, and (d) the amount was (i) included (otherwise than under s. 7) in taxable income / taxable income earned in Canada (while non-resident) or income (while resident throughout the year), or (ii) included in an amount paid or credited for Part XIII tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_1, and_assoc]

end rule_ITA_52_1

namespace rule_ITA_52_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property was received after 1971 by a shareholder of a corporation as, on account of, in lieu of payment of, or in satisfaction of a dividend payable in kind" = true ∧
    x.premise "the dividend is not a stock dividend" = true ∧
    x.defeats "stock dividend" = false ∧
    x.candidate "Where any property has after 1971 been received by a shareholder of a corporation as, on account of, in lieu of payment of, or in satisfaction of a dividend payable in kind (other than a stock dividend) on a share, the shareholder is deemed to have acquired the property at a cost equal to its fair market value at that time, and the corporation is deemed to have disposed of the property at that time for proceeds equal to that fair market value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_2, and_assoc]

end rule_ITA_52_2

namespace rule_ITA_52_3A

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_3A.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a shareholder of a corporation received a stock dividend after 1971 on a share owned by the shareholder" = true ∧
    x.premise "either the shareholder is an individual receiving a stock dividend that is a dividend (para. (a)(i)), or the stock dividend is not a dividend (para. (a.1), where stockDividendAmount is nil)" = true ∧
    x.candidate "Where a shareholder receives a stock dividend after 1971 on a share of a corporation, the shareholder is deemed to have acquired the stock-dividend share(s) at a cost equal to the total of: for an individual shareholder where the stock dividend is a dividend (para. (a)(i)), the amount of the stock dividend — or under para. (a.1), nil if the stock dividend is not a dividend — plus under para. (b) any amount included in the shareholder's income under s. 15(1.1). Non-individual shareholders receiving a taxable stock dividend are governed by s. 52(3)(a)(ii) (encoded at ITA-52-3B). In the typed formula, supply stockDividendAmount = 0 when para. (a.1) applies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_3A, and_assoc]

end rule_ITA_52_3A

namespace rule_ITA_52_3B

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_3B.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a non-individual shareholder received after 1971 a stock dividend that is a dividend" = true ∧
    x.premise "netDeductible112 excludes any portion of the s. 112(1) deduction attributable to post-1971 safe income that would not be subject to s. 55(2)" = true ∧
    x.defeats "safe-income portion of s. 112(1) deductible dividend" = false ∧
    x.candidate "Where a non-individual shareholder (such as a corporation) receives after 1971 a stock dividend that is a dividend, the shareholder is deemed under s. 52(3)(a)(ii) and (b) to acquire the share(s) at a cost equal to the sum of: clause (A), the excess, if any, of lesser(amount of stock dividend, FMV of stock dividend) over the net s. 112(1) deductible portion (excluding safe-income-protected portions not subject to s. 55(2)); clause (B), the deemed s. 55(2)(c) gain plus the excess, if any, of the s. 55(2.3)(b) reduction over clause (A); and para. (b), any s. 15(1.1) income inclusion." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_3B, and_assoc]

end rule_ITA_52_3B

namespace rule_ITA_52_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property was acquired by the taxpayer after 1971 as a prize in connection with a lottery scheme" = true ∧
    x.candidate "Where any property has been acquired by a taxpayer at any time after 1971 as a prize in connection with a lottery scheme, the taxpayer is deemed to have acquired the property at a cost equal to its fair market value at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_4, and_assoc]

end rule_ITA_52_4

namespace rule_ITA_52_7

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_7.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a corporation disposes of property to another corporation in a transaction to which s. 219(1)(l) applies" = true ∧
    x.premise "the corporation receives a share of a particular class of the other corporation as consideration" = true ∧
    x.candidate "Notwithstanding any other provision of the Act, where a corporation disposes of property to another corporation in a transaction to which s. 219(1)(l) applies (branch-tax incorporation), the cost to it of any share of a particular class of the other corporation received as consideration is deemed to be the lesser of its cost otherwise determined immediately after the disposition and the paid-up capital increase of that class resulting from issuing the share." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_7, and_assoc]

end rule_ITA_52_7

namespace rule_ITA_52_8

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_8.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a corporation becomes resident in Canada at a given time" = true ∧
    x.premise "the shareholder is not resident in Canada at that time" = true ∧
    x.premise "the share was not taxable Canadian property immediately before that time" = true ∧
    x.defeats "shares that were taxable Canadian property immediately before immigration" = false ∧
    x.candidate "Notwithstanding any other provision of the Act, where at any time a corporation becomes resident in Canada, the cost to any shareholder who is not resident in Canada at that time of any share of the corporation — other than a share that was taxable Canadian property immediately before that time — is deemed to be equal to the fair market value of the share at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_52_8, and_assoc]

end rule_ITA_52_8

namespace rule_ITA_53_1A

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1A.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (b): the property is a share of a corporation resident in Canada" = true ∧
    x.premise "para. (c): post-1971 non-loan capital contribution to a corporation, excluding s. 85.1(3)/95(2)(c) foreign affiliate dispositions, s. 85 elected dispositions (subject to s. 53(1.1)), and any part reasonably regarded as a benefit conferred on a related person other than the corporation" = true ∧
    x.premise "para. (f.1): both transferor and transferee are taxable Canadian corporations, para. 53(1)(f.2) does not apply, and the capital loss was deemed nil under s. 40(2)(e.1) (or pre-1996 predecessor)" = true ∧
    x.premise "para. (f.11): transferor is neither non-resident nor tax-exempt under Part I (or is an eligible Canadian partnership under s. 80(1)), neither para. (f.1) nor (f.2) applies, and the capital loss was deemed nil under s. 40(2)(e.1) (or pre-1996 s. 85(4)(a))" = true ∧
    x.premise "para. (n): surveying/valuation costs were not deducted in computing income for any taxation year and are not attributable to any other property" = true ∧
    x.premise "each other listed paragraph applies to the specific property class and timing condition stated in s. 53(1)" = true ∧
    x.defeats "safe-income portion of s. 112(1) deductible deemed dividend under s. 53(1)(b)" = false ∧
    x.defeats "53(1.1)" = false ∧
    x.candidate "In computing the adjusted cost base of property to a taxpayer at any time, applicable positive adjustments under s. 53(1) (corporate, share, stop-loss, option, real-property, wash and derivative-forward paragraphs) must be added to cost: (a) s. 40(3) negative-ACB deemed gain; (b) s. 84(1) deemed dividends on resident-corporation shares exceeding net s. 112(1) deductions (excluding safe-income portions not subject to s. 55(2)); (b.1) s. 128.1(1)(c.2) immigration deemed dividends while resident; (c) post-1971 capital contributions to a corporation (excluding loans, s. 85.1(3)/95(2)(c) foreign affiliate transfers, and subject to s. 53(1.1) s. 85 elections), proportional to FMV increase and excluding related-person benefits; (d) s. 92 foreign affiliate share additions; (d.01) s. 139.1(16)(l) demutualization additions; (d.3) s. 18(2)/(3.1) disallowed land/building expenses of a specified shareholder; (f) superficial-loss add-back on substituted property net of s. 112(3)/(3.1)/(3.2) reductions; (f.1), (f.11), (f.12) and (f.2) stop-loss add-backs under s. 40(2)(e.1)/(e.2), s. 40(3.6)(b) and pre-1996 predecessors; (j) s. 7 employee security benefit inclusions (including post-Feb 27, 2000 deferred benefits ignoring s. 7(1.1)/(8)); (n) reasonable non-deducted surveying or valuation costs; (o) s. 43.1(2)(b) life-interest real property additions; (q) wash add-backs under s. 53(4)(b), 53(5)(b) [statutory reference; substantive add-back sits at s. 53(5)(f)], 53(6)(b), 47(1)(d), 49(3.01)(b), 51(1)(d.2) [FR: 51(1)b.2)], 86(4)(b), 87(5.1)(b)/(6.1)(b); and (s)-(t) s. 12(1)(z.7)(i)/(ii) derivative forward agreement inclusions. Prose formulas only: the floored subtractions in paras. (b) and (f) and the proportion in para. (f.12) are carried in prose because this rule aggregates 18 adjustment paragraphs. Remaining s. 53(1) paragraphs are encoded at ITA-53-1B." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1A, and_assoc]

end rule_ITA_53_1A

namespace rule_ITA_53_1B

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1B.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (e)(i): excludes partnership income shares under s. 96(1.1) agreements and computes without listed capital-gains fractions and provisions" = true ∧
    x.premise "para. (e)(ix): excludes assistance received as an excluded loan as defined in s. 12(11)" = true ∧
    x.premise "para. (e)(xi): the taxpayer's share of partnership income or loss was at any time 10% or more" = true ∧
    x.premise "para. (i): land used in a farming business; loss was non-deductible under s. 31, was not deducted in computing taxable income for the disposition year or any preceding year, does not exceed property taxes and interest included in the loss, and does not exceed remaining proceeds over ACB" = true ∧
    x.premise "para. (p): time is after 2004; para. (r): time is before 2005, the flow-through entity is described in paras. (a)-(f) or (h) of the s. 39.1(1) definition, and the taxpayer disposes of all interests and shares in the entity immediately after that time" = true ∧
    x.premise "each other listed paragraph applies to the specific property class and timing condition stated in s. 53(1)" = true ∧
    x.defeats "257" = false ∧
    x.defeats "excluded loans under s. 12(11)" = false ∧
    x.candidate "In computing the adjusted cost base of property at any time, applicable positive adjustments under the remaining paragraphs of s. 53(1) (partnerships, trusts, funds, flow-through entities, debt, land, farming and expropriation) must be added to cost: (d.1) s. 91(1)/(3) FAPI trust-interest inclusions; (d.2) s. 132.1(2) mutual fund trust unit additions; (e) partnership-interest additions across subparas. (i)-(xiii) (income shares without capital-gains fractions and listed exclusions, capital/life-insurance dividends, net life-insurance death proceeds including post-March 21, 2016 rules where clause (D) reads ACB in the absence of s. 257 [note: FR chapeau omits clause (D)], non-loan capital contributions excluding related-partner benefits, s. 80.2(1) non-deductible payments, s. 70(2) rights/things at death excluding s. 96(1.5) interests, s. 40(3.1)/98(1)(c)/98.1(1)(c) deemed gains, resource-pool adjustments, net resource assistance excluding s. 12(11) excluded loans, s. 97 additions, 10%-partner s. 18(2)/(3.1) land/building costs, s. 110.6(23)(a) additions, and ITC/clean-economy recapture under ss. 127(30), 127.45(17), 127.48, 127.49(17), 127.491, 211.92; subpara. (xiv) repealed); (g)-(g.1) s. 16(2)/(3) debt discounts and s. 16(6)(a)(i) indexed debt inclusions; (h) s. 18(2) disallowed land interest and property taxes; (i) s. 31 restricted farm losses not deducted in taxable income for the disposition year or any preceding year, capped at property taxes/interest included in the loss and at remaining capital gain; (k) s. 80.1(2)(b) expropriation asset additions; (l) s. 138.1 segregated fund trust additions; (m) s. 94.1(1) / s. 95(1) offshore investment fund inclusions; and (p) and (r) post-2004 and pre-2005 flow-through entity exempt capital gains balance allocations (A * B / C, where para. (r) reduces A by s. 39.1 capital-gain reductions and twice s. 39.1 taxable-capital-gain or business-income reductions). Prose formulas only: the floored subtractions in paras. (e)(iii), (e)(iii)(D), (e)(ix) and (g), and the variable-divisor ratios in paras. (p) and (r), are carried in prose because this rule aggregates 12 adjustment paragraphs." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1B, and_assoc]

end rule_ITA_53_1B

namespace rule_ITA_53_1_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property was disposed of before May 7, 1974" = true ∧
    x.premise "the taxpayer and the corporation made a s. 85 election in respect of the property" = true ∧
    x.premise "the consideration received by the taxpayer did not include shares of the corporation's capital stock" = true ∧
    x.candidate "For the purposes of s. 53(1)(c), where property was disposed of before May 7, 1974 under a s. 85 election between the taxpayer and the corporation and the consideration received did not include shares of the corporation, the disposition is deemed to be a contribution of capital equal to the excess, if any, of the elected amount over the fair market value at disposition of any consideration received." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1_1, and_assoc]

end rule_ITA_53_1_1

namespace rule_ITA_53_1_2

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1_2.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applied for the purposes of s. 53(1)(r) (pre-2005 complete disposition of flow-through entity interests/shares)" = true ∧
    x.premise "the total fair market value of all the taxpayer's interests in and shares of the flow-through entity is nil at disposition" = true ∧
    x.candidate "For the purposes of s. 53(1)(r), if the fair market value of all of a taxpayer's interests in and shares of a flow-through entity is nil when the taxpayer disposes of them before 2005, the fair market value of each such interest or share at that time is deemed to be $1 (avoiding 0/0 division in the s. 53(1)(r) formula)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_1_2, and_assoc]

end rule_ITA_53_1_2

namespace rule_ITA_53_2A

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2A.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (a)(i): dividends received after 1971 other than taxable dividends or full s. 83(2)/(2.1) elected dividends" = true ∧
    x.premise "para. (b)(i)(B): PUC returns received on a foreign affiliate share on or before August 19, 2011, or after August 19, 2011 where a qualifying return of capital under s. 90(3)" = true ∧
    x.premise "para. (e): share or right acquired before August 1976; para. (f): payment or loan made before April 20, 1983 to a joint exploration corporation" = true ∧
    x.premise "para. (u): property was at the end of February 22, 1994 a non-qualifying real property within s. 110.6(1) for 1994; para. (v): taxpayer elected under s. 110.6(19)" = true ∧
    x.premise "each other listed paragraph applies to the specific property class and timing condition stated in s. 53(2)" = true ∧
    x.defeats "PUC reductions deemed dividends under s. 84(4) or 84(4.1)" = false ∧
    x.candidate "In computing the adjusted cost base of property to a taxpayer at any time, applicable negative adjustments under s. 53(2) (shares, loss restriction, part dispositions, resource shares, debt forgiveness, wash, employee rights, 1994 election and derivative forward agreements) must be deducted: (a) resident-corporation shares: non-taxable/non-capital dividends, PUC reductions not deemed dividends under s. 84(4)/(4.1), pre-May 23, 1985 s. 84.1 deductions, s. 84(8) excluded amounts, and s. 44.1(2)(b) rollover reductions; (b) non-resident-corporation shares: s. 80.1(4)(d)/s. 92 foreign affiliate deductions, pre-Aug 20, 2011 or qualifying post-Aug 19, 2011 PUC returns, and non-FA PUC reductions; (b.2) s. 111(4)(c) loss-restriction-event write-downs; (d) s. 43 ACB of previously disposed part; (e), (f), (f.1) and (f.2) pre-Aug 1976 resource shares, pre-April 20, 1983 joint exploration corporation payments/contributions, and s. 66(10.4)(a) deductions; (g) s. 80 prescribed debt-forgiveness reductions; (g.1) wash deductions under s. 53(4)(a), 53(5)(a) [statutory reference; substantive deduction sits at s. 53(5)(e)], 53(6)(a), 47(1)(c), 49(3.01)(a), 51(1)(d.1) [FR: 51(1)b.1)], 86(4)(a), 87(5.1)(a)/(6.1)(a) and s. 80(9)-(11) debt-forgiveness reductions; (t) s. 164(6.1)(b) estate right reductions; (u) s. 110.6(21)(b) reductions for non-qualifying real property at the end of February 22, 1994; (v) s. 110.6(22) reductions following a s. 110.6(19) election; and (w)-(x) s. 20(1)(xx) derivative forward agreement deductions. Remaining s. 53(2) paragraphs are encoded at ITA-53-2B." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2A, and_assoc]

end rule_ITA_53_2A

namespace rule_ITA_53_2B

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2B.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (h): capital interest in a trust, OTHER THAN an interest in a personal trust that has never been acquired for consideration or an interest in a trust described in s. 108(1) paras. (a) to (e.1); under subpara. (i.1), post-1987 payable amounts are deducted only except to the extent included under s. 104(13), subject to Part XIII under s. 212(1)(c), deemed a dividend under s. 104(16), designated by a resident trust under s. 104(20)/(21), or an assessable distribution under s. 218.3(1)" = true ∧
    x.premise "paras. (i) and (j): capital interest in a non-resident trust (or unit of a non-resident unit trust) purchased after 1971 from a non-resident when not TCP and when listed Canadian properties were at least 50% of the FMV of all trust property at purchase time" = true ∧
    x.premise "para. (k): property acquired after 1971; excludes assistance under s. 37(1)(d), s. 65 allowances, prescribed venture-capital/stock-savings assistance, amounts included in income under s. 12(1)(u) or 56(1)(s), and s. 12(11) excluded loans" = true ∧
    x.premise "para. (m): cost deductible otherwise than because of Subdivision c or s. 8(1)(r) for a taxation year ending after 1971" = true ∧
    x.premise "each other listed paragraph applies to the specific property class and timing condition stated in s. 53(2)" = true ∧
    x.defeats "personal trust interests never acquired for consideration and s. 108(1) paras. (a)-(e.1) trusts" = false ∧
    x.defeats "listed excluded assistance items in s. 53(2)(k)(i)(A)-(E)" = false ∧
    x.candidate "In computing the adjusted cost base of property at any time, applicable negative adjustments under the remaining paragraphs of s. 53(2) (partnerships, trusts, segregated funds, government assistance, debt obligations, deductible cost, expropriation and s. 53(2.1) elections) must be deducted: (b.1) s. 91(2)/(4) FAPI trust deductions; (c) partnership-interest deductions across subparas. (i)-(xiii) (loss shares excluding limited partnership losses, deducted limited partnership losses, s. 40(3.12) losses, limited-recourse debt, s. 34.2(11) transitional deductions, resource expenses, charitable gift shares, s. 97 deductions, post-1971 profit/capital distributions [note: FR (c)(v) omits '1971', reading 'après et avant ce moment'], ITC and clean-economy credits under ss. 127(5), 127.44(3), 127.45(6), 127.48(3), 127.49(6), 127.491(10), share-purchase tax credits, 50% of s. 127.3(4) scientific research tax credits, s. 13(7.2) assistance, s. 20(1)(e)(vi) financing fees, s. 110.6(23)(b) reductions, s. 20.01(1) deductions, and s. 247(13)(a) transfer-pricing dividend reductions; subpara. (i)(A.1) repealed); (h) trust capital-interest distributions and credit allocations (50% of s. 127.3(3)), excluding an interest in a personal trust never acquired for consideration and an interest in a trust described in s. 108(1) paras. (a)-(e.1); (i)-(j) non-resident trust/unit-trust 50%-Canadian-resource/TCP unrealized gain adjustments; (k) post-1971 government assistance and s. 127(5)/(6) ITCs net of repayments (excluding listed items (A)-(E)); (l)-(l.1) s. 20(14) accrued bond interest and s. 16(6)(a)(ii)/53(1)(g.1) indexed debt adjustments; (m) cost otherwise deductible (other than under Subdivision c or s. 8(1)(r)); (n) s. 80.1(2)(b) expropriation deductions; (o) s. 98.2(a)/100(3)(a) partnership-property right receipts; (p) pre-May 23, 1985 s. 84.1 / s. 84.2(2) corporate debt deductions; (q) s. 138.1(3)/(4) segregated fund losses; and (s) s. 53(2.1) elected cost reductions net of legally obligated repayments (note: ITA-53-2.1 is kind permission and therefore cannot appear in definition-only defLinks). Prose formulas only: the floored subtractions in paras. (i), (j), (k) and (s) and the 50% rates in (c)(viii) and (h)(iv) are carried in prose because this rule aggregates 14 adjustment paragraphs." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2B, and_assoc]

end rule_ITA_53_2B

namespace rule_ITA_53_2_1

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2_1.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "the taxpayer receives an amount in the taxation year that would, but for s. 53(2.1), be included in income under s. 12(1)(x) in respect of the cost of property other than depreciable property" = true ∧
    x.premise "the property was acquired in the year, in the 3 preceding taxation years, or in the following taxation year" = true ∧
    x.premise "the taxpayer elects on or before the Part I return due date for the year (or for the following year if the property is acquired in the following year)" = true ∧
    x.premise "where the taxpayer disposed of the property before the year, the maximum reducible amount is nil under para. (c) (not reflected in the non-disposed typed formula)" = true ∧
    x.defeats "depreciable property" = false ∧
    x.invoked "For the purpose of s. 53(2)(s), where a taxpayer receives an amount in a taxation year that would otherwise be included in income under s. 12(1)(x) in respect of the cost of non-depreciable property acquired in the year, the 3 preceding taxation years, or the following taxation year, the taxpayer may elect on or before the filing-due date for the year (or for the following year if acquired then) to reduce the property's cost by a specified amount not exceeding the least of (a) the ACB at acquisition without s. 53(2)(s), (b) the amount received, and (c) nil if the taxpayer disposed of the property before the year. The typed formula encodes the ceiling when the property was not disposed of before the year; when disposed of before the year, para. (c) fixes the ceiling at nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_2_1, and_assoc]

end rule_ITA_53_2_1

namespace rule_ITA_53_4

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_4.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a person or partnership ('vendor') disposes of a specified property in a taxation year" = true ∧
    x.premise "proceeds of disposition are determined under one of the listed rollover or deemed-disposition provisions (including s. 48.1(1)(c), ss. 70, 73, 85(1), 87(4)(a)/(c), 88(1)(a), 97(2), 98(2), 98(3)(f)/(5)(f), 104(4), 107(2)(a)/(2.1)(a), 107.4(3)(a), 111(4)(e), or 128.1)" = true ∧
    x.premise "a transferee acquires or reacquires the property at or immediately after that time" = true ∧
    x.candidate "If a vendor (person or partnership) disposes of a specified property with proceeds determined under s. 48.1(1)(c) [French: alinéa 48.1(1)a)], s. 70, s. 73, s. 85(1), s. 87(4)(a)/(c), s. 88(1)(a), s. 97(2), s. 98(2), s. 98(3)(f)/(5)(f), s. 104(4), s. 107(2)(a)/(2.1)(a), s. 107.4(3)(a), s. 111(4)(e) or s. 128.1, then (a) there must be deducted after that time in computing the transferee's ACB of the property the excess, if any, of (i) total s. 53(2)(g.1) deductions in computing the vendor's ACB immediately before disposition over (ii) what the vendor's capital gain would be without s. 40(1)(a)(iii) and s. 100(2), and (b) that same amount must be added after that time in computing the transferee's ACB (carrying forward s. 53(2)(g.1) debt-forgiveness/cost-reduction history)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_4, and_assoc]

end rule_ITA_53_4

namespace rule_ITA_53_5

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_5.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a vendor disposes of a specified property to a transferee in a taxation year" = true ∧
    x.premise "immediately before disposition, vendor and transferee do not deal at arm's length (with s. 80(2)(j), ignoring transferee's s. 251(5)(b) acquisition rights in the series)" = true ∧
    x.premise "proceeds of disposition are not determined under any provision referred to in s. 53(4)" = true ∧
    x.defeats "53(4)" = false ∧
    x.candidate "Where (a) a vendor disposes of a specified property to a transferee, (b) immediately before disposition they do not deal at arm's length (or would not if s. 80(2)(j) applied), (c) para. (b) would still apply ignoring transferee rights under s. 251(5)(b) to acquire the specified property or other property in the series, and (d) proceeds are not determined under any provision listed in s. 53(4), then (e) there must be deducted after that time in computing the transferee's ACB the excess, if any, of total s. 53(2)(g.1) deductions in the vendor's ACB immediately before disposition over what the vendor's capital gain would be without s. 40(1)(a)(iii) and s. 100(2), and (f) that same amount must be added after that time in computing the transferee's ACB." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_5, and_assoc]

end rule_ITA_53_5

namespace rule_ITA_53_6

abbrev CaseFacts := Findings (AcbCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_6.acbCond.any (evalAcbCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "capital property that is a specified property is acquired by a new corporate entity as a result of the amalgamation or merger of 2 or more predecessor corporations" = true ∧
    x.premise "the predecessor's s. 53(2)(g.1) deductions are not otherwise deducted under s. 53(2)(g.1) in computing the new entity's ACB" = true ∧
    x.defeats "amounts already deducted under s. 53(2)(g.1) by the new entity" = false ∧
    x.candidate "Where capital property that is a specified property is acquired by a new corporate entity on an amalgamation or merger of 2 or more predecessor corporations, (a) the total of all amounts deducted under s. 53(2)(g.1) in computing a predecessor corporation's ACB immediately before amalgamation must be deducted in computing the new entity's ACB (unless already otherwise deducted under s. 53(2)(g.1) by the new entity), and (b) the amount deducted under para. (a) must be added in computing the new entity's ACB." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsAcb.rule_ITA_53_6, and_assoc]

end rule_ITA_53_6

end CaLaw.Semantics.NextOtherCapitalGainsAcb
