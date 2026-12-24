import CaLaw.Rules.CapitalGainsDispositions
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCapitalGainsDispositions
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_38_1_A

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_1_A.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_1_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the acquired property is included in a flow-through share class of property" = true ∧
    x.premise "the transaction or series is one to which a listed rollover provision applies" = true ∧
    x.premise "the transfer is part of a gifting arrangement or a s. 98(3) transaction or series, or the transferor did not deal at arm's length with the taxpayer at the time of the acquisition" = true ∧
    x.candidate "Where a taxpayer acquires a property (the “acquired property”) included in a flow-through share class of property in a transaction or series to which any of s. 51, ss. 73(1), 85(1) and (2) and 85.1(1), ss. 86 and 87 and ss. 88(1) and 98(3) apply, and the transfer is part of a gifting arrangement (s. 237.1, a named gap), or of a transaction or series to which s. 98(3) applies, or the transferor is a person with whom the taxpayer was not dealing at arm's length (s. 251, a named gap) at the time of the acquisition, there is added at the time of the transfer to the taxpayer's exemption threshold in respect of the flow-through share class of property, and deducted from the transferor's, the amount A x B, where A is the amount by which the transferor's exemption threshold immediately before that time exceeds the transferor's capital gain, if any, from the transfer (excessThreshold), and B is the proportion (fmvRatio) that the fair market value of the acquired property immediately before the transfer is of the fair market value of all the transferor's property then included in the flow-through share class of property. Formula: excessThreshold x fmvRatio; the expression type has no division by a variable, so B is supplied as one exact amount, as the core block supplies prFraction. A is an excess amount — the amount by which the threshold exceeds the gain — so A is nil where the gain equals or exceeds the threshold, and excessThreshold is supplied as that nonnegative excess; the “if any” in the text attaches to the transferor's capital gain, not to A. “Flow-through share class of property” and “exemption threshold” (s. 54) are named gaps, registered in the unclaimed block ita-capital-gains-definitions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_1_A, and_assoc]

end rule_ITA_38_1_A

namespace rule_ITA_38_1_B

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_1_B.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_1_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the transferor receives particular shares of the capital stock of the taxpayer as consideration for the acquired property" = true ∧
    x.premise "the particular shares are listed on a designated stock exchange or are shares of a mutual fund corporation" = true ∧
    x.candidate "In the circumstances of s. 38.1, if the transferor receives particular shares of the capital stock of the taxpayer as consideration for the acquired property and those shares are listed on a designated stock exchange (s. 248(1), a named gap) or are shares of a mutual fund corporation (s. 132(6), a named gap), then for the purposes of s. 38.1 and s. 40(12) (i) the particular shares are deemed to be flow-through shares of the transferor, and (ii) there is added to the transferor's exemption threshold in respect of the flow-through share class of property that includes the particular shares the amount determined under para. (a), or that would be so determined if para. (a) applied to the taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_1_B, and_assoc]

end rule_ITA_38_1_B

namespace rule_ITA_38_2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is entitled to an amount of an advantage in respect of the gift" = true ∧
    x.premise "the gift is of property described in para. 38(a.1) or (a.2)" = true ∧
    x.candidate "If a taxpayer is entitled to an amount of an advantage in respect of a gift of property described in para. 38(a.1) or (a.2) (encoded in ita-capital-gains-core), (a) those paragraphs apply only to that proportion of the taxpayer's capital gain in respect of the gift that the eligible amount of the gift is of the taxpayer's proceeds of disposition in respect of the gift, and (b) para. 38(a) applies to the extent that the taxpayer's capital gain in respect of the gift exceeds the amount of the capital gain to which para. 38(a.1) or (a.2) applies. An allocation rule carried as a definition by the pilot convention for computation provisions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_38_2, and_assoc]

end rule_ITA_38_2

namespace rule_ITA_39_2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the gain or loss arises from a fluctuation after 1971 in a foreign currency relative to Canadian currency" = true ∧
    x.premise "it is not a gain or loss to which s. 39(1) or (1.1) would apply in the absence of this subsection" = true ∧
    x.premise "it is not a gain or loss in respect of a transaction or event in respect of shares of the capital stock of the taxpayer" = true ∧
    x.premise "each amount counts only to the extent stated in para. (a) or (b) (the s. 3 reading extent limit)" = true ∧
    x.candidate "If, because of any fluctuation after 1971 in the value of a currency other than Canadian currency relative to Canadian currency, a taxpayer has made a gain or sustained a loss in a taxation year (taxation year, s. 249, is a named gap), other than a gain or loss that would, in the absence of this subsection, be a capital gain or capital loss to which s. 39(1) or (1.1) applies, or a gain or loss in respect of a transaction or event in respect of shares of the capital stock of the taxpayer, then (a) the amount of the gain, if any, to the extent it would not, on the s. 3 reading described in para. 39(1)(a), be included in computing the taxpayer's income for the year or any other year, is deemed to be a capital gain of the taxpayer for the year from the disposition of currency other than Canadian currency, and (b) the amount of the loss, if any, to the corresponding deductible extent, is deemed to be a capital loss of the taxpayer for the year from the disposition of currency other than Canadian currency." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2, and_assoc]

end rule_ITA_39_2

namespace rule_ITA_39_2_01

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_01.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the debt obligation is denominated in a foreign currency" = true ∧
    x.premise "the debt obligation has become a parked obligation at the particular time" = true ∧
    x.candidate "For the purposes of s. 39(2), if a debt obligation owing by a taxpayer (the debtor) is denominated in a foreign currency and has become a parked obligation (ITA-39-2.02) at a particular time, the debtor is deemed at that time to have made the gain, if any, that the debtor otherwise would have made if it had paid at the particular time, in satisfaction of the debt obligation, an amount equal to (a) if the obligation became a parked obligation as a result of its acquisition by the holder, the amount paid by the holder to acquire it, and (b) in any other case, the fair market value of the debt obligation at the particular time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_01, and_assoc]

end rule_ITA_39_2_01

namespace rule_ITA_39_2_02

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_02.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_02 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "at the particular time, the holder does not deal at arm's length with the debtor or has a significant interest in a corporate debtor" = true ∧
    x.premise "at a previous time, a holder dealt at arm's length with the debtor and had no significant interest in it" = true ∧
    x.premise "one of the main purposes of the transaction or series that produced that state is to avoid s. 39(2)" = true ∧
    x.candidate "For the purposes of s. 39(2.01), a debt obligation owing by a debtor is a “parked obligation” at a particular time if (a) both (i) at that time the holder does not deal at arm's length (s. 251, a named gap) with the debtor or, if the debtor is a corporation, has a significant interest (read in by s. 39(2.03) from s. 80.01(2)(b), a named gap) in the debtor, and (ii) at any previous time a person who held the obligation dealt at arm's length with the debtor and, where the debtor is a corporation, did not have a significant interest in it, and (b) it can reasonably be considered that one of the main purposes of the transaction or event or series that resulted in the obligation meeting the condition in subpara. (a)(i) is to avoid the application of s. 39(2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_02, and_assoc]

end rule_ITA_39_2_02

namespace rule_ITA_39_2_03

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_03 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of ss. 39(2.01) and (2.02), (a) para. 80(2)(j) applies for the purpose of determining whether two persons are related to each other (related persons, s. 251(2)-(6), are a named gap) or whether any person is controlled by any other person, and (b) para. 80.01(2)(b) applies for the purpose of determining whether a person has a significant interest in a corporation. An interpretation rule carried as a definition by the pilot convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_03, and_assoc]

end rule_ITA_39_2_03

namespace rule_ITA_39_2_1

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_1.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the borrowing party received the loan from, or is indebted to, a creditor affiliate or a creditor partnership" = true ∧
    x.premise "the loan or indebtedness is repaid in whole or in part at a later time" = true ∧
    x.premise "the reduction does not exceed the capital gain or capital loss, as the case may be" = true ∧
    x.candidate "If a corporation resident in Canada, or a partnership of which such a corporation is a member (the borrowing party), has received a loan from, or become indebted to, a creditor that is a foreign affiliate (s. 95(1), a named gap) of a qualifying entity (ITA-39-2.2), or a partnership of which such an affiliate is a member (a creditor partnership), and the loan or indebtedness is later repaid in whole or in part, the borrowing party's capital gain or capital loss determined, in the absence of this subsection, under s. 39(2) in respect of the repayment is reduced (a) for a capital gain, by an amount not exceeding the gain equal to twice the hypothetical s. 91(1) inclusion total computed under subpara. (a)(i) (creditor affiliate) or (a)(ii) (creditor partnership), on the assumptions stated there (including reading the Act without subpara. 40(2)(g)(ii) and para. 95(2)(g.04)), and (b) for a capital loss, by the corresponding amount under subpara. (b)(i) or (ii), not exceeding the loss. The hypothetical computation is carried in this statement only; the expression type cannot state it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_1, and_assoc]

end rule_ITA_39_2_1

namespace rule_ITA_39_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of ss. 39(2.1) and (2.3), “qualifying entity” means (a) where the borrowing party is a corporation: the borrowing party; a corporation resident in Canada of which the borrowing party is a subsidiary wholly-owned corporation (s. 87(1.4), a named gap), or of which a corporation described in para. (a)(ii) itself is a subsidiary wholly-owned corporation (the description in para. (a)(ii) is recursive: a corporation described in it grounds the next one); a corporation resident in Canada each share of which is owned by the borrowing party or by a corporation described in this subparagraph or in para. (a)(ii), or all or substantially all of whose capital stock is owned by corporations resident in Canada that are borrowing parties in respect of the creditor affiliate because of s. 90(7); or a partnership each member of which is such a corporation or such a partnership; and (b) where the borrowing party is a partnership: the borrowing party; the parent corporation or its subsidiary wholly-owned corporation, where each member of the borrowing party (looking through partnership members) is the parent or its subsidiary wholly-owned corporation; or a partnership each member of which is the borrowing party, such a corporation, or such a partnership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_2, and_assoc]

end rule_ITA_39_2_2

namespace rule_ITA_39_2_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the election was filed with the Minister before 2019" = true ∧
    x.premise "it was filed jointly by the persons listed in paras. (a) to (c)" = true ∧
    x.defeats "39(2.1)" = false ∧
    x.defeats "95(2)(g.04)" = false ∧
    x.candidate "S. 39(2.1) and para. 95(2)(g.04) do not apply in respect of a repayment, in whole or in part, of a loan or indebtedness if an election was filed with the Minister before 2019 jointly by (a) the borrowing party, (b) if the creditor is a creditor affiliate, each qualifying entity of which the creditor affiliate is a foreign affiliate (a named gap), and (c) if the creditor is a creditor partnership, each qualifying entity of which a member of the creditor partnership is a foreign affiliate. Carried as a definition (an election-based non-application rule) by the pilot convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_2_3, and_assoc]

end rule_ITA_39_2_3

namespace rule_ITA_39_3A

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_3A.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer issued the bond, debenture or similar obligation" = true ∧
    x.premise "the taxpayer later purchased it in the open market, in the normal manner, in a taxation year and after 1971" = true ∧
    x.premise "the amount counts only to the extent that it would not, if s. 3 were read in the manner described in para. 39(1)(a) and this Act were read without reference to ss. 80(12) and (13), be included in computing the taxpayer's income for the year or any other taxation year (the closing words of s. 39(3), which limit paras. (a) and (b) alike)" = true ∧
    x.candidate "Where a taxpayer has issued any bond, debenture or similar obligation and has at any subsequent time in a taxation year and after 1971 purchased the obligation in the open market, in the manner in which such an obligation would normally be purchased in the open market by any member of the public, the amount, if any, by which the amount for which the obligation was issued (issuedAmount) exceeds the purchase price paid or agreed to be paid for it (purchasePrice) is deemed to be a capital gain of the taxpayer for the year from the disposition of a capital property. Formula: excess(issuedAmount, purchasePrice). The deemed gain counts only to the extent stated in the closing words of s. 39(3) (see ITA-39-3B)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_3A, and_assoc]

end rule_ITA_39_3A

namespace rule_ITA_39_3B

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_3B.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer issued the obligation and repurchased it in the open market as described in the s. 39(3) chapeau" = true ∧
    x.premise "the deemed loss counts only to the extent stated in the closing words of s. 39(3)" = true ∧
    x.candidate "In the circumstances of s. 39(3) (see ITA-39-3A), the amount, if any, by which the purchase price paid or agreed to be paid for the obligation (purchasePrice) exceeds the greater of the principal amount of the obligation (principalAmount) and the amount for which it was issued (issuedAmount) is deemed to be a capital loss of the taxpayer for the year from the disposition of a capital property. Formula: excess(purchasePrice, greater(principalAmount, issuedAmount)). Both para. (a) and para. (b) amounts count only to the extent that the amount determined under para. 39(3)(a) or (b) would not, if s. 3 were read in the manner described in para. 39(1)(a) and the Act were read without ss. 80(12) and (13), be included or deductible in computing the taxpayer's income for the year or any other year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_3B, and_assoc]

end rule_ITA_39_3B

