import CaLaw.Rules.CapitalGains
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCapitalGains
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_248_DISP

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_248_DISP.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_DISP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "except as expressly otherwise provided" = true ∧
    x.defeats "any provision of this Act that expressly provides otherwise" = false ∧
    x.candidate "In the Income Tax Act, “disposition” of any property, except as expressly otherwise provided, includes (a) any transaction or event entitling a taxpayer to proceeds of disposition of the property; (b) any transaction or event by which a share, bond, debenture, note, mortgage or similar property is redeemed, acquired or cancelled in whole or in part, a debt or other right to receive an amount is settled or cancelled, a share is converted because of an amalgamation or merger, an option to acquire or dispose of property expires, or a bare (agent) trust ceases to act as agent for a beneficiary; (b.1) for an interest in a life insurance policy, a disposition within the meaning of s. 148; (c) a transfer of property to a trust, or from a trust to a beneficiary, except as provided by paragraph (f) or (k); and (d) a payment after 1999 from a trust on account of a capital interest in it, except as provided by paragraph (h) or (i). Paragraphs (e) to (n) of the definition, which take listed transfers out of “disposition”, are carried here in summary only: they are not encoded rule by rule." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_DISP, and_assoc]

end rule_ITA_248_DISP

namespace rule_ITA_248_PROP

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_248_PROP.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_PROP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "money is property unless a contrary intention is evident" = true ∧
    x.candidate "In the Income Tax Act, “property” means property of any kind whatever, whether real or personal, immovable or movable, tangible or intangible, or corporeal or incorporeal, and includes (a) a right of any kind whatever, a share or a chose in action, (b) unless a contrary intention is evident, money, (c) a timber resource property, (d) the work in progress of a business that is a profession, and (e) the goodwill of a business, as referred to in s. 13(34)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_PROP, and_assoc]

end rule_ITA_248_PROP

namespace rule_ITA_248_CG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_CG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “capital gain” for a taxation year from the disposition of any property has the meaning assigned by s. 39, encoded at ITA-39-1A. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_CG, and_assoc]

end rule_ITA_248_CG

namespace rule_ITA_248_CL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_CL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “capital loss” for a taxation year from the disposition of any property has the meaning assigned by s. 39, encoded at ITA-39-1B. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_CL, and_assoc]

end rule_ITA_248_CL

namespace rule_ITA_248_ACL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_ACL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “allowable capital loss” has the meaning assigned by s. 38, encoded at ITA-38-B. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_ACL, and_assoc]

end rule_ITA_248_ACL

namespace rule_ITA_248_ABIL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_ABIL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “allowable business investment loss” has the meaning assigned by s. 38, encoded at ITA-38-C. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_ABIL, and_assoc]

end rule_ITA_248_ABIL

namespace rule_ITA_248_ACB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_ACB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “adjusted cost base” has the meaning assigned by s. 54, encoded at ITA-54-ACB. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_ACB, and_assoc]

end rule_ITA_248_ACB

namespace rule_ITA_248_CP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_CP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “capital property” has the meaning assigned by s. 54, encoded at ITA-54-CP. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_CP, and_assoc]

end rule_ITA_248_CP

namespace rule_ITA_248_LPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_LPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “listed personal property” has the meaning assigned by s. 54, encoded at ITA-54-LPP. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_LPP, and_assoc]

end rule_ITA_248_LPP

namespace rule_ITA_248_PUP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_PUP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “personal-use property” has the meaning assigned by s. 54, encoded at ITA-54-PUP. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_PUP, and_assoc]

end rule_ITA_248_PUP

namespace rule_ITA_248_TNG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_248_TNG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In the Income Tax Act, “taxable net gain from dispositions of listed personal property” has the meaning assigned by s. 41, encoded at ITA-41-1. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_248_TNG, and_assoc]

end rule_ITA_248_TNG

namespace rule_ITA_257

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_257.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_257 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount or number is determined by or in accordance with an algebraic formula" = true ∧
    x.premise "no provision specifically provides otherwise" = true ∧
    x.defeats "any provision of this Act that specifically provides otherwise" = false ∧
    x.candidate "Except as specifically otherwise provided, where an amount or a number is required under the Act to be determined or calculated by or in accordance with an algebraic formula, and the result would, but for s. 257, be negative, it is deemed to be nil. Carried as a definition of how formula results are read (the computation convention); the typed formulas of ss. 39(1.1) and 40(2)(b), whose text states no floor of its own, carry this floor as their top-level excess." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_257, and_assoc]

end rule_ITA_257

namespace rule_ITA_54_ACB

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_ACB.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_ACB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "except as otherwise provided" = true ∧
    x.premise "the adjusted cost base is never less than nil (para. (d))" = true ∧
    x.defeats "any provision of this Act that otherwise provides" = false ∧
    x.candidate "In Subdivision c, the “adjusted cost base” to a taxpayer of any property at any time means, except as otherwise provided, (a) for depreciable property of the taxpayer, its capital cost to the taxpayer as of that time, and (b) in any other case, its cost to the taxpayer adjusted as of that time in accordance with s. 53; except that (c) for greater certainty, where the property was reacquired after a previous disposition (other than a flow-through entity interest or share last reacquired because of a s. 110.6(19) election), no s. 53 adjustment required before the reacquisition is made to the cost of the property as reacquired, and (d) the adjusted cost base is in no case less than nil. Capital cost (s. 13) and the s. 53 adjustments are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_ACB, and_assoc]

