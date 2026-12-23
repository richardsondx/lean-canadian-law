import CaLaw.Rules.CapitalGainsDefinitions
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCapitalGainsDefinitions
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_54_ET

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_ET.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_ET x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "amounts in the description of A are computed at a particular time in respect of a flow-through share class of property" = true ∧
    x.premise "for para. (b) of the description of A, the partnership asset test is met at some time in the stated window" = true ∧
    x.candidate "In Subdivision c, exemption threshold, of a taxpayer at a particular time in respect of a flow-through share class of property, means the amount determined by the formula A - B, where A is the total of (a) the costs (computed without reference to subsection 66.3(3)) of flow-through shares included in the class before the particular time and issued to the taxpayer on or after the taxpayer's fresh-start date in respect of the class (other than shares the taxpayer was obligated before March 22, 2011 to acquire under a flow-through share agreement), and (b) the adjusted cost bases of partnership interests included in the class, computed on the stated assumptions, where the taxpayer acquired the interest on or after the fresh-start date or contributed capital on or after August 16, 2011, is later deemed by subsection 66(18) to have made or incurred an outlay or expense in respect of a flow-through share held by the partnership, and more than 50% of the fair market value of the partnership's assets is at some time attributable to property included in a flow-through share class of property; and B is the total of amounts each equal to the lesser of (a) the total of capital gains (other than gains referred to in paragraph 38.1(a)) from dispositions of property included in the class at an earlier time that is before the particular time and after the first acquisition described in the description of A, and (b) the taxpayer's exemption threshold in respect of the class immediately before that earlier time. Formula: etA - etB, the text's bare subtraction, carried as an excess node because s. 257 (encoded in ita-capital-gains-core as ITA-257) floors the result of an algebraic formula at nil. 'Flow-through share' (s. 66(15)), 'adjusted cost base', 'capital property' and 'disposition' are encoded in the closure and in ita-capital-gains-core." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_ET, and_assoc]

end rule_ITA_54_ET

namespace rule_ITA_54_FTSCP

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_FTSCP.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_FTSCP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a share of the class, or a right to acquire a share of the class, is at any time a flow-through share to any person, or the properties are partnership interests meeting the 50% asset test" = true ∧
    x.candidate "In Subdivision c, flow-through share class of property means a group of properties (a) in respect of a class of shares of the capital stock of a corporation, each of which is (i) a share of the class, if any share of the class or any right described in subparagraph (ii) is, at any time, a flow-through share to any person, (ii) a right to acquire a share of the class, if any share of that class or any such right is, at any time, a flow-through share to any person, or (iii) an identical property of a property described in subparagraph (i) or (ii); or (b) each of which is an interest in a partnership, if at any time more than 50% of the fair market value of the partnership's assets is attributable to property included in a flow-through share class of property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_FTSCP, and_assoc]

end rule_ITA_54_FTSCP

namespace rule_ITA_54_FSD

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_FSD.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_FSD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the date is determined at a particular time in respect of a flow-through share class of property" = true ∧
    x.candidate "In Subdivision c, fresh-start date, of a taxpayer at a particular time in respect of a flow-through share class of property, means (a) for a partnership interest included in the class, the later of August 16, 2011 and the last day, if any, before the particular time on which the taxpayer held an interest in the partnership; and (b) for any other property included in the class, the later of March 22, 2011 and the last day, if any, before the particular time on which the taxpayer disposed of all property included in the class." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_FSD, and_assoc]

end rule_ITA_54_FSD

namespace rule_ITA_54_SP

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_SP.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_SP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property is capital property of the taxpayer and is a share, a capital interest in a trust, an interest in a partnership, or an option to acquire specified property" = true ∧
    x.candidate "In Subdivision c, specified property of a taxpayer is capital property of the taxpayer that is (a) a share, (b) a capital interest in a trust, (c) an interest in a partnership, or (d) an option to acquire specified property of the taxpayer. 'Capital property' is encoded in ita-capital-gains-core (ITA-54-CP)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_SP, and_assoc]

end rule_ITA_54_SP

namespace rule_ITA_54_2

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_2.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person disposed of property consisting of all or substantially all of the assets used in an active business carried on by the person" = true ∧
    x.premise "the disposition was to a corporation for consideration that included shares of the corporation" = true ∧
    x.candidate "Where a person has disposed of property that consisted of all or substantially all of the assets used in an active business carried on by the person to a corporation for consideration that included shares of the corporation, the shares are deemed to be capital property of the person. 'Capital property' is encoded in ita-capital-gains-core (ITA-54-CP); 'disposition' and 'property' are encoded there from s. 248(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_54_2, and_assoc]

end rule_ITA_54_2

namespace rule_ITA_55_1_DIST

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_DIST.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_DIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "there is a direct or indirect transfer of property of the distributing corporation to one or more transferee corporations" = true ∧
    x.premise "each transferee corporation receives, for each type of property, property of that type with fair market value equal to or approximating A x B/C" = true ∧
    x.candidate "In s. 55, distribution means a direct or indirect transfer of property of a corporation (the distributing corporation) to one or more corporations (each a transferee corporation) where, in respect of each type of property owned by the distributing corporation immediately before the transfer, each transferee corporation receives property of that type the fair market value of which is equal to or approximates the amount determined by the formula A x B/C, where A is the fair market value, immediately before the transfer, of all property of that type then owned by the distributing corporation, B is the fair market value, immediately before the transfer, of all the shares of the capital stock of the distributing corporation then owned by the transferee corporation, and C is the fair market value, immediately before the transfer, of all the issued shares of the capital stock of the distributing corporation. Formula: distA x distRatio, where distRatio is the proportion B/C supplied as one exact amount, since the Expr type has no division by a variable (the convention of ita-capital-gains-core for the s. 40(2)(b) ratio). Subsection 55(3.02) reads this definition differently for a transfer by a specified corporation to an acquiror (ITA-55-3.02)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_DIST, and_assoc]

end rule_ITA_55_1_DIST

namespace rule_ITA_55_1_PA

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PA.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the acquisition of property is on, or as part of, a distribution, a permitted exchange or a permitted redemption" = true ∧
    x.candidate "In s. 55, permitted acquisition, in relation to a distribution by a distributing corporation, means an acquisition of property by a person or partnership on, or as part of, (a) a distribution, or (b) a permitted exchange or a permitted redemption in relation to a distribution by another distributing corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PA, and_assoc]

end rule_ITA_55_1_PA

namespace rule_ITA_55_1_PE

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PE.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the exchange is an exchange described in para. (a) (a s. 51(1) or 86(1) exchange not resulting in an acquisition of control) or a participant exchange described in para. (b) in contemplation of the distribution" = true ∧
    x.candidate "In s. 55, permitted exchange, in relation to a distribution by a distributing corporation, means (a) an exchange of shares for shares of the capital stock of the distributing corporation to which subsection 51(1) or 86(1) applies or would, if the shares were capital property to the holder, apply, other than an exchange that resulted in an acquisition of control of the distributing corporation by any person or group of persons; and (b) an exchange of shares of the capital stock of the distributing corporation by one or more shareholders (each a participant) for shares of the capital stock of another corporation (the acquiror) in contemplation of the distribution where (i) no share of the capital stock of the acquiror outstanding immediately after the exchange (other than directors' qualifying shares) is owned at that time by any person or partnership other than a participant, and either (ii) the acquiror owns, immediately before the distribution, all the shares of the capital stock of the distributing corporation that were owned immediately before the exchange by a participant, or (iii) the fair market value, immediately before the distribution, of each participant's shares of the capital stock of the acquiror is equal to or approximates the amount determined by the formula (A x B/C) + D, with A, B, C and D as described in subparagraph (iii). Formula: (peA x peRatio) + peD for the subparagraph (iii) amount, peRatio being the proportion B/C supplied as one exact amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PE, and_assoc]

end rule_ITA_55_1_PE

namespace rule_ITA_55_1_PR

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PR.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the redemption or purchase for cancellation is one described in para. (a), (b) or (c), made as part of the reorganization in which the distribution was made or in contemplation of the distribution" = true ∧
    x.candidate "In s. 55, permitted redemption, in relation to a distribution by a distributing corporation, means (a) a redemption or purchase for cancellation by the distributing corporation, as part of the reorganization in which the distribution was made, of all the shares of its capital stock that were owned, immediately before the distribution, by a transferee corporation in relation to the distributing corporation; (b) a redemption or purchase for cancellation by a transferee corporation in relation to the distributing corporation, or by a corporation that, immediately after the redemption or purchase, was a subsidiary wholly-owned corporation of the transferee corporation, as part of that reorganization, of all of the shares of the capital stock of the transferee corporation or the subsidiary wholly-owned corporation that were acquired by the distributing corporation in consideration for the transfer of property received by the transferee corporation on the distribution; and (c) a redemption or purchase for cancellation by the distributing corporation, in contemplation of the distribution, of all the shares of its capital stock each of which is (i) a share of a specified class whose cost, at issuance, to its original owner was equal to the fair market value at that time of the consideration for which it was issued, or (ii) a share issued, in contemplation of the distribution, by the distributing corporation in exchange for a share described in subparagraph (i). 'Subsidiary wholly-owned corporation' is encoded in the closure (ITA-248-SWOC)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_PR, and_assoc]