namespace rule_ITA_39_4

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_4.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a Canadian security has been disposed of by the taxpayer in the year" = true ∧
    x.premise "the taxpayer elects in prescribed form in the return of income for the year" = true ∧
    x.defeats "39(5)" = false ∧
    x.candidate "Except as provided in s. 39(5), where a Canadian security (ITA-39-6) has been disposed of by a taxpayer in a taxation year and the taxpayer so elects in prescribed form (prescribed form is a named gap: the Regulations) in the taxpayer's return of income under Part I for that year, (a) every Canadian security owned by the taxpayer in that year or any subsequent year is deemed to have been a capital property owned by the taxpayer in those years, and (b) every disposition by the taxpayer of any such Canadian security is deemed to be a disposition of a capital property. A deeming by election, carried as a definition by the pilot convention (golden case G3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_4, and_assoc]

end rule_ITA_39_4

namespace rule_ITA_39_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purpose of determining the income of a taxpayer who is a member of a partnership, ss. 39(4) and (5) apply as if (a) every Canadian security (ITA-39-6) owned by the partnership were owned by the taxpayer, and (b) every Canadian security disposed of by the partnership in a fiscal period of the partnership were disposed of by the taxpayer at the end of that fiscal period. A read-as application rule carried as a definition by the pilot convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_4_1, and_assoc]

end rule_ITA_39_4_1

namespace rule_ITA_39_5

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_5.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is not a mutual fund corporation or a mutual fund trust" = true ∧
    x.premise "at the time of the disposition the taxpayer is within one of paras. (a), (b), (f) or (g)" = true ∧
    x.defeats "39(4)" = false ∧
    x.candidate "An election under s. 39(4) does not apply to a disposition of a Canadian security (ITA-39-6) by a taxpayer (other than a mutual fund corporation or a mutual fund trust, ss. 132(6) and (6.2), named gaps) who at the time of the disposition is (a) a trader or dealer in securities, (b) a financial institution as defined in s. 142.2(1), (f) a corporation whose principal business is the lending of money or the purchasing of debt obligations or a combination thereof, or (g) a non-resident, or any combination thereof. Paras. (c) to (e) are repealed. Carried as a definition of the reach of s. 39(4) by the pilot convention for exception provisions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_5, and_assoc]

end rule_ITA_39_5

namespace rule_ITA_39_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of s. 39, “Canadian security” means a security (other than a prescribed security, a named gap: the Regulations) that is a share of the capital stock of a corporation resident in Canada, a unit of a mutual fund trust (s. 132(6.2), a named gap) or a bond, debenture, bill, note, mortgage, hypothecary claim or similar obligation issued by a person resident in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_6, and_assoc]

end rule_ITA_39_6

namespace rule_ITA_39_7

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_7.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "only to the extent the credit was not deducted from tax otherwise payable for the immediately preceding year" = true ∧
    x.candidate "The amount of any unused share-purchase tax credit of a taxpayer for a particular taxation year, to the extent that it was not deducted from the taxpayer's tax otherwise payable under Part I for the immediately preceding taxation year, is deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_7, and_assoc]

end rule_ITA_39_7

namespace rule_ITA_39_8

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_8.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "only to the extent the credit was not deducted from tax otherwise payable for the immediately preceding year" = true ∧
    x.premise "the 147% formula applies only where the taxpayer is an individual" = true ∧
    x.candidate "The amount of any unused scientific research and experimental development tax credit of a taxpayer for a particular taxation year, to the extent that it was not deducted from the taxpayer's tax otherwise payable under Part I for the immediately preceding taxation year, is deemed to be a capital loss of the taxpayer from a disposition of property for the year immediately following the particular year, except that where the taxpayer is an individual the capital loss is deemed to be 147% of that amount. Formula (the individual case): 147/100 of unusedCredit. For a corporation the deemed loss is the amount itself; that case states no formula and is carried in this statement only (golden case FP10)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_8, and_assoc]

end rule_ITA_39_8

namespace rule_ITA_39_9

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_9.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is an individual other than a trust" = true ∧
    x.premise "creditsGross is the total of the subpara. (b)(i), (i.1) and (i.2) amounts, each computed for its own period as the text states" = true ∧
    x.candidate "In computing the business investment loss of a taxpayer who is an individual (other than a trust) for a taxation year from the disposition of a particular property, there is deducted an amount equal to the lesser of (a) the amount that would be the taxpayer's business investment loss for the year from the disposition of the particular property if para. 39(1)(c) were read without subpara. 39(1)(c)(viii) (bilBeforeDeduction), and (b) the amount, if any, by which the total of the grossed-up lifetime capital gains exemption deductions described in subparas. (b)(i), (i.1) and (i.2) — twice the s. 110.6, 110.61 or 110.62 deductions for the years described, 3/2 or reciprocal-fraction amounts for the transition years, and 4/3 amounts for years ending after 1989 and before February 28, 2000 (creditsGross, supplied as one total) — exceeds the total of the amounts deducted under para. 39(1)(c) by virtue of subpara. (viii) for preceding years and for other property in the year (priorDeductions). Formula: lesser(bilBeforeDeduction, excess(creditsGross, priorDeductions)). The read-as of “3/2” as “4/3” for the s. 14(1)(a)(v) portion is carried in this statement only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_9, and_assoc]

end rule_ITA_39_9

namespace rule_ITA_39_10

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_10.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is a trust" = true ∧
    x.premise "creditsGross is the total of the subpara. (b)(i), (i.1) and (i.2) designated amounts, each computed for its own period as the text states" = true ∧
    x.candidate "In computing the business investment loss of a trust for a taxation year from the disposition of a particular property, there is deducted an amount equal to the lesser of (a) the amount that would be the trust's business investment loss for the year from the disposition of the particular property if para. 39(1)(c) were read without subpara. 39(1)(c)(viii) (bilBeforeDeduction), and (b) the amount, if any, by which the total of the grossed-up amounts designated by the trust under s. 104(21.2) in respect of a beneficiary for preceding years, on the same 2x, 3/2 (or reciprocal-fraction) and 4/3 pattern as s. 39(9) (creditsGross, supplied as one total), exceeds the total of the amounts deducted by the trust under para. 39(1)(c) by virtue of subpara. (viii) for preceding years and for other property in the year (priorDeductions). Formula: lesser(bilBeforeDeduction, excess(creditsGross, priorDeductions)) — the same shape as s. 39(9). The read-as of “3/2” as “4/3” for the s. 14(1)(a)(v) portion is carried in this statement only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_10, and_assoc]

end rule_ITA_39_10

namespace rule_ITA_39_11

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_11.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a deduction for bad debts was made under s. 20(4.2) in respect of the debt for a preceding year" = true ∧
    x.premise "an amount is received in the year on account of the debt" = true ∧
    x.candidate "Where an amount is received in a taxation year on account of a debt (the recovered amount) in respect of which a deduction for bad debts had been made under s. 20(4.2) in computing a taxpayer's income for a preceding year, the amount, if any, by which 1/2 of the recovered amount (recoveredAmount) exceeds the amount determined under para. 12(1)(i.1) in respect of the recovered amount (amt121) is deemed to be a taxable capital gain of the taxpayer from a disposition of capital property in the year. Formula: excess(1/2 of recoveredAmount, amt121)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_11, and_assoc]

end rule_ITA_39_11

namespace rule_ITA_39_12

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_12.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount was paid under a guarantee arrangement in respect of the corporation's debt" = true ∧
    x.premise "it was paid to a person with whom the taxpayer dealt at arm's length" = true ∧
    x.premise "the corporation was a small business corporation at the two times stated in para. (c)" = true ∧
    x.candidate "For the purpose of para. 39(1)(c), where (a) an amount was paid by a taxpayer in respect of a debt of a corporation under an arrangement under which the taxpayer guaranteed the debt, (b) the amount was paid to a person with whom the taxpayer was dealing at arm's length (s. 251, a named gap), and (c) the corporation was a small business corporation (s. 248(1), a named gap) at the time the debt was incurred and at any time in the 12 months before the time an amount first became payable by the taxpayer under the arrangement in respect of a debt of the corporation, that part of the amount that is owing to the taxpayer by the corporation is deemed to be a debt owing to the taxpayer by a small business corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_12, and_assoc]

end rule_ITA_39_12

namespace rule_ITA_39_13

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_13.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "each amount is a repayment of assistance of one of the two kinds described, made after the disposition of the property" = true ∧
    x.candidate "The total of all amounts paid by a taxpayer in a taxation year, each of which is (a) such part of any assistance described in subpara. 53(2)(k)(i) in respect of, or for the acquisition of, a capital property (other than depreciable property, s. 13(21), a named gap) by the taxpayer that was repaid by the taxpayer in the year, where the repayment is made after the disposition of the property and under an obligation to repay all or any part of the assistance, or (b) an amount repaid by the taxpayer in the year in respect of a capital property (other than depreciable property) acquired by the taxpayer that is repaid after its disposition and that would have been an amount described in subpara. 53(2)(s)(ii) had the repayment been made before the disposition, is deemed to be a capital loss of the taxpayer for the year from the disposition of property by the taxpayer in the year and, for the purpose of s. 110.6, that property is deemed to have been disposed of by the taxpayer in the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_13, and_assoc]

end rule_ITA_39_13

namespace rule_ITA_39_1_1ECGB

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_1ECGB.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_1ECGB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxation year ends before 2005" = true ∧
    x.premise "A, C and F each take the branch the text assigns to the kind of flow-through entity" = true ∧
    x.candidate "In s. 39.1, the “exempt capital gains balance” of an individual for a taxation year that ends before 2005 in respect of a flow-through entity (ITA-39.1-1FTE) is A - B - C - F, where A is (a) if the entity is a trust referred to in any of paras. (f) to (j) of the definition flow-through entity, the amount determined under para. 110.6(19)(c) in respect of the individual's interest or interests in it, and (b) in any other case, the lesser of (i) 4/3 of the total of the taxable capital gains that resulted from elections under s. 110.6(19) in respect of the individual's interests in or shares of the entity, and (ii) the amount that would be determined under subpara. (i) on the D - E designated-amount recomputation and reading the Act without s. 110.6(20) (aAmt, supplied as one amount; its own computation is in prose); B is the total of the amounts by which the individual's capital gains for preceding years from dispositions of interests in or shares of the entity were reduced under s. 39.1(2) (bAmt); C is the para. (a), (b) or (c) total of prior reductions under ss. 39.1(3), (4) and (repealed) (5), or (6), grossed up by the period fractions the text states (cAmt, supplied as one amount); and F is, for a trust described in paras. (g) to (j) of the definition, the total of amounts included before the year in the cost of a property under s. 107(2.2) or para. 144(7.1)(c) because of the balance, and nil in any other case (fAmt). Formula: excess(excess(excess(aAmt, bAmt), cAmt), fAmt). The text states the bare formula A - B - C - F with no floor words; the floor at nil rests on s. 257 (encoded at ITA-257 in ita-capital-gains-core), matching ITA-39.1-2 and ITA-39.1-4." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_1ECGB, and_assoc]

end rule_ITA_39_1_1ECGB

namespace rule_ITA_39_1_1FTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_1FTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 39.1, “flow-through entity” means (a) an investment corporation, (b) a mortgage investment corporation, (c) a mutual fund corporation (s. 132(6), a named gap), (d) a mutual fund trust (s. 132(6.2), a named gap), (e) a partnership, (f) a related segregated fund trust for the purpose of s. 138.1, (g) a trust governed by an employees profit sharing plan, (h) a trust maintained primarily for the benefit of employees of a corporation or of two or more corporations that do not deal at arm's length with each other, where one of the main purposes of the trust is to hold interests in, or civil law rights in, shares of the corporation or corporations or of a corporation not dealing at arm's length with them, (i) a trust established exclusively for the benefit of persons each of whom was, when the trust was created, a person from whom the trust received property or a creditor of that person, where one of the main purposes of the trust is to secure payments to such a creditor, and (j) a trust all or substantially all of whose properties consist of shares of a corporation, established under an agreement between two or more shareholders, one of whose main purposes is to provide for the exercise of voting rights in respect of those shares." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_1FTE, and_assoc]

end rule_ITA_39_1_1FTE

namespace rule_ITA_39_1_2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is at a time after February 22, 1994" = true ∧
    x.premise "the reduction is the amount the individual claims, not exceeding the formula amount" = true ∧
    x.candidate "Where at any time after February 22, 1994 an individual disposes of an interest in or a share of the capital stock of a flow-through entity (ITA-39.1-1FTE), the individual's capital gain, if any, otherwise determined for a taxation year from the disposition is reduced by such amount as the individual claims, not exceeding A - B - C, where A is the exempt capital gains balance (ITA-39.1-1ECGB) of the individual for the year in respect of the entity (ecgb), B is twice the amount claimed under s. 39.1(3) for the year in respect of the entity if the entity made a s. 104(21) designation in respect of the individual, twice the amount claimed under s. 39.1(4) if the entity is a partnership, and in any other case the amount claimed under s. 39.1(6) (bAmt, supplied as the B amount so determined), and C is the total of all reductions under this subsection in the individual's capital gains otherwise determined for the year from dispositions of other interests in or shares of the entity (cReductions). Formula (the cap): excess(excess(ecgb, bAmt), cReductions). The text states the bare formula A - B - C with no floor words; the floor at nil rests on s. 257 (encoded at ITA-257 in ita-capital-gains-core): the cap is an amount determined by an algebraic formula, and a reduction claim cannot exceed a nil cap. This is the same s. 257 convention the core block applies to ss. 39(1.1)(b), (c) and 40(2)(b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_2, and_assoc]