end rule_ITA_54_ACB

namespace rule_ITA_54_CP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_CP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision c, “capital property” of a taxpayer means (a) any depreciable property of the taxpayer, and (b) any property (other than depreciable property) any gain or loss from the disposition of which would, if the property were disposed of, be a capital gain or a capital loss of the taxpayer. Depreciable property (s. 13(21)) is not encoded in this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_CP, and_assoc]

end rule_ITA_54_CP

namespace rule_ITA_54_LPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_LPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision c, “listed personal property” of a taxpayer means the taxpayer's personal-use property that is all or any portion of, or any interest in or right to (or, for civil law, any right in or to), any (a) print, etching, drawing, painting, sculpture or other similar work of art, (b) jewellery, (c) rare folio, rare manuscript or rare book, (d) stamp, or (e) coin." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_LPP, and_assoc]

end rule_ITA_54_LPP

namespace rule_ITA_54_PUP

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_PUP.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_PUP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (a): the property is used primarily for personal use or enjoyment of the persons listed" = true ∧
    x.candidate "In Subdivision c, “personal-use property” of a taxpayer includes (a) property owned by the taxpayer that is used primarily for the personal use or enjoyment of the taxpayer, of a person related to the taxpayer, or, where the taxpayer is a trust, of a beneficiary or a person related to a beneficiary; (b) any debt owing to the taxpayer in respect of the disposition of the taxpayer's personal-use property; and (c) an option to acquire property that would be personal-use property of the taxpayer if acquired. Personal-use property of a partnership includes partnership property used primarily for the personal use or enjoyment of a member or of a person related to a member." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_PUP, and_assoc]

end rule_ITA_54_PUP

namespace rule_ITA_54_PR

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_PR.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_PR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property is a housing unit, a leasehold interest in a housing unit, or a qualifying co-operative housing corporation share" = true ∧
    x.premise "the property is owned, whether jointly with another person or otherwise, in the year by the taxpayer" = true ∧
    x.premise "the ordinary-habitation test of para. (a) or (a.1), or a s. 45(2) or 45(3) election under para. (b)" = true ∧
    x.premise "para. (c): for an individual, the property is designated in prescribed form and manner and no other property is designated for the year by the taxpayer's family unit as listed" = true ∧
    x.premise "para. (d): para. (b) does not extend the status to 4 or more preceding years" = true ∧
    x.premise "para. (e): land beyond 1/2 hectare is excluded unless the taxpayer establishes it was necessary to the use and enjoyment of the unit as a residence" = true ∧
    x.defeats "54.1(1)" = false ∧
    x.candidate "In Subdivision c, “principal residence” of a taxpayer for a taxation year means a housing unit, a leasehold interest in a housing unit, or a share of a co-operative housing corporation acquired for the sole purpose of acquiring the right to inhabit a housing unit it owns, that is owned (jointly or otherwise) in the year by the taxpayer, if (a) for an individual other than a personal trust, the unit was ordinarily inhabited in the year by the taxpayer, the taxpayer's spouse or common-law partner or former spouse or common-law partner, or a child of the taxpayer; (a.1) for a personal trust, the unit was ordinarily inhabited in the calendar year ending in the year by a specified beneficiary or that beneficiary's spouse, partner, former spouse or partner, or child; or (b) for a personal trust or an individual other than a trust, the taxpayer elected under s. 45(2) (not rescinded) or s. 45(3) in respect of a change in use of the property. Subject to s. 54.1, the property is not a principal residence for a year (c) of an individual unless designated in prescribed form and manner for the year with no other property designated for the year by the taxpayer or, for years after 1981, by a person who was throughout the year the taxpayer's spouse or common-law partner (other than one who was throughout the year living apart from, and separated under a judicial separation or written separation agreement from, the taxpayer), by the taxpayer's child (other than a child who was at any time in the year a married person, a person in a common-law partnership, or 18 years of age or older), or, where the taxpayer was not at any time in the year a married person, a person in a common-law partnership, or 18 years of age or older, by the taxpayer's mother or father, or brother or sister (other than one who was at any time in the year a married person, a person in a common-law partnership, or 18 years of age or older); (c.1) of a personal trust unless it designates the property, names its specified beneficiaries, has no corporate (other than registered charity) or partnership beneficiary, meets the post-2016 trust-type conditions of (c.1)(iii.1), and no other property is designated for the year by a specified beneficiary or the beneficiary's family unit; or (d) because of para. (b), if solely because of that paragraph the property would otherwise have been a principal residence for 4 or more preceding years. For the definition, (e) the principal residence is deemed to include (except for a co-operative housing share) the subjacent land and the contiguous land that can reasonably be regarded as contributing to the use and enjoyment of the unit as a residence, and where the total area exceeds 1/2 hectare the excess is deemed not to have so contributed unless the taxpayer establishes it was necessary; (f) a trust's designation under (c.1) is deemed made by each specified beneficiary; and (g) a “qualifying individual” is defined for (c.1)(iii.1)(D). The in-definition labels “specified beneficiary” and “qualifying individual” have no rule of their own in this block; ss. 45(2) and 45(3) are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_PR, and_assoc]