end rule_ITA_55_1_PR

namespace rule_ITA_55_1_QP

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_QP.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_QP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person or partnership deals at arm's length with the distributing corporation at all times during the series that includes the distribution" = true ∧
    x.premise "the conditions in paras. (a) to (f) of the definition are met" = true ∧
    x.candidate "In s. 55, qualified person, in relation to a distribution, means a person or partnership with whom the distributing corporation deals at arm's length at all times during the course of the series of transactions or events that includes the distribution if (a) at any time before the distribution, either (i) all of the shares of each class of the capital stock of the distributing corporation that includes shares that cause that person or partnership to be a specified shareholder of the distributing corporation (the exchanged shares) are, in the circumstances described in para. (a) of the definition permitted exchange, exchanged for consideration consisting solely of shares of a specified class of the capital stock of the distributing corporation (the new shares), or (ii) the terms or conditions of all of the exchanged shares are amended and the amended shares are shares of a specified class; (b) immediately before the exchange or amendment, the exchanged shares are listed on a designated stock exchange; (c) immediately after the exchange or amendment, the new shares or amended shares are listed on a designated stock exchange; (d) the exchanged shares would be shares of a specified class if they were not convertible into, or exchangeable for, other shares; (e) the new or amended shares and the exchanged shares are non-voting for the election of the board of directors except on a failure or default under their terms or conditions; and (f) no holder of the new or amended shares is entitled to receive on their redemption, cancellation or acquisition by the distributing corporation or a non-arm's length person an amount (other than a premium for early redemption) greater than the total of the fair market value of the consideration for which the exchanged shares were issued and any unpaid dividends on the new or amended shares. 'Arm's length' (s. 251(1)), 'specified shareholder' and 'designated stock exchange' (s. 248(1)) are encoded in the closure. For the purposes of this definition, s. 55(3.4) reads the 10% test in the definition specified shareholder as excluding shares of a specified class (ITA-55-3.4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_QP, and_assoc]

end rule_ITA_55_1_QP

namespace rule_ITA_55_1_SIDT

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SIDT.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SIDT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a safe-income determination time is being determined for a transaction, event or series" = true ∧
    x.candidate "In s. 55, safe-income determination time, for a transaction or event or a series of transactions or events, means the earlier of (a) the time immediately after the earliest disposition or increase in interest described in any of subparagraphs 55(3)(a)(i) to (v) that resulted from the transaction, event or series, and (b) the time immediately before the earliest time that a dividend is paid as part of the transaction, event or series." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SIDT, and_assoc]

end rule_ITA_55_1_SIDT

namespace rule_ITA_55_1_SPECCLASS

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SPECCLASS.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SPECCLASS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in paras. (a) to (d) of the definition are met for the class" = true ∧
    x.candidate "In s. 55, specified class means a class of shares of the capital stock of a distributing corporation where (a) the paid-up capital in respect of the class immediately before the beginning of the series of transactions or events that includes a distribution by the distributing corporation was not less than the fair market value of the consideration for which the shares of that class then outstanding were issued; (b) under neither the terms and conditions of the shares nor any agreement in respect of the shares are the shares convertible into or exchangeable for shares other than shares of a specified class or shares of the capital stock of a transferee corporation in relation to the distributing corporation; (c) no holder of the shares is entitled to receive on the redemption, cancellation or acquisition of the shares by the corporation or by a non-arm's length person an amount (other than a premium for early redemption) greater than the total of the fair market value of the consideration for which the shares were issued and any unpaid dividends on the shares; and (d) the shares are non-voting in respect of the election of the board of directors except on a failure or default under their terms or conditions. 'Paid-up capital' (s. 89(1)) is encoded in the closure (ITA-89-PUC)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SPECCLASS, and_assoc]

end rule_ITA_55_1_SPECCLASS

namespace rule_ITA_55_1_SPECCORP

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SPECCORP.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SPECCORP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in paras. (a) to (d) of the definition are met" = true ∧
    x.candidate "In s. 55, specified corporation, in relation to a distribution, means a distributing corporation (a) that is a public corporation or a specified wholly-owned corporation of a public corporation; (b) shares of the capital stock of which are exchanged for shares of the capital stock of another corporation (an acquiror) in an exchange to which the definition permitted exchange in this subsection would apply if that definition were read without reference to its para. (a) and subpara. (b)(ii); (c) that does not make a distribution, to a corporation that is not an acquiror, after 1998 and before the day that is three years after the day on which its shares are exchanged in a transaction described in para. (b); and (d) no acquiror in relation to which makes a distribution after 1998 and before that same day; and, for the purposes of paras. (c) and (d), (e) a corporation formed by an amalgamation of two or more other corporations is deemed to be the same corporation as, and a continuation of, each of the other corporations, and (f) where there has been a winding-up of a corporation to which subsection 88(1) applies, the parent is deemed to be the same corporation as, and a continuation of, the subsidiary. 'Public corporation' (s. 89(1)) is encoded in the closure (ITA-89-PUBCORP); 'specified wholly-owned corporation' is defined in this subsection (ITA-55-1-SWOC)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SPECCORP, and_assoc]

end rule_ITA_55_1_SPECCORP

namespace rule_ITA_55_1_SWOC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SWOC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SWOC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "all of the outstanding shares of the corporation (other than directors' qualifying shares and shares of a specified class) are held by the public corporation, a specified wholly-owned corporation of it, or a combination of them" = true ∧
    x.candidate "In s. 55, specified wholly-owned corporation of a public corporation means a corporation all of the outstanding shares of the capital stock of which (other than directors' qualifying shares and shares of a specified class) are held by (a) the public corporation, (b) a specified wholly-owned corporation of the public corporation, or (c) any combination of corporations described in para. (a) or (b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_1_SWOC, and_assoc]

end rule_ITA_55_1_SWOC

namespace rule_ITA_55_2

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subsection 55(2) applies to the taxable dividend under subsection 55(2.1)" = true ∧
    x.candidate "If s. 55(2) applies to a taxable dividend received by a dividend recipient (its application is determined by s. 55(2.1), ITA-55-2.1), notwithstanding any other provision of the Act, the amount of the dividend (other than the portion of it, if any, subject to tax under Part IV that is not refunded as a consequence of the payment of a dividend by a corporation where the payment is part of the series referred to in subsection (2.1)) is deemed (a) not to be a dividend received by the dividend recipient; (b) if the dividend is received on a redemption, acquisition or cancellation of a share, by the corporation that issued the share, to which subsection 84(2) or (3) applies, to be proceeds of disposition of the share that is redeemed, acquired or cancelled except to the extent that the dividend is otherwise included in computing those proceeds; and (c) if para. (b) does not apply to the dividend, to be a gain of the dividend recipient, for the year in which the dividend was received, from the disposition of a capital property. 'Taxable dividend' (s. 89(1)) and 'proceeds of disposition' (s. 54, ita-capital-gains-core) are encoded in the closure and the core block. Subsection 55(3) excepts dividends described in ITA-55-3A and ITA-55-3B; s. 55(5)(f) splits a dividend into separate taxable dividends (ITA-55-5F)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2, and_assoc]

end rule_ITA_55_2

namespace rule_ITA_55_2_1

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_1.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the dividend recipient is a corporation resident in Canada that received a taxable dividend as part of a transaction, event or series" = true ∧
    x.premise "the dividend recipient is entitled to a deduction for the dividend under subsection 112(1) or (2) or 138(6)" = true ∧
    x.premise "a purpose or result test in para. (b) is met" = true ∧
    x.premise "the amount of the dividend exceeds the safe-income amount described in para. (c)" = true ∧
    x.defeats "55(2)" = false ∧
    x.candidate "Subsection 55(2) applies to a taxable dividend received by a corporation resident in Canada (the dividend recipient) as part of a transaction or event or a series of transactions or events if (a) the dividend recipient is entitled to a deduction in respect of the dividend under subsection 112(1) or (2) or 138(6); (b) either (i) one of the purposes of the payment or receipt of the dividend (or, for a dividend under subsection 84(3), one of its results) is to effect a significant reduction in the portion of the capital gain that, but for the dividend, would have been realized on a disposition at fair market value of any share of capital stock immediately before the dividend, or (ii) the dividend (other than a dividend received on an s. 84(2) or (3) redemption, acquisition or cancellation of a share by its issuer) is received on a share held as capital property by the dividend recipient and one of the purposes of the payment or receipt of the dividend is to effect a significant reduction in the fair market value of any share, or a significant increase in the cost of property, such that the total of the cost amounts of all properties of the dividend recipient immediately after the dividend is significantly greater than that total immediately before the dividend; and (c) the amount of the dividend exceeds the amount of the income earned or realized by any corporation, after 1971 and before the safe-income determination time for the transaction, event or series, that could reasonably be considered to contribute to the capital gain that could be realized on a disposition at fair market value, immediately before the dividend, of the share on which the dividend is received. Whether a dividend causes a significant reduction in fair market value is determined under s. 55(2.5) (ITA-55-2.5). The safe-income amount in para. (c) is computed under the s. 55(5) rules (ITA-55-5A to ITA-55-5F)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_1, and_assoc]