end rule_ITA_39_1_2

namespace rule_ITA_39_1_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxable capital gain results from a designation under s. 104(21) by a flow-through entity" = true ∧
    x.premise "the reduction is the amount the individual claims, not exceeding the cap" = true ∧
    x.candidate "The taxable capital gain otherwise determined under s. 104(21) of an individual for a taxation year as a result of a designation made under that subsection by a flow-through entity (ITA-39.1-1FTE) is reduced by such amount as the individual claims, not exceeding 1/2 of the individual's exempt capital gains balance (ITA-39.1-1ECGB) for the year in respect of the entity. Formula (the cap amount): 1/2 of ecgb." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_3, and_assoc]

end rule_ITA_39_1_3

namespace rule_ITA_39_1_4

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_4.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property was not acquired by the partnership after February 22, 1994 in a transfer to which s. 97(2) applied" = true ∧
    x.premise "the partnership's fiscal period ends after February 22, 1994 and in the year" = true ∧
    x.premise "the reduction is the amount the individual claims, not exceeding the formula amount" = true ∧
    x.candidate "An individual's share otherwise determined for a taxation year of a taxable capital gain of a partnership from the disposition of a property (other than property acquired by the partnership after February 22, 1994 in a transfer to which s. 97(2) applied) for its fiscal period that ends after February 22, 1994 and in the year is reduced by such amount as the individual claims, not exceeding A - B, where A is 1/2 of the individual's exempt capital gains balance (ITA-39.1-1ECGB) for the year in respect of the partnership (ecgb), and B is the total of amounts claimed by the individual under this subsection in respect of other taxable capital gains of the partnership for that fiscal period (priorClaims). Formula (the cap): excess(1/2 of ecgb, priorClaims). The text states the bare formula A - B with no floor words; the floor at nil rests on s. 257 (encoded at ITA-257 in ita-capital-gains-core), as on ITA-39.1-2: the cap is an amount determined by an algebraic formula, and a claim cannot exceed a nil cap." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_4, and_assoc]

end rule_ITA_39_1_4

namespace rule_ITA_39_1_6

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_6.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the gains result from elections, allocations or designations made after February 22, 1994 by a flow-through entity" = true ∧
    x.premise "the reduction is the amount the individual claims, not exceeding the balance" = true ∧
    x.candidate "The total capital gains otherwise determined under s. 130.1(4) or 131(1), ss. 138.1(3) and (4) or s. 144(4), as the case may be, of an individual for a taxation year as a result of one or more elections, allocations or designations made after February 22, 1994 by a flow-through entity (ITA-39.1-1FTE) are reduced by such amount as the individual claims, not exceeding the individual's exempt capital gains balance (ITA-39.1-1ECGB) for the year in respect of the entity." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_6, and_assoc]

end rule_ITA_39_1_6

namespace rule_ITA_39_1_7

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_7.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the individual ceases to be a member, shareholder or beneficiary of the entity" = true ∧
    x.candidate "Notwithstanding s. 39.1(1), where at any time an individual ceases to be a member or shareholder of, or a beneficiary under, a flow-through entity (ITA-39.1-1FTE), the exempt capital gains balance (ITA-39.1-1ECGB) of the individual in respect of the entity for each taxation year that begins after that time is deemed to be nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_39_1_7, and_assoc]

end rule_ITA_39_1_7

namespace rule_ITA_40_1_01

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_01.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is the making of a gift, other than an excepted gift, of a non-qualifying security to a qualified donee" = true ∧
    x.premise "the claim is made in prescribed form filed with the return for the particular year and does not exceed the eligible amount of the gift" = true ∧
    x.premise "the taxpayer is not deemed by s. 118.1(13) to have made a gift before the end of the particular year in the circumstances stated" = true ∧
    x.candidate "A taxpayer's gain for a particular taxation year from a disposition of a non-qualifying security of the taxpayer (as defined in s. 118.1(18); qualified donee, s. 149.1(1), and excepted gift, s. 118.1(19), are named gaps) that is the making of a gift (other than an excepted gift) to a qualified donee is the amount, if any, by which (a) where the disposition occurred in the particular year, the gain-base amount (gainBase: proceeds minus the total of adjusted cost base immediately before the disposition and outlays for the disposition), or (b) where the disposition occurred in the 60-month period ending at the beginning of the particular year, the amount deducted under para. (c) in computing the gain for the preceding year from the disposition (gainBase in that branch), exceeds (c) the amount the taxpayer claims in prescribed form filed with the return for the particular year, not exceeding the eligible amount of the gift (claimAmount), where the taxpayer is not deemed by s. 118.1(13) to have made a gift of property before the end of the particular year as a consequence of a disposition of the security by the donee or of the security ceasing to be a non-qualifying security before the end of the year. Formula: excess(gainBase, claimAmount); gainBase is supplied as the para. (a) or (b) amount, whose own computation repeats the s. 40(1)(a)(i) shape and is carried in this statement." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_01, and_assoc]

end rule_ITA_40_1_01

namespace rule_ITA_40_1_2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is of shares of a corporation resident in Canada to another corporation" = true ∧
    x.premise "the conditions in s. 84.1(2.31) or (2.32) are satisfied in respect of the disposition" = true ∧
    x.defeats "40(1)(a)(iii)" = false ∧
    x.candidate "In computing the amount a taxpayer may claim under subpara. 40(1)(a)(iii) on a disposition of shares of the capital stock of a corporation resident in Canada to another corporation, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the conditions in s. 84.1(2.31) or (2.32) are satisfied in respect of the disposition. A read-as substitution in the reserve ceiling, carried as a definition and as an exception edge on the rewriting provision, following the core block's s. 40(1.1) convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_2, and_assoc]

end rule_ITA_40_1_2

namespace rule_ITA_40_1_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the shares were disposed of under a qualifying business transfer" = true ∧
    x.defeats "40(1)(a)(iii)" = false ∧
    x.candidate "In computing the amount a taxpayer may claim under subpara. 40(1)(a)(iii) in computing the gain from the disposition of a share of the capital stock of a corporation, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the shares were disposed of by the taxpayer under a qualifying business transfer (s. 248(1), a named gap). A read-as substitution, carried as in ITA-40-1.2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_3, and_assoc]

end rule_ITA_40_1_3

namespace rule_ITA_40_1_4

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_4.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the shares were disposed of under a qualifying cooperative conversion" = true ∧
    x.defeats "40(1)(a)(iii)" = false ∧
    x.candidate "In computing the amount a taxpayer may claim under subpara. 40(1)(a)(iii) in computing the gain from the disposition of a share of the capital stock of a corporation, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively, if the shares were disposed of by the taxpayer under a qualifying cooperative conversion (s. 248(1), a named gap). A read-as substitution, carried as in ITA-40-1.2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_1_4, and_assoc]

end rule_ITA_40_1_4

namespace rule_ITA_40_2D

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2D.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is a corporation" = true ∧
    x.premise "the property disposed of is a bond or debenture" = true ∧
    x.candidate "Notwithstanding s. 40(1), where the taxpayer is a corporation, its loss for a taxation year from the disposition of a bond or debenture is its loss therefrom for the year otherwise determined, less the total of such amounts received by it as, on account or in lieu of payment of, or in satisfaction of interest thereon as were, by virtue of para. 81(1)(m), not included in computing its income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2D, and_assoc]

end rule_ITA_40_2D

namespace rule_ITA_40_2E1

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E1.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the obligation is not, for the foreign affiliate surplus computations described, an obligation that is or would be excluded property of the particular taxpayer" = true ∧
    x.premise "the three persons or partnerships are related to each other at that time, applying para. 80(2)(j) as the paragraph directs" = true ∧
    x.candidate "Notwithstanding s. 40(1), a particular taxpayer's loss, if any, from the disposition at any time to a particular person or partnership of an obligation that was, immediately after that time, payable by another person or partnership to the particular person or partnership is nil if the particular taxpayer, the particular person or partnership and the other person or partnership are related to each other (related persons, s. 251(2)-(6), a named gap) at that time, or would be related at that time if para. 80(2)(j) applied for the purpose of this paragraph. The foreign-affiliate surplus carve-out for obligations that are or would be excluded property (s. 95(1), a named gap) is a condition of the paragraph, recorded below." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E1, and_assoc]

end rule_ITA_40_2E1

namespace rule_ITA_40_2E2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "part of the consideration for the settlement or extinguishment consists of other commercial obligations issued to the taxpayer" = true ∧
    x.premise "subject to para. (e.3) (ITA-40-2E3)" = true ∧
    x.defeats "40(2)(e.3)" = false ∧
    x.candidate "Notwithstanding s. 40(1) and subject to para. (e.3), a taxpayer's loss on the settlement or extinguishment of a particular commercial obligation (s. 80(1), a named gap) issued by a person or partnership and payable to the taxpayer is deemed to be A x (B - C)/B if any part of the consideration given for the settlement or extinguishment consists of one or more other commercial obligations issued by the person or partnership to the taxpayer, where A is the amount, if any, that would be the taxpayer's loss from the disposition of the particular obligation if the Act were read without this paragraph (lossBase), B is the total fair market value of all the consideration given, and C is the total fair market value of the other obligations. Formula: lossBase x bcRatio, where bcRatio is (B - C)/B supplied as one exact amount (the expression type has no division by a variable), as the core block supplies prFraction." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E2, and_assoc]

end rule_ITA_40_2E2

namespace rule_ITA_40_2E3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the computation is of the taxpayer's exempt or taxable surplus or deficit in respect of another taxpayer" = true ∧
    x.premise "the taxpayer (or a member, if a partnership) is a foreign affiliate of the other taxpayer" = true ∧
    x.premise "the obligation is or would be excluded property of the taxpayer" = true ∧
    x.defeats "40(2)(e.2)" = false ∧
    x.candidate "Para. 40(2)(e.2) does not apply, for the purposes of computing the exempt surplus or exempt deficit and taxable surplus or taxable deficit of the taxpayer in respect of another taxpayer, where the taxpayer or, if the taxpayer is a partnership, a member of the taxpayer is a foreign affiliate (s. 95(1), a named gap) of the other taxpayer, to the particular commercial obligation (s. 80(1), a named gap) if it is, or would be if the taxpayer were a foreign affiliate of the other taxpayer, excluded property (s. 95(1), a named gap) of the taxpayer. Carried as a definition of the reach of para. (e.2) by the pilot convention for exception provisions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2E3, and_assoc]

end rule_ITA_40_2E3

namespace rule_ITA_40_2F

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2F.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property is a chance or right of one of the two kinds described" = true ∧
    x.premise "it is in connection with a lottery scheme or pool system of betting referred to in s. 205 of the Criminal Code" = true ∧
    x.candidate "Notwithstanding s. 40(1), a taxpayer's gain or loss from the disposition of (i) a chance to win a prize or bet, or (ii) a right to receive an amount as a prize or as winnings on a bet, in connection with a lottery scheme or a pool system of betting referred to in s. 205 of the Criminal Code, is nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2F, and_assoc]

end rule_ITA_40_2F

namespace rule_ITA_40_2H

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2H.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2H x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is a corporation" = true ∧
    x.premise "the controlled corporation was controlled by the taxpayer at any time in the year" = true ∧
    x.candidate "Notwithstanding s. 40(1), where the taxpayer is a corporation, its loss otherwise determined from the disposition at any time in a taxation year of shares of the capital stock of a corporation (the controlled corporation) that was controlled, directly or indirectly in any manner whatever, by it at any time in the year, is its loss therefrom otherwise determined less the amount, if any, by which (i) all amounts added under para. 53(1)(f.1) to the cost to a corporation (other than the controlled corporation) of property disposed of to that corporation by the controlled corporation, that were added during the period the controlled corporation was controlled by the taxpayer and that can reasonably be attributed to losses on the property that accrued during that period, exceeds (ii) all amounts by which losses have been reduced by this paragraph in respect of dispositions before that time of shares of the controlled corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2H, and_assoc]

end rule_ITA_40_2H

namespace rule_ITA_40_2I

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2I.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2I x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share is one of the prescribed-corporation or prescribed-plan shares described, or a property substituted for one" = true ∧
    x.candidate "Notwithstanding s. 40(1), where at a particular time a taxpayer has disposed of a share of the capital stock of a corporation that was at any time a prescribed venture capital corporation or a prescribed labour-sponsored venture capital corporation, or a share of a taxable Canadian corporation (“taxable Canadian corporation”, s. 248(1), a named gap) that was held in a prescribed stock savings plan, or of a property substituted for such a share, the taxpayer's loss from the disposition is deemed to be the amount, if any, by which (i) the loss otherwise determined (lossOtherwise) exceeds (ii) the amount, if any, by which (A) the amount of prescribed assistance that the taxpayer (or a person with whom the taxpayer was not dealing at arm's length, s. 251, a named gap) received or is entitled to receive in respect of the share (assistance) exceeds (B) the total of all amounts determined under subpara. 40(2)(i)(i) (priorAmounts) in respect of any disposition of the share or of the substituted property before the particular time by the taxpayer or by a person not dealing at arm's length with the taxpayer. Formula: excess(lossOtherwise, excess(assistance, priorAmounts))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_2I, and_assoc]

end rule_ITA_40_2I