end rule_ITA_54_PR

namespace rule_ITA_54_POD

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_POD.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_POD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (f): damage compensation is excluded to the extent expended on repairing the damage within a reasonable time" = true ∧
    x.candidate "In Subdivision c, “proceeds of disposition” of property includes (a) the sale price of property sold; (b) compensation for property unlawfully taken; (c) compensation for property destroyed and insurance payable for its loss or destruction; (d) compensation for property taken under statutory authority, or the sale price where notice of intention to take it was given; (e) compensation for property injuriously affected; (f) compensation and insurance for damage, except to the extent spent on repairing the damage within a reasonable time; (g) the reduction of a liability to a mortgagee or hypothecary creditor on a sale under the mortgage or hypothec, plus any amount received out of the proceeds; (h) amounts included because of s. 79; and (i) for a share, an amount deemed by s. 88(2)(b)(ii) not to be a dividend; but, notwithstanding any other provision of this Part, does not include (j) an amount deemed by s. 84(2) or (3) to be a dividend (except to the extent deemed by s. 55(2)(b) to be proceeds or by s. 88(2)(b)(ii) not to be a dividend), or (k) an amount deemed by s. 84.1(1), 212.1(1.1) or 212.2(2) to be a dividend paid to the taxpayer (or to a member, if the taxpayer is a partnership)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_POD, and_assoc]

end rule_ITA_54_POD

namespace rule_ITA_54_SL

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_SL.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_SL x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the substituted property is acquired in the 61-day window from 30 days before to 30 days after the disposition" = true ∧
    x.premise "the substituted property is owned, or a right to acquire it held, at the end of that window" = true ∧
    x.premise "the disposition is not one of those excepted in paras. (c) to (h)" = true ∧
    x.candidate "In Subdivision c, “superficial loss” of a taxpayer means the taxpayer's loss from the disposition of a particular property where (a) during the period that begins 30 days before and ends 30 days after the disposition, the taxpayer or an affiliated person acquires the same or an identical property (the substituted property), and (b) at the end of that period the taxpayer or an affiliated person owns or had a right to acquire the substituted property; except where the disposition was one of those listed in paras. (c) to (h) (deemed dispositions under the listed provisions, the expiry of an option, a s. 40(2)(e.1) disposition, a disposition followed within 30 days by a loss restriction event or by a change in tax-exempt status, or one to which s. 40(3.4) or 69(5) applies). For the definition, (i) a right to acquire a property (other than a security-only right) is deemed identical to the property, and (j) a pre-2013 share of a SIFT wind-up corporation is deemed identical to equity in the SIFT wind-up entity. Affiliated persons (s. 251.1) are not encoded in this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_SL, and_assoc]

end rule_ITA_54_SL

namespace rule_ITA_54_1_1

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_1_1.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer does not ordinarily inhabit the property as a consequence of the relocation of the place of employment of the taxpayer or the spouse or common-law partner" = true ∧
    x.premise "the employer is not a person to whom the taxpayer or the spouse or common-law partner is related" = true ∧
    x.premise "the property is later ordinarily inhabited during the employment or before the end of the taxation year following the one in which it terminates, or the taxpayer dies during the employment" = true ∧
    x.candidate "A taxation year in which a taxpayer does not ordinarily inhabit the taxpayer's property because the place of employment of the taxpayer or the taxpayer's spouse or common-law partner was relocated, while employed by an unrelated employer, is deemed not to be a previous taxation year referred to in para. (d) of the principal residence definition, if (a) the property subsequently becomes ordinarily inhabited by the taxpayer during that employment or before the end of the year following the year the employment ends, or (b) the taxpayer dies during that employment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_1_1, and_assoc]

end rule_ITA_54_1_1

namespace rule_ITA_54_1_2

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_54_1_2.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_54_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the housing unit was at all times at least 40 kilometres farther from the new place of employment than the subsequent residence" = true ∧
    x.candidate "In s. 54.1, “property”, in relation to a taxpayer, means a housing unit (a) owned by the taxpayer, (b) in which the taxpayer has a leasehold interest, or (c) in respect of which the taxpayer owned a co-operative housing corporation share acquired for the sole purpose of acquiring the right to inhabit it, whether jointly or otherwise in the year, that at all times was at least 40 kilometres farther from the new place of employment of the taxpayer or the spouse or common-law partner than the taxpayer's subsequent place or places of residence. Bilingual divergence (R. v. Daoust escalation): EN compares the housing unit's distance to the new workplace against the subsequent residence's distance to the new workplace, whereas official FR I-3.3.xml states \"était plus éloigné d’au moins 40 kilomètres de son nouveau lieu d’emploi ou de celui de son époux ou conjoint de fait que de son ou ses lieux ultérieurs de résidence\" (comparing distance from the housing unit to the new workplace vs. to the subsequent residence)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_54_1_2, and_assoc]