end rule_ITA_55_2_1

namespace rule_ITA_55_2_2

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_2.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subsections 55(2), (2.1), (2.3) or (2.4) are being applied to a stock dividend" = true ∧
    x.candidate "For the purpose of applying subsections 55(2), (2.1), (2.3) and (2.4), the amount of a stock dividend and the dividend recipient's entitlement to a deduction under subsection 112(1) or (2) or 138(6) in respect of that amount are determined as if para. (b) of the definition amount in subsection 248(1) read as follows: in the case of a stock dividend paid by a corporation, the greater of (i) the amount by which the paid-up capital of the corporation that paid the dividend is increased by reason of the payment of the dividend, and (ii) the fair market value of the share or shares issued as a stock dividend at the time of payment. Formula: greater(pucIncrease, stockDivShareFmv) for the amount of a stock dividend under this reading. 'Amount' and 'stock dividend' (s. 248(1)) and 'paid-up capital' (s. 89(1)) are encoded in the closure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_2, and_assoc]

end rule_ITA_55_2_2

namespace rule_ITA_55_2_3

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_3.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subsection 55(2.3) applies in respect of the stock dividend under subsection 55(2.4)" = true ∧
    x.defeats "55(2.4)" = false ∧
    x.candidate "If s. 55(2.3) applies in respect of a stock dividend (its application is determined by s. 55(2.4), ITA-55-2.4), (a) the amount of the stock dividend is deemed for the purpose of subsection 55(2) to be a separate taxable dividend to the extent of the portion of the amount that does not exceed the amount of the income earned or realized by any corporation, after 1971 and before the safe-income determination time for the transaction, event or series, that could reasonably be considered to contribute to the capital gain that could be realized on a disposition at fair market value, immediately before the dividend, of the share on which the dividend is received; and (b) the amount of that separate taxable dividend is deemed to reduce that safe-income amount. The separate-dividend amount is the lesser of the stock dividend amount and the safe-income amount; the typed lesser formula is carried by ITA-55-5F for the parallel s. 55(5)(f) split, and the computation here is prose debt: the Expr lesser node is not duplicated for this deeming because its two inputs are the same quantities named in ITA-55-5F with a different first input (the stock dividend amount rather than the taxable part)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_3, and_assoc]

end rule_ITA_55_2_3

namespace rule_ITA_55_2_4

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_4.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a dividend recipient holds a share on which it receives the stock dividend" = true ∧
    x.premise "the fair market value of the shares issued as the stock dividend exceeds the paid-up capital increase from the dividend" = true ∧
    x.premise "subsection 55(2) would apply to the dividend if subsection 55(2.1) were read without its para. (c)" = true ∧
    x.defeats "55(2.3)" = false ∧
    x.candidate "Subsection 55(2.3) applies in respect of a stock dividend if (a) a dividend recipient holds a share upon which it receives the stock dividend; (b) the fair market value of the share or shares issued as a stock dividend exceeds the amount by which the paid-up capital of the corporation that paid the stock dividend is increased because of the dividend; and (c) subsection 55(2) would apply to the dividend if subsection 55(2.1) were read without reference to its para. (c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_4, and_assoc]

end rule_ITA_55_2_4

namespace rule_ITA_55_2_5

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_5.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "clause 55(2.1)(b)(ii)(A) is being applied to a dividend" = true ∧
    x.defeats "55(2.1)" = false ∧
    x.candidate "For the purpose of applying clause 55(2.1)(b)(ii)(A), whether a dividend causes a significant reduction in the fair market value of any share is determined as if the fair market value of the share, immediately before the dividend, was increased by an amount equal to the amount, if any, by which the fair market value of the dividend received on the share exceeds the fair market value of the share." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_2_5, and_assoc]

end rule_ITA_55_2_5

namespace rule_ITA_55_3A

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3A.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the dividend is received on an s. 84(2) or (3) redemption, acquisition or cancellation of a share by its issuer" = true ∧
    x.premise "none of the events in subparagraphs (i) to (v) occurred at any particular time as part of the transaction, event or series" = true ∧
    x.defeats "55(2)" = false ∧
    x.candidate "Subsection 55(2) does not apply to a dividend received by a corporation (the dividend recipient) where the dividend is received on a redemption, acquisition or cancellation of a share, by the corporation that issued the share, to which subsection 84(2) or (3) applies, if, as part of the transaction or event or series of transactions or events as part of which the dividend is received, there was not at any particular time (i) a disposition of property (other than money disposed of on the payment of a dividend or on a reduction of the paid-up capital of a share, and other than property disposed of for proceeds not less than its fair market value) to a person or partnership that was an unrelated person immediately before the particular time; (ii) a significant increase (other than as a consequence of a disposition of shares for proceeds not less than their fair market value) in the total direct interest in any corporation of one or more persons or partnerships that were unrelated persons immediately before the particular time; (iii) a disposition, to a person or partnership who was an unrelated person immediately before the particular time, of shares of the capital stock of the dividend payer, or of property (other than shares of the capital stock of the dividend recipient) more than 10% of the fair market value of which was, at any time during the series, derived from any combination of shares of the capital stock and debt of the dividend payer; (iv) after the time the dividend was received, a disposition, to a person or partnership that was an unrelated person immediately before the particular time, of shares of the capital stock of the dividend recipient, or of property more than 10% of the fair market value of which was, at any time during the series, derived from any combination of shares of the capital stock and debt of the dividend recipient; and (v) a significant increase in the total of all direct interests in the dividend payer of one or more persons or partnerships who were unrelated persons immediately before the particular time. 'Unrelated person' is defined for this paragraph by s. 55(3.01)(a) (ITA-55-3.01A), and s. 55(3.01) supplies the other interpretation rules for this paragraph (ITA-55-3.01B to ITA-55-3.01H). 'Proceeds of disposition' is encoded in ita-capital-gains-core (s. 54), as read by s. 55(3.01)(d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3A, and_assoc]

end rule_ITA_55_3A

namespace rule_ITA_55_3B

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3B.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the dividend was received in the course of a reorganization in which a distributing corporation made a distribution and was wound up, or the transferee corporations' shares in it were redeemed or cancelled otherwise than on a listed exchange" = true ∧
    x.premise "the dividend was received on a permitted redemption in relation to the distribution or on the winding-up of the distributing corporation" = true ∧
    x.defeats "55(2)" = false ∧
    x.candidate "Subsection 55(2) does not apply to a dividend received by a corporation (the dividend recipient) if the dividend was received (i) in the course of a reorganization in which a distributing corporation made a distribution to one or more transferee corporations, and the distributing corporation was wound up or all of the shares of its capital stock owned by each transferee corporation immediately before the distribution were redeemed or cancelled otherwise than on an exchange to which subsection 51(1), 85(1) or 86(1) applies; and (ii) on a permitted redemption in relation to the distribution or on the winding-up of the distributing corporation. Subsection 55(3.1) removes this exception in the cases it describes (ITA-55-3.1A to ITA-55-3.1D), notwithstanding s. 55(3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3B, and_assoc]

end rule_ITA_55_3B

namespace rule_ITA_55_3_01A

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01A.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. 55(3)(a) is being applied" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), an unrelated person means a person (other than the dividend recipient) to whom the dividend recipient is not related, or a partnership any member of which (other than the dividend recipient) is not related to the dividend recipient. 'Related persons' is encoded in the closure (ITA-251-2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01A, and_assoc]

end rule_ITA_55_3_01A

namespace rule_ITA_55_3_01B

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01B.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. 55(3)(a) is being applied and a corporation was formed by an amalgamation of two or more other corporations" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), a corporation that is formed by an amalgamation of two or more other corporations is deemed to be the same corporation as, and a continuation of, each of the other corporations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01B, and_assoc]

end rule_ITA_55_3_01B

namespace rule_ITA_55_3_01C

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01C.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. 55(3)(a) is being applied and there has been a winding-up of a corporation to which subsection 88(1) applies" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), where there has been a winding-up of a corporation to which subsection 88(1) applies, the parent is deemed to be the same corporation as, and a continuation of, the subsidiary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01C, and_assoc]

end rule_ITA_55_3_01C

namespace rule_ITA_55_3_01D

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01D.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. 55(3)(a) is being applied and proceeds of disposition are being determined" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), proceeds of disposition are to be determined without reference to (i) subpara. (j)(i) of the definition proceeds of disposition in s. 54, and (ii) s. 93." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01D, and_assoc]

end rule_ITA_55_3_01D

namespace rule_ITA_55_3_01E

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01E.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a non-resident person disposed of a property in a taxation year and the gain or loss is not included in computing the person's taxable income earned in Canada for the year" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), notwithstanding any other provision of the Act, where a non-resident person disposes of a property in a taxation year and the gain or loss from the disposition is not included in computing the person's taxable income earned in Canada for the year, the person is deemed to have disposed of the property for proceeds of disposition that are less than its fair market value unless, under the income tax laws of the country in which the person is resident, the gain or loss is computed as if the property were disposed of for proceeds of disposition that are not less than its fair market value and the gain or loss so computed is recognized for the purposes of those laws. 'Non-resident' is encoded in the closure (ITA-248-NR)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01E, and_assoc]