namespace rule_ITA_40_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the s. 53(2) deductions (other than under para. 53(2)(c)) exceed the cost plus the s. 53(1) additions" = true ∧
    x.premise "para. (c) is subject to para. 93(1)(b)" = true ∧
    x.defeats "93(1)(b)" = false ∧
    x.candidate "Where (a) the total of all amounts required by s. 53(2) (except para. 53(2)(c)) to be deducted in computing the adjusted cost base to a taxpayer of any property at any time in a taxation year (deductions532) exceeds (b) the total of (i) the cost to the taxpayer of the property determined for the purpose of computing its adjusted cost base at that time (cost) and (ii) all amounts required by s. 53(1) to be added to the cost in computing the adjusted cost base at that time (additions531), then (c) subject to para. 93(1)(b), the amount of the excess is deemed to be a gain of the taxpayer for the year from a disposition at that time of the property, (d) for the purposes of s. 93 and ss. 116(6) and (6.1) the property is deemed to have been disposed of at that time, and (e) for the purposes of s. 2(3) and ss. 110.6 and 150 the property is deemed to have been disposed of in the year. Formula (the para. (c) excess): excess(deductions532, cost + additions531). The floor is in the provision's own gating words: the rules in paras. (c) to (e) apply only where the para. (a) total exceeds the para. (b) total, and the amount deemed is “the amount of the excess”. S. 53 itself is not encoded in any slice yet; the totals are supplied." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3, and_assoc]

end rule_ITA_40_3

namespace rule_ITA_40_3_1

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_1.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the member is a limited partner, or was a specified member at all times since becoming a member" = true ∧
    x.premise "the February 22, 1994 excluded-interest exception does not apply" = true ∧
    x.candidate "Where, at the end of a fiscal period of a partnership, a member of the partnership is a limited partner (ITA-40-3.14) of the partnership, or is a member who was a specified member (s. 248(1), a named gap) of the partnership at all times since becoming a member, except where the member's partnership interest was held on February 22, 1994 and is an excluded interest (ITA-40-3.15) at the end of the fiscal period, (a) the amount determined under s. 40(3.11) is deemed to be a gain from the disposition, at the end of the fiscal period, of the member's interest in the partnership, and (b) for the purposes of s. 2(3), s. 110.6, ss. 116(6) and (6.1) and s. 150, the interest is deemed to have been disposed of by the member at that time. S. 40(3.19) and (3.2) state when this subsection does not apply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_1, and_assoc]

end rule_ITA_40_3_1

namespace rule_ITA_40_3_11

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_11.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the para. A(b) and B(c) professional-partnership amounts enter only for a member of a professional partnership at the end of the fiscal period" = true ∧
    x.candidate "For the purpose of s. 40(3.1), the amount determined at any time in respect of a member's interest in a partnership is A - B, where A is the total of (a) all amounts required by s. 53(2) to be deducted in computing the adjusted cost base to the member of the interest at that time (deductions532) and (b) if the member is a member of a professional partnership (ITA-40-3.111) and that time is the end of the fiscal period, the amount referred to in subpara. 53(2)(c)(i) in respect of the member for that fiscal period (profAmt532); and B is the total of (a) the cost to the member of the interest determined for the purpose of computing its adjusted cost base at that time (cost), (b) all amounts required by s. 53(1) to be added to that cost (additions531), and (c) in the professional partnership case, the amount referred to in subpara. 53(1)(e)(i) for that fiscal period (profAmt531). Formula: excess(deductions532 + profAmt532, (cost + additions531) + profAmt531); the professional-partnership amounts are nil outside that case, and the text's bare A - B is floored here by the excess operation under s. 257 (encoded at ITA-257 in ita-capital-gains-core): the amount is determined by an algebraic formula, so where B exceeds A the amount that feeds the deemed gain of s. 40(3.1) is nil, not a negative amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_11, and_assoc]

end rule_ITA_40_3_11

namespace rule_ITA_40_3_111

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_111 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 40, “professional partnership” means a partnership through which one or more persons carry on the practice of a profession that is governed or regulated under a law of Canada or a province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_111, and_assoc]

end rule_ITA_40_3_111

namespace rule_ITA_40_3_12

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_12.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is a corporation, an individual other than a trust, or a graduated rate estate" = true ∧
    x.premise "the amount is elected in the return for the year that includes the end of the fiscal period" = true ∧
    x.candidate "If a corporation, an individual (other than a trust) or a graduated rate estate (s. 248(1), a named gap) — each the taxpayer — is a member of a partnership at the end of a fiscal period of the partnership, the taxpayer is deemed to have a loss from the disposition at that time of the member's interest in the partnership equal to the amount the taxpayer elects in the taxpayer's return of income for the taxation year that includes that time (electedAmount), not exceeding the lesser of (a) the amount, if any, by which the total of amounts deemed by s. 40(3.1) to be gains of the taxpayer from dispositions of the interest before that time (priorGains31) exceeds the total of amounts deemed by this subsection to be losses of the taxpayer from dispositions of the interest before that time (priorLosses312), and (b) the adjusted cost base to the taxpayer of the interest at that time (acbInterest). Formula (the cap): lesser(electedAmount, lesser(excess(priorGains31, priorLosses312), acbInterest))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_12, and_assoc]

end rule_ITA_40_3_12

namespace rule_ITA_40_3_13

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_13.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the contribution is made after February 21, 1994" = true ∧
    x.premise "one of the loan, payment or indebtedness events in para. (a) or (b) occurs" = true ∧
    x.premise "it is established the loan, payment or indebtedness was part of the series described" = true ∧
    x.candidate "For the purpose of applying s. 53 at any time to a member of a partnership who would be a member described in s. 40(3.1) if the fiscal period that includes that time ended at that time, where at any time after February 21, 1994 the member makes a contribution of capital to the partnership and (a) the partnership or a person or partnership with whom the partnership does not deal at arm's length (s. 251, a named gap) makes a loan to the member or to a person not dealing at arm's length with the member, or pays an amount as, on account of, in lieu of payment of or in satisfaction of a distribution of the member's share of partnership profits or capital, or (b) the member or a non-arm's length person becomes indebted to the partnership or to a non-arm's length person or partnership, and it is established, by subsequent events or otherwise, that the loan, payment or indebtedness was made or arose as part of a series of contributions and such loans, payments or other transactions, the contribution of capital is deemed not to have been made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_13, and_assoc]

end rule_ITA_40_3_13

namespace rule_ITA_40_3_131

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_131.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_131 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "avoiding s. 40(3.1) can reasonably be considered one of the main reasons for the non-specified-member status" = true ∧
    x.candidate "Where it can reasonably be considered that one of the main reasons a member of a partnership was not a specified member (s. 248(1), a named gap) of the partnership at all times since becoming a member is to avoid the application of s. 40(3.1) to the member's interest, the member is deemed for the purpose of that subsection to have been a specified member of the partnership at all times since becoming a member." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_131, and_assoc]

end rule_ITA_40_3_131

namespace rule_ITA_40_3_14

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_14.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_14 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one of paras. (a) to (d) is met at the particular time or within 3 years after it" = true ∧
    x.candidate "For the purpose of s. 40(3.1), a member of a partnership at a particular time is a “limited partner” of the partnership at that time if, at that time or within 3 years after that time, (a) by operation of any law governing the partnership arrangement, the liability of the member as a member is limited (except by operation of a statute of Canada or a province that limits the member's liability only for debts, obligations and liabilities arising from negligent acts or omissions, misconduct or fault of another member or an employee, agent or representative in the course of the partnership business while it is a limited liability partnership); (b) the member or a person not dealing at arm's length (s. 251, a named gap) with the member is entitled, immediately or in the future and absolutely or contingently, to receive an amount or obtain a benefit that would be described in para. 96(2.2)(d) if that paragraph were read without subparas. 40(3.14)(b)(ii) and (vi); (c) one of the reasons for the existence of the member who owns the interest can reasonably be considered to be to limit the liability of any person in respect of the interest, and cannot reasonably be considered to be to permit any person with an interest in the member to carry on that person's business (other than an investment business) in the most effective manner; or (d) there is an agreement or other arrangement for the disposition of an interest in the partnership and one of the main reasons for it can reasonably be considered to be to attempt to avoid the application of this subsection to the member." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_14, and_assoc]

end rule_ITA_40_3_14

namespace rule_ITA_40_3_15

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_15.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_15 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the business was carried on, or the property owned, throughout the period from February 22, 1994 to that time" = true ∧
    x.premise "there was no substantial contribution of capital or substantial increase in indebtedness in that period" = true ∧
    x.candidate "For the purpose of s. 40(3.1), an “excluded interest” in a partnership at any time means an interest in a partnership that actively carries on a business (active business, s. 248(1), is a named gap) that was carried on by it throughout the period beginning February 22, 1994 and ending at that time, or that earns income from a property that was owned by it throughout that period, unless in that period there was a substantial contribution of capital to the partnership or a substantial increase in its indebtedness. What is not substantial is fixed by s. 40(3.16), and s. 40(3.17) deems the carrying-on in the cases it lists." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_15, and_assoc]

end rule_ITA_40_3_15

namespace rule_ITA_40_3_16

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_16.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_16 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one of paras. (a) to (d) is met, with the dates the paragraph states" = true ∧
    x.candidate "For the purpose of s. 40(3.15), an amount is considered not to be substantial where (a) one of four branches: (i) it was raised under a written agreement entered into by the partnership before February 22, 1994 to issue an interest in the partnership and was expended on the expenditures contemplated by the agreement before 1995 (or before March 2, 1995 for the prescribed film productions described); (ii) it was raised under another written agreement entered into before February 22, 1994 and was expended on the expenditures contemplated by it on the same timing; (iii) it was used before 1995 (or March 2, 1995 for such a production) to make an expenditure required to be made under such an agreement; or (iv) it was used to repay a loan, debt or contribution of capital that had been received or incurred in respect of such an expenditure; (b) it was raised before 1995 under a prospectus, preliminary prospectus, offering memorandum or registration statement filed before February 22, 1994 with a public authority in Canada under Canadian or provincial securities legislation and, where required, accepted for filing, and expended before 1995 (or March 2, 1995 for such a film production) on the expenditures contemplated by the filed document; (c) it was raised before 1995 under an offering memorandum distributed as part of an offering where the memorandum completely or substantially completely described the securities and the terms, was distributed and solicitations made before February 22, 1994, the sale was substantially in accordance with it, and the funds are expended in accordance with it before 1995 (or March 2, 1995 for such a film production); or (d) it was used for an activity carried on by the partnership on February 22, 1994, but not for a significant expansion of the activity nor for the acquisition or production of a film production." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_16, and_assoc]

end rule_ITA_40_3_16

namespace rule_ITA_40_3_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purpose of s. 40(3.15), a partnership in respect of which para. 40(3.16)(a), (b) or (c) applies is considered to have actively carried on the business, or earned income from the property, contemplated in the document referred to in that paragraph throughout the period beginning February 22, 1994 and ending on the earlier of the closing date, if any, stipulated in the document and January 1, 1995. A deeming carried in the text's own “shall be considered” form." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_17, and_assoc]

end rule_ITA_40_3_17

namespace rule_ITA_40_3_18

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_18.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_18 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the interest was acquired after February 22, 1994" = true ∧
    x.premise "one of the succession or document cases in paras. (a) to (d) is met" = true ∧
    x.candidate "For the purpose of s. 40(3.1), a member of a partnership who acquired an interest in the partnership after February 22, 1994 is deemed to have held the interest on February 22, 1994 where the member acquired it (a) in circumstances where para. 70(6)(d.1) applied, the member's spouse or common-law partner (ss. 248(1), 252, named gaps) held the interest on February 22, 1994 (or, for a trust member, the taxpayer by whose will the trust was created held it), and immediately before that person's death the interest was an excluded interest (ITA-40-3.15); (b) in circumstances where para. 70(9.2)(c) applied, the member's parent held the interest on February 22, 1994 and it was then, immediately before the parent's death, an excluded interest; (c) in circumstances where para. 70(9.3)(e) applied and the s. 70(9.3) trust or the taxpayer by whose will it was created held the interest on February 22, 1994 and it was an excluded interest immediately before the death of the spouse or common-law partner referred to in s. 70(9.3); or (d) before 1995 under a document referred to in subpara. 40(3.16)(a)(i) or para. 40(3.16)(b) or (c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_18, and_assoc]

end rule_ITA_40_3_18

namespace rule_ITA_40_3_19

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_19 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "40(3)" = false ∧
    x.candidate "S. 40(3) does not apply in any case where s. 40(3.1) applies. Carried as a definition of the reach of s. 40(3) by the pilot convention for exception provisions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_19, and_assoc]

end rule_ITA_40_3_19

namespace rule_ITA_40_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "40(3.1)" = false ∧
    x.candidate "S. 40(3.1) does not apply in any case where para. 98(1)(c) or 98.1(1)(c) applies. Carried as a definition of the reach of s. 40(3.1) by the pilot convention for exception provisions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_2, and_assoc]

end rule_ITA_40_3_2

namespace rule_ITA_40_3_21

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_21.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_21 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer made an election under s. 180.01(1) in respect of the year" = true ∧
    x.candidate "If, in respect of a taxation year, a taxpayer has made an election under s. 180.01(1), the amount deemed to be a capital gain under para. 180.01(2)(b) is deemed to be a gain from the disposition of property for the taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_21, and_assoc]