end rule_ITA_54_1_2

namespace rule_ITA_38_AF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_38_AF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "38(a.1)" = false ∧
    x.defeats "38(a.2)" = false ∧
    x.defeats "38(a.3)" = false ∧
    x.candidate "Typed-formula extension of pilot-ita's ITA-38-A (Rules/IncomeTaxAct.lean), which carries s. 38(a) in prose and is not redone here: for the purposes of the Act, and subject to paras. (a.1) to (a.3), a taxpayer's taxable capital gain for a taxation year from the disposition of any property is 1/2 of the taxpayer's capital gain for the year from the disposition of the property. Formula: 1/2 of capitalGain. The subjectTo edge to (a.1) to (a.3) is the pilot's; this rule repeats it so that it resolves inside this block, where (a.1) to (a.3) are encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_38_AF, and_assoc]

end rule_ITA_38_AF

namespace rule_ITA_38_A1

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_38_A1.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_38_A1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one of the three gift cases in subparas. (i) to (iii) is met" = true ∧
    x.premise "subpara. (iii): no consideration other than the security, and the gift is made not more than 30 days after the exchange" = true ∧
    x.candidate "A taxpayer's taxable capital gain for a taxation year from the disposition of a property is zero if (i) the disposition is the making of a gift to a qualified donee of a share, debt obligation or right listed on a designated stock exchange, a mutual fund corporation share, a mutual fund trust unit, an interest in a related segregated fund trust, or a prescribed debt obligation; (ii) the disposition is deemed by s. 70 to have occurred, the property is such a security, and it is the subject of a gift to which s. 118.1(5.1) applies made by the taxpayer's estate to a qualified donee; or (iii) the disposition is the exchange, for such a security, of a share whose terms, at issue and at disposition, allowed the exchange, and the taxpayer receives no consideration other than the security and gifts the security to a qualified donee not more than 30 days after the exchange." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_38_A1, and_assoc]

end rule_ITA_38_A1

namespace rule_ITA_38_A2

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_38_A2.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_38_A2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the donee is a qualified donee other than a private foundation" = true ∧
    x.premise "the property is described in s. 110.1(1)(d) or in the definition total ecological gifts in s. 118.1(1)" = true ∧
    x.candidate "A taxpayer's taxable capital gain for a taxation year from the disposition of a property is zero if (i) the disposition is the making of a gift to a qualified donee (other than a private foundation) of a property described, in respect of the taxpayer, in s. 110.1(1)(d) or in the definition total ecological gifts in s. 118.1(1), or (ii) the disposition is deemed by s. 70 to have occurred, the property is so described, and it is the subject of a gift to which s. 118.1(5.1) applies made by the taxpayer's estate to a qualified donee (other than a private foundation)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_38_A2, and_assoc]

end rule_ITA_38_A2

namespace rule_ITA_38_A3

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_38_A3.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_38_A3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the partnership interest is not a prescribed interest" = true ∧
    x.premise "the disposition would be an exchange described in subpara. (a.1)(iii) if the interest were a share" = true ∧
    x.candidate "A taxpayer's taxable capital gain for a taxation year from the disposition of an interest in a partnership (other than a prescribed interest) that would be an exchange described in subpara. (a.1)(iii) if the interest were a share is the lesser of (i) that taxable capital gain determined without reference to para. (a.3) (tcgUnadjusted), and (ii) 1/2 of the amount, if any, by which (A) the total of the cost of the partnership interest (partnershipCost) and each amount added under s. 53(1)(e)(iv) or (x) to its adjusted cost base (acbAdditions) exceeds (B) the adjusted cost base of the interest determined without reference to s. 53(2)(c)(iv) and (v) (partnershipAcb). Formula: lesser(tcgUnadjusted, 1/2 of excess(partnershipCost + acbAdditions, partnershipAcb))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_38_A3, and_assoc]

end rule_ITA_38_A3

namespace rule_ITA_38_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_38_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer's allowable capital loss for a taxation year from the disposition of any property is 1/2 of the taxpayer's capital loss for the year from the disposition of that property. Formula: 1/2 of capitalLoss." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_38_B, and_assoc]

end rule_ITA_38_B

namespace rule_ITA_38_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_38_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer's allowable business investment loss for a taxation year from the disposition of any property is 1/2 of the taxpayer's business investment loss for the year from the disposition of that property. Formula: 1/2 of businessInvestmentLoss." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_38_C, and_assoc]

end rule_ITA_38_C