end rule_ITA_55_3_01E

namespace rule_ITA_55_3_01F

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01F.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the significant increase resulted from an issuance of shares solely for money and the shares were redeemed, acquired or cancelled before the dividend was received" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), a significant increase in the total direct interest in a corporation that would, but for this paragraph, be described in subpara. 55(3)(a)(ii) is deemed not to be described in that subparagraph if the increase was the result of the issuance of shares of the capital stock of the corporation solely for money and the shares were redeemed, acquired or cancelled by the corporation before the dividend was received." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01F, and_assoc]

end rule_ITA_55_3_01F

namespace rule_ITA_55_3_01G

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01G.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01G x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in subparagraphs (i) to (v) of para. 55(3.01)(g) are all met" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), a disposition of property that would, but for this paragraph, be described in subpara. 55(3)(a)(i), or a significant increase in the total direct interest in a corporation that would, but for this paragraph, be described in subpara. 55(3)(a)(ii), is deemed not to be described in those subparagraphs if (i) the dividend payer was related to the dividend recipient immediately before the dividend was received, (ii) the dividend payer did not, as part of the series that includes the receipt of the dividend, cease to be related to the dividend recipient, (iii) the disposition or increase occurred before the dividend was received, (iv) the disposition or increase was the result of the disposition of shares to, or the acquisition of shares of, a particular corporation, and (v) at the time the dividend was received, all the shares of the capital stock of the dividend recipient and the dividend payer were owned by the particular corporation, a corporation that controlled the particular corporation, a corporation controlled by the particular corporation, or any combination of those corporations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01G, and_assoc]

end rule_ITA_55_3_01G

namespace rule_ITA_55_3_01H

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01H.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01H x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "there is a winding-up of a subsidiary wholly-owned corporation to which subsection 88(1) applies, or an amalgamation to which subsection 87(11) applies of a corporation with one or more subsidiary wholly-owned corporations" = true ∧
    x.defeats "55(3)(a)" = false ∧
    x.candidate "For the purposes of para. 55(3)(a), a winding-up of a subsidiary wholly-owned corporation to which subsection 88(1) applies, or an amalgamation to which subsection 87(11) applies of a corporation with one or more subsidiary wholly-owned corporations, is deemed not to result in a significant increase in the total direct interest, or in the total of all direct interests, in the subsidiary or subsidiaries. 'Subsidiary wholly-owned corporation' is encoded in the closure (ITA-248-SWOC)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_01H, and_assoc]

end rule_ITA_55_3_01H

namespace rule_ITA_55_3_02

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_02.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_02 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the transfer in the definition distribution is by a specified corporation to an acquiror described in the definition specified corporation" = true ∧
    x.defeats "55(1)" = false ∧
    x.candidate "For the purposes of the definition distribution in subsection 55(1), where the transfer referred to in that definition is by a specified corporation to an acquiror described in the definition specified corporation in subsection 55(1), the references in the definition distribution to (a) 'each type of property' are read as 'property'; and (b) 'property of that type' are read as 'property'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_02, and_assoc]

end rule_ITA_55_3_02

namespace rule_ITA_55_3_1A

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1A.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "in contemplation of and before the distribution, property became property of the distributing corporation, a corporation controlled by it or a predecessor corporation, otherwise than as a result of one of the events in subparagraphs (i) to (iv)" = true ∧
    x.candidate "Notwithstanding subsection 55(3), a dividend to which subsection 55(2) would, but for para. 55(3)(b), apply is not excluded from the application of subsection 55(2) where, in contemplation of and before a distribution (other than a distribution by a specified corporation) made in the course of the reorganization in which the dividend was received, property became property of the distributing corporation, a corporation controlled by it or a predecessor corporation of any such corporation otherwise than as a result of (i) an amalgamation of corporations each of which was related to the distributing corporation; (ii) an amalgamation of a predecessor corporation of the distributing corporation and one or more corporations controlled by that predecessor corporation; (iii) a reorganization in which a dividend was received to which subsection 55(2) would, but for para. 55(3)(b), apply; or (iv) a disposition of property by the distributing corporation, a corporation controlled by it or a predecessor corporation of any such corporation to a corporation controlled by the distributing corporation or a predecessor corporation of the distributing corporation, by a corporation controlled by the distributing corporation or by a predecessor corporation of the distributing corporation to the distributing corporation or predecessor corporation, or by the distributing corporation, a corporation controlled by it or a predecessor corporation of any such corporation for consideration consisting only of money or indebtedness that is not convertible into other property, or any combination thereof." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1A, and_assoc]

end rule_ITA_55_3_1A

namespace rule_ITA_55_3_1B

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1B.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "one of the vendor disposition, control acquisition, or share acquisition events in subparagraphs (i) to (iii) occurred as part of the series" = true ∧
    x.candidate "Notwithstanding subsection 55(3), a dividend to which subsection 55(2) would, but for para. 55(3)(b), apply is not excluded from the application of subsection 55(2) where the dividend was received as part of a series of transactions or events in which (i) a person or partnership (the vendor) disposed of property that is a share of the capital stock of a distributing corporation that made a distribution as part of the series or of a transferee corporation in relation to the distributing corporation, or property 10% or more of the fair market value of which was, at any time during the series, derived from one or more such shares, the vendor (other than a qualified person in relation to the distribution) was, at any time during the series, a specified shareholder of the distributing corporation or of the transferee corporation, and the property or substituted property was acquired (otherwise than on a permitted acquisition, permitted exchange or permitted redemption in relation to the distribution) by a person (other than the vendor) who was not related to the vendor or, as part of the series, ceased to be related to the vendor, or by a partnership; (ii) control of a distributing corporation that made a distribution as part of the series or of a transferee corporation in relation to the distributing corporation was acquired (otherwise than as a result of a permitted acquisition, permitted exchange or permitted redemption in relation to the distribution) by any person or group of persons; or (iii) in contemplation of a distribution by a distributing corporation, a share of the capital stock of the distributing corporation was acquired (otherwise than on a permitted acquisition or permitted exchange in relation to the distribution or on an amalgamation of two or more predecessor corporations of the distributing corporation) by a transferee corporation in relation to the distributing corporation or a person or partnership with whom the transferee corporation did not deal at arm's length from a person to whom the acquiror was not related or from a partnership, by a person or any member of a group of persons who acquired control of the distributing corporation as part of the series, by a particular partnership an interest in which is held, directly or indirectly through one or more partnerships, by such a person, or by a person or partnership with whom such a person or particular partnership did not deal at arm's length. Paragraph 55(3.2) supplies the interpretation rules for this paragraph (ITA-55-3.2A to ITA-55-3.2H), and s. 55(3.3) and (3.4) adjust the specified shareholder tests (ITA-55-3.3, ITA-55-3.4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1B, and_assoc]

end rule_ITA_55_3_1B

namespace rule_ITA_55_3_1C

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1C.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the dividend was received by a transferee corporation from a distributing corporation not related to it immediately after the reorganization" = true ∧
    x.premise "the described total of fair market values of property acquired by unrelated persons exceeds 10% of the fair market value of all property received by the transferee corporation on the distribution" = true ∧
    x.candidate "Notwithstanding subsection 55(3), a dividend to which subsection 55(2) would, but for para. 55(3)(b), apply is not excluded from the application of subsection 55(2) where the dividend was received by a transferee corporation from a distributing corporation that, immediately after the reorganization in the course of which a distribution was made and the dividend was received, was not related to the transferee corporation, and the total of all amounts each of which is the fair market value, at the time of acquisition, of a property that was acquired, as part of the series that includes the receipt of the dividend, by a person (other than the transferee corporation) who was not related to the transferee corporation or, as part of the series, ceased to be related to the transferee corporation, or by a partnership, otherwise than as a result of a disposition in the ordinary course of business or before the distribution for consideration consisting solely of money or indebtedness that is not convertible into other property or a combination of the two, on a permitted acquisition in relation to a distribution, or as a result of an amalgamation of two or more corporations that were related to each other immediately before the amalgamation, and that is a property (other than money, indebtedness that is not convertible into other property, a share of the capital stock of the transferee corporation and property more than 10% of the fair market value of which is attributable to one or more such shares) that was received by the transferee corporation on the distribution, more than 10% of the fair market value of which was, at any time after the distribution and before the end of the series, attributable to such distributed property, or to which the fair market value of such distributed property was wholly or partly attributable at any time during the series, is greater than 10% of the fair market value, at the time of the distribution, of all the property (other than money and indebtedness that is not convertible into other property) received by the transferee corporation on the distribution. Subsection 55(3.5) supplies the amalgamation continuation rule for this paragraph (ITA-55-3.5). The 10% comparisons are prose debt: the Expr type has no aggregate-total comparison over a series of properties." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1C, and_assoc]

end rule_ITA_55_3_1C