end rule_ITA_40_3_21

namespace rule_ITA_40_3_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is not one described in paras. (c) to (g) of the superficial loss definition" = true ∧
    x.premise "the substituted property is acquired in the 61-day window from 30 days before to 30 days after the disposition" = true ∧
    x.premise "the substituted property is owned at the end of that window" = true ∧
    x.defeats "40(3.4)" = false ∧
    x.candidate "Application gate, carried as a definition of the reach of s. 40(3.4) (the pilot convention for gates; the strain is recorded here): s. 40(3.4) applies when (a) a corporation, trust or partnership (the transferor) disposes of a particular capital property — other than depreciable property (s. 13(21), a named gap) of a prescribed class and other than, for the purposes of computing the exempt surplus or exempt deficit, hybrid surplus or hybrid deficit, and taxable surplus or taxable deficit of a foreign affiliate of a taxpayer, in respect of the taxpayer, where the transferor is the affiliate or is a partnership of which the affiliate is a member, property that is, or would be, if the transferor were a foreign affiliate of the taxpayer, excluded property (s. 95(1), a named gap) of the transferor — otherwise than in a disposition described in any of paras. (c) to (g) of the definition superficial loss in s. 54 (encoded in ita-capital-gains-core); (b) during the period that begins 30 days before and ends 30 days after the disposition, the transferor or a person affiliated with the transferor (affiliated persons, s. 251.1, a named gap) acquires a property (the substituted property) that is, or is identical to, the particular property; and (c) at the end of the period, the transferor or an affiliated person owns the substituted property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_3, and_assoc]

end rule_ITA_40_3_3

namespace rule_ITA_40_3_4

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_4.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 40(3.3) applies to the disposition (ITA-40-3.3)" = true ∧
    x.candidate "If s. 40(3.4) applies because of s. 40(3.3) to a disposition of a particular property, (a) the transferor's loss, if any, from the disposition is deemed to be nil, and (b) the amount of the transferor's loss, if any, from the disposition (determined without reference to para. 40(2)(g) and this subsection) is deemed to be a loss of the transferor from a disposition of the particular property at the time that is immediately before the first time, after the disposition, at which one of the events in subparas. (b)(i) to (v) occurs: a 30-day period begins throughout which neither the transferor nor an affiliated person (s. 251.1, a named gap) owns the substituted property or an identical property acquired after the day 31 days before the period begins; the property would, if owned by the transferor, be deemed by s. 128.1 or s. 149(10) to have been disposed of; immediately before the transferor is subject to a loss restriction event (s. 251.2(2), encoded in ita-losses); the transferor or an affiliated person is deemed by s. 50 to have disposed of the property, where the substituted property is a debt or a share; or, for a corporate transferor, the listed liquidation, dissolution or winding-up times. For para. (b), a partnership that would otherwise cease to exist after the disposition is deemed not to have ceased to exist, and each person who was a member immediately before is deemed to remain a member, until immediately after the first such time (golden case G2: two deeming edges)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_4, and_assoc]

end rule_ITA_40_3_4

namespace rule_ITA_40_3_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of ss. 40(3.3) and (3.4), (a) a right to acquire a property (other than a right, as security only, derived from a mortgage, hypothec, agreement for sale or similar obligation) is deemed to be a property identical to the property; (b) a share acquired in exchange for another share in a transaction is deemed identical to the other share if s. 51, 86 or 87 applies to the transaction, or if s. 85.1 applies, s. 40(3.4) applied to a prior disposition of the other share, and none of the times in subparas. 40(3.4)(b)(i) to (v) has occurred for the prior disposition; (b.1) a share of a SIFT wind-up corporation in respect of a SIFT wind-up entity (ss. 248(1), 54, named gaps), acquired before 2013, is deemed identical to equity in the SIFT wind-up entity; (c) where ss. (3.3) and (3.4) apply to a disposition of a share and the issuing corporation is afterwards merged or combined (otherwise than in a para. (b) transaction), wound up under s. 88(1), or liquidated and dissolved in a qualifying or designated liquidation and dissolution (ss. 88(3.1), 95(1), named gaps), the successor corporation, the s. 88(1) parent, or the s. 88(3.1) taxpayer or s. 95(1) particular shareholder, as the case may be, is deemed to own the share while affiliated with the transferor; and (d) where the share is redeemed, acquired or cancelled by the corporation otherwise than in a para. (b) or (c) transaction, the transferor is deemed to own the share while the corporation is affiliated with the transferor. Affiliated persons (s. 251.1) are a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_5, and_assoc]

end rule_ITA_40_3_5

namespace rule_ITA_40_3_6

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_6.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation is affiliated with the taxpayer immediately after the disposition" = true ∧
    x.premise "the share is not a distress preferred share and not within the excluded-property carve-out" = true ∧
    x.candidate "If at any time a taxpayer disposes, to a corporation affiliated (s. 251.1, a named gap) with the taxpayer immediately after the disposition, of a share of a class of the capital stock of the corporation (other than a distress preferred share within s. 80(1), and other than, for the foreign affiliate surplus computations described, a property that is or would be excluded property within s. 95(1), a named gap), (a) the taxpayer's loss, if any, from the disposition is deemed to be nil, and (b) in computing the adjusted cost base to the taxpayer after that time of a share of a class of the capital stock of the corporation owned by the taxpayer immediately after the disposition, there is added the proportion of the taxpayer's loss from the disposition (determined without para. 40(2)(g) and this subsection) that the fair market value, immediately after the disposition, of the share is of the fair market value, immediately after the disposition, of all shares of the capital stock of the corporation owned by the taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_6, and_assoc]

end rule_ITA_40_3_6

namespace rule_ITA_40_3_61

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_61.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_61 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the legal representative's s. 164(6) election covers all or part of the estate's loss" = true ∧
    x.defeats "40(3.4)" = false ∧
    x.defeats "40(3.6)" = false ∧
    x.candidate "If, in the course of administering the estate of a deceased taxpayer, the taxpayer's legal representative elects under s. 164(6) to treat all or any portion of the estate's capital loss (determined without reference to ss. 40(3.4) and (3.6)) from the disposition of a share of the capital stock of a corporation as a capital loss of the deceased taxpayer from the disposition of the share, ss. 40(3.4) and (3.6) apply to the estate in respect of the loss only to the extent that the amount of the loss exceeds the portion of the loss to which the election applies. A saving of the elected portion from the suspended-loss rules, recorded as exception edges (the pilot convention for savings)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_61, and_assoc]

end rule_ITA_40_3_61

namespace rule_ITA_40_3_7

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_7.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the individual disposed of the property after ceasing to be resident in Canada" = true ∧
    x.premise "the dividends were received or deemed paid after the last acquisition of the property and while the individual was non-resident" = true ∧
    x.candidate "If an individual disposes of a property at any time after having ceased to be resident in Canada, for the purposes of applying ss. 100(4), 107(1) and 112(3) to (3.32) and (7) in computing the individual's loss from the disposition, (a) the individual is deemed to be a corporation in respect of dividends received by the individual, or deemed under Part XIII to have been paid to the individual, at a particular time that is after the time the individual last acquired the property and at which the individual was non-resident, and (b) an amount on account of each such taxable dividend received, and each amount so deemed paid, as a dividend from a corporation resident in Canada, to the extent it can reasonably be considered to relate to the property, is deemed to be a taxable dividend received by the individual that was deductible under s. 112 in computing the individual's taxable income or taxable income earned in Canada for the year that includes that particular time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_3_7, and_assoc]

end rule_ITA_40_3_7

namespace rule_ITA_40_4

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_4.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition was after 1971 to an individual in circumstances to which s. 70(6) or 73(1) applied" = true ∧
    x.candidate "Where a taxpayer has, after 1971, disposed of property to an individual in circumstances to which s. 70(6) or 73(1) applied, for the purposes of computing the individual's gain from the disposition of the property under para. 40(2)(b) or (c), as the case may be, (a) the individual is deemed to have owned the property throughout the period during which the taxpayer owned it, (b) the property is deemed to have been the individual's principal residence (encoded in ita-capital-gains-core) (i) where s. 70(6) applies, for any year for which it would, if the taxpayer had designated it in prescribed manner, have been the taxpayer's principal residence, and (ii) where s. 73(1) applies, for any year for which it was the taxpayer's principal residence, and (c) where the individual is a trust, the trust is deemed to have been resident in Canada during each year during which the taxpayer was resident in Canada." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_4, and_assoc]

end rule_ITA_40_4

namespace rule_ITA_40_6

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_6.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property was owned at the end of 1981 and continuously from the beginning of 1982 until the disposition" = true ∧
    x.premise "subject to s. 40(6.1) (ITA-40-6.1)" = true ∧
    x.defeats "40(6.1)" = false ∧
    x.candidate "Subject to s. 40(6.1), if a property was owned by a taxpayer, jointly or otherwise, at the end of 1981 and continuously from the beginning of 1982 until disposed of by the taxpayer, the gain determined under para. 40(2)(b) in respect of the disposition is not to exceed the amount, if any, by which the total of (a) the taxpayer's gain calculated under para. 40(2)(b) on the assumption the taxpayer disposed of the property on December 31, 1981 for proceeds equal to its fair market value on that date, and (b) the taxpayer's gain calculated under para. 40(2)(b) on the assumptions that the taxpayer acquired the property on January 1, 1982 at a cost equal to the para. (a) proceeds and that the description of B in para. 40(2)(b) is read without “one plus”, exceeds (c) the amount, if any, by which the fair market value of the property on December 31, 1981 exceeds the proceeds of disposition determined without reference to this subsection. A cap on the para. (2)(b) gain (encoded in ita-capital-gains-core), carried as a definition by the pilot convention for computation provisions; the two hypothetical gains are supplied by that computation and are not re-encoded here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_6, and_assoc]

end rule_ITA_40_6

namespace rule_ITA_40_6_1

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_6_1.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_6_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the trust owns the property at the end of 2016 and continuously from the beginning of 2017 until the disposition" = true ∧
    x.premise "the trust is not a trust described in subpara. (c.1)(iii.1) of the principal residence definition in its first year beginning after 2016" = true ∧
    x.premise "the disposition is after 2016 and is the trust's first disposition of the property after 2016" = true ∧
    x.defeats "40(6)" = false ∧
    x.candidate "If a trust owns property at the end of 2016, the trust is not in its first taxation year that begins after 2016 a trust described in subpara. (c.1)(iii.1) of the principal residence definition in s. 54, the trust disposes of the property after 2016, the disposition is the trust's first disposition of the property after 2016 and the trust owns the property, jointly or otherwise, continuously from the beginning of 2017 until the disposition, (a) s. 40(6) does not apply to the disposition, and (b) the trust's gain determined under para. 40(2)(b) in respect of the disposition is A + B - C, where A is the para. (2)(b) gain on the assumptions that the trust disposed of the property on December 31, 2016 for proceeds equal to its fair market value on that date and that para. (a) did not apply to that disposition (gainA), B is the para. (2)(b) gain on the assumptions that B in that paragraph is read without “one plus” and the trust acquired the property on January 1, 2017 at a cost equal to its December 31, 2016 fair market value (gainB), and C is the amount, if any, by which that fair market value exceeds the proceeds of disposition determined without reference to this subsection (excessC). Formula: excess(gainA + gainB, excessC): the prefatory words “the amount, if any, determined by the formula” floor the result at nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_6_1, and_assoc]

end rule_ITA_40_6_1

namespace rule_ITA_40_7

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_7.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property was acquired in satisfaction of all or part of a capital interest in a trust" = true ∧
    x.premise "s. 107(2) applies and s. 107(4) does not apply" = true ∧
    x.candidate "Where property has been acquired by a taxpayer in satisfaction of all or any part of the taxpayer's capital interest in a trust, in circumstances to which s. 107(2) applies and s. 107(4) does not apply, for the purposes of para. 40(2)(b) and the definition principal residence in s. 54 the taxpayer is deemed to have owned the property continuously since the trust last acquired it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_7, and_assoc]

end rule_ITA_40_7

namespace rule_ITA_40_7_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_7_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where an election was made under s. 110.6(19) in respect of a property of a taxpayer that was the taxpayer's principal residence for the 1994 taxation year or that, in the taxpayer's return for the year of disposition or of granting an option to acquire it, is designated as the taxpayer's principal residence, in determining, for the purposes of para. 40(2)(b) and ss. 40(4) to (7), the day the property was last acquired or reacquired by the taxpayer and the period throughout which it was owned by the taxpayer, the Act is read without reference to s. 110.6(19). A read-as rule carried as a definition by the pilot convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_7_1, and_assoc]

end rule_ITA_40_7_1

namespace rule_ITA_40_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The definitions in s. 70(10) — including “child” (s. 252 and the s. 70(10) definitions are named gaps) and the family farm or fishing corporation and partnership definitions — apply to s. 40. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_8, and_assoc]

end rule_ITA_40_8