namespace rule_ITA_39_1A

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_39_1A.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_39_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the gain is determined under Subdivision c" = true ∧
    x.premise "only to the extent the gain would not be included in income on the s. 3 reading described (the income-account carve-out)" = true ∧
    x.premise "the property is not one of those excluded by subparas. (i.1) to (v)" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer's capital gain for a taxation year from the disposition of any property is the taxpayer's gain for the year determined under Subdivision c from the disposition of any property of the taxpayer, to the extent it would not be included in computing income for the year or any other year if s. 3 were read without the words “other than a taxable capital gain from the disposition of a property” in para. 3(a) and without para. 3(b), other than a disposition of (i.1) an object that the Canadian Cultural Property Export Review Board has determined meets the statutory cultural-interest criterion, if (A) the object is disposed of to an institution or public authority in Canada designated under s. 32(2) of the Cultural Property Export and Import Act at the time of the disposition, either generally or for a specified purpose related to the object, or (B) s. 70 deems the disposition to have occurred and the object is the subject of a gift to which s. 118.1(5.1) applies, made by the taxpayer's estate to an institution that would meet clause (A) if the disposition occurred when the estate made the gift, (ii) a Canadian resource property, (ii.1) a foreign resource property, (ii.2) property disposed of in a disposition to which s. 142.4(4) or (5) or 142.5(1) applies, (iii) an insurance policy (except the segregated-fund part of a life insurance policy deemed by s. 138.1(1)(e)), (iv) a timber resource property, or (v) an interest of a beneficiary under a qualifying environmental trust. Subpara. (i) is repealed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_39_1A, and_assoc]

end rule_ITA_39_1A

namespace rule_ITA_39_1B

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_39_1B.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_39_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the loss is determined under Subdivision c" = true ∧
    x.premise "only to the extent the loss would not be deductible in income on the s. 3 reading described" = true ∧
    x.premise "the property is not depreciable property or property described in subparas. 39(1)(a)(ii) to (iii) and (v)" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer's capital loss for a taxation year from the disposition of any property is the taxpayer's loss for the year determined under Subdivision c, to the extent it would not be deductible in computing income for the year or any other year if s. 3 were read in the manner described in para. (a) and without the words “or the taxpayer's allowable business investment loss for the year” in para. 3(d), from the disposition of any property of the taxpayer other than (i) depreciable property, or (ii) property described in any of subparas. 39(1)(a)(ii) to (iii) and (v)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_39_1B, and_assoc]

end rule_ITA_39_1B

namespace rule_ITA_39_1C

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_39_1C.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_39_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is after 1977, and either s. 50(1) applies to it or it is to a person dealing at arm's length with the taxpayer" = true ∧
    x.premise "the property is a share of a small business corporation, or a debt owed by a Canadian-controlled private corporation as described in subpara. (iv)" = true ∧
    x.premise "subpara. (iv) excludes, where the taxpayer is a corporation, a debt owed by a corporation with which it does not deal at arm's length" = true ∧
    x.premise "subpara. (vi) does not apply to a share or substituted share acquired after 1971 from a person with whom the taxpayer was dealing at arm's length" = true ∧
    x.candidate "For the purposes of the Act, a taxpayer's business investment loss for a taxation year from the disposition of any property is the amount, if any, by which the taxpayer's capital loss for the year from a disposition after 1977, to which s. 50(1) applies or to a person dealing at arm's length, of a share of a small business corporation or of a debt owed to the taxpayer by a Canadian-controlled private corporation that is a small business corporation (or a bankrupt or insolvent wound-up corporation that was one) (qualifyingCapitalLoss), exceeds the total of the reductions in subparas. (v) to (viii): s. 85(4) increases in the share's adjusted cost base, pre-1972 share dividends received (subpara. (vi) does not apply to a share or substituted share acquired after 1971 from a person with whom the taxpayer was dealing at arm's length), the trust dividend reduction in (vii), and the s. 39(9) or (10) amount (bilReductions). Formula: excess(qualifyingCapitalLoss, bilReductions). The reductions are supplied as one total; their own computation is in prose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_39_1C, and_assoc]

end rule_ITA_39_1C

namespace rule_ITA_39_1_1B

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_39_1_1B.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_39_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is an individual other than a trust" = true ∧
    x.premise "the gains or losses arise from fluctuations after 1971 in the value of a currency other than Canadian currency" = true ∧
    x.premise "the gains or losses would, in the absence of s. 39(1.1), be capital gains or losses under s. 39(1)" = true ∧
    x.defeats "39(1)(a)" = false ∧
    x.defeats "39(1)(b)" = false ∧
    x.candidate "If, because of a currency fluctuation after 1971, an individual (other than a trust) made particular gains or sustained particular losses in a taxation year from dispositions of foreign currency that would otherwise be capital gains or losses under s. 39(1), then (a) s. 39(1) does not apply to them, and (b) the amount A - (B + C) is deemed to be a capital gain of the individual for the year from the disposition of foreign currency, where A is the total of the particular gains (fxGains), B the total of the particular losses (fxLosses), and C is $200. Formula: excess(fxGains, fxLosses + 200); the text states no floor of its own, and s. 257 (ITA-257) deems a negative formula result nil. Para. (c), the deemed capital loss, is ITA-39-1.1C." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_39_1_1B, and_assoc]

end rule_ITA_39_1_1B