namespace rule_ITA_55_3_1D

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1D.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the dividend was received by a distributing corporation not related, immediately after the reorganization, to the transferee corporation that paid the dividend" = true ∧
    x.premise "the described total of fair market values of property acquired by unrelated persons exceeds 10% of the fair market value of all property owned by the distributing corporation immediately before the distribution and not disposed of on it" = true ∧
    x.candidate "Notwithstanding subsection 55(3), a dividend to which subsection 55(2) would, but for para. 55(3)(b), apply is not excluded from the application of subsection 55(2) where the dividend was received by a distributing corporation that, immediately after the reorganization in the course of which a distribution was made and the dividend was received, was not related to the transferee corporation that paid the dividend, and the total of all amounts each of which is the fair market value, at the time of acquisition, of a property that was acquired, as part of the series that includes the receipt of the dividend, by a person (other than the distributing corporation) who was not related to the distributing corporation or, as part of the series, ceased to be related to the distributing corporation, or by a partnership, otherwise than as a result of a disposition in the ordinary course of business or before the distribution for consideration consisting solely of money or indebtedness that is not convertible into other property or a combination of the two, on a permitted acquisition in relation to a distribution, or as a result of an amalgamation of two or more corporations that were related to each other immediately before the amalgamation, and that is a property (other than money, indebtedness that is not convertible into other property, a share of the capital stock of the distributing corporation and property more than 10% of the fair market value of which is attributable to one or more such shares) that was owned by the distributing corporation immediately before the distribution and not disposed of by it on the distribution, more than 10% of the fair market value of which was, at any time after the distribution and before the end of the series, attributable to such retained property, or to which the fair market value of such retained property was wholly or partly attributable at any time during the series, is greater than 10% of the fair market value, at the time of the distribution, of all the property (other than money and indebtedness that is not convertible into other property) owned immediately before that time by the distributing corporation and not disposed of by it on the distribution. Subsection 55(3.5) supplies the amalgamation continuation rule for this paragraph (ITA-55-3.5). The 10% comparisons are prose debt, as in ITA-55-3.1C." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_1D, and_assoc]

end rule_ITA_55_3_1D

namespace rule_ITA_55_3_2A

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2A.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. 55(3.1)(b) is being applied and a specified shareholder determination is being made for the vendor" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), in determining whether the vendor referred to in subpara. 55(3.1)(b)(i) is at any time a specified shareholder of a transferee corporation or of a distributing corporation, the references in the definition specified shareholder in subsection 248(1) to 'taxpayer' are read as 'person or partnership'. 'Specified shareholder' is encoded in the closure (ITA-248-SS)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2A, and_assoc]

end rule_ITA_55_3_2A

namespace rule_ITA_55_3_2B

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2B.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "para. 55(3.1)(b) is being applied and a corporation was formed by an amalgamation of two or more corporations" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), a corporation that is formed by the amalgamation of two or more corporations (each a predecessor corporation) is deemed to be the same corporation as, and a continuation of, each of the predecessor corporations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2B, and_assoc]

end rule_ITA_55_3_2B

namespace rule_ITA_55_3_2C

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2C.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a particular person acquired a share of the capital stock of a distributing corporation in contemplation of a distribution and neither exception in subparagraph (i) or (ii) applies" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), subject to para. 55(3.2)(d), each particular person who acquired a share of the capital stock of a distributing corporation in contemplation of a distribution by the distributing corporation is deemed, in respect of that acquisition, not to be related to the person from whom the particular person acquired the share unless (i) the particular person acquired all the shares of the capital stock of the distributing corporation that were owned, at any time during the course of the series that included the distribution and before the acquisition, by the other person, or (ii) immediately after the reorganization in the course of which the distribution was made, the particular person was related to the distributing corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2C, and_assoc]

end rule_ITA_55_3_2C

namespace rule_ITA_55_3_2D

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2D.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a share is acquired by an individual from a personal trust in satisfaction of all or a part of the individual's capital interest in the trust" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), where a share is acquired by an individual from a personal trust in satisfaction of all or a part of the individual's capital interest in the trust, the individual is deemed, in respect of that acquisition, to be related to the trust. 'Personal trust' is encoded in the closure (ITA-248-PT)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2D, and_assoc]

end rule_ITA_55_3_2D

namespace rule_ITA_55_3_2E

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2E.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a share of the capital stock of a corporation is redeemed or cancelled otherwise than on the described amalgamation" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), subject to para. 55(3.2)(f), where at any time a share of the capital stock of a corporation is redeemed or cancelled (otherwise than on an amalgamation where the only consideration received or receivable for the share by the shareholder on the amalgamation is a share of the capital stock of the corporation formed by the amalgamation), the corporation is deemed to have acquired the share at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2E, and_assoc]

end rule_ITA_55_3_2E

namespace rule_ITA_55_3_2F

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2F.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a share is redeemed, acquired or cancelled by the corporation pursuant to the exercise of a statutory right of dissent by its holder" = true ∧
    x.defeats "55(3.2)(e)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), where a share of the capital stock of a corporation is redeemed, acquired or cancelled by the corporation pursuant to the exercise of a statutory right of dissent by the holder of the share, the corporation is deemed not to have acquired the share." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2F, and_assoc]

end rule_ITA_55_3_2F

namespace rule_ITA_55_3_2G

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2G.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2G x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "control of a corporation was acquired solely because of its incorporation or an individual's acquisition of shares solely to qualify as a director" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), control of a corporation is deemed not to have been acquired by a person or group of persons where it is so acquired solely because of (i) the incorporation of the corporation, or (ii) the acquisition by an individual of one or more shares for the sole purpose of qualifying as a director of the corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2G, and_assoc]

end rule_ITA_55_3_2G

namespace rule_ITA_55_3_2H

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2H.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2H x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a corporation other than a qualified person is, at any time during the series that includes the distribution, a shareholder and a specified shareholder of the distributing corporation" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "For the purpose of para. 55(3.1)(b), in relation to a distribution, each corporation (other than a qualified person in relation to the distribution) that is a shareholder and a specified shareholder of the distributing corporation at any time during the course of a series of transactions or events, a part of which includes the distribution made by the distributing corporation, is deemed to be a transferee corporation in relation to the distributing corporation. The specified shareholder determination is read under s. 55(3.3) and (3.4) (ITA-55-3.3, ITA-55-3.4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_2H, and_assoc]

end rule_ITA_55_3_2H

namespace rule_ITA_55_3_3

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_3.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a specified shareholder determination is being made for the purposes of subpara. 55(3.1)(b)(i) or para. 55(3.2)(h)" = true ∧
    x.defeats "55(3.1)(b)" = false ∧
    x.candidate "In determining whether a person is a specified shareholder of a corporation for the purposes of subpara. 55(3.1)(b)(i) and para. 55(3.2)(h), the reference in the definition specified shareholder in subsection 248(1) to 'or of any other corporation that is related to the corporation' is read as 'or of any other corporation that is related to the corporation and that has a significant direct or indirect interest in any issued shares of the capital stock of the corporation'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_3, and_assoc]

end rule_ITA_55_3_3

namespace rule_ITA_55_3_4

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_4.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a specified shareholder determination is being made for one of the listed purposes" = true ∧
    x.defeats "55(1)" = false ∧
    x.candidate "In determining whether a person is a specified shareholder of a corporation for the purposes of the definition qualified person in subsection 55(1), subpara. 55(3.1)(b)(i) and para. 55(3.2)(h) as it applies for the purpose of subpara. 55(3.1)(b)(iii), the reference to 'not less than 10% of the issued shares of any class of the capital stock of the corporation' in the definition specified shareholder in subsection 248(1) is read as 'not less than 10% of the issued shares of any class of the capital stock of the corporation, other than shares of a specified class (within the meaning of subsection 55(1))'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_4, and_assoc]

end rule_ITA_55_3_4

namespace rule_ITA_55_3_5

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_5.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paras. 55(3.1)(c) or (d) are being applied and a corporation was formed by an amalgamation of two or more corporations that were related to each other immediately before the amalgamation" = true ∧
    x.defeats "55(3.1)(c)" = false ∧
    x.defeats "55(3.1)(d)" = false ∧
    x.candidate "For the purposes of paras. 55(3.1)(c) and (d), a corporation formed by an amalgamation of two or more corporations (each a predecessor corporation) that were related to each other immediately before the amalgamation is deemed to be the same corporation as, and a continuation of, each of the predecessor corporations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_3_5, and_assoc]

end rule_ITA_55_3_5

namespace rule_ITA_55_4

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_4.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "it can reasonably be considered that one of the main purposes of one or more transactions or events was to cause persons to be related, or a corporation to control another corporation, so that subsection 55(2) would otherwise not apply to a dividend" = true ∧
    x.candidate "For the purposes of s. 55, where it can reasonably be considered that one of the main purposes of one or more transactions or events was to cause two or more persons to be related to each other or to cause a corporation to control another corporation, so that subsection 55(2) would, but for this subsection, not apply to a dividend, those persons are deemed not to be related to each other or the corporation is deemed not to control the other corporation, as the case may be." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_4, and_assoc]