namespace rule_ITA_40_9

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_9.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is a non-resident person" = true ∧
    x.premise "the property was last acquired before April 27, 1995" = true ∧
    x.premise "the two s. 115 reading tests in paras. (b) and (c) are both met" = true ∧
    x.candidate "If a non-resident person disposes of a taxable Canadian property (s. 248(1), a named gap) (a) that the person last acquired before April 27, 1995, (b) that would not be a taxable Canadian property immediately before the disposition if s. 115 were read as it applied to dispositions on April 26, 1995, and (c) that would be a taxable Canadian property immediately before the disposition if s. 115 were read as it applied to dispositions on January 1, 1996, the person's gain or loss from the disposition is deemed to be A x B/C, where A is the gain or loss determined without reference to this subsection (gainLossBase), B is the number of calendar months in the period beginning with May 1995 and ending with the calendar month that includes the disposition, and C is the number of calendar months in the period beginning with the calendar month of last acquisition and ending with the calendar month that includes the disposition. Formula: gainLossBase x monthRatio, where monthRatio is B/C supplied as one exact amount (the expression type has no division by a variable)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_9, and_assoc]

end rule_ITA_40_9

namespace rule_ITA_40_10

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_10.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the gain or loss arises from a fluctuation in the value of the currency of a foreign currency debt" = true ∧
    x.premise "the taxpayer previously realized a capital gain or loss in respect of the debt because of s. 111(12)" = true ∧
    x.defeats "40(11)" = false ∧
    x.candidate "Application gate, carried as a definition of the reach of s. 40(11) (the pilot convention for gates; the strain is recorded here): s. 40(11) applies in computing at any particular time a taxpayer's gain or loss (the new gain or new loss) in respect of any part (the relevant part, which may be the whole) of a foreign currency debt of the taxpayer, arising from a fluctuation in the value of the currency of the debt (other than a gain or capital loss arising because of s. 111(12)), if at any time before the particular time the taxpayer realized a capital loss or gain in respect of the debt because of s. 111(12). “Forgiven amount” in s. 40(11) has the s. 80(1) meaning (a named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_10, and_assoc]

end rule_ITA_40_10

namespace rule_ITA_40_11

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_11.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 40(10) applies (ITA-40-10)" = true ∧
    x.candidate "If s. 40(11) applies (gate at ITA-40-10), the new gain is the positive amount, or the new loss is the negative amount, as the case may be, determined by A + B - C, where A is the new gain determined without reference to this subsection, or, if the taxpayer would but for any application of s. 111(12) recognize a new loss, the amount of the new loss multiplied by -1 (signedA: the signed new gain or loss); B is the total of the portions of capital losses realized before the particular time in respect of the debt because of s. 111(12) that are reasonably attributable to the relevant part or to the forgiven amount, if any, as defined in s. 80(1) (a named gap) (lossesB); and C is the corresponding total for gains so realized (gainsC). Formula: (signedA + lossesB) - gainsC, a bare subtraction as the text states it; the sign convention of A is carried in the statement because the expression type has no negation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_11, and_assoc]

end rule_ITA_40_11

namespace rule_ITA_40_12

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_12.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is of capital property included in a flow-through share class of property" = true ∧
    x.premise "subpara. 38(a.1)(i) or (iii) applies to the disposition" = true ∧
    x.candidate "If at any time a taxpayer disposes of one or more capital properties included in a flow-through share class of property (s. 54, a named gap) and subpara. 38(a.1)(i) or (iii) applies to the disposition (the actual disposition), the taxpayer is deemed to have a capital gain from a disposition at that time of another capital property equal to the lesser of (a) the taxpayer's exemption threshold at that time in respect of the flow-through share class of property, and (b) the total of the capital gains from the actual disposition (calculated without reference to this subsection) (totalActualGains). Formula: lesser(exemptionThreshold, totalActualGains). Reading recorded: the text works by substitution (the s. 110.6 computation is run with “the lesser of (a) and (b)” read in place of the exempt-amount phrase), and the amount it yields cannot exceed either the para. (a) total of the thresholds or the para. (b) total of the actual gains; the cap is therefore recorded as the lesser of the two totals." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_12, and_assoc]

end rule_ITA_40_12

namespace rule_ITA_40_13

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_13.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property is included in Class 14.1 of Schedule II to the Regulations in respect of a business of the taxpayer" = true ∧
    x.premise "paras. (a) to (d) are all met, on the s. 14(5) amounts as stated" = true ∧
    x.defeats "40(14)" = false ∧
    x.candidate "Application gate, carried as a definition of the reach of s. 40(14) (the pilot convention for gates; the strain is recorded here): s. 40(14) applies in respect of a disposition by a taxpayer of a property included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the taxpayer if (a) the property was an eligible capital property (s. 14(5), a named gap) of the taxpayer immediately before January 1, 2017, (b) the amount determined for Q in the definition cumulative eligible capital in s. 14(5) in respect of the business immediately before January 1, 2017 is greater than nil, (c) the amount determined for B in that definition in respect of the business immediately before January 1, 2017 is nil, and (d) no amount is included in the taxpayer's income for a taxation year because of para. 13(38)(d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_13, and_assoc]

end rule_ITA_40_13

namespace rule_ITA_40_14

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_14.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_14 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 40(13) applies in respect of the disposition (ITA-40-13)" = true ∧
    x.premise "the reduction is the amount the taxpayer claims, not exceeding the formula amount" = true ∧
    x.candidate "If s. 40(14) applies (gate at ITA-40-13) in respect of a disposition at any time by a taxpayer of a property, the taxpayer's capital gain from the disposition is to be reduced by such amount as the taxpayer claims, not exceeding the amount by which (a) 2/3 of the amount determined for Q in the definition cumulative eligible capital in s. 14(5) (s. 14(5), a named gap) in respect of the business immediately before 2017 (qAmount) exceeds (b) the total of all amounts claimed under this subsection in respect of another disposition at or before that time (priorClaims). Formula (the cap): excess(2/3 of qAmount, priorClaims). The floor is in the text's own words: the cap is “the amount by which” (a) exceeds (b), which is nil where (b) equals or exceeds (a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_14, and_assoc]

end rule_ITA_40_14

namespace rule_ITA_40_15

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_15.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_15 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer is an individual and the property is included in Class 14.1 in respect of a business of the individual" = true ∧
    x.premise "paras. (a) and (b) are both met" = true ∧
    x.defeats "40(16)" = false ∧
    x.candidate "Application gate, carried as a definition of the reach of s. 40(16) (the pilot convention for gates; the strain is recorded here): s. 40(16) applies in respect of a disposition by an individual of a property included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of a business of the individual if (a) the property was an eligible capital property (s. 14(5), a named gap) of the individual immediately before January 1, 2017, and (b) the individual's exempt gains balance (s. 14(5), a named gap) in respect of the business is greater than nil for the taxation year that includes January 1, 2017." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_15, and_assoc]

end rule_ITA_40_15

namespace rule_ITA_40_16

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_16.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_16 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "s. 40(15) applies in respect of the disposition (ITA-40-15)" = true ∧
    x.premise "the reduction is the amount the individual claims, not exceeding the formula amount" = true ∧
    x.candidate "If s. 40(16) applies (gate at ITA-40-15) in respect of a disposition at any time by an individual of a property, the individual's capital gain from the disposition is to be reduced by such amount as the individual claims, not exceeding the amount by which (a) twice the individual's exempt gains balance (s. 14(5), a named gap) in respect of the business for the taxation year that includes January 1, 2017 (exemptBalance) exceeds (b) the total of (i) if para. 13(38)(d) applies in respect of the business for that year, the amount determined for D in para. 14(1)(b) for the purposes of para. 13(38)(d), and (ii) the total of amounts claimed under this subsection in respect of another disposition at or before that time (totalD, supplied as the para. (b) total). Formula (the cap): excess(2 x exemptBalance, totalD). The floor is in the text's own words: the cap is “the amount by which” (a) exceeds (b), which is nil where (b) equals or exceeds (a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_40_16, and_assoc]

end rule_ITA_40_16

namespace rule_ITA_42_1DEF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1DEF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 42(1), the person or partnership that disposed of a property and gave or incurred a warranty, covenant or other conditional or contingent obligation in respect of it is the “vendor”, and the property disposed of is the “subject property”. In-text labels carried as a definition rule (closure item: vendor / subject property, s. 42(1)). “Specified date” is defined by s. 42(2) at ITA-42-2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1DEF, and_assoc]

end rule_ITA_42_1DEF

namespace rule_ITA_42_1A

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1A.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (a)(i) applies where the amount is received or receivable on or before the specified date; para. (a)(ii) in any other case" = true ∧
    x.candidate "For the purposes of Subdivision c, an amount received or receivable by a vendor (ITA-42-1DEF) as consideration for a warranty, covenant or other conditional or contingent obligation given or incurred by the vendor in respect of a subject property disposed of by the vendor (i) if received or receivable on or before the specified date (ITA-42-2), is deemed to be received as consideration for the disposition by the vendor of the subject property (and not as consideration for the obligation) and is to be included in computing the vendor's proceeds of disposition of the subject property for the taxation year or fiscal period in which the disposition occurred, and (ii) in any other case, is deemed to be a capital gain of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time the amount is received or becomes receivable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1A, and_assoc]

end rule_ITA_42_1A

namespace rule_ITA_42_1B

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1B.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. (b)(i) applies where the outlay or expense is paid or payable on or before the specified date; para. (b)(ii) in any other case" = true ∧
    x.candidate "For the purposes of Subdivision c, an outlay or expense paid or payable by the vendor (ITA-42-1DEF) under a warranty, covenant or other conditional or contingent obligation given or incurred by the vendor in respect of the subject property disposed of by the vendor (i) if paid or payable on or before the specified date (ITA-42-2), is deemed to reduce the consideration for the disposition by the vendor of the subject property (and not to be an outlay or expense paid or payable under the obligation) and is to be deducted in computing the vendor's proceeds of disposition of the subject property for the taxation year or fiscal period in which the disposition occurred, and (ii) in any other case, is deemed to be a capital loss of the vendor from the disposition of a property by the vendor that occurs at the earlier of the time the outlay or expense is paid or becomes payable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_1B, and_assoc]

end rule_ITA_42_1B

namespace rule_ITA_42_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 42(1), “specified date” means (a) if the vendor is a partnership, the last day of the vendor's fiscal period in which the vendor disposed of the subject property, and (b) in any other case, the vendor's filing-due date for the vendor's taxation year in which the vendor disposed of the subject property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_42_2, and_assoc]

end rule_ITA_42_2

namespace rule_ITA_43_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purpose of computing a taxpayer's gain or loss for a taxation year from the disposition of part of a property, the adjusted cost base to the taxpayer, immediately before the disposition, of that part is the portion of the adjusted cost base to the taxpayer at that time of the whole property that can reasonably be regarded as attributable to that part. A computation rule carried as a definition by the pilot convention; the reasonable-attribution measure states no formula and is carried in this statement." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_1, and_assoc]

end rule_ITA_43_1

namespace rule_ITA_43_2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the disposition is of a covenant, easement or servitude in circumstances where s. 110.1(5) or 118.1(12) applies" = true ∧
    x.candidate "For the purposes of s. 43(1) and s. 53, if at any time a taxpayer disposes of a covenant or an easement to which land is subject or, for land in Quebec, a real or personal servitude, in circumstances where s. 110.1(5) or 118.1(12) applies, (a) the portion of the adjusted cost base to the taxpayer of the land immediately before the disposition that can reasonably be regarded as attributable to the covenant, easement or servitude is deemed to be A x B/C, where A is the adjusted cost base to the taxpayer of the land immediately before the disposition (landAcb), B is the amount determined under s. 110.1(5) or 118.1(12) in respect of the disposition, and C is the fair market value of the land immediately before the disposition; and (b) for greater certainty, the cost to the taxpayer of the land is reduced at the time of the disposition by the para. (a) amount. Formula: landAcb x bcRatio, where bcRatio is B/C supplied as one exact amount (the expression type has no division by a variable)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_2, and_assoc]

end rule_ITA_43_2

namespace rule_ITA_43_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the part disposition would arise solely from the satisfaction of a right to enforce payment by the trust" = true ∧
    x.premise "it is only paras. (h) and (i) of the disposition definition that prevent it from being a disposition" = true ∧
    x.candidate "Notwithstanding s. 43(1), where part of a capital interest of a taxpayer in a trust would, but for para. (h) or (i) of the definition disposition in s. 248(1) (encoded in ita-capital-gains-core), be disposed of solely because of the satisfaction of a right to enforce payment of an amount by the trust, no part of the adjusted cost base to the taxpayer of the taxpayer's capital interest in the trust is allocated to that part of the capital interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_43_3, and_assoc]

end rule_ITA_43_3

namespace rule_ITA_44_1

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the former property is within para. (a) or (b) and is not a share of the capital stock of a corporation" = true ∧
    x.premise "for para. (a) property, the replacement property is acquired before the later of the end of the second taxation year following the initial year and 24 months after the end of the initial year" = true ∧
    x.premise "in any other case, before the later of the end of the first taxation year following the initial year and 12 months after the end of the initial year" = true ∧
    x.premise "the replacement property has not been disposed of before the time the taxpayer disposed of the former property" = true ∧
    x.premise "the taxpayer elects under this subsection in the return of income for the year of acquisition" = true ∧
    x.candidate "Where at any time in a taxation year (the initial year) an amount has become receivable by a taxpayer as proceeds of disposition of a capital property that is not a share of the capital stock of a corporation (the taxpayer's “former property”, an in-text label), that is either (a) property the proceeds of disposition of which are described in para. (b), (c) or (d) of the definition proceeds of disposition in s. 13(21) or in s. 54 (both encoded in ita-capital-gains-core), or (b) a property that was, immediately before the disposition, a former business property (s. 248(1), a named gap) of the taxpayer, and the taxpayer has, within the para. (c) window for para. (a) property or the para. (d) window for other property, acquired a capital property that is a replacement property (ITA-44-5) for the former property and that has not been disposed of before the time the taxpayer disposed of the former property, then, notwithstanding s. 40(1), if the taxpayer so elects under this subsection in the return for the year the replacement property was acquired, the paras. (e) and (f) computations apply (ITA-44-1E, ITA-44-1F). A computation provision carried as a definition by the pilot convention (golden case G1). Depreciable property and capital cost (s. 13(21)) are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1, and_assoc]