namespace rule_ITA_39_1_1C

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_39_1_1C.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_39_1_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is an individual other than a trust" = true ∧
    x.premise "the conditions of the s. 39(1.1) chapeau are met" = true ∧
    x.candidate "In the circumstances of s. 39(1.1) (see ITA-39-1.1B), (c) the amount D - (E + F) is deemed to be a capital loss of the individual for the year from the disposition of foreign currency, where D is the total of the particular losses (fxLosses), E the total of the particular gains (fxGains), and F is $200. Formula: excess(fxLosses, fxGains + 200); s. 257 (ITA-257) deems a negative formula result nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_39_1_1C, and_assoc]

end rule_ITA_39_1_1C

namespace rule_ITA_40_1A

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_1A.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subpara. (i) applies where the property was disposed of in the year; subpara. (ii) where it was disposed of before the year" = true ∧
    x.premise "outlays and expenses count only to the extent made or incurred for the purpose of making the disposition" = true ∧
    x.defeats "this Part" = false ∧
    x.candidate "Except as otherwise expressly provided in Part I, a taxpayer's gain for a taxation year from the disposition of any property is the amount, if any, by which (i) if the property was disposed of in the year, the amount, if any, by which the proceeds of disposition exceed the total of the adjusted cost base of the property immediately before the disposition and the outlays and expenses made or incurred for the purpose of making the disposition, or (ii) if the property was disposed of before the year, the reserve claimed under subpara. (iii) for the immediately preceding year, exceeds (iii) the reserve the taxpayer claims for the year (ITA-40-1A3). Formula (the subpara. (i) branch, disposition in the year): excess(excess(proceeds, acb + outlays), reserveClaimed). The subpara. (ii) branch (disposition before the year) is carried in this statement only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_1A, and_assoc]

end rule_ITA_40_1A

namespace rule_ITA_40_1A3

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_1A3.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_1A3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "an individual other than a trust claims in prescribed form filed with the return of income for the year; any other taxpayer claims in the return" = true ∧
    x.premise "the reserve relates to proceeds payable to the taxpayer after the end of the year" = true ∧
    x.defeats "40(1.1)" = false ∧
    x.defeats "40(1.2) to (1.4)" = false ∧
    x.invoked "Subject to ss. 40(1.1) to (1.4), a taxpayer may claim as a deduction in computing the gain under s. 40(1)(a) (an individual other than a trust in prescribed form filed with the return; any other taxpayer in the return) an amount not exceeding the lesser of (C) a reasonable reserve in respect of the proceeds payable after the end of the year that can reasonably be regarded as a portion of the subpara. (i) amount (reasonableReserve), and (D) 1/5 of the subpara. (i) amount (dispositionGain) multiplied by the amount, if any, by which 4 exceeds the number of preceding taxation years of the taxpayer ending after the disposition (yearsAfterDisposition). Formula (the ceiling on the claim): lesser(reasonableReserve, (1/5 of dispositionGain) x excess(4, yearsAfterDisposition))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_1A3, and_assoc]

end rule_ITA_40_1A3

namespace rule_ITA_40_1B

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_1B.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subpara. (i) applies where the property was disposed of in the year; otherwise the loss is nil" = true ∧
    x.premise "outlays and expenses count only to the extent made or incurred for the purpose of making the disposition" = true ∧
    x.candidate "Except as otherwise expressly provided in Part I, a taxpayer's loss for a taxation year from the disposition of any property is (i) if the property was disposed of in the year, the amount, if any, by which the total of the adjusted cost base of the property immediately before the disposition and the outlays and expenses made or incurred for the purpose of making the disposition exceeds the proceeds of disposition, and (ii) in any other case, nil. Formula (the subpara. (i) branch): excess(acb + outlays, proceeds). The opening words of s. 40(1) carry the exception edge on ITA-40-1A." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_1B, and_assoc]

end rule_ITA_40_1B

namespace rule_ITA_40_1_1

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_1_1.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property was disposed of by the taxpayer to the taxpayer's child" = true ∧
    x.premise "the child was resident in Canada immediately before the disposition" = true ∧
    x.premise "the property is one of the farm, fishing or qualified small business corporation properties listed in para. (c)" = true ∧
    x.defeats "40(1)(a)(iii)" = false ∧
    x.candidate "In computing the reserve a taxpayer may claim under s. 40(1)(a)(iii), that subparagraph is read with 1/10 and 9 in place of 1/5 and 4 if (a) the property was disposed of to the taxpayer's child, (b) the child was resident in Canada immediately before the disposition, and (c) the property was, immediately before the disposition, land in Canada or depreciable property in Canada of a prescribed class that was used by the taxpayer, the taxpayer's spouse or common-law partner, a child or a parent of the taxpayer in a farming or fishing business carried on in Canada; a share of a family farm or fishing corporation or an interest in a family farm or fishing partnership of the taxpayer (s. 70(10)); or a qualified small business corporation share of the taxpayer (s. 110.6(1)). Formula (the ceiling so read): lesser(reasonableReserve, (1/10 of dispositionGain) x excess(9, yearsAfterDisposition))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_1_1, and_assoc]

end rule_ITA_40_1_1