end rule_ITA_55_4

namespace rule_ITA_55_5A

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5A.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a dividend referred to in subsection 55(2) was received by a corporation as part of a transaction, event or series" = true ∧
    x.candidate "For the purposes of s. 55, where a dividend referred to in subsection 55(2) was received by a corporation as part of a transaction or event or a series of transactions or events, the portion of a capital gain attributable to any income expected to be earned or realized by a corporation after the safe-income determination time for the transaction, event or series is deemed to be a portion of a capital gain attributable to anything other than income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5A, and_assoc]

end rule_ITA_55_5A

namespace rule_ITA_55_5B

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5B.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the income of a corporation is being determined for a period throughout which it was resident in Canada and not a private corporation" = true ∧
    x.candidate "For the purposes of s. 55, the income earned or realized by a corporation for a period throughout which it was resident in Canada and not a private corporation is deemed to be the total of (i) its income for the period otherwise determined on the assumption that no amounts were deductible by the corporation by reason of s. 37.1 of this Act or para. 20(1)(gg) of the Income Tax Act, chapter 148 of the Revised Statutes of Canada, 1952; (ii) the amount, if any, by which the amount by which the total of the capital gains of the corporation for the period exceeds the total of its taxable capital gains for the period exceeds the amount by which the total of its capital losses for the period exceeds the total of its allowable capital losses for the period; (iii) the total of all amounts each of which is an amount required to have been included under this subparagraph as it read in its application to a taxation year that ended before February 28, 2000; (iv) the amount, if any, by which one half of the total of amounts required by para. 14(1)(b) to be included for taxation years in the period ending after February 27, 2000 and before October 18, 2000 exceeds, where the corporation deducted an amount under subsection 20(4.2) for a bad debt year in that window or has an allowable capital loss for such a year because of subsection 20(4.3), the amount determined by the formula V + W (V being one half of the value determined for A under subsection 20(4.2) for the last such year in the period and W being one third of the value determined for B under that subsection for that year), and in any other case nil; and (v) the amount, if any, by which the total of amounts required by para. 14(1)(b) to be included for taxation years in the period ending after October 17, 2000 exceeds, where the corporation deducted an amount under subsection 20(4.2) for a bad debt year in that window or has an allowable capital loss for such a year because of subsection 20(4.3), the amount determined by the formula X + Y (X being the value determined for A under subsection 20(4.2) for the last such year in the period and Y being one third of the value determined for B under that subsection for that year), and in any other case nil. Prose formula debt: the deemed income is a five-part total with two windowed conditional branches (the V + W and X + Y formulas), which the Expr type cannot state; each branch formula is named in this statement. 'Private corporation' is encoded in ita-corp-basics (s. 89(1)); taxable capital gains and allowable capital losses are computed under ss. 38 to 40 (ita-capital-gains-core and ita-capital-gains-dispositions)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5B, and_assoc]

end rule_ITA_55_5B

namespace rule_ITA_55_5C

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5C.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the income of a corporation is being determined for a period throughout which it was a private corporation" = true ∧
    x.candidate "For the purposes of s. 55, the income earned or realized by a corporation for a period throughout which it was a private corporation is deemed to be its income for the period otherwise determined on the assumption that (i) no amounts were deductible by the corporation under s. 37.1 of this Act, as that section applies for taxation years that ended before 1995, or para. 20(1)(gg) of the Income Tax Act, chapter 148 of the Revised Statutes of Canada, 1952; and (ii) any amount deductible under s. 113 and included in the corporation's capital dividend account (as defined in subsection 89(1)) under para. (h) of that definition was not included in the corporation's income. 'Capital dividend account' is encoded in the closure (ITA-89-CDA)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5C, and_assoc]

end rule_ITA_55_5C

namespace rule_ITA_55_5D

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5D.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the income of a corporation is being determined for a period ending at a time when it was a foreign affiliate of another corporation" = true ∧
    x.candidate "For the purposes of s. 55, the income earned or realized by a corporation (the affiliate) for a period ending at a time when the affiliate was a foreign affiliate of another corporation is deemed to be the lesser of (i) the amount that would, if the Income Tax Regulations were read without reference to their subsection 5905(5.6), be the tax-free surplus balance (within the meaning of their subsection 5905(5.5)) of the affiliate in respect of the other corporation at that time, and (ii) the fair market value at that time of all the issued and outstanding shares of the capital stock of the affiliate. Formula: lesser(taxFreeSurplusBalance, affiliateShareFmv). 'Foreign affiliate' is encoded in ita-foreign-affiliates (ITA-95-1-FA, s. 95(1))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5D, and_assoc]

end rule_ITA_55_5D

namespace rule_ITA_55_5E

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5E.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a relatedness, specified shareholder, or acquisition-of-control determination is being made for the purposes of s. 55" = true ∧
    x.candidate "For the purposes of s. 55, in determining whether two or more persons are related to each other, in determining whether a person is at any time a specified shareholder of a corporation and in determining whether control of a corporation has been acquired by a person or group of persons, (i) a person is deemed to be dealing with another person at arm's length and not to be related to the other person if the person is the brother or sister of the other person, except where the dividend was received or paid, as part of a transaction or event or a series of transactions or events, by a corporation of which a share of the capital stock is a qualified small business corporation share or a share of the capital stock of a family farm or fishing corporation within the meaning of subsection 110.6(1); (ii) where at any time a person is related to each beneficiary (other than a registered charity) under a trust who is or may (otherwise than by reason of the death of another beneficiary under the trust) be entitled to share in the income or capital of the trust, the person and the trust are deemed to be related at that time to each other and, for this purpose, a person is deemed to be related to himself, herself or itself; (iii) a trust and a person are deemed not to be related to each other unless they are deemed by para. 55(3.2)(d) or subpara. 55(5)(e)(ii) to be related to each other or the person is a corporation that is controlled by the trust; and (iv) the Act is to be read without reference to subsection 251(3) and para. 251(5)(b). 'Qualified small business corporation share' and 'share of the capital stock of a family farm or fishing corporation' (s. 110.6(1)) and 'registered charity' (s. 248(1)) are encoded in the closure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5E, and_assoc]

end rule_ITA_55_5E

namespace rule_ITA_55_5F

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5F.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subsection 55(2.3) does not apply and a corporation has received a dividend a portion of which is a taxable dividend, as part of a transaction, event or series" = true ∧
    x.candidate "For the purposes of s. 55, unless subsection 55(2.3) applies, if a corporation has received a dividend any portion of which is a taxable dividend (the taxable part), as part of a transaction or event or a series of transactions or events, (i) a portion of the dividend is deemed to be a separate taxable dividend equal to the lesser of the taxable part and the amount of the income earned or realized by any corporation, after 1971 and before the safe-income determination time for the transaction, event or series, that could reasonably be considered to contribute to the capital gain that could be realized on a disposition at fair market value, immediately before the dividend, of the share on which the dividend is received; and (ii) the amount, if any, by which the taxable part exceeds that portion is deemed to be a separate taxable dividend. Formula: lesser(taxablePart, safeIncomeAmount) for the subpara. (i) separate dividend." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_5F, and_assoc]

end rule_ITA_55_5F

namespace rule_ITA_55_6

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_6.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in paras. (a) to (d) of subsection 55(6) are all met" = true ∧
    x.candidate "A share (the reorganization share) is deemed, for the purposes of subsection 116(6) and the definition taxable Canadian property in subsection 248(1), to be listed on a designated stock exchange if (a) a dividend, to which subsection 55(2) does not apply because of para. 55(3)(b), is received in the course of a reorganization; (b) in contemplation of the reorganization, (i) the reorganization share is issued to a taxpayer by a public corporation in exchange for another share of that corporation (the old share) owned by the taxpayer, and (ii) the reorganization share is exchanged by the taxpayer for a share of another public corporation (the new share) in an exchange that would be a permitted exchange if the definition permitted exchange were read without reference to its para. (a) and subpara. (b)(ii); (c) immediately before the exchange, the old share is listed on a designated stock exchange and is not taxable Canadian property of the taxpayer; and (d) the new share is listed on a designated stock exchange. 'Taxable Canadian property' and 'designated stock exchange' (s. 248(1)) and 'public corporation' (s. 89(1)) are encoded in the closure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_55_6, and_assoc]

end rule_ITA_55_6

namespace rule_ITA_248_AMT

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_AMT.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_AMT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an amount is being determined under the Act" = true ∧
    x.candidate "In the Act, amount means money, rights or things expressed in terms of the amount of money or the value in terms of money of the right or thing, except that, notwithstanding para. (b) of the definition, where subsection 112(2.1), (2.2) or (2.4), s. 187.2 or 187.3 or subsection 258(3) or (5) applies to a stock dividend, the amount of the stock dividend is the greater of the amounts described in that exception, and otherwise, in the case of a stock dividend, the amount is as provided in para. (b) of the definition. Subsection 55(2.2) reads para. (b) differently for its purposes (ITA-55-2.2). Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_AMT, and_assoc]

end rule_ITA_248_AMT