end rule_ITA_44_1

namespace rule_ITA_44_1E

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1E.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an election under s. 44(1) is in effect (ITA-44-1)" = true ∧
    x.premise "the formula states the initial-year branch of subpara. (e)(i)" = true ∧
    x.premise "subpara. (e)(iii) is subject to s. 44(1.1) (ITA-44-1.1) and does not apply in the s. 44(7) cases (ITA-44-7)" = true ∧
    x.defeats "44(1.1)" = false ∧
    x.candidate "Under an election in s. 44(1) (ITA-44-1), (e) the gain for a particular taxation year from the disposition of the former property is deemed to be the amount, if any, by which (i) where the particular year is the initial year, the lesser of (A) the amount, if any, by which the proceeds of disposition of the former property exceed, for depreciable property, the lesser of the proceeds computed without s. 44(6) and the total of its adjusted cost base immediately before the disposition and the disposition outlays, and in any other case that total (the clause (A) amount is excess(proceeds, acbOutlays), where acbOutlays is the adjusted cost base plus the outlays and expenses for the disposition, supplied as one total on the non-depreciable branch; the depreciable branch's inner lesser is carried in this statement), and (B) the amount, if any, by which the proceeds exceed the total of the cost (or capital cost, without para. (f)) of the replacement property and the disposition outlays (the clause (B) amount is excess(proceeds, replacementTotal), replacementTotal supplied as one total), or (ii) where the particular year is subsequent to the initial year, the amount claimed under subpara. (iii) for the immediately preceding year, exceeds (iii) subject to s. 44(1.1), the reserve the taxpayer claims for the particular year, not exceeding the lesser of the reasonable reserve and the 1/5-and-4 ceiling stated in subpara. (iii) (reserveClaimed, supplied as the amount so claimed). Formula (the initial-year branch): excess(lesser(excess(proceeds, acbOutlays), excess(proceeds, replacementTotal)), reserveClaimed). The subsequent-year branch and the reserve ceiling are carried in this statement only." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1E, and_assoc]

end rule_ITA_44_1E

namespace rule_ITA_44_1F

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1F.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an election under s. 44(1) is in effect (ITA-44-1)" = true ∧
    x.premise "the time is after the disposition of the former property" = true ∧
    x.candidate "Under an election in s. 44(1) (ITA-44-1), (f) the cost to the taxpayer (or, for depreciable property (s. 13(21), a named gap), the capital cost) of the replacement property at any time after the taxpayer disposed of the former property is deemed to be (i) its cost (or capital cost) otherwise determined (replacementCost), minus (ii) the amount, if any, by which the clause 44(1)(e)(i)(A) amount (clauseA) exceeds the clause 44(1)(e)(i)(B) amount (clauseB) (see ITA-44-1E). Formula: sub(replacementCost, excess(clauseA, clauseB)). The inner excess states the “amount, if any” floor of clause (ii); the outer operation is the text's bare “minus”, which carries no floor words, so it is a bare subtraction, and on inputs where clause (ii) exceeds the cost otherwise determined the encoded deemed cost goes negative. That is a finding about the text as encoded, recorded here and in the block's property file, and not changed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1F, and_assoc]

end rule_ITA_44_1F

namespace rule_ITA_44_1_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of paras. 44(1)(c) and (d), the period beginning on March 15, 2020 and ending on March 12, 2022 is not to be counted. A time-counting rule carried as a definition by the pilot convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_01, and_assoc]

end rule_ITA_44_1_01

namespace rule_ITA_44_1_1

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_1.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the former property is real or immovable property" = true ∧
    x.premise "because of s. 73(3), the s. 73(3.1) rules applied to the taxpayer and a child of the taxpayer on the disposition" = true ∧
    x.defeats "44(1)(e)(iii)" = false ∧
    x.candidate "In computing the amount a taxpayer may claim under subpara. 44(1)(e)(iii) in computing the gain from the disposition of a former property, that subparagraph is read as if the references to “1/5” and “4” were references to “1/10” and “9” respectively if the former property is real or immovable property in respect of the disposition of which, because of s. 73(3), the rules in s. 73(3.1) applied to the taxpayer and a child (s. 70(10) definitions, a named gap) of the taxpayer. A read-as substitution, carried as in ITA-40-1.2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_1, and_assoc]

end rule_ITA_44_1_1

namespace rule_ITA_44_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of the Act, the time at which a taxpayer has disposed of a property for which there are proceeds of disposition as described in para. (b), (c) or (d) of the definition proceeds of disposition in s. 13(21) or in s. 54, and the time at which an amount in respect of those proceeds has become receivable by the taxpayer, are deemed to be the earliest of (a) the day the taxpayer agreed to an amount as full compensation for the property lost, destroyed, taken or sold, (b) where a claim, suit, appeal or other proceeding was taken before tribunals or courts of competent jurisdiction, the day the compensation is finally determined by them, (c) where no such proceeding was taken within two years of the loss, destruction or taking, the day two years after the day of the loss, destruction or taking, (d) the time the taxpayer is deemed by s. 70 or para. 128.1(4)(b) to have disposed of the property, and (e) where the taxpayer is a corporation other than a subsidiary corporation referred to in s. 88(1), the time immediately before the winding-up of the corporation; and the taxpayer is deemed to have owned the property continuously until the time so determined." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_2, and_assoc]

end rule_ITA_44_2

namespace rule_ITA_44_3

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_3.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the compensation has been transferred or distributed to beneficiaries or other persons beneficially interested in an estate or trust" = true ∧
    x.defeats "70(3)" = false ∧
    x.candidate "S. 70(3) does not apply to compensation referred to in para. (b), (c) or (d) of the definition proceeds of disposition in s. 13(21) or in s. 54 that has been transferred or distributed to beneficiaries or other persons beneficially interested in an estate or trust. Carried as a definition of the reach of s. 70(3) by the pilot convention for exception provisions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_3, and_assoc]

end rule_ITA_44_3

namespace rule_ITA_44_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where a former property of a taxpayer was depreciable property (s. 13(21), a named gap) of the taxpayer, (a) if the taxpayer elected in respect of the property under s. 44(1), the taxpayer is deemed to have elected in respect of it under s. 13(4), and (b) if the taxpayer elected in respect of it under s. 13(4), the taxpayer is deemed to have elected in respect of it under s. 44(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_4, and_assoc]

end rule_ITA_44_4

namespace rule_ITA_44_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of s. 44, a particular capital property of a taxpayer is a “replacement property” for a former property of the taxpayer if (a) it is reasonable to conclude the property was acquired by the taxpayer to replace the former property; (a.1) it was acquired by the taxpayer and used by the taxpayer or a person related (s. 251(2)-(6), a named gap) to the taxpayer for a use that is the same as or similar to the use to which the taxpayer or a related person put the former property; (b) where the former property was used by the taxpayer or a related person for the purpose of gaining or producing income from a business, the particular property was acquired for the purpose of gaining or producing income from that or a similar business or for use by a related person for such a purpose; (c) where the former property was a taxable Canadian property (s. 248(1), a named gap) of the taxpayer, the particular property is a taxable Canadian property of the taxpayer; and (d) where the former property was a taxable Canadian property (other than treaty-protected property) of the taxpayer, the particular property is a taxable Canadian property (other than treaty-protected property) of the taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_5, and_assoc]

end rule_ITA_44_5

namespace rule_ITA_44_6

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_6.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the taxpayer so elects in the return of income for the year of acquiring the replacement property, to the extent elected" = true ∧
    x.candidate "If a taxpayer has disposed of property that was a former business property (s. 248(1), a named gap) and was in part a building and in part the land (or an interest, or for civil law a right, in it) subjacent to, or immediately contiguous to and necessary for the use of, the building, then for the purposes of Subdivision c, the amount, if any, by which (a) the proceeds of disposition of one such part determined without regard to this subsection exceed (b) the adjusted cost base to the taxpayer of that part is, to the extent the taxpayer so elects in the return for the year the taxpayer acquired a replacement property for the former business property, deemed not to be proceeds of disposition of that part and to be proceeds of disposition of the other part." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_6, and_assoc]

end rule_ITA_44_6

namespace rule_ITA_44_7

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_7.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one of the cases in paras. (a) to (c) is met" = true ∧
    x.defeats "44(1)(e)(iii)" = false ∧
    x.candidate "Subpara. 44(1)(e)(iii) does not apply to permit a taxpayer to claim any amount under it in computing a gain for a taxation year where (a) the taxpayer, at the end of the year or at any time in the immediately following year, was not resident in Canada or was exempt from tax under any provision of Part I; (b) the person to whom the former property was disposed of was a corporation that, immediately after the disposition, was controlled, directly or indirectly in any manner whatever, by the taxpayer, was controlled by a person or group by whom the taxpayer was controlled, or controlled the taxpayer (where the taxpayer is a corporation); or (c) the former property was disposed of to a partnership in which the taxpayer was, immediately after the disposition, a majority-interest partner. Carried as a definition of the reach of subpara. 44(1)(e)(iii) by the pilot convention for exception provisions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_7, and_assoc]

end rule_ITA_44_7

namespace rule_ITA_44_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The definitions in s. 70(10) — including “child” (s. 252 and the s. 70(10) definitions are named gaps) and the family farm or fishing corporation and partnership definitions — apply to s. 44. A definition by cross-reference; nothing is overridden." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_8, and_assoc]

end rule_ITA_44_8

namespace rule_ITA_44_1_ACBR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ACBR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 44.1, the “ACB reduction” of an individual in respect of a replacement share (ITA-44.1-RS) of the individual in respect of a qualifying disposition (ITA-44.1-QD) of the individual is D x (E/F), where D is the permitted deferral (ITA-44.1-PD) of the individual in respect of the qualifying disposition (permittedDeferral), E is the cost to the individual of the replacement share, and F is the cost to the individual of all the replacement shares in respect of the qualifying disposition. Formula: permittedDeferral x efRatio, where efRatio is E/F supplied as one exact amount (the expression type has no division by a variable)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ACBR, and_assoc]

end rule_ITA_44_1_ACBR

namespace rule_ITA_44_1_ABC

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ABC.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ABC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to s. 44.1(10) (ITA-44.1-10)" = true ∧
    x.defeats "44.1(10)" = false ∧
    x.candidate "In s. 44.1, an “active business corporation” at any time means, subject to s. 44.1(10), a corporation that is, at that time, a taxable Canadian corporation (“taxable Canadian corporation”, s. 248(1), a named gap) all or substantially all of the fair market value of the assets of which at that time is attributable to assets of the corporation that are (a) assets used principally in an active business (s. 248(1), a named gap) carried on by the corporation or by an active business corporation related (s. 251(2)-(6), a named gap) to the corporation, (b) shares issued by or debt owing by other active business corporations related to the corporation, or (c) a combination of the assets described in paras. (a) and (b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ABC, and_assoc]

end rule_ITA_44_1_ABC

namespace rule_ITA_44_1_CV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_CV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 44.1, the “carrying value” of the assets of a corporation at any time means the amount at which the assets of the corporation would be valued for the purpose of the corporation's balance sheet as of that time if that balance sheet were prepared in accordance with generally accepted accounting principles used in Canada at that time, except that an asset of a corporation that is a share or debt issued by a related corporation (related persons, s. 251(2)-(6), a named gap) is deemed to have a carrying value of nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_CV, and_assoc]

end rule_ITA_44_1_CV

namespace rule_ITA_44_1_EPA

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_EPA.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_EPA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the agreement is in writing" = true ∧
    x.premise "the purchase window in para. (b) is 60 days after receipt" = true ∧
    x.candidate "In s. 44.1, an “eligible pooling arrangement” in respect of an individual means an agreement in writing between the individual and another person or partnership (the investment manager) that provides for (a) the transfer of funds or other property by the individual to the investment manager for the purpose of making investments on behalf of the individual; (b) the purchase of eligible small business corporation shares (ITA-44.1-ESBCS) with those funds, or the proceeds of a disposition of the other property, within 60 days after receipt of the funds or property by the investment manager; and (c) the provision of a statement of account to the individual by the investment manager at the end of each month that ends after the transfer, disclosing the details of the investment portfolio held on behalf of the individual at the end of the month and of the transactions made on behalf of the individual during the month." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_EPA, and_assoc]

end rule_ITA_44_1_EPA