namespace rule_ITA_40_2A

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_2A.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer" = true ∧
    x.premise "subpara. (i): non-residence or tax exemption at the end of the year or at any time in the following year" = true ∧
    x.premise "subpara. (ii): a purchaser corporation in the described control relationship immediately after the sale" = true ∧
    x.premise "subpara. (iii): a purchaser partnership of which the taxpayer is a majority-interest partner immediately after the sale" = true ∧
    x.defeats "40(1)(a)(iii)" = false ∧
    x.performed "Notwithstanding s. 40(1), subpara. 40(1)(a)(iii) does not permit a taxpayer to claim any reserve in computing a gain for a taxation year if (i) the taxpayer, at the end of the year or at any time in the immediately following year, was not resident in Canada or was exempt from tax under any provision of Part I; (ii) the purchaser is a corporation that, immediately after the sale, was controlled directly or indirectly in any manner whatever by the taxpayer or by a person or group controlling the taxpayer, or (where the taxpayer is a corporation) controlled the taxpayer; or (iii) the purchaser is a partnership in which the taxpayer was, immediately after the sale, a majority-interest partner." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_2A, and_assoc]

end rule_ITA_40_2A

namespace rule_ITA_40_2B

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_2B.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is an individual" = true ∧
    x.premise "the property was the taxpayer's principal residence at any time after the acquisition date" = true ∧
    x.premise "B counts only taxation years for which the property is the principal residence and during which the taxpayer was resident in Canada" = true ∧
    x.premise "D is nil unless the acquisition date is before February 23, 1994 and a s. 110.6(19) election was made in respect of the property or an interest or right in it" = true ∧
    x.candidate "Notwithstanding s. 40(1), where the taxpayer is an individual, the gain for a taxation year from the disposition of a property that was the taxpayer's principal residence at any time after the acquisition date (the later of December 31, 1971 and the day the taxpayer last acquired or reacquired it) is A - (A x B/C) - D, where A is the gain that would be determined without para. (b) and ss. 110.6(19) and (21) (prGain); B is one plus the number of taxation years ending after the acquisition date for which the property is the taxpayer's principal residence and during which the taxpayer was resident in Canada, if the taxpayer was resident in Canada during the year that includes the acquisition date, or otherwise that number without the one; C is the number of taxation years ending after the acquisition date during which the taxpayer owned the property, jointly or otherwise; and D is, where the acquisition date is before February 23, 1994 and a s. 110.6(19) election was made in respect of the property, 4/3 of the lesser of the two election-based totals in subpara. (i) of the description of D, and zero in any other case (electionReduction). Formula: excess(prGain, prGain x prFraction + electionReduction), where prFraction is B/C: the expression type has no division by a variable, so the environment supplies the ratio of the two counts as one exact amount (B over C). The text states no floor of its own; s. 257 (ITA-257) deems a negative formula result nil, which matters where B exceeds C (the one-plus case with every owned year designated). The computation of D is carried in this statement only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_2B, and_assoc]

end rule_ITA_40_2B

namespace rule_ITA_40_2C

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_2C.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_2C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is an individual" = true ∧
    x.premise "the land was used in a farming business carried on by the taxpayer and includes property that was at any time the taxpayer's principal residence" = true ∧
    x.premise "subpara. (ii) applies only if the taxpayer so elects in prescribed manner in respect of the land" = true ∧
    x.candidate "Notwithstanding s. 40(1), where the taxpayer is an individual, the gain for a taxation year from the disposition of land used in a farming business carried on by the taxpayer that includes property that was at any time the taxpayer's principal residence is (i) the gain otherwise determined on the portion of the land that is not the principal residence, plus the gain, if any, determined under s. 40(2)(b) on the principal residence, or (ii) if the taxpayer so elects in prescribed manner, the gain on the whole land including the residence, determined without s. 40(2)(b) and subpara. (i) (landGain), less the total of $1,000 and $1,000 for each taxation year ending after the acquisition date for which the property was the taxpayer's principal residence and during which the taxpayer was resident in Canada (prYears). Formula (the subpara. (ii) election): landGain - (1,000 + 1,000 x prYears). The text states this as a subtraction (\"less the total of\") with no floor, and it is not an algebraic formula within s. 257, so the formula is a bare subtraction. The subpara. (i) computation is carried in this statement only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_2C, and_assoc]

end rule_ITA_40_2C