namespace rule_ITA_248_DIV

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_DIV.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_DIV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a dividend is being identified under the Act" = true ∧
    x.candidate "In the Act, dividend includes a stock dividend (other than a stock dividend that is paid to a corporation or to a mutual fund trust by a non-resident corporation). 'Stock dividend' and 'mutual fund trust' are encoded in the closure (ITA-248-SDIV, ITA-248-MFT); 'non-resident' is encoded in the closure (ITA-248-NR). Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_DIV, and_assoc]

end rule_ITA_248_DIV

namespace rule_ITA_248_SDIV

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SDIV.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SDIV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a dividend is paid by the issuance of shares of any class of the capital stock of the paying corporation" = true ∧
    x.candidate "In the Act, stock dividend includes any dividend (determined without reference to the definition dividend in this subsection) paid by a corporation to the extent that it is paid by the issuance of shares of any class of the capital stock of the corporation. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SDIV, and_assoc]

end rule_ITA_248_SDIV

namespace rule_ITA_248_SH

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SH.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a shareholder is being identified under the Act" = true ∧
    x.candidate "In the Act, shareholder includes a member or other person entitled to receive payment of a dividend. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SH, and_assoc]

end rule_ITA_248_SH

namespace rule_ITA_248_SS

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SS.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a taxpayer owns, directly or indirectly, at any time in the year, not less than 10% of the issued shares of any class of the capital stock of the corporation or of a related corporation" = true ∧
    x.candidate "In the Act, specified shareholder of a corporation in a taxation year means a taxpayer who owns, directly or indirectly, at any time in the year, not less than 10% of the issued shares of any class of the capital stock of the corporation or of any other corporation that is related to the corporation; and for the purposes of the definition, (a) a taxpayer is deemed to own each share of the capital stock of a corporation owned at that time by a person with whom the taxpayer does not deal at arm's length, (b) each beneficiary of a trust is deemed to own that proportion of the shares owned by the trust that the fair market value of the beneficiary's beneficial interest in the trust is of the fair market value of all beneficial interests in the trust, and the remaining deeming rules of the definition apply. Sections 55(3.2)(a), (3.3) and (3.4) read this definition differently for their purposes (ITA-55-3.2A, ITA-55-3.3, ITA-55-3.4). Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SS, and_assoc]

end rule_ITA_248_SS

namespace rule_ITA_248_SWOC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SWOC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SWOC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "all the issued share capital of the corporation (except directors' qualifying shares) belongs to the corporation to which it is subsidiary" = true ∧
    x.candidate "In the Act, subsidiary wholly-owned corporation means a corporation all the issued share capital of which (except directors' qualifying shares) belongs to the corporation to which it is subsidiary. Re-encoded as closure for this block; the narrower s. 55 term 'specified wholly-owned corporation' is ITA-55-1-SWOC." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SWOC, and_assoc]

end rule_ITA_248_SWOC

namespace rule_ITA_248_SCC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SCC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SCC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "more than 50% of the issued share capital of the corporation, having full voting rights under all circumstances, belongs to the corporation to which it is subsidiary" = true ∧
    x.candidate "In the Act, subsidiary controlled corporation means a corporation more than 50% of the issued share capital of which (having full voting rights under all circumstances) belongs to the corporation to which it is subsidiary. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_SCC, and_assoc]

end rule_ITA_248_SCC

namespace rule_ITA_248_DSE

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_DSE.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_DSE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a designation by the Minister of Finance under s. 262 is in effect for the stock exchange or part of it" = true ∧
    x.candidate "In the Act, designated stock exchange means a stock exchange, or that part of a stock exchange, for which a designation by the Minister of Finance under s. 262 is in effect. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_DSE, and_assoc]

end rule_ITA_248_DSE

namespace rule_ITA_248_TCP

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_TCP.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_TCP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property falls within one of the paragraphs of the definition at that time" = true ∧
    x.candidate "In the Act, taxable Canadian property of a taxpayer at any time in a taxation year means a property of the taxpayer that is (a) real or immovable property situated in Canada; (b) property used or held by the taxpayer in, property included in Class 14.1 of Schedule II to the Income Tax Regulations in respect of, or property described in an inventory of, a business carried on in Canada, other than the stated insurance and non-resident shipping and aircraft exceptions; (c) a share of the capital stock of a corporation (other than a mutual fund corporation) that is not listed on a designated stock exchange, an interest in a partnership, or an interest in a trust (other than a unit trust or an interest that is a specified interest in a trust), where the stated 60-month 50% derivation tests are met; (d) a share of the capital stock of a corporation that is listed on a designated stock exchange, or an interest in a partnership or trust described in para. (c), where the taxpayer, persons with whom the taxpayer did not deal at arm's length, or a combination of them owned 25% or more of the issued shares of any class of the corporation or of the interests, and the 60-month 50% derivation test is met; (e) property described by any of paras. (a) to (d) that was acquired by the taxpayer in exchange for the property in circumstances to which any of ss. 51, 85, 85.1, 86 and 87 applied; and the remaining paragraphs of the definition. Subsection 55(6) deems a reorganization share to be listed on a designated stock exchange for the purposes of this definition (ITA-55-6). The paragraph-level derivation tests are prose debt: they are totals over a 60-month window that the Expr type cannot state. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_TCP, and_assoc]

end rule_ITA_248_TCP

namespace rule_ITA_248_CS

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_CS.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_CS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the holder of the share is not precluded on a reduction or redemption of the capital stock from participating in the corporation's assets beyond the amount paid up on the share plus a fixed premium and a defined rate of dividend" = true ∧
    x.candidate "In the Act, common share means a share the holder of which is not precluded on the reduction or redemption of the capital stock from participating in the assets of the corporation beyond the amount paid up on that share plus a fixed premium and a defined rate of dividend. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_CS, and_assoc]

end rule_ITA_248_CS

namespace rule_ITA_248_GFS

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_GFS.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_GFS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share falls within one of the paragraphs of the definition" = true ∧
    x.candidate "In the Act, grandfathered share means (a) a share of the capital stock of a corporation issued after 8:00 p.m. Eastern Daylight Saving Time, June 18, 1987 pursuant to an agreement in writing entered into before that time; (b) a share of the capital stock of a corporation issued after that time and before 1988 as part of a distribution to the public made in accordance with the terms of a prospectus, preliminary prospectus, registration statement, offering memorandum or notice filed before that time with a public authority pursuant to the securities legislation of a province and, where required by that legislation, accepted for filing by that authority; and the remaining paragraphs of the definition. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_GFS, and_assoc]

end rule_ITA_248_GFS

namespace rule_ITA_248_PT

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_PT.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_PT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the trust is not a unit trust and is a graduated rate estate, or no beneficial interest in it was acquired for consideration payable to the trust or a contributor" = true ∧
    x.candidate "In the Act, personal trust means a trust (other than a trust that is, or was at any time after 1999, a unit trust) that is (a) a graduated rate estate, or (b) a trust in which no beneficial interest was acquired for consideration payable directly or indirectly to the trust or to any person or partnership that has made a contribution to the trust by way of transfer, assignment or other disposition of property. 'Graduated rate estate' is encoded in the closure (ITA-248-GRE). Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_PT, and_assoc]

end rule_ITA_248_PT

namespace rule_ITA_248_NR

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_NR.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_NR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is not resident in Canada" = true ∧
    x.candidate "In the Act, non-resident means not resident in Canada. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_NR, and_assoc]

end rule_ITA_248_NR

namespace rule_ITA_248_RC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_RC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_RC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the organization or foundation is resident in Canada, was created or established in Canada, and is registered, or the entity is a qualifying division of one" = true ∧
    x.candidate "In the Act, registered charity at any time means (a) a charitable organization, private foundation or public foundation, within the meanings assigned by subsection 149.1(1), that is resident in Canada and was either created or established in Canada; or (b) a branch, section, parish, congregation or other division of such an organization or foundation that receives donations on its own behalf and meets the remaining conditions of the definition. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_RC, and_assoc]

end rule_ITA_248_RC

namespace rule_ITA_248_GRE

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_GRE.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_GRE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in paras. (a) to (e) of the definition are met" = true ∧
    x.candidate "In the Act, graduated rate estate, of an individual at any time, means the estate that arose on and as a consequence of the individual's death if (a) that time is no more than 36 months after the death, (b) the estate is at that time a testamentary trust, (c) the individual's Social Insurance Number (or acceptable substitute information) is provided in the estate's return of income under Part I for its first taxation year that ends after 2015, (d) the estate designates itself as the individual's graduated rate estate in that return, and (e) no other estate designates itself as the individual's graduated rate estate. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_GRE, and_assoc]

end rule_ITA_248_GRE

namespace rule_ITA_248_MFC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_MFC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_MFC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation has the meaning assigned by subsection 131(8)" = true ∧
    x.candidate "In the Act, mutual fund corporation has the meaning assigned by subsection 131(8). Re-encoded as closure for this block; the s. 131(8) meaning itself is a named gap, outside this block's closure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_MFC, and_assoc]

end rule_ITA_248_MFC