namespace rule_ITA_44_1_ESBCS

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ESBCS.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ESBCS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share is a common share issued by the corporation to the individual" = true ∧
    x.premise "the $100,000,000 carrying value test is met immediately before and after the issue" = true ∧
    x.candidate "In s. 44.1, an “eligible small business corporation share” of an individual means a common share issued by a corporation to the individual if (a) at the time the share was issued, the corporation was an eligible small business corporation (s. 248(1), a named gap), and (b) immediately before and after the share was issued, the total carrying value (ITA-44.1-CV) of the assets of the corporation and corporations related (s. 251(2)-(6), a named gap) to it did not exceed $100,000,000. (The consolidated section text carries two renderings of this definition: a first, fragmentary rendering (asset-test paragraphs only) and a second, complete rendering. This rule encodes the complete rendering; the text alone does not establish why the fragment stands there. The complete rendering turns on “common share”, whose own s. 44.1(1) definition is marked “[Repealed, 2026, c. 3, s. 8]” in the consolidated text: “common share” (s. 44.1(1), repealed 2026) is a named gap.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_ESBCS, and_assoc]

end rule_ITA_44_1_ESBCS

namespace rule_ITA_44_1_PD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_PD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 44.1, the “permitted deferral” of an individual in respect of a qualifying disposition (ITA-44.1-QD) of the individual is (G/H) x I, where G is the lesser of the individual's proceeds of disposition from the qualifying disposition and the total cost to the individual of the replacement shares (ITA-44.1-RS) in respect of the qualifying disposition, H is the individual's proceeds of disposition from the qualifying disposition, and I is the individual's capital gain from the qualifying disposition (capitalGain). Formula: ghRatio x capitalGain, where ghRatio is G/H supplied as one exact amount (the expression type has no division by a variable). S. 44.1(12) deems the permitted deferral nil in the anti-avoidance case (ITA-44.1-12)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_PD, and_assoc]

end rule_ITA_44_1_PD

namespace rule_ITA_44_1_QD

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_QD.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_QD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to s. 44.1(9) (ITA-44.1-9)" = true ∧
    x.premise "each share disposed of meets paras. (a) to (c)" = true ∧
    x.defeats "44.1(9)" = false ∧
    x.candidate "In s. 44.1, a “qualifying disposition” of an individual (other than a trust) means, subject to s. 44.1(9), a disposition of shares of the capital stock of a corporation where each share disposed of was (a) an eligible small business corporation share (ITA-44.1-ESBCS) of the individual; (b) throughout the period during which the individual owned the share, a share of an active business corporation (ITA-44.1-ABC); and (c) throughout the 185-day period that ended immediately before the disposition of the share, owned by the individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_QD, and_assoc]

end rule_ITA_44_1_QD

namespace rule_ITA_44_1_RS

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_RS.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_RS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share is acquired in the year of the qualifying disposition or the following calendar year" = true ∧
    x.premise "it is designated in the return of income for the year" = true ∧
    x.candidate "In s. 44.1, a “replacement share” of an individual in respect of a qualifying disposition (ITA-44.1-QD) of the individual in a taxation year means an eligible small business corporation share (ITA-44.1-ESBCS) of the individual that is (a) acquired by the individual in the year or in the following calendar year, and (b) designated by the individual in the individual's return of income for the year to be a replacement share in respect of the qualifying disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_RS, and_assoc]

end rule_ITA_44_1_RS

namespace rule_ITA_44_1_2

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_2.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the individual made a qualifying disposition in the year" = true ∧
    x.candidate "Where an individual has made a qualifying disposition (ITA-44.1-QD) in a taxation year, (a) the individual's capital gain for the year from the qualifying disposition is deemed to be the amount by which the individual's capital gain for the year from the qualifying disposition, determined without reference to s. 44.1 (capitalGain), exceeds the individual's permitted deferral (ITA-44.1-PD) in respect of the qualifying disposition (permittedDeferral); (b) in computing the adjusted cost base to the individual of a replacement share (ITA-44.1-RS) at any time after its acquisition, there is deducted the ACB reduction (ITA-44.1-ACBR) in respect of the replacement share; and (c) where the qualifying disposition was a disposition of a share that was taxable Canadian property (s. 248(1), a named gap) of the individual, the replacement share is deemed to be, at any time within 60 months after the disposition, taxable Canadian property of the individual. Formula (para. (a)): excess(capitalGain, permittedDeferral). The floor is in the text's own words: para. (a) deems the gain to be “the amount by which” the gain exceeds the deferral, which is nil where the deferral equals or exceeds the gain. (S. 257 does not supply this floor: para. (a) states no algebraic formula; the floor rests on the “amount by which … exceeds” words alone.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_2, and_assoc]

end rule_ITA_44_1_2

namespace rule_ITA_44_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Except for the purpose of the definition eligible pooling arrangement in s. 44.1(1) (ITA-44.1-EPA), any transaction entered into by an investment manager under an eligible pooling arrangement on behalf of an individual is deemed to be a transaction of the individual and not a transaction of the investment manager." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_3, and_assoc]

end rule_ITA_44_1_3

namespace rule_ITA_44_1_4

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_4.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share was acquired as a consequence of the death of the spouse, common-law partner or parent" = true ∧
    x.premise "para. (a) or (b) is met, with the s. 70(6) or 70(9.2) application it states" = true ∧
    x.candidate "For the purpose of s. 44.1, a share of the capital stock of a corporation acquired by an individual as a consequence of the death of a person who is the individual's spouse, common-law partner or parent (ss. 248(1), 252, named gaps) is deemed to be a share acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period it was owned by that person, if (a) where the person was the spouse or common-law partner, the share was an eligible small business share of the person and s. 70(6) applied to the individual in respect of the share, or (b) where the person was the parent, the share was an eligible small business share of the parent and s. 70(9.2) applied to the individual in respect of the share. The text's “eligible small business share” is read as the eligible small business corporation share of s. 44.1(1) (ITA-44.1-ESBCS)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_4, and_assoc]

end rule_ITA_44_1_4

namespace rule_ITA_44_1_5

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_5.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share was acquired on the settlement of rights arising out of the marriage or common-law partnership" = true ∧
    x.premise "the share was an eligible small business share of the transferor and s. 73(1) applied" = true ∧
    x.candidate "For the purpose of s. 44.1, a share of the capital stock of a corporation acquired by an individual from a person who was the individual's former spouse or common-law partner (ss. 248(1), 252, named gaps) as a consequence of the settlement of rights arising out of their marriage or common-law partnership is deemed to be a share acquired by the individual at the time it was acquired by that person and owned by the individual throughout the period it was owned by that person, if the share was an eligible small business share of the person and s. 73(1) applied to the individual in respect of the share. The text's “eligible small business share” is read as in ITA-44.1-4." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_5, and_assoc]

end rule_ITA_44_1_5

namespace rule_ITA_44_1_6

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_6.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the new shares are the sole consideration for the disposition of the exchanged shares" = true ∧
    x.premise "one of the listed rollover provisions applied in respect of the new shares" = true ∧
    x.premise "proceeds of the exchanged shares equal their total adjusted cost bases immediately before the disposition" = true ∧
    x.candidate "For the purpose of s. 44.1, where an individual receives shares of the capital stock of a particular corporation that are eligible small business corporation shares (ITA-44.1-ESBCS) of the individual (the new shares) as the sole consideration for the disposition by the individual of shares issued by the particular corporation or by another corporation that were eligible small business corporation shares of the individual (the exchanged shares), the new shares are deemed to have been owned by the individual throughout the period the exchanged shares were owned by the individual if (a) s. 51, para. 85(1)(h), s. 85.1(1), s. 86 or s. 87(4) applied to the individual in respect of the new shares, and (b) the individual's total proceeds of disposition of the exchanged shares equalled the total of the individual's adjusted cost bases of the exchanged shares immediately before the disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_6, and_assoc]

end rule_ITA_44_1_6

namespace rule_ITA_44_1_7

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_7.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the new shares are the sole consideration for the disposition of the exchanged shares" = true ∧
    x.premise "one of the listed rollover provisions applied in respect of the new shares" = true ∧
    x.premise "proceeds equal total adjusted cost bases, and the disposition of the exchanged shares was a qualifying disposition" = true ∧
    x.candidate "For the purpose of s. 44.1, where an individual receives shares of the capital stock of a particular corporation (the new shares) as the sole consideration for the disposition by the individual of shares of the particular corporation or of another corporation (the exchanged shares), the new shares are deemed to be eligible small business corporation shares (ITA-44.1-ESBCS) of the individual and shares of the capital stock of an active business corporation (ITA-44.1-ABC) that were owned by the individual throughout the period the exchanged shares were owned by the individual, if (a) s. 51, para. 85(1)(h), s. 85.1(1), s. 86 or s. 87(4) applied to the individual in respect of the new shares, (b) the total of the individual's proceeds of disposition of the exchanged shares equalled the total of the individual's adjusted cost bases of them immediately before the disposition, and (c) the disposition of the exchanged shares was a qualifying disposition (ITA-44.1-QD) of the individual." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_7, and_assoc]

end rule_ITA_44_1_7

namespace rule_ITA_44_1_8

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_8.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property was acquired in the 36-month period ending at the particular time" = true ∧
    x.premise "it was acquired for one of the reasons in paras. (a) to (c)" = true ∧
    x.candidate "For the purpose of the definitions in s. 44.1(1), a property held at any particular time by a corporation that would, if the Act were read without this subsection, be considered to carry on an active business (s. 248(1), a named gap) at that time, is deemed to be used or held by the corporation in the course of carrying on that active business if the property (or other property for which it is substituted property) was acquired by the corporation, at any time in the 36-month period ending at the particular time, because the corporation (a) issued a debt or a share of a class of its capital stock to acquire money to acquire property to be used in or held in the course of, or to make expenditures for the purpose of earning income from, an active business carried on by it; (b) disposed of property used or held in the course of carrying on an active business to acquire money for such a purpose; or (c) accumulated income derived from an active business carried on by it for such a purpose." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_8, and_assoc]

end rule_ITA_44_1_8

namespace rule_ITA_44_1_9

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_9.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the Canada-activity test in para. (a) or (b) is met, on the period stated" = true ∧
    x.candidate "A disposition of a share of an active business corporation (ITA-44.1-ABC) (the subject share) by an individual that, but for this subsection, would be a qualifying disposition (ITA-44.1-QD) of the individual is deemed not to be a qualifying disposition of the individual unless the active business of the corporation referred to in para. (a) of the definition active business corporation in s. 44.1(1) was carried on primarily in Canada (a) at all times in the period that began when the individual last acquired the subject share and ended at the time of disposition, if that period is less than 730 days, or (b) in any other case, for at least 730 days in that period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_9, and_assoc]

end rule_ITA_44_1_9

namespace rule_ITA_44_1_10

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_10.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation is within one of paras. (a) to (d) at that time" = true ∧
    x.defeats "44.1(1)" = false ∧
    x.candidate "For the purpose of s. 44.1, an eligible small business corporation (s. 248(1), a named gap) and an active business corporation (ITA-44.1-ABC) at any time do not include a corporation that is, at that time, (a) a professional corporation (s. 248(1), a named gap), (b) a specified financial institution (s. 248(1), a named gap), (c) a corporation whose principal business is the leasing, rental, development or sale, or any combination of those activities, of real or immovable property owned by it, or (d) a corporation more than 50% of the fair market value of whose property (net of debts incurred to acquire the property) is attributable to real or immovable property. Carried as a definition of the reach of the two defined terms by the pilot convention for exception provisions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_10, and_assoc]

end rule_ITA_44_1_10

namespace rule_ITA_44_1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In determining whether a share owned by an individual is an eligible small business corporation share (ITA-44.1-ESBCS) of the individual, the Act is read without reference to s. 48.1. A read-as determination rule carried as a definition by the pilot convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_11, and_assoc]

end rule_ITA_44_1_11

namespace rule_ITA_44_1_12

abbrev CaseFacts := Findings (CgDispCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_12.cgDispCond.any (evalCgDispCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paras. (a), (b) and (c) are all met" = true ∧
    x.candidate "The permitted deferral (ITA-44.1-PD) of an individual in respect of a qualifying disposition of shares issued by a corporation (the new shares) is deemed to be nil where (a) the new shares (or shares for which the new shares are substituted property) were issued to the individual or a person related (s. 251(2)-(6), a named gap) to the individual as part of a series of transactions or events in which (i) shares of the capital stock of a corporation (the old shares) were disposed of by the individual or a related person, or (ii) the paid-up capital of old shares or the adjusted cost base to the individual or a related person of the old shares was reduced; (b) the new shares (or substituted shares) were issued by the corporation that issued the old shares, by a corporation not dealing at arm's length (s. 251, a named gap) with that corporation or with the individual at or immediately after the issue, or by a corporation that acquired the old shares (or a corporation related to it) as part of the transaction or series that included that acquisition; and (c) it is reasonable to conclude that one of the main reasons for the series or a transaction in it was to permit the individual, related persons, or both to become eligible to deduct under s. 44.1(2) permitted deferrals for qualifying dispositions of new shares exceeding the total they would have been eligible to deduct for qualifying dispositions of old shares. An anti-avoidance deeming carried as a definition by the pilot convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_12, and_assoc]

end rule_ITA_44_1_12

namespace rule_ITA_44_1_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purpose of s. 44.1, an individual is deemed to dispose of shares that are identical properties in the order in which the individual acquired them. An ordering rule carried as a definition by the pilot convention." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDispositions.rule_ITA_44_1_13, and_assoc]

end rule_ITA_44_1_13

end CaLaw.Semantics.NextOtherCapitalGainsDispositions