namespace rule_ITA_40_2G

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_40_2G.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_40_2G x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "only to the extent the loss is one of those described in subparas. (i) to (iv)" = true ∧
    x.premise "subpara. (iii) excludes listed personal property and a debt referred to in s. 50(2)" = true ∧
    x.premise "subpara. (iv)(A): the taxpayer is a beneficiary, or becomes one immediately after the disposition" = true ∧
    x.premise "subpara. (iv)(B): the annuitant test runs to 60 days after the end of the taxation year" = true ∧
    x.candidate "Notwithstanding s. 40(1), a taxpayer's loss, if any, from the disposition of a property (other than, for the foreign affiliate surplus computations described, a property that is or would be excluded property within s. 95(1)) is nil to the extent that it is (i) a superficial loss; (ii) a loss from the disposition of a debt or other right to receive an amount, unless it was acquired to gain or produce income from a business or property (other than exempt income) or as consideration for a disposition of capital property to an arm's length person; (iii) a loss from the disposition of personal-use property of the taxpayer (other than listed personal property or a debt referred to in s. 50(2)); or (iv) a loss from the disposition of property to a trust governed by a DPSP, an employees profit sharing plan, an FHSA, an RDSP, a RRIF or a TFSA under which the taxpayer is a beneficiary or becomes a beneficiary immediately after the disposition, or to an RRSP trust of which the taxpayer or the spouse or common-law partner is or becomes, within 60 days after the end of the year, an annuitant." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_40_2G, and_assoc]

end rule_ITA_40_2G

namespace rule_ITA_41_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_41_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of Part I, a taxpayer's taxable net gain for a taxation year from dispositions of listed personal property is 1/2 of the taxpayer's net gain for the year from such dispositions determined under s. 41(2). Formula: 1/2 of netGain." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_41_1, and_assoc]

end rule_ITA_41_1

namespace rule_ITA_41_2

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_41_2.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_41_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "carried losses come only from the 7 taxation years immediately preceding and the 3 immediately following the year" = true ∧
    x.premise "subpara. (b)(i): a loss is deductible only to the extent it exceeds the amounts already deducted in respect of it for preceding years" = true ∧
    x.premise "subpara. (b)(ii): earlier years' losses are deducted first" = true ∧
    x.premise "subpara. (b)(iii): no deduction beyond the para. (a) amount for the year" = true ∧
    x.candidate "A taxpayer's net gain for a taxation year from dispositions of listed personal property is determined as follows: (a) determine the amount, if any, by which the total of the taxpayer's gains for the year from dispositions of listed personal property (other than property described in subpara. 39(1)(a)(i.1)) exceeds the total of the taxpayer's losses for the year from such dispositions; (b) deduct such portion as the taxpayer may claim of the listed-personal-property losses for the 7 preceding and 3 following taxation years, deductible only to the extent not deducted for preceding years, oldest first, and only to the extent of the para. (a) amount; the remainder is the net gain. Formula: excess(lppGains, lppLosses) - lesser(lppLossClaim, excess(lppGains, lppLosses)), where lppLossClaim is the portion claimed (already limited by subparas. (b)(i) and (ii)); the lesser-of carries the subpara. (b)(iii) limit." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_41_2, and_assoc]

end rule_ITA_41_2

namespace rule_ITA_41_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_41_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 41, a taxpayer's listed-personal-property loss for a taxation year means the amount, if any, by which the total of the taxpayer's losses for the year from dispositions of listed personal property exceeds the total of the taxpayer's gains for the year from such dispositions (other than property described in subpara. 39(1)(a)(i.1)). Formula: excess(lppLosses, lppGains)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_41_3, and_assoc]

end rule_ITA_41_3

namespace rule_ITA_46_1A

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_46_1A.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_46_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property disposed of is personal-use property of the taxpayer" = true ∧
    x.premise "it is not excluded property disposed of in the gift circumstances listed" = true ∧
    x.candidate "Where a taxpayer has disposed of a personal-use property (other than an excluded property disposed of in circumstances to which s. 110.1(1), or the definition total charitable gifts, total cultural gifts or total ecological gifts in s. 118.1(1), applies), for the purposes of Subdivision c (a) the adjusted cost base of the property immediately before the disposition is deemed to be the greater of $1,000 and the adjusted cost base otherwise determined. Formula: greater(1,000, acb). Para. (b), the proceeds, is ITA-46-1B." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_46_1A, and_assoc]

end rule_ITA_46_1A

namespace rule_ITA_46_1B

abbrev CaseFacts := Findings (CapGainCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGains.rule_ITA_46_1B.capGainCond.any (evalCapGainCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_46_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property disposed of is personal-use property of the taxpayer" = true ∧
    x.premise "it is not excluded property disposed of in the gift circumstances listed" = true ∧
    x.candidate "In the circumstances of s. 46(1) (see ITA-46-1A), for the purposes of Subdivision c (b) the taxpayer's proceeds of disposition of the personal-use property are deemed to be the greater of $1,000 and the proceeds otherwise determined. Formula: greater(1,000, proceeds)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_46_1B, and_assoc]

end rule_ITA_46_1B

namespace rule_ITA_46_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGains.rule_ITA_46_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 46, “excluded property” of a taxpayer means property acquired by the taxpayer, or by a person with whom the taxpayer does not deal at arm's length, in circumstances in which it is reasonable to conclude that the acquisition relates to an arrangement, plan or scheme promoted by another person or partnership under which it is reasonable to conclude that the property will be the subject of a gift to which s. 110.1(1), or the definition total charitable gifts, total cultural gifts or total ecological gifts in s. 118.1(1), applies." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGains.rule_ITA_46_5, and_assoc]

end rule_ITA_46_5

end CaLaw.Semantics.NextOtherCapitalGains