namespace rule_ITA_248_MFT

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_MFT.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_MFT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the trust has the meaning assigned by subsection 132(6)" = true ∧
    x.candidate "In the Act, mutual fund trust has the meaning assigned by subsection 132(6). Re-encoded as closure for this block; the s. 132(6) meaning itself is a named gap, outside this block's closure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_248_MFT, and_assoc]

end rule_ITA_248_MFT

namespace rule_ITA_89_TDIV

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_TDIV.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_TDIV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the dividend is not a dividend described in para. (a) or (b) of the definition" = true ∧
    x.candidate "In the Act, taxable dividend means a dividend other than (a) a dividend in respect of which the corporation paying the dividend has elected in accordance with subsection 83(1) as it read prior to 1979 or in accordance with subsection 83(2), and (b) a qualifying dividend paid by a public corporation to shareholders of a prescribed class of tax-deferred preferred shares of the corporation within the meaning of the definition that follows it in subsection 89(1). Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_TDIV, and_assoc]

end rule_ITA_89_TDIV

namespace rule_ITA_89_PUC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_PUC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_PUC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paid-up capital is being computed at a particular time in respect of a share or a class of shares" = true ∧
    x.candidate "In the Act, paid-up capital at any particular time means, (a) in respect of a share of any class of the capital stock of a corporation, the paid-up capital at that time in respect of the class of shares of the capital stock of the corporation to which that share belongs, computed in accordance with the provisions of the Act as they applied in respect of shares issued before that time and as otherwise described in the definition; and (b) in respect of a class of shares of the capital stock of a corporation, the paid-up capital in respect of that class at the particular time, computed as described in the definition, including the stated adjustments for shares issued on amalgamations, windings-up and other events. Several branches of the computation are expressed in the definition as the amount, if any, by which one stated total exceeds another. The computation detail is prose debt: the definition is a multi-branch historical computation that the Expr type cannot state. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_PUC, and_assoc]

end rule_ITA_89_PUC

namespace rule_ITA_89_CDA

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_CDA.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_CDA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the capital dividend account is being computed at a particular time for a corporation" = true ∧
    x.candidate "In the Act, capital dividend account of a corporation at any particular time means the amount, if any, by which the total of the amounts described in paras. (a) to (h) of the definition (including the non-taxable portion of capital gains net of capital losses, amounts received on life insurance policies, capital dividends received, and the other listed amounts) exceeds the total of the capital dividends paid and the other amounts described in the definition. Formula prose debt: the account is a running total of many components over the corporation's history, which the Expr type cannot state; the components are named in this statement. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_CDA, and_assoc]

end rule_ITA_89_CDA

namespace rule_ITA_89_PUBCORP

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_PUBCORP.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_PUBCORP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation is resident in Canada at the particular time and falls within one of paras. (a) to (c) of the definition" = true ∧
    x.candidate "In the Act, public corporation at any particular time means (a) a corporation that is resident in Canada at the particular time if at that time a class of shares of the capital stock of the corporation is listed on a designated stock exchange in Canada; (b) a corporation (other than a prescribed labour-sponsored venture capital corporation) that is resident in Canada at the particular time if, after June 18, 1971 and before the particular time, it elected in prescribed manner to be a public corporation and has not revoked the election or otherwise ceased to be one as described in the definition; and (c) a corporation that is resident in Canada at the particular time if it is designated by the Minister to be a public corporation as described in the definition. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_89_PUBCORP, and_assoc]

end rule_ITA_89_PUBCORP

namespace rule_ITA_66_FTS

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_66_FTS.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_66_FTS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the share or right is issued by a principal-business corporation under a written agreement with the stated renunciation undertakings" = true ∧
    x.candidate "In s. 66, flow-through share means a share (other than a prescribed share) of the capital stock of a principal-business corporation, or a right (other than a prescribed right) to acquire such a share, issued to a person under an agreement in writing made between the person and the corporation under which the corporation, for consideration that does not include property to be exchanged or transferred by the person under the agreement in circumstances to which any of ss. 51, 85, 85.1, 86 and 87 applies, agrees to incur Canadian exploration expense, Canadian development expense or other listed resource amounts in the stated period and to renounce such amounts to the person, as described in the definition. Re-encoded as closure for this block; 'principal-business corporation' in the same subsection is a named gap." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_66_FTS, and_assoc]

end rule_ITA_66_FTS

namespace rule_ITA_249_TY

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_249_TY.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_249_TY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a taxation year is being determined for a corporation, a Canadian resident partnership, a graduated rate estate, or any other person" = true ∧
    x.candidate "In the Act, except as expressly otherwise provided, a taxation year is (a) in the case of a corporation or Canadian resident partnership, a fiscal period; (b) in the case of a graduated rate estate, the period for which the accounts of the estate are made up for purposes of assessment under the Act; and (c) in any other case, a calendar year. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_249_TY, and_assoc]

end rule_ITA_249_TY

namespace rule_ITA_251_1

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_1.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an arm's length determination is being made between related persons, a taxpayer and a personal trust, or other persons" = true ∧
    x.candidate "For the purposes of the Act, (a) related persons are deemed not to deal with each other at arm's length; (b) a taxpayer and a personal trust (other than a trust described in any of paras. (a) to (e.1) and (h) of the definition trust in subsection 108(1)) are deemed not to deal with each other at arm's length if the taxpayer, or any person not dealing at arm's length with the taxpayer, would be beneficially interested in the trust if subsection 248(25) were read without reference to subclauses 248(25)(b)(iii)(A)(II) to (IV); and (c) in any other case, it is a question of fact whether persons not related to each other are, at a particular time, dealing with each other at arm's length. Subsection 55(5)(e)(iv) reads the Act without reference to subsection 251(3) and para. 251(5)(b) for its purposes. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_1, and_assoc]

end rule_ITA_251_1

namespace rule_ITA_251_2

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_2.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "a relatedness determination is being made under one of paras. (a) to (c) of subsection 251(2)" = true ∧
    x.candidate "For the purpose of the Act, related persons, or persons related to each other, are (a) individuals connected by blood relationship, marriage or common-law partnership or adoption; (b) a corporation and a person who controls the corporation, if it is controlled by one person, a person who is a member of a related group that controls the corporation, or any person related to such a person; and (c) any two corporations that are controlled by the same person or group of persons, or whose controllers are related as described in subparas. (c)(ii) to (vi) of the subsection. Subsections 251(3) and (3.1) deem further relations (ITA-251-3). Subsection 55(4) deems persons not to be related where relation was created to avoid s. 55(2) (ITA-55-4), and s. 55(5)(e) adjusts relatedness determinations for s. 55 (ITA-55-5E). Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_2, and_assoc]

end rule_ITA_251_2

namespace rule_ITA_251_3

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_3.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "two corporations are related to the same corporation within the meaning of subsection 251(2)" = true ∧
    x.candidate "Where two corporations are related to the same corporation within the meaning of subsection 251(2), they are, for the purposes of subsections 251(1) and (2), deemed to be related to each other. Subsection 55(5)(e)(iv) reads the Act without reference to this subsection for the purposes of s. 55. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_251_3, and_assoc]

end rule_ITA_251_3

namespace rule_ITA_110_6_QSBC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_110_6_QSBC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_110_6_QSBC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in paras. (a) to (c) of the definition are met at the determination time" = true ∧
    x.candidate "In s. 110.6, qualified small business corporation share of an individual (other than a trust that is not a personal trust) at any time (the determination time) means a share of the capital stock of a corporation that (a) at the determination time, is a share of the capital stock of a small business corporation owned by the individual, the individual's spouse or common-law partner or a partnership related to the individual; (b) throughout the 24 months immediately preceding the determination time, was not owned by anyone other than the individual or a person or partnership related to the individual; and (c) throughout that part of the 24 months immediately preceding the determination time during which the share was owned by the individual or a related person or partnership, meets the asset-use tests described in para. (c) of the definition, including the more-than-50% fair market value test for the corporation and any connected corporation. 'Small business corporation' in subsection 248(1) is a named gap in this closure. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_110_6_QSBC, and_assoc]

end rule_ITA_110_6_QSBC

namespace rule_ITA_110_6_FFFC

abbrev CaseFacts := Findings (CgDefCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_110_6_FFFC.cgDefCond.any (evalCgDefCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_110_6_FFFC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the conditions in paras. (a) and (b) of the definition are met" = true ∧
    x.candidate "In s. 110.6, share of the capital stock of a family farm or fishing corporation, of an individual (other than a trust that is not a personal trust) at any time, means a share of the capital stock of a corporation owned by the individual at that time if (a) throughout any 24-month period ending before that time, more than 50% of the fair market value of the property owned by the corporation was attributable to property used principally in the course of carrying on a farming or fishing business in Canada in which the individual, a beneficiary referred to in the definition, or a spouse or common-law partner, child or parent of the individual or of such a beneficiary was actively engaged on a regular and continuous basis, or to the other property described in para. (a); and (b) the remaining conditions of the definition are met. Re-encoded as closure for this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CapitalGainsDefinitions.rule_ITA_110_6_FFFC, and_assoc]

end rule_ITA_110_6_FFFC

end CaLaw.Semantics.NextOtherCapitalGainsDefinitions
